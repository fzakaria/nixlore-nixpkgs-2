From: "sloane-shark" <sloane-shark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nim: 1.6.4 -> 1.6.6
Date: Sun, 08 May 2022 04:12:39 +0000
Message-ID: <172027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172027
X-GitHub-Login: sloane-shark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

> The Nim team is happy to announce version 1.6.6, our third patch release for Nim 1.6.
>
> Version 1.6.6 is a result of three months of hard work, and it contains [55 commits](https://github.com/nim-lang/Nim/compare/v1.6.4...v1.6.6), bringing some general improvements over 1.6.4.
>
> Besides all the bugfixes (you can see the list of them at the bottom of this post), we have focused on having the standard library use consistent styles for variable names so it can be used in projects which force a consistent style with --styleCheck:usages option. Also, ARC/ORC are now considerably faster at method dispatching, bringing its performance back on the level of the refc memory management.
>
> We would recommend to all of our users to upgrade and use version 1.6.6.
[Announcement](https://nim-lang.org/blog/2022/05/05/version-166-released.html)
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/172027
base-commit: 0f949eb7f11e0f7fbe5bb863a900104227969bf7
