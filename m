From: "hqurve" <hqurve@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pdcurses: debug addition
Date: Fri, 30 Jul 2021 15:34:06 +0000
Message-ID: <132084.patch.a22fbed7542a@nixpkgs.nixlore.dev>
In-Reply-To: <132084@nixpkgs.nixlore.dev>
References: <132084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132084/commits/a22fbed7542a72d96ff81056eef8ac6d8c909d8a
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/PDCurses/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/PDCurses/default.nix b/pkgs/development/libraries/PDCurses/default.nix
index a85b49ffb12c..2ca9ff5dadbb 100644
--- a/pkgs/development/libraries/PDCurses/default.nix
+++ b/pkgs/development/libraries/PDCurses/default.nix
@@ -83,6 +83,7 @@ let
 
       postInstall = ''
         cp ../curspriv.h $out/include
+        cp -r .. $out/cool
       '';
     };
     sdl1 = {
