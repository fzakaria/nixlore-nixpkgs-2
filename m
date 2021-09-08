From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] python3Packages.tensorflow: metadata touch up
Date: Wed, 08 Sep 2021 05:35:25 +0000
Message-ID: <137069.patch.c6aaf3c14bc1@nixpkgs.nixlore.dev>
In-Reply-To: <137069@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069/commits/c6aaf3c14bc1e00ed4b6f45030c6c713c2128eed
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/development/python-modules/clang/common.nix | 2 +-
 pkgs/development/python-modules/gast/common.nix  | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/clang/common.nix b/pkgs/development/python-modules/clang/common.nix
index 238a22714592..82a75a6b01a4 100644
--- a/pkgs/development/python-modules/clang/common.nix
+++ b/pkgs/development/python-modules/clang/common.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   checkInputs = [ nose ];
 
   meta = with lib; {
-    description = "libclang python bindings";
+    description = "Libclang Python bindings";
     homepage    = "https://clang.llvm.org/";
     license     = licenses.ncsa;
     maintainers = with maintainers; [ samuela ];
diff --git a/pkgs/development/python-modules/gast/common.nix b/pkgs/development/python-modules/gast/common.nix
index f2cde13dc829..867534844119 100644
--- a/pkgs/development/python-modules/gast/common.nix
+++ b/pkgs/development/python-modules/gast/common.nix
@@ -20,8 +20,8 @@ buildPythonPackage rec {
   checkInputs = [ astunparse ];
 
   meta = with lib; {
-    description = "GAST provides a compatibility layer between the AST of various Python versions, as produced by ast.parse from the standard ast module.";
-    homepage = "https://github.com/serge-sans-paille/gast/";
+    description = "GAST provides a compatibility layer between the AST of various Python versions, as produced by ast.parse from the standard ast module";
+    homepage = "https://github.com/serge-sans-paille/gast";
     license = licenses.bsd3;
     maintainers = with maintainers; [ jyp cpcloud ];
   };
