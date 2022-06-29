From: "Birdthatcantfly" <86254368+Birdthatcantfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update default.nix
Date: Wed, 29 Jun 2022 19:19:54 +0000
Message-ID: <179608.patch.69714af6bf9e@nixpkgs.nixlore.dev>
In-Reply-To: <179608@nixpkgs.nixlore.dev>
References: <179608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179608/commits/69714af6bf9e3c15c093806ef65a5ceb4430b7c7
X-GitHub-Login: Birdthatcantfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/heroic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/heroic/default.nix b/pkgs/games/heroic/default.nix
index d2703b8193b5..c5af71288890 100644
--- a/pkgs/games/heroic/default.nix
+++ b/pkgs/games/heroic/default.nix
@@ -2,11 +2,11 @@
 
 let
   pname = "heroic";
-  version = "2.3.9";
+  version = "2.4.0-beta.2";
   name = "${pname}-${version}";
   src = fetchurl {
     url = "https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/releases/download/v${version}/Heroic-${version}.AppImage";
-    sha256 = "sha256-7XSQKwGr78TRSYnpXr6xxzzeiRBdzLXSirszjAnMX54=";
+    sha256 = "sha256-w+DY/hxGdxwIGtW9JGoqxC90DOaCLs3yvXL4uKOACWU=";
   };
   appimageContents = appimageTools.extractType2 { inherit name src; };
 
