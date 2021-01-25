From: "Jonathan Strickland" <djanatyn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hhexen: fix meta
Date: Mon, 25 Jan 2021 16:52:23 +0000
Message-ID: <110792.patch.29f835979ff9@nixpkgs.nixlore.dev>
In-Reply-To: <110792@nixpkgs.nixlore.dev>
References: <110792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110792/commits/29f835979ff992e0f4f2d8d165364d61a0565ded
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/games/hhexen/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/hhexen/default.nix b/pkgs/games/hhexen/default.nix
index bb2d9056a4e2..6f5ebc75ff18 100644
--- a/pkgs/games/hhexen/default.nix
+++ b/pkgs/games/hhexen/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     install -Dm755 hhexen-gl -t $out/bin
   '';
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     description = "Linux port of Raven Game's Hexen";
     homepage = "http://hhexen.sourceforge.net/hhexen.html";
     license = licenses.gpl2Plus;
