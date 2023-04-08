From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kde/frameworks: 5.104 -> 5.105
Date: Sat, 08 Apr 2023 18:31:39 +0000
Message-ID: <225321.patch.a599a94d2162@nixpkgs.nixlore.dev>
In-Reply-To: <225321@nixpkgs.nixlore.dev>
References: <225321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225321/commits/a599a94d2162217abbf8379941d5e02e3cd1ebbc
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/kde-frameworks/fetch.sh         |   2 +-
 .../libraries/kde-frameworks/srcs.nix         | 664 +++++++++---------
 2 files changed, 333 insertions(+), 333 deletions(-)

diff --git a/pkgs/development/libraries/kde-frameworks/fetch.sh b/pkgs/development/libraries/kde-frameworks/fetch.sh
index 2aa04acc1318..356f5cfa6fe9 100644
--- a/pkgs/development/libraries/kde-frameworks/fetch.sh
+++ b/pkgs/development/libraries/kde-frameworks/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/frameworks/5.104/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/frameworks/5.105/ -A '*.tar.xz' )
diff --git a/pkgs/development/libraries/kde-frameworks/srcs.nix b/pkgs/development/libraries/kde-frameworks/srcs.nix
index d47c7152f58b..74156efa2031 100644
--- a/pkgs/development/libraries/kde-frameworks/srcs.nix
+++ b/pkgs/development/libraries/kde-frameworks/srcs.nix
@@ -4,667 +4,667 @@
 
 {
   attica = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/attica-5.104.0.tar.xz";
-      sha256 = "0vxlh4qaws64qns13jpf026fxknpscj312vr3vpw8vwq8201qjf3";
-      name = "attica-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/attica-5.105.0.tar.xz";
+      sha256 = "1f8964vy4i2bmd7vh8fjcly2ya9lfjnd3k4c59x3hps3fk6ly72z";
+      name = "attica-5.105.0.tar.xz";
     };
   };
   baloo = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/baloo-5.104.0.tar.xz";
-      sha256 = "0akklz0r4pc7dyk7jxf1hh8qz1i6hfvnbi3s0smsznm5f5x1ywls";
-      name = "baloo-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/baloo-5.105.0.tar.xz";
+      sha256 = "1igln5dfrcqrgh26dblma8pq2rhd4y633f14wz996sdzr8d7wgwd";
+      name = "baloo-5.105.0.tar.xz";
     };
   };
   bluez-qt = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/bluez-qt-5.104.0.tar.xz";
-      sha256 = "1xg9i1f1jb53a937m7gky1jvglivqp1jf41krs781d5mb9kpw6vh";
-      name = "bluez-qt-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/bluez-qt-5.105.0.tar.xz";
+      sha256 = "10ym2gs9zdc1724qqzc6vn7p9v6c58mxzgv82ry5qypx98r4kvf6";
+      name = "bluez-qt-5.105.0.tar.xz";
     };
   };
   breeze-icons = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/breeze-icons-5.104.0.tar.xz";
-      sha256 = "0smfx8r4pmfj2qbk5cfsngyw8psv5sgk4f466z6pl73gzg1sqbgz";
-      name = "breeze-icons-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/breeze-icons-5.105.0.tar.xz";
+      sha256 = "0yd6v226a7yryp5lc1mma82d7lrpz2ajj4qkzcgcmm59l2fb0a13";
+      name = "breeze-icons-5.105.0.tar.xz";
     };
   };
   extra-cmake-modules = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/extra-cmake-modules-5.104.0.tar.xz";
-      sha256 = "1nc5ynfz903jc87xawnww3pf1y73x9jvmxnbrj24nqv6vcgv57p4";
-      name = "extra-cmake-modules-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/extra-cmake-modules-5.105.0.tar.xz";
+      sha256 = "0nrn667dhqw728c5zmfcyf2h03rx5nbdkii1p3fklalgbypggfsr";
+      name = "extra-cmake-modules-5.105.0.tar.xz";
     };
   };
   frameworkintegration = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/frameworkintegration-5.104.0.tar.xz";
-      sha256 = "1s5r72ghs0xkk397693j6vvdi8vk5hkni78rrk0h63fw2x2hgj2i";
-      name = "frameworkintegration-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/frameworkintegration-5.105.0.tar.xz";
+      sha256 = "0wdgk9hlafcld89svvlsnd8j4n0nshzcvb57vyvrvaasa0rpffi5";
+      name = "frameworkintegration-5.105.0.tar.xz";
     };
   };
   kactivities = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kactivities-5.104.0.tar.xz";
-      sha256 = "0lvrj7q88vgivl0jg2c8kayj9r0zjnpi5l7y87sdwi1sfqjibhr9";
-      name = "kactivities-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kactivities-5.105.0.tar.xz";
+      sha256 = "1cphdhbarafz7a0ccnr654nja93hjv9xfhwzld9kkl4g50y07m4g";
+      name = "kactivities-5.105.0.tar.xz";
     };
   };
   kactivities-stats = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kactivities-stats-5.104.0.tar.xz";
-      sha256 = "0hxskcsbplj4s1cdkwhvwpxrinqhyqkmg8kf9dghsybfs6gkb7jf";
-      name = "kactivities-stats-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kactivities-stats-5.105.0.tar.xz";
+      sha256 = "02j2mpn0b59rqrafssjj8vxrrp6xjrjrqsfsswzdvhhm8yykllff";
+      name = "kactivities-stats-5.105.0.tar.xz";
     };
   };
   kapidox = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kapidox-5.104.0.tar.xz";
-      sha256 = "0khrk65l1vl8ycghircjln76i2bdlv2xq7yq2pgqqfiaqmgd02c8";
-      name = "kapidox-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kapidox-5.105.0.tar.xz";
+      sha256 = "09d1abx70wmkpfpy1iq8dyg63i2r2qzxy2v3vmhsdnf92zbf3wb8";
+      name = "kapidox-5.105.0.tar.xz";
     };
   };
   karchive = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/karchive-5.104.0.tar.xz";
-      sha256 = "0bpx6iankpgssfqiyz8vaz3vrkq2zipxd4h5gn8x46k9d3z3sbxn";
-      name = "karchive-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/karchive-5.105.0.tar.xz";
+      sha256 = "0jcpva3w3zpxg4a1wk8wbip74pm3cisq3pf7c51ffpsj9k7rbvvp";
+      name = "karchive-5.105.0.tar.xz";
     };
   };
   kauth = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kauth-5.104.0.tar.xz";
-      sha256 = "07jqgndkvrxdjwya0qlghq79wl28hlsnyad6wlvg3hb6ircqch31";
-      name = "kauth-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kauth-5.105.0.tar.xz";
+      sha256 = "0cr8djdrw852wrbp22hlqwpywpmizdabc2hf31pj56nal8w0hrhw";
+      name = "kauth-5.105.0.tar.xz";
     };
   };
   kbookmarks = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kbookmarks-5.104.0.tar.xz";
-      sha256 = "0m33jd30kd214wf4v78rfjfffqbr69y72n9likfcdkrk09cnbrc5";
-      name = "kbookmarks-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kbookmarks-5.105.0.tar.xz";
+      sha256 = "10x16020kccinac2fcbdlsxlr9nhg8r1i7kw43s3kla8xxdn43yb";
+      name = "kbookmarks-5.105.0.tar.xz";
     };
   };
   kcalendarcore = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kcalendarcore-5.104.0.tar.xz";
-      sha256 = "0chlr9kazgkiasx18gxckiys1dapvjs0bkyh7yirjmzkgazkf44f";
-      name = "kcalendarcore-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kcalendarcore-5.105.0.tar.xz";
+      sha256 = "1p5b53py4dzsmck8wvwc4q8k53a7dl1s5v4dvp7j2dr4ngci7lpy";
+      name = "kcalendarcore-5.105.0.tar.xz";
     };
   };
   kcmutils = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kcmutils-5.104.0.tar.xz";
-      sha256 = "12hns58m4h768nfgspsac6ch0h95si6gf2j2dgr24ia4s241ajvm";
-      name = "kcmutils-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kcmutils-5.105.0.tar.xz";
+      sha256 = "0a99kgcgbmhc1nb46prffqzv84vgywmslij5lbn4p8j7wlvy8drf";
+      name = "kcmutils-5.105.0.tar.xz";
     };
   };
   kcodecs = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kcodecs-5.104.0.tar.xz";
-      sha256 = "0swxj2kr37pnwdxsipfii8q02g58lvm9lsh4kflqgfjyhvv0kjby";
-      name = "kcodecs-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kcodecs-5.105.0.tar.xz";
+      sha256 = "0wp5a177ymnghyxz53rx1vg7by3g0rj2ff5a8wyzmjds9xfwdqy2";
+      name = "kcodecs-5.105.0.tar.xz";
     };
   };
   kcompletion = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kcompletion-5.104.0.tar.xz";
-      sha256 = "045m5q1mh2c65zj5lb999p5i2ag346rg439gqq2dz0qjhx305vdh";
-      name = "kcompletion-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kcompletion-5.105.0.tar.xz";
+      sha256 = "10dri1bm6mwc4h75mm7g9p7rr9aq124d73wmawrrvr5lm0ifhxkf";
+      name = "kcompletion-5.105.0.tar.xz";
     };
   };
   kconfig = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kconfig-5.104.0.tar.xz";
-      sha256 = "0f19xj1a3ra3j93i1zzypqqw55dxjgc6baam2yq3x3p7n2vsdrxq";
-      name = "kconfig-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kconfig-5.105.0.tar.xz";
+      sha256 = "0lp1c1bsavkf2w9hjcqnn74x2q9rqdna8hx2a1shcfg9l4bgb59y";
+      name = "kconfig-5.105.0.tar.xz";
     };
   };
   kconfigwidgets = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kconfigwidgets-5.104.0.tar.xz";
-      sha256 = "08j5svm9ggrl8akq0w13wlw17cv4d4lvw4ggg26a3j512fw1947b";
-      name = "kconfigwidgets-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kconfigwidgets-5.105.0.tar.xz";
+      sha256 = "0jnrqki9h5xp93n83hrzpfs554lfjkbq8m8id5xwqzd020w4v3q6";
+      name = "kconfigwidgets-5.105.0.tar.xz";
     };
   };
   kcontacts = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kcontacts-5.104.0.tar.xz";
-      sha256 = "1jaj73jpdnvcia8q0kzrixpradcv3j9r2hln5mq9r0rssbj66h6m";
-      name = "kcontacts-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kcontacts-5.105.0.tar.xz";
+      sha256 = "0f5kp982ad0p3syz8kddh3kcjl20112q0lykxli0bvi7acgx3vbd";
+      name = "kcontacts-5.105.0.tar.xz";
     };
   };
   kcoreaddons = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kcoreaddons-5.104.0.tar.xz";
-      sha256 = "0h2fg77gg4z3my06111whnlmrb2939igwg6c1m406v7dgx50sxpd";
-      name = "kcoreaddons-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kcoreaddons-5.105.0.tar.xz";
+      sha256 = "18ns7199bk895z3vb8p6jy7ikam917qp0gb4kbkkz5mkbfnd6p4i";
+      name = "kcoreaddons-5.105.0.tar.xz";
     };
   };
   kcrash = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kcrash-5.104.0.tar.xz";
-      sha256 = "15palx95pkbxf83nn7qalh80whfp7msn4i049zbsjl9fkr7h1mhj";
-      name = "kcrash-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kcrash-5.105.0.tar.xz";
+      sha256 = "1j7144lslvz8a66106yqvv1jf77ni9gcf8zmm2kp96icjacpf27f";
+      name = "kcrash-5.105.0.tar.xz";
     };
   };
   kdav = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kdav-5.104.0.tar.xz";
-      sha256 = "0waw2saxlwsf22q3zlwz10vh6wcwabd3i5cbwnhlli2z86l7p2bg";
-      name = "kdav-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kdav-5.105.0.tar.xz";
+      sha256 = "0dg3if10l406pxmgp1jz1wmxh4sbm5yw2jg0hx1hfckay53pbqix";
+      name = "kdav-5.105.0.tar.xz";
     };
   };
   kdbusaddons = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kdbusaddons-5.104.0.tar.xz";
-      sha256 = "1d2nzlw069m3m9i2x1rkqd4agssgckl2g7kjd0vvq1y4h42dssjc";
-      name = "kdbusaddons-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kdbusaddons-5.105.0.tar.xz";
+      sha256 = "1pgybz1ah2dj9ki0i5b8m1q0vgv98zcj6nphvj2k9vw59llpn9as";
+      name = "kdbusaddons-5.105.0.tar.xz";
     };
   };
   kdeclarative = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kdeclarative-5.104.0.tar.xz";
-      sha256 = "1h76xn6f8wyw3bryxxvj90vah25z3kp2n0rx41gv0j11gsyr99w2";
-      name = "kdeclarative-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kdeclarative-5.105.0.tar.xz";
+      sha256 = "1r4ajn5pgmkginzk3q6mps7xkag48cq4zccw0dd3zjcvkz32vkj4";
+      name = "kdeclarative-5.105.0.tar.xz";
     };
   };
   kded = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kded-5.104.0.tar.xz";
-      sha256 = "1by4gakr17cxpl0frcly73szpq95k5d6lgv4qmr5skn468h9g197";
-      name = "kded-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kded-5.105.0.tar.xz";
+      sha256 = "1ysiv0z39i0msnqm483r5q909kc6d5y62hw02asn1kjhx1p8sn5c";
+      name = "kded-5.105.0.tar.xz";
     };
   };
   kdelibs4support = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/portingAids/kdelibs4support-5.104.0.tar.xz";
-      sha256 = "1wim766adlxkig7wmpb9jvv6d2navf3n24h9gj8hbkk4721bgalv";
-      name = "kdelibs4support-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/portingAids/kdelibs4support-5.105.0.tar.xz";
+      sha256 = "1vc7iwngfmfwx942lwyw240szz7vyrym9mnf2k0fwfi93hi52l2d";
+      name = "kdelibs4support-5.105.0.tar.xz";
     };
   };
   kdesignerplugin = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/portingAids/kdesignerplugin-5.104.0.tar.xz";
-      sha256 = "10w1jvr47579azrg1h6bxxy7b6rshpzj5mkxkqynhf3ryd2056xw";
-      name = "kdesignerplugin-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/portingAids/kdesignerplugin-5.105.0.tar.xz";
+      sha256 = "0rmashvv60kfhl5g50p0jbzn7hrfywq4pdcgmd88ab9biiljwj77";
+      name = "kdesignerplugin-5.105.0.tar.xz";
     };
   };
   kdesu = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kdesu-5.104.0.tar.xz";
-      sha256 = "1ckfic4zvmn0mab1aklg28f77w23rinpqm8yyx5g10b8dcgyp7i1";
-      name = "kdesu-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kdesu-5.105.0.tar.xz";
+      sha256 = "0mc60zg7hmw6465d35rxx8vh8d5f5v1yj8zxpscw43n3jgdlv9hj";
+      name = "kdesu-5.105.0.tar.xz";
     };
   };
   kdewebkit = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/portingAids/kdewebkit-5.104.0.tar.xz";
-      sha256 = "1dl62bf0kxcnwzghbrrrh7p1awjyck41bqg907y49i76hflimqj0";
-      name = "kdewebkit-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/portingAids/kdewebkit-5.105.0.tar.xz";
+      sha256 = "165nlkk9d6lzmpa1cdp9l5rydl82fs4xafqgilkqv4z1swc0sxiq";
+      name = "kdewebkit-5.105.0.tar.xz";
     };
   };
   kdnssd = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kdnssd-5.104.0.tar.xz";
-      sha256 = "1zk0rxrm63xdjjspa63smw4x9rsc5sakcxpaiysf265605yma89v";
-      name = "kdnssd-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kdnssd-5.105.0.tar.xz";
+      sha256 = "1m18g3ya3wy3gmfqfh49vm1nqk0kyvxjwhmrhv3x0rj6b0vxwrf5";
+      name = "kdnssd-5.105.0.tar.xz";
     };
   };
   kdoctools = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kdoctools-5.104.0.tar.xz";
-      sha256 = "1p243fzm135vbqgdrpj9rah3ywaipsdamgz3add3an4cpk94wnqi";
-      name = "kdoctools-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kdoctools-5.105.0.tar.xz";
+      sha256 = "08h9idr3rmcay7lgnk6p8gmrm034hd7zp15s3516hijcj5qlnkhv";
+      name = "kdoctools-5.105.0.tar.xz";
     };
   };
   kemoticons = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kemoticons-5.104.0.tar.xz";
-      sha256 = "1q62jjpyf7sfd45ksb01mpls3vp4bfh58sdp4bk0chnq0nlz6qff";
-      name = "kemoticons-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kemoticons-5.105.0.tar.xz";
+      sha256 = "0i26qpd3c7sldvcp03w7q7ddhb6rxqk2izwz3kpsxkvh54xvfa60";
+      name = "kemoticons-5.105.0.tar.xz";
     };
   };
   kfilemetadata = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kfilemetadata-5.104.0.tar.xz";
-      sha256 = "016mdmnykcbgpms6xwxfavkq2cs289626bhpffhsgipf3sg1jkqy";
-      name = "kfilemetadata-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kfilemetadata-5.105.0.tar.xz";
+      sha256 = "0arfn0hfaplnjchmv9p8m25qbzsz2ai584s7zv57kiwjn6xg4kn6";
+      name = "kfilemetadata-5.105.0.tar.xz";
     };
   };
   kglobalaccel = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kglobalaccel-5.104.0.tar.xz";
-      sha256 = "1bkyp9x7cf9qp1mn67s7hzxzz7mvafgvdbqrmywrklxl82azilnr";
-      name = "kglobalaccel-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kglobalaccel-5.105.0.tar.xz";
+      sha256 = "1554zdfwsqcsv6ssip9rx9xnqzirilxqbjaalrzx91kxhpbgic58";
+      name = "kglobalaccel-5.105.0.tar.xz";
     };
   };
   kguiaddons = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kguiaddons-5.104.0.tar.xz";
-      sha256 = "03c4jcz8q0bn4r9d55f9d94330m1chk934z8x7wzcjk8bgi8v3gv";
-      name = "kguiaddons-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kguiaddons-5.105.0.tar.xz";
+      sha256 = "1w8slfphzqvdnjaw6vv4fpk1xqd7i9d55bmd6fawcvz9bkh8qcb6";
+      name = "kguiaddons-5.105.0.tar.xz";
     };
   };
   kholidays = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kholidays-5.104.0.tar.xz";
-      sha256 = "0b98z4psq6b1jl63r821sr327cxgps77l2ngg3d2fp5ns4ly8ks8";
-      name = "kholidays-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kholidays-5.105.0.tar.xz";
+      sha256 = "02lcl93ppw0i6b91y276fdd61d74dhvsxs95cqm47f9xiqhhra2v";
+      name = "kholidays-5.105.0.tar.xz";
     };
   };
   khtml = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/portingAids/khtml-5.104.0.tar.xz";
-      sha256 = "0iy4yq83xflbj8l91ki63wk2y08lgw1dxbc1m5nxjr7krrsah6z1";
-      name = "khtml-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/portingAids/khtml-5.105.0.tar.xz";
+      sha256 = "085r2ay5bs1vypnnlspd3jbavyp581mcrj1p9cd99b4g033iwf0l";
+      name = "khtml-5.105.0.tar.xz";
     };
   };
   ki18n = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/ki18n-5.104.0.tar.xz";
-      sha256 = "1qafw55ply9k6jhk95s035gr3a1lg56nxdbs5i3zm06652g5p0gy";
-      name = "ki18n-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/ki18n-5.105.0.tar.xz";
+      sha256 = "0flgjlhgnhnz5a6vn28kmgs5f7w7nxm2gwgqjd931aw8q4gws9ms";
+      name = "ki18n-5.105.0.tar.xz";
     };
   };
   kiconthemes = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kiconthemes-5.104.0.tar.xz";
-      sha256 = "1pycdidcgixshlhjfxzivh6fgxygs5p24f4qaf5s5nmca3wxkx3h";
-      name = "kiconthemes-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kiconthemes-5.105.0.tar.xz";
+      sha256 = "1gr37x31y1k06939yrpp4r26zm4y9ial178smjxqrxr3v8sql5qm";
+      name = "kiconthemes-5.105.0.tar.xz";
     };
   };
   kidletime = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kidletime-5.104.0.tar.xz";
-      sha256 = "0qc032mwd538s0lk6p0zks44jwdh1wdqicgpcw8jlk3rn9xslm4a";
-      name = "kidletime-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kidletime-5.105.0.tar.xz";
+      sha256 = "0bpv6g882n84swq56lmzmv4zn97jqiz4aivxszs40qicnmy4krlb";
+      name = "kidletime-5.105.0.tar.xz";
     };
   };
   kimageformats = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kimageformats-5.104.0.tar.xz";
-      sha256 = "0pdl9gap5r5i6hcfx9443iw8f763nn7c9n4b0s9mnxzzmfs2px3r";
-      name = "kimageformats-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kimageformats-5.105.0.tar.xz";
+      sha256 = "1z6hhympnrl0nmgj085smnxhbxa55zzldqh8i6m51s7r77bym9jf";
+      name = "kimageformats-5.105.0.tar.xz";
     };
   };
   kinit = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kinit-5.104.0.tar.xz";
-      sha256 = "0d3jpmqylmgcxi7p21ij2nkvgmclkigjcfyypnhfqnzpja8nhy3i";
-      name = "kinit-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kinit-5.105.0.tar.xz";
+      sha256 = "1knlkqprzggl7gsbvjq453l81dbg3abmyjckhmcc7zwwz59d1p20";
+      name = "kinit-5.105.0.tar.xz";
     };
   };
   kio = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kio-5.104.0.tar.xz";
-      sha256 = "0473vlk0wpbz4nz2cyv19qkdblg6bdqs96kvrk26yh3jvsjr72ss";
-      name = "kio-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kio-5.105.0.tar.xz";
+      sha256 = "0zb7p3707sr2pba00b60m07n7b126ypcj8j2yxrqjj6cscai35qz";
+      name = "kio-5.105.0.tar.xz";
     };
   };
   kirigami2 = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kirigami2-5.104.0.tar.xz";
-      sha256 = "1cfs1fmwxk3sjv75kz42a8w19kdcl3yvqbjncwzwa8qkgdfy8dx0";
-      name = "kirigami2-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kirigami2-5.105.0.tar.xz";
+      sha256 = "1p45ylh7sl5vxk8vydfw29374xi5v2m7g5vh5qpbigglc8bgxhin";
+      name = "kirigami2-5.105.0.tar.xz";
     };
   };
   kitemmodels = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kitemmodels-5.104.0.tar.xz";
-      sha256 = "1mqqgddz9ci97zzs5xpj8vihklsxxmf6a4996gil6x30zki2zb0b";
-      name = "kitemmodels-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kitemmodels-5.105.0.tar.xz";
+      sha256 = "08qmg6iwn7smf0g88qibj2qh407smsvs07wf73iissjgkr1ri1yj";
+      name = "kitemmodels-5.105.0.tar.xz";
     };
   };
   kitemviews = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kitemviews-5.104.0.tar.xz";
-      sha256 = "1g28bb3qpha2lfmxcjzwjy6fzjmykr71jkn6g7x1jwqqik30v4ll";
-      name = "kitemviews-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kitemviews-5.105.0.tar.xz";
+      sha256 = "1k9mcaharl1in0jjdk5yfgrmpjdj2z3iznsiic46w5a9660c1ni5";
+      name = "kitemviews-5.105.0.tar.xz";
     };
   };
   kjobwidgets = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kjobwidgets-5.104.0.tar.xz";
-      sha256 = "18gyp1p2bldyn5l97x0lvqmdl983k7wgw427a5m6c85zscj4299v";
-      name = "kjobwidgets-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kjobwidgets-5.105.0.tar.xz";
+      sha256 = "1rnygv7nlcdgllfv782w83x1j5wmrdvvpsy4qvclnyyilp7srvdp";
+      name = "kjobwidgets-5.105.0.tar.xz";
     };
   };
   kjs = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/portingAids/kjs-5.104.0.tar.xz";
-      sha256 = "0dgb8impa7r8pp9q0d7kswy95lpn47b81wwwfz7a6hzsjpqb7mmx";
-      name = "kjs-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/portingAids/kjs-5.105.0.tar.xz";
+      sha256 = "076kgk3xwx202wr6g9z8y8a41h7yv1a1mi6n4b33h07bghv7vy4k";
+      name = "kjs-5.105.0.tar.xz";
     };
   };
   kjsembed = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/portingAids/kjsembed-5.104.0.tar.xz";
-      sha256 = "02xisllcg89lnywpnhnhbgk6dfsr1lgh2d58a8yczcn5vm9zh4dh";
-      name = "kjsembed-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/portingAids/kjsembed-5.105.0.tar.xz";
+      sha256 = "1d933cfjf76db08dai04r5j7vwz5dsl49h6ykb0ljmilccsz52la";
+      name = "kjsembed-5.105.0.tar.xz";
     };
   };
   kmediaplayer = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/portingAids/kmediaplayer-5.104.0.tar.xz";
-      sha256 = "120avg4a36yzpj8ni5zbrwdwc1p9nzbaw2hbz88w636llv10ymg7";
-      name = "kmediaplayer-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/portingAids/kmediaplayer-5.105.0.tar.xz";
+      sha256 = "1n2znpn5sxh5a86mqkd2db348fhcybvqwcfy7168g38zflhv1cvx";
+      name = "kmediaplayer-5.105.0.tar.xz";
     };
   };
   knewstuff = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/knewstuff-5.104.0.tar.xz";
-      sha256 = "0p2a6pqgi25mh9q6v6scxwm73mbqvpvsvlm02vfad1vgflwwz6zq";
-      name = "knewstuff-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/knewstuff-5.105.0.tar.xz";
+      sha256 = "0zpwym41pagwgh17myw727irjs56gzshz6nb2ib41l1cw6xcnn47";
+      name = "knewstuff-5.105.0.tar.xz";
     };
   };
   knotifications = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/knotifications-5.104.0.tar.xz";
-      sha256 = "060dqk7jarc8sx133n6chs04igv5f3ag7xxiqxr3xrvzx69h4vf7";
-      name = "knotifications-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/knotifications-5.105.0.tar.xz";
+      sha256 = "0damhk6pdw31dypzfdfvrf5qm567yg4kjz1cdn7mq15yj8gys91b";
+      name = "knotifications-5.105.0.tar.xz";
     };
   };
   knotifyconfig = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/knotifyconfig-5.104.0.tar.xz";
-      sha256 = "0a5f5n904c7gn739fs56qbyz8rw50rdd9ijwvsiamdvqcg3z58jd";
-      name = "knotifyconfig-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/knotifyconfig-5.105.0.tar.xz";
+      sha256 = "1hvpjj5i253jfnyyg469bbd47mhr0mplpnhmbm6hrf4bpy3h1fp2";
+      name = "knotifyconfig-5.105.0.tar.xz";
     };
   };
   kpackage = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kpackage-5.104.0.tar.xz";
-      sha256 = "1945l5fcxv3k791zgvp00d2bxwh2805vjjmrcngyzlvyprb8la77";
-      name = "kpackage-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kpackage-5.105.0.tar.xz";
+      sha256 = "0rb798f1p8kk9fj68isw5ryxq2hp9gpj694zbhmkkdnxaralvbnc";
+      name = "kpackage-5.105.0.tar.xz";
     };
   };
   kparts = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kparts-5.104.0.tar.xz";
-      sha256 = "1k80wx8jk19add3v1bmp1065nczc0cwd6qycj6cnd428ri30d936";
-      name = "kparts-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kparts-5.105.0.tar.xz";
+      sha256 = "175pjl6wba3g67icfv1wk8dijidmwdnh47j8av8x0xnd1xv3605b";
+      name = "kparts-5.105.0.tar.xz";
     };
   };
   kpeople = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kpeople-5.104.0.tar.xz";
-      sha256 = "15kc5q54gq01wpyc94r59vxdrv02fngwapshq57adw7aqw8ya2w2";
-      name = "kpeople-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kpeople-5.105.0.tar.xz";
+      sha256 = "01j71ps6qni42vnvnqh597zd1drvjadss5ay0cgfk6yviia8w2dc";
+      name = "kpeople-5.105.0.tar.xz";
     };
   };
   kplotting = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kplotting-5.104.0.tar.xz";
-      sha256 = "029z4k76adhzyf7mbwhpilkrzpjj9cj7rz32fvpvl4h5m9q4ryax";
-      name = "kplotting-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kplotting-5.105.0.tar.xz";
+      sha256 = "02qhvw73qyjkx12mg6lp33fpwwm4z6qbkr965i1w2nzzvwa3bkn9";
+      name = "kplotting-5.105.0.tar.xz";
     };
   };
   kpty = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kpty-5.104.0.tar.xz";
-      sha256 = "01jmxa80s4dv0a46f8hkfm4sdz59zq0fanq8bj9hpn45jcj2w9dz";
-      name = "kpty-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kpty-5.105.0.tar.xz";
+      sha256 = "0sk1s3gqzxd5kh7wz7lcr9yjgkzrw90f1hqrc696x2v7p70ylb5s";
+      name = "kpty-5.105.0.tar.xz";
     };
   };
   kquickcharts = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kquickcharts-5.104.0.tar.xz";
-      sha256 = "09g3hjfmzpqflkc1winlavwrjy41zq3rbcndiy210g688n2i5l6r";
-      name = "kquickcharts-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kquickcharts-5.105.0.tar.xz";
+      sha256 = "00y9na28c3qs1qv7ifkpsr0rvz2m2bskqknnqijlxmz3rc5hh94a";
+      name = "kquickcharts-5.105.0.tar.xz";
     };
   };
   kross = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/portingAids/kross-5.104.0.tar.xz";
-      sha256 = "04pyw1gy6swr86papghgi9l9gxc9qw5bwirrcxmw7ic6cga1ap3v";
-      name = "kross-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/portingAids/kross-5.105.0.tar.xz";
+      sha256 = "1yip8d1zjzf40g0xni856zg085rswd5i50myr97czmwnfb41wjz5";
+      name = "kross-5.105.0.tar.xz";
     };
   };
   krunner = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/krunner-5.104.0.tar.xz";
-      sha256 = "193q5hrcffxh99ms06qfrkmxc4h56qacgqfzimdq1smnwplnjwjs";
-      name = "krunner-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/krunner-5.105.0.tar.xz";
+      sha256 = "025gdmdx67zblqziab43q6cj6jcvacrgc7raz335455n5k88lnvq";
+      name = "krunner-5.105.0.tar.xz";
     };
   };
   kservice = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kservice-5.104.0.tar.xz";
-      sha256 = "18yqi975nd5g6kfys23p28kchn6sp74x7fsagkwi0npa72bi0nr1";
-      name = "kservice-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kservice-5.105.0.tar.xz";
+      sha256 = "0367wc12cyr4l96r0plvsxig49iz77kh2s89xnhg8h20jm00j0di";
+      name = "kservice-5.105.0.tar.xz";
     };
   };
   ktexteditor = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/ktexteditor-5.104.0.tar.xz";
-      sha256 = "1rjizg18d3c2qs5jr9zr35c335sb8p6c8czqwyrrv4zhzdvivq9c";
-      name = "ktexteditor-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/ktexteditor-5.105.0.tar.xz";
+      sha256 = "01jiv0zxk8swck1vdlg84599v2qk6vf9ci4vjgyg19jrkb1dxscn";
+      name = "ktexteditor-5.105.0.tar.xz";
     };
   };
   ktextwidgets = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/ktextwidgets-5.104.0.tar.xz";
-      sha256 = "1skxw7i2wdjz5r5v93cqlj4ngr1l8lzjql6fl0ki4jx5x35jizj8";
-      name = "ktextwidgets-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/ktextwidgets-5.105.0.tar.xz";
+      sha256 = "1zb8drbxsmkaqd8yx8d9lyv5g6im8c0qfpl5b91w63pg8havapqf";
+      name = "ktextwidgets-5.105.0.tar.xz";
     };
   };
   kunitconversion = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kunitconversion-5.104.0.tar.xz";
-      sha256 = "1a6p3rmyywjjpiap4k7bvqh1f2h3pgbccq5jz21s4swk06k8762h";
-      name = "kunitconversion-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kunitconversion-5.105.0.tar.xz";
+      sha256 = "0khlhr0ahhdgxlah2f2hclqb1q99nkpkvm6akz30vgxyh5a58s9z";
+      name = "kunitconversion-5.105.0.tar.xz";
     };
   };
   kwallet = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kwallet-5.104.0.tar.xz";
-      sha256 = "1d9v786g6729j0nbaqi6hwkd16vcyxi5ggi7m6yp7rfayh5l4n30";
-      name = "kwallet-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kwallet-5.105.0.tar.xz";
+      sha256 = "1ycy4hi1blq2nmwcbmn1md09g9f1s98z2vymdbpwlhcc74kizsqd";
+      name = "kwallet-5.105.0.tar.xz";
     };
   };
   kwayland = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kwayland-5.104.0.tar.xz";
-      sha256 = "0xp0py9z3jqh1lg03rqcrz919a5l3cxkp3fg9bpvmkc5iql61sq5";
-      name = "kwayland-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kwayland-5.105.0.tar.xz";
+      sha256 = "13ila8daymsninh5bcx2ynglrcglsls4pg8cp281cm20q56y4z81";
+      name = "kwayland-5.105.0.tar.xz";
     };
   };
   kwidgetsaddons = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kwidgetsaddons-5.104.0.tar.xz";
-      sha256 = "081i2awi4xx9wi576n123ivwkqhjf75811qd0z91mra3rm9bbfsa";
-      name = "kwidgetsaddons-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kwidgetsaddons-5.105.0.tar.xz";
+      sha256 = "07kzdafxzmcbrk5w1mk91amndp7xbqs1hp192pk9w2vrvkgckj5d";
+      name = "kwidgetsaddons-5.105.0.tar.xz";
     };
   };
   kwindowsystem = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kwindowsystem-5.104.0.tar.xz";
-      sha256 = "06pqda7f6ccyhiakw8y8d60iz09hkn9784xadgyjszdv9qsyw43b";
-      name = "kwindowsystem-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kwindowsystem-5.105.0.tar.xz";
+      sha256 = "0jplls821dr16wf194yfd07yqfs9m1hzwpfb3qmcwj53vlp07y20";
+      name = "kwindowsystem-5.105.0.tar.xz";
     };
   };
   kxmlgui = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/kxmlgui-5.104.0.tar.xz";
-      sha256 = "1rlkghydps36223clfp0xqd3apnqqwkhqwp4q6bh3jmk25a5lpgl";
-      name = "kxmlgui-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/kxmlgui-5.105.0.tar.xz";
+      sha256 = "0s2g3d6hxaqfxj89bv8wlknklg6kx6cya6sgpycq6wj7saz9lyy1";
+      name = "kxmlgui-5.105.0.tar.xz";
     };
   };
   kxmlrpcclient = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/portingAids/kxmlrpcclient-5.104.0.tar.xz";
-      sha256 = "1df3pr2ai1xqc9b5byy19gxy6sav08sykazks5mdcyy5v1zsraci";
-      name = "kxmlrpcclient-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/portingAids/kxmlrpcclient-5.105.0.tar.xz";
+      sha256 = "1l1ckiyqfrqq5q79p87mrmvyba04mvi8snjaamppqfw7mxpdx3ap";
+      name = "kxmlrpcclient-5.105.0.tar.xz";
     };
   };
   modemmanager-qt = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/modemmanager-qt-5.104.0.tar.xz";
-      sha256 = "0v9bk5p6j47nps0walsbh1f71nm8vm3j7p7hf9klfdjxjbc8rzkv";
-      name = "modemmanager-qt-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/modemmanager-qt-5.105.0.tar.xz";
+      sha256 = "1r2wzrp0lvdcrqmnp8yrq420gjfhd63yj1nlwg2ic0mpcsnnzcjw";
+      name = "modemmanager-qt-5.105.0.tar.xz";
     };
   };
   networkmanager-qt = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/networkmanager-qt-5.104.0.tar.xz";
-      sha256 = "1263l7i2yh2nsmmcfn7qgmhj1zpwvmykxj2zhrqcwx7mxg7xfaqa";
-      name = "networkmanager-qt-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/networkmanager-qt-5.105.0.tar.xz";
+      sha256 = "1hqlra2ldxscxlprpssc7jhdxvwavk5l55v3drlkfn4l7m54vxxx";
+      name = "networkmanager-qt-5.105.0.tar.xz";
     };
   };
   oxygen-icons5 = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/oxygen-icons5-5.104.0.tar.xz";
-      sha256 = "1s66m4vd7r2b4wf1zw7w84za7v56hilfcww7mxwkzcc8nf4iwpq5";
-      name = "oxygen-icons5-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/oxygen-icons5-5.105.0.tar.xz";
+      sha256 = "0j9vq5xgkyz1arns31g6zicjzf6w3lh7mf94kzkv3x39d488nml2";
+      name = "oxygen-icons5-5.105.0.tar.xz";
     };
   };
   plasma-framework = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/plasma-framework-5.104.0.tar.xz";
-      sha256 = "0ny5h2jirwdvvfvwr9ak8ri0fq4482wbi9sfkffhfh603lgdafzs";
-      name = "plasma-framework-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/plasma-framework-5.105.0.tar.xz";
+      sha256 = "19rw4hkhyb4i98pjswrhs7hvac2bm5a0ba6r8ni9da1ykf77f4ak";
+      name = "plasma-framework-5.105.0.tar.xz";
     };
   };
   prison = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/prison-5.104.0.tar.xz";
-      sha256 = "1f7nh433p1ww1vx9pbr9v9w2hg4hkbhah215afnslfxazcxsr09c";
-      name = "prison-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/prison-5.105.0.tar.xz";
+      sha256 = "0qa2g1k8jwyixxknxx3fxjxnhwzyjvsqc0j59vkk6ynzhmhfq1bf";
+      name = "prison-5.105.0.tar.xz";
     };
   };
   purpose = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/purpose-5.104.0.tar.xz";
-      sha256 = "1h9f7znx0azhwc6ajnj2x7gqxkd0qcz5kcfwwx80yx6if07rlvh8";
-      name = "purpose-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/purpose-5.105.0.tar.xz";
+      sha256 = "05jg22cgcm4isvh7s27glnajqzsxr2n0q3594f9nr2x19rfwm7xq";
+      name = "purpose-5.105.0.tar.xz";
     };
   };
   qqc2-desktop-style = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/qqc2-desktop-style-5.104.0.tar.xz";
-      sha256 = "1g7yqjg1dxgygb3nryb61648frlyd1h75yrmq78dvdc51agywwls";
-      name = "qqc2-desktop-style-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/qqc2-desktop-style-5.105.0.tar.xz";
+      sha256 = "14hs28jhsanjirk4hq4bbdl6y7kr9bc723x2zvncmwlsda5nr3yy";
+      name = "qqc2-desktop-style-5.105.0.tar.xz";
     };
   };
   solid = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/solid-5.104.0.tar.xz";
-      sha256 = "1ks3q4wfrnw7ppsja75qwjsfwdm7h5vbv4lnbg1zxjmlf6y376ia";
-      name = "solid-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/solid-5.105.0.tar.xz";
+      sha256 = "1dda55kbrqww403z9nfhfqvdidh3ajr0m2pqdzs080h6w475rkgx";
+      name = "solid-5.105.0.tar.xz";
     };
   };
   sonnet = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/sonnet-5.104.0.tar.xz";
-      sha256 = "0lxrq3jjs1wl7j1gpj1zxs8jygqlscsv2vbr8n3jzb7ly18nw9qp";
-      name = "sonnet-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/sonnet-5.105.0.tar.xz";
+      sha256 = "13z0014jkiqs1iaxipbvxwciq7l12v327q82v5sijcpjlwnnmvr8";
+      name = "sonnet-5.105.0.tar.xz";
     };
   };
   syndication = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/syndication-5.104.0.tar.xz";
-      sha256 = "0ldz4ln4ibia09zjvvkwl9jijyd8hsf8wj65yh5iypa9qc7ddccb";
-      name = "syndication-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/syndication-5.105.0.tar.xz";
+      sha256 = "1qy52hvpjyxv8d3x1bg30cn6b5icc3ik7693asc0d8v98l4nyqkb";
+      name = "syndication-5.105.0.tar.xz";
     };
   };
   syntax-highlighting = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/syntax-highlighting-5.104.0.tar.xz";
-      sha256 = "0ifdjmirp5qw6ggw7xwygz8ayl0c5vkiy4qa0gc93nq4ky20i382";
-      name = "syntax-highlighting-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/syntax-highlighting-5.105.0.tar.xz";
+      sha256 = "0k0is04mgyw6v3a40i6kvk6vfzmapzmrn7kh6gpiz4ar6chbhn7m";
+      name = "syntax-highlighting-5.105.0.tar.xz";
     };
   };
   threadweaver = {
-    version = "5.104.0";
+    version = "5.105.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.104/threadweaver-5.104.0.tar.xz";
-      sha256 = "0ix616k2527y5wmzykdf2v6h16jk2frgspjqxc308y6gy3yyqgcn";
-      name = "threadweaver-5.104.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.105/threadweaver-5.105.0.tar.xz";
+      sha256 = "1qc6a6ak3sy2jinrg5zhpj6s2mxnc98dnhj36ygcyh6cpl5lmilp";
+      name = "threadweaver-5.105.0.tar.xz";
     };
   };
 }
