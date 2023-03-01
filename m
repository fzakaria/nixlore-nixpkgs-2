From: =?utf-8?q?Leiser_Fern=C3=A1ndez_Gallo?= <leiserfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/video/vokoscreen-ng/default.nix
Date: Wed, 01 Mar 2023 22:46:45 +0000
Message-ID: <219070.patch.66d76e262cd9@nixpkgs.nixlore.dev>
In-Reply-To: <219070@nixpkgs.nixlore.dev>
References: <219070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219070/commits/66d76e262cd9084446d790b92528cea3284dbda7
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/video/vokoscreen-ng/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/vokoscreen-ng/default.nix b/pkgs/applications/video/vokoscreen-ng/default.nix
index 2f9bc2c7badd..82a09bbaca7c 100644
--- a/pkgs/applications/video/vokoscreen-ng/default.nix
+++ b/pkgs/applications/video/vokoscreen-ng/default.nix
@@ -18,8 +18,8 @@
 , wayland
 , wrapQtAppsHook
 }:
-mkDerivation rec {
 
+mkDerivation rec {
   pname = "vokoscreen-ng";
   version = "3.5.0";
 
