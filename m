From: "Dominik Ritter" <dritter03@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains: 2023.1.2 -> 2023.1.4
Date: Thu, 22 Jun 2023 22:39:14 +0000
Message-ID: <239257.patch.086b323b403f@nixpkgs.nixlore.dev>
In-Reply-To: <239257@nixpkgs.nixlore.dev>
References: <239257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239257/commits/086b323b403fdd8a670e95fac1b318004b56dc6b
X-GitHub-Login: dritter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains.clion: 2023.1.3 -> 2023.1.4
jetbrains.dataspell: 2023.1.2 -> 2023.1.3
jetbrains.gateway: 2023.1.2 -> 2023.1.3
jetbrains.goland: 2023.1.2 -> 2023.1.3
jetbrains.phpstorm: 2023.1.2 -> 2023.1.3
jetbrains.pycharm-community: 2023.1.2 -> 2023.1.3
jetbrains.pycharm-professional: 2023.1.2 -> 2023.1.3
jetbrains.rider: 2023.1.2 -> 2023.1.3
jetbrains.ruby-mine: 2023.1.2 -> 2023.1.3
jetbrains.webstorm: 2023.1.2 -> 2023.1.3
---
 .../editors/jetbrains/versions.json           | 240 +++++++++---------
 1 file changed, 120 insertions(+), 120 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/versions.json b/pkgs/applications/editors/jetbrains/versions.json
index 80f80f3d0443..cdf0e426014b 100644
--- a/pkgs/applications/editors/jetbrains/versions.json
+++ b/pkgs/applications/editors/jetbrains/versions.json
@@ -3,10 +3,10 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.tar.gz",
-      "version": "2023.1.3",
-      "sha256": "7ea6a7d18cac5c7c89a3e1dd4d3870f74762d4c9378c31a3753fd37f50cf2832",
-      "url": "https://download.jetbrains.com/cpp/CLion-2023.1.3.tar.gz",
-      "build_number": "231.9011.31"
+      "version": "2023.1.4",
+      "sha256": "03830bd8c32eca51d2cb54aafbb74ce46003eaab9601465876c84107c0a19a23",
+      "url": "https://download.jetbrains.com/cpp/CLion-2023.1.4.tar.gz",
+      "build_number": "231.9161.40"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -19,26 +19,26 @@
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}.tar.gz",
-      "version": "2023.1.2",
-      "sha256": "5d53853577b2679cccdd6a409d239a4bc0c1b5c612234b40dbab78d9e3d2a446",
-      "url": "https://download.jetbrains.com/python/dataspell-2023.1.2.tar.gz",
-      "build_number": "231.9011.36"
+      "version": "2023.1.3",
+      "sha256": "7c0a19d740e3be8307a4487427347e2d5a7d4ab12ec44f1866e8c5f08e97d323",
+      "url": "https://download.jetbrains.com/python/dataspell-2023.1.3.tar.gz",
+      "build_number": "231.9161.44"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.tar.gz",
-      "version": "2023.1.2",
-      "sha256": "fab46521e7a4558a166e3b11d86ca2312a9807e69419925ed5743ab4f421ab96",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2023.1.2.tar.gz",
-      "build_number": "231.9011.34"
+      "version": "2023.1.3",
+      "sha256": "32d97c9935e4825d5f395e5039033121649838a3811e25301d70f32315a2e106",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2023.1.3.tar.gz",
+      "build_number": "231.9161.32"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
-      "version": "2023.1.2",
-      "sha256": "e1f16726a864f4ff9f0a48bd60a6983a664030df5e5456023d76b8fb8ac9df9d",
-      "url": "https://download.jetbrains.com/go/goland-2023.1.2.tar.gz",
-      "build_number": "231.9011.34"
+      "version": "2023.1.3",
+      "sha256": "f456024e1b5de405ada9bd570483ffca1126edec9c81bfa02b077f81434b5719",
+      "url": "https://download.jetbrains.com/go/goland-2023.1.3.tar.gz",
+      "build_number": "231.9161.41"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -67,61 +67,61 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.tar.gz",
-      "version": "2023.1.2",
-      "sha256": "889f531bbe5c6dda9fb4805dbbccd25d3aa4262a97f4ad14cf184db3eaf2d980",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2023.1.2.tar.gz",
-      "build_number": "231.9011.38",
+      "version": "2023.1.3",
+      "sha256": "c12c99b39615bd2d37eec93ed29faee2387294624eaed7fabd5c7cc8de9faf9f",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2023.1.3.tar.gz",
+      "build_number": "231.9161.47",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.tar.gz",
-      "version": "2023.1.2",
-      "sha256": "1445b48b091469176644cb85a0a6f953783920fb1ec9a53bcbdd932ad8c947b0",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2023.1.2.tar.gz",
-      "build_number": "231.9011.38"
+      "version": "2023.1.3",
+      "sha256": "40682c61bf21c66dd861ee47f12b6895a36d99b9ce676b13cb5dc7e5b4bd3f46",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2023.1.3.tar.gz",
+      "build_number": "231.9161.41"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.tar.gz",
-      "version": "2023.1.2",
-      "sha256": "e57eae7a3c99983b8dc5c5aa036579d7ac73cae33aeb4c5f7f80517f2040c385",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2023.1.2.tar.gz",
-      "build_number": "231.9011.38"
+      "version": "2023.1.3",
+      "sha256": "4cdf85c01854d7f74c9fa9efda67453356f1120e49cc5aed1168f0f32d8ee016",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2023.1.3.tar.gz",
+      "build_number": "231.9161.41"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
-      "version": "2023.1.2",
-      "sha256": "50eb2deb303162dc77c802c4402c2734bdae38a47ab534921e064a107dc284ae",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2023.1.2.tar.gz",
-      "build_number": "231.9011.39"
+      "version": "2023.1.3",
+      "sha256": "192be48828cb7515e8158cec8aa6ba4d320d3b65ebd09a921e85085143e9bd56",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2023.1.3.tar.gz",
+      "build_number": "231.9161.46"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.tar.gz",
-      "version": "2023.1.2",
-      "sha256": "f7f40e03571d485a7b6e36b98c8a3e3b534456fb351389347927a800e1b2fc74",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2023.1.2.tar.gz",
-      "build_number": "231.9011.41"
+      "version": "2023.1.3",
+      "sha256": "0eda257d349b9e24ade016af94a2cbca669b719f0a79d5720dfc9a54c7415901",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2023.1.3.tar.gz",
+      "build_number": "231.9161.40"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.tar.gz",
-      "version": "2023.1.2",
-      "sha256": "934986d682857e8529588cdc6f4f125ff7e13ee0a1060fa41af2bb9d4a620444",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2023.1.2.tar.gz",
-      "build_number": "231.9011.35"
+      "version": "2023.1.3",
+      "sha256": "1cef18a6d80e063b520dd8e9a0cf5b27a9cb05bbfa5b680e97c54a7cb435c9c6",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2023.1.3.tar.gz",
+      "build_number": "231.9161.29"
     }
   },
   "x86_64-darwin": {
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.dmg",
-      "version": "2023.1.3",
-      "sha256": "74e65171daeec11ee8e45db14fefa72f141ebe4f8f40fe5172c24aaacac1d2fd",
-      "url": "https://download.jetbrains.com/cpp/CLion-2023.1.3.dmg",
-      "build_number": "231.9011.31"
+      "version": "2023.1.4",
+      "sha256": "fdb801c7c42e87fa0db94b68192e09319583118461385e4133ce9cd01125cb41",
+      "url": "https://download.jetbrains.com/cpp/CLion-2023.1.4.dmg",
+      "build_number": "231.9161.40"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -134,26 +134,26 @@
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}.dmg",
-      "version": "2023.1.2",
-      "sha256": "5f4375f653ce28b45e17c972ca71b8b34866e76e9a324a6cc3bd482ad4421b04",
-      "url": "https://download.jetbrains.com/python/dataspell-2023.1.2.dmg",
-      "build_number": "231.9011.36"
+      "version": "2023.1.3",
+      "sha256": "5d57d35ea08bc3ef9519b9669771a6d36a22424298e05dc82b18df787b52c79c",
+      "url": "https://download.jetbrains.com/python/dataspell-2023.1.3.dmg",
+      "build_number": "231.9161.44"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.dmg",
-      "version": "2023.1.2",
-      "sha256": "320beadb9eb50f48eb431bcd2c88ec1c2e7e0ef2f1f2414aa3842de5930d79ff",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2023.1.2.dmg",
-      "build_number": "231.9011.34"
+      "version": "2023.1.3",
+      "sha256": "18d9bcce099d9f78ff4990f93c9ffc6819d7e789f4372659a3ea3bf0f1a2f85a",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2023.1.3.dmg",
+      "build_number": "231.9161.32"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.dmg",
-      "version": "2023.1.2",
-      "sha256": "8ea923b48a6a34991902689062c96d9bd7524591dfad0e47ace937ae5762d051",
-      "url": "https://download.jetbrains.com/go/goland-2023.1.2.dmg",
-      "build_number": "231.9011.34"
+      "version": "2023.1.3",
+      "sha256": "6f7173843e157f24001b837f4d50827bf55b629df4d82f9b95c08ec29dc2ff3b",
+      "url": "https://download.jetbrains.com/go/goland-2023.1.3.dmg",
+      "build_number": "231.9161.41"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -182,61 +182,61 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.dmg",
-      "version": "2023.1.2",
-      "sha256": "42d4e946ff7f40a52a47f121be8a08a0fa46786f773b7cee28e51b12f2f296e6",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2023.1.2.dmg",
-      "build_number": "231.9011.38",
+      "version": "2023.1.3",
+      "sha256": "d181a8c9ff92f183f1ce68c1867de61b17e5a82f5b16ec472baa99f5a5f9ce83",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2023.1.3.dmg",
+      "build_number": "231.9161.47",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.dmg",
-      "version": "2023.1.2",
-      "sha256": "7a947104f38cdb3a8e1a3466808add60a3c3d41545ae2fe84c1467dcc91973e8",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2023.1.2.dmg",
-      "build_number": "231.9011.38"
+      "version": "2023.1.3",
+      "sha256": "4e6ca940a47b8c5d93f6392339a0e9497f8b132bbb61d62bc5559fc62ddc9f73",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2023.1.3.dmg",
+      "build_number": "231.9161.41"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.dmg",
-      "version": "2023.1.2",
-      "sha256": "46d8c03dd18de5a87837f3a437ae05ad7ad1ba3d61d742cef5124a30f5aa1109",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2023.1.2.dmg",
-      "build_number": "231.9011.38"
+      "version": "2023.1.3",
+      "sha256": "70ee1bbdb2cb214be048174bba4b0f6ba969e0f257f74fb5adee951b517adb0e",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2023.1.3.dmg",
+      "build_number": "231.9161.41"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
-      "version": "2023.1.2",
-      "sha256": "f784a5a9d909bf671d6680807a451c761f44cba3a0f49cfc9b74c4bca1d7c1f1",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2023.1.2.dmg",
-      "build_number": "231.9011.39"
+      "version": "2023.1.3",
+      "sha256": "f7727c5f1b38352ca6ce7ad5ee410152b733bb72b98416d54b7b3e627fd6f2a9",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2023.1.3.dmg",
+      "build_number": "231.9161.46"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.dmg",
-      "version": "2023.1.2",
-      "sha256": "28eb6505d37d5821507985cbd7ddd60787b7f3fa9966b3a67187938c3b7f153f",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2023.1.2.dmg",
-      "build_number": "231.9011.41"
+      "version": "2023.1.3",
+      "sha256": "b6a92e6451d12c618c5489e554d06e24a0967edb6ebf194cf244b9e1f23d4ca5",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2023.1.3.dmg",
+      "build_number": "231.9161.40"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.dmg",
-      "version": "2023.1.2",
-      "sha256": "0a8dbf63ce61bd24a1037a967cc27b45d4b467a0c39c6e4625704a8fba3add71",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2023.1.2.dmg",
-      "build_number": "231.9011.35"
+      "version": "2023.1.3",
+      "sha256": "ac8a4edbc2d846e2ac205ebf62ad0d883df5eac812b226b1b99c4f19764df005",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2023.1.3.dmg",
+      "build_number": "231.9161.29"
     }
   },
   "aarch64-darwin": {
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.dmg",
-      "version": "2023.1.3",
-      "sha256": "a167a2fe88cecf422edc32f981cd01736d154f3c284d1cd9cc85f68e0aa7e50b",
-      "url": "https://download.jetbrains.com/cpp/CLion-2023.1.3-aarch64.dmg",
-      "build_number": "231.9011.31"
+      "version": "2023.1.4",
+      "sha256": "f3aa638dbf08df9763d557c02c5408be864442af25c7e4b0dce7889a800f3a49",
+      "url": "https://download.jetbrains.com/cpp/CLion-2023.1.4-aarch64.dmg",
+      "build_number": "231.9161.40"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -249,26 +249,26 @@
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.dmg",
-      "version": "2023.1.2",
-      "sha256": "f9ef32141d044c371de6f410f8d53f8b45bc7339aea45c29bfc345d1c54d9198",
-      "url": "https://download.jetbrains.com/python/dataspell-2023.1.2-aarch64.dmg",
-      "build_number": "231.9011.36"
+      "version": "2023.1.3",
+      "sha256": "9dde75ec9fbccc9bfe7c390fd1f46a81fb153f226da7d3ca96bdeef5e60c51e1",
+      "url": "https://download.jetbrains.com/python/dataspell-2023.1.3-aarch64.dmg",
+      "build_number": "231.9161.44"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}-aarch64.dmg",
-      "version": "2023.1.2",
-      "sha256": "338edd281715b14193834ed01947c6161865e58d1416557316c2b298401a0272",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2023.1.2-aarch64.dmg",
-      "build_number": "231.9011.34"
+      "version": "2023.1.3",
+      "sha256": "3564f680ff11ac66722e970491d37d3f1faeb09354095f2086bf0bf4a0897e5b",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2023.1.3-aarch64.dmg",
+      "build_number": "231.9161.32"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg",
-      "version": "2023.1.2",
-      "sha256": "8674cb075b41db52b2a5f3698659b8e0480bcb9d81b4e3112bb7e5c23259200e",
-      "url": "https://download.jetbrains.com/go/goland-2023.1.2-aarch64.dmg",
-      "build_number": "231.9011.34"
+      "version": "2023.1.3",
+      "sha256": "d0b923a44305ef3ce113cabd2a19e1f2bfd0adec0cdc0571765851206aad5160",
+      "url": "https://download.jetbrains.com/go/goland-2023.1.3-aarch64.dmg",
+      "build_number": "231.9161.41"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -297,51 +297,51 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.dmg",
-      "version": "2023.1.2",
-      "sha256": "871147496e828a9f28b02a3226eca6127a7b0837f6ca872c51590696fc52f7fc",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2023.1.2-aarch64.dmg",
-      "build_number": "231.9011.38",
+      "version": "2023.1.3",
+      "sha256": "49ca043ee6119ae31c5f3fd12aa085f22dc0117c95bf70fca8afe29960c1a546",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2023.1.3-aarch64.dmg",
+      "build_number": "231.9161.47",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.dmg",
-      "version": "2023.1.2",
-      "sha256": "d816ad095094dc5cc5b91ede9f1d41654fc90f8925b9e421f9aac0325de0e366",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2023.1.2-aarch64.dmg",
-      "build_number": "231.9011.38"
+      "version": "2023.1.3",
+      "sha256": "989112fe6aae4be2e84712fe1def61589865b57daf7c67d01f81e452b46de252",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2023.1.3-aarch64.dmg",
+      "build_number": "231.9161.41"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.dmg",
-      "version": "2023.1.2",
-      "sha256": "9387e383f9d70d1b5e4e8e4b64061678c94a8329cafc9df5d342ac0f346a31fe",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2023.1.2-aarch64.dmg",
-      "build_number": "231.9011.38"
+      "version": "2023.1.3",
+      "sha256": "fa2403fd138dc013929ebf0a1054f8a55639666f2d4e4b14fa6f904467e74ba0",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2023.1.3-aarch64.dmg",
+      "build_number": "231.9161.41"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg",
-      "version": "2023.1.2",
-      "sha256": "896a70b5807683acec70e77620ccc9f1c1e1801257678de0531a5f3c1bccffb7",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2023.1.2-aarch64.dmg",
-      "build_number": "231.9011.39"
+      "version": "2023.1.3",
+      "sha256": "d8477d115836913063996abc43ecc531cf08b10f3fb8fc21f58d385743895337",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2023.1.3-aarch64.dmg",
+      "build_number": "231.9161.46"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.dmg",
-      "version": "2023.1.2",
-      "sha256": "ecd3aeba77455d90a10b2ad4dc0939a66d8b70d1c43125fb76132c0af72bba31",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2023.1.2-aarch64.dmg",
-      "build_number": "231.9011.41"
+      "version": "2023.1.3",
+      "sha256": "f367b80a7bfe5ceffee0af865a9722de195823b1049df3afc2301fc6ede66878",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2023.1.3-aarch64.dmg",
+      "build_number": "231.9161.40"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.dmg",
-      "version": "2023.1.2",
-      "sha256": "c72e249d38ba1fbfece680545d4714e73d73e9933cbbab8e85c0da2bab37142e",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2023.1.2-aarch64.dmg",
-      "build_number": "231.9011.35"
+      "version": "2023.1.3",
+      "sha256": "c5cc29db9a12515892beed79e1970e628a816f78c629045795ea16c6e5629a2b",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2023.1.3-aarch64.dmg",
+      "build_number": "231.9161.29"
     }
   }
 }
