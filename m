From: "Philipp Woelfel" <philipp.woelfel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] Update pkgs/applications/misc/pdfstudio/common.nix
Date: Sun, 23 Jan 2022 08:00:28 +0000
Message-ID: <156274.patch.81896f72a843@nixpkgs.nixlore.dev>
In-Reply-To: <156274@nixpkgs.nixlore.dev>
References: <156274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156274/commits/81896f72a843e1a7bec41c399a03a3b99db48f08
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ivv <41924494+IvarWithoutBones@users.noreply.github.com>
---
 pkgs/applications/misc/pdfstudio/common.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/pdfstudio/common.nix b/pkgs/applications/misc/pdfstudio/common.nix
index 943e1ce8b6b0..2eaf420bc780 100644
--- a/pkgs/applications/misc/pdfstudio/common.nix
+++ b/pkgs/applications/misc/pdfstudio/common.nix
@@ -58,9 +58,7 @@ let
     installPhase = ''
       runHook preInstall
 
-      mkdir -p $out/bin
-      mkdir -p $out/share
-      mkdir -p $out/share/pixmaps
+      mkdir -p $out/{bin,share/pixmaps}
       cp -r opt/${pname}${year} $out/share/
       rm -rf $out/share/${pname}${year}/jre
       ln -s $out/share/${pname}${year}/.install4j/${pname}${year}.png  $out/share/pixmaps/
