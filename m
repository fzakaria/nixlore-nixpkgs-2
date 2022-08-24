From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Wed, 24 Aug 2022 07:15:13 +0000
Message-ID: <188129.patch.1f568c8e3f30@nixpkgs.nixlore.dev>
In-Reply-To: <188129@nixpkgs.nixlore.dev>
References: <188129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188129/commits/1f568c8e3f30342c2bed5cabae951cd42a16e241
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/karabiner-elements/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/darwin/karabiner-elements/default.nix b/pkgs/os-specific/darwin/karabiner-elements/default.nix
index 2ed5207aef9f..6444c7f0e0ff 100644
--- a/pkgs/os-specific/darwin/karabiner-elements/default.nix
+++ b/pkgs/os-specific/darwin/karabiner-elements/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, cpio, xar, undmg, ... }:
+{ lib, stdenv, fetchurl, cpio, xar, undmg }:
 
 stdenv.mkDerivation rec {
   pname = "karabiner-elements";
@@ -41,9 +41,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    description = ''
-      Karabiner-Elements is a powerful utility for keyboard customization on macOS Sierra (10.12) or later.
-    '';
+    description = "Karabiner-Elements is a powerful utility for keyboard customization on macOS Sierra (10.12) or later.";
     homepage = "https://karabiner-elements.pqrs.org/";
     platforms = platforms.darwin;
     maintainers = with maintainers; [ Enzime ];
