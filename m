From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] devito: unstable-2022-04-22 -> 4.7.1
Date: Tue, 16 Aug 2022 11:43:28 +0000
Message-ID: <186943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186943
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Changes
```
compiler: Fix checkpoint size when save != None @speglich (https://github.com/devitocodes/devito/pull/1906)
compiler: Revamp generation of implicit equations @FabioLuporini (https://github.com/devitocodes/devito/pull/1908)
API
compiler: Support interpolation with user-provided implicit dims @FabioLuporini (https://github.com/devitocodes/devito/pull/1948)
api: Add op.cinterface for C-level interoperability @FabioLuporini (https://github.com/devitocodes/devito/pull/1843)
Examples
examples: Fix grammar and spelling mistakes in pml example @PershingSquare (https://github.com/devitocodes/devito/pull/1930)
examples: Update MPI tutorial notebook and scripts @georgebisbas (https://github.com/devitocodes/devito/pull/1923)
examples: Use solve instead of by hand derivation @mloubout (https://github.com/devitocodes/devito/pull/1879)
examples: Rename the viscoacoustic equations @nogueirapeterson (https://github.com/devitocodes/devito/pull/1869)
examples: Update attribute names and backend for synthetics notebook @EdCaunt (https://github.com/devitocodes/devito/pull/1895)
examples: Add colab/wsl dependencies to gempy notebook @EdCaunt (https://github.com/devitocodes/devito/pull/1866)
Fix 2D Gzz when sintheta==0 @mloubout (https://github.com/devitocodes/devito/pull/1855)
```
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/186943
base-commit: 1bc4a1731552d783a75940181266292ea23c21e8
