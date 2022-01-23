From: "Philipp Woelfel" <philipp.woelfel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] Update pkgs/applications/misc/pdfstudio/default.nix
Date: Sun, 23 Jan 2022 08:00:23 +0000
Message-ID: <156274.patch.eacb8eed7081@nixpkgs.nixlore.dev>
In-Reply-To: <156274@nixpkgs.nixlore.dev>
References: <156274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156274/commits/eacb8eed7081a0e2f8a28d862d3766401385c549
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ivv <41924494+IvarWithoutBones@users.noreply.github.com>
---
 pkgs/applications/misc/pdfstudio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/pdfstudio/default.nix b/pkgs/applications/misc/pdfstudio/default.nix
index 412029ffd358..567ab63ab5dc 100644
--- a/pkgs/applications/misc/pdfstudio/default.nix
+++ b/pkgs/applications/misc/pdfstudio/default.nix
@@ -21,7 +21,7 @@
     };
   };
 
-  pdfstudioviewer = pkgs.callPackage ./common.nix rec {
+  pdfstudioviewer = callPackage ./common.nix rec {
     pname = program;
     year = "2021";
     version = "${year}.1.2";
