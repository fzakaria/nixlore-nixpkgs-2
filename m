From: "jacksmithinsulander" <666.jack.smith@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] zenroom: init at 3.5.0
Date: Mon, 19 Jun 2023 13:05:12 +0000
Message-ID: <238578.patch.10c032454433@nixpkgs.nixlore.dev>
In-Reply-To: <238578@nixpkgs.nixlore.dev>
References: <238578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238578/commits/10c032454433a6e4e870318194ff703e856ac815
X-GitHub-Login: jacksmithinsulander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/zenroom/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/zenroom/default.nix b/pkgs/development/interpreters/zenroom/default.nix
index 25cffc5eb37c..419685e5531a 100644
--- a/pkgs/development/interpreters/zenroom/default.nix
+++ b/pkgs/development/interpreters/zenroom/default.nix
@@ -1,4 +1,7 @@
-{ lib, stdenv, fetchurl }:
+{ lib
+, stdenv
+, fetchurl 
+}:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zenroom";
