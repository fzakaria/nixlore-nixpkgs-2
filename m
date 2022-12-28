From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sqlalchemy: 1.4.41 -> 1.4.45
Date: Wed, 28 Dec 2022 21:53:37 +0000
Message-ID: <208159.patch.e30a8ca06cad@nixpkgs.nixlore.dev>
In-Reply-To: <208159@nixpkgs.nixlore.dev>
References: <208159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208159/commits/e30a8ca06cadad2e5aaa9ce25dbf10c2fac55c4c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sqlalchemy/sqlalchemy/releases/tag/rel_1_4_42
https://github.com/sqlalchemy/sqlalchemy/releases/tag/rel_1_4_43
https://github.com/sqlalchemy/sqlalchemy/releases/tag/rel_1_4_44
https://github.com/sqlalchemy/sqlalchemy/releases/tag/rel_1_4_45
---
 pkgs/development/python-modules/sqlalchemy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlalchemy/default.nix b/pkgs/development/python-modules/sqlalchemy/default.nix
index 7c842352eb02..989d0380f7a4 100644
--- a/pkgs/development/python-modules/sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy/default.nix
@@ -39,12 +39,12 @@
 
 buildPythonPackage rec {
   pname = "SQLAlchemy";
-  version = "1.4.41"; # TODO: check python3Packages.fastapi when updating to >= 1.4.42
+  version = "1.4.45"; # TODO: check python3Packages.fastapi when updating to >= 1.4.42
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ApL3DReX48VOhi5vMK5HQBRki8nHI+FKL9pzCtsKl5E=";
+    hash = "sha256-/WmFCGAJOj9p/v4KtW0EHt/f4YUQtT2aLq7LovFfp5U=";
   };
 
   nativeBuildInputs = lib.optionals (!isPyPy) [
