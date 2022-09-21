From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.sqlobject: 3.9.1 -> 3.10.0
Date: Wed, 21 Sep 2022 04:37:55 +0000
Message-ID: <192182.patch.8302b9e9b391@nixpkgs.nixlore.dev>
In-Reply-To: <192182@nixpkgs.nixlore.dev>
References: <192182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192182/commits/8302b9e9b3917846aa792c501d2d1f618db52649
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sqlobject/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlobject/default.nix b/pkgs/development/python-modules/sqlobject/default.nix
index 817ba2dfc706..7e5715bc7b0e 100644
--- a/pkgs/development/python-modules/sqlobject/default.nix
+++ b/pkgs/development/python-modules/sqlobject/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "sqlobject";
-  version = "3.9.1";
+  version = "3.10.0";
   format = "setuptools";
 
   src = fetchPypi {
     pname = "SQLObject";
     inherit version;
-    sha256 = "45064184decf7f42d386704e5f47a70dee517d3e449b610506e174025f84d921";
+    sha256 = "sha256-i/wBFu8z/DS5Gtj00ZKrbuPsvqDH3O5GmbrknGbvJ7A=";
   };
 
   propagatedBuildInputs = [
