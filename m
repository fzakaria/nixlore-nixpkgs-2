From: "eikek" <eike.kettner@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] guile-json: allow on all platforms
Date: Mon, 16 May 2022 08:49:50 +0000
Message-ID: <173243.patch.1d36aafa55be@nixpkgs.nixlore.dev>
In-Reply-To: <173243@nixpkgs.nixlore.dev>
References: <173243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173243/commits/1d36aafa55bec318896fe9661943e1b081f06217
X-GitHub-Login: eikek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/guile-modules/guile-json/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/guile-modules/guile-json/default.nix b/pkgs/development/guile-modules/guile-json/default.nix
index 3407ebf12ae9..da15ca2d6ac4 100644
--- a/pkgs/development/guile-modules/guile-json/default.nix
+++ b/pkgs/development/guile-modules/guile-json/default.nix
@@ -34,6 +34,6 @@ stdenv.mkDerivation rec {
     homepage = "https://savannah.nongnu.org/projects/guile-json";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ ethancedwards8 ];
-    platforms = platforms.linux;
+    platforms = platforms.all;
   };
 }
