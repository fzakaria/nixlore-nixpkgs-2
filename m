From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unciv: 4.4.9 -> 4.4.10
Date: Tue, 07 Feb 2023 11:55:49 +0000
Message-ID: <215111.patch.a7a4e81014dc@nixpkgs.nixlore.dev>
In-Reply-To: <215111@nixpkgs.nixlore.dev>
References: <215111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215111/commits/a7a4e81014dc17af8b3fecea27f17aa3c5a25fa8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/unciv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/unciv/default.nix b/pkgs/games/unciv/default.nix
index 09d2d52874e2..5435cae81cd5 100644
--- a/pkgs/games/unciv/default.nix
+++ b/pkgs/games/unciv/default.nix
@@ -25,11 +25,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "unciv";
-  version = "4.4.9";
+  version = "4.4.10";
 
   src = fetchurl {
     url = "https://github.com/yairm210/Unciv/releases/download/${version}/Unciv.jar";
-    sha256 = "sha256-8OoQgiMrjYPlEjvm/9m7YkMaKyGBtNBkGavjACwY/00=";
+    sha256 = "sha256-ySCxQGM+NKqQqMSxK0OOaFWITaEipz43lF7rtSJjiMw=";
   };
 
   dontUnpack = true;
