From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.pytapo: 3.1.7 -> 3.1.13
Date: Wed, 24 May 2023 05:14:55 +0000
Message-ID: <233738.patch.44f1205e994f@nixpkgs.nixlore.dev>
In-Reply-To: <233738@nixpkgs.nixlore.dev>
References: <233738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233738/commits/44f1205e994f6e35c11048cef07e16ba7b829620
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytapo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytapo/default.nix b/pkgs/development/python-modules/pytapo/default.nix
index 525bd76ef3b1..1907cdb630d0 100644
--- a/pkgs/development/python-modules/pytapo/default.nix
+++ b/pkgs/development/python-modules/pytapo/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage rec {
   pname = "pytapo";
-  version = "3.1.7";
+  version = "3.1.13";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-e5XeXPwf2QSZ/xgaPBPoRBaTvC8oNYI9/b190wSI4oQ=";
+    hash = "sha256-fuColL2POq9hGL53oxPGZri5m1AqBPwdggCt6i4RM/Q=";
   };
 
   propagatedBuildInputs = [
