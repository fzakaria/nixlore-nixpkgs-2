From: "Not-Leader" <73873702+Not-Leader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] use https link for ezquake
Date: Fri, 14 Apr 2023 16:28:59 +0000
Message-ID: <226174.patch.95ddab6ab5b6@nixpkgs.nixlore.dev>
In-Reply-To: <226174@nixpkgs.nixlore.dev>
References: <226174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226174/commits/95ddab6ab5b69d72dc6bb345e4f3ccd03c8107a0
X-GitHub-Login: not-leader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/games/ezquake/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/ezquake/default.nix b/pkgs/games/ezquake/default.nix
index 65d4166875b3..e2b114d73024 100644
--- a/pkgs/games/ezquake/default.nix
+++ b/pkgs/games/ezquake/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   meta = with lib; {
-    homepage = "http://ezquake.com/";
+    homepage = "https://ezquake.com/";
     description = "A modern QuakeWorld client focused on competitive online play";
     license = licenses.gpl2;
     platforms = platforms.linux;
