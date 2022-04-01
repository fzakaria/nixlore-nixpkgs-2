From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.libthumbor: add missing input
Date: Fri, 01 Apr 2022 11:50:56 +0000
Message-ID: <166806.patch.00b41eee6bf6@nixpkgs.nixlore.dev>
In-Reply-To: <166806@nixpkgs.nixlore.dev>
References: <166806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166806/commits/00b41eee6bf6cf05390b46ad6c811cba91fafe1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libthumbor/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/libthumbor/default.nix b/pkgs/development/python-modules/libthumbor/default.nix
index 2d953d863de1..0fdb4c4fab94 100644
--- a/pkgs/development/python-modules/libthumbor/default.nix
+++ b/pkgs/development/python-modules/libthumbor/default.nix
@@ -4,6 +4,7 @@
 , django
 , six
 , pycrypto
+, pythonOlder
 }:
 
 buildPythonPackage rec {
@@ -19,7 +20,7 @@ buildPythonPackage rec {
   };
 
   buildInputs = [
-    django 
+    django
   ];
 
   propagatedBuildInputs = [
