From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/78] complexity: expand platforms to unix
Date: Wed, 30 Mar 2022 05:47:13 +0000
Message-ID: <166371.patch.e6a44eaf32ff@nixpkgs.nixlore.dev>
In-Reply-To: <166371@nixpkgs.nixlore.dev>
References: <166371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166371/commits/e6a44eaf32ff62c6f6d9576be87cb0ac606d3a88
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/complexity/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/complexity/default.nix b/pkgs/development/tools/misc/complexity/default.nix
index 6e70fbcfcde5..a83149cd8305 100644
--- a/pkgs/development/tools/misc/complexity/default.nix
+++ b/pkgs/development/tools/misc/complexity/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
 
     homepage = "https://www.gnu.org/software/complexity/";
 
-    platforms = lib.platforms.gnu ++ lib.platforms.linux;
+    platforms = lib.platforms.gnu ++ lib.platforms.unix;
     maintainers = [ ];
   };
 }
