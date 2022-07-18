From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] sgtpuzzles: Fix Icon path.
Date: Mon, 18 Jul 2022 12:28:01 +0000
Message-ID: <181944.patch.34aa48f5784a@nixpkgs.nixlore.dev>
In-Reply-To: <181944@nixpkgs.nixlore.dev>
References: <181944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181944/commits/34aa48f5784ab6fe748df1062e46a43683cd5082
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to this commits, GNOME did not render icons for sgtpuzzle's
desktop items.
---
 pkgs/games/sgt-puzzles/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/sgt-puzzles/default.nix b/pkgs/games/sgt-puzzles/default.nix
index e3a6bd5d9ec2..20ac24242c46 100644
--- a/pkgs/games/sgt-puzzles/default.nix
+++ b/pkgs/games/sgt-puzzles/default.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
         --set-key Name --set-value $i \
         --set-key Comment --set-value "${meta.description}" \
         --set-key Categories --set-value "Game;LogicGame;X-sgt-puzzles;" \
-        --set-key Icon --set-value $out/share/icons/hicolor/48x48/apps/$i-48d24 \
+        --set-key Icon --set-value $out/share/icons/hicolor/48x48/apps/$i-48d24.png \
         $i.desktop
     done
 
