From: "Justin Humm" <justin.humm@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] imagemagick6: add erictapen as maintainer
Date: Sun, 14 Mar 2021 23:03:45 +0000
Message-ID: <116363.patch.2c1513f9c767@nixpkgs.nixlore.dev>
In-Reply-To: <116363@nixpkgs.nixlore.dev>
References: <116363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116363/commits/2c1513f9c767d17cb034f7ae550b04d2c0894d98
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c528ddd2da8ebe1c441f4ebde6ff5757673127d0)
---
 pkgs/applications/graphics/ImageMagick/6.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/graphics/ImageMagick/6.x.nix b/pkgs/applications/graphics/ImageMagick/6.x.nix
index 31ea83fce233..13a4bc2b1846 100644
--- a/pkgs/applications/graphics/ImageMagick/6.x.nix
+++ b/pkgs/applications/graphics/ImageMagick/6.x.nix
@@ -80,6 +80,7 @@ stdenv.mkDerivation rec {
     changelog = "https://legacy.imagemagick.org/script/changelog.php";
     description = "A software suite to create, edit, compose, or convert bitmap images";
     platforms = platforms.linux ++ platforms.darwin;
+    maintainers = with maintainers; [ erictapen ];
     license = licenses.asl20;
   };
 }
