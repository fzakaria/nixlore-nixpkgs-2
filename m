From: "snpschaaf" <snpschaaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Bump mkdocs material
Date: Tue, 29 Nov 2022 12:49:06 +0000
Message-ID: <203592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203592
X-GitHub-Login: snpschaaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Added new pkg [python3Packages.hatch-requirements-txt: init at 0.2.0](https://github.com/NixOS/nixpkgs/commit/5273b911213a7f042d0be30a0b11ac521686d3b9)

Version bumps:
* [python3Packages.mkdocs: 1.3.0 -> 1.4.2](https://github.com/NixOS/nixpkgs/commit/30832a35e45ef584145ecd812e1aef1e602b2ba2)
* [python3Packages.mkdocs-material-extensions: 1.0.3 -> 1.1.1](https://github.com/NixOS/nixpkgs/commit/ea4c6ba64eb17456c14f1bca707726b6745102e3)
* [python3Packages.mkdocs-material: 8.4.3 -> 8.5.10](https://github.com/NixOS/nixpkgs/commit/d3f0aa1b0a807d267313d3b9422f499230b22da0)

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/203592
base-commit: 343ea4052c014657981f19b267e16122de4264e6
