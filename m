From: "logo" <logo4poop@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hashlink: fix text formatting to comply with EditorConfig settings
Date: Thu, 29 Sep 2022 20:58:20 +0000
Message-ID: <193580.patch.6757ab171f26@nixpkgs.nixlore.dev>
In-Reply-To: <193580@nixpkgs.nixlore.dev>
References: <193580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193580/commits/6757ab171f266ec95e29abb8933a94d94767dd73
X-GitHub-Login: l0go
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/interpreters/hashlink/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/interpreters/hashlink/default.nix b/pkgs/development/interpreters/hashlink/default.nix
index f70072b9db82..b50426d7e913 100644
--- a/pkgs/development/interpreters/hashlink/default.nix
+++ b/pkgs/development/interpreters/hashlink/default.nix
@@ -18,7 +18,6 @@
 stdenv.mkDerivation rec {
   pname = "hashlink";
   version = "1.12";
-  
   src = fetchFromGitHub {
     owner = "HaxeFoundation";
     repo = "hashlink";
@@ -49,7 +48,6 @@ stdenv.mkDerivation rec {
   postFixup = lib.optionalString stdenv.isDarwin ''
     install_name_tool -change libhl.dylib $out/lib/libhl.dylib $out/bin/hl
   '';
-  
   meta = with lib; {
     description = "A virtual machine for Haxe";
     homepage = "https://hashlink.haxe.org/";
