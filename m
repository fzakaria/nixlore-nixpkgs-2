From: "Philipp Riegger" <philipp@riegger.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] factorio-mods: update mod list
Date: Mon, 08 Jun 2020 12:06:37 +0000
Message-ID: <89799.patch.88690950c8e8@nixpkgs.nixlore.dev>
In-Reply-To: <89799@nixpkgs.nixlore.dev>
References: <89799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89799/commits/88690950c8e82e533ab279cde6a4129c391f5d8e
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/mods.json | 55 ++++++++++++++++++++++++++++-------
 1 file changed, 44 insertions(+), 11 deletions(-)

diff --git a/pkgs/games/factorio/mods.json b/pkgs/games/factorio/mods.json
index f3959d3c7e4e..a2678d4bce58 100644
--- a/pkgs/games/factorio/mods.json
+++ b/pkgs/games/factorio/mods.json
@@ -14,6 +14,21 @@
       "bobplates"
     ]
   },
+  {
+    "name": "bobclasses",
+    "version": "0.18.8",
+    "src": {
+      "name": "bobclasses_0.18.8.zip",
+      "url": "https://mods.factorio.com//download/bobclasses/5edd6b3cfd6b7c000dcec7af",
+      "sha1": "1fyk9idbz4psgf1z15j91b37zc37f7kk"
+    },
+    "deps": [
+      "boblibrary"
+    ],
+    "optionalDeps": [
+      "bobplates"
+    ]
+  },
   {
     "name": "bobconfig",
     "version": "0.14.0",
@@ -51,6 +66,19 @@
     "deps": [],
     "optionalDeps": []
   },
+  {
+    "name": "bobequipment",
+    "version": "0.18.1",
+    "src": {
+      "name": "bobequipment_0.18.1.zip",
+      "url": "https://mods.factorio.com//download/bobequipment/5e6aa917d1a668000ef959b7",
+      "sha1": "f1nz3j4z6p4i2sr0fjpq3h21ri9bx54j"
+    },
+    "deps": [
+      "boblibrary"
+    ],
+    "optionalDeps": []
+  },
   {
     "name": "bobgreenhouse",
     "version": "0.18.1",
@@ -213,15 +241,20 @@
     ]
   },
   {
-    "name": "bobtechsave",
-    "version": "0.14.2",
+    "name": "bobvehicleequipment",
+    "version": "0.18.1",
     "src": {
-      "name": "bobtechsave_0.14.2.zip",
-      "url": "https://mods.factorio.com//download/bobtechsave/5a5f1ae6adcc441024d746e2",
-      "sha1": "swqiz9ywllg6xsfm5h2x832a84glb6xf"
+      "name": "bobvehicleequipment_0.18.1.zip",
+      "url": "https://mods.factorio.com//download/bobvehicleequipment/5e6aaa26d1a668000ef977d3",
+      "sha1": "5fv8135j2jrxv61m24akil2daxgqp7wj"
     },
-    "deps": [],
-    "optionalDeps": []
+    "deps": [
+      "boblibrary"
+    ],
+    "optionalDeps": [
+      "boblogistics",
+      "bobwarfare"
+    ]
   },
   {
     "name": "bobwarfare",
@@ -241,11 +274,11 @@
   },
   {
     "name": "clock",
-    "version": "0.18.1",
+    "version": "0.18.2",
     "src": {
-      "name": "clock_0.18.1.zip",
-      "url": "https://mods.factorio.com//download/clock/5edd6b4c0c4233000b59f065",
-      "sha1": "c5granjd8sfx6f33a4wwzn7b13xqkd6s"
+      "name": "clock_0.18.2.zip",
+      "url": "https://mods.factorio.com//download/clock/5ede20bca9868c003ce1c8a3",
+      "sha1": "gsxbn06ly8hfa9w29qbaxnc0ln48jlka"
     },
     "deps": [],
     "optionalDeps": []
