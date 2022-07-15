From: "Guillaume Girol" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdiskmark: cleanup meta
Date: Fri, 15 Jul 2022 15:25:04 +0000
Message-ID: <181605.patch.4a5bc261380e@nixpkgs.nixlore.dev>
In-Reply-To: <181605@nixpkgs.nixlore.dev>
References: <181605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181605/commits/4a5bc261380ec592ebe9c98a40ad5b865b991849
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ivv <41924494+IvarWithoutBones@users.noreply.github.com>
---
 pkgs/tools/filesystems/kdiskmark/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/filesystems/kdiskmark/default.nix b/pkgs/tools/filesystems/kdiskmark/default.nix
index 5975b22df22e..b12da3eade3d 100644
--- a/pkgs/tools/filesystems/kdiskmark/default.nix
+++ b/pkgs/tools/filesystems/kdiskmark/default.nix
@@ -47,8 +47,8 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://github.com/JonMagon/KDiskMark";
     maintainers = [ maintainers.symphorien ];
-    license = [ lib.licenses.gpl3Only ];
-    platforms = lib.platforms.linux;
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
   };
 }
 
