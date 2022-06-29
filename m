From: "Birdthatcantfly" <86254368+Birdthatcantfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] heroic: 2.2.6 -> 2.3.9
Date: Wed, 29 Jun 2022 19:19:53 +0000
Message-ID: <179608.patch.f43af3e32cd9@nixpkgs.nixlore.dev>
In-Reply-To: <179608@nixpkgs.nixlore.dev>
References: <179608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179608/commits/f43af3e32cd9b56c0398aa228a890f1819f4113f
X-GitHub-Login: Birdthatcantfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/heroic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/heroic/default.nix b/pkgs/games/heroic/default.nix
index 044d159cde1d..d2703b8193b5 100644
--- a/pkgs/games/heroic/default.nix
+++ b/pkgs/games/heroic/default.nix
@@ -2,11 +2,11 @@
 
 let
   pname = "heroic";
-  version = "2.2.6";
+  version = "2.3.9";
   name = "${pname}-${version}";
   src = fetchurl {
     url = "https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/releases/download/v${version}/Heroic-${version}.AppImage";
-    sha256 = "sha256-kL30/G4DpDPwGN7PvbWest7TcgL4Rd1c2OM4nRCT3bg=";
+    sha256 = "sha256-7XSQKwGr78TRSYnpXr6xxzzeiRBdzLXSirszjAnMX54=";
   };
   appimageContents = appimageTools.extractType2 { inherit name src; };
 
