From: "asonix" <asonix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pict-rs: 0.3.0-alpha.37 -> 0.3.3
Date: Mon, 08 May 2023 22:43:29 +0000
Message-ID: <230778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230778
X-GitHub-Login: asonix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
up front context: I am the pict-rs developer

Move from an outdated alpha to a current stable release. This is important since each pict-rs version includes automatic migration from previous versions, and the 0.3 stable release included a filesystem restructure that had not been added in the previously packaged 0.3.0-alpha.37.

pict-rs 0.4 is nearing stable (0.3.0 was released more than a year ago), and includes an automatic migration from 0.3.0, but not from 0.3.0-alpha.37. If 0.4 stable were to be packaged in a future version of nixos (say 23.11) without including 0.3 stable in any prior version of nixos, there would be no upgrade path for existing users.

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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

cc: @happysalada

---
GitHub: https://github.com/NixOS/nixpkgs/pull/230778
base-commit: d7bbeedaac9f07965cb47d0e5ec3301fd2a91aaa
