From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slskd: remove package-lock.patch
Date: Sat, 13 May 2023 02:47:14 +0000
Message-ID: <231585.patch.2199b41960c8@nixpkgs.nixlore.dev>
In-Reply-To: <231585@nixpkgs.nixlore.dev>
References: <231585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231585/commits/2199b41960c8eb008005aa31aa291886ce345d70
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 package-lock.patch | 13 -------------
 1 file changed, 13 deletions(-)
 delete mode 100644 package-lock.patch

diff --git a/package-lock.patch b/package-lock.patch
deleted file mode 100644
index 59bc95c2aea0..000000000000
--- a/package-lock.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/package-lock.json b/package-lock.json
-index 5a84fbe7..562051c7 100644
---- a/package-lock.json
-+++ b/package-lock.json
-@@ -12425,7 +12425,7 @@
-     "node_modules/pkg-up/node_modules/path-exists": {
-       "version": "3.0.0",
-       "resolved": "https://registry.npmjs.org/path-exists/-/path-exists-3.0.0.tgz",
--      "integrity": "sha1-zg6+ql94yxiSXqfYENe1mwEP1RU=",
-+      "integrity": "sha512-bpC7GYwiDYQ4wYLe+FA8lhRjhQCMcQGuSgGGqDkg/QerRWw9CmGRT0iSOVRSZJ29NMLZgIzqaljJ63oaL4NIJQ==",
-       "dev": true,
-       "engines": {
-         "node": ">=4"
