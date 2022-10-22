From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordpressPackages.plugins.webp-express: init at 0.25.5
Date: Sat, 22 Oct 2022 12:12:23 +0000
Message-ID: <197211.patch.0867d04eb95b@nixpkgs.nixlore.dev>
In-Reply-To: <197211@nixpkgs.nixlore.dev>
References: <197211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197211/commits/0867d04eb95b1304f4f6885a49605e5a9dc1a37b
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web-apps/wordpress/packages/plugins.json       | 14 ++++++++++----
 .../wordpress/packages/wordpress-plugins.json      |  1 +
 2 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/packages/plugins.json b/pkgs/servers/web-apps/wordpress/packages/plugins.json
index b3cde04eb138..443967e25259 100644
--- a/pkgs/servers/web-apps/wordpress/packages/plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/plugins.json
@@ -48,10 +48,10 @@
     "version": "1.0.1"
   },
   "gutenberg": {
-    "path": "gutenberg/tags/14.3.0",
-    "rev": "2797654",
-    "sha256": "0gf9spzsljhvmvhhqcgdcbrh95y2j0idmxjxsqnv2hk0miaka00d",
-    "version": "14.3.0"
+    "path": "gutenberg/tags/14.3.1",
+    "rev": "2800224",
+    "sha256": "1irs8slis4vax8l5pnal6zlaxs6487xh84kq1c89azf9raqx4h0z",
+    "version": "14.3.1"
   },
   "jetpack": {
     "path": "jetpack/tags/11.4",
@@ -107,6 +107,12 @@
     "sha256": "0vnj7b37s9rra2m957baz8ki4z6x6acl76wgx8yj2063823q0pl2",
     "version": "19.8"
   },
+  "webp-express": {
+    "path": "webp-express/tags/0.25.5",
+    "rev": "2728620",
+    "sha256": "0m8hbz72kvzlrcb5jnyfka90xfk1dg602rwmf22xnawzbw52532p",
+    "version": "0.25.5"
+  },
   "worker": {
     "path": "worker/tags/4.9.14",
     "rev": "2739771",
diff --git a/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json b/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
index 85d92ba57d52..8a52aca60696 100644
--- a/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
@@ -16,6 +16,7 @@
 , "simple-login-captcha"
 , "static-mail-sender-configurator"
 , "webp-converter-for-media"
+, "webp-express"
 , "wordpress-seo"
 , "worker"
 , "wp-mail-smtp"
