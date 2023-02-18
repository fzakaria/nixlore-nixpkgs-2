From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: add missing libucontext buildInput for pkgsMusl.gccgo12
Date: Sat, 18 Feb 2023 22:47:22 +0000
Message-ID: <217022.patch.3a2b7bd7d7fe@nixpkgs.nixlore.dev>
In-Reply-To: <217022@nixpkgs.nixlore.dev>
References: <217022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217022/commits/3a2b7bd7d7fe535a6315d087962989a0c839bb21
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/12/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/gcc/12/default.nix b/pkgs/development/compilers/gcc/12/default.nix
index 63168968cd6b..cb3b0ba5ca2d 100644
--- a/pkgs/development/compilers/gcc/12/default.nix
+++ b/pkgs/development/compilers/gcc/12/default.nix
@@ -165,6 +165,7 @@ let majorVersion = "12";
         lib
         libcCross
         libmpc
+        libucontext
         libxcrypt
         mpfr
         name
