From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.zope-component: 5.1.0 -> 6.0
Date: Fri, 28 Jul 2023 01:49:31 +0000
Message-ID: <245808.patch.0da71c3f1639@nixpkgs.nixlore.dev>
In-Reply-To: <245808@nixpkgs.nixlore.dev>
References: <245808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245808/commits/0da71c3f163913f706710cb237b86c6bb40aeddd
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zopefoundation/zope.component/blob/6.0/CHANGES.rst
---
 pkgs/development/python-modules/zope-component/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zope-component/default.nix b/pkgs/development/python-modules/zope-component/default.nix
index 3903b2fa3d86..93373d8a310e 100644
--- a/pkgs/development/python-modules/zope-component/default.nix
+++ b/pkgs/development/python-modules/zope-component/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage rec {
   pname = "zope-component";
-  version = "5.1.0";
+  version = "6.0";
   format = "setuptools";
 
   src = fetchPypi {
     pname = "zope.component";
     inherit version;
-    hash = "sha256-pQj5/vG29ShkYtM0DNif+rXHiZ3KBAEzcjnLa6fGuwo=";
+    hash = "sha256-mgoEcq0gG5S0/mdBzprCwwuLsixRYHe/A2kt7E37aQY=";
   };
 
   propagatedBuildInputs = [
