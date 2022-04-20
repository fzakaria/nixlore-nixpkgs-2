From: "Clemens Lutz" <lutzcle@cml.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] zoom-us: 5.8.6.739 -> 5.9.1.1380
Date: Wed, 20 Apr 2022 08:04:31 +0000
Message-ID: <169410.patch.37d8962c90e7@nixpkgs.nixlore.dev>
In-Reply-To: <169410@nixpkgs.nixlore.dev>
References: <169410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169410/commits/37d8962c90e7b44a4ce72f3d0786261d8cd457e4
X-GitHub-Login: elken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 958754bfd5fa702e3c561301ca442e9fc0e80d4f)
---
 .../networking/instant-messengers/zoom-us/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index 9451dcd2d236..752fa7ba191f 100644
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -28,11 +28,11 @@
 }:
 
 let
-  version = "5.8.6.739";
+  version = "5.9.1.1380";
   srcs = {
     x86_64-linux = fetchurl {
       url = "https://zoom.us/client/${version}/zoom_x86_64.pkg.tar.xz";
-      sha256 = "12gzdfxf6xy558smsfazvjj4g1rnaiw7l2lznzlh2qazyaq6f3mq";
+      sha256 = "0r1w13y3ks377hdyil9s68vn09vh22zl6ni4693fm7cf6q49ayyw";
     };
   };
 
