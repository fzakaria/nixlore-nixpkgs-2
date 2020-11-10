From: "James Earl Douglas" <james@earldouglas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Update pkgs/tools/misc/Archi/default.nix
Date: Tue, 10 Nov 2020 22:28:56 +0000
Message-ID: <103355.patch.b2189f1ecfc7@nixpkgs.nixlore.dev>
In-Reply-To: <103355@nixpkgs.nixlore.dev>
References: <103355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103355/commits/b2189f1ecfc77958fb6ff667cd000f5f83015b95
X-GitHub-Login: earldouglas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/misc/Archi/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/Archi/default.nix b/pkgs/tools/misc/Archi/default.nix
index 81b171ea83d2..137f679b1da0 100644
--- a/pkgs/tools/misc/Archi/default.nix
+++ b/pkgs/tools/misc/Archi/default.nix
@@ -29,15 +29,15 @@ stdenv.mkDerivation rec {
     ln -s $out/Archi $out/bin/Archi
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "ArchiMate modelling toolkit";
     longDescription = ''
       Archi is an open source modelling toolkit to create ArchiMate
       models and sketches.
     '';
     homepage = "https://www.archimatetool.com/";
-    license = stdenv.lib.licenses.mit;
-    platforms = stdenv.lib.platforms.linux;
-    maintainers = [ stdenv.lib.maintainers.earldouglas ];
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ earldouglas ];
   };
 }
