From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_factorio:_1.1.32_=E2=86=92_1.1.34?=
Date: Thu, 03 Jun 2021 16:07:58 +0000
Message-ID: <125523.patch.05196d0cf44e@nixpkgs.nixlore.dev>
In-Reply-To: <125523@nixpkgs.nixlore.dev>
References: <125523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125523/commits/05196d0cf44e0c8b7f2a349e7bc561655c4066ed
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Experimental branch dropped, as it does not currently exist.
---
 pkgs/games/factorio/update.py     |  2 +-
 pkgs/games/factorio/versions.json | 48 ++++++++-----------------------
 2 files changed, 13 insertions(+), 37 deletions(-)

diff --git a/pkgs/games/factorio/update.py b/pkgs/games/factorio/update.py
index b1cdce6b4aa1..e08a79a7d812 100755
--- a/pkgs/games/factorio/update.py
+++ b/pkgs/games/factorio/update.py
@@ -58,7 +58,7 @@ RELEASE_TYPES = [
 ]
 
 RELEASE_CHANNELS = [
-    ReleaseChannel("experimental"),
+    #ReleaseChannel("experimental"),
     ReleaseChannel("stable"),
 ]
 
diff --git a/pkgs/games/factorio/versions.json b/pkgs/games/factorio/versions.json
index 3496fd324c04..0f3a8b31f3da 100644
--- a/pkgs/games/factorio/versions.json
+++ b/pkgs/games/factorio/versions.json
@@ -1,57 +1,33 @@
 {
   "x86_64-linux": {
     "alpha": {
-      "experimental": {
-        "name": "factorio_alpha_x64-1.1.33.tar.xz",
-        "needsAuth": true,
-        "sha256": "0qgr609w8pgjpmh8ycf0b846v0i019b393x71i790lb7vcygl2aa",
-        "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.33/alpha/linux64",
-        "version": "1.1.33"
-      },
       "stable": {
-        "name": "factorio_alpha_x64-1.1.32.tar.xz",
+        "name": "factorio_alpha_x64-1.1.34.tar.xz",
         "needsAuth": true,
-        "sha256": "0ciz7y8xqlk9vg3akvflq1aabzgbqpazfnihyk4gsadk12b6a490",
+        "sha256": "1gba6ivxdhj8khk6kfja2nzvqbbjlq1gzk8vlb23mkzqcmf4gnqc",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.32/alpha/linux64",
-        "version": "1.1.32"
+        "url": "https://factorio.com/get-download/1.1.34/alpha/linux64",
+        "version": "1.1.34"
       }
     },
     "demo": {
-      "experimental": {
-        "name": "factorio_demo_x64-1.1.30.tar.xz",
-        "needsAuth": false,
-        "sha256": "1b3na8xn9lhlvrsd6hxr130nf9p81s26n25a4qdgkczz6waysgjv",
-        "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.30/demo/linux64",
-        "version": "1.1.30"
-      },
       "stable": {
-        "name": "factorio_demo_x64-1.1.32.tar.xz",
+        "name": "factorio_demo_x64-1.1.34.tar.xz",
         "needsAuth": false,
-        "sha256": "19zwl20hn8hh942avqri1kslf7dcqi9nim50vh4w5d0493srybfw",
+        "sha256": "1ld373lxfx1xbaqq394az8sxfxpjwkyqwwr77wbmg4sm2g9dinxm",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.32/demo/linux64",
-        "version": "1.1.32"
+        "url": "https://factorio.com/get-download/1.1.34/demo/linux64",
+        "version": "1.1.34"
       }
     },
     "headless": {
-      "experimental": {
-        "name": "factorio_headless_x64-1.1.33.tar.xz",
-        "needsAuth": false,
-        "sha256": "0iv667l25aaij3g9v3mqxhkpphfbc6dhdghsg5qdw4l59vh6fpd4",
-        "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.33/headless/linux64",
-        "version": "1.1.33"
-      },
       "stable": {
-        "name": "factorio_headless_x64-1.1.32.tar.xz",
+        "name": "factorio_headless_x64-1.1.34.tar.xz",
         "needsAuth": false,
-        "sha256": "0dg98ycs7m8rm996pk0p1iajalpmiy30p0pwr9dw2chf1d887kvz",
+        "sha256": "0sfafdvfhhvxnhf7q23xnvckx8nihg5xzzc6dw39a3iprwhr75i1",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.32/headless/linux64",
-        "version": "1.1.32"
+        "url": "https://factorio.com/get-download/1.1.34/headless/linux64",
+        "version": "1.1.34"
       }
     }
   }
