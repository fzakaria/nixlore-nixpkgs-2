From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] halide: 10.0.0 -> 14.0.0
Date: Sun, 03 Jul 2022 14:37:12 +0000
Message-ID: <180015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180015
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Major changes [13.0.3](https://github.com/halide/Halide/releases/tag/v13.0.3) -> [14.0.0](https://github.com/halide/Halide/releases/tag/v14.0.0)
`@abadams`
Add ability to pass a user context in JIT mode (https://github.com/halide/Halide/pull/6313)
Reenable warning about unscheduled update definitions (https://github.com/halide/Halide/pull/6602)
`@alexreinking`
Add helper for cross-compiling Halide generators. (https://github.com/halide/Halide/pull/6366)
`@LebedevRI`
Implement SanitizerCoverage support (Refs. https://github.com/halide/Halide/issues/6513) (https://github.com/halide/Halide/pull/6517)
`@steven-johnson`
Expand optional static-typing for Buffer to include dimensionality (https://github.com/halide/Halide/pull/6574)
Deprecate the Generator::build() method (https://github.com/halide/Halide/pull/6580)
Move GeneratorContext into a standalone class (https://github.com/halide/Halide/pull/6618)
Python Bindings didn't allow for zero-D Funcs, ImageParams, Buffers (https://github.com/halide/Halide/pull/6633)
`@zvookin`
Timer based profiler (https://github.com/halide/Halide/pull/6642)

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
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- hdr-plus

  1 package built:

- halide

---
GitHub: https://github.com/NixOS/nixpkgs/pull/180015
base-commit: 6943487ddeb6dd9c24cca8556d0f823d038a7b0f
