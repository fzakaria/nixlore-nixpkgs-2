From: "Aamaruvi Yogamani" <38222826+Technical27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lunar-client: add Technical27 to maintainers
Date: Tue, 13 Apr 2021 18:23:32 +0000
Message-ID: <119355.patch.0244220097ed@nixpkgs.nixlore.dev>
In-Reply-To: <119355@nixpkgs.nixlore.dev>
References: <119355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119355/commits/0244220097edf86911f38ad5ab42080c9a88c75e
X-GitHub-Login: yeetpro420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/lunar-client/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/lunar-client/default.nix b/pkgs/games/lunar-client/default.nix
index 0635ab8aed83..7c2f74beae64 100644
--- a/pkgs/games/lunar-client/default.nix
+++ b/pkgs/games/lunar-client/default.nix
@@ -35,7 +35,7 @@ in appimageTools.wrapType1 rec {
     description = "Minecraft 1.7.10 & 1.8.9 PVP Client";
     homepage = "https://www.lunarclient.com/";
     license = with licenses; [ unfree ];
-    maintainers = with maintainers; [ zyansheep ];
+    maintainers = with maintainers; [ zyansheep Technical27 ];
     platforms = [ "x86_64-linux" ];
   };
 }
