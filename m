From: "asciimoth" <asciimoth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] maintaner/moth: Update info
Date: Wed, 16 Aug 2023 13:15:25 +0000
Message-ID: <249537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249537
X-GitHub-Login: asciimoth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

My github nickname and GPG key have been changed, so I have updated the relevant information about myself in the maintainers list and in the packages that I maintain:
- I've added an entry with my new data to `maintaners-list.nix`. I did this instead of editing my old entry because it name has changed. I also didn't delete the old entry because I'm not sure if it's allowed to delete entries from the `maintaners-list`.
- Ive replace my old name with a new one in in the `aaa` package which I maintain

All commits in this PR are signed with my new GPG key

Keys: [old one](https://raw.githubusercontent.com/asciimoth/infrastructure/master/keys/silk.pub.asc), [old one revoked](https://raw.githubusercontent.com/asciimoth/infrastructure/master/keys/silk-revoked.pub.asc), [new one](https://raw.githubusercontent.com/asciimoth/infrastructure/master/keys/moth.pub.asc)

[Confirmation that I am the owner of both keys.](https://raw.githubusercontent.com/asciimoth/infrastructure/master/keys/key-verefication.asc)

## Things done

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
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/249537
base-commit: 62730f2c3107f2f9e4684f05236ea9dc8066568d
