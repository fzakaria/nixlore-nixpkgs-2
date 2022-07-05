From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] Update fcitx5 and its plugins
Date: Tue, 05 Jul 2022 14:32:57 +0000
Message-ID: <180244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180244
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://groups.google.com/g/fcitx/c/BlKpFdz-Aes

https://github.com/fcitx/libime/compare/1.0.12...1.0.13
https://github.com/fcitx/fcitx5/compare/5.0.17...5.0.18
https://github.com/fcitx/fcitx5-chewing/compare/5.0.11...5.0.12
https://github.com/fcitx/fcitx5-chinese-addons/compare/5.0.13...5.0.14
https://github.com/fcitx/fcitx5-configtool/compare/5.0.13...5.0.14
https://github.com/fcitx/fcitx5-gtk/compare/5.0.15...5.0.16
https://github.com/fcitx/fcitx5-hangul/compare/5.0.9...5.0.10
https://github.com/fcitx/fcitx5-lua/compare/5.0.8...5.0.9
https://github.com/fcitx/fcitx5-m17n/compare/5.0.9...5.0.10
https://github.com/fcitx/fcitx5-rime/compare/5.0.13...5.0.14
https://github.com/fcitx/fcitx5-qt/compare/5.0.13...5.0.14
https://github.com/fcitx/fcitx5-table-extra/compare/5.0.10...5.0.11
https://github.com/fcitx/fcitx5-table-other/compare/5.0.9...5.0.10
https://github.com/fcitx/fcitx5-unikey/compare/5.0.10...5.0.11

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Closes #180495
Closes #180496
Closes #180497
Closes #180504
Closes #180505
Closes #180506
Closes #180522
Closes #180532
Closes #180542
Closes #180539

---
GitHub: https://github.com/NixOS/nixpkgs/pull/180244
base-commit: e2f14dd31a02ca8a1345081ee8d42426effbc6d6
