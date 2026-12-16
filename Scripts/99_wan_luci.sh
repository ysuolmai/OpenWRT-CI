#!/bin/sh
# Allow LuCI from private IPv4 networks on the WAN side. Boot commits
# uci-defaults together before fw4 starts. Preserve subsequent user edits.
uci -q get firewall.wan_luci_private >/dev/null && exit 0

uci batch <<'UCI'
set firewall.wan_luci_private=rule
set firewall.wan_luci_private.name='Allow-LuCI-from-private-WAN'
set firewall.wan_luci_private.src='wan'
set firewall.wan_luci_private.family='ipv4'
set firewall.wan_luci_private.proto='tcp'
add_list firewall.wan_luci_private.src_ip='10.0.0.0/8'
add_list firewall.wan_luci_private.src_ip='172.16.0.0/12'
add_list firewall.wan_luci_private.src_ip='192.168.0.0/16'
set firewall.wan_luci_private.dest_port='80 443'
set firewall.wan_luci_private.target='ACCEPT'
UCI
