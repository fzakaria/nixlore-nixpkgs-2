From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] vapor: deprecate phases
Date: Tue, 03 Aug 2021 08:51:38 +0000
Message-ID: <132520.patch.76fff62cad8b@nixpkgs.nixlore.dev>
In-Reply-To: <132520@nixpkgs.nixlore.dev>
References: <132520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132520/commits/76fff62cad8b4e907aa5bcd54cb8d36ff55a9ab5
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/vapor/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/vapor/default.nix b/pkgs/games/vapor/default.nix
index 710280652636..2fa7ca189270 100644
--- a/pkgs/games/vapor/default.nix
+++ b/pkgs/games/vapor/default.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ lua love ];
 
-  phases = "installPhase";
+  dontUnpack = true;
 
   installPhase =
   ''
