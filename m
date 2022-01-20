From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.tornado_4: 4.5.3 -> 6.1
Date: Thu, 20 Jan 2022 21:12:32 +0000
Message-ID: <155945.patch.76819c94fbbb@nixpkgs.nixlore.dev>
In-Reply-To: <155945@nixpkgs.nixlore.dev>
References: <155945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155945/commits/76819c94fbbb82f0945df8f3647bcf0b1a7f53db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tornado/4.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tornado/4.nix b/pkgs/development/python-modules/tornado/4.nix
index b4343b5d5ff6..cd1c6627ae90 100644
--- a/pkgs/development/python-modules/tornado/4.nix
+++ b/pkgs/development/python-modules/tornado/4.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "tornado";
-  version = "4.5.3";
+  version = "6.1";
   disabled = isPy27;
 
   # We specify the name of the test files to prevent
@@ -18,7 +18,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "02jzd23l4r6fswmwxaica9ldlyc2p6q8dk6dyff7j58fmdzf853d";
+    sha256 = "33c6e81d7bd55b468d2e793517c909b139960b6c790a60b7991b9b6b76fb9791";
   };
 
   __darwinAllowLocalNetworking = true;
