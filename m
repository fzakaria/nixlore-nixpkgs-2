From: "Joseph Lucas" <lucas.jojo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] formatting
Date: Mon, 04 Oct 2021 12:48:30 +0000
Message-ID: <140477.patch.4a6c8397dc86@nixpkgs.nixlore.dev>
In-Reply-To: <140477@nixpkgs.nixlore.dev>
References: <140477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140477/commits/4a6c8397dc86920e4182fe09b0a221cf437bf071
X-GitHub-Login: JosephLucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/networking/taler/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/taler/default.nix b/pkgs/applications/networking/taler/default.nix
index d0e836c0c46e..6091af650dd6 100644
--- a/pkgs/applications/networking/taler/default.nix
+++ b/pkgs/applications/networking/taler/default.nix
@@ -53,7 +53,7 @@ in rec {
     doInstallCheck = false;
     installCheck = ''
       make check
-      '';
+    '';
   };
 
   taler-merchant = stdenv.mkDerivation rec {
@@ -64,8 +64,8 @@ in rec {
       sha256 = "sha256-n7YjJfY8HZevk9o4XbXs6isGFHLmusjCfEb+9maAK0U=";
     };
     postPatch = ''
-        find . -name '*.sh' -exec sed -i 's%#!/bin/bash%#!${stdenv.shell}%g' {} \;
-      '';
+      find . -name '*.sh' -exec sed -i 's%#!/bin/bash%#!${stdenv.shell}%g' {} \;
+    '';
     nativeBuildInputs = [ pkg-config autoreconfHook ];
     buildInputs = taler-exchange.buildInputs ++ [
       qrencode
@@ -87,7 +87,7 @@ in rec {
     doInstallCheck = true;
     installCheck = ''
       make check
-      '';
+    '';
     meta = with lib; {
       description = ''
         This is the GNU Taler merchant backend. It provides the logic that should run
