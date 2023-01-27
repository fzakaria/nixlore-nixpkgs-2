From: "Sam Rose" <sam@floxdev.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pysimdjson: alejandra formatting
Date: Fri, 27 Jan 2023 02:37:59 +0000
Message-ID: <212882.patch.a9bac44f96e9@nixpkgs.nixlore.dev>
In-Reply-To: <212882@nixpkgs.nixlore.dev>
References: <212882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212882/commits/a9bac44f96e9270e0843833977126fac551d8555
X-GitHub-Login: samrose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysimdjson/default.nix      | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pysimdjson/default.nix b/pkgs/development/python-modules/pysimdjson/default.nix
index 42a1fa015491..6dfbda2a435e 100644
--- a/pkgs/development/python-modules/pysimdjson/default.nix
+++ b/pkgs/development/python-modules/pysimdjson/default.nix
@@ -1,5 +1,10 @@
-{ lib, stdenv, python3Packages, fetchFromGitHub, simdjson }:
-
+{
+  lib,
+  stdenv,
+  python3Packages,
+  fetchFromGitHub,
+  simdjson,
+}:
 python3Packages.buildPythonPackage rec {
   pname = "pysimdjson";
   version = "5.0.2";
@@ -12,17 +17,16 @@ python3Packages.buildPythonPackage rec {
   };
 
   buildInputs = [
-      simdjson
+    simdjson
   ];
 
   doCheck = false;
-  
+
   meta = with lib; {
     description = "pysimdjson";
     homepage = "https://pysimdjson.tkte.ch/";
-    maintainers = with maintainers; [ samrose ];
+    maintainers = with maintainers; [samrose];
     license = licenses.mit;
     platforms = platforms.linux;
   };
-
-}
\ No newline at end of file
+}
