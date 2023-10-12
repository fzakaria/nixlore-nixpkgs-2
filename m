From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] python310Packages.imagecorruptions: opencv3 -> opencv4
Date: Thu, 12 Oct 2023 16:42:34 +0000
Message-ID: <260727.patch.2e252eacd1b9@nixpkgs.nixlore.dev>
In-Reply-To: <260727@nixpkgs.nixlore.dev>
References: <260727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260727/commits/2e252eacd1b92319dab835f5bf15a63bc2538b8e
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/imagecorruptions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/imagecorruptions/default.nix b/pkgs/development/python-modules/imagecorruptions/default.nix
index f3450d7df17d..64da1392047d 100644
--- a/pkgs/development/python-modules/imagecorruptions/default.nix
+++ b/pkgs/development/python-modules/imagecorruptions/default.nix
@@ -3,7 +3,7 @@
 , numpy
 , scikit-image
 , lib
-, opencv3
+, opencv4
 }:
 
 buildPythonPackage rec {
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     numpy
     scikit-image
-    opencv3
+    opencv4
   ];
 
   doCheck = false;
