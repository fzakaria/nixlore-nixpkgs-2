From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordpressPackages.plugins.worker: init at 4.9.14
Date: Wed, 12 Oct 2022 16:43:18 +0000
Message-ID: <195683.patch.96fa2023535f@nixpkgs.nixlore.dev>
In-Reply-To: <195683@nixpkgs.nixlore.dev>
References: <195683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195683/commits/96fa2023535f2768db28622b056140ee1e8d9d58
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wordpress/packages/languages.json         |  6 ++--
 .../web-apps/wordpress/packages/plugins.json  | 34 +++++++++++--------
 .../wordpress/packages/wordpress-plugins.json |  1 +
 3 files changed, 24 insertions(+), 17 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/packages/languages.json b/pkgs/servers/web-apps/wordpress/packages/languages.json
index f5847cad4c9b..03e49d39c454 100644
--- a/pkgs/servers/web-apps/wordpress/packages/languages.json
+++ b/pkgs/servers/web-apps/wordpress/packages/languages.json
@@ -1,9 +1,9 @@
 {
   "de_DE": {
     "path": "de_DE",
-    "rev": "932483",
-    "sha256": "1n4rf1bkr8xr6yqxd7c6s4ha3ll819fbfiqln57is9knfpdd6fnq",
-    "version": "5.8"
+    "rev": "963003",
+    "sha256": "167zar1gp2jb6nx5nb5367mxk7b8c481gmg75m1s82y4mzlprc55",
+    "version": "5.9"
   },
   "fr_FR": {
     "path": "fr_FR",
diff --git a/pkgs/servers/web-apps/wordpress/packages/plugins.json b/pkgs/servers/web-apps/wordpress/packages/plugins.json
index 85b103da39d0..e474a1f3fdba 100644
--- a/pkgs/servers/web-apps/wordpress/packages/plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/plugins.json
@@ -60,16 +60,16 @@
     "version": "3.0.3"
   },
   "lightbox-photoswipe": {
-    "path": "lightbox-photoswipe/tags/5.0.16",
-    "rev": "2790158",
-    "sha256": "1pd83v7nz2l002z1y27h97gmhcdcbvsfi8x7llrg9vzijrx0vf18",
-    "version": "5.0.16"
+    "path": "lightbox-photoswipe/tags/5.0.18",
+    "rev": "2796750",
+    "sha256": "1c6wnxq70rxqj95w0ygnhkl8kxnvcpy4sxj2nniim0wsilpr3w8g",
+    "version": "5.0.18"
   },
   "mailpoet": {
-    "path": "mailpoet/tags/3.100.1",
-    "rev": "2795092",
-    "sha256": "0wgzmicf6mmkmkwsxxaz2d8sylvq6v0a98nbc2yswd11l4igc8ld",
-    "version": "3.100.1"
+    "path": "mailpoet/tags/3.100.2",
+    "rev": "2797181",
+    "sha256": "04vxwxdvpp80hh381xb88g81i9ps1imvvax5nljjx7nywwc5p9ci",
+    "version": "3.100.2"
   },
   "opengraph": {
     "path": "opengraph/tags/1.11.0",
@@ -90,15 +90,21 @@
     "version": "0.9.3"
   },
   "webp-converter-for-media": {
-    "path": "webp-converter-for-media/tags/5.2.4",
-    "rev": "2791011",
-    "sha256": "18y0yrngywz0zlxd67cn16nvzypb395rhsfavfyl6pq0ygymcxnm",
-    "version": "5.2.4"
+    "path": "webp-converter-for-media/tags/5.3.0",
+    "rev": "2797448",
+    "sha256": "1w6i4z09rj9prj4skv9j2m45nsi1an092j2frfzf1wmdacvsrmvh",
+    "version": "5.3.0"
+  },
+  "worker": {
+    "path": "worker/tags/4.9.14",
+    "rev": "2739771",
+    "sha256": "14bq99cdpdqp1vydhgk3n4gyi99w1b0x1xkz1rnalj0xgqiq19hd",
+    "version": "4.9.14"
   },
   "wp-change-email-sender": {
     "path": "wp-change-email-sender/trunk",
-    "rev": "2655179",
-    "sha256": "0dv5604mn4ly2zm6mwqf5y8vp9cfiw70v66bimvgbahxz4i2w23q",
+    "rev": "2796798",
+    "sha256": "1wkj15vclbh4l38fkrmbmc4w7lapfydq9rrpn508ki19f4544dam",
     "version": "1.0"
   },
   "wp-gdpr-compliance": {
diff --git a/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json b/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
index bef597c40f83..a66a06789235 100644
--- a/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
@@ -15,6 +15,7 @@
 , "simple-login-captcha"
 , "static-mail-sender-configurator"
 , "webp-converter-for-media"
+, "worker"
 , "wp-mail-smtp"
 , "wp-gdpr-compliance"
 , "wp-statistics"
