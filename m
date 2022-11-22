From: "Mateo Diaz" <mateodd@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] Update pkgs/tools/wayland/swww/default.nix
Date: Tue, 22 Nov 2022 02:26:46 +0000
Message-ID: <202280.patch.2bf1fca5ac68@nixpkgs.nixlore.dev>
In-Reply-To: <202280@nixpkgs.nixlore.dev>
References: <202280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202280/commits/2bf1fca5ac68b085bbc42f445731791cf5aa3b1b
X-GitHub-Login: mateodd25
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Adam Stephens <2071575+adamcstephens@users.noreply.github.com>
---
 pkgs/tools/wayland/swww/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/wayland/swww/default.nix b/pkgs/tools/wayland/swww/default.nix
index e33103aeb7f0..c5c4c94c2955 100644
--- a/pkgs/tools/wayland/swww/default.nix
+++ b/pkgs/tools/wayland/swww/default.nix
@@ -15,8 +15,7 @@ rustPlatform.buildRustPackage rec {
   doCheck = false; # Integration tests do not work in sandbox enviroment
   nativeBuildInputs = [ pkg-config ];
   meta = with lib; {
-    description =
-      "Efficient animated wallpaper daemon for wayland, controlled at runtime";
+    description = "Efficient animated wallpaper daemon for wayland, controlled at runtime";
     homepage = "https://github.com/Horus645/swww";
     license = licenses.gpl3;
     platforms = platforms.linux;
