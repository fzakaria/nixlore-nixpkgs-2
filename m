From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell.packages.ghc96.foundation: remove build patch
Date: Thu, 06 Jul 2023 06:31:13 +0000
Message-ID: <241829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241829
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The patch does not apply to foundation-0.0.30, because it already contains a build fix for ghc-9.6.x.

(Note: Upstream fixed the issue by removing `instance Bifunctor Tuple2` rather than adding `instance Functor (Tuple2 a)`.)

cc: @TristanCacqueray @sternenseemann

###### Things done

- [x] Built under NixOS on platform `x86_64-linux`.
- [x] Tested with `nix build .#haskell.packages.ghc96.foundation`.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/241829
base-commit: a7d6a9118423c314a7b199c9f7dd3d231be796e8
