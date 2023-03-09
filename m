From: "x418" <x418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pasystray: 0.7.1 -> 0.8.2
Date: Thu, 09 Mar 2023 17:51:55 +0000
Message-ID: <220365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220365
X-GitHub-Login: x418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

pasystray has had new [releases](https://github.com/christophgysin/pasystray/releases) since 2019. I have been using 0.8.2 with the [patches from debian](https://sources.debian.org/data/main/p/pasystray/0.8.1-1/debian/patches/) on my machine (via an overlay) and thought of sending this PR to update the upstream package too.

Followed the [Submitting Changes](https://nixos.org/manual/nixpkgs/stable/#chap-submitting-changes) guidelines.

###### Things done

* Additionally, removed the wayland patch as debian has a newer patch based on [this comment](https://github.com/christophgysin/pasystray/issues/90#issuecomment-636364122). So, cleaned up that too & updated the derivation.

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
![image](https://user-images.githubusercontent.com/29794224/224113047-a43f4565-e757-466e-8f01-cb3e61702ac8.png)

- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/220365
base-commit: 9c82602247a58de900df71fdcc0cfdae2bf29189
