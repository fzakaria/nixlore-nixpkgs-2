From: "henriquealbert" <henriquealbert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] meteor: 2.7.3 -> 2.11.0
Date: Thu, 23 Mar 2023 16:40:32 +0000
Message-ID: <222761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222761
X-GitHub-Login: henriquealbert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Updating the version to the latest released version, https://docs.meteor.com/changelog.html#v211020230302
- Updated the sha's.

The sha was gotten by downloading the files at:
- https://static.meteor.com/packages-bootstrap/2.11.0/meteor-bootstrap-os.linux.x86_64.tar.gz
- https://static.meteor.com/packages-bootstrap/2.11.0/meteor-bootstrap-os.osx.x86_64.tar.gz
- https://static.meteor.com/packages-bootstrap/2.11.0/meteor-bootstrap-os.osx.arm64.tar.gz
and running sha256sum on it.

- Added support for aarch64-darwin
- Updated new static meteor domain name, please check: https://forums.meteor.com/t/maxcdn-end-of-lifecycle-new-meteor-domain-name/59260

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/222761
base-commit: 76786cd4fc7b52d842d2d3813163167867eca0f0
