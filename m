From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openssl: run `make install` with -j$NIX_BUILD_CORES
Date: Fri, 27 Jan 2023 08:04:22 +0000
Message-ID: <212918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212918
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The kernel building derivation does the same thing.

Maybe it's time for `setup.sh` to learn `enableParallelInstall=true`?

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] powerpc64le-linux
  - [ ] aarch64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/212918
base-commit: 637a1f98b5589b41533783a54dcfb8142608d32d
