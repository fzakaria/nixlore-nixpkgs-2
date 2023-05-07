From: "rowanG077" <goemansrowan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudcompare: fix missing libxt pcl plugins
Date: Sun, 07 May 2023 22:37:25 +0000
Message-ID: <230587.patch.6fbf585d7e96@nixpkgs.nixlore.dev>
In-Reply-To: <230587@nixpkgs.nixlore.dev>
References: <230587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230587/commits/6fbf585d7e96bfcb2a4c3ead003715599fb0ccc0
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/cloudcompare/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/graphics/cloudcompare/default.nix b/pkgs/applications/graphics/cloudcompare/default.nix
index 9b3a22f8b4e6..41ccbff3fa49 100644
--- a/pkgs/applications/graphics/cloudcompare/default.nix
+++ b/pkgs/applications/graphics/cloudcompare/default.nix
@@ -13,6 +13,7 @@
 , mpfr
 , pdal
 , pcl
+, xorg
 , qtbase
 , qtsvg
 , qttools
@@ -49,6 +50,7 @@ mkDerivation rec {
     mpfr
     pdal
     pcl
+    xorg.libXt
     qtbase
     qtsvg
     qttools
