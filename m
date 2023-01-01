From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rubyPackages.nokogiri: 1.13.9 -> 1.13.10
Date: Sun, 01 Jan 2023 10:47:24 +0000
Message-ID: <208601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208601
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Fixes CVE-2022-23476.

https://github.com/sparklemotion/nokogiri/releases/tag/v1.13.10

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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  54 packages built:

- rubyPackages.actionview
- rubyPackages.cocoapods-coverage
- rubyPackages.cocoapods-testing
- rubyPackages.github-pages
- rubyPackages.html-pipeline
- rubyPackages.jbuilder
- rubyPackages.jekyll-mentions
- rubyPackages.jekyll-webmention_io
- rubyPackages.jemoji
- rubyPackages.loofah
- rubyPackages.nokogiri
- rubyPackages.rails-dom-testing
- rubyPackages.rails-html-sanitizer
- rubyPackages.reverse_markdown
- rubyPackages.slather
- rubyPackages.solargraph
- rubyPackages.webmention
- rubyPackages.xctasks
- rubyPackages_3_0.actionview
- rubyPackages_3_0.cocoapods-coverage
- rubyPackages_3_0.cocoapods-testing
- rubyPackages_3_0.github-pages
- rubyPackages_3_0.html-pipeline
- rubyPackages_3_0.jbuilder
- rubyPackages_3_0.jekyll-mentions
- rubyPackages_3_0.jekyll-webmention_io
- rubyPackages_3_0.jemoji
- rubyPackages_3_0.loofah
- rubyPackages_3_0.nokogiri
- rubyPackages_3_0.rails-dom-testing
- rubyPackages_3_0.rails-html-sanitizer
- rubyPackages_3_0.reverse_markdown
- rubyPackages_3_0.slather
- rubyPackages_3_0.solargraph
- rubyPackages_3_0.webmention
- rubyPackages_3_0.xctasks
- rubyPackages_3_1.actionview
- rubyPackages_3_1.cocoapods-coverage
- rubyPackages_3_1.cocoapods-testing
- rubyPackages_3_1.github-pages
- rubyPackages_3_1.html-pipeline
- rubyPackages_3_1.jbuilder
- rubyPackages_3_1.jekyll-mentions
- rubyPackages_3_1.jekyll-webmention_io
- rubyPackages_3_1.jemoji
- rubyPackages_3_1.loofah
- rubyPackages_3_1.nokogiri
- rubyPackages_3_1.rails-dom-testing
- rubyPackages_3_1.rails-html-sanitizer
- rubyPackages_3_1.reverse_markdown
- rubyPackages_3_1.slather
- rubyPackages_3_1.solargraph
- rubyPackages_3_1.webmention
- rubyPackages_3_1.xctasks

---
GitHub: https://github.com/NixOS/nixpkgs/pull/208601
base-commit: 1ca08d4c638a89f2c82bec993f9ca4893faf3241
