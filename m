From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] fcitx5: 5.0.21 -> 5.0.22
Date: Sun, 12 Mar 2023 05:19:15 +0000
Message-ID: <220780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220780
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
[release note](https://groups.google.com/g/fcitx-announce/c/MgvwyD0wZeE?pli=1)

https://github.com/fcitx/libime/compare/1.0.15...1.0.17
https://github.com/fcitx/xcb-imdkit/compare/1.0.4...1.0.5
https://github.com/fcitx/fcitx5/compare/5.0.21...5.0.22
https://github.com/fcitx/fcitx5-anthy/compare/5.0.13...5.0.14
https://github.com/fcitx/fcitx5-chewing/compare/5.0.13...5.0.14
https://github.com/fcitx/fcitx5-chinese-addons/compare/5.0.16...5.0.17
https://github.com/fcitx/fcitx5-configtool/compare/5.0.16...5.0.17
https://github.com/fcitx/fcitx5-gtk/compare/5.0.21...5.0.22
https://github.com/fcitx/fcitx5-hangul/compare/5.0.10...5.0.11
https://github.com/fcitx/fcitx5-qt/compare/5.0.16...5.0.17
https://github.com/fcitx/fcitx5-rime/compare/5.0.15...5.0.16
https://github.com/fcitx/fcitx5-table-extra/compare/5.0.12...5.0.13
https://github.com/fcitx/fcitx5-table-other/compare/5.0.10...5.0.11
https://github.com/fcitx/fcitx5-unikey/compare/5.0.12...5.0.13

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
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
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Closes #221078
Closes #221079

---
GitHub: https://github.com/NixOS/nixpkgs/pull/220780
base-commit: 796b4a3c1d903c4b9270cd2548fe46f524eeb886
