From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mutagen, mutagen-compose: 0.17.1 (fix CVE)
Date: Sat, 13 May 2023 03:45:48 +0000
Message-ID: <231592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231592
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
```
mutagen-compose: 0.16.5 -> 0.17.1 (CVE)

> This release includes the following changes from v0.17.0-1:
>
>    Updated to Mutagen v0.17.1
>        Fixes CVE-2023-30844
>        Fixes GHSA-fwj4-72fm-c93g
>    Updated to Go 1.20.4

https://github.com/mutagen-io/mutagen-compose/compare/v0.16.5...v0.17.1

1 file changed, 3 insertions(+), 3 deletions(-)
pkgs/tools/misc/mutagen-compose/default.nix | 6 +++---
```
```
mutagen: 0.17.0 -> 0.17.1 (CVE)

> This release includes the following changes from v0.17.0:
>
>    Backported fix for CVE-2023-30844
>    Backported fix for GHSA-fwj4-72fm-c93g
>    Updated to Go 1.20.4
>    Improved Docker and SSH error messages
> Disabled agent binary housekeeping in sidecar containers

https://github.com/mutagen-io/mutagen/compare/v0.17.0...v0.17.1

1 file changed, 3 insertions(+), 3 deletions(-)
pkgs/tools/misc/mutagen/default.nix | 6 +++---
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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/231592
base-commit: 5b18f339bb67ba4ea5b815afc7aa4469b7587a2b
