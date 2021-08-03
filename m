From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] duckmarines: deprecate phases
Date: Tue, 03 Aug 2021 08:51:30 +0000
Message-ID: <132520.patch.816a29f9c4e5@nixpkgs.nixlore.dev>
In-Reply-To: <132520@nixpkgs.nixlore.dev>
References: <132520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132520/commits/816a29f9c4e54593b4207cca13308fc7fd715253
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/duckmarines/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/duckmarines/default.nix b/pkgs/games/duckmarines/default.nix
index ca2a74391416..af34742b9fd8 100644
--- a/pkgs/games/duckmarines/default.nix
+++ b/pkgs/games/duckmarines/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ lua love ];
 
-  phases = [ "installPhase" ];
+  dontUnpack = true;
 
   installPhase =
   ''
