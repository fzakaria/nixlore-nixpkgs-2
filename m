From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] archon-lite: 9.6.260 -> 9.7.55
Date: Sat, 12 Dec 2026 22:56:32 +0000
Message-ID: <601576.patch.508e32083e29@nixpkgs.nixlore.dev>
In-Reply-To: <601576@nixpkgs.nixlore.dev>
References: <601576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601576/commits/508e32083e297dfdbe8d6da365767211c928fe24
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e66fe13740d00a35aa65972654bdbef4afc245e4)
---
 pkgs/by-name/ar/archon-lite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/archon-lite/package.nix b/pkgs/by-name/ar/archon-lite/package.nix
index fb2629ef044f..6b24e6c6f7ee 100644
--- a/pkgs/by-name/ar/archon-lite/package.nix
+++ b/pkgs/by-name/ar/archon-lite/package.nix
@@ -7,11 +7,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "archon-lite";
-  version = "9.6.260";
+  version = "9.7.55";
 
   src = fetchurl {
     url = "https://github.com/RPGLogs/Uploaders-archon-lite/releases/download/v${finalAttrs.version}/archon-lite-v${finalAttrs.version}.AppImage";
-    hash = "sha256-ITooDCk58wNcon3FVPNwOUwPoFLD+iKDokjfK/dx2lw=";
+    hash = "sha256-KwRiJkyqw/AUnSbbwCajL7cgcP3dVGR/bwBHvVOD2+o=";
   };
 
   extraInstallCommands = ''
