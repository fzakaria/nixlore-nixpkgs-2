From: "Lunarequest" <Lunarequest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Nuclear: Remove Package
Date: Mon, 25 Apr 2022 16:07:50 +0000
Message-ID: <170283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170283
X-GitHub-Login: Lunarequest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
This PR will remove the nuclear music player from nixpkgs. 

Nuclear is made by a person who goes by the moniker nukeop or nitehawk. Nukeop has actively behaved in a xenophobic and transphobic manner and has called maintainers of other project slurs and refused to integrate project due to the maintainer being transgender. I am requesting that nuclear be removed from the nixpkgs as this goes against the spirit of an inclusive community.Since this is a very clear cut situation of the lead dev being openly against minorities, I believe the package should be removed.

This is a thread by a ex-user of nuclear about this developer: https://twitter.com/plsheadpats/status/1486975900021313536

Attached are two images of interactions that I in the past have had with nukeop while I maintained the flathub and AUR packages.

![nukeop_anti_trans](https://user-images.githubusercontent.com/30698906/165124574-09d9bdc5-14b6-4ebd-9d29-90630522eff3.png)
![againstBLM](https://user-images.githubusercontent.com/30698906/165124581-a061e13a-439f-46a5-abd3-7090ca5aad37.png)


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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/170283
base-commit: 88dd6033ee87c82323cb0e26db579600f9649f3e
