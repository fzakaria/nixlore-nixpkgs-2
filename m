From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] networkmanager: 1.30.0 -> 1.30.2
Date: Sat, 20 Mar 2021 14:17:11 +0000
Message-ID: <117030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117030
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/blob/1.30.2/NEWS
```
===============================================
NetworkManager-1.30.2
Overview of changes since NetworkManager-1.30.0
===============================================

* Increase the limit of open file descriptors in NetworkManager.service
* Fix hostname lookup via DNS when resolv.conf is managed by
  systemd-resolved
* Enable WPA3 for Wi-Fi connections with key_mgmt=WPA-PSK
* Fix crash with the IWD Wi-Fi backend
* Avoid logging warning when setting bond option
  "ad_actor_system=00:00:00:00:00:00"
* Update SpecificObject D-Bus property of ActiveConnection after WiFi
  roaming
* Multiple bugfixes in the initrd generator
* Various minor bugfixes
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117030
base-commit: 92716914e7ad9330a12479023f8e3fffef5d4939
