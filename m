From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openjdk/meta.nix: add powerpc64le-linux to platforms
Date: Sun, 03 Jul 2022 18:33:08 +0000
Message-ID: <180032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180032
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This commit adds `"powerpc64le-linux"` to the `platforms` list in `openjdk/meta.nix`, so users do not need to add `NIX_ALLOW_UNSUPPORTED=1` when building `jdk11` (and things which depend on it, like `chromium`) on `powerpc64le-linux`.

###### Things done

- Built on platform(s)
  - [X] powerpc64le-linux
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/180032
base-commit: 451cda9342b92941c03b3b91f5a0e0e2648cb563
