From: "jacksmithinsulander" <666.jack.smith@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] zenroom: init at 3.5.0
Date: Mon, 19 Jun 2023 13:05:11 +0000
Message-ID: <238578.patch.79dcd9a5c669@nixpkgs.nixlore.dev>
In-Reply-To: <238578@nixpkgs.nixlore.dev>
References: <238578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238578/commits/79dcd9a5c669a9eb8a529f60d78ca314faa1b460
X-GitHub-Login: jacksmithinsulander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/zenroom/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/zenroom/default.nix b/pkgs/development/interpreters/zenroom/default.nix
index 0934857f5b32..25cffc5eb37c 100644
--- a/pkgs/development/interpreters/zenroom/default.nix
+++ b/pkgs/development/interpreters/zenroom/default.nix
@@ -1,7 +1,4 @@
-{ lib
-  , stdenv
-  , fetchurl
-}:
+{ lib, stdenv, fetchurl }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zenroom";
