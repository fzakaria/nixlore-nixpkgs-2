From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] minetest: add fgaz to maintainers
Date: Wed, 05 Oct 2022 04:11:52 +0000
Message-ID: <194536.patch.0b627ad0ee03@nixpkgs.nixlore.dev>
In-Reply-To: <194536@nixpkgs.nixlore.dev>
References: <194536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194536/commits/0b627ad0ee0390be9b49a46e6d446e5ce1e3b305
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2819931e413b241fce9ef43647cc30a7a12f813e)
---
 pkgs/games/minetest/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/minetest/default.nix b/pkgs/games/minetest/default.nix
index e851e0af3ab4..2e8f36a4c43a 100644
--- a/pkgs/games/minetest/default.nix
+++ b/pkgs/games/minetest/default.nix
@@ -123,7 +123,7 @@ let
       description = "Infinite-world block sandbox game";
       license = licenses.lgpl21Plus;
       platforms = platforms.linux ++ platforms.darwin;
-      maintainers = with maintainers; [ pyrolagus fpletz ];
+      maintainers = with maintainers; [ pyrolagus fpletz fgaz ];
       # never built on Hydra
       # https://hydra.nixos.org/job/nixpkgs/trunk/minetestclient_4.x86_64-darwin
       # https://hydra.nixos.org/job/nixpkgs/trunk/minetestserver_4.x86_64-darwin
