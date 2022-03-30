From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/78] mod_fastcgi: expand platforms to unix
Date: Wed, 30 Mar 2022 05:47:01 +0000
Message-ID: <166371.patch.b01286079ae0@nixpkgs.nixlore.dev>
In-Reply-To: <166371@nixpkgs.nixlore.dev>
References: <166371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166371/commits/b01286079ae073aa60fdc0b745d5b20dd1856a9a
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/apache-modules/mod_fastcgi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/http/apache-modules/mod_fastcgi/default.nix b/pkgs/servers/http/apache-modules/mod_fastcgi/default.nix
index a67ea3cc03e7..8ab3d22159ad 100644
--- a/pkgs/servers/http/apache-modules/mod_fastcgi/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_fastcgi/default.nix
@@ -33,6 +33,6 @@ stdenv.mkDerivation rec {
       more scalable.
     '';
 
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 }
