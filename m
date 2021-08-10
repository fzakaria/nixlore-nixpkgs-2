From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] neovide: Remove expat
Date: Tue, 10 Aug 2021 23:18:34 +0000
Message-ID: <133439.patch.a517d00046a3@nixpkgs.nixlore.dev>
In-Reply-To: <133439@nixpkgs.nixlore.dev>
References: <133439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133439/commits/a517d00046a3a0e9764de4a93b02d2e7cd50e704
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expat is provided via skia.
---
 pkgs/applications/editors/neovim/neovide/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/editors/neovim/neovide/default.nix b/pkgs/applications/editors/neovim/neovide/default.nix
index 9e37079ee68f..f0dd1e057e44 100644
--- a/pkgs/applications/editors/neovim/neovide/default.nix
+++ b/pkgs/applications/editors/neovim/neovide/default.nix
@@ -7,7 +7,6 @@
 , makeWrapper
 , pkg-config
 , python2
-, expat
 , openssl
 , SDL2
 , fontconfig
@@ -81,7 +80,6 @@ rustPlatform.buildRustPackage rec {
   doCheck = false;
 
   buildInputs = [
-    expat
     openssl
     SDL2
     (fontconfig.overrideAttrs (old: {
