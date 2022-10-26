From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] hydrus: 503 -> 519, switch to qt6
Date: Wed, 26 Oct 2022 23:49:39 +0000
Message-ID: <197991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197991
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://github.com/hydrusnetwork/hydrus/releases/tag/v504
https://github.com/hydrusnetwork/hydrus/releases/tag/v505a
https://github.com/hydrusnetwork/hydrus/releases/tag/v506
https://github.com/hydrusnetwork/hydrus/releases/tag/v507
https://github.com/hydrusnetwork/hydrus/releases/tag/v508
https://github.com/hydrusnetwork/hydrus/releases/tag/v509
https://github.com/hydrusnetwork/hydrus/releases/tag/v510
https://github.com/hydrusnetwork/hydrus/releases/tag/v510a
https://github.com/hydrusnetwork/hydrus/releases/tag/v511
https://github.com/hydrusnetwork/hydrus/releases/tag/v512
https://github.com/hydrusnetwork/hydrus/releases/tag/v513
https://github.com/hydrusnetwork/hydrus/releases/tag/v514
https://github.com/hydrusnetwork/hydrus/releases/tag/v515
https://github.com/hydrusnetwork/hydrus/releases/tag/v516
https://github.com/hydrusnetwork/hydrus/releases/tag/v517
https://github.com/hydrusnetwork/hydrus/releases/tag/v518
https://github.com/hydrusnetwork/hydrus/releases/tag/v519

official builds now switched to only qt6 so I also switched to qt6 for nixpkgs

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
GitHub: https://github.com/NixOS/nixpkgs/pull/197991
base-commit: 14905af025bffce9ae0d493fb12bb883b323861d
