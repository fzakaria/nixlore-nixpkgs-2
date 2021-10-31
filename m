From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nimPackages.spry: init at 0.9.0
Date: Sun, 31 Oct 2021 14:30:31 +0000
Message-ID: <144000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144000
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes new dependency packages:
- nimPackages.python:   1.2
- nimPackages.rocksdb:  0.2.0
- nimPackages.snappy:   0.1.0
- nimPackages.spryvm:   0.9.3
- nimPackages.stew:     0.1.0
- nimPackages.tempfile: 0.1.7
- nimPackages.ui:       0.9.4

###### Motivation for this change

> Spry borrows homoiconicity from Rebol and Lisp, free form syntax from Forth and Rebol, words of different types from Rebol, good data structure literal support from JavaScript and the general coding experience and style from Smalltalk. It also has a few ideas of its own, like an interesting argument passing mechanism and a relatively novel take on OO.

http://sprylang.se/

Tested against the examples at https://github.com/gokr/spry/tree/master/examples

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/144000
base-commit: 67e9f0551f9a5f53bc80d4abb2f9cbfcaacc3b81
