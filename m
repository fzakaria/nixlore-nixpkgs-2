From: "nook" <0xnook@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] framesh: 0.5.0-beta.21 -> 0.5.0-beta.22
Date: Thu, 04 Aug 2022 14:04:07 +0000
Message-ID: <185139.patch.27351bd320f0@nixpkgs.nixlore.dev>
In-Reply-To: <185139@nixpkgs.nixlore.dev>
References: <185139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185139/commits/27351bd320f0274ecc406e7b63590e4a7d99b51c
X-GitHub-Login: 0xnook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/floating/frame/releases/tag/v0.5.0-beta.22
---
 pkgs/applications/blockchains/framesh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/framesh/default.nix b/pkgs/applications/blockchains/framesh/default.nix
index 098d56ec4a71..a1ded4cc7cce 100644
--- a/pkgs/applications/blockchains/framesh/default.nix
+++ b/pkgs/applications/blockchains/framesh/default.nix
@@ -2,10 +2,10 @@
 
 let
   pname = "framesh";
-  version = "0.5.0-beta.21";
+  version = "0.5.0-beta.22";
   src = fetchurl {
     url = "https://github.com/floating/frame/releases/download/v${version}/Frame-${version}.AppImage";
-    sha256 = "sha256-rWZ7oC74qrylNPIfBzHnNMcsYjccGL2zeXFab9OwBNA=";
+    sha256 = "sha256-/y7Pf1ADtz0CBeKKCHtSPOYvU7HCpq7hM/J4Ddq1XiA=";
   };
 
   appimageContents = appimageTools.extractType2 {
