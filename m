From: "Antkibo" <hxd.1996@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Remove unused import makeWrapper
Date: Sun, 18 Apr 2021 21:09:00 +0000
Message-ID: <119829.patch.4c02fd540d7c@nixpkgs.nixlore.dev>
In-Reply-To: <119829@nixpkgs.nixlore.dev>
References: <119829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119829/commits/4c02fd540d7c5c68eaaf89af617162f24720d76d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/eternity-engine/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/eternity-engine/default.nix b/pkgs/games/eternity-engine/default.nix
index bf400854480e..4c768138e064 100644
--- a/pkgs/games/eternity-engine/default.nix
+++ b/pkgs/games/eternity-engine/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, cmake, libGL, SDL2, SDL2_mixer, SDL2_net, fetchFromGitHub, makeWrapper }:
+{ lib, stdenv, cmake, libGL, SDL2, SDL2_mixer, SDL2_net, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
   pname = "eternity-engine";
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "0dlz7axbiw003bgwk2hl43w8r2bwnxhi042i1xwdiwaja0cpnf5y";
   };
 
-  nativeBuildInputs = [ cmake makeWrapper ];
+  nativeBuildInputs = [ cmake ];
   buildInputs = [ libGL SDL2 SDL2_mixer SDL2_net ];
 
   postPatch = ''
