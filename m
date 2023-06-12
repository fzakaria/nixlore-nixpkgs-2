From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mesa: fix build when there are no `$out/lib/libVkLayer*` files
Date: Mon, 12 Jun 2023 10:37:52 +0000
Message-ID: <237333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237333
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This commit adds the `nullglob` workaround to yet another `mv -t` line in mesa's `installPhase` in order to fix the build on platforms (like powerpc64le) where no `$out/lib/libVkLayer*` files are produced.

###### Things done

- Built on platform(s)
  - [x] powerpc64le-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/237333
base-commit: ed551f4ecf4cb0989c1249619ffc5a6e59608152
