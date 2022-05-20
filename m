From: "Vanilla" <osu_Vanilla@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains: update
Date: Fri, 20 May 2022 06:08:47 +0000
Message-ID: <173708.patch.c5a2f995c142@nixpkgs.nixlore.dev>
In-Reply-To: <173708@nixpkgs.nixlore.dev>
References: <173708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173708/commits/c5a2f995c142345696a0f46b2d4598e73c1a80e4
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/versions.json           | 318 ++++++++++--------
 1 file changed, 177 insertions(+), 141 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/versions.json b/pkgs/applications/editors/jetbrains/versions.json
index 7e48ace5161b..1e5efca1b9e9 100644
--- a/pkgs/applications/editors/jetbrains/versions.json
+++ b/pkgs/applications/editors/jetbrains/versions.json
@@ -3,294 +3,330 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.tar.gz",
-      "version": "2022.1",
-      "sha256": "a8ad8db6362d60a5ce60a7552110887dbd12e8420c839c368b55808b68dea38b",
-      "url": "https://download.jetbrains.com/cpp/CLion-2022.1.tar.gz",
-      "version-major-minor": "2022.1"
+      "version": "2022.1.1",
+      "sha256": "9cb029920f60d867a748c66d765fecebc58bb52a90d768217b3fb0639988e289",
+      "url": "https://download.jetbrains.com/cpp/CLion-2022.1.1.tar.gz",
+      "version-major-minor": "2022.1",
+      "build_number": "221.5591.52"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.tar.gz",
-      "version": "2022.1.1",
-      "sha256": "d4ffcb4371ee6e9f03704fa6282630349fd4ff4759846c02d43bb37e3caeae67",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2022.1.1.tar.gz",
-      "version-major-minor": "2022.1.1"
+      "version": "2022.1.4",
+      "sha256": "687a8908296f051d344cbc61318fe886c85dbe8bcf1e345908a5bc219e1deae8",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2022.1.4.tar.gz",
+      "version-major-minor": "2022.1.1",
+      "build_number": "221.5591.57"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
-      "version": "2022.1",
-      "sha256": "7803f432b62b7b9a9f340fd48375f50d60b0e5412b052b70e175de8edf82a947",
-      "url": "https://download.jetbrains.com/go/goland-2022.1.tar.gz",
-      "version-major-minor": "2022.1"
+      "version": "2022.1.1",
+      "sha256": "fbe9e719cd923938ec6493f32e5542653ee740d8a2e38fd6a920e098dec5dfae",
+      "url": "https://download.jetbrains.com/go/goland-2022.1.1.tar.gz",
+      "version-major-minor": "2022.1",
+      "build_number": "221.5591.52"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.tar.gz",
-      "version": "2022.1",
-      "sha256": "0400e6152fa0173e4e9a514c6398eef8f19150893298658c0b3eb1427e5bcbe5",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2022.1.tar.gz",
-      "version-major-minor": "2022.1"
+      "version": "2022.1.1",
+      "sha256": "d43a290a0723336944236ef6275a2dd660db424abcce6238c53cb57469b8cb41",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2022.1.1.tar.gz",
+      "version-major-minor": "2022.1",
+      "build_number": "221.5591.52"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-no-jbr.tar.gz",
-      "version": "2022.1",
-      "sha256": "f786bbd4a7c82273f6871996584fb7b37aa2b32fb07c7f554076f203284c77b6",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2022.1-no-jbr.tar.gz",
-      "version-major-minor": "2022.1"
+      "version": "2022.1.1",
+      "sha256": "c199615489b7160d84115761caa5003fc62daf2b45910d39d226feefa764613c",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2022.1.1-no-jbr.tar.gz",
+      "version-major-minor": "2022.1",
+      "build_number": "221.5591.52"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
       "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}.tar.gz",
-      "version": "2021.3",
+      "version": "2021.3.1",
       "sha256": "e9aeb62f0d667dd285f808e3ba308f572797dbf11d51e9aa06cf49481bee857f",
-      "url": "https://download.jetbrains.com/mps/2021.3/MPS-2021.3.tar.gz",
-      "version-major-minor": "2021.3"
+      "url": "https://download.jetbrains.com/mps/2021.3.1/MPS-2021.3.1.tar.gz",
+      "version-major-minor": "2021.3",
+      "build_number": "213.7172.958"
     },
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.tar.gz",
-      "version": "2022.1",
-      "sha256": "e30d6991c98addcc02ab05c623d0c42797d605db73c01b7c153bf2246c877395",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2022.1.tar.gz",
-      "version-major-minor": "2022.1"
+      "version": "2022.1.1",
+      "sha256": "f7da3142e0af46d4433a7564f5764e60d301a1c2195ed52f8c346b053d1f26ea",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2022.1.1.tar.gz",
+      "version-major-minor": "2022.1",
+      "build_number": "221.5591.58"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.tar.gz",
-      "version": "2022.1",
-      "sha256": "35d857df0ac4bd76caba60ac329c9183594be142094d0592f2afa40534be85eb",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2022.1.tar.gz",
-      "version-major-minor": "2022.1"
+      "version": "2022.1.1",
+      "sha256": "10d25ec698c4de4b07344e9f5ab4faef17f93e2a28711858d0e7232c5031d813",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2022.1.1.tar.gz",
+      "version-major-minor": "2022.1",
+      "build_number": "221.5591.52"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.tar.gz",
-      "version": "2022.1",
-      "sha256": "9b160ed74f384be31ff376af73f91924a212e6440ce142a581b22f261e6cf605",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2022.1.tar.gz",
-      "version-major-minor": "2022.1"
+      "version": "2022.1.1",
+      "sha256": "fee081e04964b2eb934d425043117e2dda52f34942e7f6111a6fb3bb948d73c2",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2022.1.1.tar.gz",
+      "version-major-minor": "2022.1",
+      "build_number": "221.5591.52"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
-      "version": "2022.1",
-      "sha256": "e5d2018bf352f4ff17299d2ee4f286d654946fe4dac2ff47d3dc853820364673",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2022.1.tar.gz",
-      "version-major-minor": "2022.1"
+      "version": "2022.1.1",
+      "sha256": "da19bab2157c9e4847c114192bc834c43d6c7417bd3b06532bda7120adb0bd5c",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2022.1.1.tar.gz",
+      "version-major-minor": "2022.1",
+      "build_number": "221.5591.20"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.tar.gz",
-      "version": "2022.1",
-      "sha256": "495c0d86eb7f3bed0ed692a7ae37e8b3b333c58ae891ca3891a311db6b951401",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2022.1.tar.gz",
-      "version-major-minor": "2022.1"
+      "version": "2022.1.1",
+      "sha256": "5175abb089cde9095db3643800e2de5c7fa29156d9b6181ef53555e4815510bd",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2022.1.1.tar.gz",
+      "version-major-minor": "2022.1",
+      "build_number": "221.5591.54"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.tar.gz",
-      "version": "2022.1",
-      "sha256": "d9dd5815cc456d74f7dc47533ade3990d0f2f9ce0c4dab3d5ae9b04e01d1746c",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2022.1.tar.gz",
-      "version-major-minor": "2022.1"
+      "version": "2022.1.1",
+      "sha256": "9154ef0f383c5271c504791a1553c20dfc872d6625d0ea89fa241402d7365eef",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2022.1.1.tar.gz",
+      "version-major-minor": "2022.1",
+      "build_number": "221.5591.52"
     }
   },
   "x86_64-darwin": {
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.dmg",
-      "version": "2022.1",
-      "sha256": "4972403e5ed7587ad76dcfb08b975879a2a955e9be9f88344e369cd4006b2d52",
-      "url": "https://download.jetbrains.com/cpp/CLion-2022.1.dmg",
-      "version-major-minor": "2022.1"
+      "version": "2022.1.1",
+      "sha256": "ff640a96a91027c608efd620cb5a0281fc37aaa91bb8eb489dc07f7bf4ce80bf",
+      "url": "https://download.jetbrains.com/cpp/CLion-2022.1.1.dmg",
+      "version-major-minor": "2022.1",
+      "build_number": "221.5591.52"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.dmg",
-      "version": "2022.1.1",
-      "sha256": "6ea0c0c972bad06fd0378a2c1e9a1cb1b3ec50d52cc98d0f9c98327cc7af2a1e",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2022.1.1.dmg",
-      "version-major-minor": "2022.1.1"
+      "version": "2022.1.4",
+      "sha256": "4ebeeee933370c898c6a4a099df6285558f46866b0a7ba450375036366ab559e",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2022.1.4.dmg",
+      "version-major-minor": "2022.1.1",
+      "build_number": "221.5591.57"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.dmg",
-      "version": "2022.1",
-      "sha256": "ec44455e83b8c8d85614b63815245a0dff984796a432e05801787c7f8474900b",
-      "url": "https://download.jetbrains.com/go/goland-2022.1.dmg",
-      "version-major-minor": "2022.1"
+      "version": "2022.1.1",
+      "sha256": "7f7923b9034aa6a24b65816089b9e817d2fb7b9827d8ae3696f2856c35e9af6a",
+      "url": "https://download.jetbrains.com/go/goland-2022.1.1.dmg",
+      "version-major-minor": "2022.1",
+      "build_number": "221.5591.52"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.dmg",
-      "version": "2022.1",
-      "sha256": "6f9dddab5c280bb2ad6bb8d46bcc85c1b167974ce4b412a68faf31f7f7d1c194",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2022.1.dmg",
-      "version-major-minor": "2022.1"
+      "version": "2022.1.1",
+      "sha256": "d824fd9ecddfecc723816526dc623a1598e633e8f348511a84b9beb15644d1e4",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2022.1.1.dmg",
+      "version-major-minor": "2022.1",
+      "build_number": "221.5591.52"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.dmg",
-      "version": "2022.1",
-      "sha256": "2f1e51db514b39b54cb4029815b7f92764b378f2cf2eb16e69e2ee3c0b35f416",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2022.1.dmg",
-      "version-major-minor": "2022.1"
+      "version": "2022.1.1",
+      "sha256": "9dc46ef03bf0d7e1afc2c08a990ee4741d20df8934e512d94dfc6bd949e5c49c",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2022.1.1.dmg",
+      "version-major-minor": "2022.1",
+      "build_number": "221.5591.52"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
       "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}-macos.dmg",
-      "version": "2021.3",
+      "version": "2021.3.1",
       "sha256": "2c5517518fec31ac960e4309fa848ad831f9048ef15df1b362e12aa8f41d9dbd",
-      "url": "https://download.jetbrains.com/mps/2021.3/MPS-2021.3-macos.dmg",
-      "version-major-minor": "2021.3"
+      "url": "https://download.jetbrains.com/mps/2021.3.1/MPS-2021.3.1-macos.dmg",
+      "version-major-minor": "2021.3",
+      "build_number": "213.7172.958"
     },
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.dmg",
-      "version": "2022.1",
-      "sha256": "daa3c749b3a41e106384ac8e003957a46f38dfc844cebfce8c802c4a223535b8",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2022.1.dmg",
-      "version-major-minor": "2022.1"
+      "version": "2022.1.1",
+      "sha256": "19e18b5303d933e59d48a00221b797824b0c1ba045e204993f2b13e850183db6",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2022.1.1.dmg",
+      "version-major-minor": "2022.1",
+      "build_number": "221.5591.58"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.dmg",
-      "version": "2022.1",
-      "sha256": "99ba20a8b0752ca58e1fc814fb19766fd19c376b42e3cbfa4102c67bc21942ec",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2022.1.dmg",
-      "version-major-minor": "2022.1"
+      "version": "2022.1.1",
+      "sha256": "fb87b79bb30d86f39f162b784af5687ef7efba7cfe1225552a8506c53735a554",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2022.1.1.dmg",
+      "version-major-minor": "2022.1",
+      "build_number": "221.5591.52"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.dmg",
-      "version": "2022.1",
-      "sha256": "ab5496370a6145073dbd423e47d6112d9c726a4a286d2528e66711f865d92d56",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2022.1.dmg",
-      "version-major-minor": "2022.1"
+      "version": "2022.1.1",
+      "sha256": "5bca2f50cd7db6245ebb9b611c5c8fc97c7984e428a473ae6e299aeb5f1b9aca",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2022.1.1.dmg",
+      "version-major-minor": "2022.1",
+      "build_number": "221.5591.52"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
-      "version": "2022.1",
-      "sha256": "38867fb7ca4b5af013f33b4db3b15994b6e732b121176f98480b5ff1b49ef17e",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2022.1.dmg",
-      "version-major-minor": "2022.1"
+      "version": "2022.1.1",
+      "sha256": "9eb7ba29f887b6d45babdf9a9e8bac7edd936f866ff8263d5fcf77a457bd1960",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2022.1.1.dmg",
+      "version-major-minor": "2022.1",
+      "build_number": "221.5591.20"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.dmg",
-      "version": "2022.1",
-      "sha256": "b33f34b889fde6ebe6348499e2ad15bb85937aba1e2a8a9543c411b2476ec4ff",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2022.1.dmg",
-      "version-major-minor": "2022.1"
+      "version": "2022.1.1",
+      "sha256": "6473b150721c9a10dac176137cc908e7e1ebc3325af5e625c00295cedff23b73",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2022.1.1.dmg",
+      "version-major-minor": "2022.1",
+      "build_number": "221.5591.54"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.dmg",
-      "version": "2022.1",
-      "sha256": "0bd2be5ea0ccabfb7a806ca4c46d33f1e9106c2256243c48091ff61d5ac29a08",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2022.1.dmg",
-      "version-major-minor": "2022.1"
+      "version": "2022.1.1",
+      "sha256": "c5d97b0471321987c6a9ed3bdaceda5ff4cdaa5792205f2c6ea57a879a5c078f",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2022.1.1.dmg",
+      "version-major-minor": "2022.1",
+      "build_number": "221.5591.52"
     }
   },
   "aarch64-darwin": {
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.dmg",
-      "version": "2022.1",
-      "sha256": "333d4ac5757f537ad67863dd6fb03644722ab8fce1596976fa99e5ae9de7991c",
-      "url": "https://download.jetbrains.com/cpp/CLion-2022.1-aarch64.dmg",
-      "version-major-minor": "2022.1"
+      "version": "2022.1.1",
+      "sha256": "a46b280cf91c0b7ab384d79afe01e1af1f6ee1de421121ccb9bd2103ad6701ba",
+      "url": "https://download.jetbrains.com/cpp/CLion-2022.1.1-aarch64.dmg",
+      "version-major-minor": "2022.1",
+      "build_number": "221.5591.52"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.dmg",
-      "version": "2022.1.1",
-      "sha256": "2ba92ed34366b111a39ba0632d91dbaf232633f5f5557a208dd8ab7696179b6f",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2022.1.1-aarch64.dmg",
-      "version-major-minor": "2022.1.1"
+      "version": "2022.1.4",
+      "sha256": "b027c71e2bb5b05ea539cb5c5eda866ef859f7f3ad61f72584db7a314f75981e",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2022.1.4-aarch64.dmg",
+      "version-major-minor": "2022.1.1",
+      "build_number": "221.5591.57"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg",
-      "version": "2022.1",
-      "sha256": "0506a817e35a80d3d776484a88bf4136628b589a8f5754833387a8dec99798d3",
-      "url": "https://download.jetbrains.com/go/goland-2022.1-aarch64.dmg",
-      "version-major-minor": "2022.1"
+      "version": "2022.1.1",
+      "sha256": "4ba77fdcad7ad5fcda662d604dc440970e673b433e98bac2f7fa7a87acc52f85",
+      "url": "https://download.jetbrains.com/go/goland-2022.1.1-aarch64.dmg",
+      "version-major-minor": "2022.1",
+      "build_number": "221.5591.52"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.dmg",
-      "version": "2022.1",
-      "sha256": "f61bdf70e373a948a71331e68a7303bf90cf47ea4e2f97338aaf96d19e8862c4",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2022.1-aarch64.dmg",
-      "version-major-minor": "2022.1"
+      "version": "2022.1.1",
+      "sha256": "07163780ed96006357a3836bcb7414f133b0c5de1f38c8a224c9a1c87ccce33e",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2022.1.1-aarch64.dmg",
+      "version-major-minor": "2022.1",
+      "build_number": "221.5591.52"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg",
-      "version": "2022.1",
-      "sha256": "af9c0e8d47fcded5f567293b7991fd0ac8df838b83884149109fd91ec2dec769",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2022.1-aarch64.dmg",
-      "version-major-minor": "2022.1"
+      "version": "2022.1.1",
+      "sha256": "0cc2c1ed93b2ca08f75843bd36fed15eb0106db130ea70fe71e9b385dbbfc435",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2022.1.1-aarch64.dmg",
+      "version-major-minor": "2022.1",
+      "build_number": "221.5591.52"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
       "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}-macos-aarch64.dmg",
-      "version": "2021.3",
-      "url": "https://download.jetbrains.com/mps/2021.3/MPS-2021.3-macos-aarch64.dmg",
+      "version": "2021.3.1",
+      "url": "https://download.jetbrains.com/mps/2021.3.1/MPS-2021.3.1-macos-aarch64.dmg",
       "sha256": "3ace6d45db718dffd80bf126a76735fb65099de292112a01cc078aa61c475a70",
-      "version-major-minor": "2021.3"
+      "version-major-minor": "2021.3",
+      "build_number": "213.7172.958"
     },
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.dmg",
-      "version": "2022.1",
-      "sha256": "d13744e7a70a9716f1b99cb9b77c77e17cb4710466a29db490ef6e707a54ae21",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2022.1-aarch64.dmg",
-      "version-major-minor": "2022.1"
+      "version": "2022.1.1",
+      "sha256": "2f90fbc4581632458f200190677e2bd461b111db496010db33ae1c474cec4196",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2022.1.1-aarch64.dmg",
+      "version-major-minor": "2022.1",
+      "build_number": "221.5591.58"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.dmg",
-      "version": "2022.1",
-      "sha256": "1873565756716cb0eee23c60068dd5d394413b2b2e54b4b75cbe8b882540a0b7",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2022.1-aarch64.dmg",
-      "version-major-minor": "2022.1"
+      "version": "2022.1.1",
+      "sha256": "9e70c72d402853f745bbe58e686cc034cc2cb9196f7fd11da056b5f6085db51a",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2022.1.1-aarch64.dmg",
+      "version-major-minor": "2022.1",
+      "build_number": "221.5591.52"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.dmg",
-      "version": "2022.1",
-      "sha256": "ba0ea4ff52703a53a9c7e14d42c9ae12688b94364ced77a28d4ed0c417c9642f",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2022.1-aarch64.dmg",
-      "version-major-minor": "2022.1"
+      "version": "2022.1.1",
+      "sha256": "93861349ed5eb2972e54b2c98d81baffc933cbb6ca5afb7572656051806dd28f",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2022.1.1-aarch64.dmg",
+      "version-major-minor": "2022.1",
+      "build_number": "221.5591.52"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg",
-      "version": "2022.1",
-      "sha256": "273f40eda119a034ada821db2257e3b5c2bfb835c287365398237f5d9a9daad3",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2022.1-aarch64.dmg",
-      "version-major-minor": "2022.1"
+      "version": "2022.1.1",
+      "sha256": "a12a1c0fa775a7105e21e6f4fe747a81f771d1629b9eb6786aad69491e812aff",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2022.1.1-aarch64.dmg",
+      "version-major-minor": "2022.1",
+      "build_number": "221.5591.20"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.dmg",
-      "version": "2022.1",
-      "sha256": "06d932a587adcd25b4e70d0b27c2c229381144deaef90cbcdc345edd822e04ed",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2022.1-aarch64.dmg",
-      "version-major-minor": "2022.1"
+      "version": "2022.1.1",
+      "sha256": "fb0a09e01f04ae0c74e5f3f7f47217af93059ff11c02ece142b0bdfb13fabcf6",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2022.1.1-aarch64.dmg",
+      "version-major-minor": "2022.1",
+      "build_number": "221.5591.54"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.dmg",
-      "version": "2022.1",
-      "sha256": "96ec148af1b20ea9d2cb6f8b1f268f96607269e8dd3caf521b48464fe21a7177",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2022.1-aarch64.dmg",
-      "version-major-minor": "2022.1"
+      "version": "2022.1.1",
+      "sha256": "0d23797f0e2dc881396a683d6fce35c6e347b47753102a3a35e4eb2d893be4aa",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2022.1.1-aarch64.dmg",
+      "version-major-minor": "2022.1",
+      "build_number": "221.5591.52"
     }
   }
 }
