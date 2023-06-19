From: "jacksmithinsulander" <666.jack.smith@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] formatfix again
Date: Mon, 19 Jun 2023 13:05:07 +0000
Message-ID: <238578.patch.e93a00f2fcd0@nixpkgs.nixlore.dev>
In-Reply-To: <238578@nixpkgs.nixlore.dev>
References: <238578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238578/commits/e93a00f2fcd0a84f219c9430ffe18c4ff30a8f33
X-GitHub-Login: jacksmithinsulander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/zenroom/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/zenroom/default.nix b/pkgs/development/interpreters/zenroom/default.nix
index 07cbeebe458d..0934857f5b32 100644
--- a/pkgs/development/interpreters/zenroom/default.nix
+++ b/pkgs/development/interpreters/zenroom/default.nix
@@ -1,7 +1,6 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
+{ lib
+  , stdenv
+  , fetchurl
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -32,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
       maintainable.
     '';
     license = licenses.agpl3Plus;
-    maintainers = with maintainers; [jacksmithinsulander];
+    maintainers = with maintainers; [ jacksmithinsulander ];
     mainProgram = finalAttrs.pname;
     platforms = platforms.linux;
   };
