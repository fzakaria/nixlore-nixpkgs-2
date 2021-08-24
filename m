From: =?utf-8?q?No=C3=A9_Tarbouriech?= <78071629+noe-tarbouriech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/tools/misc/staruml/default.nix
Date: Tue, 24 Aug 2021 21:21:52 +0000
Message-ID: <135599.patch.ca71c0643442@nixpkgs.nixlore.dev>
In-Reply-To: <135599@nixpkgs.nixlore.dev>
References: <135599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135599/commits/ca71c06434425456c2d38e1f7fbfeedb1cc10dc6
X-GitHub-Login: noetarbouriech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/misc/staruml/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/staruml/default.nix b/pkgs/tools/misc/staruml/default.nix
index d930ce122d10..6da6c1d352a8 100644
--- a/pkgs/tools/misc/staruml/default.nix
+++ b/pkgs/tools/misc/staruml/default.nix
@@ -9,7 +9,7 @@
 
 let
   LD_LIBRARY_PATH = lib.makeLibraryPath [
-  [ glib gtk3 xorg.libXdamage
+  glib gtk3 xorg.libXdamage
   xorg.libX11 xorg.libxcb xorg.libXcomposite
   xorg.libXcursor xorg.libXext xorg.libXfixes
   xorg.libXi xorg.libXrender xorg.libXtst
