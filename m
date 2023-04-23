From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] calc: remove references to pname
Date: Sun, 23 Apr 2023 23:49:06 +0000
Message-ID: <227895.patch.0f34f819f174@nixpkgs.nixlore.dev>
In-Reply-To: <227895@nixpkgs.nixlore.dev>
References: <227895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227895/commits/0f34f819f174fabf0a4183062625a9ca131c5847
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/calc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/math/calc/default.nix b/pkgs/applications/science/math/calc/default.nix
index 053426d90754..041dde8bac3c 100644
--- a/pkgs/applications/science/math/calc/default.nix
+++ b/pkgs/applications/science/math/calc/default.nix
@@ -7,8 +7,8 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     urls = [
-      "https://github.com/lcn2/calc/releases/download/v${version}/${pname}-${version}.tar.bz2"
-      "http://www.isthe.com/chongo/src/calc/${pname}-${version}.tar.bz2"
+      "https://github.com/lcn2/calc/releases/download/v${version}/calc-${version}.tar.bz2"
+      "http://www.isthe.com/chongo/src/calc/calc-${version}.tar.bz2"
     ];
     sha256 = "sha256-bPacYnEJBdQsIP+Z8D/ODskyEcvhgAy3ra4wasYMo6A=";
   };
