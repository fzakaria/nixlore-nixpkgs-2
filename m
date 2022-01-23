From: "Philipp Woelfel" <philipp.woelfel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] Update pkgs/applications/misc/pdfstudio/common.nix
Date: Sun, 23 Jan 2022 08:00:29 +0000
Message-ID: <156274.patch.44dc7f94f58c@nixpkgs.nixlore.dev>
In-Reply-To: <156274@nixpkgs.nixlore.dev>
References: <156274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156274/commits/44dc7f94f58c11ef9dea5f454f66553a0dc453b6
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ivv <41924494+IvarWithoutBones@users.noreply.github.com>
---
 pkgs/applications/misc/pdfstudio/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/pdfstudio/common.nix b/pkgs/applications/misc/pdfstudio/common.nix
index 2eaf420bc780..7240e8a026e2 100644
--- a/pkgs/applications/misc/pdfstudio/common.nix
+++ b/pkgs/applications/misc/pdfstudio/common.nix
@@ -59,8 +59,8 @@ let
       runHook preInstall
 
       mkdir -p $out/{bin,share/pixmaps}
+      rm -rf opt/${pname}${year}/jre
       cp -r opt/${pname}${year} $out/share/
-      rm -rf $out/share/${pname}${year}/jre
       ln -s $out/share/${pname}${year}/.install4j/${pname}${year}.png  $out/share/pixmaps/
       ln -s $out/share/${pname}${year}/${pname}${year} $out/bin/${pname}
 
