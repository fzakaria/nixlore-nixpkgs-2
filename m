From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/78] guile-git: expand platforms to unix
Date: Wed, 30 Mar 2022 05:47:32 +0000
Message-ID: <166371.patch.cb349e164c91@nixpkgs.nixlore.dev>
In-Reply-To: <166371@nixpkgs.nixlore.dev>
References: <166371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166371/commits/cb349e164c916cd21156f9c9832a342864f202bc
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/guile-modules/guile-git/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/guile-modules/guile-git/default.nix b/pkgs/development/guile-modules/guile-git/default.nix
index 0b3dfefcbe8c..8dd400745c8b 100644
--- a/pkgs/development/guile-modules/guile-git/default.nix
+++ b/pkgs/development/guile-modules/guile-git/default.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     homepage = "https://gitlab.com/guile-git/guile-git";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ ethancedwards8 ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
 
