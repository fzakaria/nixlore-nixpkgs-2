From: "Philipp Woelfel" <philipp.woelfel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] Update pkgs/applications/misc/pdfstudio/default.nix
Date: Sun, 23 Jan 2022 08:00:30 +0000
Message-ID: <156274.patch.fc0e5fb06702@nixpkgs.nixlore.dev>
In-Reply-To: <156274@nixpkgs.nixlore.dev>
References: <156274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156274/commits/fc0e5fb0670232c2caab5484ec04fcebd30d3f9e
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ivv <41924494+IvarWithoutBones@users.noreply.github.com>
---
 pkgs/applications/misc/pdfstudio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/pdfstudio/default.nix b/pkgs/applications/misc/pdfstudio/default.nix
index 2836f119088a..368bbb82e77b 100644
--- a/pkgs/applications/misc/pdfstudio/default.nix
+++ b/pkgs/applications/misc/pdfstudio/default.nix
@@ -11,7 +11,7 @@
     version = "${year}.1.2";
     desktopName = "PDF Studio";
     longDescription = ''
-    PDF Studio is an easy to use, full-featured PDF editing software. This is the standard/pro edition, which requires a license. For the free PDF Studio Viewer see the package pdfstudioviewer.
+      PDF Studio is an easy to use, full-featured PDF editing software. This is the standard/pro edition, which requires a license. For the free PDF Studio Viewer see the package pdfstudioviewer.
     '';
     extraBuildInputs = [
       libgccjit #for libstdc++.so.6 and libgomp.so.1
