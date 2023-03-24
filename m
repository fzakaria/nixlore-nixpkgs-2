From: =?utf-8?q?Edward_Tj=C3=B6rnhammar?= <ed@cflags.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains: build and minor version updates
Date: Fri, 24 Mar 2023 17:09:42 +0000
Message-ID: <222917.patch.e0823d582fe4@nixpkgs.nixlore.dev>
In-Reply-To: <222917@nixpkgs.nixlore.dev>
References: <222917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222917/commits/e0823d582fe42233dbb50c9c81a49dc0fdc10b1a
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/versions.json           | 84 +++++++++----------
 1 file changed, 42 insertions(+), 42 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/versions.json b/pkgs/applications/editors/jetbrains/versions.json
index f3b5cf652fd8..de8f51bc2cec 100644
--- a/pkgs/applications/editors/jetbrains/versions.json
+++ b/pkgs/applications/editors/jetbrains/versions.json
@@ -59,10 +59,10 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.tar.gz",
-      "version": "2022.3.2",
-      "sha256": "7592d18fa1e199087cfd661b64c2fad717840f8ff3e3faf4d88db58bdb397e03",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2022.3.2.tar.gz",
-      "build_number": "223.8617.59",
+      "version": "2022.3.3",
+      "sha256": "d79a66032dfb85b16cef4ff308eb0161e06a831cee1fa93f2b7ca46fb1dc2ea9",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2022.3.3.tar.gz",
+      "build_number": "223.8836.42",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -71,7 +71,7 @@
       "version": "2022.3.3",
       "sha256": "fe84e586ce8da916abf481e02959742a20bab6ba3cdf447370ac8b2d5115211c",
       "url": "https://download.jetbrains.com/python/pycharm-community-2022.3.3.tar.gz",
-      "build_number": "223.8836.34"
+      "build_number": "223.8836.43"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
@@ -79,15 +79,15 @@
       "version": "2022.3.3",
       "sha256": "50c37aafd9fbe3a78d97cccf4f7abd80266c548d1c7ea4751b08c52810f16f2d",
       "url": "https://download.jetbrains.com/python/pycharm-professional-2022.3.3.tar.gz",
-      "build_number": "223.8836.34"
+      "build_number": "223.8836.43"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
-      "version": "2022.3.2",
-      "sha256": "ad853b75bc1e1379593bece3a5fbecec21d1de30263d0d5fef067a352b7d27ef",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2022.3.2.tar.gz",
-      "build_number": "223.8617.53"
+      "version": "2022.3.3",
+      "sha256": "e4607ae70bd0acf827535aa329e3da73ddf3a3fa78b54b5c8d18eae6ef52919c",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2022.3.3.tar.gz",
+      "build_number": "223.8836.53"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
@@ -100,10 +100,10 @@
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.tar.gz",
-      "version": "2022.3.3",
-      "sha256": "57b0536fb87e840a8f71a1c797eb7f76b61f16a93dc064250e02e8b68ff521a8",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2022.3.3.tar.gz",
-      "build_number": "223.8836.27"
+      "version": "2022.3.4",
+      "sha256": "c33f72b5e26f347983b7bae92608d9b4343dcbb400736addb0793407aedc3260",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2022.3.4.tar.gz",
+      "build_number": "223.8836.50"
     }
   },
   "x86_64-darwin": {
@@ -166,10 +166,10 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.dmg",
-      "version": "2022.3.2",
-      "sha256": "a2833c575cfa17c8d30a5f2e0d4ff06167372e7d8190ff08fc2f14e57a21396c",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2022.3.2.dmg",
-      "build_number": "223.8617.59",
+      "version": "2022.3.3",
+      "sha256": "79f5857f95452a6f66ba4ddbfd4445290449f21b90e6fd37e6118ac17cc052ed",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2022.3.3.dmg",
+      "build_number": "223.8836.42",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -178,7 +178,7 @@
       "version": "2022.3.3",
       "sha256": "2681947868b6f64a9b528fb2083347cd15f1094f1e880a25eaa1c96eb7a1406f",
       "url": "https://download.jetbrains.com/python/pycharm-community-2022.3.3.dmg",
-      "build_number": "223.8836.34"
+      "build_number": "223.8836.43"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
@@ -186,15 +186,15 @@
       "version": "2022.3.3",
       "sha256": "290ab690c193563e0b2afc88e9d01feca319e2bc366a3677c8870ac8ba8d7e6f",
       "url": "https://download.jetbrains.com/python/pycharm-professional-2022.3.3.dmg",
-      "build_number": "223.8836.34"
+      "build_number": "223.8836.43"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
-      "version": "2022.3.2",
-      "sha256": "896dadb76b44bacef79b31619719107f8cf0e729331bda2d6b9f80e8be6dea92",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2022.3.2.dmg",
-      "build_number": "223.8617.53"
+      "version": "2022.3.3",
+      "sha256": "e06189d3170b7005540de82ad4288111007c1231f15598ee9baa392004d31dae",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2022.3.3.dmg",
+      "build_number": "223.8836.53"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
@@ -207,10 +207,10 @@
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.dmg",
-      "version": "2022.3.3",
-      "sha256": "f794d5fb4273f603bd3c399d5eb3ccd634af8360566f12e81acbf769cf0faa47",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2022.3.3.dmg",
-      "build_number": "223.8836.27"
+      "version": "2022.3.4",
+      "sha256": "9146df417dcddaab5a58e1b9495c0b3d1e6c81ad9d61d354e54cbd24ba254351",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2022.3.4.dmg",
+      "build_number": "223.8836.50"
     }
   },
   "aarch64-darwin": {
@@ -273,10 +273,10 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.dmg",
-      "version": "2022.3.2",
-      "sha256": "4e1244d7fa459a7f07ec43725ed4271e2c669c3202cc04cc074f11fb07bbb25e",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2022.3.2-aarch64.dmg",
-      "build_number": "223.8617.59",
+      "version": "2022.3.3",
+      "sha256": "23ba3a7ff84216b945327241be759429040bd09bc4269a01b77a2e3745c66132",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2022.3.3-aarch64.dmg",
+      "build_number": "223.8836.42",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -285,7 +285,7 @@
       "version": "2022.3.3",
       "sha256": "270388941ad525c5a96e885b3450a345e34ec82c2360c82554aa1d3537bc0fd9",
       "url": "https://download.jetbrains.com/python/pycharm-community-2022.3.3-aarch64.dmg",
-      "build_number": "223.8836.34"
+      "build_number": "223.8836.43"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
@@ -293,15 +293,15 @@
       "version": "2022.3.3",
       "sha256": "d53b7ea764cd89cea81ebefe630a151627d4d71657868bd35296fd994524105a",
       "url": "https://download.jetbrains.com/python/pycharm-professional-2022.3.3-aarch64.dmg",
-      "build_number": "223.8836.34"
+      "build_number": "223.8836.43"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg",
-      "version": "2022.3.2",
-      "sha256": "a680b91d6c909f913317c91b1912b1b822c121d14d78962f7f44f7473e54b5a2",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2022.3.2-aarch64.dmg",
-      "build_number": "223.8617.53"
+      "version": "2022.3.3",
+      "sha256": "5284412be4fc781047dda6d0af7bf6bebbc051e6c67bd2cf228ffee83d2d4ccb",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2022.3.3-aarch64.dmg",
+      "build_number": "223.8836.53"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
@@ -314,10 +314,10 @@
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.dmg",
-      "version": "2022.3.3",
-      "sha256": "fe0629ba8f5869fc2ba43b3a88d6378cf1e84f7bab477460f136c5d71e804add",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2022.3.3-aarch64.dmg",
-      "build_number": "223.8836.27"
+      "version": "2022.3.4",
+      "sha256": "66020aa7607eb31c2b1f278f7999078d2bfe74bac0f84f86ad8f51cf4c1e4415",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2022.3.4-aarch64.dmg",
+      "build_number": "223.8836.50"
     }
   }
 }
