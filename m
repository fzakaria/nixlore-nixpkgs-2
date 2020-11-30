From: "Nicholas von Klitzing" <nicholas.v.klitzing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] Fixed etebase formatting
Date: Mon, 30 Nov 2020 21:28:51 +0000
Message-ID: <105496.patch.7aee44c89166@nixpkgs.nixlore.dev>
In-Reply-To: <105496@nixpkgs.nixlore.dev>
References: <105496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105496/commits/7aee44c8916698d11eb742c8fcf98eddfde8a0ee
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/etebase/default.nix        | 32 +++++++++----------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/etebase/default.nix b/pkgs/development/python-modules/etebase/default.nix
index a73b4a379d68..617697f60f3f 100644
--- a/pkgs/development/python-modules/etebase/default.nix
+++ b/pkgs/development/python-modules/etebase/default.nix
@@ -1,15 +1,15 @@
-{ lib,
-  wheel,
-  rustPlatform,
-  pipInstallHook,
-  setuptools-rust,
-  python,
-  msgpack,
-  requests,
-  openssl,
-  perl,
-  rustfmt,
-  fetchFromGitHub
+{ lib
+, wheel
+, rustPlatform
+, pipInstallHook
+, setuptools-rust
+, python
+, msgpack
+, requests
+, openssl
+, perl
+, rustfmt
+, fetchFromGitHub
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage rec {
     fetchSubmodules = true;
   };
 
-    
+
   cargoSha256 = "0w8ypl6kj1mf6ahbdiwbd4jw6ldxdaig47zwk91jjsww5lbyx4lf";
 
   nativeBuildInputs = [
@@ -43,7 +43,7 @@ rustPlatform.buildRustPackage rec {
 
   doCheck = false;
   doInstallCheck = true;
-  
+
   buildPhase = ''
     ${python.interpreter} setup.py bdist_wheel
   '';
@@ -56,7 +56,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://www.etebase.com/";
     description = "A Python client library for Etebase";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ 3699n ];
+    maintainers = with maintainers; [ _3699n ];
   };
-  
+
 }
