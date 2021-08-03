From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] rimshot: remove phases
Date: Tue, 03 Aug 2021 08:51:35 +0000
Message-ID: <132520.patch.4dafca2c7a9b@nixpkgs.nixlore.dev>
In-Reply-To: <132520@nixpkgs.nixlore.dev>
References: <132520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132520/commits/4dafca2c7a9baf8dad4fbfa8769321ca75484d04
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/rimshot/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/games/rimshot/default.nix b/pkgs/games/rimshot/default.nix
index 1f4efa5097bd..997da768c6d4 100644
--- a/pkgs/games/rimshot/default.nix
+++ b/pkgs/games/rimshot/default.nix
@@ -27,8 +27,6 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ makeWrapper unzip ];
   buildInputs = [ lua love ];
 
-  phases = [ "unpackPhase" "installPhase" ];
-
   unpackPhase = ''
     unzip -j $src
   '';
