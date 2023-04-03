From: "Dominik Ritter" <dritter03@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains: 2022.3.2 -> 2023.1.1
Date: Mon, 03 Apr 2023 20:32:02 +0000
Message-ID: <224528.patch.880d99b259b5@nixpkgs.nixlore.dev>
In-Reply-To: <224528@nixpkgs.nixlore.dev>
References: <224528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224528/commits/880d99b259b502f936d98a2f884ab85fa889a1b8
X-GitHub-Login: dritter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/versions.json           | 144 +++++++++---------
 1 file changed, 72 insertions(+), 72 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/versions.json b/pkgs/applications/editors/jetbrains/versions.json
index 9b7c7e7cc425..60a3249a2b61 100644
--- a/pkgs/applications/editors/jetbrains/versions.json
+++ b/pkgs/applications/editors/jetbrains/versions.json
@@ -3,34 +3,34 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.tar.gz",
-      "version": "2023.1",
-      "sha256": "4b7f431dec981601f4c4e217612f582ffd6c8aa53d03604f518eb1f35357ec6a",
-      "url": "https://download.jetbrains.com/cpp/CLion-2023.1.tar.gz",
-      "build_number": "231.8109.174"
+      "version": "2023.1.1",
+      "sha256": "19f2f435ff21453f724e16b318a94d19c414fd5863aa08cc73e78c85a20d73c5",
+      "url": "https://download.jetbrains.com/cpp/CLion-2023.1.1.tar.gz",
+      "build_number": "231.8109.222"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.tar.gz",
-      "version": "2023.1",
-      "sha256": "0512cef755d7a465a8a525fc88b443a5f8ace062f5aa0598e51e38d2ad34f341",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2023.1.tar.gz",
-      "build_number": "231.8109.163"
+      "version": "2023.1.1",
+      "sha256": "9f1d9bd64352ade881343bd2d0cae63a4f5e9479e1bf822b4ab5f674fc0a8697",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2023.1.1.tar.gz",
+      "build_number": "231.8770.3"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.tar.gz",
-      "version": "2022.3.2",
-      "sha256": "987f6dca9518da262f556ba1a5afe6190cc5c13a6692c194b4f9ee05d4e66318",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-223.8617.56.tar.gz",
-      "build_number": "223.8617.56"
+      "version": "2023.1",
+      "sha256": "626314f6d2771e197214981fa2078da5affb4b7b55bcffd5c6960803270dcecd",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2023.1.tar.gz",
+      "build_number": "231.8109.187"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
-      "version": "2022.3.4",
-      "sha256": "f8ff96336c416ab56abea03819cb3637a1d46b80a88e8544f1e9e98746b781ac",
-      "url": "https://download.jetbrains.com/go/goland-2022.3.4.tar.gz",
-      "build_number": "223.8836.56"
+      "version": "2023.1",
+      "sha256": "f208e2471ef5c4e232ff49434e8c14ce614b7924963ebd28d4c863399dd42d2c",
+      "url": "https://download.jetbrains.com/go/goland-2023.1.tar.gz",
+      "build_number": "231.8109.199"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -59,10 +59,10 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.tar.gz",
-      "version": "2022.3.3",
-      "sha256": "d79a66032dfb85b16cef4ff308eb0161e06a831cee1fa93f2b7ca46fb1dc2ea9",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2022.3.3.tar.gz",
-      "build_number": "223.8836.42",
+      "version": "2023.1",
+      "sha256": "2e1feb9ae691ada21bd5ddc28a693f75a27aedc8f211729370ed03925e63400b",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2023.1.tar.gz",
+      "build_number": "231.8109.199",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -84,10 +84,10 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
-      "version": "2022.3.3",
-      "sha256": "e4607ae70bd0acf827535aa329e3da73ddf3a3fa78b54b5c8d18eae6ef52919c",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2022.3.3.tar.gz",
-      "build_number": "223.8836.53"
+      "version": "2023.1",
+      "sha256": "494cd8bbb41023ae4a53487e9ac46aacc68f52ee3e14c8621f49e2675d56fa9c",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2023.1.tar.gz",
+      "build_number": "231.8109.212"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
@@ -110,34 +110,34 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.dmg",
-      "version": "2023.1",
-      "sha256": "f3e30a41c183d3ed929324dc2531c07374e59fa12185ced97b9b6800896e4f1e",
-      "url": "https://download.jetbrains.com/cpp/CLion-2023.1.dmg",
-      "build_number": "231.8109.174"
+      "version": "2023.1.1",
+      "sha256": "98e1d907604dcde89b2a5df6a8331894eab03f1fb72e6acbde7da5c279f0043e",
+      "url": "https://download.jetbrains.com/cpp/CLion-2023.1.1.dmg",
+      "build_number": "231.8109.222"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.dmg",
-      "version": "2023.1",
-      "sha256": "5de7f381f20c52bd0c96977f9d000033f0decd3912eaf0776eff540ec06c0881",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2023.1.dmg",
-      "build_number": "231.8109.163"
+      "version": "2023.1.1",
+      "sha256": "94b2c070b91a45960d50deee5986d63e894dc2a2b3f371a1bcd650521029b66b",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2023.1.1.dmg",
+      "build_number": "231.8770.3"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.dmg",
-      "version": "2022.3.2",
-      "sha256": "26ff68ea27952c1adc651ad5f2fae7ad4ca7b744f70f582bdf1bd4c1d17132f4",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-223.8617.56.dmg",
-      "build_number": "223.8617.56"
+      "version": "2023.1",
+      "sha256": "323066b6171ca2cb117b667d5b4e626a680bc6ac3f121ad3d6faf0a1b78692c3",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2023.1.dmg",
+      "build_number": "231.8109.187"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.dmg",
-      "version": "2022.3.4",
-      "sha256": "c42568393732fd8c25f81167a9e984c79c84095a9d394138c014814738ad5628",
-      "url": "https://download.jetbrains.com/go/goland-2022.3.4.dmg",
-      "build_number": "223.8836.56"
+      "version": "2023.1",
+      "sha256": "b1afadacb4c8d77fb8811abbfb5c4c447ec81ec27af2efef233c9f1164cab9c8",
+      "url": "https://download.jetbrains.com/go/goland-2023.1.dmg",
+      "build_number": "231.8109.199"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -166,10 +166,10 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.dmg",
-      "version": "2022.3.3",
-      "sha256": "79f5857f95452a6f66ba4ddbfd4445290449f21b90e6fd37e6118ac17cc052ed",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2022.3.3.dmg",
-      "build_number": "223.8836.42",
+      "version": "2023.1",
+      "sha256": "825c4626f4f4359cb47f2e6f74d8fe23df0fb991f2ac4cbb86b99a6c8dbee5f6",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2023.1.dmg",
+      "build_number": "231.8109.199",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -191,10 +191,10 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
-      "version": "2022.3.3",
-      "sha256": "e06189d3170b7005540de82ad4288111007c1231f15598ee9baa392004d31dae",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2022.3.3.dmg",
-      "build_number": "223.8836.53"
+      "version": "2023.1",
+      "sha256": "fe6ee0086b3e59eecc7e2816e8f803a702a6b7ea382cb0a2168d08d19dd656d7",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2023.1.dmg",
+      "build_number": "231.8109.212"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
@@ -217,34 +217,34 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.dmg",
-      "version": "2023.1",
-      "sha256": "83c9fffa1f8890a36db5fed21a49133989cb59bd98f8011ea0a6fdae7e2a7eb3",
-      "url": "https://download.jetbrains.com/cpp/CLion-2023.1-aarch64.dmg",
-      "build_number": "231.8109.174"
+      "version": "2023.1.1",
+      "sha256": "f18183aa0efd776f2d641c72e61892e2d987f4b1f2a59786b2afb12604c43658",
+      "url": "https://download.jetbrains.com/cpp/CLion-2023.1.1-aarch64.dmg",
+      "build_number": "231.8109.222"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.dmg",
-      "version": "2023.1",
-      "sha256": "17a74498378758bd2963e775dea7b77744a7072778a07a5685375b07acbd537b",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2023.1-aarch64.dmg",
-      "build_number": "231.8109.163"
+      "version": "2023.1.1",
+      "sha256": "215ad7898e9a8ef2cf18ec90d342c995bf94a2fe5781fbce537e7166edf90652",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2023.1.1-aarch64.dmg",
+      "build_number": "231.8770.3"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}-aarch64.dmg",
-      "version": "2022.3.2",
-      "sha256": "776ff0a5f0293cd4b4c29380199757b359e6e195a57b69d2cef73f9cc44ee456",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-223.8617.56-aarch64.dmg",
-      "build_number": "223.8617.56"
+      "version": "2023.1",
+      "sha256": "8b9c656cc4b5c6bd8822e888d0b7d93ef9184ace4afc80da55767be3cf3a01ac",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2023.1-aarch64.dmg",
+      "build_number": "231.8109.187"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg",
-      "version": "2022.3.4",
-      "sha256": "279b522a7ee3c22dd0b5eec20b116921209008d4d50d0d5a7a08a13fb98914c9",
-      "url": "https://download.jetbrains.com/go/goland-2022.3.4-aarch64.dmg",
-      "build_number": "223.8836.56"
+      "version": "2023.1",
+      "sha256": "1774ededcf8dbea93bcd35142bffef5d0fe121b5fb5d2f146ef4b98352375862",
+      "url": "https://download.jetbrains.com/go/goland-2023.1-aarch64.dmg",
+      "build_number": "231.8109.199"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -273,10 +273,10 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.dmg",
-      "version": "2022.3.3",
-      "sha256": "23ba3a7ff84216b945327241be759429040bd09bc4269a01b77a2e3745c66132",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2022.3.3-aarch64.dmg",
-      "build_number": "223.8836.42",
+      "version": "2023.1",
+      "sha256": "030d0b8f7ef486fa5dc757fcb2c5c5678d9f9dcc27769f79996c631c299657e7",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2023.1-aarch64.dmg",
+      "build_number": "231.8109.199",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -298,10 +298,10 @@
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg",
-      "version": "2022.3.3",
-      "sha256": "5284412be4fc781047dda6d0af7bf6bebbc051e6c67bd2cf228ffee83d2d4ccb",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2022.3.3-aarch64.dmg",
-      "build_number": "223.8836.53"
+      "version": "2023.1",
+      "sha256": "dbd708379f2a489add7e87a321297841baf8bfcf83ce2f5549a1ff9f5037cf46",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2023.1-aarch64.dmg",
+      "build_number": "231.8109.212"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
