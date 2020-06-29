From: "Philipp Riegger" <philipp@riegger.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] factorio*: add priegger to maintainers
Date: Mon, 29 Jun 2020 13:58:09 +0000
Message-ID: <91763.patch.c596617e404a@nixpkgs.nixlore.dev>
In-Reply-To: <91763@nixpkgs.nixlore.dev>
References: <91763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91763/commits/c596617e404ae190d23b8ce454a6cc25409db9e8
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
index 490b5dff5720..79e507e13a88 100644
--- a/pkgs/games/factorio/default.nix
+++ b/pkgs/games/factorio/default.nix
@@ -166,7 +166,7 @@ let
       '';
       homepage = "https://www.factorio.com/";
       license = stdenv.lib.licenses.unfree;
-      maintainers = with stdenv.lib.maintainers; [ Baughn elitak erictapen ];
+      maintainers = with stdenv.lib.maintainers; [ Baughn elitak erictapen priegger ];
       platforms = [ "i686-linux" "x86_64-linux" ];
     };
   };
