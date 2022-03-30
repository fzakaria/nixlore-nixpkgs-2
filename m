From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 73/78] moon-buggy: expand platforms to unix
Date: Wed, 30 Mar 2022 05:48:09 +0000
Message-ID: <166371.patch.c311915ae60a@nixpkgs.nixlore.dev>
In-Reply-To: <166371@nixpkgs.nixlore.dev>
References: <166371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166371/commits/c311915ae60af4732f3b3e6e615a9f3bef07aa67
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/moon-buggy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/moon-buggy/default.nix b/pkgs/games/moon-buggy/default.nix
index 12eb6b24a806..1d2c479ce5dd 100644
--- a/pkgs/games/moon-buggy/default.nix
+++ b/pkgs/games/moon-buggy/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
     description = "A simple character graphics game where you drive some kind of car across the moon's surface";
     license = lib.licenses.gpl2;
     maintainers = [lib.maintainers.rybern];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     homepage = "https://www.seehuhn.de/pages/moon-buggy";
   };
 }
