From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/github-teams.json: Automated sync
Date: Mon, 14 Dec 2026 00:00:55 +0000
Message-ID: <602128.patch.ab4c915ada14@nixpkgs.nixlore.dev>
In-Reply-To: <602128@nixpkgs.nixlore.dev>
References: <602128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602128/commits/ab4c915ada14fcff8711f1e79bd522462ac4003a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 243cdd45313669ec16bc53b7fec0d574b250f51b)
---
 maintainers/github-teams.json | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
index 9efa5cdbd493..dba6eabc5288 100644
--- a/maintainers/github-teams.json
+++ b/maintainers/github-teams.json
@@ -315,8 +315,7 @@
     },
     "members": {
       "friedow": 17351844,
-      "trespaul": 7453891,
-      "wamirez": 24505474
+      "trespaul": 7453891
     },
     "name": "Documentation Team"
   },
@@ -840,6 +839,18 @@
     },
     "name": "Node"
   },
+  "obs": {
+    "description": "Team for maintaining OBS and its plugins",
+    "id": 21151648,
+    "maintainers": {
+      "Mistyttm": 51770769
+    },
+    "members": {
+      "iedame": 60272,
+      "moeleak": 52288096
+    },
+    "name": "OBS"
+  },
   "ocaml": {
     "description": "Maintain the OCaml compiler and package set",
     "id": 7553013,
@@ -1131,5 +1142,14 @@
       "bobby285271": 20080233
     },
     "name": "Xfce"
+  },
+  "xr": {
+    "description": "Maintain extended reality (augmented/virtual reality) packages and modules.",
+    "id": 21155607,
+    "maintainers": {
+      "Scrumplex": 11587657
+    },
+    "members": {},
+    "name": "XR"
   }
 }
