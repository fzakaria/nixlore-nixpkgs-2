From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] system-config-printer: 1.5.12 -> 1.5.15
Date: Wed, 21 Jul 2021 21:03:44 +0000
Message-ID: <130985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130985
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes  #130969

https://github.com/OpenPrinting/system-config-printer/blob/v1.5.15/NEWS
```
1.5.15 changes
--------------
- set the minimum gettext version because autoconf 2.70 requires it (#201)
- create README file because autoconf requires it (#201)
- full fix for #179

1.5.14 changes
--------------
- set preferred driver for DYMO LabelWriter 400
- udev: ignore devices capable of IPP over USB, we have ipp-usb for it
- asyncpk1.py: dont require the exact Gdk version, work arounds #179

1.5.13 changes
--------------
- add checks for NULL in udev-configure-printer (Fedora #1761097)
- github #174 - put back notification about missing pysmbc
- update .pot file because of fix #174
- python3.9 - xml module removed elem.getchildren() method, use list(elem)
- Make the matching rule of printer device path more flexible (#183)
- 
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
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/130985
base-commit: 61ac6539fc420ab21f606e534ef2711bfe4c5e1e
