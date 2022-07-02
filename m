From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.splinter: 0.18.0 -> 0.18.1
Date: Sat, 02 Jul 2022 13:26:10 +0000
Message-ID: <179903.patch.e57322d34e7c@nixpkgs.nixlore.dev>
In-Reply-To: <179903@nixpkgs.nixlore.dev>
References: <179903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179903/commits/e57322d34e7c6728e42353681c830430f795e357
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/splinter/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/splinter/default.nix b/pkgs/development/python-modules/splinter/default.nix
index 2b4cef2e30f8..d4fef974fc01 100644
--- a/pkgs/development/python-modules/splinter/default.nix
+++ b/pkgs/development/python-modules/splinter/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "splinter";
-  version = "0.18.0";
+  version = "0.18.1";
 
   disabled = isPy27;
 
@@ -22,8 +22,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "cobrateam";
     repo = "splinter";
-    rev = version;
-    hash = "sha256-kJ5S/fBesaxTbxCQ0yBR30+CfCV6U5jgbfDZA7eF6ac=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-5d39e9omc223ugBfVMIsMZh8+NPVxc6q7p2gwZ0fF0o=";
   };
 
   propagatedBuildInputs = [
