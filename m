From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] minetest: add fgaz to maintainers
Date: Tue, 27 Sep 2022 07:55:24 +0000
Message-ID: <193150.patch.2819931e413b@nixpkgs.nixlore.dev>
In-Reply-To: <193150@nixpkgs.nixlore.dev>
References: <193150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193150/commits/2819931e413b241fce9ef43647cc30a7a12f813e
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minetest/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/minetest/default.nix b/pkgs/games/minetest/default.nix
index e767e07ee448..019dea456c6b 100644
--- a/pkgs/games/minetest/default.nix
+++ b/pkgs/games/minetest/default.nix
@@ -118,7 +118,7 @@ let
       description = "Infinite-world block sandbox game";
       license = licenses.lgpl21Plus;
       platforms = platforms.linux ++ platforms.darwin;
-      maintainers = with maintainers; [ pyrolagus fpletz ];
+      maintainers = with maintainers; [ pyrolagus fpletz fgaz ];
       # never built on Hydra
       # https://hydra.nixos.org/job/nixpkgs/trunk/minetestclient_4.x86_64-darwin
       # https://hydra.nixos.org/job/nixpkgs/trunk/minetestserver_4.x86_64-darwin
