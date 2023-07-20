From: "April John" <30842467+CutestNekoAqua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/games/minosoft/default.nix
Date: Thu, 20 Jul 2023 20:26:21 +0000
Message-ID: <244566.patch.e6147e1d7bb0@nixpkgs.nixlore.dev>
In-Reply-To: <244566@nixpkgs.nixlore.dev>
References: <244566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244566/commits/e6147e1d7bb07a297bddf154524d813574faa6aa
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/games/minosoft/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/minosoft/default.nix b/pkgs/games/minosoft/default.nix
index 877795198325..25aa986d39e5 100644
--- a/pkgs/games/minosoft/default.nix
+++ b/pkgs/games/minosoft/default.nix
@@ -24,7 +24,7 @@ let
 
   # build jar into fixed-output derivation (it is fetching JARs to include from the internet anyways, so it doesnt matter if its not that conform to our ideals)
   deps = stdenv.mkDerivation {
-    pname = "${pname}-deps";
+    pname = "minosoft-deps";
     inherit version src;
     nativeBuildInputs = [ gradle perl ];
     buildPhase = ''
