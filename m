From: "muni-corn" <muni-corn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] palapeli: init at 22.08.2
Date: Sat, 29 Oct 2022 05:15:35 +0000
Message-ID: <198396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198396
X-GitHub-Login: muni-corn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Hello! For my first package contribution to nixpkgs, I'm adding [palapeli](https://apps.kde.org/palapeli/), KDE's single-player jigsaw puzzle game. I was surprised to find that a simple jigsaw game seemed to be missing from nixpkgs, so I had to jump on this one.

~~**I faced a bug** where the dropdown menus (File, View, Move) weren't appearing when clicked on. i've also tried right-clicking on things that would supposedly be right-clickable (i.e. the puzzle list entries on the main Collections screen) but couldn't get a context menu to appear. I'm not sure if this is because of the way the package was built or if this is a known bug with KDE/Qt apps on swaywm.~~ edit: i'm finding this is an issue with all of my Qt apps.

The list in #62168 should be updated after merging :)

Thank you for reviewing!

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/198396
base-commit: 222f94ac3f062308f9b508be6eaa3f6fc36b200b
