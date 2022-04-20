From: "Clemens Lutz" <lutzcle@cml.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] zoom-us: 5.9.3.1911 -> 5.9.6.2225
Date: Wed, 20 Apr 2022 08:04:33 +0000
Message-ID: <169410.patch.6c5e898737f0@nixpkgs.nixlore.dev>
In-Reply-To: <169410@nixpkgs.nixlore.dev>
References: <169410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169410/commits/6c5e898737f02852f81e77d73a951ec8a30963e0
X-GitHub-Login: elken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ac0dbdcb935e7498c379419ccc963f37e71ee89a)
---
 .../networking/instant-messengers/zoom-us/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index a33980874553..4aa9dbc9b10c 100644
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -28,11 +28,11 @@
 }:
 
 let
-  version = "5.9.3.1911";
+  version = "5.9.6.2225";
   srcs = {
     x86_64-linux = fetchurl {
       url = "https://zoom.us/client/${version}/zoom_x86_64.pkg.tar.xz";
-      sha256 = "0pamn028k96z0j9xzv56szk7sy0czd9myqm4p3hps1gkczc9wzs4";
+      sha256 = "0rynpw2fjn9j75f34rk0rgqn9wzyzgzmwh1a3xcx7hqingv45k53";
     };
   };
 
