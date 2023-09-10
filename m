From: "god464" <god464@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] test
Date: Sun, 10 Sep 2023 10:10:56 +0000
Message-ID: <254367.patch.60c6c53687bb@nixpkgs.nixlore.dev>
In-Reply-To: <254367@nixpkgs.nixlore.dev>
References: <254367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254367/commits/60c6c53687bb54dbc75924fd5fb0f470e5ca2c50
X-GitHub-Login: god464
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/standard/package-lock.json            | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)
 create mode 100644 pkgs/development/tools/standard/package-lock.json

diff --git a/pkgs/development/tools/standard/package-lock.json b/pkgs/development/tools/standard/package-lock.json
new file mode 100644
index 000000000000..dc28245d2f6b
--- /dev/null
+++ b/pkgs/development/tools/standard/package-lock.json
@@ -0,0 +1,17 @@
+{
+  "name": "standardjs",
+  "lockfileVersion": 3,
+  "requires": true,
+  "packages": {
+    "": {
+      "dependencies": {
+        "standardjs": "^1.0.0-alpha"
+      }
+    },
+    "node_modules/standardjs": {
+      "version": "1.0.0-alpha",
+      "resolved": "https://registry.npmjs.org/standardjs/-/standardjs-1.0.0-alpha.tgz",
+      "integrity": "sha512-ZInCIyftuVwXrBb1qSOwSFlI7YPe13pF3GdEZ4qD8yH/V5YBA4TlPDM34x32F4/VzRHpkoZIUQqrMTq0DNLbZA=="
+    }
+  }
+}
