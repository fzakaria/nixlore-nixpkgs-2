From: "MatthewCroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/graphics/inkscape/extensions.nix
Date: Wed, 28 Sep 2022 23:58:04 +0000
Message-ID: <193431.patch.04836fa52f85@nixpkgs.nixlore.dev>
In-Reply-To: <193431@nixpkgs.nixlore.dev>
References: <193431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193431/commits/04836fa52f85cfc5be2b18dad4a12318831ce34d
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arnout Engelen <arnout@engelen.eu>
---
 pkgs/applications/graphics/inkscape/extensions.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/inkscape/extensions.nix b/pkgs/applications/graphics/inkscape/extensions.nix
index 3716b5812578..d3cc94df75fd 100644
--- a/pkgs/applications/graphics/inkscape/extensions.nix
+++ b/pkgs/applications/graphics/inkscape/extensions.nix
@@ -33,7 +33,7 @@
 
     meta = with lib; {
       description = "This is an extension for creating living hinges in Inkscape.";
-      homepage = "https://github.com/lifelike/hexmapextension";
+      homepage = "https://github.com/stogo/Inkscape_LivingHinge"
       license = licenses.gpl2Plus;
       maintainers = [ maintainers.raboof ];
       platforms = platforms.all;
