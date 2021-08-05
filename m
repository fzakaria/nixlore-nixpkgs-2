From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/games/ballerburg/default.nix
Date: Thu, 05 Aug 2021 21:27:28 +0000
Message-ID: <132824.patch.fe457d591d9b@nixpkgs.nixlore.dev>
In-Reply-To: <132824@nixpkgs.nixlore.dev>
References: <132824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132824/commits/fe457d591d9b3d6b9706e3725ab466f94383abd7
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ballerburg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/ballerburg/default.nix b/pkgs/games/ballerburg/default.nix
index 93bdbd0099f4..ceb95059eded 100644
--- a/pkgs/games/ballerburg/default.nix
+++ b/pkgs/games/ballerburg/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, cmake, SDL, ... }:
+{ lib, stdenv, fetchurl, cmake, SDL }:
 
 stdenv.mkDerivation rec {
   pname = "ballerburg";
