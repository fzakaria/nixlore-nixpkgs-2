From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/36] python3Packages.ndms2-client: 0.1.1 -> 0.1.2
Date: Wed, 01 Feb 2023 23:23:28 +0000
Message-ID: <214070.patch.3a2e5cbd82a5@nixpkgs.nixlore.dev>
In-Reply-To: <214070@nixpkgs.nixlore.dev>
References: <214070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214070/commits/3a2e5cbd82a5b913a01f2dd15fc16543278b95bf
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/foxel/python_ndms2_client/compare/0.1.1...0.1.2
---
 pkgs/development/python-modules/ndms2-client/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ndms2-client/default.nix b/pkgs/development/python-modules/ndms2-client/default.nix
index 92c5f392f4b7..feeb36737a8a 100644
--- a/pkgs/development/python-modules/ndms2-client/default.nix
+++ b/pkgs/development/python-modules/ndms2-client/default.nix
@@ -6,13 +6,15 @@
 
 buildPythonPackage rec {
   pname = "ndms2-client";
-  version = "0.1.1";
+  version = "0.1.2";
+
+  format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "foxel";
     repo = "python_ndms2_client";
     rev = version;
-    sha256 = "1sc39d10hm1y8xf3gdqzq1akrx94k590l106242j9bvfqyr8lrk9";
+    hash = "sha256-cM36xNLymg5Xph3bvbUGdAEmMABJ9y3/w/U8re6ZfB4=";
   };
 
   nativeCheckInputs = [
