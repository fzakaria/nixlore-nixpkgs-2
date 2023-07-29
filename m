From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.zope-i18nmessageid: 5.1.1 -> 6.0.1
Date: Sat, 29 Jul 2023 13:21:58 +0000
Message-ID: <246044.patch.83a7b7de26e2@nixpkgs.nixlore.dev>
In-Reply-To: <246044@nixpkgs.nixlore.dev>
References: <246044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246044/commits/83a7b7de26e2f21cf4b15468f2e0a41bd7d58a94
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zopefoundation/zope.i18nmessageid/blob/6.0.1/CHANGES.rst
---
 .../python-modules/zope-i18nmessageid/default.nix          | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/zope-i18nmessageid/default.nix b/pkgs/development/python-modules/zope-i18nmessageid/default.nix
index ba6eebc63418..fa8f4c1a30ee 100644
--- a/pkgs/development/python-modules/zope-i18nmessageid/default.nix
+++ b/pkgs/development/python-modules/zope-i18nmessageid/default.nix
@@ -1,24 +1,21 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, six
 , zope_testrunner
 , unittestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "zope-i18nmessageid";
-  version = "5.1.1";
+  version = "6.0.1";
   format = "setuptools";
 
   src = fetchPypi {
     pname = "zope.i18nmessageid";
     inherit version;
-    hash = "sha256-R7djR7gOCytmxIbuZvP4bFdJOiB1uFqfuAJpD6cwvZI=";
+    hash = "sha256-LVvOb7MfHOoO+iZEZJvIZ9KXIwPx272f/vzlsuueAXY=";
   };
 
-  propagatedBuildInputs = [ six ];
-
   nativeCheckInputs = [
     unittestCheckHook
     zope_testrunner
