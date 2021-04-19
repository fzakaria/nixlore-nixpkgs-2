From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.09] networkmanager: 1.26.6 -> 1.26.8
Date: Mon, 19 Apr 2021 12:35:05 +0000
Message-ID: <119868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119868
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
```
===============================================
NetworkManager-1.26.8
Overview of changes since NetworkManager-1.26.6
===============================================

* Fix delay in activating Wi-Fi connections after wake-up.
* Fix configuring a large number of allowed-ips on WireGuard link.
* cloud-setup: fix replacing IPv4 addresses during update.
* initrd: apply the MTU from bond= argument to the bond connection.
* initrd: add support for rd.net.timeout.carrier.
* Fix crash evaluating match setting properties (CVE-2021-20297).
* Various minor fixes.
```
Fixes: CVE-2021-20297

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119868
base-commit: 5438e11ea34adf2b8111d80e360442077476ff53
