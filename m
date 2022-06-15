From: "Karl Skewes" <karl.skewes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/delve/default.nix
Date: Wed, 15 Jun 2022 06:49:17 +0000
Message-ID: <177722.patch.32c7de170d41@nixpkgs.nixlore.dev>
In-Reply-To: <177722@nixpkgs.nixlore.dev>
References: <177722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177722/commits/32c7de170d4135c827608e592cc270a574eda5a6
X-GitHub-Login: karlskewes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/delve/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/delve/default.nix b/pkgs/development/tools/delve/default.nix
index e0cb606c334b..e383761ae5bf 100644
--- a/pkgs/development/tools/delve/default.nix
+++ b/pkgs/development/tools/delve/default.nix
@@ -34,6 +34,5 @@ buildGoModule rec {
     homepage = "https://github.com/go-delve/delve";
     maintainers = with maintainers; [ SuperSandro2000 vdemeester ];
     license = licenses.mit;
-    platforms = platforms.linux ++ platforms.darwin;
   };
 }
