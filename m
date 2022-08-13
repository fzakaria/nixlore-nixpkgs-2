From: "Philipp" <philipp+dev@xndr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] element-*: 1.9.2 -> 1.9.7
Date: Sat, 13 Aug 2022 14:58:19 +0000
Message-ID: <186456.patch.fcfe228a6104@nixpkgs.nixlore.dev>
In-Reply-To: <186456@nixpkgs.nixlore.dev>
References: <186456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186456/commits/fcfe228a61046ce21425f1b489ba0a59d401a09c
X-GitHub-Login: ali-abrar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../element/element-desktop-package.json      |  6 +-
 .../element/element-desktop-yarndeps.nix      | 56 +++++++++----------
 .../element/element-desktop.nix               |  4 +-
 .../element/element-web.nix                   |  4 +-
 4 files changed, 35 insertions(+), 35 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop-package.json b/pkgs/applications/networking/instant-messengers/element/element-desktop-package.json
index 9cca8b95b821..88ac40b4134f 100644
--- a/pkgs/applications/networking/instant-messengers/element/element-desktop-package.json
+++ b/pkgs/applications/networking/instant-messengers/element/element-desktop-package.json
@@ -2,7 +2,7 @@
   "name": "element-desktop",
   "productName": "Element",
   "main": "lib/electron-main.js",
-  "version": "1.9.2",
+  "version": "1.9.7",
   "description": "A feature-rich client for Matrix.org",
   "author": "Element",
   "repository": {
@@ -54,7 +54,7 @@
     "@types/minimist": "^1.2.1",
     "@typescript-eslint/eslint-plugin": "^4.17.0",
     "@typescript-eslint/parser": "^4.17.0",
-    "allchange": "^1.0.2",
+    "allchange": "^1.0.6",
     "asar": "^2.0.1",
     "chokidar": "^3.5.2",
     "electron": "13.5",
@@ -83,7 +83,7 @@
   },
   "build": {
     "appId": "im.riot.app",
-    "electronVersion": "13.5.1",
+    "electronVersion": "13.5.2",
     "files": [
       "package.json",
       {
diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop-yarndeps.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop-yarndeps.nix
index 0d7047377c08..b5d9dfd9ee37 100644
--- a/pkgs/applications/networking/instant-messengers/element/element-desktop-yarndeps.nix
+++ b/pkgs/applications/networking/instant-messengers/element/element-desktop-yarndeps.nix
@@ -146,11 +146,11 @@
       };
     }
     {
-      name = "_electron_get___get_1.13.0.tgz";
+      name = "_electron_get___get_1.13.1.tgz";
       path = fetchurl {
-        name = "_electron_get___get_1.13.0.tgz";
-        url  = "https://registry.yarnpkg.com/@electron/get/-/get-1.13.0.tgz";
-        sha1 = "95c6bcaff4f9a505ea46792424f451efea89228c";
+        name = "_electron_get___get_1.13.1.tgz";
+        url  = "https://registry.yarnpkg.com/@electron/get/-/get-1.13.1.tgz";
+        sha1 = "42a0aa62fd1189638bd966e23effaebb16108368";
       };
     }
     {
@@ -730,11 +730,11 @@
       };
     }
     {
-      name = "_types_node___node_14.17.21.tgz";
+      name = "_types_node___node_14.18.0.tgz";
       path = fetchurl {
-        name = "_types_node___node_14.17.21.tgz";
-        url  = "https://registry.yarnpkg.com/@types/node/-/node-14.17.21.tgz";
-        sha1 = "6359d8cf73481e312a43886fa50afc70ce5592c6";
+        name = "_types_node___node_14.18.0.tgz";
+        url  = "https://registry.yarnpkg.com/@types/node/-/node-14.18.0.tgz";
+        sha1 = "98df2397f6936bfbff4f089e40e06fa5dd88d32a";
       };
     }
     {
@@ -898,11 +898,11 @@
       };
     }
     {
-      name = "allchange___allchange_1.0.3.tgz";
+      name = "allchange___allchange_1.0.6.tgz";
       path = fetchurl {
-        name = "allchange___allchange_1.0.3.tgz";
-        url  = "https://registry.yarnpkg.com/allchange/-/allchange-1.0.3.tgz";
-        sha1 = "f8814ddfbcfe39a01bf4570778ee7e6d9ff0ebb3";
+        name = "allchange___allchange_1.0.6.tgz";
+        url  = "https://registry.yarnpkg.com/allchange/-/allchange-1.0.6.tgz";
+        sha1 = "f905918255541dc92d6a1f5cdf758db4597f569c";
       };
     }
     {
@@ -1633,14 +1633,6 @@
         sha1 = "3d7cf4464db6446ea644bf4b39507f9851008e8e";
       };
     }
-    {
-      name = "core_js___core_js_3.18.2.tgz";
-      path = fetchurl {
-        name = "core_js___core_js_3.18.2.tgz";
-        url  = "https://registry.yarnpkg.com/core-js/-/core-js-3.18.2.tgz";
-        sha1 = "63a551e8a29f305cd4123754846e65896619ba5b";
-      };
-    }
     {
       name = "core_util_is___core_util_is_1.0.2.tgz";
       path = fetchurl {
@@ -1769,6 +1761,14 @@
         sha1 = "72580b7e9145fb39b6676f9c5e5fb100b934179a";
       };
     }
+    {
+      name = "debug___debug_4.3.3.tgz";
+      path = fetchurl {
+        name = "debug___debug_4.3.3.tgz";
+        url  = "https://registry.yarnpkg.com/debug/-/debug-4.3.3.tgz";
+        sha1 = "04266e0b70a98d4462e6e288e38259213332b664";
+      };
+    }
     {
       name = "decompress_response___decompress_response_3.3.0.tgz";
       path = fetchurl {
@@ -2010,11 +2010,11 @@
       };
     }
     {
-      name = "electron___electron_13.5.1.tgz";
+      name = "electron___electron_13.5.2.tgz";
       path = fetchurl {
-        name = "electron___electron_13.5.1.tgz";
-        url  = "https://registry.yarnpkg.com/electron/-/electron-13.5.1.tgz";
-        sha1 = "76c02c39be228532f886a170b472cbd3d93f0d0f";
+        name = "electron___electron_13.5.2.tgz";
+        url  = "https://registry.yarnpkg.com/electron/-/electron-13.5.2.tgz";
+        sha1 = "5c5826e58a5e12bb5ca8047b789d07b45260ecbc";
       };
     }
     {
@@ -2618,11 +2618,11 @@
       };
     }
     {
-      name = "global_agent___global_agent_2.2.0.tgz";
+      name = "global_agent___global_agent_3.0.0.tgz";
       path = fetchurl {
-        name = "global_agent___global_agent_2.2.0.tgz";
-        url  = "https://registry.yarnpkg.com/global-agent/-/global-agent-2.2.0.tgz";
-        sha1 = "566331b0646e6bf79429a16877685c4a1fbf76dc";
+        name = "global_agent___global_agent_3.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/global-agent/-/global-agent-3.0.0.tgz";
+        sha1 = "ae7cd31bd3583b93c5a16437a1afe27cc33a1ab6";
       };
     }
     {
diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
index 1bf2d349e1f1..5cfea2a6eb3e 100644
--- a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
+++ b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
@@ -19,12 +19,12 @@
 
 let
   executableName = "element-desktop";
-  version = "1.9.2";
+  version = "1.9.7";
   src = fetchFromGitHub {
     owner = "vector-im";
     repo = "element-desktop";
     rev = "v${version}";
-    sha256 = "sha256-F1uyyBbs+U7tQzRtn+p923Z/BY8Nwxr/JTMYwsak8W8=";
+    sha256 = "sha256-bUzIIPNVgK2whQJoEZOaoa+jsJx4No+xji6hXK6wxFY=";
   };
 in mkYarnPackage rec {
   name = "element-desktop-${version}";
diff --git a/pkgs/applications/networking/instant-messengers/element/element-web.nix b/pkgs/applications/networking/instant-messengers/element/element-web.nix
index ca10fb2131f3..7feccb93dc32 100644
--- a/pkgs/applications/networking/instant-messengers/element/element-web.nix
+++ b/pkgs/applications/networking/instant-messengers/element/element-web.nix
@@ -12,11 +12,11 @@ let
 
 in stdenv.mkDerivation rec {
   pname = "element-web";
-  version = "1.9.2";
+  version = "1.9.7";
 
   src = fetchurl {
     url = "https://github.com/vector-im/element-web/releases/download/v${version}/element-v${version}.tar.gz";
-    sha256 = "sha256-Qkn0vyZGvBAeOfTzxydWzjFQJwY39INAhwZNX4xsM7U=";
+    sha256 = "sha256-Q/PAHunpIq/+wnj8DMW5yf87k65pCHYnQXrzhe23obs=";
   };
 
   installPhase = ''
