From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python310Packages.aioesphomeapi: 15.0.0 -> 15.1.1
Date: Fri, 09 Jun 2023 08:46:40 +0000
Message-ID: <236811.patch.7262f3dbf131@nixpkgs.nixlore.dev>
In-Reply-To: <236811@nixpkgs.nixlore.dev>
References: <236811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236811/commits/7262f3dbf131a5b5aff73ce73d5eb1ae77407fdf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/esphome/aioesphomeapi/compare/refs/tags/v15.0.0...v15.1.1

Changelog: https://github.com/esphome/aioesphomeapi/releases/tag/v15.1.1
---
 pkgs/development/python-modules/aioesphomeapi/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioesphomeapi/default.nix b/pkgs/development/python-modules/aioesphomeapi/default.nix
index aac3aaca8f05..e325d5b541ba 100644
--- a/pkgs/development/python-modules/aioesphomeapi/default.nix
+++ b/pkgs/development/python-modules/aioesphomeapi/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , async-timeout
+, chacha20poly1305-reuseable
 , mock
 , noiseprotocol
 , protobuf
@@ -13,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "aioesphomeapi";
-  version = "15.0.0";
+  version = "15.1.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.9";
@@ -22,11 +23,12 @@ buildPythonPackage rec {
     owner = "esphome";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-OHA3z21xrVQZCsjzTvB3j1w2CiZUeiaKB85M6P/x6F4=";
+    hash = "sha256-pdG/yfrGWMu85WXA7CXrmK2FXc+x3e/RNPXCWIEn8n8=";
   };
 
   propagatedBuildInputs = [
     async-timeout
+    chacha20poly1305-reuseable
     noiseprotocol
     protobuf
     zeroconf
