From: "ydlr" <ydlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pass-import: 3.1 -> 3.2
Date: Sat, 12 Jun 2021 23:12:42 +0000
Message-ID: <126717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126717
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

copied from release notes:
###### Added

* Keepass: initial support for TOTP
* Add support for modern firefox import.
* Keepass: enable reference substitution
* Add gopass support
###### Changed

* Fully deprecate Makefile in favor of setup.py
* Make pimport a setuptools script
* Support for pykeepass 4.0.0
* Support for python 3.9

###### Fixed

* Update Dashlane Json format
* Fix importer var name.
* Fix install for MacOS.
* Update Bitwarden Json format.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126717
base-commit: d51b663e07bd64b586009b72946823fd4b449282
