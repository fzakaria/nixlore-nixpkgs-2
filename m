From: "Philipp Woelfel" <philipp.woelfel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] Update pkgs/applications/misc/pdfstudio/default.nix
Date: Sun, 23 Jan 2022 08:00:19 +0000
Message-ID: <156274.patch.b03e50a7bd80@nixpkgs.nixlore.dev>
In-Reply-To: <156274@nixpkgs.nixlore.dev>
References: <156274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156274/commits/b03e50a7bd8075e27d954b1a12da135f53d30e07
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ivv <41924494+IvarWithoutBones@users.noreply.github.com>
---
 pkgs/applications/misc/pdfstudio/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/pdfstudio/default.nix b/pkgs/applications/misc/pdfstudio/default.nix
index 37fc24cc94c2..f4c60883ab88 100644
--- a/pkgs/applications/misc/pdfstudio/default.nix
+++ b/pkgs/applications/misc/pdfstudio/default.nix
@@ -26,7 +26,6 @@
     year = "2021";
     version = "${year}.1.2";
     desktopName = "PDF Studio Viewer";
-    extraBuildInputs = [ ];
     src = fetchurl {
       url = "https://download.qoppa.com/${pname}/v${year}/PDFStudioViewer_v${
           builtins.replaceStrings [ "." ] [ "_" ] version
