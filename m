From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/38] python310Packages.hassil: 1.0.6 -> 1.2.5
Date: Wed, 02 Aug 2023 19:00:11 +0000
Message-ID: <246836.patch.14399c5cc147@nixpkgs.nixlore.dev>
In-Reply-To: <246836@nixpkgs.nixlore.dev>
References: <246836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246836/commits/14399c5cc1478bb1d1d68faaacad9976d468b7dc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/home-assistant/hassil/releases/tag/v1.1.0
https://github.com/home-assistant/hassil/releases/tag/v1.2.0
https://github.com/home-assistant/hassil/releases/tag/v1.2.1
https://github.com/home-assistant/hassil/releases/tag/v1.2.2
https://github.com/home-assistant/hassil/releases/tag/v1.2.3
https://github.com/home-assistant/hassil/releases/tag/v1.2.4
https://github.com/home-assistant/hassil/releases/tag/v1.2.5
---
 pkgs/development/python-modules/hassil/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hassil/default.nix b/pkgs/development/python-modules/hassil/default.nix
index 1b80c9a4986e..6059ce3cb5e6 100644
--- a/pkgs/development/python-modules/hassil/default.nix
+++ b/pkgs/development/python-modules/hassil/default.nix
@@ -13,7 +13,7 @@
 
 let
   pname = "hassil";
-  version = "1.0.6";
+  version = "1.2.5";
 in
 buildPythonPackage {
   inherit pname version;
@@ -21,7 +21,7 @@ buildPythonPackage {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-rCSVKFIkfPg2aYFwuYVLMxMO8S11dV8f4eckpFbNB3k=";
+    hash = "sha256-udOkZILoba2+eR8oSFThsB846COaIXawwRYhn261mCA=";
   };
 
   propagatedBuildInputs = [
