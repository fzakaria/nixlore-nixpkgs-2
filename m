From: "nook" <0xnook@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] framesh: 0.5.0-beta.20 -> 0.5.0-beta.21
Date: Wed, 20 Jul 2022 20:18:36 +0000
Message-ID: <182259.patch.1b3291d45a0e@nixpkgs.nixlore.dev>
In-Reply-To: <182259@nixpkgs.nixlore.dev>
References: <182259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182259/commits/1b3291d45a0e2d6d96b34eb4d45a907346be6507
X-GitHub-Login: 0xnook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/floating/frame/releases/tag/v0.5.0-beta.21
---
 pkgs/applications/blockchains/framesh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/framesh/default.nix b/pkgs/applications/blockchains/framesh/default.nix
index 2acc88fc93e8..098d56ec4a71 100644
--- a/pkgs/applications/blockchains/framesh/default.nix
+++ b/pkgs/applications/blockchains/framesh/default.nix
@@ -2,10 +2,10 @@
 
 let
   pname = "framesh";
-  version = "0.5.0-beta.20";
+  version = "0.5.0-beta.21";
   src = fetchurl {
     url = "https://github.com/floating/frame/releases/download/v${version}/Frame-${version}.AppImage";
-    sha256 = "sha256-4PU3f5e9NJYnP49nVtCjbGXxWJDCJIArzuaLsWB3Cx0=";
+    sha256 = "sha256-rWZ7oC74qrylNPIfBzHnNMcsYjccGL2zeXFab9OwBNA=";
   };
 
   appimageContents = appimageTools.extractType2 {
