From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] python311Packages.zeroconf: 0.106.0 -> 0.107.0
Date: Thu, 14 Sep 2023 00:04:35 +0000
Message-ID: <255038.patch.202702b28e13@nixpkgs.nixlore.dev>
In-Reply-To: <255038@nixpkgs.nixlore.dev>
References: <255038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255038/commits/202702b28e1312907141b1854d88be033732ea90
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jstasiak/python-zeroconf/compare/refs/tags/0.106.0...0.107.0

Changelog: https://github.com/python-zeroconf/python-zeroconf/releases/tag/0.107.0
---
 pkgs/development/python-modules/zeroconf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zeroconf/default.nix b/pkgs/development/python-modules/zeroconf/default.nix
index 5553eb5b5afa..ec7ea720006c 100644
--- a/pkgs/development/python-modules/zeroconf/default.nix
+++ b/pkgs/development/python-modules/zeroconf/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "zeroconf";
-  version = "0.106.0";
+  version = "0.107.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "jstasiak";
     repo = "python-zeroconf";
     rev = "refs/tags/${version}";
-    hash = "sha256-/R/BI3GsdDg3pZxdiw8QP4HAs9cgXfLCDX8DjplHdqQ=";
+    hash = "sha256-nRu/Mb+6tnrEAp/vEIjzY2Wnib64ctmbdVdTBoiuIAY=";
   };
 
   nativeBuildInputs = [
