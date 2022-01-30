From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rubyPackages.addressable: 2.4.0 -> 2.8.0
Date: Sun, 30 Jan 2022 15:20:41 +0000
Message-ID: <157406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157406
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes CVE-2021-32740
https://github.com/sporkmonger/addressable/blob/addressable-2.8.0/CHANGELOG.md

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  27 packages built:

- rubyPackages.addressable
- rubyPackages.data_objects
- rubyPackages.do_sqlite3
- rubyPackages.github-pages
- rubyPackages.github-pages-health-check
- rubyPackages.jekyll-gist
- rubyPackages.jekyll-github-metadata
- rubyPackages.octokit
- rubyPackages.sawyer
- rubyPackages_3_0.addressable
- rubyPackages_3_0.data_objects
- rubyPackages_3_0.do_sqlite3
- rubyPackages_3_0.github-pages
- rubyPackages_3_0.github-pages-health-check
- rubyPackages_3_0.jekyll-gist
- rubyPackages_3_0.jekyll-github-metadata
- rubyPackages_3_0.octokit
- rubyPackages_3_0.sawyer
- rubyPackages_3_1.addressable
- rubyPackages_3_1.data_objects
- rubyPackages_3_1.do_sqlite3
- rubyPackages_3_1.github-pages
- rubyPackages_3_1.github-pages-health-check
- rubyPackages_3_1.jekyll-gist
- rubyPackages_3_1.jekyll-github-metadata
- rubyPackages_3_1.octokit
- rubyPackages_3_1.sawyer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/157406
base-commit: 453a3baba2a5b4daf0638ad9eafd91e7d8d74068
