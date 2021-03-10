From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tome4: 1.6.7 -> 1.7.2
Date: Wed, 10 Mar 2021 00:31:04 +0000
Message-ID: <115656.patch.b2beff04fed4@nixpkgs.nixlore.dev>
In-Reply-To: <115656@nixpkgs.nixlore.dev>
References: <115656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115656/commits/b2beff04fed4c29bfcd862ef3ad80c3d41ff3f88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/tome4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/tome4/default.nix b/pkgs/games/tome4/default.nix
index 70a032171582..3f4287d09bc9 100644
--- a/pkgs/games/tome4/default.nix
+++ b/pkgs/games/tome4/default.nix
@@ -18,11 +18,11 @@ let
 
 in stdenv.mkDerivation rec {
   name = "${pname}-${version}";
-  version = "1.6.7";
+  version = "1.7.2";
 
   src = fetchurl {
     url = "https://te4.org/dl/t-engine/t-engine4-src-${version}.tar.bz2";
-    sha256 = "0283hvms5hr29zr0grd6gq059k0hg8hcz3fsmwjmysiih8790i68";
+    sha256 = "sha256-myY58+vxBeBFZshx2SZUEuKOhfIHLWzhcfy9m2y7QPU=";
   };
 
   prePatch = ''
