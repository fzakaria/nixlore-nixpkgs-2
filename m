From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix ocaml packages.megam
Date: Sun, 22 Jan 2023 03:56:48 +0000
Message-ID: <212039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212039
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Added my patches https://github.com/NixOS/nixpkgs/pull/209898#issuecomment-1381108043 @wegank

for reviewer:
```
nix build --out-link megam .#ocaml-ng.ocamlPackages.megam .#ocaml-ng.ocamlPackages_4_01_0.megam .#ocaml-ng.ocamlPackages_4_02.megam .#ocaml-ng.ocamlPackages_4_03.megam .#ocaml-ng.ocamlPackages_4_04.megam .#ocaml-ng.ocamlPackages_4_05.megam .#ocaml-ng.ocamlPackages_4_06.megam .#ocaml-ng.ocamlPackages_4_07.megam .#ocaml-ng.ocamlPackages_4_08.megam .#ocaml-ng.ocamlPackages_4_09.megam .#ocaml-ng.ocamlPackages_4_10.megam .#ocaml-ng.ocamlPackages_4_11.megam .#ocaml-ng.ocamlPackages_4_12.megam .#ocaml-ng.ocamlPackages_4_13.megam .#ocaml-ng.ocamlPackages_4_14.megam .#ocaml-ng.ocamlPackages_5_0.megam .#ocaml-ng.ocamlPackages_latest.megam
```
`.#ocaml-ng.ocamlPackages_4_00_1.megam` doesn't build on Darwin.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/212039
base-commit: f71acca52cf6b44acd5bbcf3e74d2ba6f2fb0964
