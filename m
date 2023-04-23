From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] calc: use hash instead of sha256
Date: Sun, 23 Apr 2023 23:49:08 +0000
Message-ID: <227895.patch.522bf223cb3d@nixpkgs.nixlore.dev>
In-Reply-To: <227895@nixpkgs.nixlore.dev>
References: <227895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227895/commits/522bf223cb3d277b7c7d11ef2bf25e86cbcb25fe
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/calc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/calc/default.nix b/pkgs/applications/science/math/calc/default.nix
index 74c8454a5c38..f76722f6715a 100644
--- a/pkgs/applications/science/math/calc/default.nix
+++ b/pkgs/applications/science/math/calc/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
       "https://github.com/lcn2/calc/releases/download/v${version}/calc-${version}.tar.bz2"
       "http://www.isthe.com/chongo/src/calc/calc-${version}.tar.bz2"
     ];
-    sha256 = "sha256-bPacYnEJBdQsIP+Z8D/ODskyEcvhgAy3ra4wasYMo6A=";
+    hash = "sha256-bPacYnEJBdQsIP+Z8D/ODskyEcvhgAy3ra4wasYMo6A=";
   };
 
   postPatch = ''
