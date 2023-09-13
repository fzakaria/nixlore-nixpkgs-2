From: "Colt Frederickson" <coltfred@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jna: add macos platforms
Date: Wed, 13 Sep 2023 19:06:57 +0000
Message-ID: <255007.patch.3b605d204dae@nixpkgs.nixlore.dev>
In-Reply-To: <255007@nixpkgs.nixlore.dev>
References: <255007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255007/commits/3b605d204dae49e76fb3bc790f49df569abade39
X-GitHub-Login: coltfred
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/java-modules/jna/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/java-modules/jna/default.nix b/pkgs/development/java-modules/jna/default.nix
index 615df5c72b36..00f4cd5fba83 100644
--- a/pkgs/development/java-modules/jna/default.nix
+++ b/pkgs/development/java-modules/jna/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     description = "Java Native Access";
     license = with licenses; [ lgpl21 asl20 ];
     maintainers = with maintainers; [ nagy ];
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
     changelog = "https://github.com/java-native-access/jna/blob/${version}/CHANGES.md";
   };
 }
