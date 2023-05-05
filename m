From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.smpplib: 2.2.2 -> 2.2.3
Date: Fri, 05 May 2023 20:24:11 +0000
Message-ID: <230183.patch.7d314c57dace@nixpkgs.nixlore.dev>
In-Reply-To: <230183@nixpkgs.nixlore.dev>
References: <230183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230183/commits/7d314c57dace4a48b155541f8cf35c5b4ca0a2b5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/python-smpplib/python-smpplib/releases/tag/2.2.3
---
 pkgs/development/python-modules/smpplib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/smpplib/default.nix b/pkgs/development/python-modules/smpplib/default.nix
index b14887f5bdaf..92e14af59fc0 100644
--- a/pkgs/development/python-modules/smpplib/default.nix
+++ b/pkgs/development/python-modules/smpplib/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "smpplib";
-  version = "2.2.2";
+  version = "2.2.3";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-8hkec7JNupTyiJvy6hpgru9r1Dr9Pdu8Yy1+QdnzDkc=";
+    sha256 = "sha256-UhWpWwU40m8YlgDgmCsx2oKB90U81uKGLFsh4+EAIzE=";
   };
 
   propagatedBuildInputs = [
