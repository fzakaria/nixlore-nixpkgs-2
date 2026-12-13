From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pistol: 0.6.0 -> 0.6.1
Date: Sun, 13 Dec 2026 19:57:56 +0000
Message-ID: <601986.patch.b0873d93808c@nixpkgs.nixlore.dev>
In-Reply-To: <601986@nixpkgs.nixlore.dev>
References: <601986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601986/commits/b0873d93808c005c90a8586adfe45868dcb6d89d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pistol/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pistol/package.nix b/pkgs/by-name/pi/pistol/package.nix
index 509aa9112413..2d757f743bed 100644
--- a/pkgs/by-name/pi/pistol/package.nix
+++ b/pkgs/by-name/pi/pistol/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "pistol";
-  version = "0.6.0";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "doronbehar";
     repo = "pistol";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-8ZoGGb2/jfRpeEaSKZtPdd+vsTBSvtOQ2U5nBo1EyAs=";
+    sha256 = "sha256-YZy1WBrOopO4eHSAauyjjZ9y292AQP4uLuSOUa7t7EI=";
   };
 
-  vendorHash = "sha256-1+kt6SUqy/acMEJJhWjuC8nnU7UT/7BkmZ25prHpjnM=";
+  vendorHash = "sha256-s+odFf1zNsryDhWLfq2n0JDFqufCdvKO2K9aBWF0zHE=";
 
   doCheck = false;
 
