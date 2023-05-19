From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mullvad-2023.3 openvpn plugin loading error
Date: Fri, 19 May 2023 09:08:34 +0000
Message-ID: <232794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232794
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After updating to mullvad-2023.3 openvpn connections fail.
Before the update on 2022.5 this was still working fine.
```
OpenVPN 2.5.3 x86_64-pc-linux-gnu [SSL (OpenSSL)] [LZO] [LZ4] [EPOLL] [MH/PKTINFO] [AEAD] built on Jun 17 2021
library versions: OpenSSL 3.0.8 7 Feb 2023, LZO 2.10
PLUGIN_INIT: POST /nix/store/32cim6mwrbzfpyg8wxwzmdar6zab26l5-mullvad-2023.3/share/mullvad/libtalpid_openvpn_plugin.so '[/nix/store/32cim6mwrbzfpyg8wxwzmdar6zab26l5-mullvad-2023.3/share/mullvad/libtalpid_openvpn_plugin.so] [/tmp/talpid-openvpn-d173db26-2152-4035-aeda-fd36f185a7f5]' intercepted=PLUGIN_UP|PLUGIN_ROUTE_UP|PLUGIN_ROUTE_PREDOWN
PLUGIN_INIT: plugin /nix/store/32cim6mwrbzfpyg8wxwzmdar6zab26l5-mullvad-2023.3/share/mullvad/libtalpid_openvpn_plugin.so expressed interest in unsupported plugin types: [want=0x00011005, have=0x0000ffff]
Exiting due to fatal error
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. update mullvad to 2023.3
2. start mullvad with openvpn enabled

### Expected behavior
OpenVPN connections should work.

### Notify maintainers

@cole-h

<!--
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
```
-->

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232794
