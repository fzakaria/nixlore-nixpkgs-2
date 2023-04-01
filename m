From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.json-data-encoding:_0.11_=E2=86=92_0.?= =?utf-8?q?12.1?=
Date: Sat, 01 Apr 2023 04:48:14 +0000
Message-ID: <224168.patch.98ee323ad304@nixpkgs.nixlore.dev>
In-Reply-To: <224168@nixpkgs.nixlore.dev>
References: <224168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224168/commits/98ee323ad3048c94081bc9119dd55a39558c5671
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/json-data-encoding/bson.nix   | 2 ++
 .../development/ocaml-modules/json-data-encoding/default.nix | 5 +++--
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/json-data-encoding/bson.nix b/pkgs/development/ocaml-modules/json-data-encoding/bson.nix
index 46810ab1566b..c0d1a5260bc7 100644
--- a/pkgs/development/ocaml-modules/json-data-encoding/bson.nix
+++ b/pkgs/development/ocaml-modules/json-data-encoding/bson.nix
@@ -5,6 +5,8 @@ buildDunePackage {
 
   inherit (json-data-encoding) version src doCheck;
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [
     json-data-encoding
     ocplib-endian
diff --git a/pkgs/development/ocaml-modules/json-data-encoding/default.nix b/pkgs/development/ocaml-modules/json-data-encoding/default.nix
index 13b81d9c5271..ef89f7a205b7 100644
--- a/pkgs/development/ocaml-modules/json-data-encoding/default.nix
+++ b/pkgs/development/ocaml-modules/json-data-encoding/default.nix
@@ -2,13 +2,14 @@
 
 buildDunePackage rec {
   pname = "json-data-encoding";
-  version = "0.11";
+  version = "0.12.1";
   minimalOCamlVersion = "4.10";
+  duneVersion = "3";
   src = fetchFromGitLab {
     owner = "nomadic-labs";
     repo = "json-data-encoding";
     rev = "${version}";
-    sha256 = "sha256-4FNUU82sq3ylgw0lxHlwi1OV58NRRh9zJqE47YyQZSc=";
+    hash = "sha256-ticulOKiFNQIZNFOQE9UQOw/wqRfygQwLVIc4kkmwg4=";
   };
 
   propagatedBuildInputs = [
