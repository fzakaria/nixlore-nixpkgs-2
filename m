From: "jacksmithinsulander" <666.jack.smith@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] format fix
Date: Mon, 19 Jun 2023 13:05:06 +0000
Message-ID: <238578.patch.fff5069c3682@nixpkgs.nixlore.dev>
In-Reply-To: <238578@nixpkgs.nixlore.dev>
References: <238578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238578/commits/fff5069c3682d61205c915c5553a3c8421ada95d
X-GitHub-Login: jacksmithinsulander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/zenroom/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/zenroom/default.nix b/pkgs/development/interpreters/zenroom/default.nix
index 1a8ab59ed2c7..07cbeebe458d 100644
--- a/pkgs/development/interpreters/zenroom/default.nix
+++ b/pkgs/development/interpreters/zenroom/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
 }:
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "zenroom";
   version = "3.5.0";
@@ -11,6 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
     url = "https://files.dyne.org/zenroom/nightly/zenroom-linux-amd64";
     hash = "sha256-9xhQPrez4pk1zCzCyBqmNF/mkfChcA38p/s8//AwpZ8=";
   };
+
   dontUnpack = true;
 
   installPhase = ''
@@ -18,8 +20,6 @@ stdenv.mkDerivation (finalAttrs: {
     install -m 550 $src $out/bin/zenroom
   '';
 
-  
-
   meta = with lib; {
     homepage = "https://zenroom.org/";
     description = "Crypto smart-contract executor.";
