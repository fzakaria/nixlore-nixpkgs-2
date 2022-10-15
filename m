From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] goperf: init at unstable-2023-11-08
Date: Sat, 15 Oct 2022 20:43:02 +0000
Message-ID: <196196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196196
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Project page: <https://cs.opensource.google/go/x/perf>

The package name is inspired by the package `gotools`.

This module contains command-line tools for analyzing go benchmark result data. Of interest are:

* `benchstat`, which computes statistical summaries and A/B comparisons of Go benchmarks.
* `benchsave`, which publishes benchmark results to <https://perf.golang.org>

The contents of `result`:
```
-r-xr-xr-x 2 root root 9,7M jan.   1  1970 result/bin/appengine
-r-xr-xr-x 2 root root 6,6M jan.   1  1970 result/bin/benchsave
-r-xr-xr-x 2 root root 9,0M jan.   1  1970 result/bin/benchseries
-r-xr-xr-x 2 root root 3,0M jan.   1  1970 result/bin/benchstat
-r-xr-xr-x 2 root root 9,1M jan.   1  1970 result/bin/localperf
-r-xr-xr-x 2 root root 7,9M jan.   1  1970 result/bin/localperfdata
```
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/196196
base-commit: 43d1fa0dc83e4db3cb2c87a169c1615bd7f57d03
