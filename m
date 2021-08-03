From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] mari0: remove phases
Date: Tue, 03 Aug 2021 08:51:32 +0000
Message-ID: <132520.patch.4911c06d5265@nixpkgs.nixlore.dev>
In-Reply-To: <132520@nixpkgs.nixlore.dev>
References: <132520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132520/commits/4911c06d52654015769fd7d371842d563b2296c5
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/mari0/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/games/mari0/default.nix b/pkgs/games/mari0/default.nix
index cb3349960f02..55ef9f51d5b3 100644
--- a/pkgs/games/mari0/default.nix
+++ b/pkgs/games/mari0/default.nix
@@ -28,8 +28,6 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ lua love_11 zip ];
 
-  phases = [ "unpackPhase" "installPhase" ];
-
   installPhase =
   ''
     mkdir -p $out/bin $out/share/games/lovegames $out/share/applications
