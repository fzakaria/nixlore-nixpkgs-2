From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] python310Packages.sqlparse: fix eval w/o aliases
Date: Fri, 29 Sep 2023 03:11:30 +0000
Message-ID: <257949.patch.1c404b04494e@nixpkgs.nixlore.dev>
In-Reply-To: <257949@nixpkgs.nixlore.dev>
References: <257949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257949/commits/1c404b04494e0b009418c79f382c7be233226c14
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sqlparse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlparse/default.nix b/pkgs/development/python-modules/sqlparse/default.nix
index e472c64a8f95..795647098caf 100644
--- a/pkgs/development/python-modules/sqlparse/default.nix
+++ b/pkgs/development/python-modules/sqlparse/default.nix
@@ -10,7 +10,7 @@
 , django
 , django_4
 , django-silk
-, pgadmin
+, pgadmin4
 }:
 
 buildPythonPackage rec {
@@ -35,7 +35,7 @@ buildPythonPackage rec {
   '';
 
   passthru.tests = {
-    inherit django django_4 django-silk pgadmin;
+    inherit django django_4 django-silk pgadmin4;
   };
 
   meta = with lib; {
