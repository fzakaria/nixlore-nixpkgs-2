From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] cross-compilation.md: correct the authoritative source of config.sub
Date: Sun, 03 Jul 2022 18:11:29 +0000
Message-ID: <180030.patch.494a1fdec44e@nixpkgs.nixlore.dev>
In-Reply-To: <180030@nixpkgs.nixlore.dev>
References: <180030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180030/commits/494a1fdec44ebcdfc916673c326e525e45218172
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implements https://github.com/NixOS/nixpkgs/pull/180030/files#r934931579
---
 doc/stdenv/cross-compilation.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
index a47c5209614e..af94a9866814 100644
--- a/doc/stdenv/cross-compilation.chapter.md
+++ b/doc/stdenv/cross-compilation.chapter.md
@@ -48,7 +48,7 @@ The exact schema these fields follow is a bit ill-defined due to a long and conv
 
 In the 5-part form, this corresponds to `[cpu]-[vendor]-[os]-[libc][abi]`; note that there is no hyphen separating the `[libc]` field from the `[abi]` field. This format is strictly more informative than the "Nix system double", the format used by the nix interpreter.  This needs a better name than `config`!
 
-This field should be *canonicalized*.  The rules for canonicalizing a tuple are kept in the `config.sub` file in the source code for `autoconf`. The script is also available via the `gnu-config` package in nixpkgs.
+This field should be *canonicalized*.  The rules for canonicalizing a tuple are kept in the `config.sub` file in the source code for `gnu-config`.
 
 `parsed`
 
