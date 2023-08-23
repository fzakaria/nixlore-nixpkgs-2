From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/games/ultrastardx/default.nix
Date: Wed, 23 Aug 2023 11:23:21 +0000
Message-ID: <250959.patch.3a47189ab8e1@nixpkgs.nixlore.dev>
In-Reply-To: <250959@nixpkgs.nixlore.dev>
References: <250959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250959/commits/3a47189ab8e116118705bdb283434c393ca77ba4
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/games/ultrastardx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/ultrastardx/default.nix b/pkgs/games/ultrastardx/default.nix
index 101a0d5410158..a4cbcb53b1e55 100644
--- a/pkgs/games/ultrastardx/default.nix
+++ b/pkgs/games/ultrastardx/default.nix
@@ -35,7 +35,7 @@ in stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "UltraStar-Deluxe";
     repo = "USDX";
-    rev = "v2023.6.0";
+    rev = "v${version}";
     hash = "sha256-JZ+QBRJmFIJIrE7G3mxK5YXxHUVhjfSvPaQvSirnVKo=";
   };
 
