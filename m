From: "seylerius" <sable@seyleri.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] iosevka: unify output directory with other fonts
Date: Tue, 11 Aug 2020 14:47:44 +0000
Message-ID: <95184.patch.b4cff6b47557@nixpkgs.nixlore.dev>
In-Reply-To: <95184@nixpkgs.nixlore.dev>
References: <95184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95184/commits/b4cff6b475574ab044fc297285659332dff2ba28
X-GitHub-Login: sableseyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/iosevka/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
index 7696266100f1..5167c494fa07 100644
--- a/pkgs/data/fonts/iosevka/default.nix
+++ b/pkgs/data/fonts/iosevka/default.nix
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
-    fontdir="$out/share/fonts/$pname"
+    fontdir="$out/share/fonts/truetype"
     install -d "$fontdir"
     install "dist/$pname/ttf"/* "$fontdir"
   '';
