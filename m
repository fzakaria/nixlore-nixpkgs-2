From: "Mateo Diaz" <mateodd@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] Add maintainers
Date: Tue, 22 Nov 2022 02:26:47 +0000
Message-ID: <202280.patch.68f5e9554ffa@nixpkgs.nixlore.dev>
In-Reply-To: <202280@nixpkgs.nixlore.dev>
References: <202280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202280/commits/68f5e9554ffa3cfee31786f9a3013ebd8a7d8308
X-GitHub-Login: mateodd25
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/swww/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/wayland/swww/default.nix b/pkgs/tools/wayland/swww/default.nix
index c5c4c94c2955..91576ca2a7c0 100644
--- a/pkgs/tools/wayland/swww/default.nix
+++ b/pkgs/tools/wayland/swww/default.nix
@@ -18,6 +18,7 @@ rustPlatform.buildRustPackage rec {
     description = "Efficient animated wallpaper daemon for wayland, controlled at runtime";
     homepage = "https://github.com/Horus645/swww";
     license = licenses.gpl3;
+    maintainers = with maintainers; [ mateodd25 ];
     platforms = platforms.linux;
   };
 }
