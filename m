From: "the-furry-hubofeverything" <53921912+the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] blender: implement multi version packages
Date: Thu, 28 Sep 2023 06:57:06 +0000
Message-ID: <257780.patch.e24655dedde8@nixpkgs.nixlore.dev>
In-Reply-To: <257780@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780/commits/e24655dedde8fd73dc2f9fc79b0671b0e7ad30ba
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

moved derivation to generic.nix, passthrough `pythonPackages`

roughly referenced pkgs/minecraft-servers/default.nix

blender_3_3: init 3.3.14
blender_3_6: init 3.6.7
blender_4_0: init 4.0.2
---
 pkgs/applications/misc/blender/versions.json | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/blender/versions.json b/pkgs/applications/misc/blender/versions.json
index 003d01741dd7..388a0e1cecb9 100644
--- a/pkgs/applications/misc/blender/versions.json
+++ b/pkgs/applications/misc/blender/versions.json
@@ -1,26 +1,26 @@
 {
     "3_3": {
-        "version": "3.3.12",
+        "version": "3.3.14",
         "isLTS": true,
         "hashes": {
-            "blender": "sha256-xTdaUNayIm2SFMhIQSC3IYR9vy3Oh8A/ETHkwosOCPs=",
+            "blender": "sha256-hhRLkKvIr6AtgjqKb38cWaIAxrWT49eTRl24sKqQCAY=",
             "addons": "sha256-zrdVR1QuKoUdgZpOuQQgpjn2ehKqJ38KfJ0meFR/92s="
         }
     },
     "3_6": {
-        "version": "3.6.5",
+        "version": "3.6.7",
         "isLTS": true,
         "hashes": {
-            "blender": "sha256-U8z+xjz0vAZ9pUvRpVzcCcXfOvDmpFUPuOkgUvVwNow=",
+            "blender": "sha256-tSBnolfZHciH1HTbXL+p9DfGS42Rq0zD7G+IWxcFG/E=",
             "addons": "sha256-K4jbWuWaXtSjEqbmZC+7SnsNUJCcru1U1HuI4LCuuGM="
         }
     },
     "4_0": {
-      "version": "4.0.1",
+      "version": "4.0.2",
       "isLTS": false,
       "hashes": {
-          "blender": "sha256-pX5aa1Qlsus3NqDLfzxH3o37JpWqD7ciiQyBoQsE+/s=",
-          "addons": "sha256-NwX7JFaom2RmrYh4yHOzFSjmL9YBEXyRNa+B7xZCevY="
+          "blender": "sha256-DLSiXfi+4F3a+mb96T9SWvM0dld5DQvQpHhFgePuwuQ=",
+          "addons": "sha256-tJhI4d8drU0uRb4HLarRuihQ9FNs35e+ewclcuqB8jo="
       }
     }
 }
