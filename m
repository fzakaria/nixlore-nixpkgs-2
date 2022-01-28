From: "Sam Hofius" <sam@samhofi.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Remove '...' from args per suggestion
Date: Fri, 28 Jan 2022 09:02:37 +0000
Message-ID: <157111.patch.c29cbda93680@nixpkgs.nixlore.dev>
In-Reply-To: <157111@nixpkgs.nixlore.dev>
References: <157111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157111/commits/c29cbda936807c00ffc98cea5513e0803f7427a4
X-GitHub-Login: kf5grd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/keybase/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/security/keybase/default.nix b/pkgs/tools/security/keybase/default.nix
index 41853ba47343..d8773080b9d6 100644
--- a/pkgs/tools/security/keybase/default.nix
+++ b/pkgs/tools/security/keybase/default.nix
@@ -1,7 +1,6 @@
 { stdenv, substituteAll, lib, buildGoModule, fetchFromGitHub
 , AVFoundation, AudioToolbox, ImageIO, CoreMedia
-, Foundation, CoreGraphics, MediaToolbox
-, gnupg, ...
+, Foundation, CoreGraphics, MediaToolbox, gnupg
 }:
 
 buildGoModule rec {
