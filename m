From: "Diffumist" <git@diffumist.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/data/themes/materia-kde/default.nix
Date: Wed, 23 Jun 2021 06:16:24 +0000
Message-ID: <127873.patch.22e7896bef34@nixpkgs.nixlore.dev>
In-Reply-To: <127873@nixpkgs.nixlore.dev>
References: <127873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127873/commits/22e7896bef34576d72bdeaf277e10edb3dea0549
X-GitHub-Login: Diffumist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/data/themes/materia-kde/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/data/themes/materia-kde/default.nix b/pkgs/data/themes/materia-kde/default.nix
index 8584c8be89a1..ebac31c6f87c 100644
--- a/pkgs/data/themes/materia-kde/default.nix
+++ b/pkgs/data/themes/materia-kde/default.nix
@@ -18,11 +18,11 @@ stdenv.mkDerivation rec {
   outputHashAlgo = "sha256";
   ouputHash = "Xvr2yoIcErt5tCvwonSDN696juc9S9/F/RkAQgrIXOM=";
 
-  meta = {
+  meta = with lib; {
     description = "A port of the materia theme for Plasma";
-    homepage = "https://git.io/materia-kde";
-    license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.diffumist ];
-    platforms = lib.platforms.all;
+    homepage = "https://github.com/PapirusDevelopmentTeam/materia-kde";
+    license = licenses.gpl3;
+    maintainers = [ maintainers.diffumist ];
+    platforms = platforms.all;
   };
 }
