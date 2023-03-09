From: "Santhosh Kannan" <santhoshknn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains: 2022.3.2 -> 2022.3.3
Date: Thu, 09 Mar 2023 07:30:10 +0000
Message-ID: <220285.patch.bada8a365c2b@nixpkgs.nixlore.dev>
In-Reply-To: <220285@nixpkgs.nixlore.dev>
References: <220285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220285/commits/bada8a365c2b450c5fdd0d1be71cd3d94e8c865f
X-GitHub-Login: x418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/versions.json           | 192 +++++++++---------
 1 file changed, 96 insertions(+), 96 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/versions.json b/pkgs/applications/editors/jetbrains/versions.json
index 0dc6e8297c6b..f3b5cf652fd8 100644
--- a/pkgs/applications/editors/jetbrains/versions.json
+++ b/pkgs/applications/editors/jetbrains/versions.json
@@ -3,10 +3,10 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.tar.gz",
-      "version": "2022.3.2",
-      "sha256": "896e9cc5b908aa51e091201c320f6f08033f9064382e44b107fccc554ed94895",
-      "url": "https://download.jetbrains.com/cpp/CLion-2022.3.2.tar.gz",
-      "build_number": "223.8617.54"
+      "version": "2022.3.3",
+      "sha256": "1b46ff0791bcb38ecb39c5f4a99941f99ed73d4f6d924a2042fdb55afc5fc03d",
+      "url": "https://download.jetbrains.com/cpp/CLion-2022.3.3.tar.gz",
+      "build_number": "223.8836.42"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -27,26 +27,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
-      "version": "2022.3.2",
-      "sha256": "f130d0e4c2c89dcd291e05cca33484eb08e247e9ec29c13deaf67176afbf6a36",
-      "url": "https://download.jetbrains.com/go/goland-2022.3.2.tar.gz",
-      "build_number": "223.8617.58"
+      "version": "2022.3.3",
+      "sha256": "8c85b56b4e226739a0e36549f5f80fed4cbf2b2798eff442499f5779396a6917",
+      "url": "https://download.jetbrains.com/go/goland-2022.3.3.tar.gz",
+      "build_number": "223.8836.34"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.tar.gz",
-      "version": "2022.3.2",
-      "sha256": "02bc35281eb4e1285eeb9d797ec2b31ec7370e320ad0e89f6f1fa704d78ec4bf",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2022.3.2.tar.gz",
-      "build_number": "223.8617.56"
+      "version": "2022.3.3",
+      "sha256": "699492fb5a9de750250fdaadca5fc9212114ee445a50875b59bbc99f0187c2e4",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2022.3.3.tar.gz",
+      "build_number": "223.8836.41"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.tar.gz",
-      "version": "2022.3.2",
-      "sha256": "6fa3aff1c730bb79bf3e2e29edcce6d4cdbccfa631524c6253de518be6b6f3d2",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2022.3.2.tar.gz",
-      "build_number": "223.8617.56"
+      "version": "2022.3.3",
+      "sha256": "c302bd84b48a56ef1b0f033e8e93a0da5590f80482eae172db6130da035314a6",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2022.3.3.tar.gz",
+      "build_number": "223.8836.41"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -68,18 +68,18 @@
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.tar.gz",
-      "version": "2022.3.2",
-      "sha256": "0ae72d1931a6effbeb2329f6e5c35859d933798a494479f066ef0a7b2be6b553",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2022.3.2.tar.gz",
-      "build_number": "223.8617.48"
+      "version": "2022.3.3",
+      "sha256": "fe84e586ce8da916abf481e02959742a20bab6ba3cdf447370ac8b2d5115211c",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2022.3.3.tar.gz",
+      "build_number": "223.8836.34"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.tar.gz",
-      "version": "2022.3.2",
-      "sha256": "56430090dd471e106fdc48463027d89de624759f8757248ced9776978854e4f6",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2022.3.2.tar.gz",
-      "build_number": "223.8617.48"
+      "version": "2022.3.3",
+      "sha256": "50c37aafd9fbe3a78d97cccf4f7abd80266c548d1c7ea4751b08c52810f16f2d",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2022.3.3.tar.gz",
+      "build_number": "223.8836.34"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
@@ -92,28 +92,28 @@
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.tar.gz",
-      "version": "2022.3.2",
-      "sha256": "8c803914c55a3c1801ff9b619870d81597fabedbfb08a7c1aecf24f5d0884aea",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2022.3.2.tar.gz",
-      "build_number": "223.8617.48"
+      "version": "2022.3.3",
+      "sha256": "18dec5191b07a455d3c3dcb0bcc146fbe83ebb411addaf89e895d373728d932e",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2022.3.3.tar.gz",
+      "build_number": "223.8836.42"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.tar.gz",
-      "version": "2022.3.2",
-      "sha256": "2b612177c99ff0c6c542abe005846c3aa6cf170faa0202daafeb4ab1627c3794",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2022.3.2.tar.gz",
-      "build_number": "223.8617.44"
+      "version": "2022.3.3",
+      "sha256": "57b0536fb87e840a8f71a1c797eb7f76b61f16a93dc064250e02e8b68ff521a8",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2022.3.3.tar.gz",
+      "build_number": "223.8836.27"
     }
   },
   "x86_64-darwin": {
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.dmg",
-      "version": "2022.3.2",
-      "sha256": "482461646f61f355c7fd976e655bf77dadfa545483c6ab47352ff22eb1193e33",
-      "url": "https://download.jetbrains.com/cpp/CLion-2022.3.2.dmg",
-      "build_number": "223.8617.54"
+      "version": "2022.3.3",
+      "sha256": "d07ecaf7e3950cbbc445b59049a40b018a07e0f7031169b28acb185d74b1b20c",
+      "url": "https://download.jetbrains.com/cpp/CLion-2022.3.3.dmg",
+      "build_number": "223.8836.42"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -134,26 +134,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.dmg",
-      "version": "2022.3.2",
-      "sha256": "8e12ae0ee0d88cd716ac76a8a49392a51236287984d84c19324a19758fe8fc03",
-      "url": "https://download.jetbrains.com/go/goland-2022.3.2.dmg",
-      "build_number": "223.8617.58"
+      "version": "2022.3.3",
+      "sha256": "70d98ed21d52f7cabd4a1f8a1153388e8675220118eed9c767a82172b2dc2453",
+      "url": "https://download.jetbrains.com/go/goland-2022.3.3.dmg",
+      "build_number": "223.8836.34"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.dmg",
-      "version": "2022.3.2",
-      "sha256": "14b3f587e868adfb132791e17e3b1978a2fb5fd55447eae589c4d95d70c9ace7",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2022.3.2.dmg",
-      "build_number": "223.8617.56"
+      "version": "2022.3.3",
+      "sha256": "7837002f5998d683ab547e2548e1ac863b359d20a935c11ff0a27d858e64a522",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2022.3.3.dmg",
+      "build_number": "223.8836.41"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.dmg",
-      "version": "2022.3.2",
-      "sha256": "54d51ba7b65f84545faa7f8fc001b2bce48ef3ddb76006a44de9e95c6b395b8c",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2022.3.2.dmg",
-      "build_number": "223.8617.56"
+      "version": "2022.3.3",
+      "sha256": "500b38341a13f2365b0052fadc91f83431db27c223036458171298a3bdd4b8b9",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2022.3.3.dmg",
+      "build_number": "223.8836.41"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -175,18 +175,18 @@
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.dmg",
-      "version": "2022.3.2",
-      "sha256": "0a5a396b71533ab7ec77b2f10e08a20a970ac5712cfeb3378728020ec84be416",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2022.3.2.dmg",
-      "build_number": "223.8617.48"
+      "version": "2022.3.3",
+      "sha256": "2681947868b6f64a9b528fb2083347cd15f1094f1e880a25eaa1c96eb7a1406f",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2022.3.3.dmg",
+      "build_number": "223.8836.34"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.dmg",
-      "version": "2022.3.2",
-      "sha256": "6537fe033c13fb9b06da7583c875b0dc5f20660e5b349edc39bd8fdddffaf0f3",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2022.3.2.dmg",
-      "build_number": "223.8617.48"
+      "version": "2022.3.3",
+      "sha256": "290ab690c193563e0b2afc88e9d01feca319e2bc366a3677c8870ac8ba8d7e6f",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2022.3.3.dmg",
+      "build_number": "223.8836.34"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
@@ -199,28 +199,28 @@
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.dmg",
-      "version": "2022.3.2",
-      "sha256": "bea0a86a4ca00c08d78ccca7568ad5170798544c4a64b21bbfede126bdff0a99",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2022.3.2.dmg",
-      "build_number": "223.8617.48"
+      "version": "2022.3.3",
+      "sha256": "f6583f4c9b9cb3fb1079968565c3f65f6a05329724e1dbb5c29ac348fc86cd9d",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2022.3.3.dmg",
+      "build_number": "223.8836.42"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.dmg",
-      "version": "2022.3.2",
-      "sha256": "87e716107156d15aa68230369b6eab2d25c5f6134cfe38cdb01e5b10f2a24418",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2022.3.2.dmg",
-      "build_number": "223.8617.44"
+      "version": "2022.3.3",
+      "sha256": "f794d5fb4273f603bd3c399d5eb3ccd634af8360566f12e81acbf769cf0faa47",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2022.3.3.dmg",
+      "build_number": "223.8836.27"
     }
   },
   "aarch64-darwin": {
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.dmg",
-      "version": "2022.3.2",
-      "sha256": "0d3d8ccce520a26781a2d126b887d5a829e97987b728104203528510ff9a4423",
-      "url": "https://download.jetbrains.com/cpp/CLion-2022.3.2-aarch64.dmg",
-      "build_number": "223.8617.54"
+      "version": "2022.3.3",
+      "sha256": "c271f9c704626a14381e6fd8f99b2cd5a370545c660e059b8afd677c8558dd7b",
+      "url": "https://download.jetbrains.com/cpp/CLion-2022.3.3-aarch64.dmg",
+      "build_number": "223.8836.42"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -241,26 +241,26 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg",
-      "version": "2022.3.2",
-      "sha256": "1df4707686f88e284e15a7fd63945b476dabf8e5a041894c281aba4838c603d9",
-      "url": "https://download.jetbrains.com/go/goland-2022.3.2-aarch64.dmg",
-      "build_number": "223.8617.58"
+      "version": "2022.3.3",
+      "sha256": "6414ffacecbdc5f02c5ad30a4ba710c8a9b59753eb27376b0df9856696d7ee5f",
+      "url": "https://download.jetbrains.com/go/goland-2022.3.3-aarch64.dmg",
+      "build_number": "223.8836.34"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.dmg",
-      "version": "2022.3.2",
-      "sha256": "808fa52e8dceacb8beb6b84705ac44ded04b67d07c1310449d7cd5c7afbdea46",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2022.3.2-aarch64.dmg",
-      "build_number": "223.8617.56"
+      "version": "2022.3.3",
+      "sha256": "f7c98311b8520050f15f8ffb169a8a0f511958f4e4d39eff3891bc62c5d16920",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2022.3.3-aarch64.dmg",
+      "build_number": "223.8836.41"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg",
-      "version": "2022.3.2",
-      "sha256": "ea6da172fc8f27b7bad5475f0e1fc3359c492885bba8b6de59be727cb7b65284",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2022.3.2-aarch64.dmg",
-      "build_number": "223.8617.56"
+      "version": "2022.3.3",
+      "sha256": "627fdf0818f829ffa3c63275d51128ca23f27bca9945508e4743716856329043",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2022.3.3-aarch64.dmg",
+      "build_number": "223.8836.41"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -282,18 +282,18 @@
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.dmg",
-      "version": "2022.3.2",
-      "sha256": "5a0fcb9fdc94896cd5651d9d60fa708596aebe374bc35944b3ff6133f4eb5aae",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2022.3.2-aarch64.dmg",
-      "build_number": "223.8617.48"
+      "version": "2022.3.3",
+      "sha256": "270388941ad525c5a96e885b3450a345e34ec82c2360c82554aa1d3537bc0fd9",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2022.3.3-aarch64.dmg",
+      "build_number": "223.8836.34"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.dmg",
-      "version": "2022.3.2",
-      "sha256": "3237e19f920880a92712d7a61df5eadd6b8e1652cf97115078289468e17332a4",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2022.3.2-aarch64.dmg",
-      "build_number": "223.8617.48"
+      "version": "2022.3.3",
+      "sha256": "d53b7ea764cd89cea81ebefe630a151627d4d71657868bd35296fd994524105a",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2022.3.3-aarch64.dmg",
+      "build_number": "223.8836.34"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
@@ -306,18 +306,18 @@
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.dmg",
-      "version": "2022.3.2",
-      "sha256": "346b990c412f272acc2fc7e87448f456d8d6a1978b7a94eb645f9cea806b083c",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2022.3.2-aarch64.dmg",
-      "build_number": "223.8617.48"
+      "version": "2022.3.3",
+      "sha256": "317c9bd172cf7484d57781fafe8d317f6e1478141bbe30ac364aaa48a0cdc692",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2022.3.3-aarch64.dmg",
+      "build_number": "223.8836.42"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.dmg",
-      "version": "2022.3.2",
-      "sha256": "a869cd1c1c7b01bbd98f9a1cfd08b1b18ebe77f1c4422ee7e11ddc2c3cb250ce",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2022.3.2-aarch64.dmg",
-      "build_number": "223.8617.44"
+      "version": "2022.3.3",
+      "sha256": "fe0629ba8f5869fc2ba43b3a88d6378cf1e84f7bab477460f136c5d71e804add",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2022.3.3-aarch64.dmg",
+      "build_number": "223.8836.27"
     }
   }
 }
