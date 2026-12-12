From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eslint: 10.16.0 -> 10.17.0
Date: Sat, 12 Dec 2026 23:36:41 +0000
Message-ID: <601594.patch.831e863d8230@nixpkgs.nixlore.dev>
In-Reply-To: <601594@nixpkgs.nixlore.dev>
References: <601594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601594/commits/831e863d8230c63382de85a06f7b3faefbf9d62d
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/eslint/eslint/compare/v10.16.0...v10.17.0

Changelog: https://github.com/eslint/eslint/blob/refs/tags/v10.17.0/CHANGELOG.md
---
 pkgs/by-name/es/eslint/package-lock.json | 1991 ++++++++++------------
 pkgs/by-name/es/eslint/package.nix       |    6 +-
 2 files changed, 943 insertions(+), 1054 deletions(-)

diff --git a/pkgs/by-name/es/eslint/package-lock.json b/pkgs/by-name/es/eslint/package-lock.json
index 3091e61be1b5..5f42ad67c15c 100644
--- a/pkgs/by-name/es/eslint/package-lock.json
+++ b/pkgs/by-name/es/eslint/package-lock.json
@@ -1,12 +1,12 @@
 {
   "name": "eslint",
-  "version": "10.16.0",
+  "version": "10.17.0",
   "lockfileVersion": 3,
   "requires": true,
   "packages": {
     "": {
       "name": "eslint",
-      "version": "10.16.0",
+      "version": "10.17.0",
       "license": "MIT",
       "workspaces": [
         "packages/*"
@@ -26,7 +26,7 @@
         "cross-spawn": "^7.0.6",
         "debug": "^4.3.2",
         "escape-string-regexp": "^4.0.0",
-        "eslint-scope": "^9.1.2",
+        "eslint-scope": "^9.1.3",
         "eslint-visitor-keys": "^5.0.1",
         "espree": "^11.2.0",
         "esquery": "^1.7.0",
@@ -52,7 +52,7 @@
         "@babel/preset-env": "^7.4.3",
         "@cypress/webpack-preprocessor": "^6.0.2",
         "@eslint/eslintrc": "^3.3.7",
-        "@eslint/json": "^2.1.1",
+        "@eslint/json": "^2.1.2",
         "@types/esquery": "^1.5.4",
         "@types/node": "^22.13.14",
         "@typescript-eslint/parser": "^8.58.2",
@@ -127,9 +127,9 @@
       "license": "MIT"
     },
     "node_modules/@arethetypeswrong/cli": {
-      "version": "0.18.5",
-      "resolved": "https://registry.npmjs.org/@arethetypeswrong/cli/-/cli-0.18.5.tgz",
-      "integrity": "sha512-gM+8vRsQOD/Uc7EnBedUhkG5OCsDWE4uoak5QvomGpMpaky0Eh41p04nIMgrWb8EOmqZUJGc6zz9hsP6E56R7g==",
+      "version": "0.18.6",
+      "resolved": "https://registry.npmjs.org/@arethetypeswrong/cli/-/cli-0.18.6.tgz",
+      "integrity": "sha512-ajZVrYLevYHpVv2Hp5NA9H4Q6JfyWqpFPpFXKYw68pTuzhnI5carm3DXFGku1uoVOJhrK8aPWas8ZSYLzGUvcQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -213,29 +213,29 @@
       }
     },
     "node_modules/@asamuzakjp/dom-selector": {
-      "version": "10.0.7",
-      "resolved": "https://registry.npmjs.org/@asamuzakjp/dom-selector/-/dom-selector-10.0.7.tgz",
-      "integrity": "sha512-fWUO6pa4z2WBAWbcHsfWIT7SVqjzxi/kqd0M92naZNEcgKO7RQ57IuMTesH5+3bnhO+b41nT6qGYTB8Di4JRUw==",
+      "version": "10.0.9",
+      "resolved": "https://registry.npmjs.org/@asamuzakjp/dom-selector/-/dom-selector-10.0.9.tgz",
+      "integrity": "sha512-KEFmnPL3C45Q3uPq+DemABjearFV7QJMPJRB4AbLwDvL9UtelAJaN3rzihbklNf5UfhRTsm4gArbq7PyChb5Pg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "bidi-js": "^1.1.0",
         "css-tree": "^3.2.1",
         "is-potential-custom-element-name": "^1.0.1",
-        "lru-cache": "^11.5.3"
+        "lru-cache": "^11.5.4"
       },
       "engines": {
         "node": "^22.22.2 || ^24.15.0 || >=26.0.0"
       }
     },
     "node_modules/@babel/code-frame": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/code-frame/-/code-frame-7.29.7.tgz",
-      "integrity": "sha512-Aup7aUOfpbAUg2ROOJN6Iw5f9DMBlzu0mIkm/malLQFN/YQgO48wCj0Kxa3sEHJvPVFg7siR+qRInwXd2qhQKw==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/code-frame/-/code-frame-7.29.17.tgz",
+      "integrity": "sha512-IdlVpcDeoDATtN2cfmnVk0A4XJKhu7SlpGuSaiOFdko09YC1MD07WokWUSEdw5R2o4o8VObX2LzViQW6VXnzkA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-validator-identifier": "^7.29.7",
+        "@babel/helper-validator-identifier": "^7.29.17",
         "js-tokens": "^4.0.0",
         "picocolors": "^1.1.1"
       },
@@ -244,9 +244,9 @@
       }
     },
     "node_modules/@babel/compat-data": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/compat-data/-/compat-data-7.29.7.tgz",
-      "integrity": "sha512-locTkQyKvwIEgBzVrn8693ebc97F2U8ZHjbXwDXJ5Fn2TCpNwTlKcaKLkdHop5c/icOFE7qt7Q9JC5hnKNa6Gg==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/compat-data/-/compat-data-7.29.17.tgz",
+      "integrity": "sha512-pC/HCNB1loXYCLB9S7FDieWKJiXH8LJTUGFvVAm+7hWUKBjL07EcvVITNH9KlXdS/TTSbChZHZCYx/yag6LbRw==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -254,21 +254,21 @@
       }
     },
     "node_modules/@babel/core": {
-      "version": "7.29.16",
-      "resolved": "https://registry.npmjs.org/@babel/core/-/core-7.29.16.tgz",
-      "integrity": "sha512-qK40pOeReBJY7B0JX6CCIfauMLAa0IlvuVYJ+aZBYLVJwmNUTvsQcEu0En9hVMmNjeSUSQYwvpi1JgXn5imIQw==",
+      "version": "7.29.19",
+      "resolved": "https://registry.npmjs.org/@babel/core/-/core-7.29.19.tgz",
+      "integrity": "sha512-NX8UhmsppfWGTOgqJBs5XF4NopcF8/7kKvFm+1DieVDt+58Jg/rzHkERYvnipkQ/CaYuDlMOY0XpHLQuiAIRPw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/code-frame": "^7.29.7",
-        "@babel/generator": "^7.29.16",
-        "@babel/helper-compilation-targets": "^7.29.13",
-        "@babel/helper-module-transforms": "^7.29.16",
-        "@babel/helpers": "^7.29.16",
-        "@babel/parser": "^7.29.15",
-        "@babel/template": "^7.29.7",
-        "@babel/traverse": "^7.29.16",
-        "@babel/types": "^7.29.15",
+        "@babel/code-frame": "^7.29.17",
+        "@babel/generator": "^7.29.19",
+        "@babel/helper-compilation-targets": "^7.29.17",
+        "@babel/helper-module-transforms": "^7.29.17",
+        "@babel/helpers": "^7.29.19",
+        "@babel/parser": "^7.29.19",
+        "@babel/template": "^7.29.17",
+        "@babel/traverse": "^7.29.18",
+        "@babel/types": "^7.29.18",
         "@jridgewell/remapping": "^2.3.5",
         "convert-source-map": "^2.0.0",
         "debug": "^4.1.0",
@@ -295,14 +295,14 @@
       }
     },
     "node_modules/@babel/generator": {
-      "version": "7.29.16",
-      "resolved": "https://registry.npmjs.org/@babel/generator/-/generator-7.29.16.tgz",
-      "integrity": "sha512-yRtddtrcYdLJt0l70aP7usb2YpMHNXAdAvJW2hXdka5boR4vKMS/F5BTR5sULkbht9xPk/EKzbY2mCczMutZqQ==",
+      "version": "7.29.19",
+      "resolved": "https://registry.npmjs.org/@babel/generator/-/generator-7.29.19.tgz",
+      "integrity": "sha512-P2hbWVD3zUH/mqEj1AfNmyVcyWsSlTP1UyEIY9rd1fGjtapJR07DHIOvAGvDsgownmx/TUGK47MB1hbl3hIf7g==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/parser": "^7.29.15",
-        "@babel/types": "^7.29.15",
+        "@babel/parser": "^7.29.19",
+        "@babel/types": "^7.29.18",
         "@jridgewell/gen-mapping": "^0.3.12",
         "@jridgewell/trace-mapping": "^0.3.28",
         "jsesc": "^3.0.2"
@@ -312,27 +312,27 @@
       }
     },
     "node_modules/@babel/helper-annotate-as-pure": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/helper-annotate-as-pure/-/helper-annotate-as-pure-7.29.7.tgz",
-      "integrity": "sha512-OoK6239jHPuSQOoS0kfTVKn0b/rVTk0seKq4Gd2UMLtmOVLjDC0ki3e+c90Trqv2gMfvJFqkiljrr568+qddiw==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/helper-annotate-as-pure/-/helper-annotate-as-pure-7.29.17.tgz",
+      "integrity": "sha512-fvR+p3NNtZADSaekH7R5hVcv8uv0kDCXWlro7XVlH867QOLHs+u1e6NVcmCX7TUJNL9nqIVwNcz0Um3Glo0niQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/types": "^7.29.7"
+        "@babel/types": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
       }
     },
     "node_modules/@babel/helper-compilation-targets": {
-      "version": "7.29.13",
-      "resolved": "https://registry.npmjs.org/@babel/helper-compilation-targets/-/helper-compilation-targets-7.29.13.tgz",
-      "integrity": "sha512-8WxJ4/Vmes3ghacj8VOJy3NW8eyHiFY/4thU/LSBuBE470+igjR/j1ZTNn8fV5VdNrLx6iXUwig526UdOvfP0w==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/helper-compilation-targets/-/helper-compilation-targets-7.29.17.tgz",
+      "integrity": "sha512-6uFqkZstBw0lSRaEr/7HNuqURHubX4BvnN0FbbIBNFa5/nUcKLp5AFubCcUlbik9mI/Ztsz3mdjjpqoF3dVqrA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/compat-data": "^7.29.7",
-        "@babel/helper-validator-option": "^7.29.7",
+        "@babel/compat-data": "^7.29.17",
+        "@babel/helper-validator-option": "^7.29.17",
         "browserslist": "^4.24.0",
         "lru-cache": "^5.1.1",
         "semver": "^6.3.1"
@@ -361,26 +361,19 @@
         "semver": "bin/semver.js"
       }
     },
-    "node_modules/@babel/helper-compilation-targets/node_modules/yallist": {
-      "version": "3.1.1",
-      "resolved": "https://registry.npmjs.org/yallist/-/yallist-3.1.1.tgz",
-      "integrity": "sha512-a4UGQaWPH59mOXUYnAG2ewncQS4i4F43Tv3JoAM+s2VDAmS9NsK8GpDMLrCHPksFT7h3K6TOoUNn2pb7RoXx4g==",
-      "dev": true,
-      "license": "ISC"
-    },
     "node_modules/@babel/helper-create-class-features-plugin": {
-      "version": "7.29.16",
-      "resolved": "https://registry.npmjs.org/@babel/helper-create-class-features-plugin/-/helper-create-class-features-plugin-7.29.16.tgz",
-      "integrity": "sha512-WtgkoMdh0RChZDUirmEzuMRHzswXUyIIiq13tHBgP0mvYuaDWlMK73vsatiba0Q1dsxWCeIceg9q8GE5GynFlw==",
+      "version": "7.29.18",
+      "resolved": "https://registry.npmjs.org/@babel/helper-create-class-features-plugin/-/helper-create-class-features-plugin-7.29.18.tgz",
+      "integrity": "sha512-nQIZFPNQuvKRRBrRmzBuPDmU5kERphojLIqkPbiuA2f5gHSagxPyT5zBIj4JBSEbdGi8cxdqKqN6QEFhib14Rg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-annotate-as-pure": "^7.29.7",
-        "@babel/helper-member-expression-to-functions": "^7.29.14",
-        "@babel/helper-optimise-call-expression": "^7.29.7",
-        "@babel/helper-replace-supers": "^7.29.16",
-        "@babel/helper-skip-transparent-expression-wrappers": "^7.29.13",
-        "@babel/traverse": "^7.29.16",
+        "@babel/helper-annotate-as-pure": "^7.29.17",
+        "@babel/helper-member-expression-to-functions": "^7.29.18",
+        "@babel/helper-optimise-call-expression": "^7.29.17",
+        "@babel/helper-replace-supers": "^7.29.17",
+        "@babel/helper-skip-transparent-expression-wrappers": "^7.29.17",
+        "@babel/traverse": "^7.29.18",
         "semver": "^6.3.1"
       },
       "engines": {
@@ -401,13 +394,13 @@
       }
     },
     "node_modules/@babel/helper-create-regexp-features-plugin": {
-      "version": "7.29.14",
-      "resolved": "https://registry.npmjs.org/@babel/helper-create-regexp-features-plugin/-/helper-create-regexp-features-plugin-7.29.14.tgz",
-      "integrity": "sha512-nKvzhuLMMnFHHsENpUZh4N2e+LqnKDgT0SMibSyv8aW8FqGKWMqLO/zdnRjAYcruH9At6LVicWg7DgTc6IPzNg==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/helper-create-regexp-features-plugin/-/helper-create-regexp-features-plugin-7.29.17.tgz",
+      "integrity": "sha512-SjOQHRXd37vQXhvtfmWO84qZvqZtr193/5Lq2s+4rMuoXylhwt1WYylTaeI4x9Oy5NTVKWCMvN+KrtOf+ok8TQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-annotate-as-pure": "^7.29.7",
+        "@babel/helper-annotate-as-pure": "^7.29.17",
         "regexpu-core": "^6.5.4",
         "semver": "^6.3.1"
       },
@@ -446,9 +439,9 @@
       }
     },
     "node_modules/@babel/helper-globals": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/helper-globals/-/helper-globals-7.29.7.tgz",
-      "integrity": "sha512-3nQVUAtvkKH9zahfWgw96Jc/uFOmjACE1kQz82E2lqWmHBgjzbNlsC22nuQTfahmWeQtTq5nQ/4Nnd2A1wj4zA==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/helper-globals/-/helper-globals-7.29.17.tgz",
+      "integrity": "sha512-SeQUwFlH8hH1vjUmBFeqwxt6Nsjp01MKEZOtZPJ86lpA4GBdb/o0dShjC+Awf7v74/+84KIL1RiJ4TOJj6gU+A==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -456,44 +449,44 @@
       }
     },
     "node_modules/@babel/helper-member-expression-to-functions": {
-      "version": "7.29.14",
-      "resolved": "https://registry.npmjs.org/@babel/helper-member-expression-to-functions/-/helper-member-expression-to-functions-7.29.14.tgz",
-      "integrity": "sha512-FuTSn8mXKAP+aHXnbkCYQsQAdlEIJptEutwc2NaPd28hyVqsjRDmBnI2EPJX6HCodKIqOHfayQHqtxQCkqwthA==",
+      "version": "7.29.18",
+      "resolved": "https://registry.npmjs.org/@babel/helper-member-expression-to-functions/-/helper-member-expression-to-functions-7.29.18.tgz",
+      "integrity": "sha512-o6pvKH62awhMKXgjTDXfKdUBM6ZIaKoeqKHuZiADWQnOl3H+L8vLp5CdL5BgMSD5scUe220RgdFZ3jfKsWhEgQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-skip-transparent-expression-wrappers": "^7.29.13",
-        "@babel/traverse": "^7.29.14",
-        "@babel/types": "^7.29.14"
+        "@babel/helper-skip-transparent-expression-wrappers": "^7.29.17",
+        "@babel/traverse": "^7.29.18",
+        "@babel/types": "^7.29.18"
       },
       "engines": {
         "node": ">=6.9.0"
       }
     },
     "node_modules/@babel/helper-module-imports": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/helper-module-imports/-/helper-module-imports-7.29.7.tgz",
-      "integrity": "sha512-ejHwrQQYcm9xnTivShn2IDOlIzInN34AXskvq9QicvCtEzq1Vzclu/tKF8Jq1Cg8JG2GL6/EmjgsCT7lXepE3g==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/helper-module-imports/-/helper-module-imports-7.29.17.tgz",
+      "integrity": "sha512-bLxkfvUEHeWShbadKTm7EfDCkosXZh6PjWEa9bYiCuob24c0nm388ara2Hz6KisGaXe+XCsi6VyfJNSJjeUUwg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/traverse": "^7.29.7",
-        "@babel/types": "^7.29.7"
+        "@babel/traverse": "^7.29.17",
+        "@babel/types": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
       }
     },
     "node_modules/@babel/helper-module-transforms": {
-      "version": "7.29.16",
-      "resolved": "https://registry.npmjs.org/@babel/helper-module-transforms/-/helper-module-transforms-7.29.16.tgz",
-      "integrity": "sha512-jzdW9nRNJXbNAfcbtfZA75vcQK8c/PRniwNL1KIQukiptryb5JlCl+nwi3idOSj611tMgiZxb9PuKg1FI0BvVQ==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/helper-module-transforms/-/helper-module-transforms-7.29.17.tgz",
+      "integrity": "sha512-eY/pAYlV7pC5biPmW0M7fDqv1D+opqI0Ioa6OQeg0AV3465b8K8g9I9fvZIV11u35f7jU6q5RXYlUD6k4QLC3w==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-module-imports": "^7.29.7",
-        "@babel/helper-validator-identifier": "^7.29.7",
-        "@babel/traverse": "^7.29.16"
+        "@babel/helper-module-imports": "^7.29.17",
+        "@babel/helper-validator-identifier": "^7.29.17",
+        "@babel/traverse": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -503,22 +496,22 @@
       }
     },
     "node_modules/@babel/helper-optimise-call-expression": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/helper-optimise-call-expression/-/helper-optimise-call-expression-7.29.7.tgz",
-      "integrity": "sha512-+kmGVjcT9RGYzoDwdwEqEvGgKe3BYq+O1iGzjFubaNgZHwYHP6lsF2Yghf4kEuv9BV7tYDZ913aBW9am6YKong==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/helper-optimise-call-expression/-/helper-optimise-call-expression-7.29.17.tgz",
+      "integrity": "sha512-3D6B+IxDVqg0s3oLUe6p5nQ4VYtJSeLLyvd9c2dwrxVbd4uoyPjUNq23uhfhq21kjhFX2pJu15jVcMBYgLstjA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/types": "^7.29.7"
+        "@babel/types": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
       }
     },
     "node_modules/@babel/helper-plugin-utils": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/helper-plugin-utils/-/helper-plugin-utils-7.29.7.tgz",
-      "integrity": "sha512-G7sHYigPY17oO5SYWnfD/0MTBwVR781S/JI643e/JhUYgVgWE/61SoW3NH9KWUKyKq5LVh3npif99Wkt6j86Jw==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/helper-plugin-utils/-/helper-plugin-utils-7.29.17.tgz",
+      "integrity": "sha512-pdztM6tDPJu52CYy07frAD1XpDAvndtxPhPyehcarNv5Pyq5hutWmTVXd0XIPaI749vUIJ+vxG6KYWoVExn+lg==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -526,15 +519,15 @@
       }
     },
     "node_modules/@babel/helper-remap-async-to-generator": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/helper-remap-async-to-generator/-/helper-remap-async-to-generator-7.29.7.tgz",
-      "integrity": "sha512-16AMiW26DbXWBbr3B8wNozKM0ydMLB892vaOaJW/fPJdnT8vJk5sdkQcU/isqUxyCE0cEoa8wZOcbgDuC4b6Og==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/helper-remap-async-to-generator/-/helper-remap-async-to-generator-7.29.17.tgz",
+      "integrity": "sha512-F9ozmdIK2VONOv/sGnx7hVvA/bEUHMxSnoeaBN/E3FjZ7PnrUqJx7jnRH8qtqvw4mj37qpex00Fc0Bcu1C4RiQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-annotate-as-pure": "^7.29.7",
-        "@babel/helper-wrap-function": "^7.29.7",
-        "@babel/traverse": "^7.29.7"
+        "@babel/helper-annotate-as-pure": "^7.29.17",
+        "@babel/helper-wrap-function": "^7.29.17",
+        "@babel/traverse": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -544,15 +537,15 @@
       }
     },
     "node_modules/@babel/helper-replace-supers": {
-      "version": "7.29.16",
-      "resolved": "https://registry.npmjs.org/@babel/helper-replace-supers/-/helper-replace-supers-7.29.16.tgz",
-      "integrity": "sha512-dO04oKhF0qDY0xnuZPF8t34lYkuhimqJ4skwGHEPPAmtxMKH2KS5lGdIbFrgz5tQPWqtyPMBbHfpyJLQacpE1Q==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/helper-replace-supers/-/helper-replace-supers-7.29.17.tgz",
+      "integrity": "sha512-yFmWa/3E81mCG9aHvkgfgnEncEM7QrpYwl5HawGN1ZbJ0n7UgegbcVYZRB+YJraRVAxhsrgqVQXjjnojdumcSw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-member-expression-to-functions": "^7.29.14",
-        "@babel/helper-optimise-call-expression": "^7.29.7",
-        "@babel/traverse": "^7.29.16"
+        "@babel/helper-member-expression-to-functions": "^7.29.17",
+        "@babel/helper-optimise-call-expression": "^7.29.17",
+        "@babel/traverse": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -562,23 +555,23 @@
       }
     },
     "node_modules/@babel/helper-skip-transparent-expression-wrappers": {
-      "version": "7.29.13",
-      "resolved": "https://registry.npmjs.org/@babel/helper-skip-transparent-expression-wrappers/-/helper-skip-transparent-expression-wrappers-7.29.13.tgz",
-      "integrity": "sha512-Abm4rKIH0tmCayJLwcoeOkdzpYUphTbO52fHhyEBHn7S0R+ni4epNLI/8nq1L0DN2Bl0u5qmgWm2Og/z4fBb+Q==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/helper-skip-transparent-expression-wrappers/-/helper-skip-transparent-expression-wrappers-7.29.17.tgz",
+      "integrity": "sha512-Qu080ZNwb6ZDozXfjjWvPTy+6dTWanQgmBHb/wIivl3yeZvvE27UWBEdn5d6U1WOide3kh+/B+7Xm0tvI/+Ygg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/traverse": "^7.29.13",
-        "@babel/types": "^7.29.11"
+        "@babel/traverse": "^7.29.17",
+        "@babel/types": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
       }
     },
     "node_modules/@babel/helper-string-parser": {
-      "version": "7.29.15",
-      "resolved": "https://registry.npmjs.org/@babel/helper-string-parser/-/helper-string-parser-7.29.15.tgz",
-      "integrity": "sha512-C2FuapQ2Kh1OnVHAoLi5rD3GBJ8COb9Q609T6HEpLqaBAo560PDP5OxBE5dCI/h951MBO/+bCUYU5SZ+8ZlV+w==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/helper-string-parser/-/helper-string-parser-7.29.17.tgz",
+      "integrity": "sha512-iY5lvqFhfgMXp4o4zWads4NvQZXizBxzCoADPOgFMcMwk1XefAdBJbc9i1y94aflY57lokjOjRTa3AOOW9R7BQ==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -586,18 +579,18 @@
       }
     },
     "node_modules/@babel/helper-validator-identifier": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/helper-validator-identifier/-/helper-validator-identifier-7.29.7.tgz",
-      "integrity": "sha512-qehxGkRj55h/ff8EMaJ+cYhyaKlHIxqYDn682wQD7RNp9UujOQsHog2uS0r2vzr4pW+sXf90NeeayjcNaX3fFg==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/helper-validator-identifier/-/helper-validator-identifier-7.29.17.tgz",
+      "integrity": "sha512-AG+olLB+teKhkQ2WYJeaZqJwNLjtWTz1waQIP/tEYITzVzpdHLP7IXx2c/bH2JTsNCgvWlkqdCv91xcb8lul8Q==",
       "license": "MIT",
       "engines": {
         "node": ">=6.9.0"
       }
     },
     "node_modules/@babel/helper-validator-option": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/helper-validator-option/-/helper-validator-option-7.29.7.tgz",
-      "integrity": "sha512-N9ZErrD+yW5geCDtBqnOoxmR8+tNKiGuxKlDpuJxfsqpa2dFcexaziGAE/qoHLiDDreVNMupxGmSoNlyvsA3gw==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/helper-validator-option/-/helper-validator-option-7.29.17.tgz",
+      "integrity": "sha512-Pr+bjfbd4TYVax16KyHVyElTnid5nbWQWQvA/dPlESoKVZ8B4eTAUhoqug/mtD9hWAEgIQIOyvjUBMI9HjdrGw==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -605,42 +598,42 @@
       }
     },
     "node_modules/@babel/helper-wrap-function": {
-      "version": "7.29.15",
-      "resolved": "https://registry.npmjs.org/@babel/helper-wrap-function/-/helper-wrap-function-7.29.15.tgz",
-      "integrity": "sha512-14dKROQSpuNYPw+4wpADe87YLS1VnP/ua3gKTRpEAX1ErBayLMgK/KpWbCP/uYiCSBAVGp/a7bY8MqRfFNRqOQ==",
+      "version": "7.29.18",
+      "resolved": "https://registry.npmjs.org/@babel/helper-wrap-function/-/helper-wrap-function-7.29.18.tgz",
+      "integrity": "sha512-rw52MzW2hI+cW8XTXZttTcibXzvEhFpspjxRLA8aFpBNpIboA0KDF31uDrQBKy5e8p085ocd9uBEdNFIba9amw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/template": "^7.29.7",
-        "@babel/traverse": "^7.29.15",
-        "@babel/types": "^7.29.15"
+        "@babel/template": "^7.29.17",
+        "@babel/traverse": "^7.29.18",
+        "@babel/types": "^7.29.18"
       },
       "engines": {
         "node": ">=6.9.0"
       }
     },
     "node_modules/@babel/helpers": {
-      "version": "7.29.16",
-      "resolved": "https://registry.npmjs.org/@babel/helpers/-/helpers-7.29.16.tgz",
-      "integrity": "sha512-JGNbyEyvOAvceLDQoO6b/w/HbW6KX3sdWgrPCFcAyHfhfsqRoRN14vfaG3GZ90g2dVK7UEe65giopuldeimBjg==",
+      "version": "7.29.19",
+      "resolved": "https://registry.npmjs.org/@babel/helpers/-/helpers-7.29.19.tgz",
+      "integrity": "sha512-osRuTm8SyA/jYg/+FlamAvYnCxFI89Br9nFOzDCCQrhS7pa/Z017V4E539cQux5AWtbFm4Od2SAqBAbbX2dA4w==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/template": "^7.29.7",
-        "@babel/types": "^7.29.15"
+        "@babel/template": "^7.29.17",
+        "@babel/types": "^7.29.18"
       },
       "engines": {
         "node": ">=6.9.0"
       }
     },
     "node_modules/@babel/parser": {
-      "version": "7.29.15",
-      "resolved": "https://registry.npmjs.org/@babel/parser/-/parser-7.29.15.tgz",
-      "integrity": "sha512-RpKWyisHoP81twtSCgmE02iU0RnPcq1DN5bBEbpUePrjA9Q3wXhufnCJrrayPpoZieqFh3zyZQqwtSK0gGccRA==",
+      "version": "7.29.19",
+      "resolved": "https://registry.npmjs.org/@babel/parser/-/parser-7.29.19.tgz",
+      "integrity": "sha512-zLFoY8ICIT25yZLAN+y6TwE6B2tCqS0N68EKlsIIaF+7l2uYt10aytozcrz8rd3NIyYSJmDPw1cGmsHj0ePprg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/types": "^7.29.15"
+        "@babel/types": "^7.29.18"
       },
       "bin": {
         "parser": "bin/babel-parser.js"
@@ -650,14 +643,14 @@
       }
     },
     "node_modules/@babel/plugin-bugfix-firefox-class-in-computed-class-key": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-bugfix-firefox-class-in-computed-class-key/-/plugin-bugfix-firefox-class-in-computed-class-key-7.29.7.tgz",
-      "integrity": "sha512-j8SrR0zLZrRsC09DlszEx8FpMiwukKffYXMK0d5LmOglO7vGG6sz/BR/20yHqWH+Lnn31JTt2PE3hIWNgM2J6w==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-bugfix-firefox-class-in-computed-class-key/-/plugin-bugfix-firefox-class-in-computed-class-key-7.29.17.tgz",
+      "integrity": "sha512-8jtzP+p4ixtQbd+yP3SYJ/T9ocGeUdgf0ZowzozebM3IEdk8iXNMcJfPUv15y3QyD0iE3kjrw8PmuNBZ0wLqZw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7",
-        "@babel/traverse": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17",
+        "@babel/traverse": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -667,13 +660,13 @@
       }
     },
     "node_modules/@babel/plugin-bugfix-safari-class-field-initializer-scope": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-bugfix-safari-class-field-initializer-scope/-/plugin-bugfix-safari-class-field-initializer-scope-7.29.7.tgz",
-      "integrity": "sha512-r8j8escF+U2FUHo0KOhPUdMzUO+jp9fInva6+ACVAF3Y97Ev+5iNZwiqTghmzNeWwDkOPlYuTcfb1vDaoZKmAQ==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-bugfix-safari-class-field-initializer-scope/-/plugin-bugfix-safari-class-field-initializer-scope-7.29.17.tgz",
+      "integrity": "sha512-bOG06fJnQdsoc0L2eQQQl7NZpuqjMrifAvf2/3RSqzh0pNg6fJYqSowZMfLAxMs6K/LqEy5r5VB/Shfo6GtRxA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -683,13 +676,13 @@
       }
     },
     "node_modules/@babel/plugin-bugfix-safari-id-destructuring-collision-in-function-expression": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-bugfix-safari-id-destructuring-collision-in-function-expression/-/plugin-bugfix-safari-id-destructuring-collision-in-function-expression-7.29.7.tgz",
-      "integrity": "sha512-GE1TFSiuFeGsCxmYXZl8HwoPrVlwe4rHPFE8weieGKZqnDORK+Ar3vgWMgW+AOxQ6/2TgLSKx9p6W7O4rC6qgQ==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-bugfix-safari-id-destructuring-collision-in-function-expression/-/plugin-bugfix-safari-id-destructuring-collision-in-function-expression-7.29.17.tgz",
+      "integrity": "sha512-PSl5Q1XxtW8y4zuxEqBHU2HzWGJTTlglJVk9RWwUtduKUtX5l8tDiBT06oGhar0WW/3hgdRmc3LbBiEXHPGyUw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -699,14 +692,14 @@
       }
     },
     "node_modules/@babel/plugin-bugfix-safari-rest-destructuring-rhs-array": {
-      "version": "7.29.13",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-bugfix-safari-rest-destructuring-rhs-array/-/plugin-bugfix-safari-rest-destructuring-rhs-array-7.29.13.tgz",
-      "integrity": "sha512-7RpEgFZq9xNRHsWwPLFQpjPOi0ZECE2QZWMBes+vgK7E02krjOfPiYtnHTIUF2nCDyeCJPvSAj0AP4NTVf4hsw==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-bugfix-safari-rest-destructuring-rhs-array/-/plugin-bugfix-safari-rest-destructuring-rhs-array-7.29.17.tgz",
+      "integrity": "sha512-DNah44OKcoypJTyIeYM0yAYX/DToo16e2rj0bjGwcf4Kelv8XFG/GQWhWGhN/m6gp11v8GrnOQ4UiUxbOvJlMQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7",
-        "@babel/helper-skip-transparent-expression-wrappers": "^7.29.13"
+        "@babel/helper-plugin-utils": "^7.29.17",
+        "@babel/helper-skip-transparent-expression-wrappers": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -716,15 +709,15 @@
       }
     },
     "node_modules/@babel/plugin-bugfix-v8-spread-parameters-in-optional-chaining": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-bugfix-v8-spread-parameters-in-optional-chaining/-/plugin-bugfix-v8-spread-parameters-in-optional-chaining-7.29.7.tgz",
-      "integrity": "sha512-QQt9qKHZ2sg/kivaLr7lnQr8HVrQDdBNSfCsTjiDxRuX/K5ORyKq+Bu8Xr0cDE3Dfkv0cw28Ve0EKyKMvulkOw==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-bugfix-v8-spread-parameters-in-optional-chaining/-/plugin-bugfix-v8-spread-parameters-in-optional-chaining-7.29.17.tgz",
+      "integrity": "sha512-o8zNqHKXc467fbxtLPEnEFZedQtD5zx/UEClyg3X4G5FHrquHBcFdeUC3SlGT9b9H7Ld9yd4vR4xLbFoiMQGhg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7",
-        "@babel/helper-skip-transparent-expression-wrappers": "^7.29.7",
-        "@babel/plugin-transform-optional-chaining": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17",
+        "@babel/helper-skip-transparent-expression-wrappers": "^7.29.17",
+        "@babel/plugin-transform-optional-chaining": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -734,14 +727,14 @@
       }
     },
     "node_modules/@babel/plugin-bugfix-v8-static-class-fields-redefine-readonly": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-bugfix-v8-static-class-fields-redefine-readonly/-/plugin-bugfix-v8-static-class-fields-redefine-readonly-7.29.7.tgz",
-      "integrity": "sha512-pn6QacGLgvCcwc+syUhKE/qSjV2D1IHDB84RNxWYSt1mW3K/SCtjinZ2p0cETJxAWBjPy3K/1lHwG5BjjPxNlw==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-bugfix-v8-static-class-fields-redefine-readonly/-/plugin-bugfix-v8-static-class-fields-redefine-readonly-7.29.17.tgz",
+      "integrity": "sha512-Ok8XJAVmprYl4HyIz+JZqaJrX3NHN2QrDScujOqz1F5wav8DnJ7Qyl0BnNGI59g94S30hLW9TrE3BaIKgd5mEg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7",
-        "@babel/traverse": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17",
+        "@babel/traverse": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -764,13 +757,13 @@
       }
     },
     "node_modules/@babel/plugin-syntax-import-assertions": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-syntax-import-assertions/-/plugin-syntax-import-assertions-7.29.7.tgz",
-      "integrity": "sha512-/An1OCBN93thpBAGyfsK2pcf0jvju1SAtKkL2Ny++B5Sy6sqgzXDQH1cZxWbF96Wuk+bn41MDA9bLd4VVAw6rw==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-syntax-import-assertions/-/plugin-syntax-import-assertions-7.29.17.tgz",
+      "integrity": "sha512-UA1lZTaghMx8HgkcLTkpFodJFWEbl3ICWQNNTJOFM9gFv2jxZFwLrhSYja+NS6sFY5jozkLpkcQFBcUlzJciXw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -780,13 +773,13 @@
       }
     },
     "node_modules/@babel/plugin-syntax-import-attributes": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-syntax-import-attributes/-/plugin-syntax-import-attributes-7.29.7.tgz",
-      "integrity": "sha512-zGYcYfq/WmZ4V+kBIXQon9dSSc8ircGZqw9ZaNhhGj9nZkeBu1jHLBDQqYYi5WA9uawvA2sIMbry2nCFhf5Djg==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-syntax-import-attributes/-/plugin-syntax-import-attributes-7.29.17.tgz",
+      "integrity": "sha512-LAVq6GOC7+6LSgVP+aPFAyDtqb90dMNdxkAR1y6jG3rP9LTmX4BIshEDV4o4CczrlHv5UL/dXfUK9DnigphOBg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -813,13 +806,13 @@
       }
     },
     "node_modules/@babel/plugin-transform-arrow-functions": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-arrow-functions/-/plugin-transform-arrow-functions-7.29.7.tgz",
-      "integrity": "sha512-N7zArUXWzAMzm+/N0uPBeVB3Fam5lMxtUwMmDK5f/IBBS7a7p1qeUoxd/6CckXoxUdgsntq1Dh8xNW06maZbDQ==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-arrow-functions/-/plugin-transform-arrow-functions-7.29.17.tgz",
+      "integrity": "sha512-q2MPYTsdY9ct1Iae6m1Dzs0H0PkDoavQtTtEvnvUdkE2xr8pcMnHLNVEdzH9KCDKg7fGxxQgir8mZhpQCIYTcA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -829,15 +822,15 @@
       }
     },
     "node_modules/@babel/plugin-transform-async-generator-functions": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-async-generator-functions/-/plugin-transform-async-generator-functions-7.29.7.tgz",
-      "integrity": "sha512-d98gXZkgswvkyohMBABkhm3GeXhYj8psWfwQ2C7gtfrKGTykQa/iOIi+JJhwMjPlZ6Vm2XN+DCf3Es1EoG4ZLA==",
+      "version": "7.29.18",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-async-generator-functions/-/plugin-transform-async-generator-functions-7.29.18.tgz",
+      "integrity": "sha512-FmIE84THKR/SSTQ5sJq+YyhjN4JOqJEJcPIEFIrigWc2qUnmH/PeCqNxkGWGbD6Zm9gUx7OvVSW73E0Mz2UYSA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7",
-        "@babel/helper-remap-async-to-generator": "^7.29.7",
-        "@babel/traverse": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17",
+        "@babel/helper-remap-async-to-generator": "^7.29.17",
+        "@babel/traverse": "^7.29.18"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -847,15 +840,15 @@
       }
     },
     "node_modules/@babel/plugin-transform-async-to-generator": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-async-to-generator/-/plugin-transform-async-to-generator-7.29.7.tgz",
-      "integrity": "sha512-pcUb2SS+RMo9TWVBwKGI5ShtoG7R+zBsFmCKDa6fe8c+hPr3XJlZgoE5j6i8W7gDjhyvy+85vmYexanvXh3d1w==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-async-to-generator/-/plugin-transform-async-to-generator-7.29.17.tgz",
+      "integrity": "sha512-gjOtlu+GMs2WR9zOFNzQTbx5IYAtchEyfolBsYP01iuF0FFz4b9MeSb5cp7MwVcFoFuavaO+EfjB+0pgBtfS/g==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-module-imports": "^7.29.7",
-        "@babel/helper-plugin-utils": "^7.29.7",
-        "@babel/helper-remap-async-to-generator": "^7.29.7"
+        "@babel/helper-module-imports": "^7.29.17",
+        "@babel/helper-plugin-utils": "^7.29.17",
+        "@babel/helper-remap-async-to-generator": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -865,13 +858,13 @@
       }
     },
     "node_modules/@babel/plugin-transform-block-scoped-functions": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-block-scoped-functions/-/plugin-transform-block-scoped-functions-7.29.7.tgz",
-      "integrity": "sha512-cUSmjh72N+rN4PrkFlN1dJwNCwjVp5d38/CQrEsFggkD10UiFlBFgdH3tv5dNsLuHY+3S8db2xCHjhZcv5WgvA==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-block-scoped-functions/-/plugin-transform-block-scoped-functions-7.29.17.tgz",
+      "integrity": "sha512-Rrjn6t0ItbnLcA35jPK68I8uWxOnA1EsFi7BkLHYQ7eQ9s3FM8JKtiv3FOHKKZVxJfxXkKlmhAQXK2ECfDG4pw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -881,13 +874,13 @@
       }
     },
     "node_modules/@babel/plugin-transform-block-scoping": {
-      "version": "7.29.16",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-block-scoping/-/plugin-transform-block-scoping-7.29.16.tgz",
-      "integrity": "sha512-LRtPA4rwT4hkuvoFk/0l32acTAiXVOf58JwsyMcf+3vgKGu7aThsPb/ukWyWv5JfaLe3+StkkkxYLB8peYdZcQ==",
+      "version": "7.29.18",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-block-scoping/-/plugin-transform-block-scoping-7.29.18.tgz",
+      "integrity": "sha512-raoF5EFeMz1ljxpIW4xbDfJ/YovKg3yzsBGJBLyvmeObP2UF96B41noNQ10Z13nlmVLtC4evF0sT647oq7myiQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -897,14 +890,14 @@
       }
     },
     "node_modules/@babel/plugin-transform-class-properties": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-class-properties/-/plugin-transform-class-properties-7.29.7.tgz",
-      "integrity": "sha512-GtcpjFvanPfzNQi3eTitsCqtRRmmqzpy/A+yhTR1HaZo1Ly3EA8ZXxlPyHdR8/IuRMYc3E4wdGBewB2QKQjAaA==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-class-properties/-/plugin-transform-class-properties-7.29.17.tgz",
+      "integrity": "sha512-bAPPnc6aGv3QzTkKV97Kodh2cruhycr0B9bFq8AGsQm81PyCSG+lcBCmdRtYAhvpKz+xno7REssecXrmrk6qbA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-create-class-features-plugin": "^7.29.7",
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-create-class-features-plugin": "^7.29.17",
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -914,14 +907,14 @@
       }
     },
     "node_modules/@babel/plugin-transform-class-static-block": {
-      "version": "7.29.14",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-class-static-block/-/plugin-transform-class-static-block-7.29.14.tgz",
-      "integrity": "sha512-4rr6WKSu9DzMYpcTlbjHw6hFRk0Gkys3D54mqNE4tOyYQFOTrf3RBhntYH62ec/fbvgGEVATh5cqGZjM2Yc3gw==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-class-static-block/-/plugin-transform-class-static-block-7.29.17.tgz",
+      "integrity": "sha512-B53EzbzOZgeW+5IE3wv/MWMaPIlpZNuwY1kd0PMGBVr2nmP5ELWZJ8wywgBlfUxLgX97rZNW6j6ljenQUZtK1g==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-create-class-features-plugin": "^7.29.13",
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-create-class-features-plugin": "^7.29.17",
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -931,18 +924,18 @@
       }
     },
     "node_modules/@babel/plugin-transform-classes": {
-      "version": "7.29.16",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-classes/-/plugin-transform-classes-7.29.16.tgz",
-      "integrity": "sha512-Tg70GK4ewfbGY6sfu8/F+S5rv6Wc8iJFirHbvZ494JCOcSjr5qPXLJbfZruMCsLh8FLqdpWq1S/9gzVpnt9ssw==",
+      "version": "7.29.19",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-classes/-/plugin-transform-classes-7.29.19.tgz",
+      "integrity": "sha512-ZgjdFrDOvaQLQT1xBdS6oZPsDXx/QIkBRE4w7bwfwhLmsbtDUPrQlRRKeVGn3XqywLIyaH/XYScx9zjMXt0y2g==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-annotate-as-pure": "^7.29.7",
-        "@babel/helper-compilation-targets": "^7.29.13",
-        "@babel/helper-globals": "^7.29.7",
-        "@babel/helper-plugin-utils": "^7.29.7",
-        "@babel/helper-replace-supers": "^7.29.16",
-        "@babel/traverse": "^7.29.16"
+        "@babel/helper-annotate-as-pure": "^7.29.17",
+        "@babel/helper-compilation-targets": "^7.29.17",
+        "@babel/helper-globals": "^7.29.17",
+        "@babel/helper-plugin-utils": "^7.29.17",
+        "@babel/helper-replace-supers": "^7.29.17",
+        "@babel/traverse": "^7.29.18"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -952,14 +945,14 @@
       }
     },
     "node_modules/@babel/plugin-transform-computed-properties": {
-      "version": "7.29.15",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-computed-properties/-/plugin-transform-computed-properties-7.29.15.tgz",
-      "integrity": "sha512-7KXqHuNE6FMjtFW8mDbc6VxIN96wz5+3AtHCZMAU6onPLM5p4M3u+G35EildFczRQotAZjDvDjEPD/wGNPAPAA==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-computed-properties/-/plugin-transform-computed-properties-7.29.17.tgz",
+      "integrity": "sha512-8NE8coilcPpSRsqp9Ioufl6DQLPdtAW2+ay5Ke6mqeJLlutyJrHlaZnFLh2gG5FU+YvFBeFZK7mWg/PVnJO2gQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7",
-        "@babel/template": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17",
+        "@babel/template": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -969,14 +962,14 @@
       }
     },
     "node_modules/@babel/plugin-transform-destructuring": {
-      "version": "7.29.13",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-destructuring/-/plugin-transform-destructuring-7.29.13.tgz",
-      "integrity": "sha512-X2meXB39NOPPmmshSRJzyd50hX9uCzbscNQwVCjLCtq363PZIJFFxJIeZPpgAewC570vpdeGIHTcltwd0QUlJg==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-destructuring/-/plugin-transform-destructuring-7.29.17.tgz",
+      "integrity": "sha512-iebptXn9fRatXQ/t0TsrZXll2WOqnoGE4NnYmTTOIJ5rto5UQOy/UJ4zfwhk39DwEwl1wWgLd1I183H2SSB3Cw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7",
-        "@babel/traverse": "^7.29.13"
+        "@babel/helper-plugin-utils": "^7.29.17",
+        "@babel/traverse": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -986,14 +979,14 @@
       }
     },
     "node_modules/@babel/plugin-transform-dotall-regex": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-dotall-regex/-/plugin-transform-dotall-regex-7.29.7.tgz",
-      "integrity": "sha512-3qc18hsD2RdZiyJNDNc7HQpv6xbncwh8FYtxNFFzclSyh/trPD9KkVR9BDECUjDLvb7yJVF15GfYUuC+LMkkiQ==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-dotall-regex/-/plugin-transform-dotall-regex-7.29.17.tgz",
+      "integrity": "sha512-iqLxKeSRciKpLRladclQ9xFA4kRkeKuFtU9o0HuHJXO9ssgctwqjPwGMNmqr1eibry60h5tSw2PtRZ5x/TLcrg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-create-regexp-features-plugin": "^7.29.7",
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-create-regexp-features-plugin": "^7.29.17",
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1003,13 +996,13 @@
       }
     },
     "node_modules/@babel/plugin-transform-duplicate-keys": {
-      "version": "7.29.15",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-duplicate-keys/-/plugin-transform-duplicate-keys-7.29.15.tgz",
-      "integrity": "sha512-iv3sO0YBzp3QEmnY5yg2OydUp6TbfvdBtOojKL2Jp4BcgHs5ewbuq73YJNlDDLgRV2B6sTDbOEeONigLmzdIAg==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-duplicate-keys/-/plugin-transform-duplicate-keys-7.29.17.tgz",
+      "integrity": "sha512-w7oGKMEvyJV3P7stk2ERELBagPjkn9aawjLeTnfPZ2l8LB4+JCutQGiTP3Bc6rwvdHIGTtJyyKQjgK3/SyV4NQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1019,14 +1012,14 @@
       }
     },
     "node_modules/@babel/plugin-transform-duplicate-named-capturing-groups-regex": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-duplicate-named-capturing-groups-regex/-/plugin-transform-duplicate-named-capturing-groups-regex-7.29.7.tgz",
-      "integrity": "sha512-2wiIyo2BjtgU7HufSeDnL9L2O7zr8jmhFKuSr65VpRkUiRKRNpb0mdlk56+XPPKoIrfHqzbMuglDvZun0RISsA==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-duplicate-named-capturing-groups-regex/-/plugin-transform-duplicate-named-capturing-groups-regex-7.29.17.tgz",
+      "integrity": "sha512-APR4PomE5QAbQ9dNhTipDecw/JiiEOOd8dO9t17X8M2GsZvxfmgdmx2Erwpb/Q7lX3miVpEViVvKwefuGGpmpA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-create-regexp-features-plugin": "^7.29.7",
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-create-regexp-features-plugin": "^7.29.17",
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1036,13 +1029,13 @@
       }
     },
     "node_modules/@babel/plugin-transform-dynamic-import": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-dynamic-import/-/plugin-transform-dynamic-import-7.29.7.tgz",
-      "integrity": "sha512-giOlEm/EFjfjr+te9NsdjkUo2v4f8rS/SXPumRVHAtbNcyNlvtREkU1dZzaIDclNpnaVhlCqRdFKhJBjBikzLg==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-dynamic-import/-/plugin-transform-dynamic-import-7.29.17.tgz",
+      "integrity": "sha512-eFBofeV+TMF2mLxkyGWL3yTYqwjX43v5BP5i7lGEVbKZPupLOrQuHrz6KpAYq0JA5oMRYfgkdAQ/PtdZFa984w==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1052,14 +1045,14 @@
       }
     },
     "node_modules/@babel/plugin-transform-explicit-resource-management": {
-      "version": "7.29.15",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-explicit-resource-management/-/plugin-transform-explicit-resource-management-7.29.15.tgz",
-      "integrity": "sha512-vucdtV+NaX38S/D/Yf7MfF0txyyOrV3Mb8nPjJMyqe3PnzvyhK1/Y1FTrNw0hRKD/DdXHxX6ECsDn7RMB5AfaQ==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-explicit-resource-management/-/plugin-transform-explicit-resource-management-7.29.17.tgz",
+      "integrity": "sha512-kqsd+xyA/2FFhhnJrdoaBCb1dmsPnGA23mD8YV/gUQd1n/4dulxksX32peqne5Yl48ehPofQCYvl7L5aFsFNEA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7",
-        "@babel/plugin-transform-destructuring": "^7.29.13"
+        "@babel/helper-plugin-utils": "^7.29.17",
+        "@babel/plugin-transform-destructuring": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1069,13 +1062,13 @@
       }
     },
     "node_modules/@babel/plugin-transform-exponentiation-operator": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-exponentiation-operator/-/plugin-transform-exponentiation-operator-7.29.7.tgz",
-      "integrity": "sha512-zFpMOTLZBdW5LfObqcSbL6kefg4R4eLdmvS0wbN9M6D5Mym/sKm9toOoWyVOa+xDjvCnuWcHls2YonXwHvH3CQ==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-exponentiation-operator/-/plugin-transform-exponentiation-operator-7.29.17.tgz",
+      "integrity": "sha512-NWti5xxKeoUSIr7K6dCxYTR35ca40QDJMh51AGmzViJqCX0ynJAA90vozSdaYgRmPSpIx/sMbLaVh2KCLYRi6Q==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1085,13 +1078,13 @@
       }
     },
     "node_modules/@babel/plugin-transform-export-namespace-from": {
-      "version": "7.29.15",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-export-namespace-from/-/plugin-transform-export-namespace-from-7.29.15.tgz",
-      "integrity": "sha512-wUo8dEPcDN/gO5/ZoNLDcAFqbJ//idBuMpprfa7NAZ6+Y3PRShTNLcgnKnBAW6vnEDMHiPDwDi62mM90qz7mcQ==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-export-namespace-from/-/plugin-transform-export-namespace-from-7.29.17.tgz",
+      "integrity": "sha512-lVj1+lRiOm2RC9SVOFJ8gslt5XWJaJofEFdqzDakbEw6ImtmuJqPVcPnJwofPq16o0zTXaRKNdvWmkIy/ASblg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1101,14 +1094,14 @@
       }
     },
     "node_modules/@babel/plugin-transform-for-of": {
-      "version": "7.29.15",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-for-of/-/plugin-transform-for-of-7.29.15.tgz",
-      "integrity": "sha512-JHa0QfVEG23goXwV1j8HT31EEIZ8nUJBKNTJ/UU1AwfRqY+7xXBEg9M61Tbz60sxKomE2MQBA3vovEbplL964Q==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-for-of/-/plugin-transform-for-of-7.29.17.tgz",
+      "integrity": "sha512-biX//ow5MvNtYDTzmrn/CBkvCagj3sBCtYbvnz4ID1pjOh9jcH/M+j2ExNijIH0m8gMRrI+JZUVLLA8UHEj2iQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7",
-        "@babel/helper-skip-transparent-expression-wrappers": "^7.29.13"
+        "@babel/helper-plugin-utils": "^7.29.17",
+        "@babel/helper-skip-transparent-expression-wrappers": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1118,15 +1111,15 @@
       }
     },
     "node_modules/@babel/plugin-transform-function-name": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-function-name/-/plugin-transform-function-name-7.29.7.tgz",
-      "integrity": "sha512-otRWaHXE6fbAGkePvaj/kvs3HsqXfPhlnzwSOlnFgbqCPMd975dW+4wZ00WFBt+/YlBGcJwNrARQTOJOb4ZrIg==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-function-name/-/plugin-transform-function-name-7.29.17.tgz",
+      "integrity": "sha512-4IUF7769cOCnc44O/QAFDHkl/tT5CuMW220NVSNEf5WTiMubN2A6R7dSKS58LuyuJHsUHg4z++nGGCGcclhyMw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-compilation-targets": "^7.29.7",
-        "@babel/helper-plugin-utils": "^7.29.7",
-        "@babel/traverse": "^7.29.7"
+        "@babel/helper-compilation-targets": "^7.29.17",
+        "@babel/helper-plugin-utils": "^7.29.17",
+        "@babel/traverse": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1136,13 +1129,13 @@
       }
     },
     "node_modules/@babel/plugin-transform-json-strings": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-json-strings/-/plugin-transform-json-strings-7.29.7.tgz",
-      "integrity": "sha512-RRnE2+eon1rJAq8MnoF1b5kTpY1vU88twHcvcKMrsqP/jxIRqDVs9iJB5fqPuqyeFAW0wJo4MlUIPpQCq/aRsg==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-json-strings/-/plugin-transform-json-strings-7.29.17.tgz",
+      "integrity": "sha512-wESwmOL8vIlODnh3ML4jRj/qmexmF6JOYJItxZm7VV2dddmfQliS4pjVvT0o6dQ7bRKv/pflWsUQc/6ayDixDw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1152,13 +1145,13 @@
       }
     },
     "node_modules/@babel/plugin-transform-literals": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-literals/-/plugin-transform-literals-7.29.7.tgz",
-      "integrity": "sha512-DZ/oLP21ZuWx1vKqnoNv6/tvEK48AQOBRai40CX9dTjGluvT/YZCyY3rryDtyUqCEoyNroy5KKPwX2iQCiRvyw==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-literals/-/plugin-transform-literals-7.29.17.tgz",
+      "integrity": "sha512-9+dpLK5HnTpCSqgRhIEqmy5efBd82wwIWYYA6W+sUhoT9ICFHloD6UYR0hCYfJJMKJS+p6j7rCRXV+A268sTtw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1168,13 +1161,13 @@
       }
     },
     "node_modules/@babel/plugin-transform-logical-assignment-operators": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-logical-assignment-operators/-/plugin-transform-logical-assignment-operators-7.29.7.tgz",
-      "integrity": "sha512-A0H91hh6W8MFRkp5TqJmMr39jzGD1A1E1Ysiv2O06Sfbhkapm+XyIzxWCEh5kqwOZ1/8QZ0dY3SeQ7XBqfJd5Q==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-logical-assignment-operators/-/plugin-transform-logical-assignment-operators-7.29.17.tgz",
+      "integrity": "sha512-XNVE+kwpsqhkyhiqQ4TIhuBD5z1sDpp0i9AlZwoeTJQjEgOjO/FsNZawlQ35Ohex3cLwNGog9T76a8pagdF5Ag==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1184,13 +1177,13 @@
       }
     },
     "node_modules/@babel/plugin-transform-member-expression-literals": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-member-expression-literals/-/plugin-transform-member-expression-literals-7.29.7.tgz",
-      "integrity": "sha512-hl1kwFZCCiDyfH25Xmco9jTrkPgnS9pmOzSG7W5I4SaGbLeqKv417hcU2RKmaxoPEgsoJh7ZPOrnPGq99bHoUg==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-member-expression-literals/-/plugin-transform-member-expression-literals-7.29.17.tgz",
+      "integrity": "sha512-IT8hmtSjwfIymQ4/sYSs5Ni5hp1uTi173U9G2NTcNPd7b4Crt4fnsIvXcMaBBuXirqkudgdidEGH6eXvd6FGFw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1200,14 +1193,14 @@
       }
     },
     "node_modules/@babel/plugin-transform-modules-amd": {
-      "version": "7.29.16",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-modules-amd/-/plugin-transform-modules-amd-7.29.16.tgz",
-      "integrity": "sha512-lYgLdLcLwe842v1oTZcoKAhoJ8EOonaD9wuwAn65fklAuOMwrdaKn2/SsO13w3APrdpFpET4osd8vX1whC2C7Q==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-modules-amd/-/plugin-transform-modules-amd-7.29.17.tgz",
+      "integrity": "sha512-pWJUQqVnUdcIIErXDBgbiGbgraz/hc95/RtdqyGyUf4c8KDEVQ/4lFKWz8Q62uipq3+yYMjhCfwiSrGNntBTPw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-module-transforms": "^7.29.16",
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-module-transforms": "^7.29.17",
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1217,14 +1210,14 @@
       }
     },
     "node_modules/@babel/plugin-transform-modules-commonjs": {
-      "version": "7.29.16",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-modules-commonjs/-/plugin-transform-modules-commonjs-7.29.16.tgz",
-      "integrity": "sha512-bQgsq3VGgNZLoEaT3EA5cH9t2cEbzZWrmaEBPCeDG4SnaXjO0WKycCbOfl/+QKxy8mnja+O+5/YhL/EHdEZrmw==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-modules-commonjs/-/plugin-transform-modules-commonjs-7.29.17.tgz",
+      "integrity": "sha512-pm8Y/ei0BNKnQDlgBxt1Gdh6nD+ulWB0xooAADgiT8TTXXPxDzU93F2OraEfei2s2X0UFvFExc4Ag9A5GE4XWQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-module-transforms": "^7.29.16",
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-module-transforms": "^7.29.17",
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1234,16 +1227,16 @@
       }
     },
     "node_modules/@babel/plugin-transform-modules-systemjs": {
-      "version": "7.29.16",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-modules-systemjs/-/plugin-transform-modules-systemjs-7.29.16.tgz",
-      "integrity": "sha512-/qgrtXJxPMfjsYXPFbxSrfwfzWFt2mDI2nyvywCiUYlE9GmDBA4YHU7tq5Pm6IY8gKT1OluPfMgtYgxQaXLmtg==",
+      "version": "7.29.18",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-modules-systemjs/-/plugin-transform-modules-systemjs-7.29.18.tgz",
+      "integrity": "sha512-fRkWwYVIEa+eoAX/UX7y6zDAec+0tr2kXWSM9/D3CwhGalFWT35PB0Xa/mwD9L6QJTUJDmCC1yAJO41b/CiieQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-module-transforms": "^7.29.16",
-        "@babel/helper-plugin-utils": "^7.29.7",
-        "@babel/helper-validator-identifier": "^7.29.7",
-        "@babel/traverse": "^7.29.16"
+        "@babel/helper-module-transforms": "^7.29.17",
+        "@babel/helper-plugin-utils": "^7.29.17",
+        "@babel/helper-validator-identifier": "^7.29.17",
+        "@babel/traverse": "^7.29.18"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1253,14 +1246,14 @@
       }
     },
     "node_modules/@babel/plugin-transform-modules-umd": {
-      "version": "7.29.14",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-modules-umd/-/plugin-transform-modules-umd-7.29.14.tgz",
-      "integrity": "sha512-R9DargOyEaXhrsZNsUTof3RUxZupSpSmwQ58emYbmdUa/aMrZE/mLpeEZjze4RnijUyivyjJnLa/hbVEB7sy3w==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-modules-umd/-/plugin-transform-modules-umd-7.29.17.tgz",
+      "integrity": "sha512-LUwkZJRe1p7xUYSx8EYBThjT7xdNhFUUEHoTJAdDIRoIcxNmEWZRBiKKUvTm+w59SFF6V2tnaeH0kjEwGymHug==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-module-transforms": "^7.29.14",
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-module-transforms": "^7.29.17",
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1270,14 +1263,14 @@
       }
     },
     "node_modules/@babel/plugin-transform-named-capturing-groups-regex": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-named-capturing-groups-regex/-/plugin-transform-named-capturing-groups-regex-7.29.7.tgz",
-      "integrity": "sha512-vuFoLwr4qnv2xbZ16SQd6uPcH5FNrLHhk/Jzo++0XJFcaDsr4gjJVg6j398oMHiC+83k/GiBzviwF5KBJkPUtQ==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-named-capturing-groups-regex/-/plugin-transform-named-capturing-groups-regex-7.29.17.tgz",
+      "integrity": "sha512-TeLMadZJwUx9DXETgUsGNNRJ0tiRBLyCEduJxgqz0euez3cw5OhXp9ooCnkfOSNMZ5kzSXhJXPp6b6s2Tz+rnQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-create-regexp-features-plugin": "^7.29.7",
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-create-regexp-features-plugin": "^7.29.17",
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1287,13 +1280,13 @@
       }
     },
     "node_modules/@babel/plugin-transform-new-target": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-new-target/-/plugin-transform-new-target-7.29.7.tgz",
-      "integrity": "sha512-fEo41GmsOUhOBlw8ioo6zvjX5Xc2Lqkzlyfqbpsk3eB6TReV18uhxZ0esfEokVbY2+PVJAQHNKxER6lGrzNd3A==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-new-target/-/plugin-transform-new-target-7.29.17.tgz",
+      "integrity": "sha512-BjpKlXJ+feuIux+ctjdXJHsdM7syyMgXJbYBKAq0Pil2Y9kG0TtXjC+u7wQm3MHHPHHo8WWx2I8McBrPxSQ+Hw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1303,13 +1296,13 @@
       }
     },
     "node_modules/@babel/plugin-transform-nullish-coalescing-operator": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-nullish-coalescing-operator/-/plugin-transform-nullish-coalescing-operator-7.29.7.tgz",
-      "integrity": "sha512-idmp1dFaekP9GbcMvG24Kvw2BfhFZjHnNJCkV4WuIY4PskJzwI3f1N5OdgYke38T7rftO6ERulFRn2cFeZwRkg==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-nullish-coalescing-operator/-/plugin-transform-nullish-coalescing-operator-7.29.17.tgz",
+      "integrity": "sha512-hFUy6UxMqhaJSSaSKlBOPreiWWQQV0/W03nS3WSqe14LwLpbeZcvF/HTSC32Njd61JbJS9nGnadGqQB7qPeIVQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1319,13 +1312,13 @@
       }
     },
     "node_modules/@babel/plugin-transform-numeric-separator": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-numeric-separator/-/plugin-transform-numeric-separator-7.29.7.tgz",
-      "integrity": "sha512-zR7fv/z14OjgHl4AgRtkDBvBMhIzCxqV/qN/2BCRC7LjFwvuzjYe7gDWxC4Wl/SNsLM6SE1IWvRPYMgSJaUvNw==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-numeric-separator/-/plugin-transform-numeric-separator-7.29.17.tgz",
+      "integrity": "sha512-Rmt/dkJf/+xTxlFa/ZrxKp+p/TdQut3x8u1g1w0gNzqXjRvlKsHKZv9oPy/veGZGjEczcLzw4Cry5o5PmuuY+Q==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1335,17 +1328,17 @@
       }
     },
     "node_modules/@babel/plugin-transform-object-rest-spread": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-object-rest-spread/-/plugin-transform-object-rest-spread-7.29.7.tgz",
-      "integrity": "sha512-Ld98jn4c0smUywL57m7SgsHq3OpThOa6LqZJif3G6jYOovPleoFhVrBJ1WegRApSFB2wu4+RelAj9AC9G08Z4A==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-object-rest-spread/-/plugin-transform-object-rest-spread-7.29.17.tgz",
+      "integrity": "sha512-Po5+rRF461T40ARmQUMBuWW+ciqvezMLopf4n2GS6AR/MCVYkMB96nSUmRjMwsZiU9yWSef7Bu9pi3fXTe4F+g==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-compilation-targets": "^7.29.7",
-        "@babel/helper-plugin-utils": "^7.29.7",
-        "@babel/plugin-transform-destructuring": "^7.29.7",
-        "@babel/plugin-transform-parameters": "^7.29.7",
-        "@babel/traverse": "^7.29.7"
+        "@babel/helper-compilation-targets": "^7.29.17",
+        "@babel/helper-plugin-utils": "^7.29.17",
+        "@babel/plugin-transform-destructuring": "^7.29.17",
+        "@babel/plugin-transform-parameters": "^7.29.17",
+        "@babel/traverse": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1355,14 +1348,14 @@
       }
     },
     "node_modules/@babel/plugin-transform-object-super": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-object-super/-/plugin-transform-object-super-7.29.7.tgz",
-      "integrity": "sha512-Ea/diGcw0twB5IlZPO5sgET6fJsLJqPABqTuFWIR+iMPGPZJkATEIWx0wa+aEQ5UY1CBQyP/gkAiLEqn1vBiQA==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-object-super/-/plugin-transform-object-super-7.29.17.tgz",
+      "integrity": "sha512-yruEO4LT5rpkNA65Sp0f6MQO/ioPjvlyoJPj9ghrbmYzmLpF4B3bxTtq90ydy++MxWqkIBoIXWA40h013jM/NA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7",
-        "@babel/helper-replace-supers": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17",
+        "@babel/helper-replace-supers": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1372,13 +1365,13 @@
       }
     },
     "node_modules/@babel/plugin-transform-optional-catch-binding": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-optional-catch-binding/-/plugin-transform-optional-catch-binding-7.29.7.tgz",
-      "integrity": "sha512-sLsyndxK2VwX6yNUOakMb7Sh553ZTe/vVM1XJ+9Z5aW1ytsc8xOIwmyk05NNjN60vkc5/KqoTH6hB4V41LJhng==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-optional-catch-binding/-/plugin-transform-optional-catch-binding-7.29.17.tgz",
+      "integrity": "sha512-62+soYiJwm7GqbTsejo23BAASW3lC9x80lJqrEPbDv5P/JNq0D6FEt7mfQkNrr0HRZBG7NOV81FtuSdPru31/w==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1388,14 +1381,14 @@
       }
     },
     "node_modules/@babel/plugin-transform-optional-chaining": {
-      "version": "7.29.16",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-optional-chaining/-/plugin-transform-optional-chaining-7.29.16.tgz",
-      "integrity": "sha512-A5R2n4cBu9Rr7jLcu+2N1O9TrbiFOKyD07XU7j7dqYjwRWan3oQEwviEgyf73mLu4Nn/aHg1CJSYot6fsVcoSg==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-optional-chaining/-/plugin-transform-optional-chaining-7.29.17.tgz",
+      "integrity": "sha512-RY0fenokpzl4GF1zXdWd1c7gPvInnbIQBh9SGlp3VJrcbZ12ZRXijlMMtehTpFsPum/m+7T9j6ZjIBMN9b1KhQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7",
-        "@babel/helper-skip-transparent-expression-wrappers": "^7.29.13"
+        "@babel/helper-plugin-utils": "^7.29.17",
+        "@babel/helper-skip-transparent-expression-wrappers": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1405,13 +1398,13 @@
       }
     },
     "node_modules/@babel/plugin-transform-parameters": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-parameters/-/plugin-transform-parameters-7.29.7.tgz",
-      "integrity": "sha512-ZDOBqV/qLYJI0YElr8DcENEyARsFQeESqWXH6gZlghYXuPPjvweuDhP4VyEi4BlUBlLRFZVjxoZDMjxhLW766g==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-parameters/-/plugin-transform-parameters-7.29.17.tgz",
+      "integrity": "sha512-AB4p3TS9gGPJnVOWOTFzA0r6JZCQVIonmgBhuGaxUIRPIkR3H91mCxOyFy4nLx/6GxOQ+dVoav1I+aNeKEX4rA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1421,14 +1414,14 @@
       }
     },
     "node_modules/@babel/plugin-transform-private-methods": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-private-methods/-/plugin-transform-private-methods-7.29.7.tgz",
-      "integrity": "sha512-/6Rz4DK1ETDEM/bWHsPHcaEe7ZaT1EqSXjtSP/L0DijOYuaUhiRiOKcwpZ8P7zR4xXEHc2ITdiCgBm9Tpyv9ug==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-private-methods/-/plugin-transform-private-methods-7.29.17.tgz",
+      "integrity": "sha512-pvDf/4JPHHI+qCf/An3PNpqWgPi5nrMTJhF1VQ6TwehNSx8UUALYkeVPoW3mVSdWi88up+OwKCrP3P1EZXY0OA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-create-class-features-plugin": "^7.29.7",
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-create-class-features-plugin": "^7.29.17",
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1438,15 +1431,15 @@
       }
     },
     "node_modules/@babel/plugin-transform-private-property-in-object": {
-      "version": "7.29.16",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-private-property-in-object/-/plugin-transform-private-property-in-object-7.29.16.tgz",
-      "integrity": "sha512-GcfGRfUwktYNUN4WAzWBxP2dnXzbgWMGHTlH9pQgoRo6hJ3gGo6KVmVLrW+ziOf9uia8UeXHm0+jOCSgXGCy7A==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-private-property-in-object/-/plugin-transform-private-property-in-object-7.29.17.tgz",
+      "integrity": "sha512-aL+JlLI+FjgHpMVd6NIMPHKBfEcwA7rfD53knSIUVc4RfqTArr/WyGd7AFEGuew/VgJPJZZThgxDqy0HKFmSRw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-annotate-as-pure": "^7.29.7",
-        "@babel/helper-create-class-features-plugin": "^7.29.16",
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-annotate-as-pure": "^7.29.17",
+        "@babel/helper-create-class-features-plugin": "^7.29.17",
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1456,13 +1449,13 @@
       }
     },
     "node_modules/@babel/plugin-transform-property-literals": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-property-literals/-/plugin-transform-property-literals-7.29.7.tgz",
-      "integrity": "sha512-bOMRLQuI0A5ZqHq3OWJ89/rXpJ/NJrbVhXiP4zwPGMs6kpcVsuTUNjwoE30K0Qm3mf48a/TnRYYD6vPNqcg6jA==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-property-literals/-/plugin-transform-property-literals-7.29.17.tgz",
+      "integrity": "sha512-O/ABojCLBDgi1UkuY/tZPRgd1TZp+8DaNCZUXSaqctopv06RWnNseDlYdGjsPJy3jM4u6eUPCy/9kTIv8psQdg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1472,13 +1465,14 @@
       }
     },
     "node_modules/@babel/plugin-transform-regenerator": {
-      "version": "7.29.16",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-regenerator/-/plugin-transform-regenerator-7.29.16.tgz",
-      "integrity": "sha512-p3vpw4U5390ReOyc6s0dBMsf7EolYD0t5v8uJ+EXo6Bu39bgh2WLRAgvhiBhWEGyLjzRLMJN/itLg0z0ENWzEQ==",
+      "version": "7.29.18",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-regenerator/-/plugin-transform-regenerator-7.29.18.tgz",
+      "integrity": "sha512-z8a3wSjZPb6lq8wH4iD+Q+UKvvx+Oku6ZK3J2dNJOqiB4vQuVPJ83Ywe9Ir+NZyZRT/hw8ub9AkqH257i5R1ow==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17",
+        "@babel/traverse": "^7.29.18"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1488,14 +1482,14 @@
       }
     },
     "node_modules/@babel/plugin-transform-regexp-modifiers": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-regexp-modifiers/-/plugin-transform-regexp-modifiers-7.29.7.tgz",
-      "integrity": "sha512-mB5Fs0VWrJ42ZCmc8114v60qetdaUVNkj9PmSZRmanCZM3S9hm0CFRLjRmYIsuXav14l2jvZ+4T8iiCGnhj3nQ==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-regexp-modifiers/-/plugin-transform-regexp-modifiers-7.29.17.tgz",
+      "integrity": "sha512-mPG8dYn4XF4s2UJjGiAJxUI0YhYRaE9W9OsX9YTSZXFymRaSiC3xOSkITw66ImmP+cam5qYa/W85MNDT4M+iPA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-create-regexp-features-plugin": "^7.29.7",
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-create-regexp-features-plugin": "^7.29.17",
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1505,13 +1499,13 @@
       }
     },
     "node_modules/@babel/plugin-transform-reserved-words": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-reserved-words/-/plugin-transform-reserved-words-7.29.7.tgz",
-      "integrity": "sha512-5+YhdpVgmfSmwZyLMftfaiffLRMHjzIRHFHHLdibcSyJm2pasMrKHrO3Ptrt2DRshjvpgjEJJ1zVW14WPq/6QA==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-reserved-words/-/plugin-transform-reserved-words-7.29.17.tgz",
+      "integrity": "sha512-rXP/0AGqDzOakfegZpdy0d3aMS5cI7aH8r1tp24M/lYI+tGD9LXWOFf9PqU77WqHNKwEItQfRWFGxE595WBOPw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1521,13 +1515,13 @@
       }
     },
     "node_modules/@babel/plugin-transform-shorthand-properties": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-shorthand-properties/-/plugin-transform-shorthand-properties-7.29.7.tgz",
-      "integrity": "sha512-I+WYbGBAiCn7nA6xBrlgPH+MB7HWb4u8pv5S0Pv7OtwNvIFvCCb24YlttKEeUFVurfBCEaOTnuhlqsb7f0Z5Dg==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-shorthand-properties/-/plugin-transform-shorthand-properties-7.29.17.tgz",
+      "integrity": "sha512-Ip4Jg7tcuIj6fS1vHZPW5EWKqoAaojBKXhN+nkIVWP3jZROJj2w4CkgCTgR3YGLLYfoD6HBhE6RESr3DxeZimw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1537,14 +1531,14 @@
       }
     },
     "node_modules/@babel/plugin-transform-spread": {
-      "version": "7.29.16",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-spread/-/plugin-transform-spread-7.29.16.tgz",
-      "integrity": "sha512-hGstg/Knidvmmt6YCIZMQ1WvSp1bMaevQBml5tZ7paNZ1kGLDcq8vPls+wCkp5EHE3HhQciiyg2dmW/lSMgr1A==",
+      "version": "7.29.18",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-spread/-/plugin-transform-spread-7.29.18.tgz",
+      "integrity": "sha512-4t2nkS2tRkNVCHHrSmQggQ57V3NSAvu+I+uVaxsSi5rhVYDwP+YV3JQxq6LcZ71awE0s4qB4mAliDqLRDjeUaw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7",
-        "@babel/helper-skip-transparent-expression-wrappers": "^7.29.13"
+        "@babel/helper-plugin-utils": "^7.29.17",
+        "@babel/helper-skip-transparent-expression-wrappers": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1554,13 +1548,13 @@
       }
     },
     "node_modules/@babel/plugin-transform-sticky-regex": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-sticky-regex/-/plugin-transform-sticky-regex-7.29.7.tgz",
-      "integrity": "sha512-BCHzNYJGe9l7EpwwDBN/ztlL2NYFFq8hp9ddjtUEM9f2O7S7kKV/lL6Fwo7IF7NSkYhPK2vO+86nIGltA90MsA==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-sticky-regex/-/plugin-transform-sticky-regex-7.29.17.tgz",
+      "integrity": "sha512-N1uO0PX1nQIKO5S5GYc4u7O1a6b0JbVYJvtCgOqgckMdLILUDjfIs/zenF9KAAqSfEWkZOcIMLLt6KIueUIDEw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1570,13 +1564,13 @@
       }
     },
     "node_modules/@babel/plugin-transform-template-literals": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-template-literals/-/plugin-transform-template-literals-7.29.7.tgz",
-      "integrity": "sha512-NCSEJ4sLFU2gqAub45HYh4fus2yQ36rr6ei6vpU7NdoJqCpxvEG8E6eJpscGyXP3VHD2Ny+fSXr04k1hoUrFqA==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-template-literals/-/plugin-transform-template-literals-7.29.17.tgz",
+      "integrity": "sha512-FP1wNBcgqBxy5Yun/enep9Qv2T8ur02ObbM+o/TJvwH1qOfqWJTA5G5n+jxjhLOMm5LRA+mjjOhzan3M1RrYEw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1586,13 +1580,13 @@
       }
     },
     "node_modules/@babel/plugin-transform-typeof-symbol": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-typeof-symbol/-/plugin-transform-typeof-symbol-7.29.7.tgz",
-      "integrity": "sha512-223mNGoTkBiTEWFoK+Q6Go3tueMRclO8vxxxxquNCYuNI4jWOofFKJRRDu6SDrB8Sgo1UEGW9T4GAQ8ZyRso1A==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-typeof-symbol/-/plugin-transform-typeof-symbol-7.29.17.tgz",
+      "integrity": "sha512-4PWdL3zRYJKtUJ7rCBq5SjmJa+sl0V7C9CsipCrwycPtfmcBmLqI57QO6nlplj5icCkr3MoMeKFe2va3qDbNmQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1602,13 +1596,13 @@
       }
     },
     "node_modules/@babel/plugin-transform-unicode-escapes": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-unicode-escapes/-/plugin-transform-unicode-escapes-7.29.7.tgz",
-      "integrity": "sha512-jCfXxSjf94lf4E0hKE0AByxF6F3/pVFqRdUUNkDJhsY0m1ZKjnN6ZYyMeHNpzflxb/0q5b7t3p+BE+SLF1WOtA==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-unicode-escapes/-/plugin-transform-unicode-escapes-7.29.17.tgz",
+      "integrity": "sha512-jYKefjRRdWw0lgwGTBE8DdC1c7cnZApeRPGxVkXJ+aDCmup4uyEdeMY/bzy/X3+aSg3Rlf3o30X3whqOedXCKw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1618,14 +1612,14 @@
       }
     },
     "node_modules/@babel/plugin-transform-unicode-property-regex": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-unicode-property-regex/-/plugin-transform-unicode-property-regex-7.29.7.tgz",
-      "integrity": "sha512-OgZ+zoAJgZLUCunsTRQ5LAjOywDv5zzZ2/hQ5aMw1pGXyY2rtE8/chXYUmu3AlVHKpm10KEdG9aMwbI/K76ZGw==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-unicode-property-regex/-/plugin-transform-unicode-property-regex-7.29.17.tgz",
+      "integrity": "sha512-EOLDjq6FzuPVbfoJO2ad9PmegP5lfJ/O6Fi3l2ZK4qaUZeIaz6Qas51w3CMTYcZrZMnOuhNFGdr3J90qUBlxgQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-create-regexp-features-plugin": "^7.29.7",
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-create-regexp-features-plugin": "^7.29.17",
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1635,14 +1629,14 @@
       }
     },
     "node_modules/@babel/plugin-transform-unicode-regex": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-unicode-regex/-/plugin-transform-unicode-regex-7.29.7.tgz",
-      "integrity": "sha512-7D/x/23/d/3VqZ0QA+LGbZMlGwZjztBygSWWWsfTPoQ1oQ6Q1P6Mr3d0kk42XabyUVw+fha3LqdRsFqeKqvCyA==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-unicode-regex/-/plugin-transform-unicode-regex-7.29.17.tgz",
+      "integrity": "sha512-blvNpLZuO4qmj9oMakw/fDhiTxFUDmgR3kd07yRPIPDXR1cWBUdMeYs8amgAp5W4UUWgp5sJ0TODd71WNbAuHQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-create-regexp-features-plugin": "^7.29.7",
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-create-regexp-features-plugin": "^7.29.17",
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1652,14 +1646,14 @@
       }
     },
     "node_modules/@babel/plugin-transform-unicode-sets-regex": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-unicode-sets-regex/-/plugin-transform-unicode-sets-regex-7.29.7.tgz",
-      "integrity": "sha512-BLOhLht9DOJwIxlmp91wHvkXv1lguuHS3/FwUO8HL1H0u8s4hR1gASVFyilu9iGtcTRYqjTZmlsFFeQletntEg==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/plugin-transform-unicode-sets-regex/-/plugin-transform-unicode-sets-regex-7.29.17.tgz",
+      "integrity": "sha512-8dh2fnyWihUCt1FtlzbJ37SzZfkgMfqP2I/3KZbRdbZ03xt/3wwQTT7yNfgieJ3svh2VIGObVWmj7PjltPW+DA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-create-regexp-features-plugin": "^7.29.7",
-        "@babel/helper-plugin-utils": "^7.29.7"
+        "@babel/helper-create-regexp-features-plugin": "^7.29.17",
+        "@babel/helper-plugin-utils": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1669,77 +1663,77 @@
       }
     },
     "node_modules/@babel/preset-env": {
-      "version": "7.29.14",
-      "resolved": "https://registry.npmjs.org/@babel/preset-env/-/preset-env-7.29.14.tgz",
-      "integrity": "sha512-Vigj5vlTvQVUUzw5geGRE7SLQ3wEDHWP00PMxmM80eWNUfLPCrvaKttN+bqqu6ev4g+GJ24ILel4stUN+DPAUw==",
-      "dev": true,
-      "license": "MIT",
-      "dependencies": {
-        "@babel/compat-data": "^7.29.7",
-        "@babel/helper-compilation-targets": "^7.29.13",
-        "@babel/helper-plugin-utils": "^7.29.7",
-        "@babel/helper-validator-option": "^7.29.7",
-        "@babel/plugin-bugfix-firefox-class-in-computed-class-key": "^7.29.7",
-        "@babel/plugin-bugfix-safari-class-field-initializer-scope": "^7.29.7",
-        "@babel/plugin-bugfix-safari-id-destructuring-collision-in-function-expression": "^7.29.7",
-        "@babel/plugin-bugfix-safari-rest-destructuring-rhs-array": "^7.29.13",
-        "@babel/plugin-bugfix-v8-spread-parameters-in-optional-chaining": "^7.29.7",
-        "@babel/plugin-bugfix-v8-static-class-fields-redefine-readonly": "^7.29.7",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/preset-env/-/preset-env-7.29.17.tgz",
+      "integrity": "sha512-LQ72QZm7CZDM/jFE+iDkREhftXu1RIMYz3XZ0W47bgemlfp9vYlLIu/22LE/FwOopTSOIqMheuOgwMlxD/TI/Q==",
+      "dev": true,
+      "license": "MIT",
+      "dependencies": {
+        "@babel/compat-data": "^7.29.17",
+        "@babel/helper-compilation-targets": "^7.29.17",
+        "@babel/helper-plugin-utils": "^7.29.17",
+        "@babel/helper-validator-option": "^7.29.17",
+        "@babel/plugin-bugfix-firefox-class-in-computed-class-key": "^7.29.17",
+        "@babel/plugin-bugfix-safari-class-field-initializer-scope": "^7.29.17",
+        "@babel/plugin-bugfix-safari-id-destructuring-collision-in-function-expression": "^7.29.17",
+        "@babel/plugin-bugfix-safari-rest-destructuring-rhs-array": "^7.29.17",
+        "@babel/plugin-bugfix-v8-spread-parameters-in-optional-chaining": "^7.29.17",
+        "@babel/plugin-bugfix-v8-static-class-fields-redefine-readonly": "^7.29.17",
         "@babel/plugin-proposal-private-property-in-object": "7.21.0-placeholder-for-preset-env.2",
-        "@babel/plugin-syntax-import-assertions": "^7.29.7",
-        "@babel/plugin-syntax-import-attributes": "^7.29.7",
+        "@babel/plugin-syntax-import-assertions": "^7.29.17",
+        "@babel/plugin-syntax-import-attributes": "^7.29.17",
         "@babel/plugin-syntax-unicode-sets-regex": "^7.18.6",
-        "@babel/plugin-transform-arrow-functions": "^7.29.7",
-        "@babel/plugin-transform-async-generator-functions": "^7.29.7",
-        "@babel/plugin-transform-async-to-generator": "^7.29.7",
-        "@babel/plugin-transform-block-scoped-functions": "^7.29.7",
-        "@babel/plugin-transform-block-scoping": "^7.29.13",
-        "@babel/plugin-transform-class-properties": "^7.29.7",
-        "@babel/plugin-transform-class-static-block": "^7.29.14",
-        "@babel/plugin-transform-classes": "^7.29.11",
-        "@babel/plugin-transform-computed-properties": "^7.29.7",
-        "@babel/plugin-transform-destructuring": "^7.29.13",
-        "@babel/plugin-transform-dotall-regex": "^7.29.7",
-        "@babel/plugin-transform-duplicate-keys": "^7.29.7",
-        "@babel/plugin-transform-duplicate-named-capturing-groups-regex": "^7.29.7",
-        "@babel/plugin-transform-dynamic-import": "^7.29.7",
-        "@babel/plugin-transform-explicit-resource-management": "^7.29.7",
-        "@babel/plugin-transform-exponentiation-operator": "^7.29.7",
-        "@babel/plugin-transform-export-namespace-from": "^7.29.7",
-        "@babel/plugin-transform-for-of": "^7.29.13",
-        "@babel/plugin-transform-function-name": "^7.29.7",
-        "@babel/plugin-transform-json-strings": "^7.29.7",
-        "@babel/plugin-transform-literals": "^7.29.7",
-        "@babel/plugin-transform-logical-assignment-operators": "^7.29.7",
-        "@babel/plugin-transform-member-expression-literals": "^7.29.7",
-        "@babel/plugin-transform-modules-amd": "^7.29.14",
-        "@babel/plugin-transform-modules-commonjs": "^7.29.14",
-        "@babel/plugin-transform-modules-systemjs": "^7.29.8",
-        "@babel/plugin-transform-modules-umd": "^7.29.14",
-        "@babel/plugin-transform-named-capturing-groups-regex": "^7.29.7",
-        "@babel/plugin-transform-new-target": "^7.29.7",
-        "@babel/plugin-transform-nullish-coalescing-operator": "^7.29.7",
-        "@babel/plugin-transform-numeric-separator": "^7.29.7",
-        "@babel/plugin-transform-object-rest-spread": "^7.29.7",
-        "@babel/plugin-transform-object-super": "^7.29.7",
-        "@babel/plugin-transform-optional-catch-binding": "^7.29.7",
-        "@babel/plugin-transform-optional-chaining": "^7.29.7",
-        "@babel/plugin-transform-parameters": "^7.29.7",
-        "@babel/plugin-transform-private-methods": "^7.29.7",
-        "@babel/plugin-transform-private-property-in-object": "^7.29.7",
-        "@babel/plugin-transform-property-literals": "^7.29.7",
-        "@babel/plugin-transform-regenerator": "^7.29.8",
-        "@babel/plugin-transform-regexp-modifiers": "^7.29.7",
-        "@babel/plugin-transform-reserved-words": "^7.29.7",
-        "@babel/plugin-transform-shorthand-properties": "^7.29.7",
-        "@babel/plugin-transform-spread": "^7.29.11",
-        "@babel/plugin-transform-sticky-regex": "^7.29.7",
-        "@babel/plugin-transform-template-literals": "^7.29.7",
-        "@babel/plugin-transform-typeof-symbol": "^7.29.7",
-        "@babel/plugin-transform-unicode-escapes": "^7.29.7",
-        "@babel/plugin-transform-unicode-property-regex": "^7.29.7",
-        "@babel/plugin-transform-unicode-regex": "^7.29.7",
-        "@babel/plugin-transform-unicode-sets-regex": "^7.29.7",
+        "@babel/plugin-transform-arrow-functions": "^7.29.17",
+        "@babel/plugin-transform-async-generator-functions": "^7.29.17",
+        "@babel/plugin-transform-async-to-generator": "^7.29.17",
+        "@babel/plugin-transform-block-scoped-functions": "^7.29.17",
+        "@babel/plugin-transform-block-scoping": "^7.29.17",
+        "@babel/plugin-transform-class-properties": "^7.29.17",
+        "@babel/plugin-transform-class-static-block": "^7.29.17",
+        "@babel/plugin-transform-classes": "^7.29.17",
+        "@babel/plugin-transform-computed-properties": "^7.29.17",
+        "@babel/plugin-transform-destructuring": "^7.29.17",
+        "@babel/plugin-transform-dotall-regex": "^7.29.17",
+        "@babel/plugin-transform-duplicate-keys": "^7.29.17",
+        "@babel/plugin-transform-duplicate-named-capturing-groups-regex": "^7.29.17",
+        "@babel/plugin-transform-dynamic-import": "^7.29.17",
+        "@babel/plugin-transform-explicit-resource-management": "^7.29.17",
+        "@babel/plugin-transform-exponentiation-operator": "^7.29.17",
+        "@babel/plugin-transform-export-namespace-from": "^7.29.17",
+        "@babel/plugin-transform-for-of": "^7.29.17",
+        "@babel/plugin-transform-function-name": "^7.29.17",
+        "@babel/plugin-transform-json-strings": "^7.29.17",
+        "@babel/plugin-transform-literals": "^7.29.17",
+        "@babel/plugin-transform-logical-assignment-operators": "^7.29.17",
+        "@babel/plugin-transform-member-expression-literals": "^7.29.17",
+        "@babel/plugin-transform-modules-amd": "^7.29.17",
+        "@babel/plugin-transform-modules-commonjs": "^7.29.17",
+        "@babel/plugin-transform-modules-systemjs": "^7.29.17",
+        "@babel/plugin-transform-modules-umd": "^7.29.17",
+        "@babel/plugin-transform-named-capturing-groups-regex": "^7.29.17",
+        "@babel/plugin-transform-new-target": "^7.29.17",
+        "@babel/plugin-transform-nullish-coalescing-operator": "^7.29.17",
+        "@babel/plugin-transform-numeric-separator": "^7.29.17",
+        "@babel/plugin-transform-object-rest-spread": "^7.29.17",
+        "@babel/plugin-transform-object-super": "^7.29.17",
+        "@babel/plugin-transform-optional-catch-binding": "^7.29.17",
+        "@babel/plugin-transform-optional-chaining": "^7.29.17",
+        "@babel/plugin-transform-parameters": "^7.29.17",
+        "@babel/plugin-transform-private-methods": "^7.29.17",
+        "@babel/plugin-transform-private-property-in-object": "^7.29.17",
+        "@babel/plugin-transform-property-literals": "^7.29.17",
+        "@babel/plugin-transform-regenerator": "^7.29.17",
+        "@babel/plugin-transform-regexp-modifiers": "^7.29.17",
+        "@babel/plugin-transform-reserved-words": "^7.29.17",
+        "@babel/plugin-transform-shorthand-properties": "^7.29.17",
+        "@babel/plugin-transform-spread": "^7.29.17",
+        "@babel/plugin-transform-sticky-regex": "^7.29.17",
+        "@babel/plugin-transform-template-literals": "^7.29.17",
+        "@babel/plugin-transform-typeof-symbol": "^7.29.17",
+        "@babel/plugin-transform-unicode-escapes": "^7.29.17",
+        "@babel/plugin-transform-unicode-property-regex": "^7.29.17",
+        "@babel/plugin-transform-unicode-regex": "^7.29.17",
+        "@babel/plugin-transform-unicode-sets-regex": "^7.29.17",
         "@babel/preset-modules": "0.1.6-no-external-plugins",
         "babel-plugin-polyfill-corejs2": "^0.4.15",
         "babel-plugin-polyfill-corejs3": "^0.14.0",
@@ -1780,33 +1774,33 @@
       }
     },
     "node_modules/@babel/template": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/template/-/template-7.29.7.tgz",
-      "integrity": "sha512-puq+Gf35oI24FeN11LkoUQFqv9uwNeWpxXZi/Ji3rRIoKAzKnxRaZ+Gkj0vKS9ZCiTESfng1N9LyOyXvo+m+Gg==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/template/-/template-7.29.17.tgz",
+      "integrity": "sha512-D4nOLKOzIBwn7/Z78h3UPEwzFObmPVTukBJ9+63BijgMVeLj6mQ77FJb6YCZ4QBo6VjAk/yj4QnpKusTcBy6vA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/code-frame": "^7.29.7",
-        "@babel/parser": "^7.29.7",
-        "@babel/types": "^7.29.7"
+        "@babel/code-frame": "^7.29.17",
+        "@babel/parser": "^7.29.17",
+        "@babel/types": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
       }
     },
     "node_modules/@babel/traverse": {
-      "version": "7.29.16",
-      "resolved": "https://registry.npmjs.org/@babel/traverse/-/traverse-7.29.16.tgz",
-      "integrity": "sha512-a16ah9dTLOLUq5BL7NElJ7keefg/276vgfTfExDf1PizddYboqRnQXDTooVPb0VArIqrKe8KLlghnTxlZFEZtQ==",
+      "version": "7.29.18",
+      "resolved": "https://registry.npmjs.org/@babel/traverse/-/traverse-7.29.18.tgz",
+      "integrity": "sha512-4d9bEGBJqWmJAih7+fkSQQIzcnmzhXhk4Y7s3iBNj+EMBN/IkmX//3wa0HG0hH4vzf0oJfbqg0FWCmVn7rTFAQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/code-frame": "^7.29.7",
-        "@babel/generator": "^7.29.16",
-        "@babel/helper-globals": "^7.29.7",
-        "@babel/parser": "^7.29.15",
-        "@babel/template": "^7.29.7",
-        "@babel/types": "^7.29.15",
+        "@babel/code-frame": "^7.29.17",
+        "@babel/generator": "^7.29.17",
+        "@babel/helper-globals": "^7.29.17",
+        "@babel/parser": "^7.29.18",
+        "@babel/template": "^7.29.17",
+        "@babel/types": "^7.29.18",
         "debug": "^4.3.1"
       },
       "engines": {
@@ -1814,14 +1808,14 @@
       }
     },
     "node_modules/@babel/types": {
-      "version": "7.29.15",
-      "resolved": "https://registry.npmjs.org/@babel/types/-/types-7.29.15.tgz",
-      "integrity": "sha512-/XKpKDakL//LZ66bq1XsZOswuqeI5MZqPLDu18o3XdkU1fNJ7bdPtzgnc4ZNS+bBGHV0FJG8jjb8SwcC3nNVQQ==",
+      "version": "7.29.18",
+      "resolved": "https://registry.npmjs.org/@babel/types/-/types-7.29.18.tgz",
+      "integrity": "sha512-mE7CnaDw8d6YZeACu9N6OVAI/XJ0G4QmWGBfQ0jC+1UOvZheAwPeygLhDZ1sCce9lR4q/NuCfa4r6Jqs86Mgcg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-string-parser": "^7.29.15",
-        "@babel/helper-validator-identifier": "^7.29.7"
+        "@babel/helper-string-parser": "^7.29.17",
+        "@babel/helper-validator-identifier": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -1837,13 +1831,6 @@
         "node": ">=18"
       }
     },
-    "node_modules/@braidai/lang": {
-      "version": "1.1.2",
-      "resolved": "https://registry.npmjs.org/@braidai/lang/-/lang-1.1.2.tgz",
-      "integrity": "sha512-qBcknbBufNHlui137Hft8xauQMTZDKdophmLFv05r2eNmdIv/MlPuP4TdUknHG68UdWLgVZwgxVe735HzJNIwA==",
-      "dev": true,
-      "license": "ISC"
-    },
     "node_modules/@bramus/specificity": {
       "version": "2.4.5",
       "resolved": "https://registry.npmjs.org/@bramus/specificity/-/specificity-2.4.5.tgz",
@@ -2111,21 +2098,21 @@
       }
     },
     "node_modules/@emnapi/core": {
-      "version": "1.11.2",
-      "resolved": "https://registry.npmjs.org/@emnapi/core/-/core-1.11.2.tgz",
-      "integrity": "sha512-TC8MkTuZUtcTSiFeuC0ksCh9QIJ5+F21MvZ4Wn4ORfYaFJ/0dsiudv5tVkejgwZlwQ39jL9WWDe2lz8x0WglOA==",
+      "version": "2.0.0-beta.3",
+      "resolved": "https://registry.npmjs.org/@emnapi/core/-/core-2.0.0-beta.3.tgz",
+      "integrity": "sha512-KA+gOBtbifRATmUa/Gpf5C2B2EJ0r4brHUT3XSgACeHREcuiObXH56xd+B3fFsEFbUT04VBEe6MuZiCtMp0tQg==",
       "dev": true,
       "license": "MIT",
       "optional": true,
       "dependencies": {
-        "@emnapi/wasi-threads": "1.2.2",
+        "@emnapi/wasi-threads": "2.2.0",
         "tslib": "^2.4.0"
       }
     },
     "node_modules/@emnapi/runtime": {
-      "version": "1.11.2",
-      "resolved": "https://registry.npmjs.org/@emnapi/runtime/-/runtime-1.11.2.tgz",
-      "integrity": "sha512-kyOl3X0DuTiT1h2ft8r2fYO8JYtU9a9Xis/zBSiGArNaagCOWx90N1k2wxp18czFDH+OgcWGb5ZP/XMt3dcyPA==",
+      "version": "2.0.0-beta.3",
+      "resolved": "https://registry.npmjs.org/@emnapi/runtime/-/runtime-2.0.0-beta.3.tgz",
+      "integrity": "sha512-ayb/PyyLzpwRyFVxeC0uoEHu59QlB1iWGcGsOpXQcaB/Dc+uGfBmNmpCHp3HmTT0t8lSsMmg3j7+tdJW/TlHjQ==",
       "dev": true,
       "license": "MIT",
       "optional": true,
@@ -2134,9 +2121,9 @@
       }
     },
     "node_modules/@emnapi/wasi-threads": {
-      "version": "1.2.2",
-      "resolved": "https://registry.npmjs.org/@emnapi/wasi-threads/-/wasi-threads-1.2.2.tgz",
-      "integrity": "sha512-c95qOXkHdydNKhscBTebqEC1CVAZpyqOfVfBzQ1qgzyl3gfeldUjIggDbIZgDKsHLgnsM+igH7TJ/eAasaVuMA==",
+      "version": "2.2.0",
+      "resolved": "https://registry.npmjs.org/@emnapi/wasi-threads/-/wasi-threads-2.2.0.tgz",
+      "integrity": "sha512-JP7OYH38Q7+pyTAe14raZHLQIK7BDKbdwji+Xi3pcd/6QkJYQH3SX4wu6EplGrGJWRepoNzedfm0G3B9Z4e9Rw==",
       "dev": true,
       "license": "MIT",
       "optional": true,
@@ -2378,9 +2365,9 @@
       "link": true
     },
     "node_modules/@eslint/json": {
-      "version": "2.1.1",
-      "resolved": "https://registry.npmjs.org/@eslint/json/-/json-2.1.1.tgz",
-      "integrity": "sha512-ffVzPZALaJzxuo46ggBtJ9c8YBWKLMh/R35aFBHk/dRobmFNortJlHJfBWbHGuydoFeVZbvPy0PLX2wvCI9T9w==",
+      "version": "2.1.2",
+      "resolved": "https://registry.npmjs.org/@eslint/json/-/json-2.1.2.tgz",
+      "integrity": "sha512-PwlV4KEEAD+Yni9wBIFb7/Pv/Hl0QoncfgkrDV5QixenlOFSzuNA9OCq4TXwbQxaII6ouMWSdAxvpvA/frW7OA==",
       "dev": true,
       "license": "Apache-2.0",
       "dependencies": {
@@ -2482,9 +2469,9 @@
       }
     },
     "node_modules/@humanwhocodes/momoa": {
-      "version": "3.3.13",
-      "resolved": "https://registry.npmjs.org/@humanwhocodes/momoa/-/momoa-3.3.13.tgz",
-      "integrity": "sha512-AbKq3EW41+HY6pNMJgAOrz68iyiTTf0Nr1JRHHfuG5zwniJ9Dw8J3U7oa1I2ptpqYwmEf1sXKOGK6lbdZ9eqmg==",
+      "version": "3.3.15",
+      "resolved": "https://registry.npmjs.org/@humanwhocodes/momoa/-/momoa-3.3.15.tgz",
+      "integrity": "sha512-hdgsC0locD2iTog8xzA/gl/d/vlyh0OUj4hWKSrmFA3OOLT9ykxsSCVN8BWuyz0qkunbSGtsPSeJduK7r3hihQ==",
       "dev": true,
       "license": "Apache-2.0",
       "engines": {
@@ -2563,19 +2550,6 @@
         "url": "https://github.com/chalk/strip-ansi?sponsor=1"
       }
     },
-    "node_modules/@isaacs/fs-minipass": {
-      "version": "4.0.1",
-      "resolved": "https://registry.npmjs.org/@isaacs/fs-minipass/-/fs-minipass-4.0.1.tgz",
-      "integrity": "sha512-wgm9Ehl2jpeqP3zw/7mo3kRHFp5MEDhqAdwy1fTGkHAwnkGOVsgpvQhL8B5n1qlb01jV3n/bI0ZfZp5lWA1k4w==",
-      "dev": true,
-      "license": "ISC",
-      "dependencies": {
-        "minipass": "^7.0.4"
-      },
-      "engines": {
-        "node": ">=18.0.0"
-      }
-    },
     "node_modules/@isaacs/nonrecursive-glob-match": {
       "version": "1.1.0",
       "resolved": "https://registry.npmjs.org/@isaacs/nonrecursive-glob-match/-/nonrecursive-glob-match-1.1.0.tgz",
@@ -2686,9 +2660,9 @@
       }
     },
     "node_modules/@keyvhq/memoize": {
-      "version": "2.2.13",
-      "resolved": "https://registry.npmjs.org/@keyvhq/memoize/-/memoize-2.2.13.tgz",
-      "integrity": "sha512-Ach5mcSriAdGaAc1QuWW1zBEj/roLbNABS7GgoeeWZfqNcVKZ9ebiIC44lIo+FKdRjwNiEKA95GZm7ScuH/tOQ==",
+      "version": "2.3.0",
+      "resolved": "https://registry.npmjs.org/@keyvhq/memoize/-/memoize-2.3.0.tgz",
+      "integrity": "sha512-DJuQbch+JSX6kGmVM7Zi6OjdK7lQ99ASPG84YDlbaVjlIxFNz1YFqiX4DODG07cnVwNZvHyFlOEaGamE9miniw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -2727,9 +2701,9 @@
       }
     },
     "node_modules/@kikobeats/time-span": {
-      "version": "1.0.13",
-      "resolved": "https://registry.npmjs.org/@kikobeats/time-span/-/time-span-1.0.13.tgz",
-      "integrity": "sha512-CfBK4/EZ73uN/6b5/wOfvWju1Ev/6H+uXqS2Vqd7/dEQTyOsvv4BdOHDqESp4Efa9YyrPPvN3IHU+C4z9FAo3Q==",
+      "version": "1.0.14",
+      "resolved": "https://registry.npmjs.org/@kikobeats/time-span/-/time-span-1.0.14.tgz",
+      "integrity": "sha512-rAsk1KIWnqt2rtnXhXmNKXdjDlMCIdOKPogi6RwXXOwvqTgwmxss8KGB50ot7tBIxXSXbfc7voZXgJqPJ7bX6g==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -2737,19 +2711,16 @@
       }
     },
     "node_modules/@loaderkit/resolve": {
-      "version": "1.0.6",
-      "resolved": "https://registry.npmjs.org/@loaderkit/resolve/-/resolve-1.0.6.tgz",
-      "integrity": "sha512-G8FdIoF5CypfwmD9rl8BXod5HDn8JqB0CCNBXDTaRZ+yRYhARrrSToX1zg1zy9jX3zLqigsELwhT4gNtkdQAUg==",
+      "version": "1.0.7",
+      "resolved": "https://registry.npmjs.org/@loaderkit/resolve/-/resolve-1.0.7.tgz",
+      "integrity": "sha512-+aKYfir2rtx8dJgKEDJvaMKFcLvPhV5Ph0LdRg0GntUvHpa28syhpEKQ4b3ds9JnuuhsiICDnpFfz7uLMrhaiw==",
       "dev": true,
-      "license": "ISC",
-      "dependencies": {
-        "@braidai/lang": "^1.0.0"
-      }
+      "license": "ISC"
     },
     "node_modules/@metascraper/helpers": {
-      "version": "5.58.10",
-      "resolved": "https://registry.npmjs.org/@metascraper/helpers/-/helpers-5.58.10.tgz",
-      "integrity": "sha512-vd3BHquVVitMFVO0z+TDezMtNwWAEoeI8E5t35GrRPY7eEf3JkAWLhI5D3Zx6ofsq9DbfM9BxPtoNXNawbSIgA==",
+      "version": "5.61.1",
+      "resolved": "https://registry.npmjs.org/@metascraper/helpers/-/helpers-5.61.1.tgz",
+      "integrity": "sha512-xJju8AC2ybnRSljxkKBUj1dVrrKBczXlSTo+SGtCL51CNHrc69tZQL7OUff01M7M9C5l1mYPX8Bj0Gz+33mimg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -2758,10 +2729,10 @@
         "condense-whitespace": "~3.0.0",
         "data-uri-utils": "~1.0.15",
         "debug-logfmt": "~1.4.15",
-        "entities": "~8.1.0",
-        "file-extension": "~4.0.5",
+        "entities": "~9.0.0",
         "has-values": "~2.0.1",
         "image-extensions": "~1.1.0",
+        "ip-regex": "4.3.0",
         "is-relative-url": "~4.1.1",
         "is-uri": "~1.2.14",
         "iso-639-3": "~3.0.1",
@@ -2774,9 +2745,8 @@
         "mime": "4",
         "normalize-url": "9",
         "re2": "~1.27.0",
-        "smartquotes": "~2.3.2",
-        "tldts": "~7.5.4",
-        "url-regex-safe": "~4.0.0",
+        "tlds": "~1.261.0",
+        "tldts": "~7.6.1",
         "video-extensions": "2"
       },
       "engines": {
@@ -2784,9 +2754,9 @@
       }
     },
     "node_modules/@metascraper/helpers/node_modules/entities": {
-      "version": "8.1.0",
-      "resolved": "https://registry.npmjs.org/entities/-/entities-8.1.0.tgz",
-      "integrity": "sha512-kxL7msIffSuh9aaFAMD7rxAIuTRMAHMeBtgHW2yUdWw732ZNh4MehkF2gdjvtdmikkaIP9bFDDJOPlsvm7avrA==",
+      "version": "9.0.0",
+      "resolved": "https://registry.npmjs.org/entities/-/entities-9.0.0.tgz",
+      "integrity": "sha512-oJFNDJg3kTPwAD1cNn2+WmUq4wFoo09npc3Ydf1D7ED4smRiWrsKnaLxykrTWgyGEcusc87P5dxlAleol9kpkg==",
       "dev": true,
       "license": "BSD-2-Clause",
       "engines": {
@@ -2857,9 +2827,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-android-arm-eabi": {
-      "version": "0.160.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-android-arm-eabi/-/binding-android-arm-eabi-0.160.0.tgz",
-      "integrity": "sha512-IGhHufQ5uRhivrpzCcUJ92Mj4kYyFVhghaWk9hgZP/b+7WxdzdhFqBbH+PwEcfssDdIW10YHXcFvWib3kMX4Zg==",
+      "version": "0.161.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-android-arm-eabi/-/binding-android-arm-eabi-0.161.0.tgz",
+      "integrity": "sha512-7rZxHs0ZndC5wp8OAooueAJp+qMjycAvhGerKMg8Kc3y2x7pdvqJ6m9YxIwZ/cao0/w9R5/HL63zRMWrL7+PYQ==",
       "cpu": [
         "arm"
       ],
@@ -2874,9 +2844,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-android-arm64": {
-      "version": "0.160.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-android-arm64/-/binding-android-arm64-0.160.0.tgz",
-      "integrity": "sha512-VxqVDFdTJG/QrJJ5pc/JIocKExtxCGcKf9qBsjIMS2VymVnHNdDu58d35pkgxIMFhxJ92YD79+66SBv86GXfCw==",
+      "version": "0.161.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-android-arm64/-/binding-android-arm64-0.161.0.tgz",
+      "integrity": "sha512-v8cNS3rcfFCbWBstttbhi784bMIqdGB3r8+LxHEM5umHR2XkQWiaOX7I/0lnUHF1f5zLSlA818sqg7TKFBn0Wg==",
       "cpu": [
         "arm64"
       ],
@@ -2891,9 +2861,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-darwin-arm64": {
-      "version": "0.160.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-darwin-arm64/-/binding-darwin-arm64-0.160.0.tgz",
-      "integrity": "sha512-W5ULJkX2YAZAi6h2gkWCZCq1Ws5ZTIejBXjQP3tdf/UOeJaNQes4Vo5659/szYrFoBTef+WWcOU4HaY3TT4OYQ==",
+      "version": "0.161.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-darwin-arm64/-/binding-darwin-arm64-0.161.0.tgz",
+      "integrity": "sha512-m06qAJmRZfG2wIDZIunFmsf4E1CqzbEO54Gdll4bf9ahUOpL6JcnJHe/TRH3jbWJSJwc6ddxVyDI16N+oxhhoQ==",
       "cpu": [
         "arm64"
       ],
@@ -2908,9 +2878,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-darwin-x64": {
-      "version": "0.160.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-darwin-x64/-/binding-darwin-x64-0.160.0.tgz",
-      "integrity": "sha512-NNV6qakT/DX8SLqpe/gJ2ab2yDVJ+y6DKdJrbyTAdkpMjTP1KljiUxtAwoKVlHVPqfGMFPpSHIU9yL3FAWG/3w==",
+      "version": "0.161.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-darwin-x64/-/binding-darwin-x64-0.161.0.tgz",
+      "integrity": "sha512-sxeOif3jV42oXbi2ruVjE7Z/vH3ifxUqbLvDdp4EjOj7R/6ADMelvj39Ra845uYR7akzZAF1AUu/8VdOmPociw==",
       "cpu": [
         "x64"
       ],
@@ -2925,9 +2895,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-freebsd-x64": {
-      "version": "0.160.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-freebsd-x64/-/binding-freebsd-x64-0.160.0.tgz",
-      "integrity": "sha512-P1Ay7bTnFJarHefoBOOrzZ8ynRluk0w92p/+PwkAYgg38Fh5Z2eQN2slzYqODyNQRDd2YrdecLV038V6KmqfXw==",
+      "version": "0.161.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-freebsd-x64/-/binding-freebsd-x64-0.161.0.tgz",
+      "integrity": "sha512-z2BzdDvFOFZ9GD58+cW/+wX76BU2vhzxpt8CHtcvlWT1O9CTuy3tuJAQbrvNCae89JbAzNG1RCvTTr8X7qSeEg==",
       "cpu": [
         "x64"
       ],
@@ -2942,9 +2912,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-linux-arm-gnueabihf": {
-      "version": "0.160.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-0.160.0.tgz",
-      "integrity": "sha512-jw16rzFMeyaGRTVoHTiKAe5qHa6T5v54GX0TGoAvbEskN+hQcK0pZQ+pi5n3yGZ7b1+vTF2eBuqQP98mgcd6XA==",
+      "version": "0.161.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-0.161.0.tgz",
+      "integrity": "sha512-nTcaamp9wEgYcfW5IJP2sMJhyf74x5kvVGFVCr35e+7ieJsjL+Gat/zqg+CtWsluEVAbqQ8A6MC8WyXkhz0a0w==",
       "cpu": [
         "arm"
       ],
@@ -2959,9 +2929,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-linux-arm-musleabihf": {
-      "version": "0.160.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-arm-musleabihf/-/binding-linux-arm-musleabihf-0.160.0.tgz",
-      "integrity": "sha512-B55bnJn8XMC8NDBbEsL6Za2ZuFx6RIG49GMSlHYfpIc2pWQ6sbJRwarP+iKXnPgpJ1N7wfOAotMp58NUYjzQaQ==",
+      "version": "0.161.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-arm-musleabihf/-/binding-linux-arm-musleabihf-0.161.0.tgz",
+      "integrity": "sha512-+/FA+S20pxKPmo9oXjCf6JXrs3/mzC4iUYI+bDJQt/4jYGeqrbI89wI2k5v3fOUdVHyjPfT6C6GIH6eoch63Hw==",
       "cpu": [
         "arm"
       ],
@@ -2976,9 +2946,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-linux-arm64-gnu": {
-      "version": "0.160.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-0.160.0.tgz",
-      "integrity": "sha512-YKVHxONDpWXTPfilLv2MKvaI7VbYnKHARr5wJ3KKKGk0OkauDc0tVFyZlKFwIy9+br46fh8AjTVCnz6+9gKxVA==",
+      "version": "0.161.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-0.161.0.tgz",
+      "integrity": "sha512-mqNTntheFrojC2pEb+D9IdyZ5wHyFojljrG/x2uG2MnAiKGE7UUcIKUUHR1MRl9hq0uonEt/NG3UiIuUzdY+Ww==",
       "cpu": [
         "arm64"
       ],
@@ -2996,9 +2966,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-linux-arm64-musl": {
-      "version": "0.160.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-arm64-musl/-/binding-linux-arm64-musl-0.160.0.tgz",
-      "integrity": "sha512-uiVA0AemCVB3+oZ3JmjQCSEqiGIgl+o3+bLqORIfviJbyYlVUChoRh6cVbyyDG6zm4fW0RtQIdKq3fVYuNTA3Q==",
+      "version": "0.161.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-arm64-musl/-/binding-linux-arm64-musl-0.161.0.tgz",
+      "integrity": "sha512-pxicq28qXK4lZvascRUuRC0okky2Zo4fCX0X/Iv7UynmkronmpmDVvD6Sn6Uhuv7ZyhiS1sSU8mRrvuLq6P3UQ==",
       "cpu": [
         "arm64"
       ],
@@ -3016,9 +2986,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-linux-ppc64-gnu": {
-      "version": "0.160.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-0.160.0.tgz",
-      "integrity": "sha512-h/tr4lWGdRXs4rUktl84Z0CprQhdDlxN4D82/cCcoKr0Kb4TEIJriXZVqHPznp12/uBWcV+BiihUBPbeyZm1KQ==",
+      "version": "0.161.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-0.161.0.tgz",
+      "integrity": "sha512-jNXHd8V/QR/bDRIxuR4R/9Ivvk6sIy2lKmxAt4Ieilye2bXtaBqoOCME2BVFB+TwliMb9vMXM5F9Vt8z9l6DAg==",
       "cpu": [
         "ppc64"
       ],
@@ -3036,9 +3006,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-linux-riscv64-gnu": {
-      "version": "0.160.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-riscv64-gnu/-/binding-linux-riscv64-gnu-0.160.0.tgz",
-      "integrity": "sha512-bA/Ba24KZYxorIUBHF2NbXM0OVY24xowGu4L0YBzpXhivt+ks1z8BT/c+BYGSfdFFqWrfNkC5TJjQGWdRkUHWQ==",
+      "version": "0.161.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-riscv64-gnu/-/binding-linux-riscv64-gnu-0.161.0.tgz",
+      "integrity": "sha512-DrOazxIhCet2iIhQRtbZbT2qlVb/uVNf77IDWbArqW0qtudtz0tGMPPMyUD7UUmxChl8H9Mg9tSqJfM1Li2PeA==",
       "cpu": [
         "riscv64"
       ],
@@ -3056,9 +3026,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-linux-riscv64-musl": {
-      "version": "0.160.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-riscv64-musl/-/binding-linux-riscv64-musl-0.160.0.tgz",
-      "integrity": "sha512-1uI9RghjO7/JQzkL9M/EDnG0Egy5z4v3k5TCUbPESZVUawHEmC52MMnCLe7f2CjMtiLjsm879CnO2HkRtsECNA==",
+      "version": "0.161.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-riscv64-musl/-/binding-linux-riscv64-musl-0.161.0.tgz",
+      "integrity": "sha512-HTjh2FpM6qOp+4kYfsxeU76idnLy4ReVR07mBfOH1usyWm8fk7vf8mZA/Qawd88lu3VFmoiHof+t6mAgSFBAvg==",
       "cpu": [
         "riscv64"
       ],
@@ -3076,9 +3046,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-linux-s390x-gnu": {
-      "version": "0.160.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-0.160.0.tgz",
-      "integrity": "sha512-1gaVKLXjT+UML8w8ypK93KUJurvUUmegqgQ/7qijDNpGCuogmTOIu0KgsYqL2hH//amY3AtfQhTTMlw9l363wA==",
+      "version": "0.161.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-0.161.0.tgz",
+      "integrity": "sha512-pmj+3FQhHMRhdJcgdkeOqZ1Gj9B2WqvWuPvESj2qfJSEnLbTcJ/hyq3/WWJvEyGe7tf/Jn8R+etrsrxEhg9a+g==",
       "cpu": [
         "s390x"
       ],
@@ -3096,9 +3066,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-linux-x64-gnu": {
-      "version": "0.160.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-x64-gnu/-/binding-linux-x64-gnu-0.160.0.tgz",
-      "integrity": "sha512-v44/JCrzpIof2jAJwF9W1j9l7mZKEaKihd8vBECBaNyIPcOiO4dtkeGX51MxnGmrJbsltdvTJb60VXLyMyAD2w==",
+      "version": "0.161.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-x64-gnu/-/binding-linux-x64-gnu-0.161.0.tgz",
+      "integrity": "sha512-ON0kPWLOJx9eS9439MjARiYqiI8GsbqV6QMYpNZiFy/Qbv8C6ZOksI5FIQNBT9tkd/29bk12HlqGaAPNwN8Vgg==",
       "cpu": [
         "x64"
       ],
@@ -3116,9 +3086,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-linux-x64-musl": {
-      "version": "0.160.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-x64-musl/-/binding-linux-x64-musl-0.160.0.tgz",
-      "integrity": "sha512-NOT9x+x27Aitn+z6PggidaeHiKOpbglRXwzcHg+3VqbMT7nv/C3fnXKeVESy4o0u3Yb3mEocwPrtzlT5O53JSA==",
+      "version": "0.161.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-linux-x64-musl/-/binding-linux-x64-musl-0.161.0.tgz",
+      "integrity": "sha512-dD+mCEBAeD9CledlhuO1Sbrh7l/0CAt/qH+ZMZY7ASTV/K7wkuUm+U5bRmiZcV3VqRD51uDkDvI7BVdims7EqQ==",
       "cpu": [
         "x64"
       ],
@@ -3136,9 +3106,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-openharmony-arm64": {
-      "version": "0.160.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-openharmony-arm64/-/binding-openharmony-arm64-0.160.0.tgz",
-      "integrity": "sha512-kXFdUqEkbB1E66dfqu7sk65w0CaDVp+uPeJ4eOacxBuVgKk/poy+b8/XpFfV443UNB8LUUvzgTzyWLxDQte2Dw==",
+      "version": "0.161.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-openharmony-arm64/-/binding-openharmony-arm64-0.161.0.tgz",
+      "integrity": "sha512-kvDtrs7WonODzo+/RGHlUoB6RjZqiyz0NiVvMKAD1uAKwiIt6cViCoyWpGSG8yeroiP+j9CUqplGxeEPasayZg==",
       "cpu": [
         "arm64"
       ],
@@ -3153,9 +3123,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-win32-arm64-msvc": {
-      "version": "0.160.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-0.160.0.tgz",
-      "integrity": "sha512-tzYHz6BOwmKCY2c8txeV06CkMzwEVQhFwug8OR75q2UVRMfksf9yD5UBjAeauPEiFhzNogg1RRyk8UZ0bjMXvg==",
+      "version": "0.161.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-0.161.0.tgz",
+      "integrity": "sha512-FVsENeErPX95cc/zZ//iOIOlUO7EjlrmhZBUTaYo5vDTI10zuuSXelcFwCHv9FHpRoQ94yDp73NQo02Uc6m8rg==",
       "cpu": [
         "arm64"
       ],
@@ -3170,9 +3140,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-win32-ia32-msvc": {
-      "version": "0.160.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-win32-ia32-msvc/-/binding-win32-ia32-msvc-0.160.0.tgz",
-      "integrity": "sha512-vyYZ4gcWUPuPANDj66eBnZ7+CFzUU0pzX28a5armxejWxM7onM3awHkM4PB/al8eEZ3MH8l0AprX/1jXrfGh7Q==",
+      "version": "0.161.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-win32-ia32-msvc/-/binding-win32-ia32-msvc-0.161.0.tgz",
+      "integrity": "sha512-45YlP50q9WxwIX24S+NYeeNCI+QSZ+Yj86xzYAKMFmeq4vLMp/jCGY/G3mOvCiAr+U4r38DB31bn86OCH7Xa1g==",
       "cpu": [
         "ia32"
       ],
@@ -3187,9 +3157,9 @@
       }
     },
     "node_modules/@oxc-parser/binding-win32-x64-msvc": {
-      "version": "0.160.0",
-      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-win32-x64-msvc/-/binding-win32-x64-msvc-0.160.0.tgz",
-      "integrity": "sha512-KvENUAjmLfLBJBTF9yQ2wb5/DH41+FPM45oM7NMTgW0R3kN49NUj314SaDqqqkba+4cNTBt8NA2Ux5dekZB68w==",
+      "version": "0.161.0",
+      "resolved": "https://registry.npmjs.org/@oxc-parser/binding-win32-x64-msvc/-/binding-win32-x64-msvc-0.161.0.tgz",
+      "integrity": "sha512-XbGwtNTFWtTn6s5O+PQgDlht4JSfcdb35LVI4Dx5qug92C1r9KcFd/gy1/w9Z3w/+UyGp8Fnl8Y5dYLNHrtGTQ==",
       "cpu": [
         "x64"
       ],
@@ -3204,9 +3174,9 @@
       }
     },
     "node_modules/@oxc-project/types": {
-      "version": "0.160.0",
-      "resolved": "https://registry.npmjs.org/@oxc-project/types/-/types-0.160.0.tgz",
-      "integrity": "sha512-gw4k9syEmnckbOgw2A2FU1TBDdX9hfwV9jEn/uio65pguPzwWiXQS3OIJDMEhv9m06tj9XiEe6RoD0YA+LgreA==",
+      "version": "0.161.0",
+      "resolved": "https://registry.npmjs.org/@oxc-project/types/-/types-0.161.0.tgz",
+      "integrity": "sha512-9vJdwWhmlmA/bqykS4fdREI7aDvCjoYucXAB8ARsIZWFLx/1NeNXhTPgQab6ZuDp99exJXBlY1mY/oJf7rXYqg==",
       "dev": true,
       "license": "MIT",
       "funding": {
@@ -3214,9 +3184,9 @@
       }
     },
     "node_modules/@oxc-resolver/binding-android-arm-eabi": {
-      "version": "11.24.2",
-      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-android-arm-eabi/-/binding-android-arm-eabi-11.24.2.tgz",
-      "integrity": "sha512-y09e0L0SRI2OA2tUIrjBgoV3eH5hvUKXNkJqXmNo5V2WxIjyC7I7aJfRLMEVpA8yi95f90gFDvO0VMgrDw+vwA==",
+      "version": "11.25.0",
+      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-android-arm-eabi/-/binding-android-arm-eabi-11.25.0.tgz",
+      "integrity": "sha512-NjOpdsT7Wic2LA/TJC6MNVjeJ5CHMLs/NMczMfG8FGtaOcWQmQTdJnPD7NIa5KoO9dpGXC5lvDzOmEnPHtDqNQ==",
       "cpu": [
         "arm"
       ],
@@ -3228,9 +3198,9 @@
       ]
     },
     "node_modules/@oxc-resolver/binding-android-arm64": {
-      "version": "11.24.2",
-      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-android-arm64/-/binding-android-arm64-11.24.2.tgz",
-      "integrity": "sha512-cl4icWaZFnLdg8m6qtnh5rBMuGbxc/ptStFHLeCNwr+2cZjkjNwQu/jYRS0CHlnPecOJMpuS5M6/BH+0J/YkEg==",
+      "version": "11.25.0",
+      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-android-arm64/-/binding-android-arm64-11.25.0.tgz",
+      "integrity": "sha512-D0X5o69tvOzmLDQ1kPUDveDNLhxg2NlEOdG3qCo1B8NMAR9ywSpsqKTdOj9MWX8lcNIhlPx6dC0UOJWloF7W6w==",
       "cpu": [
         "arm64"
       ],
@@ -3242,9 +3212,9 @@
       ]
     },
     "node_modules/@oxc-resolver/binding-darwin-arm64": {
-      "version": "11.24.2",
-      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-darwin-arm64/-/binding-darwin-arm64-11.24.2.tgz",
-      "integrity": "sha512-At29QEMF6HajbQvgY8K6OXnHD1x9rad74xBEfmCB6ZqCGsdq75aK7tOYcTbOanMy8qdIBrfL3SMr3p/lfSlb9w==",
+      "version": "11.25.0",
+      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-darwin-arm64/-/binding-darwin-arm64-11.25.0.tgz",
+      "integrity": "sha512-el9PtPI0H0lhTjXl28XuEJFtXA3ZuJw6NOmUYb4+dvz1jsF7L4zBtrQYHxdx9GyIenYskbnHFZQrlE6InJoVUA==",
       "cpu": [
         "arm64"
       ],
@@ -3256,9 +3226,9 @@
       ]
     },
     "node_modules/@oxc-resolver/binding-darwin-x64": {
-      "version": "11.24.2",
-      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-darwin-x64/-/binding-darwin-x64-11.24.2.tgz",
-      "integrity": "sha512-A5Kqr1EUj4oIL5CF4WRssq/o5P0Y11cwoFouMRmQ7YnC/A8V93nv1nb7aSU8HwcgmXropjLNkVTl4MN87cu28Q==",
+      "version": "11.25.0",
+      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-darwin-x64/-/binding-darwin-x64-11.25.0.tgz",
+      "integrity": "sha512-j/zVAieLhQxFE7PPQA6T8uYE/87b9TjJbVyrZgcDqGmml8MuUfhgY7XdEb66R7OJncef5fOhbnYWQfvkrtiRNQ==",
       "cpu": [
         "x64"
       ],
@@ -3270,9 +3240,9 @@
       ]
     },
     "node_modules/@oxc-resolver/binding-freebsd-x64": {
-      "version": "11.24.2",
-      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-freebsd-x64/-/binding-freebsd-x64-11.24.2.tgz",
-      "integrity": "sha512-R5xkRBRRz7ceH/P5Jrc6G7FmdUdgpLYyESFAUDVTNQ9K0sGPxcp4ljiwEwEqsvNcQ4sYbMRrWcHHBCu7ksAJVw==",
+      "version": "11.25.0",
+      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-freebsd-x64/-/binding-freebsd-x64-11.25.0.tgz",
+      "integrity": "sha512-C0KGcJNADgfGOuppaEl1URxarTRiv1yraXQ0A6REnHSOY+DjCM+RiVn2jb2iZWZiMS6Md8Qcc+7befo67qezDg==",
       "cpu": [
         "x64"
       ],
@@ -3284,9 +3254,9 @@
       ]
     },
     "node_modules/@oxc-resolver/binding-linux-arm-gnueabihf": {
-      "version": "11.24.2",
-      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-11.24.2.tgz",
-      "integrity": "sha512-k/RuYL4L/R58IBn3wT5ma3Wh4k62bp1eYCFRWCmMsasUOqL+H6sW0VGFadEzKWXFFlz+2uIMoeMk9ySSZJHgbg==",
+      "version": "11.25.0",
+      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-11.25.0.tgz",
+      "integrity": "sha512-BpFFQbiR/E7m06WR9EYxnXuDUHp0CO14xvCyZwFJ0/TG31s6aQGjlM+bc8F0tJuok06Nj278pHlS905s8ux8vQ==",
       "cpu": [
         "arm"
       ],
@@ -3298,9 +3268,9 @@
       ]
     },
     "node_modules/@oxc-resolver/binding-linux-arm-musleabihf": {
-      "version": "11.24.2",
-      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-linux-arm-musleabihf/-/binding-linux-arm-musleabihf-11.24.2.tgz",
-      "integrity": "sha512-bnHAak3ujYfH5pKk4NieFNbvYvernfoQDgwLddbZ3OtMYrem87/qjlA+u+aKG0oZcqSLGCful/6/CEA+aeAgaA==",
+      "version": "11.25.0",
+      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-linux-arm-musleabihf/-/binding-linux-arm-musleabihf-11.25.0.tgz",
+      "integrity": "sha512-Z0LIWn9P1zu1LkFSN+KClu4bB+xihSOYZ+Ps1e+KwDnoSrZ/vd9qzsdsDcITS33Q9gtcLLZutLmotzyMbTaB8w==",
       "cpu": [
         "arm"
       ],
@@ -3312,9 +3282,9 @@
       ]
     },
     "node_modules/@oxc-resolver/binding-linux-arm64-gnu": {
-      "version": "11.24.2",
-      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-11.24.2.tgz",
-      "integrity": "sha512-vDT3KHgzYp47gmtNOqL2VNhCyl5Zv643eyxm//A68J8DeUGXrvD1pZFiaT4jSfe+RInfnn1R2yVHye4enx6RnA==",
+      "version": "11.25.0",
+      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-11.25.0.tgz",
+      "integrity": "sha512-jPL2643RaDlWt4qpcG136Hv98b7CEyJsgndqDuRtnAIEYd+de8vgNBaCkrJUQ97ogHk/ABfqmRkn02W6eOYiyQ==",
       "cpu": [
         "arm64"
       ],
@@ -3329,9 +3299,9 @@
       ]
     },
     "node_modules/@oxc-resolver/binding-linux-arm64-musl": {
-      "version": "11.24.2",
-      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-linux-arm64-musl/-/binding-linux-arm64-musl-11.24.2.tgz",
-      "integrity": "sha512-+kMlQvbzfyEYtu5FcjE4p+ttBLpKW4d/AsAsuE69BxV6V4twZJeIQZFfD8gh/wqglY0MkPSezWXQH0jBV13MUw==",
+      "version": "11.25.0",
+      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-linux-arm64-musl/-/binding-linux-arm64-musl-11.25.0.tgz",
+      "integrity": "sha512-9ddappYw3+bQUFvjyyf3x1wHChIx8/fr8fkTe0MxRJSLkeIaV2iwvyfhwVmULttAKe5B0bZwTDCbE8pOydMVLg==",
       "cpu": [
         "arm64"
       ],
@@ -3346,9 +3316,9 @@
       ]
     },
     "node_modules/@oxc-resolver/binding-linux-ppc64-gnu": {
-      "version": "11.24.2",
-      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-11.24.2.tgz",
-      "integrity": "sha512-shjfMhmZ3gq9fv/w7bi3PnZlgOPG+2QAOFf0BJF0EgBSIGZ6PMLN2zbGEblTUYB/NKVDRyYhE2ff3dJ1QqNPkA==",
+      "version": "11.25.0",
+      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-11.25.0.tgz",
+      "integrity": "sha512-RJ+Pgx6ZinIM0GR3WuYpp0W0uOcJceLEl98ByU+BFur4ADzThYhdE3LWFJB9U8GAFWVoIRF6DALScbu+DCEsXQ==",
       "cpu": [
         "ppc64"
       ],
@@ -3363,9 +3333,9 @@
       ]
     },
     "node_modules/@oxc-resolver/binding-linux-riscv64-gnu": {
-      "version": "11.24.2",
-      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-linux-riscv64-gnu/-/binding-linux-riscv64-gnu-11.24.2.tgz",
-      "integrity": "sha512-zGelwFR5oRo+b69k8Lrzun86DyUHzfKN6cnjbR9l7Z7NIRznOE/2ZvPa1IUKqAL2PzAXOdwkfVqNvO1H2RlpAw==",
+      "version": "11.25.0",
+      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-linux-riscv64-gnu/-/binding-linux-riscv64-gnu-11.25.0.tgz",
+      "integrity": "sha512-7jthC/hWkhEM+yC8Jp9XXYv/2eShiCJJ9ARW0YRqwU6mNWPcIExAderYczkglEjdTitgfzEshXtDCoCya5XlQQ==",
       "cpu": [
         "riscv64"
       ],
@@ -3380,9 +3350,9 @@
       ]
     },
     "node_modules/@oxc-resolver/binding-linux-riscv64-musl": {
-      "version": "11.24.2",
-      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-linux-riscv64-musl/-/binding-linux-riscv64-musl-11.24.2.tgz",
-      "integrity": "sha512-qxZ1SWCXJY0eyhAlP6Lmo9F2Nrtx7EkYj9oCgL8apDPCwXwCEDA2U697bbT81JIc2IrVjxO4KX6WU2N+oN9Z4w==",
+      "version": "11.25.0",
+      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-linux-riscv64-musl/-/binding-linux-riscv64-musl-11.25.0.tgz",
+      "integrity": "sha512-TZMxca5OWAwezhgQKWakEIhW9tkbuCP5bM5wr4ci/Gbosl5OHZPemKmsFi7yX4yW+JSHBmnqh+VfMLt1nS60rw==",
       "cpu": [
         "riscv64"
       ],
@@ -3397,9 +3367,9 @@
       ]
     },
     "node_modules/@oxc-resolver/binding-linux-s390x-gnu": {
-      "version": "11.24.2",
-      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-11.24.2.tgz",
-      "integrity": "sha512-sGCecF3cx2DFlH4t/z7ApnOnXqN48p5p5mlHDEnHTAukQa2P+qMVE4CwyWE9W+q/m3QJ7kKfGrIjax31f44oFQ==",
+      "version": "11.25.0",
+      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-11.25.0.tgz",
+      "integrity": "sha512-pPBxx8K9hpZA3oKGcju3ak+jIInGnXD/L2EGDNtoC6UiKeeRz8utJWoAP8EeiKoEsNMgLz7cEd4yp5SHA3Yn7w==",
       "cpu": [
         "s390x"
       ],
@@ -3414,9 +3384,9 @@
       ]
     },
     "node_modules/@oxc-resolver/binding-linux-x64-gnu": {
-      "version": "11.24.2",
-      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-linux-x64-gnu/-/binding-linux-x64-gnu-11.24.2.tgz",
-      "integrity": "sha512-k/VlMMcSzMlahb3/fENM4rTlsJ0s3fFROA0KXPBmKggqmTSaE383sl8F3KCOXPLmVsYfW6hCitMhXCEtNeZxxg==",
+      "version": "11.25.0",
+      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-linux-x64-gnu/-/binding-linux-x64-gnu-11.25.0.tgz",
+      "integrity": "sha512-2l8Wp53AJMwC4H3ogN/L7yLqqiBJHoax5aZ6t/E4LVShXamuo9l6z8lDTRiR3OBnfgVARP9+GWTgOFAF3TaFGg==",
       "cpu": [
         "x64"
       ],
@@ -3431,9 +3401,9 @@
       ]
     },
     "node_modules/@oxc-resolver/binding-linux-x64-musl": {
-      "version": "11.24.2",
-      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-linux-x64-musl/-/binding-linux-x64-musl-11.24.2.tgz",
-      "integrity": "sha512-8hbnZyNi97b/8wapYaIF9+t9GmZKBW2vunaOc3h9HGJptH7b7XpvZqOTBSm/MpTjr7H497BlgOaSfLUdhmy2bw==",
+      "version": "11.25.0",
+      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-linux-x64-musl/-/binding-linux-x64-musl-11.25.0.tgz",
+      "integrity": "sha512-Ha2tO9HomMSUiq/aJtbnrJt+9hpaT3fP7J33wrCkmqGQBYWLv+2TdT5Z6M29uAmfndaH7QDkZ4pJprVBxr+vng==",
       "cpu": [
         "x64"
       ],
@@ -3448,9 +3418,9 @@
       ]
     },
     "node_modules/@oxc-resolver/binding-openharmony-arm64": {
-      "version": "11.24.2",
-      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-openharmony-arm64/-/binding-openharmony-arm64-11.24.2.tgz",
-      "integrity": "sha512-MvyGik3a6pVgZ0t/kWlbmFxFLmXQJwgLsY2eYFHLpy0wGwRbfzeIGgDwQ3kXqE30z+kSXennRkCrT7TUvkptNg==",
+      "version": "11.25.0",
+      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-openharmony-arm64/-/binding-openharmony-arm64-11.25.0.tgz",
+      "integrity": "sha512-rgtWQHS+x0Y3Asgfz5PSVpHLiVkwFolP8/KuU2u7jSO48GllO+AtMsUxdF2SRUbYD5NdO2CwXRQafuI/88Z44Q==",
       "cpu": [
         "arm64"
       ],
@@ -3462,9 +3432,9 @@
       ]
     },
     "node_modules/@oxc-resolver/binding-wasm32-wasi": {
-      "version": "11.24.2",
-      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-wasm32-wasi/-/binding-wasm32-wasi-11.24.2.tgz",
-      "integrity": "sha512-vHcssMPwO08RTvj/c0iOBz90attxyG3wQJ0dTcyEQK43LRpcdLWZlV5feBhv6Isn6ahbQIzHbCgfa81+RiML0Q==",
+      "version": "11.25.0",
+      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-wasm32-wasi/-/binding-wasm32-wasi-11.25.0.tgz",
+      "integrity": "sha512-m+Z3MMP8cyaloi8URLrrBkpMTtHvFUblReW5138Te398Ivm39OyKLpdz/jFJr4K6IvN9aS4S9zbU3oz8HuTUCg==",
       "cpu": [
         "wasm32"
       ],
@@ -3472,18 +3442,18 @@
       "license": "MIT",
       "optional": true,
       "dependencies": {
-        "@emnapi/core": "1.11.2",
-        "@emnapi/runtime": "1.11.2",
-        "@napi-rs/wasm-runtime": "^1.1.6"
+        "@emnapi/core": "2.0.0-beta.3",
+        "@emnapi/runtime": "2.0.0-beta.3",
+        "@napi-rs/wasm-runtime": "~1.2.7"
       },
       "engines": {
-        "node": ">=14.0.0"
+        "node": "^20.19.0 || ^22.13.0 || >=23.5.0"
       }
     },
     "node_modules/@oxc-resolver/binding-win32-arm64-msvc": {
-      "version": "11.24.2",
-      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-11.24.2.tgz",
-      "integrity": "sha512-uokJqro2iBqkFvJdKQLP7d8/BUmFwESQFVmIJUQKj1Xn1a/LysJoe1vmeECLF5b3jsV8CAL5sEMJXX6SdK9Nhg==",
+      "version": "11.25.0",
+      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-11.25.0.tgz",
+      "integrity": "sha512-87iso5O2IJT4K46nlRT0OY5wA5ZWD+cwrni8fk1s/RsmAqj2miWLDTY83fTC4NiKrauDbLpt/kllFvfyXOiI3Q==",
       "cpu": [
         "arm64"
       ],
@@ -3495,9 +3465,9 @@
       ]
     },
     "node_modules/@oxc-resolver/binding-win32-x64-msvc": {
-      "version": "11.24.2",
-      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-win32-x64-msvc/-/binding-win32-x64-msvc-11.24.2.tgz",
-      "integrity": "sha512-UqGPmo56KDfLlfXFAFIrNflHT8tFxWGEivWg3Zeyp4Uy2NlKN1FGPr6/BxcLGG3+kZ6Wp14g5Uj+n71boqZfiw==",
+      "version": "11.25.0",
+      "resolved": "https://registry.npmjs.org/@oxc-resolver/binding-win32-x64-msvc/-/binding-win32-x64-msvc-11.25.0.tgz",
+      "integrity": "sha512-vukJUQ2tuOM1ehXru42gOYFfDkX7/1SN7sPKs4CoBQILWH65mXIS3c3UQCmnWv/xdjQuIpyGFgREsPQIzQow2A==",
       "cpu": [
         "x64"
       ],
@@ -3671,12 +3641,6 @@
         "@types/estree": "*"
       }
     },
-    "node_modules/@types/esrecurse": {
-      "version": "4.3.1",
-      "resolved": "https://registry.npmjs.org/@types/esrecurse/-/esrecurse-4.3.1.tgz",
-      "integrity": "sha512-xJBAbDifo5hpffDBuHl0Y8ywswbiAp/Wi7Y/GtAgSlZyIABppyurxVueOPE8LUQOxdlgi6Zqce7uoEpqNTeiUw==",
-      "license": "MIT"
-    },
     "node_modules/@types/estree": {
       "version": "1.0.11",
       "resolved": "https://registry.npmjs.org/@types/estree/-/estree-1.0.11.tgz",
@@ -3728,9 +3692,9 @@
       "license": "MIT"
     },
     "node_modules/@types/node": {
-      "version": "22.20.7",
-      "resolved": "https://registry.npmjs.org/@types/node/-/node-22.20.7.tgz",
-      "integrity": "sha512-F/Mcc4pD3YwXQCG50hb8BjB5RmrOere6hge7n2XHf0V8tpkZOVEjwYv9Ql7n0MpMn8Bv7+q12P9w6UHsBm0Sfw==",
+      "version": "22.20.8",
+      "resolved": "https://registry.npmjs.org/@types/node/-/node-22.20.8.tgz",
+      "integrity": "sha512-HIbu2jGjtyPQptTmB/D/rtGXwdz5ZRxQ9AkMJCT/t7jNNg/+91X+pOBGV9/PC1Qt78QXrnptUfkssoDQyWgsAA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -3787,16 +3751,16 @@
       }
     },
     "node_modules/@typescript-eslint/parser": {
-      "version": "8.74.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/parser/-/parser-8.74.0.tgz",
-      "integrity": "sha512-ecr8AYdig7avVkxaHdQvxHnIJ/mOyliO4Gv/uWF8q69vBew/z3sexqBwHUZX5Vql+Ns0w4sH6gBLkICGbOvJkA==",
+      "version": "8.75.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/parser/-/parser-8.75.0.tgz",
+      "integrity": "sha512-mhMAw99nJSrdPR+UWSy7UDvBGpfMGE9hPujCEY1vmYKj4QHos5numYOkRn+5qRmHyKX5LVjBtHVNZZNU+rmHJQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/scope-manager": "8.74.0",
-        "@typescript-eslint/types": "8.74.0",
-        "@typescript-eslint/typescript-estree": "8.74.0",
-        "@typescript-eslint/visitor-keys": "8.74.0",
+        "@typescript-eslint/scope-manager": "8.75.0",
+        "@typescript-eslint/types": "8.75.0",
+        "@typescript-eslint/typescript-estree": "8.75.0",
+        "@typescript-eslint/visitor-keys": "8.75.0",
         "debug": "^4.4.3"
       },
       "engines": {
@@ -3812,14 +3776,14 @@
       }
     },
     "node_modules/@typescript-eslint/project-service": {
-      "version": "8.74.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/project-service/-/project-service-8.74.0.tgz",
-      "integrity": "sha512-z/mymuE+JlEeSFIv3Mo70EvgG1Zz74Hl0IDfExfXutARAP834bt+MppTD7mVAwmZO0GdxdOAi0jbTam749eH6g==",
+      "version": "8.75.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/project-service/-/project-service-8.75.0.tgz",
+      "integrity": "sha512-3D9zcinMobQCS9X/hdSJORXEgdzG57172peZak1I3bJiHQaZqBFyhDWdf+oUUcnOtytrL/vCZGUqGF40QsfEIQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/tsconfig-utils": "^8.74.0",
-        "@typescript-eslint/types": "^8.74.0",
+        "@typescript-eslint/tsconfig-utils": "^8.75.0",
+        "@typescript-eslint/types": "^8.75.0",
         "debug": "^4.4.3"
       },
       "engines": {
@@ -3834,14 +3798,14 @@
       }
     },
     "node_modules/@typescript-eslint/scope-manager": {
-      "version": "8.74.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/scope-manager/-/scope-manager-8.74.0.tgz",
-      "integrity": "sha512-kpOdpu4CpWN5U38ox3f727DwWRBtUAVhyUJtqTBYe5gf2wYoxac7PgKP14txrxN7ICVtcjlLdzjqfRgpSnDKvQ==",
+      "version": "8.75.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/scope-manager/-/scope-manager-8.75.0.tgz",
+      "integrity": "sha512-c3F79eSLeoPUA1fHaazW9yaGGWms685tI776J97YYaQhcf+k5FggeOeQdc8TAkXixsSOMSbwFkCzCG21Dc/xeg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/types": "8.74.0",
-        "@typescript-eslint/visitor-keys": "8.74.0"
+        "@typescript-eslint/types": "8.75.0",
+        "@typescript-eslint/visitor-keys": "8.75.0"
       },
       "engines": {
         "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
@@ -3852,9 +3816,9 @@
       }
     },
     "node_modules/@typescript-eslint/tsconfig-utils": {
-      "version": "8.74.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/tsconfig-utils/-/tsconfig-utils-8.74.0.tgz",
-      "integrity": "sha512-p07wAuaS6BjCYgOSXKJi4YhvTnAf7fiG37e9THcpnYaQEt2QiTTYZWKwUFNgeRiywiMudazhzgddAirZ0GgHtQ==",
+      "version": "8.75.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/tsconfig-utils/-/tsconfig-utils-8.75.0.tgz",
+      "integrity": "sha512-e5qNxB9FM2WS11K68FG6wG8IOqu7chP+UF8a9iRE3qqUCn3xyJfTYtwV9UGkkjeYnIfRRhEKgAKLUuEJw/Wb5A==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -3869,9 +3833,9 @@
       }
     },
     "node_modules/@typescript-eslint/types": {
-      "version": "8.74.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/types/-/types-8.74.0.tgz",
-      "integrity": "sha512-MpnMrJCVNpP1iVL8NiHkQZgQqIMBH5ewDGUPBh1pqQXwFtMFjsl1M03QcYPXmv6stCKEiF0PN7CGbU1ZbXFzEA==",
+      "version": "8.75.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/types/-/types-8.75.0.tgz",
+      "integrity": "sha512-bDZr54iF5Mv8+sgb4bMmR/mnEDW2MC8Ge0ZtCTWyHNOtNgYWrV4QzJsw6/pTXmpduX6TSKKExuX/ylh4rFIePg==",
       "license": "MIT",
       "engines": {
         "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
@@ -3882,16 +3846,16 @@
       }
     },
     "node_modules/@typescript-eslint/typescript-estree": {
-      "version": "8.74.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/typescript-estree/-/typescript-estree-8.74.0.tgz",
-      "integrity": "sha512-wL348k6l92DNG+kPP5rVpKwNBoz7a3xRZy3TPKc1uymQttd7u7gcMv3eENmcuh4CjC4mO3FTM0DYstFXMyDLuw==",
+      "version": "8.75.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/typescript-estree/-/typescript-estree-8.75.0.tgz",
+      "integrity": "sha512-/YV664D7yeU8cQDrEFZTBJQYJVHcCBS1KF5SvpxBdrLlSxC1Y/UYFZ63sg5EvsKa4ttmyVtWJ6esDn0oiShwiw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/project-service": "8.74.0",
-        "@typescript-eslint/tsconfig-utils": "8.74.0",
-        "@typescript-eslint/types": "8.74.0",
-        "@typescript-eslint/visitor-keys": "8.74.0",
+        "@typescript-eslint/project-service": "8.75.0",
+        "@typescript-eslint/tsconfig-utils": "8.75.0",
+        "@typescript-eslint/types": "8.75.0",
+        "@typescript-eslint/visitor-keys": "8.75.0",
         "debug": "^4.4.3",
         "minimatch": "^11.0.1",
         "semver": "^7.7.3",
@@ -3916,16 +3880,16 @@
       }
     },
     "node_modules/@typescript-eslint/utils": {
-      "version": "8.74.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/utils/-/utils-8.74.0.tgz",
-      "integrity": "sha512-IpWXPxXXomzxyTcvjhZJexgdvtTR1TooLAPpuxzaGqQ8BHll1lf4Ysp/BTE/l0U5TJ+x1j7B4bEM8pLRrvY+XA==",
+      "version": "8.75.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/utils/-/utils-8.75.0.tgz",
+      "integrity": "sha512-VEYPv7w9qaqhXWmrueSMdKvlMUyPKYzXuIaJNQsns/l/fcS/2mZ3RmL1RyW9fnO3Q+odgu7SF/Qv1idQigaAlQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "@eslint-community/eslint-utils": "^4.9.1",
-        "@typescript-eslint/scope-manager": "8.74.0",
-        "@typescript-eslint/types": "8.74.0",
-        "@typescript-eslint/typescript-estree": "8.74.0"
+        "@typescript-eslint/scope-manager": "8.75.0",
+        "@typescript-eslint/types": "8.75.0",
+        "@typescript-eslint/typescript-estree": "8.75.0"
       },
       "engines": {
         "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
@@ -3940,13 +3904,13 @@
       }
     },
     "node_modules/@typescript-eslint/visitor-keys": {
-      "version": "8.74.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/visitor-keys/-/visitor-keys-8.74.0.tgz",
-      "integrity": "sha512-XSZmOtMUbWCBIM+2BK134FyMFxmll1mW2mPLk/PSwYQYzGIPMgJAqL929U4qXVizLv7Xq5b7r41/o7Ombuwk0g==",
+      "version": "8.75.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/visitor-keys/-/visitor-keys-8.75.0.tgz",
+      "integrity": "sha512-uuz/zMKujKQzgU4k5ehS/H85l1tWgRq6W4Lk2YsQqPeNwM4YuiP1ri/jlhow3UZvGOdbVuphzKLojMml5YTEJQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/types": "8.74.0",
+        "@typescript-eslint/types": "8.75.0",
         "eslint-visitor-keys": "^5.0.0"
       },
       "engines": {
@@ -4179,9 +4143,9 @@
       "license": "ISC"
     },
     "node_modules/acorn": {
-      "version": "8.19.0",
-      "resolved": "https://registry.npmjs.org/acorn/-/acorn-8.19.0.tgz",
-      "integrity": "sha512-oJlA3XiRm7Cyk6qFD2Jn8ak9B7jSy0qy00ADO3+8dpT0LSjFihQYv4C02LFCSYJV3Q37xYwwRy5m+IpIiUzqWw==",
+      "version": "8.19.2",
+      "resolved": "https://registry.npmjs.org/acorn/-/acorn-8.19.2.tgz",
+      "integrity": "sha512-UlXz1bm+5jr58+6wbIbp2doUeFW8j+aQzLQjdP5o3jymYJ4GzQcYgqEKrMXG+4GSaQ3UB6pF6TmtxQwLmLq6gA==",
       "license": "MIT",
       "bin": {
         "acorn": "bin/acorn"
@@ -4653,9 +4617,9 @@
       "license": "MIT"
     },
     "node_modules/baseline-browser-mapping": {
-      "version": "2.11.40",
-      "resolved": "https://registry.npmjs.org/baseline-browser-mapping/-/baseline-browser-mapping-2.11.40.tgz",
-      "integrity": "sha512-WJhaQ3kW5+5BpOduI64ewvykhCyK/IHHG5jCIzivmW2nkYPRowUjs0DbBXY4CAr1LLrN7QEzZGL9727aXH9sJA==",
+      "version": "2.11.44",
+      "resolved": "https://registry.npmjs.org/baseline-browser-mapping/-/baseline-browser-mapping-2.11.44.tgz",
+      "integrity": "sha512-PLpJYAY52EQ4M5wQLvf3P4xUN5YkMKgvSj4blxNwUphH7AqgHzXSscLg1xGVHJp0Q7bWAONvTQ8NjUo3R5ERIw==",
       "license": "Apache-2.0",
       "bin": {
         "baseline-browser-mapping": "dist/cli.cjs"
@@ -4723,9 +4687,9 @@
       "license": "ISC"
     },
     "node_modules/brace-expansion": {
-      "version": "5.1.0",
-      "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-5.1.0.tgz",
-      "integrity": "sha512-aa11Dv491GKnYqxaul3aRJ0szew7yMJMfZPnqD44NjGrZXoj62l41OEDDpdpC4eE2P88vBFfLuSyRhpG91NUvg==",
+      "version": "5.1.4",
+      "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-5.1.4.tgz",
+      "integrity": "sha512-67xbBmHsLUybwUsV3GakzDq/IcaE7bdwqj3BVasf47RkxthHS8jWUTDVydoODGiIUJbsgqDlII9SAIA83YlfHQ==",
       "license": "MIT",
       "dependencies": {
         "balanced-match": "^4.0.2"
@@ -5174,9 +5138,9 @@
       }
     },
     "node_modules/caniuse-lite": {
-      "version": "1.0.30001828",
-      "resolved": "https://registry.npmjs.org/caniuse-lite/-/caniuse-lite-1.0.30001828.tgz",
-      "integrity": "sha512-7MWeT+3DlrpuDybTWHl4Zb1Z80Z1fLLnOXuBjDXebzDVcqnEWUlV8JcbASg8B8BhcW8QT2UiR1KAtzYFIZHZYA==",
+      "version": "1.0.30001833",
+      "resolved": "https://registry.npmjs.org/caniuse-lite/-/caniuse-lite-1.0.30001833.tgz",
+      "integrity": "sha512-XJcnnYFV24XmwtjzSWuL0kXxIzVT7o7V3FQevoF/jfMn4AYLhr3FGXAzUwyS82mXyVW6X9i9rb4SgB/jUPPYFA==",
       "funding": [
         {
           "type": "opencollective",
@@ -5485,16 +5449,6 @@
         "url": "https://paulmillr.com/funding/"
       }
     },
-    "node_modules/chownr": {
-      "version": "3.0.0",
-      "resolved": "https://registry.npmjs.org/chownr/-/chownr-3.0.0.tgz",
-      "integrity": "sha512-+IxzY9BZOQd/XuYPRmrvEVjF/nqj5kgT4kEq7VofrDoM1MxoRjEWkrCC3EtLi59TVawxTAn+orJwFQcrqEN1+g==",
-      "dev": true,
-      "license": "BlueOak-1.0.0",
-      "engines": {
-        "node": ">=18"
-      }
-    },
     "node_modules/chrome-trace-event": {
       "version": "1.0.4",
       "resolved": "https://registry.npmjs.org/chrome-trace-event/-/chrome-trace-event-1.0.4.tgz",
@@ -6020,9 +5974,9 @@
       }
     },
     "node_modules/cross-spawn": {
-      "version": "7.0.6",
-      "resolved": "https://registry.npmjs.org/cross-spawn/-/cross-spawn-7.0.6.tgz",
-      "integrity": "sha512-uV2QOWP2nWzsy2aMp8aRibhi9dlzF5Hgh5SHaB9OiTGEyDTiJJyx0uy51QXdyWbtAHNua4XJzUKca3OzKUd3vA==",
+      "version": "7.1.2",
+      "resolved": "https://registry.npmjs.org/cross-spawn/-/cross-spawn-7.1.2.tgz",
+      "integrity": "sha512-8BPK2r+sKWC8sDinRwLwrFMq2lXTBBwzYYEB9LiCznfMurOi4FOvQflq3XOLGG+HPdMSVpe+k/s96+AtDEOgPg==",
       "license": "MIT",
       "dependencies": {
         "path-key": "^3.1.0",
@@ -6291,18 +6245,18 @@
       }
     },
     "node_modules/debug-logfmt": {
-      "version": "1.4.20",
-      "resolved": "https://registry.npmjs.org/debug-logfmt/-/debug-logfmt-1.4.20.tgz",
-      "integrity": "sha512-Fim4FG1m7Kp1xZQYS5gLozxIFzqns0KpJTTLK5ARyDDoH/2Hnvlw24SAxwXcltbEtK2zPJpw0eyPpC0g9wVV5g==",
+      "version": "1.4.21",
+      "resolved": "https://registry.npmjs.org/debug-logfmt/-/debug-logfmt-1.4.21.tgz",
+      "integrity": "sha512-oGYSIetvESPfoB1YPCuEiIpEJCcERSK3dvxv5wfvoTYlzRKb2abMn1+/eR41p7a3zr5F2Z89fhBHI7YxOOdZVg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "@kikobeats/time-span": "~1.0.5",
         "null-prototype-object": "~1.2.2",
-        "pretty-ms": "~7.0.1"
+        "pretty-ms": "~10.0.0"
       },
       "engines": {
-        "node": ">= 20"
+        "node": ">= 22.12"
       },
       "peerDependencies": {
         "debug": "*"
@@ -6643,9 +6597,9 @@
       }
     },
     "node_modules/electron-to-chromium": {
-      "version": "1.5.495",
-      "resolved": "https://registry.npmjs.org/electron-to-chromium/-/electron-to-chromium-1.5.495.tgz",
-      "integrity": "sha512-dZcmtNbDI5oeT9uP9Z+D7h/H5C1mvBewDTLgZgo9WgyPmqOXSt2cmoCK99evPygUOn9lyXZ4w0Eb8APrkBjqBA==",
+      "version": "1.5.506",
+      "resolved": "https://registry.npmjs.org/electron-to-chromium/-/electron-to-chromium-1.5.506.tgz",
+      "integrity": "sha512-JhFskueBono6E/zOUXtRaCigBZ/jMcHXk5xhm3yIoQxTTSjmtff89uj8JbI7xUxRYuTJ5FhArUlfqF1MkD+wjw==",
       "license": "ISC"
     },
     "node_modules/elliptic": {
@@ -6720,9 +6674,9 @@
       }
     },
     "node_modules/enhanced-resolve": {
-      "version": "5.27.0",
-      "resolved": "https://registry.npmjs.org/enhanced-resolve/-/enhanced-resolve-5.27.0.tgz",
-      "integrity": "sha512-Do6BB2xzlcc/odFg+XEYyneAx4T/WfywO71yw9ePS2tVfRsf7JVR4mUeELadIeHzixkzbG5DpluiEFPi2WGfYQ==",
+      "version": "5.27.2",
+      "resolved": "https://registry.npmjs.org/enhanced-resolve/-/enhanced-resolve-5.27.2.tgz",
+      "integrity": "sha512-Cpp3nuaI7ZdgEsvVP6zzk08uxrfGTSUnDwijv6PZfe8qHjcUYv5X9bJF71WTt5HwOeaeVandf9zACK4jcWroNw==",
       "license": "MIT",
       "dependencies": {
         "graceful-fs": "^4.2.4",
@@ -7080,9 +7034,9 @@
       }
     },
     "node_modules/eslint-plugin-regexp/node_modules/jsdoc-type-pratt-parser": {
-      "version": "9.5.0",
-      "resolved": "https://registry.npmjs.org/jsdoc-type-pratt-parser/-/jsdoc-type-pratt-parser-9.5.0.tgz",
-      "integrity": "sha512-Qu/AuBJocEUhxq187P4Ud7xGBHB+NhtrclSrS7Utkr6uNeeh8BrZ5+Ax/AGe8VXQLGY+4oYgbUp04hY8iGsIWA==",
+      "version": "9.5.1",
+      "resolved": "https://registry.npmjs.org/jsdoc-type-pratt-parser/-/jsdoc-type-pratt-parser-9.5.1.tgz",
+      "integrity": "sha512-kdYJpnvQhLMYvnVVvRjn8SC/o/7bBF3sh6L+ByjLcmc+14XTAZSjJYrIUP8QFcbbhQmwPWzIWTOEHcUoXaiO3A==",
       "license": "MIT",
       "dependencies": {
         "@types/estree": "^1.0.9"
@@ -7230,14 +7184,12 @@
       }
     },
     "node_modules/eslint-scope": {
-      "version": "9.1.2",
-      "resolved": "https://registry.npmjs.org/eslint-scope/-/eslint-scope-9.1.2.tgz",
-      "integrity": "sha512-xS90H51cKw0jltxmvmHy2Iai1LIqrfbw57b79w/J7MfvDfkIkFZ+kj6zC3BjtUwh150HsSSdxXZcsuv72miDFQ==",
+      "version": "9.1.3",
+      "resolved": "https://registry.npmjs.org/eslint-scope/-/eslint-scope-9.1.3.tgz",
+      "integrity": "sha512-2xcpwhZm063GTeitwFjQM9AXfCFCNVJVMbvCmNbFs1H+Q8RTx/VkH3HvfvDmDAvg3xiThSTqZ7XcTMsLsHfitQ==",
       "license": "BSD-2-Clause",
       "dependencies": {
-        "@types/esrecurse": "^4.3.1",
         "@types/estree": "^1.0.8",
-        "esrecurse": "^4.3.0",
         "estraverse": "^5.2.0"
       },
       "engines": {
@@ -7323,18 +7275,6 @@
         "node": ">=0.10"
       }
     },
-    "node_modules/esrecurse": {
-      "version": "4.3.0",
-      "resolved": "https://registry.npmjs.org/esrecurse/-/esrecurse-4.3.0.tgz",
-      "integrity": "sha512-KmfKL3b6G+RXvP8N1vr3Tq1kL/oCFgn2NYXEtqP8/L3pKapUA4G8cFVaoF3SU323CD4XypR/ffioHmkti6/Tag==",
-      "license": "BSD-2-Clause",
-      "dependencies": {
-        "estraverse": "^5.2.0"
-      },
-      "engines": {
-        "node": ">=4.0"
-      }
-    },
     "node_modules/estraverse": {
       "version": "5.3.0",
       "resolved": "https://registry.npmjs.org/estraverse/-/estraverse-5.3.0.tgz",
@@ -7600,9 +7540,9 @@
       }
     },
     "node_modules/fflate": {
-      "version": "0.8.3",
-      "resolved": "https://registry.npmjs.org/fflate/-/fflate-0.8.3.tgz",
-      "integrity": "sha512-tbZNuJrLwGUp3zshBtdy4W+ORxZuIh8a5ilyIEQDC5rY1f3U20JMry0Ll3WBzU58EZKsEuJFXhb5gwv8CsPvgA==",
+      "version": "0.8.4",
+      "resolved": "https://registry.npmjs.org/fflate/-/fflate-0.8.4.tgz",
+      "integrity": "sha512-31zLjOeUJqsPvFbeH42HtJbWsD1yuoqmx8qkBr34rC7FbWbN8R8wdFydoXLcT2zM+LjOdXZxUQ6e7lcub5vuoQ==",
       "dev": true,
       "license": "MIT"
     },
@@ -7641,16 +7581,6 @@
         "flat-cache": "^6.1.23"
       }
     },
-    "node_modules/file-extension": {
-      "version": "4.0.5",
-      "resolved": "https://registry.npmjs.org/file-extension/-/file-extension-4.0.5.tgz",
-      "integrity": "sha512-l0rOL3aKkoi6ea7MNZe6OHgqYYpn48Qfflr8Pe9G9JPPTx5A+sfboK91ZufzIs59/lPqh351l0eb6iKU9J5oGg==",
-      "dev": true,
-      "license": "BSD-2-Clause",
-      "engines": {
-        "node": ">=4"
-      }
-    },
     "node_modules/filelist": {
       "version": "1.0.6",
       "resolved": "https://registry.npmjs.org/filelist/-/filelist-1.0.6.tgz",
@@ -7796,9 +7726,9 @@
       }
     },
     "node_modules/flatted": {
-      "version": "3.4.4",
-      "resolved": "https://registry.npmjs.org/flatted/-/flatted-3.4.4.tgz",
-      "integrity": "sha512-5+ybhBZANEJxaH3X5evAFatUxLfEHSr7n6kYJ+1Qd0mUqr4eu9gIf6GDbWHf8RJijHrjjO8G+la14SlL2SeS1Q==",
+      "version": "3.6.1",
+      "resolved": "https://registry.npmjs.org/flatted/-/flatted-3.6.1.tgz",
+      "integrity": "sha512-y+dSAAo8rcx1/R6Z3XbZkNN2bou7nx+EhemVqSpklBZdLCxJbtCG4WnuGXrDanpFht8umbN0+4BLlf8wtDoLhg==",
       "license": "ISC"
     },
     "node_modules/follow-redirects": {
@@ -7879,9 +7809,9 @@
       }
     },
     "node_modules/form-data": {
-      "version": "4.0.6",
-      "resolved": "https://registry.npmjs.org/form-data/-/form-data-4.0.6.tgz",
-      "integrity": "sha512-vKatAh4SlVfgbv+YtmhiRjhEMJsYpsG1Y2rMQtR+SVSbytsSD1YGzDIcrAJmdFec88u/+VoGmxnl+80gL1tRCQ==",
+      "version": "4.0.7",
+      "resolved": "https://registry.npmjs.org/form-data/-/form-data-4.0.7.tgz",
+      "integrity": "sha512-ih1mhUKO67ZUiadFzRnVmvt++G5h/Cvz2+NBUrxB9ll8z89J3sTnvxRWFXPNttCUE0+XYUnWm8zrBx2xJ89J5g==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -8064,9 +7994,9 @@
       }
     },
     "node_modules/get-tsconfig": {
-      "version": "4.14.3",
-      "resolved": "https://registry.npmjs.org/get-tsconfig/-/get-tsconfig-4.14.3.tgz",
-      "integrity": "sha512-++QEw4DIY7WGoukz+/+A/8dGYPT9l9yIadnmSgZ8Rjr3YVSVDipQSO9CdnJo9ePqFqUUqh+wk9uIaoiAwsiPkA==",
+      "version": "4.14.7",
+      "resolved": "https://registry.npmjs.org/get-tsconfig/-/get-tsconfig-4.14.7.tgz",
+      "integrity": "sha512-uT5DTS9DxGH3MRSl+tqgUAeHHOG9eiJQQS6U3fWoP3W2o3qeo8EZTGXVy97+/0RGZTykasxCr2coaVs/vGsujA==",
       "license": "MIT",
       "dependencies": {
         "resolve-pkg-maps": "^1.0.0"
@@ -8270,6 +8200,19 @@
       "integrity": "sha512-uHJgbwAMwNFf5mLst7IWLNg14x1CkeqglJb/K3doi4dw6q2IvAAmM/Y81kevy83wP+Sst+nutFTYOGg3d1lsxg==",
       "license": "MIT"
     },
+    "node_modules/globster": {
+      "version": "1.0.1",
+      "resolved": "https://registry.npmjs.org/globster/-/globster-1.0.1.tgz",
+      "integrity": "sha512-vQKXkjX2W/gG5tm4ONpQTQe/7kDnij4Zb7M+QD7px80jVo9xZLwep2jz3UuYvY18WrsJkzKPGafp1nvwshe/0w==",
+      "dev": true,
+      "license": "ISC",
+      "dependencies": {
+        "picomatch": "^4.0.7"
+      },
+      "engines": {
+        "node": "^20.19.0 || >=22.12.0"
+      }
+    },
     "node_modules/gopd": {
       "version": "1.2.0",
       "resolved": "https://registry.npmjs.org/gopd/-/gopd-1.2.0.tgz",
@@ -8316,9 +8259,9 @@
       }
     },
     "node_modules/gray-matter/node_modules/js-yaml": {
-      "version": "3.15.2",
-      "resolved": "https://registry.npmjs.org/js-yaml/-/js-yaml-3.15.2.tgz",
-      "integrity": "sha512-6EuL879VkRA+1Cz578mKMiKvjPNEuk6+r1JaFzoSWejZmtf7xWbIyw1e3KkxlkzTIt9Taw6JBhEppG7utc1P+w==",
+      "version": "3.15.3",
+      "resolved": "https://registry.npmjs.org/js-yaml/-/js-yaml-3.15.3.tgz",
+      "integrity": "sha512-QsPdBRWuIiRWy9ig+QjZEKaDTc89F1q8fvfiT2ZKPEm0iZbIxsL3zeivFQY0qyGNIartbFz2UEm8RGgMU5mVBQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -9196,9 +9139,9 @@
       }
     },
     "node_modules/is-uri": {
-      "version": "1.2.14",
-      "resolved": "https://registry.npmjs.org/is-uri/-/is-uri-1.2.14.tgz",
-      "integrity": "sha512-YhTAOlejk4o85c3bPk9ayhr6VLm3e01mp4pBhtYOEXXlkK+Eoj/Nr3x+bqTwZvUI0z0L6TVk0HZViXdxUtsWDQ==",
+      "version": "1.2.15",
+      "resolved": "https://registry.npmjs.org/is-uri/-/is-uri-1.2.15.tgz",
+      "integrity": "sha512-xJE8svGMOgMAkgqcJUKvKo4EIQu86z7b+3GtUEVbouB62awxGMn/vCfXYbOhNgL1bTKn4S0fTm95hoMkMG0oFA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -9401,9 +9344,9 @@
       "license": "MIT"
     },
     "node_modules/js-yaml": {
-      "version": "4.3.2",
-      "resolved": "https://registry.npmjs.org/js-yaml/-/js-yaml-4.3.2.tgz",
-      "integrity": "sha512-SFNOvSJ+Dgf/9An904Yx+CgSlIPCkIpao4qo51lpee25TIRejdH3rhR4EZMGoNx3/TP3O+wzWuiTFl4sqbltzA==",
+      "version": "4.3.3",
+      "resolved": "https://registry.npmjs.org/js-yaml/-/js-yaml-4.3.3.tgz",
+      "integrity": "sha512-Ba8qCsNXxvfnGJyExbqwstn5IFwq8XC2HkzWmJasttDy0B+wDPhZ6CfwcSpSUcgjChic8VBPQG0yumFhofT0rQ==",
       "dev": true,
       "funding": [
         {
@@ -9506,9 +9449,9 @@
       }
     },
     "node_modules/jsdom/node_modules/tough-cookie": {
-      "version": "6.1.0",
-      "resolved": "https://registry.npmjs.org/tough-cookie/-/tough-cookie-6.1.0.tgz",
-      "integrity": "sha512-FTxc8u8Kl2tz0Lat1u8ksvcy8bwHRyEMawwTWybo51JqaC6O7SvfuhAKg+Ld6VqyIe2QRJBzY9HA7y2WyFRT2w==",
+      "version": "6.1.1",
+      "resolved": "https://registry.npmjs.org/tough-cookie/-/tough-cookie-6.1.1.tgz",
+      "integrity": "sha512-rc1lW5ADTz0l5vDXcz/9SU9ud2n5c3eNyDHOaQjf1Qxiu6F4s/DcyCDRsRQ1E2jrgxrS9ig3WhK50nZtuoQ0Dw==",
       "dev": true,
       "license": "BSD-3-Clause",
       "dependencies": {
@@ -9693,9 +9636,9 @@
       }
     },
     "node_modules/knip": {
-      "version": "6.49.0",
-      "resolved": "https://registry.npmjs.org/knip/-/knip-6.49.0.tgz",
-      "integrity": "sha512-8Gf4R0xcJx1NdNKfr6gOGgSVBE1flB+KHPKPybDTKJ/hPtnswxyFE7Zpsk71kBvzAKReezakbe3DbQ0qAT4vzA==",
+      "version": "6.55.0",
+      "resolved": "https://registry.npmjs.org/knip/-/knip-6.55.0.tgz",
+      "integrity": "sha512-in9W70/o85y4Ogy060DARmwvzVkvqfurrVX0yOyOFyMV2qlqVXIAt9GumiG5pIH1WfK5ZjUZllLNQ253N5HxXQ==",
       "dev": true,
       "funding": [
         {
@@ -9710,14 +9653,14 @@
       "license": "ISC",
       "dependencies": {
         "formatly": "^0.12.3",
-        "get-tsconfig": "4.14.3",
+        "get-tsconfig": "4.14.6",
+        "globster": "^1.0.1",
         "jiti": "^2.7.0",
-        "oxc-parser": "^0.160.0",
-        "oxc-resolver": "11.24.2",
+        "oxc-parser": "^0.161.0",
+        "oxc-resolver": "11.25.0",
         "picomatch": "^4.0.7",
         "smol-toml": "^1.9.1",
         "strip-json-comments": "5.0.3",
-        "tinyglobby": "^0.2.17",
         "unbash": "^6.0.5",
         "yaml": "^2.9.1"
       },
@@ -9729,6 +9672,19 @@
         "node": "^20.19.0 || >=22.12.0"
       }
     },
+    "node_modules/knip/node_modules/get-tsconfig": {
+      "version": "4.14.6",
+      "resolved": "https://registry.npmjs.org/get-tsconfig/-/get-tsconfig-4.14.6.tgz",
+      "integrity": "sha512-rAoS+bjL3OtXp9TsB5FQZc3qPh01/82Ymqn1/VQUvtp5f+rKIfxyKLm9ZcT5/lj5j1VAndqJUzMdxjjXe7GC+A==",
+      "dev": true,
+      "license": "MIT",
+      "dependencies": {
+        "resolve-pkg-maps": "^1.0.0"
+      },
+      "funding": {
+        "url": "https://github.com/privatenumber/get-tsconfig?sponsor=1"
+      }
+    },
     "node_modules/knip/node_modules/strip-json-comments": {
       "version": "5.0.3",
       "resolved": "https://registry.npmjs.org/strip-json-comments/-/strip-json-comments-5.0.3.tgz",
@@ -10191,9 +10147,9 @@
       }
     },
     "node_modules/lru-cache": {
-      "version": "11.5.3",
-      "resolved": "https://registry.npmjs.org/lru-cache/-/lru-cache-11.5.3.tgz",
-      "integrity": "sha512-U4N8FgzmWxc8k1VH8Kr6lQg18U7Fjvby6wXHVRX/ZZ7IwWbRMgrRbP0Wrb5q5NVinryp4SQampHKdvtecItxUg==",
+      "version": "11.6.0",
+      "resolved": "https://registry.npmjs.org/lru-cache/-/lru-cache-11.6.0.tgz",
+      "integrity": "sha512-YkzBl7mf6lJnQyG73hQg/cP4ScPVne3glI5MWlBRdHawpugolNHSQE6hQQ98JhSLldiMpC0JC38DUgZsKqXrDQ==",
       "dev": true,
       "license": "BlueOak-1.0.0",
       "engines": {
@@ -10563,13 +10519,13 @@
       }
     },
     "node_modules/metascraper": {
-      "version": "5.58.10",
-      "resolved": "https://registry.npmjs.org/metascraper/-/metascraper-5.58.10.tgz",
-      "integrity": "sha512-suCwS06TnAu2MM4ZuyZ8vtaVUPsF6t0Y55dwHpd0bDqV3mGrOPVFafs1d451kc8JVQTQNDtxVuusaRbMQGBqjQ==",
+      "version": "5.61.1",
+      "resolved": "https://registry.npmjs.org/metascraper/-/metascraper-5.61.1.tgz",
+      "integrity": "sha512-1yJ6eMoyVC9FjQBjfdCIkTSi17kMdmnmrG9r1+HbpxUrv8VvXE4ft8LLgxIzVtIXeBtW3rrjTLi6Gt2cBCv4cQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@metascraper/helpers": "5.58.10",
+        "@metascraper/helpers": "5.61.1",
         "cheerio": "~1.2.0",
         "debug-logfmt": "~1.4.15",
         "whoops": "~5.1.4"
@@ -10579,39 +10535,39 @@
       }
     },
     "node_modules/metascraper-description": {
-      "version": "5.58.10",
-      "resolved": "https://registry.npmjs.org/metascraper-description/-/metascraper-description-5.58.10.tgz",
-      "integrity": "sha512-BoTAT9ciV91mwfeVyPiNeyesL4cWlFCfRQrlKMZNZaF/Ju4BfUUM6Ckd2pwuaM79Rm1YkwvGdQNIdjKOyfk7SA==",
+      "version": "5.61.1",
+      "resolved": "https://registry.npmjs.org/metascraper-description/-/metascraper-description-5.61.1.tgz",
+      "integrity": "sha512-1C9LFj1ega6o7Mw4I+lf6x0gY1A8w3dQzn5ETt5Dg/nDnoJVJ58kjiVe4AwE9NhDzAUI6fhA0Q1oagXgZhCJNw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@metascraper/helpers": "5.58.10"
+        "@metascraper/helpers": "5.61.1"
       },
       "engines": {
         "node": ">= 22"
       }
     },
     "node_modules/metascraper-image": {
-      "version": "5.58.10",
-      "resolved": "https://registry.npmjs.org/metascraper-image/-/metascraper-image-5.58.10.tgz",
-      "integrity": "sha512-vh/djru4/HFDIP7Eb/qtS+a/o8Bw066muXS5YVrwB0www5pNgStgMDiVBPWuRl39VsxKvHErhirTVT5vo1/PeQ==",
+      "version": "5.61.1",
+      "resolved": "https://registry.npmjs.org/metascraper-image/-/metascraper-image-5.61.1.tgz",
+      "integrity": "sha512-kSuITmhIJwWN68KR3LYjRUNrFacfSQkBm1lWKSNg18Y6lMU8w0pf+CFqm4I7ZskgbOO7U2VYhtm+Q6fpaKhyRQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@metascraper/helpers": "5.58.10"
+        "@metascraper/helpers": "5.61.1"
       },
       "engines": {
         "node": ">= 22"
       }
     },
     "node_modules/metascraper-logo": {
-      "version": "5.58.10",
-      "resolved": "https://registry.npmjs.org/metascraper-logo/-/metascraper-logo-5.58.10.tgz",
-      "integrity": "sha512-JSR8ud0ZgjNFbTeEHdVhV5R8pCKRF/T95e3rPta0gvezm985WXxw/2TaXPUJoRJcbYYJOU/NniutoKdaxUXf0A==",
+      "version": "5.61.1",
+      "resolved": "https://registry.npmjs.org/metascraper-logo/-/metascraper-logo-5.61.1.tgz",
+      "integrity": "sha512-93kINVaYY8/1NUN1NR1uYUOwTBXC4u7hjZFITDGxC4QVNpDMEaNyGkTsJ/eWIPZWSdNqkrhzQdFEeUVgyN8T2w==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@metascraper/helpers": "5.58.10",
+        "@metascraper/helpers": "5.61.1",
         "lodash": "~4.18.1"
       },
       "engines": {
@@ -10619,14 +10575,14 @@
       }
     },
     "node_modules/metascraper-logo-favicon": {
-      "version": "5.58.10",
-      "resolved": "https://registry.npmjs.org/metascraper-logo-favicon/-/metascraper-logo-favicon-5.58.10.tgz",
-      "integrity": "sha512-/bJWLvQ4PH/7zDmeYzEK1oH7LFxnxekJeZLdosQIHO0PYo7QpNzXNBnf1uTiW2gvl7hlHfiW9ZdHgiOW3yVqTQ==",
+      "version": "5.61.1",
+      "resolved": "https://registry.npmjs.org/metascraper-logo-favicon/-/metascraper-logo-favicon-5.61.1.tgz",
+      "integrity": "sha512-y/7FbNDdv4/GT/K416uDlcOry2ZwuHb4GtJu6Wseoqy5luSNlwdakFm9kvrc9chEw/e06TSF9GWiLKGXkqL65A==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@keyvhq/memoize": "~2.2.7",
-        "@metascraper/helpers": "5.58.10",
+        "@keyvhq/memoize": "~2.3.0",
+        "@metascraper/helpers": "5.61.1",
         "lodash": "~4.18.1",
         "reachable-url": "~2.1.4"
       },
@@ -10635,13 +10591,13 @@
       }
     },
     "node_modules/metascraper-title": {
-      "version": "5.58.10",
-      "resolved": "https://registry.npmjs.org/metascraper-title/-/metascraper-title-5.58.10.tgz",
-      "integrity": "sha512-3BzIq34wcem/RTl1Ve20EEHu9wJio/EISbjeaKD8JbAEfjHeux/FvGC+FWTCvig9lTH9sOJJGQLU9nn1L3RcBw==",
+      "version": "5.61.1",
+      "resolved": "https://registry.npmjs.org/metascraper-title/-/metascraper-title-5.61.1.tgz",
+      "integrity": "sha512-2cZBitG7hkM0QzIvf125yoZi6YCBti2StBzjCtBazqu7sD/DFn4V4p/zr439lBlUkGpkRJ2wRqFp+XmeY+DBFg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@metascraper/helpers": "5.58.10"
+        "@metascraper/helpers": "5.61.1"
       },
       "engines": {
         "node": ">= 22"
@@ -10819,9 +10775,9 @@
       }
     },
     "node_modules/metascraper/node_modules/undici": {
-      "version": "7.30.2",
-      "resolved": "https://registry.npmjs.org/undici/-/undici-7.30.2.tgz",
-      "integrity": "sha512-mLyPQnHwUxaM/rideoK/+KL8DaAJLRl4aBCfmX444aCSLnIaomqPLtNRe2jdCYcsk5wZzXrDIQC8ZeYNRAYyIA==",
+      "version": "7.30.5",
+      "resolved": "https://registry.npmjs.org/undici/-/undici-7.30.5.tgz",
+      "integrity": "sha512-i3Q7zyqV+qOwVSWUtILr0mXTQt0oUevFobbyCKiQ2MZKgYufbel4+RtdTcfvFt89g0kIaLkTzuYsNZNrUNnwHA==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -11509,9 +11465,9 @@
       "license": "MIT"
     },
     "node_modules/minimatch": {
-      "version": "11.0.9",
-      "resolved": "https://registry.npmjs.org/minimatch/-/minimatch-11.0.9.tgz",
-      "integrity": "sha512-KCFkfyjqerNlSstjlhIGNXIKZGA/6O4V4RlhZ+Dsr621SPPw0mzlypE9D9ZOoPiVefHID+j7/XuMMlqfD/F60Q==",
+      "version": "11.0.13",
+      "resolved": "https://registry.npmjs.org/minimatch/-/minimatch-11.0.13.tgz",
+      "integrity": "sha512-TWcAlkmh2ownNpGJH476QHAIPg4OOf/tp1RsGS6xsvdc9xmrhRvImOZamqTrcW6z22e/DAuMnGwGPS0loIE88w==",
       "license": "BlueOak-1.0.0",
       "dependencies": {
         "@isaacs/nonrecursive-glob-match": "^1.1.0",
@@ -11535,9 +11491,9 @@
       }
     },
     "node_modules/minimizer-webpack-plugin": {
-      "version": "5.14.1",
-      "resolved": "https://registry.npmjs.org/minimizer-webpack-plugin/-/minimizer-webpack-plugin-5.14.1.tgz",
-      "integrity": "sha512-qsfTb5Ao4nre9krFweqj8k5bVU7KxgsP4WkLO/ITTuiJkbitCzYBY+Aum5KTKRhY0wDr8VJ1RILsTCSUtPd1kQ==",
+      "version": "5.16.1",
+      "resolved": "https://registry.npmjs.org/minimizer-webpack-plugin/-/minimizer-webpack-plugin-5.16.1.tgz",
+      "integrity": "sha512-GTAiZx8Bhk8J2chYwvErMUKUvXc1JFs4FVgCAYpI7KJjlM/Eyd2iuLbbtK/wJ2CaP28Bpj3ALMglESW930wE1g==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -11644,9 +11600,9 @@
       "license": "MIT"
     },
     "node_modules/minimizer-webpack-plugin/node_modules/schema-utils": {
-      "version": "4.8.5",
-      "resolved": "https://registry.npmjs.org/schema-utils/-/schema-utils-4.8.5.tgz",
-      "integrity": "sha512-K1RRP7aTUAY2lGXNzPwjMK6AMMzbETdpF3pTPMEnH/RrpmPx6K1X47/gSebrV+1I9pRcgpwZwqpYBlyZAsliiw==",
+      "version": "4.8.7",
+      "resolved": "https://registry.npmjs.org/schema-utils/-/schema-utils-4.8.7.tgz",
+      "integrity": "sha512-TL0+BLZQMYoG5cSl7jn7SnQKYXMZPrffVBvvQHI47awo/mYo708xdEepGvK6LZ+Y1in9lo7EfcrO7R//OQifZQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -11684,19 +11640,6 @@
         "node": ">=16 || 14 >=14.17"
       }
     },
-    "node_modules/minizlib": {
-      "version": "3.1.0",
-      "resolved": "https://registry.npmjs.org/minizlib/-/minizlib-3.1.0.tgz",
-      "integrity": "sha512-KZxYo1BUkWD2TVFLr0MQoM8vUUigWD3LlD83a/75BqC+4qE0Hb1Vo5v1FgcfaNXvfXzr+5EhQ6ing/CaBijTlw==",
-      "dev": true,
-      "license": "MIT",
-      "dependencies": {
-        "minipass": "^7.1.2"
-      },
-      "engines": {
-        "node": ">= 18"
-      }
-    },
     "node_modules/mkdirp": {
       "version": "1.0.4",
       "resolved": "https://registry.npmjs.org/mkdirp/-/mkdirp-1.0.4.tgz",
@@ -11902,9 +11845,9 @@
       }
     },
     "node_modules/node-gyp": {
-      "version": "13.1.0",
-      "resolved": "https://registry.npmjs.org/node-gyp/-/node-gyp-13.1.0.tgz",
-      "integrity": "sha512-FpNzOLFACKG0oRBYbZ5WOeWD1EqRTIWX90MaRIWTO18lVYPx8fqIjrdS3pihjnCkSmgop6zVGkSqg1vXZLksuw==",
+      "version": "13.2.0",
+      "resolved": "https://registry.npmjs.org/node-gyp/-/node-gyp-13.2.0.tgz",
+      "integrity": "sha512-hRNGzgl+ikdZourc5ci/X+xs4bsIi3XspJtdTTpUDWO4k9S5vJAFh/QH6PffFt229Gyl+YlO+U5pGK4ujkY/GA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -11914,7 +11857,7 @@
         "nopt": "^10.0.0",
         "proc-log": "^7.0.0",
         "semver": "^7.3.5",
-        "tar": "^7.5.7",
+        "tar": "^8.0.2",
         "tinyglobby": "^0.2.12",
         "undici": "^8.4.1",
         "which": "^7.0.0"
@@ -12043,9 +11986,9 @@
       }
     },
     "node_modules/node-releases": {
-      "version": "2.0.66",
-      "resolved": "https://registry.npmjs.org/node-releases/-/node-releases-2.0.66.tgz",
-      "integrity": "sha512-uSMWN9/XtWzxaE0d9ZNHe00Hda6028AXH3WRjTsK71neiPCSeL5nGSD9MXTQX/6Qx0k7Op1AyyinmIUw9fBzrg==",
+      "version": "2.0.69",
+      "resolved": "https://registry.npmjs.org/node-releases/-/node-releases-2.0.69.tgz",
+      "integrity": "sha512-d5F42lBs2joQkGNrIMVwWvM9wfSqvU/a3Lg+1GJMbNhflgOE6riYjwjkfCyNzNpvblWPeLIUn5Z78Rx6mAGXBg==",
       "license": "MIT",
       "engines": {
         "node": ">=18"
@@ -12334,13 +12277,13 @@
       "license": "MIT"
     },
     "node_modules/oxc-parser": {
-      "version": "0.160.0",
-      "resolved": "https://registry.npmjs.org/oxc-parser/-/oxc-parser-0.160.0.tgz",
-      "integrity": "sha512-IIc9PydmdnTcH1hucWCHfTUbAuHWPDEs8+WlmW7td3jJnaYrbzvPQgcc99FEJc0gURrVU8EskpAr2VMyJ8VbzA==",
+      "version": "0.161.0",
+      "resolved": "https://registry.npmjs.org/oxc-parser/-/oxc-parser-0.161.0.tgz",
+      "integrity": "sha512-l1gf4O5aRXIAcrxqknUJMWH+qVTG9v2AeBNrHz7EDxn8ncoZa/1qy/6Wy8M8EGngcZrxK4Jt00kIH3yebLWiGA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@oxc-project/types": "^0.160.0"
+        "@oxc-project/types": "^0.161.0"
       },
       "engines": {
         "node": "^20.19.0 || >=22.12.0"
@@ -12349,56 +12292,56 @@
         "url": "https://github.com/sponsors/oxc-project"
       },
       "optionalDependencies": {
-        "@oxc-parser/binding-android-arm-eabi": "0.160.0",
-        "@oxc-parser/binding-android-arm64": "0.160.0",
-        "@oxc-parser/binding-darwin-arm64": "0.160.0",
-        "@oxc-parser/binding-darwin-x64": "0.160.0",
-        "@oxc-parser/binding-freebsd-x64": "0.160.0",
-        "@oxc-parser/binding-linux-arm-gnueabihf": "0.160.0",
-        "@oxc-parser/binding-linux-arm-musleabihf": "0.160.0",
-        "@oxc-parser/binding-linux-arm64-gnu": "0.160.0",
-        "@oxc-parser/binding-linux-arm64-musl": "0.160.0",
-        "@oxc-parser/binding-linux-ppc64-gnu": "0.160.0",
-        "@oxc-parser/binding-linux-riscv64-gnu": "0.160.0",
-        "@oxc-parser/binding-linux-riscv64-musl": "0.160.0",
-        "@oxc-parser/binding-linux-s390x-gnu": "0.160.0",
-        "@oxc-parser/binding-linux-x64-gnu": "0.160.0",
-        "@oxc-parser/binding-linux-x64-musl": "0.160.0",
-        "@oxc-parser/binding-openharmony-arm64": "0.160.0",
-        "@oxc-parser/binding-win32-arm64-msvc": "0.160.0",
-        "@oxc-parser/binding-win32-ia32-msvc": "0.160.0",
-        "@oxc-parser/binding-win32-x64-msvc": "0.160.0"
+        "@oxc-parser/binding-android-arm-eabi": "0.161.0",
+        "@oxc-parser/binding-android-arm64": "0.161.0",
+        "@oxc-parser/binding-darwin-arm64": "0.161.0",
+        "@oxc-parser/binding-darwin-x64": "0.161.0",
+        "@oxc-parser/binding-freebsd-x64": "0.161.0",
+        "@oxc-parser/binding-linux-arm-gnueabihf": "0.161.0",
+        "@oxc-parser/binding-linux-arm-musleabihf": "0.161.0",
+        "@oxc-parser/binding-linux-arm64-gnu": "0.161.0",
+        "@oxc-parser/binding-linux-arm64-musl": "0.161.0",
+        "@oxc-parser/binding-linux-ppc64-gnu": "0.161.0",
+        "@oxc-parser/binding-linux-riscv64-gnu": "0.161.0",
+        "@oxc-parser/binding-linux-riscv64-musl": "0.161.0",
+        "@oxc-parser/binding-linux-s390x-gnu": "0.161.0",
+        "@oxc-parser/binding-linux-x64-gnu": "0.161.0",
+        "@oxc-parser/binding-linux-x64-musl": "0.161.0",
+        "@oxc-parser/binding-openharmony-arm64": "0.161.0",
+        "@oxc-parser/binding-win32-arm64-msvc": "0.161.0",
+        "@oxc-parser/binding-win32-ia32-msvc": "0.161.0",
+        "@oxc-parser/binding-win32-x64-msvc": "0.161.0"
       }
     },
     "node_modules/oxc-resolver": {
-      "version": "11.24.2",
-      "resolved": "https://registry.npmjs.org/oxc-resolver/-/oxc-resolver-11.24.2.tgz",
-      "integrity": "sha512-FY91FiDBj7ls5MsFS9jN3tjz2o0/zsdSsymlakySaBwVJZorHhkWyICLZMKxlu1R9vYo+sd3z1jwb4J8x7bNDw==",
+      "version": "11.25.0",
+      "resolved": "https://registry.npmjs.org/oxc-resolver/-/oxc-resolver-11.25.0.tgz",
+      "integrity": "sha512-Vp+2ppX2xLMTzSytdNcFWH+D8hgmx/3VP0y0/c8bXan/N7qZQljNOR6ds8ylcfjO9BeiadEolrOZsOiFaDh3DQ==",
       "dev": true,
       "license": "MIT",
       "funding": {
         "url": "https://github.com/sponsors/Boshen"
       },
       "optionalDependencies": {
-        "@oxc-resolver/binding-android-arm-eabi": "11.24.2",
-        "@oxc-resolver/binding-android-arm64": "11.24.2",
-        "@oxc-resolver/binding-darwin-arm64": "11.24.2",
-        "@oxc-resolver/binding-darwin-x64": "11.24.2",
-        "@oxc-resolver/binding-freebsd-x64": "11.24.2",
-        "@oxc-resolver/binding-linux-arm-gnueabihf": "11.24.2",
-        "@oxc-resolver/binding-linux-arm-musleabihf": "11.24.2",
-        "@oxc-resolver/binding-linux-arm64-gnu": "11.24.2",
-        "@oxc-resolver/binding-linux-arm64-musl": "11.24.2",
-        "@oxc-resolver/binding-linux-ppc64-gnu": "11.24.2",
-        "@oxc-resolver/binding-linux-riscv64-gnu": "11.24.2",
-        "@oxc-resolver/binding-linux-riscv64-musl": "11.24.2",
-        "@oxc-resolver/binding-linux-s390x-gnu": "11.24.2",
-        "@oxc-resolver/binding-linux-x64-gnu": "11.24.2",
-        "@oxc-resolver/binding-linux-x64-musl": "11.24.2",
-        "@oxc-resolver/binding-openharmony-arm64": "11.24.2",
-        "@oxc-resolver/binding-wasm32-wasi": "11.24.2",
-        "@oxc-resolver/binding-win32-arm64-msvc": "11.24.2",
-        "@oxc-resolver/binding-win32-x64-msvc": "11.24.2"
+        "@oxc-resolver/binding-android-arm-eabi": "11.25.0",
+        "@oxc-resolver/binding-android-arm64": "11.25.0",
+        "@oxc-resolver/binding-darwin-arm64": "11.25.0",
+        "@oxc-resolver/binding-darwin-x64": "11.25.0",
+        "@oxc-resolver/binding-freebsd-x64": "11.25.0",
+        "@oxc-resolver/binding-linux-arm-gnueabihf": "11.25.0",
+        "@oxc-resolver/binding-linux-arm-musleabihf": "11.25.0",
+        "@oxc-resolver/binding-linux-arm64-gnu": "11.25.0",
+        "@oxc-resolver/binding-linux-arm64-musl": "11.25.0",
+        "@oxc-resolver/binding-linux-ppc64-gnu": "11.25.0",
+        "@oxc-resolver/binding-linux-riscv64-gnu": "11.25.0",
+        "@oxc-resolver/binding-linux-riscv64-musl": "11.25.0",
+        "@oxc-resolver/binding-linux-s390x-gnu": "11.25.0",
+        "@oxc-resolver/binding-linux-x64-gnu": "11.25.0",
+        "@oxc-resolver/binding-linux-x64-musl": "11.25.0",
+        "@oxc-resolver/binding-openharmony-arm64": "11.25.0",
+        "@oxc-resolver/binding-wasm32-wasi": "11.25.0",
+        "@oxc-resolver/binding-win32-arm64-msvc": "11.25.0",
+        "@oxc-resolver/binding-win32-x64-msvc": "11.25.0"
       }
     },
     "node_modules/p-cancelable": {
@@ -12492,9 +12435,9 @@
       "license": "Apache2"
     },
     "node_modules/package-manager-detector": {
-      "version": "1.9.0",
-      "resolved": "https://registry.npmjs.org/package-manager-detector/-/package-manager-detector-1.9.0.tgz",
-      "integrity": "sha512-zAMfbta9nPA8AKkA4WdmNAT8R8s6Dk0/xwPsqNnRidMFcLo1YkLuPDTgs2f64XdzS8vbLNnoJ+uUIkgbz7oRHA==",
+      "version": "1.10.0",
+      "resolved": "https://registry.npmjs.org/package-manager-detector/-/package-manager-detector-1.10.0.tgz",
+      "integrity": "sha512-FlC7wr4YYRfVyk1E3u3qwi7Vh6qVvPowYkHQSDEoSKCN0o0F7w0TzNfJSBb/1rwEQbU3c96Exx/2vMYiCIx+wQ==",
       "dev": true,
       "license": "MIT"
     },
@@ -12583,16 +12526,6 @@
         "url": "https://github.com/sponsors/sindresorhus"
       }
     },
-    "node_modules/parse-ms": {
-      "version": "2.1.0",
-      "resolved": "https://registry.npmjs.org/parse-ms/-/parse-ms-2.1.0.tgz",
-      "integrity": "sha512-kHt7kzLoS9VBZfUsiKjv43mr91ea+U05EyKkEtqp7vNbHxmaVuEqN7XxeEVnGrMtYOAxGrDElSi96K7EgO1zCA==",
-      "dev": true,
-      "license": "MIT",
-      "engines": {
-        "node": ">=6"
-      }
-    },
     "node_modules/parse-standard-args": {
       "version": "0.3.0",
       "resolved": "https://registry.npmjs.org/parse-standard-args/-/parse-standard-args-0.3.0.tgz",
@@ -12621,9 +12554,9 @@
       "license": "MIT"
     },
     "node_modules/parse-uri": {
-      "version": "2.0.6",
-      "resolved": "https://registry.npmjs.org/parse-uri/-/parse-uri-2.0.6.tgz",
-      "integrity": "sha512-sB5ONhkIMyztTX2trw4OVqHhUnHS8wDFHPRN+eaHxWQ+8cFlF7nUFIDpzFksQMntTts6SEgX/VOyeAowwLqQuw==",
+      "version": "2.0.7",
+      "resolved": "https://registry.npmjs.org/parse-uri/-/parse-uri-2.0.7.tgz",
+      "integrity": "sha512-R93rwLrH/x+YM26HR4sRK15gMFN0AGzZJbjTOVgY5Ne2LonM4EW8J/ipZ4HCAzoB6BdGj7c1LG9NzYv7gx4rlQ==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -12993,16 +12926,13 @@
       }
     },
     "node_modules/pretty-ms": {
-      "version": "7.0.1",
-      "resolved": "https://registry.npmjs.org/pretty-ms/-/pretty-ms-7.0.1.tgz",
-      "integrity": "sha512-973driJZvxiGOQ5ONsFhOF/DtzPMOMtgC11kCpUrPGMTgqp2q/1gwzCquocrN33is0VZ5GFHXZYMM9l6h67v2Q==",
+      "version": "10.0.0",
+      "resolved": "https://registry.npmjs.org/pretty-ms/-/pretty-ms-10.0.0.tgz",
+      "integrity": "sha512-6BWuxY2dCNgT45VnGzZcfNy7WeLqXiZqhhy4aHThTE6KI56R2ZBw9HQ7spPFKYchDizvJbPxTEknIpmW4FSmQA==",
       "dev": true,
       "license": "MIT",
-      "dependencies": {
-        "parse-ms": "^2.1.0"
-      },
       "engines": {
-        "node": ">=10"
+        "node": ">=22"
       },
       "funding": {
         "url": "https://github.com/sponsors/sindresorhus"
@@ -13152,9 +13082,9 @@
       "license": "MIT"
     },
     "node_modules/qs": {
-      "version": "6.14.3",
-      "resolved": "https://registry.npmjs.org/qs/-/qs-6.14.3.tgz",
-      "integrity": "sha512-rQNAwFzg3KZjjfANpCQOAoZwHQvcpWuabal4khEuSStXNnVh6iLM+yscBqdSZuj+dRNl99Cgq5OuVyDBJZWq6Q==",
+      "version": "6.14.4",
+      "resolved": "https://registry.npmjs.org/qs/-/qs-6.14.4.tgz",
+      "integrity": "sha512-6evF4NIhjTcihAw9SIp2R4bJ1sf6laNgeJyfBVhwOy+cuX6xIGSWsPtDO+1sZGEPQOIiFp0rv3IUF0CM99IFjw==",
       "dev": true,
       "license": "BSD-3-Clause",
       "dependencies": {
@@ -13274,9 +13204,9 @@
       }
     },
     "node_modules/reachable-url": {
-      "version": "2.1.10",
-      "resolved": "https://registry.npmjs.org/reachable-url/-/reachable-url-2.1.10.tgz",
-      "integrity": "sha512-HHkbb/VpCaAzDKwTK+c061oLc/Xay5UqcLwLcqYGdphPONVuc/dk2qTqyVAK0mHxfRzB1cFDRflSBzUR+6+igg==",
+      "version": "2.1.11",
+      "resolved": "https://registry.npmjs.org/reachable-url/-/reachable-url-2.1.11.tgz",
+      "integrity": "sha512-0F8L/0aiRVhyxiT9zPgyH1xUaFsNFkhgoAhfIguL3AeQMTIaVkqgTB4RAWXEC0r/cqUrdGDA/c2qGzQMwtjRHw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -13500,16 +13430,16 @@
       }
     },
     "node_modules/regexpu-core": {
-      "version": "6.5.4",
-      "resolved": "https://registry.npmjs.org/regexpu-core/-/regexpu-core-6.5.4.tgz",
-      "integrity": "sha512-VpdamrZ9bw4YmvMZfTA3Yg8IHU9Guvg21bonvgjC4l3KfBkOqCPJesHakz7cQeE4Vh4zz4r4Gy6igAcnJxZv9g==",
+      "version": "6.5.5",
+      "resolved": "https://registry.npmjs.org/regexpu-core/-/regexpu-core-6.5.5.tgz",
+      "integrity": "sha512-NfnTxZioujrDAhcN0V+sBehScLHgt43JdRJzgoWbo+cJ4SxTvbFd4juBAUNfbVJqi+e1HCJhDiUOsSvXpbqy4Q==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "regenerate": "^1.5.0",
         "regenerate-unicode-properties": "^10.3.0",
         "regjsgen": "^0.8.0",
-        "regjsparser": "^0.14.0",
+        "regjsparser": "^1.0.1",
         "unicode-match-property-ecmascript": "^2.0.0",
         "unicode-match-property-value-ecmascript": "^2.2.1"
       },
@@ -13525,9 +13455,9 @@
       "license": "MIT"
     },
     "node_modules/regjsparser": {
-      "version": "0.14.1",
-      "resolved": "https://registry.npmjs.org/regjsparser/-/regjsparser-0.14.1.tgz",
-      "integrity": "sha512-IeYboCLG1KBNRksrZQIZ1SV5KVWZiR0ikFokOcA0n63vLvlaFvCsfxN+fd4aXwL0KW3YD+ByRzIgo9ZAHdbldw==",
+      "version": "1.0.2",
+      "resolved": "https://registry.npmjs.org/regjsparser/-/regjsparser-1.0.2.tgz",
+      "integrity": "sha512-OP1rehDc1Ax1syIKcdPhl7ghmqwDIQ3TD8sTgE6ukKG+K1Z2Nj4twtKQmVwNiqjaLrk9rQTNSoK1iMSssxJ9CA==",
       "dev": true,
       "license": "BSD-2-Clause",
       "dependencies": {
@@ -14358,16 +14288,6 @@
         "node": "*"
       }
     },
-    "node_modules/smartquotes": {
-      "version": "2.3.2",
-      "resolved": "https://registry.npmjs.org/smartquotes/-/smartquotes-2.3.2.tgz",
-      "integrity": "sha512-0R6YJ5hLpDH4mZR7N5eZ12oCMLspvGOHL9A9SEm2e3b/CQmQidekW4SWSKEmor/3x6m3NCBBEqLzikcZC9VJNQ==",
-      "dev": true,
-      "license": "MIT",
-      "engines": {
-        "node": ">=4.0.0"
-      }
-    },
     "node_modules/smol-toml": {
       "version": "1.9.1",
       "resolved": "https://registry.npmjs.org/smol-toml/-/smol-toml-1.9.1.tgz",
@@ -14392,9 +14312,9 @@
       }
     },
     "node_modules/source-map-js": {
-      "version": "1.2.4",
-      "resolved": "https://registry.npmjs.org/source-map-js/-/source-map-js-1.2.4.tgz",
-      "integrity": "sha512-J7ZjMvHd9O1fcT/5V09QWaaSl2BbWx3F6O08spde82Namf9UB0GxRVIPiNbVsdKkoizHiSpTodo3vp2bAy91MA==",
+      "version": "1.3.0",
+      "resolved": "https://registry.npmjs.org/source-map-js/-/source-map-js-1.3.0.tgz",
+      "integrity": "sha512-pdUVfIWcK0kCgK831ibqkZDcL7I9zljjOu0TQFnA+fiQ6y1CYqYB7RkTOHHO45FGMg5P/Mvk/+4ToQ7gAYAL5Q==",
       "dev": true,
       "license": "BSD-3-Clause",
       "engines": {
@@ -14713,9 +14633,9 @@
       }
     },
     "node_modules/tapable": {
-      "version": "2.3.4",
-      "resolved": "https://registry.npmjs.org/tapable/-/tapable-2.3.4.tgz",
-      "integrity": "sha512-NHFiWnAbMJxNNpBwiO7jJVGDuqMxT9/oV8v57RR+fgBQShkJil5inGD8/xWy0hjLyHQyX1tu27QANhlz3KBqCg==",
+      "version": "2.3.6",
+      "resolved": "https://registry.npmjs.org/tapable/-/tapable-2.3.6.tgz",
+      "integrity": "sha512-PLvwBVHOkT+I3o03s88ZTNf9xid1+7kS5qGKxIXUsC8iEfpmvRYCzptLiajDcpbS8tVmMUlAFQk9NdgF1UUQWA==",
       "license": "MIT",
       "engines": {
         "node": ">=6"
@@ -14726,20 +14646,13 @@
       }
     },
     "node_modules/tar": {
-      "version": "7.5.24",
-      "resolved": "https://registry.npmjs.org/tar/-/tar-7.5.24.tgz",
-      "integrity": "sha512-to/OxuCk5DeVONcjjODT7aeoRq5NIPPlfPc0tNML+wLlnf6u5BcJz97Uukv3pT3jzorkFhUevylkAiBr+ZmV2w==",
+      "version": "8.1.8",
+      "resolved": "https://registry.npmjs.org/tar/-/tar-8.1.8.tgz",
+      "integrity": "sha512-VXHSeNtzzt82VTI7WeGKcCtH1KiYYYcGk6aghfJpVlIlqxzM6TV9oI7cgJede3gEOkUMDHXBQZ8vnvr7ztvSLw==",
       "dev": true,
       "license": "BlueOak-1.0.0",
-      "dependencies": {
-        "@isaacs/fs-minipass": "^4.0.0",
-        "chownr": "^3.0.0",
-        "minipass": "^7.1.2",
-        "minizlib": "^3.1.0",
-        "yallist": "^5.0.0"
-      },
       "engines": {
-        "node": ">=18"
+        "node": ">=22"
       }
     },
     "node_modules/terser": {
@@ -14787,6 +14700,7 @@
       "version": "13.0.7",
       "resolved": "https://registry.npmjs.org/glob/-/glob-13.0.7.tgz",
       "integrity": "sha512-wfsFgXQ8A3SEI9XGf7Nl3Y9l7ffSrGh7SUCT7vU/2CzYPep9kjxAn1S40F9OPKxAMGCVl7HtNlJhrCJUeUq83g==",
+      "deprecated": "Old versions of glob are not supported, and contain widely publicized security vulnerabilities, which have been fixed in the current version. Please update. Support for old versions may be purchased (at exorbitant rates) by contacting i@izs.me",
       "dev": true,
       "license": "BlueOak-1.0.0",
       "dependencies": {
@@ -14888,9 +14802,9 @@
       }
     },
     "node_modules/tinyexec": {
-      "version": "1.4.0",
-      "resolved": "https://registry.npmjs.org/tinyexec/-/tinyexec-1.4.0.tgz",
-      "integrity": "sha512-PV6lIcJQh57aFeJDwx16JNHmgFRh5xguzallrDW1qe8nAghYgr5MKz2K5k7wEyV/ygZhdnIAP8+HZSarHPBCsg==",
+      "version": "1.5.1",
+      "resolved": "https://registry.npmjs.org/tinyexec/-/tinyexec-1.5.1.tgz",
+      "integrity": "sha512-ncVVchJeBcLMSNzA59tp8kx2Z6KYoQxMexzwWxBAA5NctPBN2iJxAlfRAgIGAnnTCevY3MPO0MA2aPE070LYfw==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -14925,22 +14839,22 @@
       }
     },
     "node_modules/tldts": {
-      "version": "7.5.6",
-      "resolved": "https://registry.npmjs.org/tldts/-/tldts-7.5.6.tgz",
-      "integrity": "sha512-78a/2zOOpMAgcd+GhQMx8tQSGYojszqzAKhXzd5/t7lgyglt1INshF2tiVfWBw9NNYaMuMVCz1RAcggt383LTg==",
+      "version": "7.6.8",
+      "resolved": "https://registry.npmjs.org/tldts/-/tldts-7.6.8.tgz",
+      "integrity": "sha512-ThrKz/7EJkhuYCHG89H9uWdrC22NGdmCVe741AiKpOTqVak56tpcx5U6GZGVS91tpOeuyNkrmlbuV5PumPgNdg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "tldts-core": "^7.5.6"
+        "tldts-core": "^7.6.8"
       },
       "bin": {
         "tldts": "bin/cli.js"
       }
     },
     "node_modules/tldts-core": {
-      "version": "7.6.2",
-      "resolved": "https://registry.npmjs.org/tldts-core/-/tldts-core-7.6.2.tgz",
-      "integrity": "sha512-/ZG+gignPzfgtpWNnbS7AKcU1ptt9jDqhIlr7vHOaw/Psz6HjXyB2CeFS3RrUGYwER/Q4F6IS8+9rZuYfRUz+Q==",
+      "version": "7.6.8",
+      "resolved": "https://registry.npmjs.org/tldts-core/-/tldts-core-7.6.8.tgz",
+      "integrity": "sha512-CChhaCa8RBvOIB7nSEntIWHyh9OBUr0ZrrBEDRhBf8BqCeXqzZcDQMEArtwdMRPrgWNXNMburI7RbkPnrcaKQg==",
       "dev": true,
       "license": "MIT"
     },
@@ -15200,9 +15114,9 @@
       "license": "MIT"
     },
     "node_modules/unbash": {
-      "version": "6.0.5",
-      "resolved": "https://registry.npmjs.org/unbash/-/unbash-6.0.5.tgz",
-      "integrity": "sha512-5P8o+nYRueKpHxmemofYqZRZCSWAi+Tqy31MQS8l/sT54Z+Axn55N9CnWPo19BxxJD4wYYf6RqlcURhWkrFXew==",
+      "version": "6.0.6",
+      "resolved": "https://registry.npmjs.org/unbash/-/unbash-6.0.6.tgz",
+      "integrity": "sha512-1PnNuUgmJofwJNBuwpzV2EbopxyF+Y2lx25oQQ/PnVHGXLrWKUOQKrZXK7es5eg1vPjprbpu7NBDSegtfryHdw==",
       "dev": true,
       "license": "ISC",
       "engines": {
@@ -15216,9 +15130,9 @@
       "dev": true
     },
     "node_modules/undici": {
-      "version": "8.13.1",
-      "resolved": "https://registry.npmjs.org/undici/-/undici-8.13.1.tgz",
-      "integrity": "sha512-Kt7EaPjh0s93lJH/PmW3d5rhkcpUa6fS3jqZ7+YGxNd9L7Xy/i827xe4C2uhhq+pJebM4tQOl5AgHmW11G5Skg==",
+      "version": "8.14.1",
+      "resolved": "https://registry.npmjs.org/undici/-/undici-8.14.1.tgz",
+      "integrity": "sha512-mZ8eZekRw1Cv94xAigmXNwZJqvLz8VSt4w61TYkf61twqjTMog818vNzOIbnnuUeyWE5VrKQHG3607WVwRHEGQ==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -15382,28 +15296,6 @@
         "node": ">= 0.4"
       }
     },
-    "node_modules/url-regex-safe": {
-      "version": "4.0.0",
-      "resolved": "https://registry.npmjs.org/url-regex-safe/-/url-regex-safe-4.0.0.tgz",
-      "integrity": "sha512-BrnFCWKNFrFnRzKD66NtJqQepfJrUHNPvPxE5y5NSAhXBb4OlobQjt7907Jm4ItPiXaeX+dDWMkcnOd4jR9N8A==",
-      "dev": true,
-      "license": "MIT",
-      "dependencies": {
-        "ip-regex": "4.3.0",
-        "tlds": "^1.242.0"
-      },
-      "engines": {
-        "node": ">= 14"
-      },
-      "peerDependencies": {
-        "re2": "^1.20.1"
-      },
-      "peerDependenciesMeta": {
-        "re2": {
-          "optional": true
-        }
-      }
-    },
     "node_modules/url/node_modules/punycode": {
       "version": "1.4.1",
       "resolved": "https://registry.npmjs.org/punycode/-/punycode-1.4.1.tgz",
@@ -15695,9 +15587,9 @@
       }
     },
     "node_modules/webpack-sources": {
-      "version": "3.7.1",
-      "resolved": "https://registry.npmjs.org/webpack-sources/-/webpack-sources-3.7.1.tgz",
-      "integrity": "sha512-mcxs7A2LsEdwsNqQburqS4QHPR2Ca3NGplUakn6J5GPQvnVZ4oD4IM4FJcT3f8AVN2e2EsjuIVxKj4rorHvyuQ==",
+      "version": "3.8.0",
+      "resolved": "https://registry.npmjs.org/webpack-sources/-/webpack-sources-3.8.0.tgz",
+      "integrity": "sha512-b4GEBcvmxmkU8v5be9hcdtEKgV7TvtToOhCR/RZN2yqA5M02lAH00v1f7JzUhhmgcsrXFQXOYIeyHzdhHzItvQ==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -15752,9 +15644,9 @@
       }
     },
     "node_modules/webpack/node_modules/schema-utils": {
-      "version": "4.8.5",
-      "resolved": "https://registry.npmjs.org/schema-utils/-/schema-utils-4.8.5.tgz",
-      "integrity": "sha512-K1RRP7aTUAY2lGXNzPwjMK6AMMzbETdpF3pTPMEnH/RrpmPx6K1X47/gSebrV+1I9pRcgpwZwqpYBlyZAsliiw==",
+      "version": "4.8.7",
+      "resolved": "https://registry.npmjs.org/schema-utils/-/schema-utils-4.8.7.tgz",
+      "integrity": "sha512-TL0+BLZQMYoG5cSl7jn7SnQKYXMZPrffVBvvQHI47awo/mYo708xdEepGvK6LZ+Y1in9lo7EfcrO7R//OQifZQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -15807,9 +15699,9 @@
       }
     },
     "node_modules/whatwg-url": {
-      "version": "17.3.0",
-      "resolved": "https://registry.npmjs.org/whatwg-url/-/whatwg-url-17.3.0.tgz",
-      "integrity": "sha512-KwOAJrpf+GTgBvcBQJcP38sMF0DsQKdwtG+TxM2pW44P6E5k0hDbWrDmyuJDIF0Uef0aQq0ZoJs+5oI+k8ddhg==",
+      "version": "17.3.1",
+      "resolved": "https://registry.npmjs.org/whatwg-url/-/whatwg-url-17.3.1.tgz",
+      "integrity": "sha512-PjZzw+QY5MEyuQkR+i/QYIEUk7/27xBTibgmox/azhKrvn/UzcZrIIE3JvLl7KHCD3LmIvUmkbvdLlSbyLRbLw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -16027,14 +15919,11 @@
       }
     },
     "node_modules/yallist": {
-      "version": "5.0.0",
-      "resolved": "https://registry.npmjs.org/yallist/-/yallist-5.0.0.tgz",
-      "integrity": "sha512-YgvUTfwqyc7UXVMrB+SImsVYSmTS8X/tSrtdNZMImM+n7+QTriRXyXim0mBrTXNeqzVF0KWGgHPeiyViFFrNDw==",
+      "version": "3.1.1",
+      "resolved": "https://registry.npmjs.org/yallist/-/yallist-3.1.1.tgz",
+      "integrity": "sha512-a4UGQaWPH59mOXUYnAG2ewncQS4i4F43Tv3JoAM+s2VDAmS9NsK8GpDMLrCHPksFT7h3K6TOoUNn2pb7RoXx4g==",
       "dev": true,
-      "license": "BlueOak-1.0.0",
-      "engines": {
-        "node": ">=18"
-      }
+      "license": "ISC"
     },
     "node_modules/yaml": {
       "version": "2.9.1",
diff --git a/pkgs/by-name/es/eslint/package.nix b/pkgs/by-name/es/eslint/package.nix
index ac9fccba7e84..0ab750cef77e 100644
--- a/pkgs/by-name/es/eslint/package.nix
+++ b/pkgs/by-name/es/eslint/package.nix
@@ -7,13 +7,13 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "eslint";
-  version = "10.16.0";
+  version = "10.17.0";
 
   src = fetchFromGitHub {
     owner = "eslint";
     repo = "eslint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sv4IO3Nm2TpBbs7eRhnmdS28BEkcmExH9O8utXqqj30=";
+    hash = "sha256-ul8Pf+jPy0X45/1cPBHtXUeM+uz4AKDtapKvtmgvZA8=";
   };
 
   # NOTE: Generating lock-file
@@ -22,7 +22,7 @@ buildNpmPackage (finalAttrs: {
     cp ${./package-lock.json} package-lock.json
   '';
 
-  npmDepsHash = "sha256-pCJSdq0EGSiJxDb4AmL2XAhz0JLkwcyDmGlaYcwYIqs=";
+  npmDepsHash = "sha256-dShVQH6+qovn11OOFo6ZkdsjRtNWnRToe0pxCfYAmYQ=";
   npmInstallFlags = [ "--omit=dev" ];
 
   dontNpmBuild = true;
