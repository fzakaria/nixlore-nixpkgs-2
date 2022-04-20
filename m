From: "Clemens Lutz" <lutzcle@cml.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] zoom-us: 5.9.1.1380 -> 5.9.3.1911
Date: Wed, 20 Apr 2022 08:04:32 +0000
Message-ID: <169410.patch.caddf7d637b2@nixpkgs.nixlore.dev>
In-Reply-To: <169410@nixpkgs.nixlore.dev>
References: <169410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169410/commits/caddf7d637b28fb6ce47ac3d40e4846d7ed41700
X-GitHub-Login: elken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 940737fcf494df9981f0fbf3e55f352cdb4d543c)
---
 .../networking/instant-messengers/zoom-us/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index 752fa7ba191f..a33980874553 100644
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -28,11 +28,11 @@
 }:
 
 let
-  version = "5.9.1.1380";
+  version = "5.9.3.1911";
   srcs = {
     x86_64-linux = fetchurl {
       url = "https://zoom.us/client/${version}/zoom_x86_64.pkg.tar.xz";
-      sha256 = "0r1w13y3ks377hdyil9s68vn09vh22zl6ni4693fm7cf6q49ayyw";
+      sha256 = "0pamn028k96z0j9xzv56szk7sy0czd9myqm4p3hps1gkczc9wzs4";
     };
   };
 
