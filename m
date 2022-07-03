From: "Adam Joseph" <54836058+amjoseph-nixpkgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] Update doc/stdenv/cross-compilation.chapter.md
Date: Sun, 03 Jul 2022 18:11:24 +0000
Message-ID: <180030.patch.35475b81b8f8@nixpkgs.nixlore.dev>
In-Reply-To: <180030@nixpkgs.nixlore.dev>
References: <180030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180030/commits/35475b81b8f8c1603a3e3b544bb8e7f527d9a83b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: sternenseemann <sternenseemann@systemli.org>
---
 doc/stdenv/cross-compilation.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
index 60bfdf712e8b..86bce11a0a6a 100644
--- a/doc/stdenv/cross-compilation.chapter.md
+++ b/doc/stdenv/cross-compilation.chapter.md
@@ -51,7 +51,7 @@ The exact schema these fields follow is a bit ill-defined due to a long and conv
 1. Autoconf has multiple `[cpu]` fields for 32-bit x86 systems (`i386-`, `i486-`, `i586-`, and `i686-`).  Multiarch uses `i386-` for all of them.
 2. The 32-bit ARM ABI for systems with hardware floating point is incompatible with the ABI for systems without floating point.  Autoconf tuples use the same tuples (`arm-*-*eabi`) for both of these ABIs; multiarch distinguishes between them as `arm-*-*eabi` and `arm-*-*eabihf`.
 
-This field should be *canonicalized*.  The rules for canonicalizing a tuple are kept in the `config.guess` file in the source code for `autoconf`.
+This field should be *canonicalized*.  The rules for canonicalizing a tuple are kept in the `config.sub` file in the source code for `autoconf`. The script is also available via the `gnu-config` package in nixpkgs.
 
 `parsed`
 
