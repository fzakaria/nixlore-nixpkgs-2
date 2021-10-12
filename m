From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_pkgsStatic.llvmPackages=5F{5,6,7}.compiler-rt:_fix_?= =?utf-8?q?musl_patches_after_c=E2=80=A6?=
Date: Tue, 12 Oct 2021 18:59:25 +0000
Message-ID: <141397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141397
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…yclades backport

Commit 199b7c50 "compiler-rt: remove <cyclades.h> from libsanitizer"
broke conditional conditional musl patches.

The change rebases them to drop cyclades.h related hunks.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141397
base-commit: 78c584e0c0a6d05b2241b652c62166a56208a175
