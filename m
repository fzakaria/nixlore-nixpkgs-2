From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/games/ultrastardx/default.nix
Date: Wed, 23 Aug 2023 11:23:20 +0000
Message-ID: <250959.patch.b0e4a4ee8013@nixpkgs.nixlore.dev>
In-Reply-To: <250959@nixpkgs.nixlore.dev>
References: <250959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250959/commits/b0e4a4ee8013fbb49a8d6216e46991ff06b1cd52
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/games/ultrastardx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/ultrastardx/default.nix b/pkgs/games/ultrastardx/default.nix
index 3e13891cbdb3f..101a0d5410158 100644
--- a/pkgs/games/ultrastardx/default.nix
+++ b/pkgs/games/ultrastardx/default.nix
@@ -36,7 +36,7 @@ in stdenv.mkDerivation {
     owner = "UltraStar-Deluxe";
     repo = "USDX";
     rev = "v2023.6.0";
-    sha256 = "sha256-JZ+QBRJmFIJIrE7G3mxK5YXxHUVhjfSvPaQvSirnVKo=";
+    hash = "sha256-JZ+QBRJmFIJIrE7G3mxK5YXxHUVhjfSvPaQvSirnVKo=";
   };
 
   nativeBuildInputs = [ pkg-config autoreconfHook ];
