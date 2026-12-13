From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xf86-input-vmmouse: 13.2.0 -> 13.2.1
Date: Sun, 13 Dec 2026 10:18:08 +0000
Message-ID: <601777.patch.42a42d8da7eb@nixpkgs.nixlore.dev>
In-Reply-To: <601777@nixpkgs.nixlore.dev>
References: <601777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601777/commits/42a42d8da7eb707478d52c33b93d09e133c97eb8
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.freedesktop.org/xorg/driver/xf86-input-vmmouse/-/compare/xf86-input-vmmouse-13.2.0...xf86-input-vmmouse-13.2.1
---
 pkgs/by-name/xf/xf86-input-vmmouse/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xf86-input-vmmouse/package.nix b/pkgs/by-name/xf/xf86-input-vmmouse/package.nix
index 9b30f1bc861f..0df92097eb5e 100644
--- a/pkgs/by-name/xf/xf86-input-vmmouse/package.nix
+++ b/pkgs/by-name/xf/xf86-input-vmmouse/package.nix
@@ -12,7 +12,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xf86-input-vmmouse";
-  version = "13.2.0";
+  version = "13.2.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "driver";
     repo = "xf86-input-vmmouse";
     tag = "xf86-input-vmmouse-${finalAttrs.version}";
-    hash = "sha256-SasWsIzq9s8i3dabRwKGZ0NSuFqnUu4WCWYTu/ZZpS8=";
+    hash = "sha256-TpDTwcr3IOtEiTk4l6yJ/XTOdDM22oQRw1GaEomz72s=";
   };
 
   strictDeps = true;
