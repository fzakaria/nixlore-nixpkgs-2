From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nodePackages: update
Date: Sat, 29 Apr 2023 05:55:39 +0000
Message-ID: <228854.patch.6fac838faa2c@nixpkgs.nixlore.dev>
In-Reply-To: <228854@nixpkgs.nixlore.dev>
References: <228854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228854/commits/6fac838faa2c5aba9897946d8fae7f1b991b6804
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.nix           | 882 ++++++++++--------
 1 file changed, 474 insertions(+), 408 deletions(-)

diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index 9d677f9dcb1b..332becb13a9a 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -1768,13 +1768,13 @@ let
         sha512 = "LYvhNKfwWSPpocw8GI7gpK2nq3HSDuEPC/uSYaALSJu9xjsalaaYFOq0Pwt5KmVqwEbZlDu81aLXwBOmD/Fv9g==";
       };
     };
-    "@babel/compat-data-7.21.5" = {
+    "@babel/compat-data-7.21.7" = {
       name = "_at_babel_slash_compat-data";
       packageName = "@babel/compat-data";
-      version = "7.21.5";
+      version = "7.21.7";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@babel/compat-data/-/compat-data-7.21.5.tgz";
-        sha512 = "M+XAiQ7GzQ3FDPf0KOLkugzptnIypt0X0ma0wmlTKPR3IchgNFdx2JXxZdvd18JY5s7QkaFD/qyX0dsMpog/Ug==";
+        url = "https://registry.npmjs.org/@babel/compat-data/-/compat-data-7.21.7.tgz";
+        sha512 = "KYMqFYTaenzMK4yUtf4EW9wc4N9ef80FsbMtkwool5zpwl4YrT1SdWYSTRcT94KO4hannogdS+LxY7L+arP3gA==";
       };
     };
     "@babel/core-7.0.0" = {
@@ -6214,31 +6214,31 @@ let
         sha512 = "k2Ty1JcVojjJFwrg/ThKi2ujJ7XNLYaFGNB/bWT9wGR+oSMJHMa5w+CUq6p/pVrKeNNgA7pCqEcjSnHVoqJQFw==";
       };
     };
-    "@gitbeaker/core-37.1.0" = {
+    "@gitbeaker/core-38.1.0" = {
       name = "_at_gitbeaker_slash_core";
       packageName = "@gitbeaker/core";
-      version = "37.1.0";
+      version = "38.1.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@gitbeaker/core/-/core-37.1.0.tgz";
-        sha512 = "Ip/t4oQorIJOrMiSeAck6JHSzjLEkJS25yzG+Y4opfW9i6/vqWx6xehhIub9DHdH96mIgX5pvx7/KVbad5Emrw==";
+        url = "https://registry.npmjs.org/@gitbeaker/core/-/core-38.1.0.tgz";
+        sha512 = "VWuKEnpq3Pa6pNH2krhy0BcQ6f0/mOUUj66gyILObqqS2tqiHh43aQf3rdiEb9oFap3bmXRdJKJhhlxkTdOl3A==";
       };
     };
-    "@gitbeaker/requester-utils-37.1.0" = {
+    "@gitbeaker/requester-utils-38.1.0" = {
       name = "_at_gitbeaker_slash_requester-utils";
       packageName = "@gitbeaker/requester-utils";
-      version = "37.1.0";
+      version = "38.1.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@gitbeaker/requester-utils/-/requester-utils-37.1.0.tgz";
-        sha512 = "Qhf766CYcSu0VciPfVizCG5rFT2sMdMkbUxOA90AzAz+8tUgm/A5ZndFx/+w4d0J0koqOL8vc6wcf7F0pV0oXw==";
+        url = "https://registry.npmjs.org/@gitbeaker/requester-utils/-/requester-utils-38.1.0.tgz";
+        sha512 = "5JsdPwjWedz+kgjYi07O4zQE7th+CX9UxNqfchomZgAVMktOI+gA69IaICpWLPqhOXY5FzHaMrfM5tvqGpxSNw==";
       };
     };
-    "@gitbeaker/rest-37.1.0" = {
+    "@gitbeaker/rest-38.1.0" = {
       name = "_at_gitbeaker_slash_rest";
       packageName = "@gitbeaker/rest";
-      version = "37.1.0";
+      version = "38.1.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@gitbeaker/rest/-/rest-37.1.0.tgz";
-        sha512 = "GrFOFoM7TWAE+6U0vHYuEqArs0uphsPuQeVIXluyL1uj50JcWuhH4vYLTt7Ff9k3JTNnEKCwCPEchEArfh1+Bg==";
+        url = "https://registry.npmjs.org/@gitbeaker/rest/-/rest-38.1.0.tgz";
+        sha512 = "/5mCUjtH8f+a7wloC9iGFSNYOEY+DxJqOtcr+U3ObuwbJ/McExg5ksvTRPI6A9+Dv+a6UmBrHPrJ++UUZl0xog==";
       };
     };
     "@glideapps/ts-necessities-2.1.2" = {
@@ -12244,103 +12244,103 @@ let
         sha512 = "gqBJSmJMWomZFxlppaKea7NeAqFrDrrS0RMt24No92M3nJWcyI9YKGEQKl+EyJqZ5gh6w1s0cTklMHMzRwA1NA==";
       };
     };
-    "@swc/core-1.3.55" = {
+    "@swc/core-1.3.56" = {
       name = "_at_swc_slash_core";
       packageName = "@swc/core";
-      version = "1.3.55";
+      version = "1.3.56";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@swc/core/-/core-1.3.55.tgz";
-        sha512 = "w/lN3OuJsuy868yJZKop+voZLVzI5pVSoopQVtgDNkEzejnPuRp9XaeAValvuMaWqKoTMtOjLzEPyv/xiAGYQQ==";
+        url = "https://registry.npmjs.org/@swc/core/-/core-1.3.56.tgz";
+        sha512 = "yz/EeXT+PMZucUNrYceRUaTfuNS4IIu5EDZSOlvCEvm4jAmZi7CYH1B/kvzEzoAOzr7zkQiDPNJftcQXLkjbjA==";
       };
     };
-    "@swc/core-darwin-arm64-1.3.55" = {
+    "@swc/core-darwin-arm64-1.3.56" = {
       name = "_at_swc_slash_core-darwin-arm64";
       packageName = "@swc/core-darwin-arm64";
-      version = "1.3.55";
+      version = "1.3.56";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@swc/core-darwin-arm64/-/core-darwin-arm64-1.3.55.tgz";
-        sha512 = "UnHC8aPg/JvHhgXxTU6EhTtfnYNS7nhq8EKB8laNPxlHbwEyMBVQ2QuJHlNCtFtvSfX/uH5l04Ld1iGXnBTfdQ==";
+        url = "https://registry.npmjs.org/@swc/core-darwin-arm64/-/core-darwin-arm64-1.3.56.tgz";
+        sha512 = "DZcu7BzDaLEdWHabz9DRTP0yEBLqkrWmskFcD5BX0lGAvoIvE4duMnAqi5F2B3X7630QioHRCYFoRw2WkeE3Cw==";
       };
     };
-    "@swc/core-darwin-x64-1.3.55" = {
+    "@swc/core-darwin-x64-1.3.56" = {
       name = "_at_swc_slash_core-darwin-x64";
       packageName = "@swc/core-darwin-x64";
-      version = "1.3.55";
+      version = "1.3.56";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@swc/core-darwin-x64/-/core-darwin-x64-1.3.55.tgz";
-        sha512 = "VNJkFVARrktIqtaLrD1NFA54gqekH7eAUcUY2U2SdHwO67HYjfMXMxlugLP5PDasSKpTkrVooUdhkffoA5W50g==";
+        url = "https://registry.npmjs.org/@swc/core-darwin-x64/-/core-darwin-x64-1.3.56.tgz";
+        sha512 = "VH5saqYFasdRXJy6RAT+MXm0+IjkMZvOkohJwUei+oA65cKJofQwrJ1jZro8yOJFYvUSI3jgNRGsdBkmo/4hMw==";
       };
     };
-    "@swc/core-linux-arm-gnueabihf-1.3.55" = {
+    "@swc/core-linux-arm-gnueabihf-1.3.56" = {
       name = "_at_swc_slash_core-linux-arm-gnueabihf";
       packageName = "@swc/core-linux-arm-gnueabihf";
-      version = "1.3.55";
+      version = "1.3.56";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@swc/core-linux-arm-gnueabihf/-/core-linux-arm-gnueabihf-1.3.55.tgz";
-        sha512 = "6OcohhIFKKNW/TpJt26Tpul8zyL7dmp1Lnyj2BX9ycsZZ5UnsNiGqn37mrqJgVTx/ansEmbyOmKu2mzm/Ct6cQ==";
+        url = "https://registry.npmjs.org/@swc/core-linux-arm-gnueabihf/-/core-linux-arm-gnueabihf-1.3.56.tgz";
+        sha512 = "LWwPo6NnJkH01+ukqvkoNIOpMdw+Zundm4vBeicwyVrkP+mC3kwVfi03TUFpQUz3kRKdw/QEnxGTj+MouCPbtw==";
       };
     };
-    "@swc/core-linux-arm64-gnu-1.3.55" = {
+    "@swc/core-linux-arm64-gnu-1.3.56" = {
       name = "_at_swc_slash_core-linux-arm64-gnu";
       packageName = "@swc/core-linux-arm64-gnu";
-      version = "1.3.55";
+      version = "1.3.56";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@swc/core-linux-arm64-gnu/-/core-linux-arm64-gnu-1.3.55.tgz";
-        sha512 = "MfZtXGBv21XWwvrSMP0CMxScDolT/iv5PRl9UBprYUehwWr7BNjA3V9W7QQ+kKoPyORWk7LX7OpJZF3FnO618Q==";
+        url = "https://registry.npmjs.org/@swc/core-linux-arm64-gnu/-/core-linux-arm64-gnu-1.3.56.tgz";
+        sha512 = "GzsUy/4egJ4cMlxbM+Ub7AMi5CKAc+pxBxrh8MUPQbyStW8jGgnQsJouTnGy0LHawtdEnsCOl6PcO6OgvktXuQ==";
       };
     };
-    "@swc/core-linux-arm64-musl-1.3.55" = {
+    "@swc/core-linux-arm64-musl-1.3.56" = {
       name = "_at_swc_slash_core-linux-arm64-musl";
       packageName = "@swc/core-linux-arm64-musl";
-      version = "1.3.55";
+      version = "1.3.56";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@swc/core-linux-arm64-musl/-/core-linux-arm64-musl-1.3.55.tgz";
-        sha512 = "iZJo+7L5lv10W0f0C6SlyteAyMJt5Tp+aH3+nlAwKdtc+VjyL1sGhR8DJMXp2/buBRZJ9tjEtpXKDaWUdSdF7Q==";
+        url = "https://registry.npmjs.org/@swc/core-linux-arm64-musl/-/core-linux-arm64-musl-1.3.56.tgz";
+        sha512 = "9gxL09BIiAv8zY0DjfnFf19bo8+P4T9tdhzPwcm+1yPJcY5yr1+YFWLNFzz01agtOj6VlZ2/wUJTaOfdjjtc+A==";
       };
     };
-    "@swc/core-linux-x64-gnu-1.3.55" = {
+    "@swc/core-linux-x64-gnu-1.3.56" = {
       name = "_at_swc_slash_core-linux-x64-gnu";
       packageName = "@swc/core-linux-x64-gnu";
-      version = "1.3.55";
+      version = "1.3.56";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@swc/core-linux-x64-gnu/-/core-linux-x64-gnu-1.3.55.tgz";
-        sha512 = "Rmc8ny/mslzzz0+wNK9/mLdyAWVbMZHRSvljhpzASmq48NBkmZ5vk9/WID6MnUz2e9cQ0JxJQs8t39KlFJtW3g==";
+        url = "https://registry.npmjs.org/@swc/core-linux-x64-gnu/-/core-linux-x64-gnu-1.3.56.tgz";
+        sha512 = "n0ORNknl50vMRkll3BDO1E4WOqY6iISlPV1ZQCRLWQ6YQ2q8/WAryBxc2OAybcGHBUFkxyACpJukeU1QZ/9tNw==";
       };
     };
-    "@swc/core-linux-x64-musl-1.3.55" = {
+    "@swc/core-linux-x64-musl-1.3.56" = {
       name = "_at_swc_slash_core-linux-x64-musl";
       packageName = "@swc/core-linux-x64-musl";
-      version = "1.3.55";
+      version = "1.3.56";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@swc/core-linux-x64-musl/-/core-linux-x64-musl-1.3.55.tgz";
-        sha512 = "Ymoc4xxINzS93ZjVd2UZfLZk1jF6wHjdCbC1JF+0zK3IrNrxCIDoWoaAj0+Bbvyo3hD1Xg/cneSTsqX8amnnuQ==";
+        url = "https://registry.npmjs.org/@swc/core-linux-x64-musl/-/core-linux-x64-musl-1.3.56.tgz";
+        sha512 = "r+D34WLAOAlJtfw1gaVWpHRwCncU9nzW9i7w9kSw4HpWYnHJOz54jLGSEmNsrhdTCz1VK2ar+V2ktFUsrlGlDA==";
       };
     };
-    "@swc/core-win32-arm64-msvc-1.3.55" = {
+    "@swc/core-win32-arm64-msvc-1.3.56" = {
       name = "_at_swc_slash_core-win32-arm64-msvc";
       packageName = "@swc/core-win32-arm64-msvc";
-      version = "1.3.55";
+      version = "1.3.56";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@swc/core-win32-arm64-msvc/-/core-win32-arm64-msvc-1.3.55.tgz";
-        sha512 = "OhnmFstq2qRU2GI5I0G/8L+vc2rx8+w+IOA6EZBrY4FuMCbPIZKKzlnAIxYn2W+yD4gvBzYP3tgEcaDfQk6EkA==";
+        url = "https://registry.npmjs.org/@swc/core-win32-arm64-msvc/-/core-win32-arm64-msvc-1.3.56.tgz";
+        sha512 = "29Yt75Is6X24z3x8h/xZC1HnDPkPpyLH9mDQiM6Cuc0I9mVr1XSriPEUB2N/awf5IE4SA8c+3IVq1DtKWbkJIw==";
       };
     };
-    "@swc/core-win32-ia32-msvc-1.3.55" = {
+    "@swc/core-win32-ia32-msvc-1.3.56" = {
       name = "_at_swc_slash_core-win32-ia32-msvc";
       packageName = "@swc/core-win32-ia32-msvc";
-      version = "1.3.55";
+      version = "1.3.56";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@swc/core-win32-ia32-msvc/-/core-win32-ia32-msvc-1.3.55.tgz";
-        sha512 = "3VR5rHZ6uoL/Vo3djV30GgX2oyDwWWsk+Yp+nyvYyBaKYiH2zeHfxdYRLSQV3W7kSlCAH3oDYpSljrWZ0t5XEQ==";
+        url = "https://registry.npmjs.org/@swc/core-win32-ia32-msvc/-/core-win32-ia32-msvc-1.3.56.tgz";
+        sha512 = "mplp0zbYDrcHtfvkniXlXdB04e2qIjz2Gq/XHKr4Rnc6xVORJjjXF91IemXKpavx2oZYJws+LNJL7UFQ8jyCdQ==";
       };
     };
-    "@swc/core-win32-x64-msvc-1.3.55" = {
+    "@swc/core-win32-x64-msvc-1.3.56" = {
       name = "_at_swc_slash_core-win32-x64-msvc";
       packageName = "@swc/core-win32-x64-msvc";
-      version = "1.3.55";
+      version = "1.3.56";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@swc/core-win32-x64-msvc/-/core-win32-x64-msvc-1.3.55.tgz";
-        sha512 = "KBtMFtRwnbxBugYf6i2ePqEGdxsk715KcqGMjGhxNg7BTACnXnhj37irHu2e7A7wZffbkUVUYuj/JEgVkEjSxg==";
+        url = "https://registry.npmjs.org/@swc/core-win32-x64-msvc/-/core-win32-x64-msvc-1.3.56.tgz";
+        sha512 = "zp8MBnrw/bjdLenO/ifYzHrImSjKunqL0C2IF4LXYNRfcbYFh2NwobsVQMZ20IT0474lKRdlP8Oxdt+bHuXrzA==";
       };
     };
     "@swc/helpers-0.4.14" = {
@@ -12361,13 +12361,13 @@ let
         sha512 = "sJ902EfIzn1Fa+qYmjdQqh8tPsoxyBz+8yBKC2HKUxyezKJFwPGOn7pv4WY6QuQW//ySQi5lJjA/ZT9sNWWNTg==";
       };
     };
-    "@swc/wasm-1.3.55" = {
+    "@swc/wasm-1.3.56" = {
       name = "_at_swc_slash_wasm";
       packageName = "@swc/wasm";
-      version = "1.3.55";
+      version = "1.3.56";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@swc/wasm/-/wasm-1.3.55.tgz";
-        sha512 = "YeMPhc+x0CIAV/STtV5NqDTMxSOJmos8ktwcj/V9BfAHAHOVD71R+BJ25zaXRuRBawDh6hN2WqCJoCMWu1r2vw==";
+        url = "https://registry.npmjs.org/@swc/wasm/-/wasm-1.3.56.tgz";
+        sha512 = "2VhX4swDfvN8yd/DDvanOBEHTTYbjcypCGHTOoN9tdqPDkJOvrOO4+uVkGjhOjqqF63f3Fb6VF/r7CtkVd4gyw==";
       };
     };
     "@szmarczak/http-timer-1.1.2" = {
@@ -13747,6 +13747,15 @@ let
         sha512 = "GQW/JL/5Fz/0I8RpeBG9lKp0+aNcXEaVL71c0D2Q0QHDTFvlYKT7an0onCUXj85anv7b4/WesqdfchLc0jtsCg==";
       };
     };
+    "@types/node-18.16.3" = {
+      name = "_at_types_slash_node";
+      packageName = "@types/node";
+      version = "18.16.3";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/@types/node/-/node-18.16.3.tgz";
+        sha512 = "OPs5WnnT1xkCBiuQrZA4+YAV4HEJejmHneyraIaxsbev5yCEr6KMwINNFP9wQeFIw8FWcoTqF3vQsa5CDaI+8Q==";
+      };
+    };
     "@types/node-6.14.13" = {
       name = "_at_types_slash_node";
       packageName = "@types/node";
@@ -23270,13 +23279,13 @@ let
         sha512 = "GXmHxRdAPPCkD0jbD8QIhfry+EiHaLNAEToLh4snvgUhoYPuYd2qNKx6u7tyrw9Gpat8OxNMrX6J3Av3EjVmFw==";
       };
     };
-    "cdk8s-plus-25-2.7.11" = {
+    "cdk8s-plus-25-2.7.12" = {
       name = "cdk8s-plus-25";
       packageName = "cdk8s-plus-25";
-      version = "2.7.11";
+      version = "2.7.12";
       src = fetchurl {
-        url = "https://registry.npmjs.org/cdk8s-plus-25/-/cdk8s-plus-25-2.7.11.tgz";
-        sha512 = "f56J2ahCv7IAW3v2FJcDv0scHjaG1SOVZXSHMqcu/LiWDereS8Z3jUyMjDuv1EoF69REABYI0d4EvcN2LSOQkg==";
+        url = "https://registry.npmjs.org/cdk8s-plus-25/-/cdk8s-plus-25-2.7.12.tgz";
+        sha512 = "wbfKqESYjfO5qPOmzY8c/wEl+neYpryqZZD0ZW/4YcILH2FTYjXCsEzi/FZ/stFv09aWiVd/szIWtMBxOzMytA==";
       };
     };
     "cdktf-0.16.1" = {
@@ -28113,13 +28122,13 @@ let
         sha512 = "X3VvImImJ5q6w0wOgJtxAX+RC06d26egp/A/vdSxqOrsRtAA9biXAkc4PZGj/3gx0+z+gDFri6BpcpwuG1/UEw==";
       };
     };
-    "cuss-2.1.0" = {
+    "cuss-2.2.0" = {
       name = "cuss";
       packageName = "cuss";
-      version = "2.1.0";
+      version = "2.2.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/cuss/-/cuss-2.1.0.tgz";
-        sha512 = "xqMndOHDNnwJFjqhVyMvH2ETnNN3p10C2vcndvNVc2DDDTDIAKMws3ZF/HR2q0d25eFi5sTKJPQRP/mcbhhAOA==";
+        url = "https://registry.npmjs.org/cuss/-/cuss-2.2.0.tgz";
+        sha512 = "3hlHOhMiZ6YdHY5LPUhfxlx1Pj14eGttv2l9ADB1Lkv7e/us5XD798wrVLJ9DHmDO8SzCDuA+ItByFZ3M1dIYg==";
       };
     };
     "custom-error-instance-2.1.1" = {
@@ -31038,6 +31047,15 @@ let
         sha512 = "z08c1l761iKhDFtfXO04C7kTdPBLi41zwOZl00WS8b5eiaebNpY00HKbztwBq+e3vyqWNwWF3mP9YLUeqIrF+Q==";
       };
     };
+    "domutils-3.1.0" = {
+      name = "domutils";
+      packageName = "domutils";
+      version = "3.1.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/domutils/-/domutils-3.1.0.tgz";
+        sha512 = "H78uMmQtI2AhgDJjWeQmHwJJ2bLPD3GMmO7Zja/ZZh84wkm+4ut+IUnUdRa8uCGX88DiVx1j6FRe1XfxEgjEZA==";
+      };
+    };
     "dot-case-3.0.4" = {
       name = "dot-case";
       packageName = "dot-case";
@@ -48098,6 +48116,15 @@ let
         sha512 = "L8sKI9LFFMvzs03CMKF0/1yq9LEImZXVukn7mASNkJ9NFQk7bMZrhxDuAGz8isTXIC6F6NTaPxthQnSbByx5NA==";
       };
     };
+    "lightning-9.2.1" = {
+      name = "lightning";
+      packageName = "lightning";
+      version = "9.2.1";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/lightning/-/lightning-9.2.1.tgz";
+        sha512 = "1kK6AnzxCGal0sjxPJf6AlEas5TgeYK+8g+Gb+2ygIqC5PxhqG+66Jn1yPGF9pOityh45wedeHsm8X12GH5OJQ==";
+      };
+    };
     "lightningcss-1.20.0" = {
       name = "lightningcss";
       packageName = "lightningcss";
@@ -48440,6 +48467,15 @@ let
         sha512 = "c5i7LoWN9F4YNbppo/k6pxvsUnyhbaviSSKBxB91zHQw/b0SvtJx4FQjEw2KXCSeGF3dqbj75mK2ZOXLfqFuBg==";
       };
     };
+    "ln-service-56.2.0" = {
+      name = "ln-service";
+      packageName = "ln-service";
+      version = "56.2.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/ln-service/-/ln-service-56.2.0.tgz";
+        sha512 = "bniNeAalvhNZ8SSq96rZ2p59rasEFH1ik4Lvz2ixkonnpynzyLVxz5EJ95zZS8X0+PIIKT0V6jdP/kGHwZxnIQ==";
+      };
+    };
     "ln-sync-4.2.0" = {
       name = "ln-sync";
       packageName = "ln-sync";
@@ -48467,6 +48503,15 @@ let
         sha512 = "bVHd1UnoosyDzcd0N0lr//+uJzl+389tQf94zwNAUIlQURPU346V2uN7Nncf1KS/R55ao/r17oSGzW1rgLDMKw==";
       };
     };
+    "ln-sync-5.1.0" = {
+      name = "ln-sync";
+      packageName = "ln-sync";
+      version = "5.1.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/ln-sync/-/ln-sync-5.1.0.tgz";
+        sha512 = "2AtM5dUnZL1BgUZJ1ATS9yl9cr6OMntG86yA78RghQg2a1QeGHB0fin5MbFjumNAwtaesAPLQ0fOFuIeNs616w==";
+      };
+    };
     "ln-telegram-4.6.1" = {
       name = "ln-telegram";
       packageName = "ln-telegram";
@@ -62204,13 +62249,13 @@ let
         sha512 = "IQ7TZdoaqbT+LCpShg46jnZVlhWD2w6iQYAcYXfHARZ7X1t/UGhhceQDs5X0cGqKvYlHNOuv7Oa1xmb0oQuA3w==";
       };
     };
-    "postcss-selector-parser-6.0.11" = {
+    "postcss-selector-parser-6.0.12" = {
       name = "postcss-selector-parser";
       packageName = "postcss-selector-parser";
-      version = "6.0.11";
+      version = "6.0.12";
       src = fetchurl {
-        url = "https://registry.npmjs.org/postcss-selector-parser/-/postcss-selector-parser-6.0.11.tgz";
-        sha512 = "zbARubNdogI9j7WY4nQJBiNqQf3sLS3wCP4WfOidu+p28LofJqDH1tcXypGrcmMHhDk2t9wGhCsYe/+szLTy1g==";
+        url = "https://registry.npmjs.org/postcss-selector-parser/-/postcss-selector-parser-6.0.12.tgz";
+        sha512 = "NdxGCAZdRrwVI1sy59+Wzrh+pMMHxapGnpfenDVlMEXoOcvt4pGE0JLK9YY2F5dLxcFYA/YbVQKhcGU+FtSYQg==";
       };
     };
     "postcss-selector-parser-6.0.2" = {
@@ -68774,13 +68819,13 @@ let
         sha512 = "uKxbd0IhMZOhjAiD5oAFp7BqvkA4Dv47qpOCtaNvng4HBwdbWtdOh8f5nZNuk2rp51PMGk3bzfWu5oayNEuYnw==";
       };
     };
-    "rollup-3.21.0" = {
+    "rollup-3.21.1" = {
       name = "rollup";
       packageName = "rollup";
-      version = "3.21.0";
+      version = "3.21.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/rollup/-/rollup-3.21.0.tgz";
-        sha512 = "ANPhVcyeHvYdQMUyCbczy33nbLzI7RzrBje4uvNiTDJGIMtlKoOStmympwr9OtS1LZxiDmE2wvxHyVhoLtf1KQ==";
+        url = "https://registry.npmjs.org/rollup/-/rollup-3.21.1.tgz";
+        sha512 = "GpUgqWCw56OSiBKf7lcAITstYiBV1/EKaKYPl9r8HgAxc6/qYAVw1PaHWnvHWFziRaf4HsVCDLq/IGtBi1K/Zw==";
       };
     };
     "rollup-plugin-inject-3.0.2" = {
@@ -78208,13 +78253,13 @@ let
         sha512 = "cW9T5W9xY37cc+jfEnaUvX91foxtHkza3Nw3wkoF4sSlKn0MONdkdEndig/qPBWXNkmplh3NzayQzCiHM4/hqw==";
       };
     };
-    "typescript-5.1.0-dev.20230428" = {
+    "typescript-5.1.0-dev.20230429" = {
       name = "typescript";
       packageName = "typescript";
-      version = "5.1.0-dev.20230428";
+      version = "5.1.0-dev.20230429";
       src = fetchurl {
-        url = "https://registry.npmjs.org/typescript/-/typescript-5.1.0-dev.20230428.tgz";
-        sha512 = "Z4EBOQZOfz/5XOQrvEbzqtBBVIm5/Ha2hQ6AgDECgfkBq6zZbQSItUgvxP1a5TeyZk3Wcw7/uJUvyhvlJESc7g==";
+        url = "https://registry.npmjs.org/typescript/-/typescript-5.1.0-dev.20230429.tgz";
+        sha512 = "uzOWX4dd0B8t25Ps+qdggHp2opfq1weXTtdsJXMXSJBzz48o7iAK0JxVJ5NaOMvSSsrYNvByz0zB3KdfGceWbg==";
       };
     };
     "typescript-eslint-parser-16.0.1" = {
@@ -86060,7 +86105,7 @@ in
     dependencies = [
       sources."@ampproject/remapping-2.2.1"
       sources."@babel/code-frame-7.21.4"
-      sources."@babel/compat-data-7.21.5"
+      sources."@babel/compat-data-7.21.7"
       sources."@babel/core-7.21.5"
       sources."@babel/generator-7.21.5"
       sources."@babel/helper-compilation-targets-7.21.5"
@@ -86525,25 +86570,25 @@ in
       sources."@jridgewell/resolve-uri-3.1.1"
       sources."@jridgewell/sourcemap-codec-1.4.15"
       sources."@jridgewell/trace-mapping-0.3.9"
-      sources."@swc/core-1.3.55"
-      sources."@swc/core-darwin-arm64-1.3.55"
-      sources."@swc/core-darwin-x64-1.3.55"
-      sources."@swc/core-linux-arm-gnueabihf-1.3.55"
-      sources."@swc/core-linux-arm64-gnu-1.3.55"
-      sources."@swc/core-linux-arm64-musl-1.3.55"
-      sources."@swc/core-linux-x64-gnu-1.3.55"
-      sources."@swc/core-linux-x64-musl-1.3.55"
-      sources."@swc/core-win32-arm64-msvc-1.3.55"
-      sources."@swc/core-win32-ia32-msvc-1.3.55"
-      sources."@swc/core-win32-x64-msvc-1.3.55"
+      sources."@swc/core-1.3.56"
+      sources."@swc/core-darwin-arm64-1.3.56"
+      sources."@swc/core-darwin-x64-1.3.56"
+      sources."@swc/core-linux-arm-gnueabihf-1.3.56"
+      sources."@swc/core-linux-arm64-gnu-1.3.56"
+      sources."@swc/core-linux-arm64-musl-1.3.56"
+      sources."@swc/core-linux-x64-gnu-1.3.56"
+      sources."@swc/core-linux-x64-musl-1.3.56"
+      sources."@swc/core-win32-arm64-msvc-1.3.56"
+      sources."@swc/core-win32-ia32-msvc-1.3.56"
+      sources."@swc/core-win32-x64-msvc-1.3.56"
       sources."@swc/helpers-0.5.1"
-      sources."@swc/wasm-1.3.55"
+      sources."@swc/wasm-1.3.56"
       sources."@tsconfig/node10-1.0.9"
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.3"
       sources."@types/minimist-1.2.2"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/normalize-package-data-2.4.1"
       sources."JSONStream-1.3.5"
       sources."acorn-8.8.2"
@@ -86810,7 +86855,7 @@ in
         ];
       })
       sources."@babel/code-frame-7.21.4"
-      sources."@babel/compat-data-7.21.5"
+      sources."@babel/compat-data-7.21.7"
       sources."@babel/core-7.21.5"
       sources."@babel/generator-7.21.5"
       sources."@babel/helper-annotate-as-pure-7.18.6"
@@ -86932,7 +86977,7 @@ in
       sources."@types/json-schema-7.0.11"
       sources."@types/keyv-3.1.4"
       sources."@types/mime-1.3.2"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/node-fetch-2.6.3"
       sources."@types/qs-6.9.7"
       sources."@types/range-parser-1.2.4"
@@ -88049,7 +88094,7 @@ in
       sources."@types/http-cache-semantics-4.0.1"
       sources."@types/keyv-3.1.4"
       sources."@types/minimatch-3.0.5"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/normalize-package-data-2.4.1"
       sources."@types/responselike-1.0.0"
       sources."abort-controller-3.0.0"
@@ -88399,7 +88444,7 @@ in
       sources."@types/markdown-it-12.2.3"
       sources."@types/mdurl-1.0.2"
       sources."@types/minimatch-5.1.2"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/tough-cookie-2.3.8"
       sources."abbrev-1.1.1"
       sources."abort-controller-3.0.0"
@@ -89448,7 +89493,7 @@ in
       sources."@types/lodash-4.14.194"
       sources."@types/minimatch-3.0.5"
       sources."@types/minimist-1.2.2"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/node-fetch-2.6.2"
       sources."@types/normalize-package-data-2.4.1"
       sources."@types/parse-json-4.0.0"
@@ -90248,7 +90293,7 @@ in
       sources."@types/eslint-scope-3.7.4"
       sources."@types/estree-1.0.1"
       sources."@types/json-schema-7.0.11"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/parse-json-4.0.0"
       sources."@webassemblyjs/ast-1.11.5"
       sources."@webassemblyjs/floating-point-hex-parser-1.11.5"
@@ -90579,19 +90624,19 @@ in
       })
       sources."@shopify/plugin-did-you-mean-3.45.1"
       sources."@sindresorhus/is-5.3.0"
-      sources."@swc/core-1.3.55"
-      sources."@swc/core-darwin-arm64-1.3.55"
-      sources."@swc/core-darwin-x64-1.3.55"
-      sources."@swc/core-linux-arm-gnueabihf-1.3.55"
-      sources."@swc/core-linux-arm64-gnu-1.3.55"
-      sources."@swc/core-linux-arm64-musl-1.3.55"
-      sources."@swc/core-linux-x64-gnu-1.3.55"
-      sources."@swc/core-linux-x64-musl-1.3.55"
-      sources."@swc/core-win32-arm64-msvc-1.3.55"
-      sources."@swc/core-win32-ia32-msvc-1.3.55"
-      sources."@swc/core-win32-x64-msvc-1.3.55"
+      sources."@swc/core-1.3.56"
+      sources."@swc/core-darwin-arm64-1.3.56"
+      sources."@swc/core-darwin-x64-1.3.56"
+      sources."@swc/core-linux-arm-gnueabihf-1.3.56"
+      sources."@swc/core-linux-arm64-gnu-1.3.56"
+      sources."@swc/core-linux-arm64-musl-1.3.56"
+      sources."@swc/core-linux-x64-gnu-1.3.56"
+      sources."@swc/core-linux-x64-musl-1.3.56"
+      sources."@swc/core-win32-arm64-msvc-1.3.56"
+      sources."@swc/core-win32-ia32-msvc-1.3.56"
+      sources."@swc/core-win32-x64-msvc-1.3.56"
       sources."@swc/helpers-0.5.1"
-      sources."@swc/wasm-1.3.55"
+      sources."@swc/wasm-1.3.56"
       sources."@szmarczak/http-timer-5.0.1"
       sources."@tsconfig/node10-1.0.9"
       sources."@tsconfig/node12-1.0.11"
@@ -90602,7 +90647,7 @@ in
       sources."@types/glob-8.1.0"
       sources."@types/http-cache-semantics-4.0.1"
       sources."@types/minimatch-5.1.2"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/prop-types-15.7.5"
       sources."@types/react-18.2.0"
       sources."@types/scheduler-0.16.3"
@@ -91184,24 +91229,24 @@ in
       sources."@nodelib/fs.scandir-2.1.5"
       sources."@nodelib/fs.stat-2.0.5"
       sources."@nodelib/fs.walk-1.2.8"
-      sources."@swc/core-1.3.55"
-      sources."@swc/core-darwin-arm64-1.3.55"
-      sources."@swc/core-darwin-x64-1.3.55"
-      sources."@swc/core-linux-arm-gnueabihf-1.3.55"
-      sources."@swc/core-linux-arm64-gnu-1.3.55"
-      sources."@swc/core-linux-arm64-musl-1.3.55"
-      sources."@swc/core-linux-x64-gnu-1.3.55"
-      sources."@swc/core-linux-x64-musl-1.3.55"
-      sources."@swc/core-win32-arm64-msvc-1.3.55"
-      sources."@swc/core-win32-ia32-msvc-1.3.55"
-      sources."@swc/core-win32-x64-msvc-1.3.55"
+      sources."@swc/core-1.3.56"
+      sources."@swc/core-darwin-arm64-1.3.56"
+      sources."@swc/core-darwin-x64-1.3.56"
+      sources."@swc/core-linux-arm-gnueabihf-1.3.56"
+      sources."@swc/core-linux-arm64-gnu-1.3.56"
+      sources."@swc/core-linux-arm64-musl-1.3.56"
+      sources."@swc/core-linux-x64-gnu-1.3.56"
+      sources."@swc/core-linux-x64-musl-1.3.56"
+      sources."@swc/core-win32-arm64-msvc-1.3.56"
+      sources."@swc/core-win32-ia32-msvc-1.3.56"
+      sources."@swc/core-win32-x64-msvc-1.3.56"
       sources."@swc/helpers-0.5.1"
-      sources."@swc/wasm-1.3.55"
+      sources."@swc/wasm-1.3.56"
       sources."@tsconfig/node10-1.0.9"
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.3"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."acorn-8.8.2"
       sources."acorn-walk-8.2.0"
       sources."any-promise-1.3.0"
@@ -91268,7 +91313,7 @@ in
       sources."postcss-js-4.0.1"
       sources."postcss-load-config-4.0.1"
       sources."postcss-nested-6.0.1"
-      sources."postcss-selector-parser-6.0.11"
+      sources."postcss-selector-parser-6.0.12"
       sources."postcss-value-parser-4.2.0"
       sources."queue-microtask-1.2.3"
       sources."read-cache-1.0.0"
@@ -91326,24 +91371,24 @@ in
       sources."@nodelib/fs.scandir-2.1.5"
       sources."@nodelib/fs.stat-2.0.5"
       sources."@nodelib/fs.walk-1.2.8"
-      sources."@swc/core-1.3.55"
-      sources."@swc/core-darwin-arm64-1.3.55"
-      sources."@swc/core-darwin-x64-1.3.55"
-      sources."@swc/core-linux-arm-gnueabihf-1.3.55"
-      sources."@swc/core-linux-arm64-gnu-1.3.55"
-      sources."@swc/core-linux-arm64-musl-1.3.55"
-      sources."@swc/core-linux-x64-gnu-1.3.55"
-      sources."@swc/core-linux-x64-musl-1.3.55"
-      sources."@swc/core-win32-arm64-msvc-1.3.55"
-      sources."@swc/core-win32-ia32-msvc-1.3.55"
-      sources."@swc/core-win32-x64-msvc-1.3.55"
+      sources."@swc/core-1.3.56"
+      sources."@swc/core-darwin-arm64-1.3.56"
+      sources."@swc/core-darwin-x64-1.3.56"
+      sources."@swc/core-linux-arm-gnueabihf-1.3.56"
+      sources."@swc/core-linux-arm64-gnu-1.3.56"
+      sources."@swc/core-linux-arm64-musl-1.3.56"
+      sources."@swc/core-linux-x64-gnu-1.3.56"
+      sources."@swc/core-linux-x64-musl-1.3.56"
+      sources."@swc/core-win32-arm64-msvc-1.3.56"
+      sources."@swc/core-win32-ia32-msvc-1.3.56"
+      sources."@swc/core-win32-x64-msvc-1.3.56"
       sources."@swc/helpers-0.5.1"
-      sources."@swc/wasm-1.3.55"
+      sources."@swc/wasm-1.3.56"
       sources."@tsconfig/node10-1.0.9"
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.3"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."acorn-8.8.2"
       sources."acorn-walk-8.2.0"
       sources."any-promise-1.3.0"
@@ -91411,7 +91456,7 @@ in
       sources."postcss-js-4.0.1"
       sources."postcss-load-config-4.0.1"
       sources."postcss-nested-6.0.1"
-      sources."postcss-selector-parser-6.0.11"
+      sources."postcss-selector-parser-6.0.12"
       sources."postcss-value-parser-4.2.0"
       sources."queue-microtask-1.2.3"
       sources."read-cache-1.0.0"
@@ -91487,24 +91532,24 @@ in
       sources."@nodelib/fs.scandir-2.1.5"
       sources."@nodelib/fs.stat-2.0.5"
       sources."@nodelib/fs.walk-1.2.8"
-      sources."@swc/core-1.3.55"
-      sources."@swc/core-darwin-arm64-1.3.55"
-      sources."@swc/core-darwin-x64-1.3.55"
-      sources."@swc/core-linux-arm-gnueabihf-1.3.55"
-      sources."@swc/core-linux-arm64-gnu-1.3.55"
-      sources."@swc/core-linux-arm64-musl-1.3.55"
-      sources."@swc/core-linux-x64-gnu-1.3.55"
-      sources."@swc/core-linux-x64-musl-1.3.55"
-      sources."@swc/core-win32-arm64-msvc-1.3.55"
-      sources."@swc/core-win32-ia32-msvc-1.3.55"
-      sources."@swc/core-win32-x64-msvc-1.3.55"
+      sources."@swc/core-1.3.56"
+      sources."@swc/core-darwin-arm64-1.3.56"
+      sources."@swc/core-darwin-x64-1.3.56"
+      sources."@swc/core-linux-arm-gnueabihf-1.3.56"
+      sources."@swc/core-linux-arm64-gnu-1.3.56"
+      sources."@swc/core-linux-arm64-musl-1.3.56"
+      sources."@swc/core-linux-x64-gnu-1.3.56"
+      sources."@swc/core-linux-x64-musl-1.3.56"
+      sources."@swc/core-win32-arm64-msvc-1.3.56"
+      sources."@swc/core-win32-ia32-msvc-1.3.56"
+      sources."@swc/core-win32-x64-msvc-1.3.56"
       sources."@swc/helpers-0.5.1"
-      sources."@swc/wasm-1.3.55"
+      sources."@swc/wasm-1.3.56"
       sources."@tsconfig/node10-1.0.9"
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.3"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."acorn-8.8.2"
       sources."acorn-walk-8.2.0"
       sources."any-promise-1.3.0"
@@ -91571,7 +91616,7 @@ in
       sources."postcss-js-4.0.1"
       sources."postcss-load-config-4.0.1"
       sources."postcss-nested-6.0.1"
-      sources."postcss-selector-parser-6.0.11"
+      sources."postcss-selector-parser-6.0.12"
       sources."postcss-value-parser-4.2.0"
       sources."queue-microtask-1.2.3"
       sources."read-cache-1.0.0"
@@ -91629,24 +91674,24 @@ in
       sources."@nodelib/fs.scandir-2.1.5"
       sources."@nodelib/fs.stat-2.0.5"
       sources."@nodelib/fs.walk-1.2.8"
-      sources."@swc/core-1.3.55"
-      sources."@swc/core-darwin-arm64-1.3.55"
-      sources."@swc/core-darwin-x64-1.3.55"
-      sources."@swc/core-linux-arm-gnueabihf-1.3.55"
-      sources."@swc/core-linux-arm64-gnu-1.3.55"
-      sources."@swc/core-linux-arm64-musl-1.3.55"
-      sources."@swc/core-linux-x64-gnu-1.3.55"
-      sources."@swc/core-linux-x64-musl-1.3.55"
-      sources."@swc/core-win32-arm64-msvc-1.3.55"
-      sources."@swc/core-win32-ia32-msvc-1.3.55"
-      sources."@swc/core-win32-x64-msvc-1.3.55"
+      sources."@swc/core-1.3.56"
+      sources."@swc/core-darwin-arm64-1.3.56"
+      sources."@swc/core-darwin-x64-1.3.56"
+      sources."@swc/core-linux-arm-gnueabihf-1.3.56"
+      sources."@swc/core-linux-arm64-gnu-1.3.56"
+      sources."@swc/core-linux-arm64-musl-1.3.56"
+      sources."@swc/core-linux-x64-gnu-1.3.56"
+      sources."@swc/core-linux-x64-musl-1.3.56"
+      sources."@swc/core-win32-arm64-msvc-1.3.56"
+      sources."@swc/core-win32-ia32-msvc-1.3.56"
+      sources."@swc/core-win32-x64-msvc-1.3.56"
       sources."@swc/helpers-0.5.1"
-      sources."@swc/wasm-1.3.55"
+      sources."@swc/wasm-1.3.56"
       sources."@tsconfig/node10-1.0.9"
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.3"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."acorn-8.8.2"
       sources."acorn-walk-8.2.0"
       sources."any-promise-1.3.0"
@@ -91717,7 +91762,7 @@ in
       sources."postcss-load-config-4.0.1"
       (sources."postcss-nested-6.0.1" // {
         dependencies = [
-          sources."postcss-selector-parser-6.0.11"
+          sources."postcss-selector-parser-6.0.12"
         ];
       })
       sources."postcss-selector-parser-6.0.10"
@@ -91733,7 +91778,7 @@ in
       sources."supports-preserve-symlinks-flag-1.0.0"
       (sources."tailwindcss-3.3.2" // {
         dependencies = [
-          sources."postcss-selector-parser-6.0.11"
+          sources."postcss-selector-parser-6.0.12"
         ];
       })
       sources."thenify-3.3.1"
@@ -91783,7 +91828,7 @@ in
       sources."@types/cacheable-request-6.0.3"
       sources."@types/http-cache-semantics-4.0.1"
       sources."@types/keyv-3.1.4"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/responselike-1.0.0"
       sources."accepts-1.3.8"
       sources."ansi-styles-4.3.0"
@@ -92077,7 +92122,7 @@ in
       sources."@apollographql/apollo-tools-0.5.4"
       sources."@apollographql/graphql-playground-html-1.6.29"
       sources."@babel/code-frame-7.21.4"
-      sources."@babel/compat-data-7.21.5"
+      sources."@babel/compat-data-7.21.7"
       (sources."@babel/core-7.21.5" // {
         dependencies = [
           sources."semver-6.3.0"
@@ -92285,7 +92330,7 @@ in
       })
       sources."@types/long-4.0.2"
       sources."@types/mime-3.0.1"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/normalize-package-data-2.4.1"
       sources."@types/qs-6.9.7"
       sources."@types/range-parser-1.2.4"
@@ -93438,7 +93483,7 @@ in
       sources."@types/minimist-1.2.2"
       sources."@types/ms-0.7.31"
       sources."@types/nlcst-1.0.0"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/normalize-package-data-2.4.1"
       sources."@types/supports-color-8.1.1"
       sources."@types/unist-2.0.6"
@@ -93506,7 +93551,7 @@ in
           sources."type-fest-1.4.0"
         ];
       })
-      sources."cuss-2.1.0"
+      sources."cuss-2.2.0"
       sources."debug-4.3.4"
       sources."decamelize-6.0.0"
       (sources."decamelize-keys-1.1.1" // {
@@ -93938,7 +93983,7 @@ in
     dependencies = [
       sources."@ampproject/remapping-2.2.1"
       sources."@babel/code-frame-7.21.4"
-      sources."@babel/compat-data-7.21.5"
+      sources."@babel/compat-data-7.21.7"
       sources."@babel/core-7.21.5"
       sources."@babel/generator-7.21.5"
       sources."@babel/helper-compilation-targets-7.21.5"
@@ -94288,7 +94333,7 @@ in
     dependencies = [
       sources."@types/glob-7.2.0"
       sources."@types/minimatch-5.1.2"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."balanced-match-1.0.2"
       sources."brace-expansion-1.1.11"
       sources."chromium-pickle-js-0.2.0"
@@ -94444,7 +94489,7 @@ in
     };
     dependencies = [
       sources."@tootallnate/once-1.1.2"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/yauzl-2.10.0"
       sources."acorn-8.8.2"
       sources."acorn-walk-8.2.0"
@@ -94501,7 +94546,7 @@ in
       sources."dom-serializer-2.0.0"
       sources."domelementtype-2.3.0"
       sources."domhandler-5.0.3"
-      sources."domutils-3.0.1"
+      sources."domutils-3.1.0"
       sources."emoji-regex-8.0.0"
       (sources."encoding-0.1.13" // {
         dependencies = [
@@ -95117,10 +95162,10 @@ in
   balanceofsatoshis = nodeEnv.buildNodePackage {
     name = "balanceofsatoshis";
     packageName = "balanceofsatoshis";
-    version = "15.2.2";
+    version = "15.3.0";
     src = fetchurl {
-      url = "https://registry.npmjs.org/balanceofsatoshis/-/balanceofsatoshis-15.2.2.tgz";
-      sha512 = "qUcRn6YLu699amCrD2LNhTzu1Q5L0NZvyPd0E1rrqAwQC5jocpsUNUAYSexbnul764nyibe4f3ENc3qlX1FJfQ==";
+      url = "https://registry.npmjs.org/balanceofsatoshis/-/balanceofsatoshis-15.3.0.tgz";
+      sha512 = "tx83JW/nacPbIPyPBxkA5n5koSfDYpIKxqrh/HGxg0jBWClbGnY84zH4hzQ3MfM8hBRFa56QYI+De+gjeCbL0A==";
     };
     dependencies = [
       (sources."@alexbosworth/caporal-1.4.4" // {
@@ -95172,7 +95217,7 @@ in
       sources."@types/express-serve-static-core-4.17.34"
       sources."@types/long-4.0.2"
       sources."@types/mime-1.3.2"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/qs-6.9.7"
       sources."@types/range-parser-1.2.4"
       sources."@types/request-2.48.8"
@@ -95316,7 +95361,9 @@ in
       sources."get-intrinsic-1.2.0"
       (sources."goldengate-12.0.5" // {
         dependencies = [
+          sources."colorette-2.0.19"
           sources."ln-service-54.10.5"
+          sources."ln-sync-4.3.2"
         ];
       })
       (sources."grammy-1.16.0" // {
@@ -95418,20 +95465,15 @@ in
           sources."ws-8.11.0"
         ];
       })
-      (sources."ln-service-56.1.0" // {
+      (sources."ln-service-56.2.0" // {
         dependencies = [
           sources."@grpc/grpc-js-1.8.14"
-          sources."@types/node-18.16.1"
-          sources."lightning-9.1.0"
+          sources."@types/node-18.16.2"
+          sources."lightning-9.2.1"
           sources."type-fest-3.9.0"
         ];
       })
-      (sources."ln-sync-4.3.2" // {
-        dependencies = [
-          sources."colorette-2.0.19"
-          sources."ln-service-54.10.5"
-        ];
-      })
+      sources."ln-sync-5.1.0"
       (sources."ln-telegram-4.6.1" // {
         dependencies = [
           sources."@grammyjs/types-2.12.1"
@@ -95533,7 +95575,26 @@ in
       sources."os-shim-0.1.3"
       sources."os-tmpdir-1.0.2"
       sources."p2tr-1.3.3"
-      sources."paid-services-5.0.1"
+      (sources."paid-services-5.0.1" // {
+        dependencies = [
+          sources."@grpc/grpc-js-1.8.14"
+          sources."@grpc/proto-loader-0.7.5"
+          sources."@types/node-18.16.1"
+          sources."colorette-2.0.19"
+          sources."lightning-9.1.0"
+          sources."ln-service-56.1.0"
+          (sources."ln-sync-4.3.2" // {
+            dependencies = [
+              sources."@grpc/grpc-js-1.8.12"
+              sources."@types/node-18.15.0"
+              sources."lightning-7.1.4"
+              sources."ln-service-54.10.5"
+              sources."type-fest-3.6.1"
+            ];
+          })
+          sources."type-fest-3.9.0"
+        ];
+      })
       sources."parseurl-1.3.3"
       sources."path-to-regexp-0.1.7"
       sources."pinkie-2.0.4"
@@ -96138,7 +96199,7 @@ in
       sources."@socket.io/component-emitter-3.1.0"
       sources."@types/cookie-0.4.1"
       sources."@types/cors-2.8.13"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."accepts-1.3.8"
       sources."ansi-regex-5.0.1"
       sources."ansi-styles-4.3.0"
@@ -96815,7 +96876,7 @@ in
       sources."@protobufjs/pool-1.1.0"
       sources."@protobufjs/utf8-1.1.0"
       sources."@types/long-4.0.2"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."addr-to-ip-port-1.5.4"
       sources."airplay-js-0.2.16"
       sources."ajv-6.12.6"
@@ -97971,7 +98032,7 @@ in
       sources."camelcase-6.3.0"
       sources."case-1.6.3"
       sources."cdk8s-2.7.56"
-      sources."cdk8s-plus-25-2.7.11"
+      sources."cdk8s-plus-25-2.7.12"
       sources."chalk-4.1.2"
       sources."chardet-0.7.0"
       sources."clean-stack-2.2.0"
@@ -98255,7 +98316,7 @@ in
     dependencies = [
       sources."@ampproject/remapping-2.2.1"
       sources."@babel/code-frame-7.21.4"
-      sources."@babel/compat-data-7.21.5"
+      sources."@babel/compat-data-7.21.7"
       (sources."@babel/core-7.21.5" // {
         dependencies = [
           sources."semver-6.3.0"
@@ -98394,19 +98455,19 @@ in
       sources."@sinclair/typebox-0.25.24"
       sources."@sinonjs/commons-2.0.0"
       sources."@sinonjs/fake-timers-10.0.2"
-      sources."@swc/core-1.3.55"
-      sources."@swc/core-darwin-arm64-1.3.55"
-      sources."@swc/core-darwin-x64-1.3.55"
-      sources."@swc/core-linux-arm-gnueabihf-1.3.55"
-      sources."@swc/core-linux-arm64-gnu-1.3.55"
-      sources."@swc/core-linux-arm64-musl-1.3.55"
-      sources."@swc/core-linux-x64-gnu-1.3.55"
-      sources."@swc/core-linux-x64-musl-1.3.55"
-      sources."@swc/core-win32-arm64-msvc-1.3.55"
-      sources."@swc/core-win32-ia32-msvc-1.3.55"
-      sources."@swc/core-win32-x64-msvc-1.3.55"
+      sources."@swc/core-1.3.56"
+      sources."@swc/core-darwin-arm64-1.3.56"
+      sources."@swc/core-darwin-x64-1.3.56"
+      sources."@swc/core-linux-arm-gnueabihf-1.3.56"
+      sources."@swc/core-linux-arm64-gnu-1.3.56"
+      sources."@swc/core-linux-arm64-musl-1.3.56"
+      sources."@swc/core-linux-x64-gnu-1.3.56"
+      sources."@swc/core-linux-x64-musl-1.3.56"
+      sources."@swc/core-win32-arm64-msvc-1.3.56"
+      sources."@swc/core-win32-ia32-msvc-1.3.56"
+      sources."@swc/core-win32-x64-msvc-1.3.56"
       sources."@swc/helpers-0.5.1"
-      sources."@swc/wasm-1.3.55"
+      sources."@swc/wasm-1.3.56"
       sources."@tsconfig/node10-1.0.9"
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
@@ -98419,7 +98480,7 @@ in
       sources."@types/istanbul-lib-coverage-2.0.4"
       sources."@types/istanbul-lib-report-3.0.0"
       sources."@types/istanbul-reports-3.0.1"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/prettier-2.7.2"
       sources."@types/prop-types-15.7.5"
       sources."@types/react-18.2.0"
@@ -98524,7 +98585,7 @@ in
       sources."diff-sequences-29.4.3"
       (sources."downlevel-dts-0.11.0" // {
         dependencies = [
-          sources."typescript-5.1.0-dev.20230428"
+          sources."typescript-5.1.0-dev.20230429"
         ];
       })
       sources."electron-to-chromium-1.4.377"
@@ -100325,7 +100386,7 @@ in
     dependencies = [
       sources."@ampproject/remapping-2.2.1"
       sources."@babel/code-frame-7.21.4"
-      sources."@babel/compat-data-7.21.5"
+      sources."@babel/compat-data-7.21.7"
       sources."@babel/core-7.21.5"
       sources."@babel/generator-7.21.5"
       sources."@babel/helper-compilation-targets-7.21.5"
@@ -100566,7 +100627,7 @@ in
       sources."postcss-safe-parser-4.0.2"
       sources."postcss-sass-0.4.4"
       sources."postcss-scss-2.1.1"
-      sources."postcss-selector-parser-6.0.11"
+      sources."postcss-selector-parser-6.0.12"
       sources."postcss-syntax-0.36.2"
       sources."postcss-value-parser-4.2.0"
       sources."punycode-2.3.0"
@@ -102537,7 +102598,7 @@ in
       sources."@cycle/run-3.4.0"
       sources."@cycle/time-0.10.1"
       sources."@types/cookiejar-2.1.2"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/superagent-3.8.2"
       sources."ansi-escapes-3.2.0"
       sources."ansi-regex-2.1.1"
@@ -104084,7 +104145,7 @@ in
       sources."@types/cacheable-request-6.0.3"
       sources."@types/http-cache-semantics-4.0.1"
       sources."@types/keyv-3.1.4"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/responselike-1.0.0"
       sources."@types/yauzl-2.10.0"
       sources."abbrev-1.1.1"
@@ -105090,7 +105151,7 @@ in
     dependencies = [
       sources."@ampproject/remapping-2.2.1"
       sources."@babel/code-frame-7.21.4"
-      sources."@babel/compat-data-7.21.5"
+      sources."@babel/compat-data-7.21.7"
       (sources."@babel/core-7.21.5" // {
         dependencies = [
           sources."semver-6.3.0"
@@ -105579,23 +105640,23 @@ in
       })
       sources."@sindresorhus/is-0.14.0"
       sources."@sqltools/formatter-1.2.5"
-      (sources."@swc/core-1.3.55" // {
+      (sources."@swc/core-1.3.56" // {
         dependencies = [
           sources."@swc/helpers-0.5.1"
         ];
       })
-      sources."@swc/core-darwin-arm64-1.3.55"
-      sources."@swc/core-darwin-x64-1.3.55"
-      sources."@swc/core-linux-arm-gnueabihf-1.3.55"
-      sources."@swc/core-linux-arm64-gnu-1.3.55"
-      sources."@swc/core-linux-arm64-musl-1.3.55"
-      sources."@swc/core-linux-x64-gnu-1.3.55"
-      sources."@swc/core-linux-x64-musl-1.3.55"
-      sources."@swc/core-win32-arm64-msvc-1.3.55"
-      sources."@swc/core-win32-ia32-msvc-1.3.55"
-      sources."@swc/core-win32-x64-msvc-1.3.55"
+      sources."@swc/core-darwin-arm64-1.3.56"
+      sources."@swc/core-darwin-x64-1.3.56"
+      sources."@swc/core-linux-arm-gnueabihf-1.3.56"
+      sources."@swc/core-linux-arm64-gnu-1.3.56"
+      sources."@swc/core-linux-arm64-musl-1.3.56"
+      sources."@swc/core-linux-x64-gnu-1.3.56"
+      sources."@swc/core-linux-x64-musl-1.3.56"
+      sources."@swc/core-win32-arm64-msvc-1.3.56"
+      sources."@swc/core-win32-ia32-msvc-1.3.56"
+      sources."@swc/core-win32-x64-msvc-1.3.56"
       sources."@swc/helpers-0.4.14"
-      sources."@swc/wasm-1.3.55"
+      sources."@swc/wasm-1.3.56"
       sources."@szmarczak/http-timer-1.1.2"
       sources."@tediousjs/connection-string-0.4.2"
       sources."@tokenizer/token-0.3.0"
@@ -107440,7 +107501,7 @@ in
       sources."@types/mime-1.3.2"
       sources."@types/minimatch-5.1.2"
       sources."@types/minimist-1.2.2"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/normalize-package-data-2.4.1"
       sources."@types/parse-json-4.0.0"
       sources."@types/q-1.5.5"
@@ -109035,7 +109096,7 @@ in
           sources."source-map-0.6.1"
         ];
       })
-      sources."postcss-selector-parser-6.0.11"
+      sources."postcss-selector-parser-6.0.12"
       (sources."postcss-svgo-4.0.3" // {
         dependencies = [
           sources."picocolors-0.2.1"
@@ -109993,7 +110054,7 @@ in
     dependencies = [
       sources."@ampproject/remapping-2.2.1"
       sources."@babel/code-frame-7.10.4"
-      sources."@babel/compat-data-7.21.5"
+      sources."@babel/compat-data-7.21.7"
       (sources."@babel/core-7.21.5" // {
         dependencies = [
           sources."@babel/code-frame-7.21.4"
@@ -110358,7 +110419,7 @@ in
       sources."@types/keyv-3.1.4"
       sources."@types/mime-1.3.2"
       sources."@types/minimatch-5.1.2"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/qs-6.9.7"
       sources."@types/range-parser-1.2.4"
       sources."@types/responselike-1.0.0"
@@ -111151,7 +111212,7 @@ in
       sources."postcss-ordered-values-5.1.3"
       sources."postcss-reduce-initial-5.1.2"
       sources."postcss-reduce-transforms-5.1.0"
-      sources."postcss-selector-parser-6.0.11"
+      sources."postcss-selector-parser-6.0.12"
       sources."postcss-svgo-5.1.0"
       sources."postcss-unique-selectors-5.1.1"
       sources."postcss-value-parser-4.2.0"
@@ -111553,7 +111614,7 @@ in
     dependencies = [
       sources."@ampproject/remapping-2.2.1"
       sources."@babel/code-frame-7.21.4"
-      sources."@babel/compat-data-7.21.5"
+      sources."@babel/compat-data-7.21.7"
       sources."@babel/core-7.21.5"
       sources."@babel/generator-7.21.5"
       sources."@babel/helper-annotate-as-pure-7.18.6"
@@ -111591,7 +111652,7 @@ in
         ];
       })
       sources."@types/minimist-1.2.2"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/normalize-package-data-2.4.1"
       sources."@types/prop-types-15.7.5"
       sources."@types/react-18.2.0"
@@ -112305,7 +112366,7 @@ in
       sources."@types/markdown-it-12.2.3"
       sources."@types/mdurl-1.0.2"
       sources."@types/minimatch-5.1.2"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/rimraf-3.0.2"
       sources."@types/triple-beam-1.3.2"
       sources."abbrev-1.1.1"
@@ -113371,7 +113432,7 @@ in
       sources."@types/atob-2.1.2"
       sources."@types/bn.js-5.1.1"
       sources."@types/inquirer-6.5.0"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/pbkdf2-3.1.0"
       sources."@types/secp256k1-4.0.3"
       sources."@types/through-0.0.30"
@@ -114082,7 +114143,7 @@ in
       sources."@trufflesuite/uws-js-unofficial-20.10.0-unofficial.2"
       sources."@types/bn.js-5.1.1"
       sources."@types/lru-cache-5.1.1"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/seedrandom-3.0.1"
       sources."abstract-level-1.0.3"
       (sources."abstract-leveldown-7.2.0" // {
@@ -114130,7 +114191,7 @@ in
     dependencies = [
       sources."@ampproject/remapping-2.2.1"
       sources."@babel/code-frame-7.21.4"
-      sources."@babel/compat-data-7.21.5"
+      sources."@babel/compat-data-7.21.7"
       (sources."@babel/core-7.21.5" // {
         dependencies = [
           sources."semver-6.3.0"
@@ -114214,7 +114275,7 @@ in
       sources."@types/common-tags-1.8.1"
       sources."@types/http-cache-semantics-4.0.1"
       sources."@types/keyv-3.1.4"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/node-fetch-2.6.3"
       sources."@types/responselike-1.0.0"
       sources."@types/yoga-layout-1.9.2"
@@ -115368,24 +115429,29 @@ in
   "@gitbeaker/cli" = nodeEnv.buildNodePackage {
     name = "_at_gitbeaker_slash_cli";
     packageName = "@gitbeaker/cli";
-    version = "37.1.0";
+    version = "38.1.0";
     src = fetchurl {
-      url = "https://registry.npmjs.org/@gitbeaker/cli/-/cli-37.1.0.tgz";
-      sha512 = "HLDObnCrBDqjgykp2O/hH+UrdUu5K3qyhz/khKvxV7u9rp37Ei6hraHX9Wgop3oEvkijTvwqLRd1FSZCyOZh7Q==";
+      url = "https://registry.npmjs.org/@gitbeaker/cli/-/cli-38.1.0.tgz";
+      sha512 = "Jn/RRHmiFafCIFVDq5oR43bPXQKnuyH1rF0XnvL9X3NigY2if5Mt9a5rQvu9vPOY4es/m4ujZcX40Z8NKu8+Ig==";
     };
     dependencies = [
-      sources."@gitbeaker/core-37.1.0"
-      sources."@gitbeaker/requester-utils-37.1.0"
-      sources."@gitbeaker/rest-37.1.0"
+      sources."@gitbeaker/core-38.1.0"
+      sources."@gitbeaker/requester-utils-38.1.0"
+      sources."@gitbeaker/rest-38.1.0"
+      sources."ansi-styles-4.3.0"
       sources."call-bind-1.0.2"
-      sources."chalk-5.2.0"
+      sources."chalk-4.1.2"
+      sources."color-convert-2.0.1"
+      sources."color-name-1.1.4"
       sources."function-bind-1.1.1"
       sources."get-intrinsic-1.2.0"
       sources."has-1.0.3"
+      sources."has-flag-4.0.0"
       sources."has-symbols-1.0.3"
       sources."object-inspect-1.12.3"
       sources."qs-6.11.1"
       sources."side-channel-1.0.4"
+      sources."supports-color-7.2.0"
       sources."sywac-1.3.0"
       sources."xcase-2.0.1"
     ];
@@ -116321,7 +116387,7 @@ in
       sources."dom-serializer-2.0.0"
       sources."domelementtype-2.3.0"
       sources."domhandler-5.0.3"
-      sources."domutils-3.0.1"
+      sources."domutils-3.1.0"
       sources."encoding-0.1.13"
       sources."entities-4.5.0"
       sources."grammarly-richtext-encoder-0.0.0"
@@ -116490,7 +116556,7 @@ in
       sources."@nodelib/fs.walk-1.2.8"
       sources."@sindresorhus/is-0.14.0"
       sources."@szmarczak/http-timer-1.1.2"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/parse-json-4.0.0"
       sources."@types/websocket-1.0.2"
       sources."abort-controller-3.0.0"
@@ -117002,7 +117068,7 @@ in
       sources."@peculiar/json-schema-1.1.12"
       sources."@peculiar/webcrypto-1.4.3"
       sources."@repeaterjs/repeater-3.0.4"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/parse-json-4.0.0"
       sources."@types/ws-8.5.4"
       sources."@vue/compiler-core-3.2.47"
@@ -117269,7 +117335,7 @@ in
       sources."@peculiar/webcrypto-1.4.3"
       sources."@repeaterjs/repeater-3.0.4"
       sources."@types/json-schema-7.0.9"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/ws-8.5.4"
       sources."@whatwg-node/events-0.0.3"
       sources."@whatwg-node/fetch-0.8.8"
@@ -119798,7 +119864,7 @@ in
       sources."@protobufjs/pool-1.1.0"
       sources."@protobufjs/utf8-1.1.0"
       sources."@selderee/plugin-htmlparser2-0.11.0"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       (sources."@types/node-fetch-2.6.3" // {
         dependencies = [
           sources."form-data-3.0.1"
@@ -119860,7 +119926,7 @@ in
       sources."domelementtype-2.3.0"
       sources."domhandler-5.0.3"
       sources."domino-2.1.6"
-      sources."domutils-3.0.1"
+      sources."domutils-3.1.0"
       sources."ecc-jsbn-0.1.2"
       (sources."editorconfig-0.15.3" // {
         dependencies = [
@@ -120719,7 +120785,7 @@ in
       })
       sources."@tootallnate/once-2.0.0"
       sources."@types/nanoid-3.0.0"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/ws-8.5.4"
       sources."abab-2.0.6"
       sources."abbrev-1.1.1"
@@ -123189,7 +123255,7 @@ in
       sources."@socket.io/component-emitter-3.1.0"
       sources."@types/cookie-0.4.1"
       sources."@types/cors-2.8.13"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."accepts-1.3.8"
       sources."ansi-regex-5.0.1"
       sources."ansi-styles-4.3.0"
@@ -123366,7 +123432,7 @@ in
       sources."@ampproject/remapping-2.2.1"
       sources."@babel/cli-7.21.5"
       sources."@babel/code-frame-7.21.4"
-      sources."@babel/compat-data-7.21.5"
+      sources."@babel/compat-data-7.21.7"
       (sources."@babel/core-7.21.5" // {
         dependencies = [
           sources."semver-6.3.0"
@@ -124726,17 +124792,17 @@ in
       sources."@swc-node/core-1.10.3"
       sources."@swc-node/register-1.6.5"
       sources."@swc-node/sourcemap-support-0.3.0"
-      sources."@swc/core-1.3.55"
-      sources."@swc/core-darwin-arm64-1.3.55"
-      sources."@swc/core-darwin-x64-1.3.55"
-      sources."@swc/core-linux-arm-gnueabihf-1.3.55"
-      sources."@swc/core-linux-arm64-gnu-1.3.55"
-      sources."@swc/core-linux-arm64-musl-1.3.55"
-      sources."@swc/core-linux-x64-gnu-1.3.55"
-      sources."@swc/core-linux-x64-musl-1.3.55"
-      sources."@swc/core-win32-arm64-msvc-1.3.55"
-      sources."@swc/core-win32-ia32-msvc-1.3.55"
-      sources."@swc/core-win32-x64-msvc-1.3.55"
+      sources."@swc/core-1.3.56"
+      sources."@swc/core-darwin-arm64-1.3.56"
+      sources."@swc/core-darwin-x64-1.3.56"
+      sources."@swc/core-linux-arm-gnueabihf-1.3.56"
+      sources."@swc/core-linux-arm64-gnu-1.3.56"
+      sources."@swc/core-linux-arm64-musl-1.3.56"
+      sources."@swc/core-linux-x64-gnu-1.3.56"
+      sources."@swc/core-linux-x64-musl-1.3.56"
+      sources."@swc/core-win32-arm64-msvc-1.3.56"
+      sources."@swc/core-win32-ia32-msvc-1.3.56"
+      sources."@swc/core-win32-x64-msvc-1.3.56"
       sources."@swc/helpers-0.5.1"
       sources."@tootallnate/once-2.0.0"
       sources."@tufjs/canonical-json-1.0.0"
@@ -125417,7 +125483,7 @@ in
           sources."p-locate-4.1.0"
         ];
       })
-      sources."postcss-selector-parser-6.0.11"
+      sources."postcss-selector-parser-6.0.12"
       (sources."pretty-format-29.4.3" // {
         dependencies = [
           sources."ansi-styles-5.2.0"
@@ -126601,7 +126667,7 @@ in
       sources."@types/commander-2.12.2"
       sources."@types/diff-3.5.5"
       sources."@types/get-stdin-5.0.1"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."commander-2.20.3"
       sources."diff-3.5.0"
       sources."get-stdin-5.0.1"
@@ -126983,7 +127049,7 @@ in
       sources."dom-serializer-2.0.0"
       sources."domelementtype-2.3.0"
       sources."domhandler-5.0.3"
-      sources."domutils-3.0.1"
+      sources."domutils-3.1.0"
       sources."entities-4.5.0"
       sources."html-link-extractor-1.0.5"
       sources."htmlparser2-8.0.2"
@@ -127022,7 +127088,7 @@ in
     src = ../../applications/editors/vim/plugins/markdown-preview-nvim;
     dependencies = [
       sources."@babel/code-frame-7.21.4"
-      sources."@babel/compat-data-7.21.5"
+      sources."@babel/compat-data-7.21.7"
       (sources."@babel/core-7.0.0" // {
         dependencies = [
           sources."debug-3.2.7"
@@ -128509,7 +128575,7 @@ in
         ];
       })
       sources."@puppeteer/browsers-0.5.0"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/yauzl-2.10.0"
       sources."agent-base-6.0.2"
       sources."ansi-regex-5.0.1"
@@ -128940,7 +129006,7 @@ in
       sources."@types/istanbul-lib-coverage-2.0.4"
       sources."@types/istanbul-lib-report-3.0.0"
       sources."@types/istanbul-reports-3.0.1"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/stack-utils-2.0.1"
       sources."@types/yargs-16.0.5"
       sources."@types/yargs-parser-21.0.0"
@@ -129884,7 +129950,7 @@ in
       sources."@types/cacheable-request-6.0.3"
       sources."@types/http-cache-semantics-4.0.1"
       sources."@types/keyv-3.1.4"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/responselike-1.0.0"
       sources."abbrev-1.1.1"
       sources."accepts-1.3.8"
@@ -130552,7 +130618,7 @@ in
       sources."@types/http-cache-semantics-4.0.1"
       sources."@types/keyv-3.1.4"
       sources."@types/minimist-1.2.2"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/normalize-package-data-2.4.1"
       sources."@types/parse-json-4.0.0"
       sources."@types/responselike-1.0.0"
@@ -131784,7 +131850,7 @@ in
       sources."@types/es-aggregate-error-1.0.2"
       sources."@types/estree-0.0.39"
       sources."@types/json-schema-7.0.11"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/urijs-1.19.19"
       sources."abort-controller-3.0.0"
       sources."acorn-8.8.2"
@@ -132181,7 +132247,7 @@ in
     dependencies = [
       sources."@ampproject/remapping-2.2.1"
       sources."@babel/code-frame-7.21.4"
-      sources."@babel/compat-data-7.21.5"
+      sources."@babel/compat-data-7.21.7"
       (sources."@babel/core-7.21.5" // {
         dependencies = [
           sources."json5-2.2.3"
@@ -132956,7 +133022,7 @@ in
       sources."postcss-ordered-values-4.1.2"
       sources."postcss-reduce-initial-4.0.3"
       sources."postcss-reduce-transforms-4.0.2"
-      sources."postcss-selector-parser-6.0.11"
+      sources."postcss-selector-parser-6.0.12"
       sources."postcss-svgo-4.0.3"
       sources."postcss-unique-selectors-4.0.1"
       sources."postcss-value-parser-3.3.1"
@@ -133418,7 +133484,7 @@ in
       sources."domelementtype-2.3.0"
       sources."domexception-1.0.1"
       sources."domhandler-5.0.3"
-      sources."domutils-3.0.1"
+      sources."domutils-3.1.0"
       sources."dotenv-7.0.0"
       sources."dotenv-expand-5.1.0"
       sources."ecc-jsbn-0.1.2"
@@ -133570,7 +133636,7 @@ in
       sources."postcss-ordered-values-6.0.0"
       sources."postcss-reduce-initial-6.0.0"
       sources."postcss-reduce-transforms-6.0.0"
-      sources."postcss-selector-parser-6.0.11"
+      sources."postcss-selector-parser-6.0.12"
       (sources."postcss-svgo-6.0.0" // {
         dependencies = [
           sources."svgo-3.0.2"
@@ -135263,24 +135329,24 @@ in
       sources."@nodelib/fs.scandir-2.1.5"
       sources."@nodelib/fs.stat-2.0.5"
       sources."@nodelib/fs.walk-1.2.8"
-      sources."@swc/core-1.3.55"
-      sources."@swc/core-darwin-arm64-1.3.55"
-      sources."@swc/core-darwin-x64-1.3.55"
-      sources."@swc/core-linux-arm-gnueabihf-1.3.55"
-      sources."@swc/core-linux-arm64-gnu-1.3.55"
-      sources."@swc/core-linux-arm64-musl-1.3.55"
-      sources."@swc/core-linux-x64-gnu-1.3.55"
-      sources."@swc/core-linux-x64-musl-1.3.55"
-      sources."@swc/core-win32-arm64-msvc-1.3.55"
-      sources."@swc/core-win32-ia32-msvc-1.3.55"
-      sources."@swc/core-win32-x64-msvc-1.3.55"
+      sources."@swc/core-1.3.56"
+      sources."@swc/core-darwin-arm64-1.3.56"
+      sources."@swc/core-darwin-x64-1.3.56"
+      sources."@swc/core-linux-arm-gnueabihf-1.3.56"
+      sources."@swc/core-linux-arm64-gnu-1.3.56"
+      sources."@swc/core-linux-arm64-musl-1.3.56"
+      sources."@swc/core-linux-x64-gnu-1.3.56"
+      sources."@swc/core-linux-x64-musl-1.3.56"
+      sources."@swc/core-win32-arm64-msvc-1.3.56"
+      sources."@swc/core-win32-ia32-msvc-1.3.56"
+      sources."@swc/core-win32-x64-msvc-1.3.56"
       sources."@swc/helpers-0.5.1"
-      sources."@swc/wasm-1.3.55"
+      sources."@swc/wasm-1.3.56"
       sources."@tsconfig/node10-1.0.9"
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.3"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."acorn-8.8.2"
       sources."acorn-walk-8.2.0"
       sources."ansi-regex-5.0.1"
@@ -135531,7 +135597,7 @@ in
     dependencies = [
       sources."@ampproject/remapping-2.2.1"
       sources."@babel/code-frame-7.21.4"
-      sources."@babel/compat-data-7.21.5"
+      sources."@babel/compat-data-7.21.7"
       sources."@babel/core-7.21.5"
       sources."@babel/generator-7.21.5"
       sources."@babel/helper-compilation-targets-7.21.5"
@@ -136260,19 +136326,19 @@ in
           sources."typescript-4.9.4"
         ];
       })
-      sources."@swc/core-1.3.55"
-      sources."@swc/core-darwin-arm64-1.3.55"
-      sources."@swc/core-darwin-x64-1.3.55"
-      sources."@swc/core-linux-arm-gnueabihf-1.3.55"
-      sources."@swc/core-linux-arm64-gnu-1.3.55"
-      sources."@swc/core-linux-arm64-musl-1.3.55"
-      sources."@swc/core-linux-x64-gnu-1.3.55"
-      sources."@swc/core-linux-x64-musl-1.3.55"
-      sources."@swc/core-win32-arm64-msvc-1.3.55"
-      sources."@swc/core-win32-ia32-msvc-1.3.55"
-      sources."@swc/core-win32-x64-msvc-1.3.55"
+      sources."@swc/core-1.3.56"
+      sources."@swc/core-darwin-arm64-1.3.56"
+      sources."@swc/core-darwin-x64-1.3.56"
+      sources."@swc/core-linux-arm-gnueabihf-1.3.56"
+      sources."@swc/core-linux-arm64-gnu-1.3.56"
+      sources."@swc/core-linux-arm64-musl-1.3.56"
+      sources."@swc/core-linux-x64-gnu-1.3.56"
+      sources."@swc/core-linux-x64-musl-1.3.56"
+      sources."@swc/core-win32-arm64-msvc-1.3.56"
+      sources."@swc/core-win32-ia32-msvc-1.3.56"
+      sources."@swc/core-win32-x64-msvc-1.3.56"
       sources."@swc/helpers-0.5.1"
-      sources."@swc/wasm-1.3.55"
+      sources."@swc/wasm-1.3.56"
       sources."@tsconfig/node10-1.0.9"
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
@@ -136521,7 +136587,7 @@ in
       sources."@ampproject/remapping-2.2.1"
       sources."@babel/cli-7.21.5"
       sources."@babel/code-frame-7.21.4"
-      sources."@babel/compat-data-7.21.5"
+      sources."@babel/compat-data-7.21.7"
       (sources."@babel/core-7.21.5" // {
         dependencies = [
           sources."semver-6.3.0"
@@ -136671,7 +136737,7 @@ in
       sources."@types/glob-7.2.0"
       sources."@types/json-schema-7.0.11"
       sources."@types/minimatch-5.1.2"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/parse-json-4.0.0"
       sources."@types/prop-types-15.7.5"
       sources."@types/q-1.5.5"
@@ -137755,7 +137821,7 @@ in
           sources."postcss-value-parser-3.3.1"
         ];
       })
-      sources."postcss-selector-parser-6.0.11"
+      sources."postcss-selector-parser-6.0.12"
       (sources."postcss-svgo-4.0.3" // {
         dependencies = [
           sources."postcss-value-parser-3.3.1"
@@ -139488,10 +139554,10 @@ in
   rollup = nodeEnv.buildNodePackage {
     name = "rollup";
     packageName = "rollup";
-    version = "3.21.0";
+    version = "3.21.1";
     src = fetchurl {
-      url = "https://registry.npmjs.org/rollup/-/rollup-3.21.0.tgz";
-      sha512 = "ANPhVcyeHvYdQMUyCbczy33nbLzI7RzrBje4uvNiTDJGIMtlKoOStmympwr9OtS1LZxiDmE2wvxHyVhoLtf1KQ==";
+      url = "https://registry.npmjs.org/rollup/-/rollup-3.21.1.tgz";
+      sha512 = "GpUgqWCw56OSiBKf7lcAITstYiBV1/EKaKYPl9r8HgAxc6/qYAVw1PaHWnvHWFziRaf4HsVCDLq/IGtBi1K/Zw==";
     };
     dependencies = [
       sources."fsevents-2.3.2"
@@ -139629,7 +139695,7 @@ in
       sources."dom-serializer-2.0.0"
       sources."domelementtype-2.3.0"
       sources."domhandler-5.0.3"
-      sources."domutils-3.0.1"
+      sources."domutils-3.1.0"
       sources."emoji-regex-8.0.0"
       sources."end-of-stream-1.4.4"
       sources."entities-4.5.0"
@@ -140228,7 +140294,7 @@ in
       sources."@types/http-cache-semantics-4.0.1"
       sources."@types/keyv-3.1.4"
       sources."@types/lodash-4.14.194"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/responselike-1.0.0"
       sources."adm-zip-0.5.10"
       sources."agent-base-6.0.2"
@@ -141432,7 +141498,7 @@ in
       sources."@socket.io/component-emitter-3.1.0"
       sources."@types/cookie-0.4.1"
       sources."@types/cors-2.8.13"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."accepts-1.3.8"
       sources."base64id-2.0.0"
       sources."bufferutil-4.0.7"
@@ -143681,7 +143747,7 @@ in
       sources."postcss-media-query-parser-0.2.3"
       sources."postcss-resolve-nested-selector-0.1.1"
       sources."postcss-safe-parser-6.0.0"
-      sources."postcss-selector-parser-6.0.11"
+      sources."postcss-selector-parser-6.0.12"
       sources."postcss-value-parser-4.2.0"
       sources."punycode-2.3.0"
       sources."queue-microtask-1.2.3"
@@ -143906,7 +143972,7 @@ in
     dependencies = [
       sources."@ampproject/remapping-2.2.1"
       sources."@babel/code-frame-7.21.4"
-      sources."@babel/compat-data-7.21.5"
+      sources."@babel/compat-data-7.21.7"
       sources."@babel/core-7.21.5"
       sources."@babel/generator-7.21.5"
       sources."@babel/helper-compilation-targets-7.21.5"
@@ -143939,24 +144005,24 @@ in
       sources."@nodelib/fs.scandir-2.1.5"
       sources."@nodelib/fs.stat-2.0.5"
       sources."@nodelib/fs.walk-1.2.8"
-      sources."@swc/core-1.3.55"
-      sources."@swc/core-darwin-arm64-1.3.55"
-      sources."@swc/core-darwin-x64-1.3.55"
-      sources."@swc/core-linux-arm-gnueabihf-1.3.55"
-      sources."@swc/core-linux-arm64-gnu-1.3.55"
-      sources."@swc/core-linux-arm64-musl-1.3.55"
-      sources."@swc/core-linux-x64-gnu-1.3.55"
-      sources."@swc/core-linux-x64-musl-1.3.55"
-      sources."@swc/core-win32-arm64-msvc-1.3.55"
-      sources."@swc/core-win32-ia32-msvc-1.3.55"
-      sources."@swc/core-win32-x64-msvc-1.3.55"
+      sources."@swc/core-1.3.56"
+      sources."@swc/core-darwin-arm64-1.3.56"
+      sources."@swc/core-darwin-x64-1.3.56"
+      sources."@swc/core-linux-arm-gnueabihf-1.3.56"
+      sources."@swc/core-linux-arm64-gnu-1.3.56"
+      sources."@swc/core-linux-arm64-musl-1.3.56"
+      sources."@swc/core-linux-x64-gnu-1.3.56"
+      sources."@swc/core-linux-x64-musl-1.3.56"
+      sources."@swc/core-win32-arm64-msvc-1.3.56"
+      sources."@swc/core-win32-ia32-msvc-1.3.56"
+      sources."@swc/core-win32-x64-msvc-1.3.56"
       sources."@swc/helpers-0.5.1"
-      sources."@swc/wasm-1.3.55"
+      sources."@swc/wasm-1.3.56"
       sources."@tsconfig/node10-1.0.9"
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.3"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/pug-2.0.6"
       sources."acorn-8.8.2"
       sources."acorn-walk-8.2.0"
@@ -144157,7 +144223,7 @@ in
     dependencies = [
       sources."@ampproject/remapping-2.2.1"
       sources."@babel/code-frame-7.21.4"
-      sources."@babel/compat-data-7.21.5"
+      sources."@babel/compat-data-7.21.7"
       sources."@babel/core-7.21.5"
       sources."@babel/generator-7.21.5"
       sources."@babel/helper-compilation-targets-7.21.5"
@@ -144193,24 +144259,24 @@ in
       sources."@nodelib/fs.scandir-2.1.5"
       sources."@nodelib/fs.stat-2.0.5"
       sources."@nodelib/fs.walk-1.2.8"
-      sources."@swc/core-1.3.55"
-      sources."@swc/core-darwin-arm64-1.3.55"
-      sources."@swc/core-darwin-x64-1.3.55"
-      sources."@swc/core-linux-arm-gnueabihf-1.3.55"
-      sources."@swc/core-linux-arm64-gnu-1.3.55"
-      sources."@swc/core-linux-arm64-musl-1.3.55"
-      sources."@swc/core-linux-x64-gnu-1.3.55"
-      sources."@swc/core-linux-x64-musl-1.3.55"
-      sources."@swc/core-win32-arm64-msvc-1.3.55"
-      sources."@swc/core-win32-ia32-msvc-1.3.55"
-      sources."@swc/core-win32-x64-msvc-1.3.55"
+      sources."@swc/core-1.3.56"
+      sources."@swc/core-darwin-arm64-1.3.56"
+      sources."@swc/core-darwin-x64-1.3.56"
+      sources."@swc/core-linux-arm-gnueabihf-1.3.56"
+      sources."@swc/core-linux-arm64-gnu-1.3.56"
+      sources."@swc/core-linux-arm64-musl-1.3.56"
+      sources."@swc/core-linux-x64-gnu-1.3.56"
+      sources."@swc/core-linux-x64-musl-1.3.56"
+      sources."@swc/core-win32-arm64-msvc-1.3.56"
+      sources."@swc/core-win32-ia32-msvc-1.3.56"
+      sources."@swc/core-win32-x64-msvc-1.3.56"
       sources."@swc/helpers-0.5.1"
-      sources."@swc/wasm-1.3.55"
+      sources."@swc/wasm-1.3.56"
       sources."@tsconfig/node10-1.0.9"
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.3"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/pug-2.0.6"
       (sources."@vscode/emmet-helper-2.8.7" // {
         dependencies = [
@@ -144451,7 +144517,7 @@ in
       sources."dom-serializer-2.0.0"
       sources."domelementtype-2.3.0"
       sources."domhandler-5.0.3"
-      sources."domutils-3.0.1"
+      sources."domutils-3.1.0"
       sources."entities-4.5.0"
       sources."mdn-data-2.0.30"
       sources."nth-check-2.1.1"
@@ -145146,24 +145212,24 @@ in
       sources."@nodelib/fs.scandir-2.1.5"
       sources."@nodelib/fs.stat-2.0.5"
       sources."@nodelib/fs.walk-1.2.8"
-      sources."@swc/core-1.3.55"
-      sources."@swc/core-darwin-arm64-1.3.55"
-      sources."@swc/core-darwin-x64-1.3.55"
-      sources."@swc/core-linux-arm-gnueabihf-1.3.55"
-      sources."@swc/core-linux-arm64-gnu-1.3.55"
-      sources."@swc/core-linux-arm64-musl-1.3.55"
-      sources."@swc/core-linux-x64-gnu-1.3.55"
-      sources."@swc/core-linux-x64-musl-1.3.55"
-      sources."@swc/core-win32-arm64-msvc-1.3.55"
-      sources."@swc/core-win32-ia32-msvc-1.3.55"
-      sources."@swc/core-win32-x64-msvc-1.3.55"
+      sources."@swc/core-1.3.56"
+      sources."@swc/core-darwin-arm64-1.3.56"
+      sources."@swc/core-darwin-x64-1.3.56"
+      sources."@swc/core-linux-arm-gnueabihf-1.3.56"
+      sources."@swc/core-linux-arm64-gnu-1.3.56"
+      sources."@swc/core-linux-arm64-musl-1.3.56"
+      sources."@swc/core-linux-x64-gnu-1.3.56"
+      sources."@swc/core-linux-x64-musl-1.3.56"
+      sources."@swc/core-win32-arm64-msvc-1.3.56"
+      sources."@swc/core-win32-ia32-msvc-1.3.56"
+      sources."@swc/core-win32-x64-msvc-1.3.56"
       sources."@swc/helpers-0.5.1"
-      sources."@swc/wasm-1.3.55"
+      sources."@swc/wasm-1.3.56"
       sources."@tsconfig/node10-1.0.9"
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.3"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."acorn-8.8.2"
       sources."acorn-walk-8.2.0"
       sources."any-promise-1.3.0"
@@ -145230,7 +145296,7 @@ in
       sources."postcss-js-4.0.1"
       sources."postcss-load-config-4.0.1"
       sources."postcss-nested-6.0.1"
-      sources."postcss-selector-parser-6.0.11"
+      sources."postcss-selector-parser-6.0.12"
       sources."postcss-value-parser-4.2.0"
       sources."queue-microtask-1.2.3"
       sources."read-cache-1.0.0"
@@ -146902,7 +146968,7 @@ in
       sources."@types/cors-2.8.13"
       sources."@types/http-cache-semantics-4.0.1"
       sources."@types/keyv-3.1.4"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/responselike-1.0.0"
       sources."abbrev-1.1.1"
       sources."abstract-logging-2.0.1"
@@ -147304,7 +147370,7 @@ in
       sources."@types/cors-2.8.13"
       sources."@types/http-cache-semantics-4.0.1"
       sources."@types/keyv-3.1.4"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/responselike-1.0.0"
       sources."abbrev-1.1.1"
       sources."abstract-logging-2.0.1"
@@ -148376,7 +148442,7 @@ in
       sources."@types/cacheable-request-6.0.3"
       sources."@types/http-cache-semantics-4.0.1"
       sources."@types/keyv-3.1.4"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/responselike-1.0.0"
       sources."abbrev-1.1.1"
       sources."abstract-logging-2.0.1"
@@ -148844,7 +148910,7 @@ in
       sources."@types/cacheable-request-6.0.3"
       sources."@types/http-cache-semantics-4.0.1"
       sources."@types/keyv-3.1.4"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/responselike-1.0.0"
       sources."abbrev-1.1.1"
       sources."abstract-logging-2.0.1"
@@ -149743,7 +149809,7 @@ in
       sources."@types/cacheable-request-6.0.3"
       sources."@types/http-cache-semantics-4.0.1"
       sources."@types/keyv-3.1.4"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/responselike-1.0.0"
       sources."@xmldom/xmldom-0.8.7"
       sources."ajv-6.12.6"
@@ -150148,24 +150214,24 @@ in
       sources."@jridgewell/resolve-uri-3.1.1"
       sources."@jridgewell/sourcemap-codec-1.4.15"
       sources."@jridgewell/trace-mapping-0.3.9"
-      sources."@swc/core-1.3.55"
-      sources."@swc/core-darwin-arm64-1.3.55"
-      sources."@swc/core-darwin-x64-1.3.55"
-      sources."@swc/core-linux-arm-gnueabihf-1.3.55"
-      sources."@swc/core-linux-arm64-gnu-1.3.55"
-      sources."@swc/core-linux-arm64-musl-1.3.55"
-      sources."@swc/core-linux-x64-gnu-1.3.55"
-      sources."@swc/core-linux-x64-musl-1.3.55"
-      sources."@swc/core-win32-arm64-msvc-1.3.55"
-      sources."@swc/core-win32-ia32-msvc-1.3.55"
-      sources."@swc/core-win32-x64-msvc-1.3.55"
+      sources."@swc/core-1.3.56"
+      sources."@swc/core-darwin-arm64-1.3.56"
+      sources."@swc/core-darwin-x64-1.3.56"
+      sources."@swc/core-linux-arm-gnueabihf-1.3.56"
+      sources."@swc/core-linux-arm64-gnu-1.3.56"
+      sources."@swc/core-linux-arm64-musl-1.3.56"
+      sources."@swc/core-linux-x64-gnu-1.3.56"
+      sources."@swc/core-linux-x64-musl-1.3.56"
+      sources."@swc/core-win32-arm64-msvc-1.3.56"
+      sources."@swc/core-win32-ia32-msvc-1.3.56"
+      sources."@swc/core-win32-x64-msvc-1.3.56"
       sources."@swc/helpers-0.5.1"
-      sources."@swc/wasm-1.3.55"
+      sources."@swc/wasm-1.3.56"
       sources."@tsconfig/node10-1.0.9"
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.3"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."acorn-8.8.2"
       sources."acorn-walk-8.2.0"
       sources."arg-4.1.3"
@@ -150792,7 +150858,7 @@ in
       sources."@types/debug-4.1.7"
       sources."@types/is-empty-1.2.1"
       sources."@types/ms-0.7.31"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/supports-color-8.1.1"
       sources."@types/unist-2.0.6"
       sources."abbrev-2.0.0"
@@ -151227,7 +151293,7 @@ in
       sources."@adobe/css-tools-4.2.0"
       sources."@ampproject/remapping-2.2.1"
       sources."@babel/code-frame-7.21.4"
-      sources."@babel/compat-data-7.21.5"
+      sources."@babel/compat-data-7.21.7"
       (sources."@babel/core-7.21.5" // {
         dependencies = [
           sources."semver-6.3.0"
@@ -151475,19 +151541,19 @@ in
       sources."@rollup/pluginutils-4.2.1"
       sources."@sinclair/typebox-0.25.24"
       sources."@sindresorhus/is-4.6.0"
-      sources."@swc/core-1.3.55"
-      sources."@swc/core-darwin-arm64-1.3.55"
-      sources."@swc/core-darwin-x64-1.3.55"
-      sources."@swc/core-linux-arm-gnueabihf-1.3.55"
-      sources."@swc/core-linux-arm64-gnu-1.3.55"
-      sources."@swc/core-linux-arm64-musl-1.3.55"
-      sources."@swc/core-linux-x64-gnu-1.3.55"
-      sources."@swc/core-linux-x64-musl-1.3.55"
-      sources."@swc/core-win32-arm64-msvc-1.3.55"
-      sources."@swc/core-win32-ia32-msvc-1.3.55"
-      sources."@swc/core-win32-x64-msvc-1.3.55"
+      sources."@swc/core-1.3.56"
+      sources."@swc/core-darwin-arm64-1.3.56"
+      sources."@swc/core-darwin-x64-1.3.56"
+      sources."@swc/core-linux-arm-gnueabihf-1.3.56"
+      sources."@swc/core-linux-arm64-gnu-1.3.56"
+      sources."@swc/core-linux-arm64-musl-1.3.56"
+      sources."@swc/core-linux-x64-gnu-1.3.56"
+      sources."@swc/core-linux-x64-musl-1.3.56"
+      sources."@swc/core-win32-arm64-msvc-1.3.56"
+      sources."@swc/core-win32-ia32-msvc-1.3.56"
+      sources."@swc/core-win32-x64-msvc-1.3.56"
       sources."@swc/helpers-0.5.1"
-      sources."@swc/wasm-1.3.55"
+      sources."@swc/wasm-1.3.56"
       sources."@szmarczak/http-timer-4.0.6"
       sources."@tootallnate/once-1.1.2"
       sources."@ts-morph/common-0.11.1"
@@ -152126,7 +152192,7 @@ in
       sources."postcss-modules-local-by-default-4.0.0"
       sources."postcss-modules-scope-3.0.0"
       sources."postcss-modules-values-4.0.0"
-      sources."postcss-selector-parser-6.0.11"
+      sources."postcss-selector-parser-6.0.12"
       sources."postcss-value-parser-4.2.0"
       sources."prelude-ls-1.1.2"
       sources."prettier-2.7.1"
@@ -152188,7 +152254,7 @@ in
       sources."restore-cursor-3.1.0"
       sources."reusify-1.0.4"
       sources."rimraf-3.0.2"
-      sources."rollup-3.21.0"
+      sources."rollup-3.21.1"
       (sources."rollup-plugin-inject-3.0.2" // {
         dependencies = [
           sources."estree-walker-0.6.1"
@@ -152562,7 +152628,7 @@ in
       sources."path-is-absolute-1.0.1"
       sources."path-key-3.1.1"
       sources."path-parse-1.0.7"
-      sources."postcss-selector-parser-6.0.11"
+      sources."postcss-selector-parser-6.0.12"
       sources."prelude-ls-1.2.1"
       sources."prettier-2.8.8"
       sources."pug-error-2.0.0"
@@ -153132,7 +153198,7 @@ in
       sources."@starptech/rehype-webparser-0.10.0"
       sources."@starptech/webparser-0.10.0"
       sources."@szmarczak/http-timer-1.1.2"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/unist-2.0.6"
       sources."@types/vfile-3.0.2"
       sources."@types/vfile-message-2.0.0"
@@ -154286,7 +154352,7 @@ in
       sources."@szmarczak/http-timer-5.0.1"
       sources."@types/http-cache-semantics-4.0.1"
       sources."@types/minimatch-3.0.5"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/yauzl-2.10.0"
       sources."abort-controller-3.0.0"
       sources."accepts-1.3.8"
@@ -154429,7 +154495,7 @@ in
       sources."dom-serializer-2.0.0"
       sources."domelementtype-2.3.0"
       sources."domhandler-5.0.3"
-      sources."domutils-3.0.1"
+      sources."domutils-3.1.0"
       sources."dot-prop-6.0.1"
       sources."dtrace-provider-0.8.8"
       sources."eastasianwidth-0.2.0"
@@ -154949,7 +155015,7 @@ in
       sources."@types/eslint-scope-3.7.4"
       sources."@types/estree-1.0.1"
       sources."@types/json-schema-7.0.11"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@webassemblyjs/ast-1.11.5"
       sources."@webassemblyjs/floating-point-hex-parser-1.11.5"
       sources."@webassemblyjs/helper-api-error-1.11.5"
@@ -155050,7 +155116,7 @@ in
       sources."@types/eslint-scope-3.7.4"
       sources."@types/estree-1.0.1"
       sources."@types/json-schema-7.0.11"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@webassemblyjs/ast-1.11.5"
       sources."@webassemblyjs/floating-point-hex-parser-1.11.5"
       sources."@webassemblyjs/helper-api-error-1.11.5"
@@ -155201,7 +155267,7 @@ in
       sources."@types/http-proxy-1.17.11"
       sources."@types/json-schema-7.0.11"
       sources."@types/mime-1.3.2"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/qs-6.9.7"
       sources."@types/range-parser-1.2.4"
       sources."@types/retry-0.12.0"
@@ -155530,7 +155596,7 @@ in
       sources."@types/eslint-scope-3.7.4"
       sources."@types/estree-1.0.1"
       sources."@types/json-schema-7.0.11"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@webassemblyjs/ast-1.11.5"
       sources."@webassemblyjs/floating-point-hex-parser-1.11.5"
       sources."@webassemblyjs/helper-api-error-1.11.5"
@@ -155673,7 +155739,7 @@ in
       sources."@protobufjs/pool-1.1.0"
       sources."@protobufjs/utf8-1.1.0"
       sources."@types/long-4.0.2"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@webtorrent/http-node-1.3.0"
       sources."addr-to-ip-port-1.5.4"
       sources."airplay-js-0.3.0"
@@ -156190,7 +156256,7 @@ in
       sources."@miniflare/watcher-2.13.0"
       sources."@miniflare/web-sockets-2.13.0"
       sources."@types/better-sqlite3-7.6.4"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/stack-trace-0.0.29"
       sources."anymatch-3.1.3"
       sources."binary-extensions-2.2.0"
@@ -157942,7 +158008,7 @@ in
       sources."@types/fs-extra-11.0.1"
       sources."@types/jsonfile-6.1.1"
       sources."@types/minimist-1.2.2"
-      sources."@types/node-18.16.2"
+      sources."@types/node-18.16.3"
       sources."@types/ps-tree-1.1.2"
       sources."@types/which-2.0.2"
       sources."braces-3.0.2"
