From: "JayRovacsek" <JayRovacsek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] plaso: init at 20230311
Date: Tue, 04 Apr 2023 03:30:44 +0000
Message-ID: <224579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224579
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request includes a range of dependencies as new python package additions to support plaso deployment at most recent versions.
Further to these packages, a minor fix has been applied against `pyxattr` so that it may be built on darwin hosts successfully

###### Description of changes

Plaso, or super timeline all the things, is a Python-based engine used by several tools for automatic creation of timelines. Plaso default behavior is to create super timelines but it also supports creating more [targeted timelines](http://blog.kiddaland.net/2013/02/targeted-timelines-part-i.html).
Homepage: https://github.com/log2timeline/plaso

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [X] aarch64-linux
  - [X] x86_64-darwin
  - [X] aarch64-darwin
- [X] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [X] Tested, as applicable:
  -  [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests) - a small number of tests/checks are disabled but limited in scope for this pull request
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. (`x86_64-linux`, `aarch64-darwin` and `aarch64-linux`. `x86_64-darwin` is pending)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224579
base-commit: a8eea70935e20e1bfcfba27eb0a884ac8fd1bdb2
