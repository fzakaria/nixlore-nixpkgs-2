From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/database/litestream/default.nix
Date: Wed, 16 Jun 2021 16:37:28 +0000
Message-ID: <127108.patch.dfef424337b1@nixpkgs.nixlore.dev>
In-Reply-To: <127108@nixpkgs.nixlore.dev>
References: <127108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127108/commits/dfef424337b1b64e92d5796bda69e6bd9cf61253
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/database/litestream/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/database/litestream/default.nix b/pkgs/development/tools/database/litestream/default.nix
index 80d499e9bd97..3f70f39da951 100644
--- a/pkgs/development/tools/database/litestream/default.nix
+++ b/pkgs/development/tools/database/litestream/default.nix
@@ -26,6 +26,5 @@ buildGoModule rec {
     license = licenses.asl20;
     homepage = "https://litestream.io/";
     maintainers = with maintainers; [ fbrs ];
-    platforms = platforms.unix;
   };
 }
