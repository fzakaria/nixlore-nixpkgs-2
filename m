From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Mon, 19 Jun 2023 18:15:14 +0000
Message-ID: <238628.patch.ccc140e3cddd@nixpkgs.nixlore.dev>
In-Reply-To: <238628@nixpkgs.nixlore.dev>
References: <238628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238628/commits/ccc140e3cdddc5c74ba0030f0b9b59834d13c500
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/warble/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/warble/default.nix b/pkgs/development/python-modules/warble/default.nix
index 0fe0c71beaea..c2c930d0f0a5 100644
--- a/pkgs/development/python-modules/warble/default.nix
+++ b/pkgs/development/python-modules/warble/default.nix
@@ -1,9 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, gcc
 , cython
-, libcxx
 , boost
 , bluez
 }:
@@ -21,12 +19,10 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
-    gcc
     cython
   ];
 
   buildInputs = [
-    libcxx
     boost
     bluez
   ];
