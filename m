From: "Colt Frederickson" <coltfred@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jna: add macos platforms
Date: Tue, 19 Sep 2023 06:47:25 +0000
Message-ID: <256043.patch.02bcfc2902d5@nixpkgs.nixlore.dev>
In-Reply-To: <256043@nixpkgs.nixlore.dev>
References: <256043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256043/commits/02bcfc2902d5157b97d63e667e43b08d113cd029
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3b605d204dae49e76fb3bc790f49df569abade39)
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
