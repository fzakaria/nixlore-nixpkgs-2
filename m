From: "hqurve" <hqurve@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pdcurses: use pname
Date: Fri, 30 Jul 2021 15:34:08 +0000
Message-ID: <132084.patch.b704ce6f09d1@nixpkgs.nixlore.dev>
In-Reply-To: <132084@nixpkgs.nixlore.dev>
References: <132084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132084/commits/b704ce6f09d1ce571f732465e3050d31cc7f6081
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/PDCurses/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/PDCurses/default.nix b/pkgs/development/libraries/PDCurses/default.nix
index 63196d04d0b4..8ecdb538200b 100644
--- a/pkgs/development/libraries/PDCurses/default.nix
+++ b/pkgs/development/libraries/PDCurses/default.nix
@@ -26,7 +26,7 @@ let
   maker = name: attrs:
     stdenv.mkDerivation ( base
     // {
-      name = "PDCurses-${name}";
+      pname = "PDCurses-${name}";
       sourceRoot = "source/${name}";
     } // attrs);
 
