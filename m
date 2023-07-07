From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Wi-Fi bridging solutions
Date: Fri, 07 Jul 2023 00:18:14 +0000
Message-ID: <241991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241991
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
There are multiple relevant projects I'm aware of:
1. [trelay](https://github.com/openwrt/openwrt/tree/main/package/kernel/trelay/src) is a one file kernel module whose usage is [as simple as](https://github.com/openwrt/openwrt/blob/main/package/kernel/trelay/files/trelay.init) `echo "eth0-wlan0,eth0,wlan0" > /sys/kernel/debug/trelay/add`
2. [relayd](https://git.openwrt.org/project/relayd.git) which is mainly documented at [OpenWrt wiki](https://openwrt.org/docs/guide-user/network/wifi/relay_configuration) but it's easy to use it standalone as it's just [running the service with defined arguments](https://github.com/openwrt/openwrt/blob/c22931b653633f368569f638258b41df7943f14a/package/network/services/relayd/files/relay.init#L61-L96) under the abstraction.
3. [parprouted](https://www.hazard.maks.net/parprouted/) which is documented at [Debian wiki](https://wiki.debian.org/BridgeNetworkConnectionsProxyArp)

Would be nice to have all of those but having some of those would a big improvement as well.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241991
