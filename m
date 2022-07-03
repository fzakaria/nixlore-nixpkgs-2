From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] fix trailing whitespace
Date: Sun, 03 Jul 2022 18:11:31 +0000
Message-ID: <180030.patch.d1100977673b@nixpkgs.nixlore.dev>
In-Reply-To: <180030@nixpkgs.nixlore.dev>
References: <180030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180030/commits/d1100977673b8af12d1bffd0cc4b4b822d559565
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/cross-compilation.chapter.md | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
index 2d03f876b112..3cef3a92ed51 100644
--- a/doc/stdenv/cross-compilation.chapter.md
+++ b/doc/stdenv/cross-compilation.chapter.md
@@ -45,23 +45,23 @@ The exact schema these fields follow is a bit ill-defined due to a long and conv
 `config`
 
 : This is a 3-, 4-, or 5-component shorthand for the platform.
- 
+
   Format:
-  
+
   - `[cpu]-[vendor]-[os]`
   - `[cpu]-[vendor]-[os]-[abi]`
   - `[cpu]-[vendor]-[os]-[libc][abi]`
 
   :::{.note}
   There is no hyphen separating the `[libc]` field from the `[abi]` field.
-  :::  
+  :::
 
   Examples:
-  
+
   - `aarch64-apple-darwin14`
   - `x86_64-unknown-linux-gnux32`
   - `mips64el-unknown-linux-muslabin32`
-  
+
   This is a standard format [pioneered by autoconf](https://www.gnu.org/software/autoconf/manual/autoconf-2.65/html_node/System-Type.html#System-Type) and [adopted by LLVM](https://clang.llvm.org/docs/CrossCompilation.html#target-triple).
   It is strictly more informative than the platform string `[cpu]-[os]` used by Nix.
   <!-- TODO: link to a specification of the platform string used by Nix in the Nix manual, once such a thing exists -->
