From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordpressPackages.plugins.merge-minify-refresh: init at 1.13.2
Date: Mon, 24 Oct 2022 12:59:41 +0000
Message-ID: <197540.patch.35a52564f8e2@nixpkgs.nixlore.dev>
In-Reply-To: <197540@nixpkgs.nixlore.dev>
References: <197540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197540/commits/35a52564f8e2cc69ffafac463ded66fe31ccc4a6
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/wordpress/packages/plugins.json       | 6 ++++++
 .../web-apps/wordpress/packages/wordpress-plugins.json      | 1 +
 2 files changed, 7 insertions(+)

diff --git a/pkgs/servers/web-apps/wordpress/packages/plugins.json b/pkgs/servers/web-apps/wordpress/packages/plugins.json
index 74be4614dfeb..047b26d1a9dc 100644
--- a/pkgs/servers/web-apps/wordpress/packages/plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/plugins.json
@@ -77,6 +77,12 @@
     "sha256": "050ip4vd514nlfw69ax9x8acszlcsqzd7zw5bdvy1xk3dlva6fkb",
     "version": "3.101.0"
   },
+  "merge-minify-refresh": {
+    "path": "merge-minify-refresh/trunk",
+    "rev": "2749953",
+    "sha256": "1k3d59jfz4v6fjsm37gy0i32b6cr4vxv8rrrgll82fpwxs60i866",
+    "version": "1.13.2"
+  },
   "opengraph": {
     "path": "opengraph/tags/1.11.0",
     "rev": "2730257",
diff --git a/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json b/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
index e0e6458684da..4e4e84ab8ccc 100644
--- a/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
@@ -12,6 +12,7 @@
 , "jetpack-lite"
 , "lightbox-photoswipe"
 , "mailpoet"
+, "merge-minify-refresh"
 , "opengraph"
 , "simple-login-captcha"
 , "static-mail-sender-configurator"
