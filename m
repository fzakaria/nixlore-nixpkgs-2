From: "hulr" <hulr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocs-material: 9.1.13 -> 9.1.20
Date: Sun, 13 Aug 2023 18:58:21 +0000
Message-ID: <248959.patch.928926a41a41@nixpkgs.nixlore.dev>
In-Reply-To: <248959@nixpkgs.nixlore.dev>
References: <248959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248959/commits/928926a41a41d69c5da2d6128c52c6f421d6c89a
X-GitHub-Login: hulr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/squidfunk/mkdocs-material/releases/tag/9.1.20
---
 pkgs/development/python-modules/mkdocs-material/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-material/default.nix b/pkgs/development/python-modules/mkdocs-material/default.nix
index 7f45b1ecc7ae..a524680efa5a 100644
--- a/pkgs/development/python-modules/mkdocs-material/default.nix
+++ b/pkgs/development/python-modules/mkdocs-material/default.nix
@@ -1,5 +1,4 @@
 { lib
-, callPackage
 , buildPythonPackage
 , fetchFromGitHub
 , colorama
@@ -19,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "mkdocs-material";
-  version = "9.1.13";
+  version = "9.1.20";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -28,7 +27,7 @@ buildPythonPackage rec {
     owner = "squidfunk";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-S+cCNcQR8Y1UGj+4Nfy9Z10N/9PRq13fSeR2YFntxWI=";
+    hash = "sha256-g1GULyKdIwKALIzfrNw9Lt1mewBU5onAtCxo3TkXaxw=";
   };
 
   nativeBuildInputs = [
