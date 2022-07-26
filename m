From: "Craftman7" <zezetta@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] postman: add Crafter as maintainer
Date: Tue, 26 Jul 2022 03:52:42 +0000
Message-ID: <182914.patch.285575ffa7bc@nixpkgs.nixlore.dev>
In-Reply-To: <182914@nixpkgs.nixlore.dev>
References: <182914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182914/commits/285575ffa7bcdb3ff897b8a52058191035f4ae94
X-GitHub-Login: Craftzman7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/postman/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
index a5d3676e439b..b33ea7e40990 100644
--- a/pkgs/development/web/postman/default.nix
+++ b/pkgs/development/web/postman/default.nix
@@ -9,7 +9,7 @@ let
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.postman;
     platforms = [ "x86_64-linux" "aarch64-darwin" "x86_64-darwin" ];
-    maintainers = with maintainers; [ johnrichardrinehart evanjs tricktron ];
+    maintainers = with maintainers; [ johnrichardrinehart evanjs tricktron Crafter ];
   };
 
 in
