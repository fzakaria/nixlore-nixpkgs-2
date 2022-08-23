From: "Grace Dinh" <34658064+gdinh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dlib: add Darwin support
Date: Tue, 23 Aug 2022 23:39:50 +0000
Message-ID: <188105.patch.c924ea1eaa50@nixpkgs.nixlore.dev>
In-Reply-To: <188105@nixpkgs.nixlore.dev>
References: <188105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188105/commits/c924ea1eaa50e2d5bc88affcbf66362616225d3a
X-GitHub-Login: gdinh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/dlib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/dlib/default.nix b/pkgs/development/libraries/dlib/default.nix
index 11a80987dcab..7245dbfe32f8 100644
--- a/pkgs/development/libraries/dlib/default.nix
+++ b/pkgs/development/libraries/dlib/default.nix
@@ -35,6 +35,6 @@ stdenv.mkDerivation rec {
     homepage = "http://www.dlib.net";
     license = licenses.boost;
     maintainers = with maintainers; [ christopherpoole ma27 ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
