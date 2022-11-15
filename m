From: "JuJulius-Pepperwood" <118316028+JuJulius-Pepperwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fortune: add missing ;
Date: Tue, 15 Nov 2022 22:54:27 +0000
Message-ID: <201391.patch.a117ac5cba02@nixpkgs.nixlore.dev>
In-Reply-To: <201391@nixpkgs.nixlore.dev>
References: <201391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201391/commits/a117ac5cba025cf6ac7bfca65a63da77e9e1cb2d
X-GitHub-Login: JuJulius-Pepperwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fortune/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/fortune/default.nix b/pkgs/tools/misc/fortune/default.nix
index f3febd3d4a32..84f7d30f1436 100644
--- a/pkgs/tools/misc/fortune/default.nix
+++ b/pkgs/tools/misc/fortune/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     "-DLOCALDIR=${placeholder "out"}/share/fortunes"
     "-DNO_OFFENSIVE=true"
-  ]
+  ];
 
   patches = [ (builtins.toFile "not-a-game.patch" ''
     diff --git a/CMakeLists.txt b/CMakeLists.txt
