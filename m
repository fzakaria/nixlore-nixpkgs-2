From: "Zhu Zihao" <all_but_last@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnustep.base: Remove duplicated giflib input
Date: Wed, 01 Jun 2022 02:33:00 +0000
Message-ID: <175673.patch.21c2e9d069e2@nixpkgs.nixlore.dev>
In-Reply-To: <175673@nixpkgs.nixlore.dev>
References: <175673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175673/commits/21c2e9d069e22da92c4f1e144eeb763131aacdd3
X-GitHub-Login: cireu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnustep/base/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnustep/base/default.nix b/pkgs/desktops/gnustep/base/default.nix
index 2c28b3a0bb60..7c6127a830b4 100644
--- a/pkgs/desktops/gnustep/base/default.nix
+++ b/pkgs/desktops/gnustep/base/default.nix
@@ -25,7 +25,7 @@ gsmakeDerivation rec {
     cups
     gmp gnutls
     libffi binutils-unwrapped
-    libjpeg libtiff libpng giflib giflib
+    libjpeg libtiff libpng giflib
     libxml2 libxslt libiconv
     libobjc libgcrypt
     icu
