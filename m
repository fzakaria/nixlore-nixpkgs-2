From: "Ken Matsui" <26405363+ken-matsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] cpm-cmake: remove myself as maintainer
Date: Mon, 13 Mar 2023 14:47:35 +0000
Message-ID: <221002.patch.3b98a78df7e5@nixpkgs.nixlore.dev>
In-Reply-To: <221002@nixpkgs.nixlore.dev>
References: <221002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221002/commits/3b98a78df7e5cfde2bfe16ac0e987072961e873c
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/cpm-cmake/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/cpm-cmake/default.nix b/pkgs/development/tools/cpm-cmake/default.nix
index bbfe942d856c..b09bbe7e5db3 100644
--- a/pkgs/development/tools/cpm-cmake/default.nix
+++ b/pkgs/development/tools/cpm-cmake/default.nix
@@ -37,7 +37,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       simple API and more.
     '';
     license = licenses.mit;
-    maintainers = with maintainers; [ ken-matsui ];
+    maintainers = with maintainers; [ ];
     platforms = platforms.all;
   };
 })
