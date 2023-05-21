From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.nodeenv: 1.7.0 -> 1.8.0
Date: Sun, 21 May 2023 04:35:28 +0000
Message-ID: <233150.patch.6ddfdf16adbf@nixpkgs.nixlore.dev>
In-Reply-To: <233150@nixpkgs.nixlore.dev>
References: <233150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233150/commits/6ddfdf16adbf3bde8306efbacae116f12577c54f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nodeenv/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/nodeenv/default.nix b/pkgs/development/python-modules/nodeenv/default.nix
index ae0259788fd3..512c011a8e33 100644
--- a/pkgs/development/python-modules/nodeenv/default.nix
+++ b/pkgs/development/python-modules/nodeenv/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "nodeenv";
-  version = "1.7.0";
+  version = "1.8.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -19,8 +19,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "ekalinin";
     repo = pname;
-    rev = version;
-    hash = "sha256-X30PUiOMT/vXqmdSJKHTNNA8aLWavCUaKa7LzqkdLrk=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-aW/aNZbFXfP4bF/Nlvv419IDfaJRA1pJYM7awj+6Hz0=";
   };
 
   propagatedBuildInputs = [
