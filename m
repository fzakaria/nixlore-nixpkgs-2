From: "Sarunas Valaskevicius" <rakatan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bloop: add output hash for Darwin (thanks to @kubukoz)
Date: Fri, 01 Apr 2022 20:58:35 +0000
Message-ID: <166874.patch.f9b9a473c612@nixpkgs.nixlore.dev>
In-Reply-To: <166874@nixpkgs.nixlore.dev>
References: <166874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166874/commits/f9b9a473c6120dec27f73c059c753d0b4f8e7270
X-GitHub-Login: svalaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jakub Kozłowski <kubukoz@gmail.com>
---
 pkgs/development/tools/build-managers/bloop/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/bloop/default.nix b/pkgs/development/tools/build-managers/bloop/default.nix
index 4cde151ae4c0..ab8c5856a1aa 100644
--- a/pkgs/development/tools/build-managers/bloop/default.nix
+++ b/pkgs/development/tools/build-managers/bloop/default.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation rec {
     outputHashMode = "recursive";
     outputHashAlgo = "sha256";
     outputHash = if stdenv.isLinux && stdenv.isx86_64 then "sha256-AiF/ih15Jd0WuDP/0vU0vdaSo3FGjWXos+hNVBayFz4="
-    else if stdenv.isDarwin && stdenv.isx86_64 then "sha256-WJytRIbsygi4zoIVfkJmzWyFe2p8mQuT4DDO5KDKopY="
+    else if stdenv.isDarwin && stdenv.isx86_64 then "sha256-LD23YpcNhWfioGDMqb1plqLy87ZHzT0zvIyc4O4WP5g="
     else throw "unsupported platform";
   };
 
