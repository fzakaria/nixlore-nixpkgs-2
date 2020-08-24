From: "Federico Rampazzo" <frampone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] assimp: add platforms.darwin
Date: Mon, 24 Aug 2020 13:10:16 +0000
Message-ID: <96175.patch.36241219c7fa@nixpkgs.nixlore.dev>
In-Reply-To: <96175@nixpkgs.nixlore.dev>
References: <96175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96175/commits/36241219c7fa7e23eaa2f15d660e635e37573ae7
X-GitHub-Login: framp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/assimp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/assimp/default.nix b/pkgs/development/libraries/assimp/default.nix
index a6f27f4476b8..c1972aa1ca81 100644
--- a/pkgs/development/libraries/assimp/default.nix
+++ b/pkgs/development/libraries/assimp/default.nix
@@ -18,6 +18,6 @@ stdenv.mkDerivation rec {
     homepage = "http://assimp.sourceforge.net/";
     license = licenses.bsd3;
     maintainers = with maintainers; [ ehmry ];
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
