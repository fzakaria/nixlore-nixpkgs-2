From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.BTrees: 4.9.2 -> 4.10.0
Date: Thu, 10 Mar 2022 20:40:50 +0000
Message-ID: <163605.patch.fe6716c565df@nixpkgs.nixlore.dev>
In-Reply-To: <163605@nixpkgs.nixlore.dev>
References: <163605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163605/commits/fe6716c565df418d84911aa77109d4a3eebfc75b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/btrees/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/btrees/default.nix b/pkgs/development/python-modules/btrees/default.nix
index 49acee691cfa..8cd4e2cdc0fc 100644
--- a/pkgs/development/python-modules/btrees/default.nix
+++ b/pkgs/development/python-modules/btrees/default.nix
@@ -10,11 +10,11 @@
 
 buildPythonPackage rec {
   pname = "BTrees";
-  version = "4.9.2";
+  version = "4.10.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "d33323655924192c4ac998d9ee3002e787915d19c1e17a6baf47c9a63d9556e3";
+    sha256 = "sha256-1qsONBDQdNcVQkXW3GSTrobxtQvWCA0TEOuz7N6l3rY=";
   };
 
   propagatedBuildInputs = [
