From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgs/stdenv/linux: add powerpc64 bootstrap files
Date: Thu, 09 Jun 2022 08:10:20 +0000
Message-ID: <177001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177001
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Adds powerpc64 bootstrap files to linux' stdenv, so that nixpkgs is usable from a powerpc64 machine, or using `emulatedSystems = [ "powerpc64-linux" ];`.

I'm not sure I got the hashes right the first time, so they might need to be updated the tarballs are uploaded. I'm not sure how to test it while we are missing the uploads.

###### Things done

- Built on platform(s)
  - [ ] emulated system
  - [ ] native
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/177001
base-commit: 0b59d075675dc28bf9ebab466033280096c8d4fe
