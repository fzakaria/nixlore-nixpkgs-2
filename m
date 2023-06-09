From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python311Packages.aioesphomeapi: 14.0.0 -> 14.1.0
Date: Fri, 09 Jun 2023 08:46:37 +0000
Message-ID: <236811.patch.c7314031abaf@nixpkgs.nixlore.dev>
In-Reply-To: <236811@nixpkgs.nixlore.dev>
References: <236811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236811/commits/c7314031abaf0658e7f076cc252ad04ba31acb89
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/esphome/aioesphomeapi/compare/refs/tags/v14.0.0...v14.1.0

Changelog: https://github.com/esphome/aioesphomeapi/releases/tag/v14.1.0
---
 pkgs/development/python-modules/aioesphomeapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioesphomeapi/default.nix b/pkgs/development/python-modules/aioesphomeapi/default.nix
index 2646357e3849..31dd3d3fa61f 100644
--- a/pkgs/development/python-modules/aioesphomeapi/default.nix
+++ b/pkgs/development/python-modules/aioesphomeapi/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "aioesphomeapi";
-  version = "14.0.0";
+  version = "14.1.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.9";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "esphome";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-OfePBnTRPFyRtN1JH00540aqPEf4K/M4us6x1FbJ/Bk=";
+    hash = "sha256-A0uTtJm5FV1m9gLOHOJNZ8ew08DujwyyuqzSRZzhWlk=";
   };
 
   propagatedBuildInputs = [
