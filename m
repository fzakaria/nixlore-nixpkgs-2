From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.tornado_5: 5.1.1 -> 6.1
Date: Thu, 20 Jan 2022 21:16:11 +0000
Message-ID: <155946.patch.13b2c958ccae@nixpkgs.nixlore.dev>
In-Reply-To: <155946@nixpkgs.nixlore.dev>
References: <155946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155946/commits/13b2c958ccaeb9e114a8016979076ad0e09557f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tornado/5.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tornado/5.nix b/pkgs/development/python-modules/tornado/5.nix
index 2f3ba5c1c2aa..cd1c6627ae90 100644
--- a/pkgs/development/python-modules/tornado/5.nix
+++ b/pkgs/development/python-modules/tornado/5.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "tornado";
-  version = "5.1.1";
+  version = "6.1";
   disabled = isPy27;
 
   # We specify the name of the test files to prevent
@@ -18,7 +18,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "4e5158d97583502a7e2739951553cbd88a72076f152b4b11b64b9a10c4c49409";
+    sha256 = "33c6e81d7bd55b468d2e793517c909b139960b6c790a60b7991b9b6b76fb9791";
   };
 
   __darwinAllowLocalNetworking = true;
