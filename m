From: "Hx0S" <42845381+Hx0S@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/graphics/barcode/default.nix
Date: Thu, 26 Nov 2020 18:34:14 +0000
Message-ID: <105060.patch.a1e8e529a2ba@nixpkgs.nixlore.dev>
In-Reply-To: <105060@nixpkgs.nixlore.dev>
References: <105060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105060/commits/a1e8e529a2ba5f9def2521cd46fb31f21f06e231
X-GitHub-Login: Hx0S
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/graphics/barcode/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/barcode/default.nix b/pkgs/tools/graphics/barcode/default.nix
index cc2c760dd5ef..50a3fd7ae3ee 100644
--- a/pkgs/tools/graphics/barcode/default.nix
+++ b/pkgs/tools/graphics/barcode/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     description = "GNU barcode generator";
     maintainers = with maintainers; [ raskin ];
-    platforms = platforms.unix; # Maybe other non-darwin Unix
+    platforms = platforms.unix;
     downloadPage = "https://ftp.gnu.org/gnu/barcode/";
     updateWalker = true;
     homepage = "https://www.gnu.org/software/barcode/";
