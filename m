From: =?utf-8?q?Andreas_St=C3=BChrk?= <andy@hammerhartes.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] swift: add myself as maintainer
Date: Sat, 13 Aug 2022 18:40:10 +0000
Message-ID: <186476.patch.4c5110be76f1@nixpkgs.nixlore.dev>
In-Reply-To: <186476@nixpkgs.nixlore.dev>
References: <186476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186476/commits/4c5110be76f1ccb5831eb077e7893b110ac3abc8
X-GitHub-Login: Trundle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/swift/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
index a8b57ca71216..4109d6ee6dac 100644
--- a/pkgs/development/compilers/swift/default.nix
+++ b/pkgs/development/compilers/swift/default.nix
@@ -463,7 +463,7 @@ stdenv.mkDerivation {
   meta = with lib; {
     description = "The Swift Programming Language";
     homepage = "https://github.com/apple/swift";
-    maintainers = with maintainers; [ dtzWill trepetti dduan ];
+    maintainers = with maintainers; [ dtzWill trepetti dduan trundle ];
     license = licenses.asl20;
     # Swift doesn't support 32-bit Linux, unknown on other platforms.
     platforms = platforms.linux;
