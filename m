From: "Dominik Ritter" <dritter03@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains: 2023.1 -> 2023.1.2
Date: Fri, 28 Apr 2023 20:55:52 +0000
Message-ID: <228796.patch.e24518ef5910@nixpkgs.nixlore.dev>
In-Reply-To: <228796@nixpkgs.nixlore.dev>
References: <228796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228796/commits/e24518ef5910fe0bea06c13ffa8507bbd71dba89
X-GitHub-Login: dritter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/versions.json           | 144 +++++++++---------
 1 file changed, 72 insertions(+), 72 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/versions.json b/pkgs/applications/editors/jetbrains/versions.json
index 60a3249a2b61..6167c6134c9f 100644
--- a/pkgs/applications/editors/jetbrains/versions.json
+++ b/pkgs/applications/editors/jetbrains/versions.json
@@ -3,10 +3,10 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.tar.gz",
-      "version": "2023.1.1",
-      "sha256": "19f2f435ff21453f724e16b318a94d19c414fd5863aa08cc73e78c85a20d73c5",
-      "url": "https://download.jetbrains.com/cpp/CLion-2023.1.1.tar.gz",
-      "build_number": "231.8109.222"
+      "version": "2023.1.2",
+      "sha256": "e3efc51a4431dc67da6463a8a37aab8ad6a214a8338430ae61cd4add5e7e5b04",
+      "url": "https://download.jetbrains.com/cpp/CLion-2023.1.2.tar.gz",
+      "build_number": "231.8770.66"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -35,18 +35,18 @@
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.tar.gz",
-      "version": "2023.1",
-      "sha256": "e6fe45c9df8e763ee3278444b5fb1003910c436752e83221e0303a62c5e81eaa",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2023.1.tar.gz",
-      "build_number": "231.8109.175"
+      "version": "2023.1.1",
+      "sha256": "0a9bc55c2eaecbe983cd1db9ab6a353e3b7c3747f6fc6dea95736df104a68239",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2023.1.1.tar.gz",
+      "build_number": "231.8770.65"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.tar.gz",
-      "version": "2023.1",
-      "sha256": "3029c751c36d86fef0021feceb8f3010d37aebd42aef6d6aed9e3b9207c2d2ac",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2023.1.tar.gz",
-      "build_number": "231.8109.175"
+      "version": "2023.1.1",
+      "sha256": "62ac9a6a801e5e029c3ca5ea28ee5de2680e3d58ae233cf1cb3d3636c6b205ca",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2023.1.1.tar.gz",
+      "build_number": "231.8770.65"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -84,36 +84,36 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
-      "version": "2023.1",
-      "sha256": "494cd8bbb41023ae4a53487e9ac46aacc68f52ee3e14c8621f49e2675d56fa9c",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2023.1.tar.gz",
-      "build_number": "231.8109.212"
+      "version": "2023.1.1",
+      "sha256": "d50a7ed977e04ae50d6a16422a0968896fc6d94b0ab84d044ad3503d904570e0",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2023.1.1.tar.gz",
+      "build_number": "231.8770.54"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.tar.gz",
-      "version": "2023.1",
-      "sha256": "f9eabc980d82a9c9b27bc84daa7f1e786f41b17bbbfeca282985c6ed87e768ec",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2023.1.tar.gz",
-      "build_number": "231.8109.174"
+      "version": "2023.1.1",
+      "sha256": "44a852fa872751ba53b1a10eb5d136a407ae7db90e4e4f8c37ba282dcc9c1419",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2023.1.1.tar.gz",
+      "build_number": "231.8770.57"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.tar.gz",
-      "version": "2023.1",
-      "sha256": "bd074c7bafdcfcce4db001a4356040d0badd7cd2f65418a35b4156b00a07e94b",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2023.1.tar.gz",
-      "build_number": "231.8109.174"
+      "version": "2023.1.1",
+      "sha256": "93e11177010037a156939f2ded59ac5d8d0661e47a4471399665affe4a1eb7a9",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2023.1.1.tar.gz",
+      "build_number": "231.8770.64"
     }
   },
   "x86_64-darwin": {
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.dmg",
-      "version": "2023.1.1",
-      "sha256": "98e1d907604dcde89b2a5df6a8331894eab03f1fb72e6acbde7da5c279f0043e",
-      "url": "https://download.jetbrains.com/cpp/CLion-2023.1.1.dmg",
-      "build_number": "231.8109.222"
+      "version": "2023.1.2",
+      "sha256": "a980ecceda348d5a9e4ee7aaec2baf6d985a66c714ee270d402d708838e40d26",
+      "url": "https://download.jetbrains.com/cpp/CLion-2023.1.2.dmg",
+      "build_number": "231.8770.66"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -142,18 +142,18 @@
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.dmg",
-      "version": "2023.1",
-      "sha256": "233cc0253921bb002bd20eff0e493864b5b7ad951cd806d29a702cf1a6934f0f",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2023.1.dmg",
-      "build_number": "231.8109.175"
+      "version": "2023.1.1",
+      "sha256": "ee7769737cb0e22d4c88ea8808d0767b8d88667b6b732748d745a5eb48809c46",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2023.1.1.dmg",
+      "build_number": "231.8770.65"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.dmg",
-      "version": "2023.1",
-      "sha256": "1e8498336a5c4d90518f47d687a167adbe0e634d1f7d10530164c84542b91677",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2023.1.dmg",
-      "build_number": "231.8109.175"
+      "version": "2023.1.1",
+      "sha256": "46fed7185c1cc901778593941db035d9806ebdad930eccbb4472668d440e60af",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2023.1.1.dmg",
+      "build_number": "231.8770.65"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -191,36 +191,36 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
-      "version": "2023.1",
-      "sha256": "fe6ee0086b3e59eecc7e2816e8f803a702a6b7ea382cb0a2168d08d19dd656d7",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2023.1.dmg",
-      "build_number": "231.8109.212"
+      "version": "2023.1.1",
+      "sha256": "72131efb1d4606cefd9bfb11cc98443a13f5b9761ac007484564db2107e7f8e9",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2023.1.1.dmg",
+      "build_number": "231.8770.54"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.dmg",
-      "version": "2023.1",
-      "sha256": "fba60e34520c807ba0a9124802e5782e2b4c8e63c27e07968b9cb642f0fc0a77",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2023.1.dmg",
-      "build_number": "231.8109.174"
+      "version": "2023.1.1",
+      "sha256": "2c37a3e8c8a9b800b9132f31d0cfdffbb3fd4ee83de13b3141187ec05a79e3e0",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2023.1.1.dmg",
+      "build_number": "231.8770.57"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.dmg",
-      "version": "2023.1",
-      "sha256": "35f110baf5a37232175a367c524a4cb04216bc2c0b0767506449648df6a12032",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2023.1.dmg",
-      "build_number": "231.8109.174"
+      "version": "2023.1.1",
+      "sha256": "e7b9b86501682a0cf5a1b2d22e65491a6923635043378707581357a10fc8dc2a",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2023.1.1.dmg",
+      "build_number": "231.8770.64"
     }
   },
   "aarch64-darwin": {
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.dmg",
-      "version": "2023.1.1",
-      "sha256": "f18183aa0efd776f2d641c72e61892e2d987f4b1f2a59786b2afb12604c43658",
-      "url": "https://download.jetbrains.com/cpp/CLion-2023.1.1-aarch64.dmg",
-      "build_number": "231.8109.222"
+      "version": "2023.1.2",
+      "sha256": "61c8c1e76fe25389557111534c3fdadb5ba69427384890bf25499d0b474c147d",
+      "url": "https://download.jetbrains.com/cpp/CLion-2023.1.2-aarch64.dmg",
+      "build_number": "231.8770.66"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -249,18 +249,18 @@
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.dmg",
-      "version": "2023.1",
-      "sha256": "33964525cb28ac199e39e3c8eac4128874963f3292d5074257ae54fe1df9f986",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2023.1-aarch64.dmg",
-      "build_number": "231.8109.175"
+      "version": "2023.1.1",
+      "sha256": "c9ab2053e1ad648466c547c378bd4e8753b4db8908de1caaeca91563ad80f6f9",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2023.1.1-aarch64.dmg",
+      "build_number": "231.8770.65"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg",
-      "version": "2023.1",
-      "sha256": "6e2ca530fe082f79724fb89849e06fa91b8c17089430f9633a7e9a813204151f",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2023.1-aarch64.dmg",
-      "build_number": "231.8109.175"
+      "version": "2023.1.1",
+      "sha256": "ae631000e19b821194b38be7caaa1e13ad78b465e6eb00f44215bb1173038448",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2023.1.1-aarch64.dmg",
+      "build_number": "231.8770.65"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -298,26 +298,26 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg",
-      "version": "2023.1",
-      "sha256": "dbd708379f2a489add7e87a321297841baf8bfcf83ce2f5549a1ff9f5037cf46",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2023.1-aarch64.dmg",
-      "build_number": "231.8109.212"
+      "version": "2023.1.1",
+      "sha256": "b089e107bd81829fffe97509912c4467f8b4ea09fd5f38ebd8cc8c57e6adb947",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2023.1.1-aarch64.dmg",
+      "build_number": "231.8770.54"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.dmg",
-      "version": "2023.1",
-      "sha256": "56d0202ea1261eb8ac5bd24f1cb044282cda5bd6c8306d3ec606109a3fe28fba",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2023.1-aarch64.dmg",
-      "build_number": "231.8109.174"
+      "version": "2023.1.1",
+      "sha256": "17327de2d4edd3fbddb47c96d4db1bfba716786eb5b74b4a2e3ba6d0482610f9",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2023.1.1-aarch64.dmg",
+      "build_number": "231.8770.57"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.dmg",
-      "version": "2023.1",
-      "sha256": "91f4a8f63c36407e9431a97a1ecc33762f67afd488046796cf4cca3a6709518c",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2023.1-aarch64.dmg",
-      "build_number": "231.8109.174"
+      "version": "2023.1.1",
+      "sha256": "3ccf935b898511106b25f3d30363767372f6a301311a5547f68210895b054cf1",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2023.1.1-aarch64.dmg",
+      "build_number": "231.8770.64"
     }
   }
 }
