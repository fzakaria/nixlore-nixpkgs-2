From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordpress: update languages and plugins
Date: Wed, 17 May 2023 15:49:17 +0000
Message-ID: <232453.patch.092f89bc39fb@nixpkgs.nixlore.dev>
In-Reply-To: <232453@nixpkgs.nixlore.dev>
References: <232453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232453/commits/092f89bc39fb2d704facbfbc82e31529ce0a0c17
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web-apps/wordpress/packages/languages.json       | 12 ++++++------
 .../servers/web-apps/wordpress/packages/plugins.json |  8 ++++----
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/packages/languages.json b/pkgs/servers/web-apps/wordpress/packages/languages.json
index bcd9e0e43431..d48681583b5e 100644
--- a/pkgs/servers/web-apps/wordpress/packages/languages.json
+++ b/pkgs/servers/web-apps/wordpress/packages/languages.json
@@ -1,20 +1,20 @@
 {
   "de_DE": {
     "path": "de_DE",
-    "rev": "1119825",
-    "sha256": "061shaaidc97h03nq8kd0q36xx6y7h7zr3jnd3p5zdniy6ja6vbm",
+    "rev": "1125866",
+    "sha256": "1igf7zlws3l1vw8pvmdfzpqaarc4yjdcgz2qkzi14wnf3sna66p9",
     "version": "6.2"
   },
   "fr_FR": {
     "path": "fr_FR",
-    "rev": "1120221",
-    "sha256": "13g0p3l9jrmwqrrync4ga73mfywycas2gk4nxqkmiin7ny9bpb30",
+    "rev": "1124123",
+    "sha256": "1830p1fyjij31ilvdaqyjvbgjkaavkqq18ckmmg7mswl6ij9zigs",
     "version": "6.2"
   },
   "ro_RO": {
     "path": "ro_RO",
-    "rev": "1123381",
-    "sha256": "02x9y7qy0v7wgvwxclx5i67la720vdqnib3wkwk0yg7r1jj6wp7c",
+    "rev": "1124117",
+    "sha256": "0cgpwm8wrmj68b2q3g4nq5dnvmx4g7qh11nq0yq5hgnlwrb8dx5g",
     "version": "6.2"
   }
 }
diff --git a/pkgs/servers/web-apps/wordpress/packages/plugins.json b/pkgs/servers/web-apps/wordpress/packages/plugins.json
index 97186d879a19..384e8acf10de 100644
--- a/pkgs/servers/web-apps/wordpress/packages/plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/plugins.json
@@ -96,10 +96,10 @@
     "version": "2.06"
   },
   "mailpoet": {
-    "path": "mailpoet/tags/4.15.0",
-    "rev": "2910098",
-    "sha256": "1qqm784ikq5jdvnas1a67xzrj6hq8aa54bi1xh20fq9b9jwpv5na",
-    "version": "4.15.0"
+    "path": "mailpoet/tags/4.16.0",
+    "rev": "2912930",
+    "sha256": "0ij8g9bnni0ki4ks5sdq83pd8nqqfj3yf6by1v44splq2a5ix81g",
+    "version": "4.16.0"
   },
   "merge-minify-refresh": {
     "path": "merge-minify-refresh/trunk",
