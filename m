From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libunistring: enableParallelChecking = false
Date: Sat, 21 Jan 2023 06:41:23 +0000
Message-ID: <211885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211885
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

enableParallelBuilding was disabled on 2018-09-09 in 4efd4053ed183 with a comment describing the test failures it caused.

doCheck was disabled afterward, on 2019-08-04 in c17058226ae76.

Since parallelism bug appears to be in the tests, let's disable parallel checking.

###### Things done

- Built on platform(s)
  - [x] mips64el-linux-gnuabin32, cross from powerpc64le-linux
  - [ ] x86_64-linux
  - [x] powerpc64le-linux
  - [ ] aarch64-linux
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/211885
base-commit: ae71dd9dc7a0f77393177e232f248c3255cbae36
