From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] djvu2pdf: fix broken homepage URL
Date: Sat, 16 Jan 2021 23:58:04 +0000
Message-ID: <109587.patch.7d886df96da9@nixpkgs.nixlore.dev>
In-Reply-To: <109587@nixpkgs.nixlore.dev>
References: <109587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109587/commits/7d886df96da9f8b61f2e5d5a5f1538deaec24be8
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also updated to the appropriate license.
---
 pkgs/tools/typesetting/djvu2pdf/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/typesetting/djvu2pdf/default.nix b/pkgs/tools/typesetting/djvu2pdf/default.nix
index 351fbe75bd46..e6c8f80f9d25 100644
--- a/pkgs/tools/typesetting/djvu2pdf/default.nix
+++ b/pkgs/tools/typesetting/djvu2pdf/default.nix
@@ -22,9 +22,8 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Convert DjVu files to PDF files";
-    homepage = "https://0x2a.at/s/projects/djvu2pdf";
-    license = lib.licenses.gpl2;
+    homepage = "https://0x2a.at/site/projects/djvu2pdf/";
+    license = lib.licenses.gpl1Only;
     platforms = lib.platforms.all;
-    inherit version;
   };
 }
