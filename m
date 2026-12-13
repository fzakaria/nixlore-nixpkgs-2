From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xf86-input-void: 1.4.2 -> 1.4.3
Date: Sun, 13 Dec 2026 10:21:17 +0000
Message-ID: <601780.patch.062636e44933@nixpkgs.nixlore.dev>
In-Reply-To: <601780@nixpkgs.nixlore.dev>
References: <601780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601780/commits/062636e44933dc3d2487f552ab77f03d2d52edb7
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.freedesktop.org/xorg/driver/xf86-input-void/-/compare/xf86-input-void-1.4.2...xf86-input-void-1.4.3
---
 pkgs/by-name/xf/xf86-input-void/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xf86-input-void/package.nix b/pkgs/by-name/xf/xf86-input-void/package.nix
index 17a855f094a6..b50d27daa30d 100644
--- a/pkgs/by-name/xf/xf86-input-void/package.nix
+++ b/pkgs/by-name/xf/xf86-input-void/package.nix
@@ -11,7 +11,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xf86-input-void";
-  version = "1.4.2";
+  version = "1.4.3";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "driver";
     repo = "xf86-input-void";
     tag = "xf86-input-void-${finalAttrs.version}";
-    hash = "sha256-R2c+FUBJQ9GfMcZ9NKSgT0lfOkqiCKrA+lFVu8l6e10=";
+    hash = "sha256-B80GyJ3TYiN32RIWvf0gHmgihhU26Ulb9RJPMzdaMuA=";
   };
 
   strictDeps = true;
