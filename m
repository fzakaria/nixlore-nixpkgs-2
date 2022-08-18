From: "Luis" <admin@luiscaldas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] added newline end of files
Date: Thu, 18 Aug 2022 17:53:36 +0000
Message-ID: <187320.patch.b8542bf7beb3@nixpkgs.nixlore.dev>
In-Reply-To: <187320@nixpkgs.nixlore.dev>
References: <187320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187320/commits/b8542bf7beb3cbbc38c13eeb773ba79ac44b575b
X-GitHub-Login: luis-caldas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/srb2/default.nix     | 5 ++---
 pkgs/games/srb2kart/default.nix | 2 +-
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/srb2/default.nix b/pkgs/games/srb2/default.nix
index 062241339538..09308ee10da9 100644
--- a/pkgs/games/srb2/default.nix
+++ b/pkgs/games/srb2/default.nix
@@ -26,7 +26,7 @@ let
 
   # Normal assets found on the official release
   assets = stdenv.mkDerivation rec {
-    pname = "srb2kart-data";
+    pname = "srb2-data";
     inherit version;
     nativeBuildInputs = [ unzip ];
     src = fetchurl {
@@ -138,5 +138,4 @@ in stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ zeratax ];
   };
-
-}
\ No newline at end of file
+}
diff --git a/pkgs/games/srb2kart/default.nix b/pkgs/games/srb2kart/default.nix
index e9042cd3811e..a0eabdeef2e9 100644
--- a/pkgs/games/srb2kart/default.nix
+++ b/pkgs/games/srb2kart/default.nix
@@ -108,4 +108,4 @@ in stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ viric ];
   };
-}
\ No newline at end of file
+}
