From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] kde/frameworks: 5.98 -> 5.99
Date: Thu, 15 Sep 2022 17:05:14 +0000
Message-ID: <191357.patch.1a805a718df2@nixpkgs.nixlore.dev>
In-Reply-To: <191357@nixpkgs.nixlore.dev>
References: <191357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191357/commits/1a805a718df2360663c686de12a8727de57a90bf
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/kde-frameworks/fetch.sh         |   2 +-
 .../libraries/kde-frameworks/srcs.nix         | 664 +++++++++---------
 2 files changed, 333 insertions(+), 333 deletions(-)

diff --git a/pkgs/development/libraries/kde-frameworks/fetch.sh b/pkgs/development/libraries/kde-frameworks/fetch.sh
index e7704c32122b..168ab3bdf63e 100644
--- a/pkgs/development/libraries/kde-frameworks/fetch.sh
+++ b/pkgs/development/libraries/kde-frameworks/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/frameworks/5.98/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/frameworks/5.99/ -A '*.tar.xz' )
diff --git a/pkgs/development/libraries/kde-frameworks/srcs.nix b/pkgs/development/libraries/kde-frameworks/srcs.nix
index 6b03f50687a2..2c7ae1f8a4b2 100644
--- a/pkgs/development/libraries/kde-frameworks/srcs.nix
+++ b/pkgs/development/libraries/kde-frameworks/srcs.nix
@@ -4,667 +4,667 @@
 
 {
   attica = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/attica-5.98.0.tar.xz";
-      sha256 = "0w1w6w2jia1q32jnn2dhyxmkq64ha1dcbsqj233v4f224rp3aknp";
-      name = "attica-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/attica-5.99.0.tar.xz";
+      sha256 = "1cb3cdn8v68d14l7gax4zdjk0vgqwj6gxmdnzhf9qfvik6rd6nhp";
+      name = "attica-5.99.0.tar.xz";
     };
   };
   baloo = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/baloo-5.98.0.tar.xz";
-      sha256 = "0x515lnvrzlnsv5i924q17mzi88k00krj90myad17s0g7p5pi1rw";
-      name = "baloo-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/baloo-5.99.0.tar.xz";
+      sha256 = "0spz0sa2lbdbm12d10bswcyawayxpykk3v8yicv5khgf6adpdyq0";
+      name = "baloo-5.99.0.tar.xz";
     };
   };
   bluez-qt = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/bluez-qt-5.98.0.tar.xz";
-      sha256 = "0h2k2qiskn921cpni5rs7x5ahric6dlllwsrk77akpi4xcsrip2g";
-      name = "bluez-qt-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/bluez-qt-5.99.0.tar.xz";
+      sha256 = "11fg7lk1yxj5dfq7s8z17n9prvnqfvk1hsgyd1ygi1x1d2qipjg7";
+      name = "bluez-qt-5.99.0.tar.xz";
     };
   };
   breeze-icons = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/breeze-icons-5.98.0.tar.xz";
-      sha256 = "0a3zvmhcfsnxv0jpyjny3sl769p99psadl1872v0qlkax47pvsjp";
-      name = "breeze-icons-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/breeze-icons-5.99.0.tar.xz";
+      sha256 = "1z9wrmb4jj7sfnb7kqmx2ww53vily52ycm7rgycr2b1q0jf6j3s8";
+      name = "breeze-icons-5.99.0.tar.xz";
     };
   };
   extra-cmake-modules = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/extra-cmake-modules-5.98.0.tar.xz";
-      sha256 = "0669m98vqy4hpacfjs7xpgjj1bns24kjybrjipxzp82092g8y69w";
-      name = "extra-cmake-modules-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/extra-cmake-modules-5.99.0.tar.xz";
+      sha256 = "0zl0hwp077b8w338bl0210i6892kwfx2vqpn55qvb3b20sk8m081";
+      name = "extra-cmake-modules-5.99.0.tar.xz";
     };
   };
   frameworkintegration = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/frameworkintegration-5.98.0.tar.xz";
-      sha256 = "1mrangjj8lhm4njpkhqna2zwnidkd9crs23gj6kdlwzmiknypi6q";
-      name = "frameworkintegration-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/frameworkintegration-5.99.0.tar.xz";
+      sha256 = "14dx60xvgcb6nf5d83cgm7y6wc8d7ngxg6aaka6k8996qfkczz9k";
+      name = "frameworkintegration-5.99.0.tar.xz";
     };
   };
   kactivities = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kactivities-5.98.0.tar.xz";
-      sha256 = "0n7r88y1b8mph5al2xh8fbw5ckdzdmdzjipf205y20ib35bskd9i";
-      name = "kactivities-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kactivities-5.99.0.tar.xz";
+      sha256 = "1l7jzj3nscfmbiq105v9gkz4sd0c92vydmhw4j9mjjjn16aqbs39";
+      name = "kactivities-5.99.0.tar.xz";
     };
   };
   kactivities-stats = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kactivities-stats-5.98.0.tar.xz";
-      sha256 = "0zvw3km1wf91wl9xbjvawjia0847kbs3js4nbf3d0z87l5h6rbx8";
-      name = "kactivities-stats-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kactivities-stats-5.99.0.tar.xz";
+      sha256 = "0cr0sjk1rwv3zjvmhs2xc7wfs33r9x6padybc7v2aq751gz5cc4k";
+      name = "kactivities-stats-5.99.0.tar.xz";
     };
   };
   kapidox = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kapidox-5.98.0.tar.xz";
-      sha256 = "1k2qk8ibv5dqdhkn2992n8rlmslpmngz83hxb7zrh3pkphdg8v2n";
-      name = "kapidox-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kapidox-5.99.0.tar.xz";
+      sha256 = "15r8x5z50xwfmh507kf3hsr8yqlfank224hfhcrpyl1vi256jb8c";
+      name = "kapidox-5.99.0.tar.xz";
     };
   };
   karchive = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/karchive-5.98.0.tar.xz";
-      sha256 = "1ipj7j1iw6g56z0qppji38h6qwbs05piiqqbsw8hdbf96l6cdiq2";
-      name = "karchive-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/karchive-5.99.0.tar.xz";
+      sha256 = "1z4msj6w7g2fy2mp07aadm9f2qv5x4mhjisv7ppl8hrhz355f6ap";
+      name = "karchive-5.99.0.tar.xz";
     };
   };
   kauth = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kauth-5.98.0.tar.xz";
-      sha256 = "0nzdvx2mibpq1cgzpll9ffjr46vch1qvriaywyqih0iybx6mx5z6";
-      name = "kauth-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kauth-5.99.0.tar.xz";
+      sha256 = "14xz3gh4p7dn0wacjyqwm5x82kiwik3nswx7icmhnq686cvp7fin";
+      name = "kauth-5.99.0.tar.xz";
     };
   };
   kbookmarks = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kbookmarks-5.98.0.tar.xz";
-      sha256 = "1rpjqz2xnpb2wp2k3pjdclbkb0p96y48x6h8l056nr93alxyrqvi";
-      name = "kbookmarks-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kbookmarks-5.99.0.tar.xz";
+      sha256 = "0vb8q69ki6aqmq8hacqq886dl7kwf9zyw015vb52nsinv8zjvf5m";
+      name = "kbookmarks-5.99.0.tar.xz";
     };
   };
   kcalendarcore = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kcalendarcore-5.98.0.tar.xz";
-      sha256 = "16kclspsjzld9n07z1i8li2pc91ihpqhbk46a4s92nsihs2dkayk";
-      name = "kcalendarcore-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kcalendarcore-5.99.0.tar.xz";
+      sha256 = "11zcgjkz0q4da3vxis7b4lg07sfvk01z0dgx1ccpa15ardmc8l8r";
+      name = "kcalendarcore-5.99.0.tar.xz";
     };
   };
   kcmutils = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kcmutils-5.98.0.tar.xz";
-      sha256 = "0jqkg4i16jnxricrhi1cbvv7gjjj7ry3z36mzh11h48ml7rl05qx";
-      name = "kcmutils-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kcmutils-5.99.0.tar.xz";
+      sha256 = "1ljaz8xja2z720cr6n8g2lizsb4kw4vlakfv5xhq466am27csyvm";
+      name = "kcmutils-5.99.0.tar.xz";
     };
   };
   kcodecs = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kcodecs-5.98.0.tar.xz";
-      sha256 = "0n10r7s9r25xp7vlym41qi421kld00niig73yark7yghj0r41jcz";
-      name = "kcodecs-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kcodecs-5.99.0.tar.xz";
+      sha256 = "0xi0hscwf4kv5cp7hxwialy2wqr6ijdh0syh9p43icwx6c8q1kb2";
+      name = "kcodecs-5.99.0.tar.xz";
     };
   };
   kcompletion = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kcompletion-5.98.0.tar.xz";
-      sha256 = "191vid00zskvhl6dgj6yz9iyvwdcmg35l5gq68ggjr17cj59acsf";
-      name = "kcompletion-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kcompletion-5.99.0.tar.xz";
+      sha256 = "14s7nmslli2vaiwg993rg0wvfqlnfcvxadapl41s92iisf6b4m2b";
+      name = "kcompletion-5.99.0.tar.xz";
     };
   };
   kconfig = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kconfig-5.98.0.tar.xz";
-      sha256 = "15m2bggfr682q68dym7nzmvz7q7pwarzijad1wj0r5cs62l3bkjy";
-      name = "kconfig-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kconfig-5.99.0.tar.xz";
+      sha256 = "19jqsah1x1086sqnv5f4bicmi4c5y8idxrx96ji7jign5z9c7isx";
+      name = "kconfig-5.99.0.tar.xz";
     };
   };
   kconfigwidgets = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kconfigwidgets-5.98.0.tar.xz";
-      sha256 = "05bwldqc5k6dlzsxjby5565sch6i0mh7jg5cbyjz24xb1fpj0d7b";
-      name = "kconfigwidgets-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kconfigwidgets-5.99.0.tar.xz";
+      sha256 = "07xzgmx3fvrynzhnnxrdr4536n1v10rwgk2z92q1y1q18cmbwyc5";
+      name = "kconfigwidgets-5.99.0.tar.xz";
     };
   };
   kcontacts = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kcontacts-5.98.0.tar.xz";
-      sha256 = "0g3lg1i9rg7hjw7xjx9228sy54dy35lgwghcjds5cawszl5yi106";
-      name = "kcontacts-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kcontacts-5.99.0.tar.xz";
+      sha256 = "1f3288xll0kd0dyq7namfykq8f9zkg5lm27lk2vfvba4v28hdax5";
+      name = "kcontacts-5.99.0.tar.xz";
     };
   };
   kcoreaddons = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kcoreaddons-5.98.0.tar.xz";
-      sha256 = "0lqmyxqsw7w1qgdgmax63v64cy7dwk7n4zi8k53xmrqjmd9jir52";
-      name = "kcoreaddons-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kcoreaddons-5.99.0.tar.xz";
+      sha256 = "06qkyk3zjkpjd7zynx5krh6k2qx8nxmggyhkvd4dgcbi74ys6xjs";
+      name = "kcoreaddons-5.99.0.tar.xz";
     };
   };
   kcrash = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kcrash-5.98.0.tar.xz";
-      sha256 = "03ba3x9jgp15dxgwbjnv5s98f5di2z4ncp4hiv1qkyiibqqfx6kf";
-      name = "kcrash-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kcrash-5.99.0.tar.xz";
+      sha256 = "1wn3cwdhipw2ry1qf58cf24vq23jg8rnki33vc6mwbi54qkc95p8";
+      name = "kcrash-5.99.0.tar.xz";
     };
   };
   kdav = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kdav-5.98.0.tar.xz";
-      sha256 = "02474a3k7yqgnb1sbxbnm6l4cahn88y2631jvkq9xlmcx7xs2dzi";
-      name = "kdav-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kdav-5.99.0.tar.xz";
+      sha256 = "1r36nlybwwn5pk6q9hl4zkyhp3vyrqdp75g4fd4jj1a2y88yiwzd";
+      name = "kdav-5.99.0.tar.xz";
     };
   };
   kdbusaddons = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kdbusaddons-5.98.0.tar.xz";
-      sha256 = "0fwdmlnci2xn5pi1ywgia3xka3zsh6gl6xpx1gvql7lczk1y490a";
-      name = "kdbusaddons-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kdbusaddons-5.99.0.tar.xz";
+      sha256 = "1n9j9gf4br0vykbwf1n0zcvwfz727d71ny92ka0g97bid7nwrix0";
+      name = "kdbusaddons-5.99.0.tar.xz";
     };
   };
   kdeclarative = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kdeclarative-5.98.0.tar.xz";
-      sha256 = "0y5scmcnzhwvyb7x6fdb59xgdhghw8v9i3r05gx1x7g1gfsw0wh6";
-      name = "kdeclarative-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kdeclarative-5.99.0.tar.xz";
+      sha256 = "191s25l07z0blqcap23l6gbzvxa6pcqhsfaqfkf4f3vap48wr2hn";
+      name = "kdeclarative-5.99.0.tar.xz";
     };
   };
   kded = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kded-5.98.0.tar.xz";
-      sha256 = "1k8yxdnihfvvdjmw7lmd62vi5k1hpvjdcwd7njqxz6178iq7dd75";
-      name = "kded-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kded-5.99.0.tar.xz";
+      sha256 = "1kbh921p3n9zszbvsrnrmi32v567s7dqp7dfm13kykmz9lsxih82";
+      name = "kded-5.99.0.tar.xz";
     };
   };
   kdelibs4support = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/portingAids/kdelibs4support-5.98.0.tar.xz";
-      sha256 = "0hyyrxic1rkw2jrr92rnmbk6bqkfrcnpc917vs7xyansk9799b8f";
-      name = "kdelibs4support-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/portingAids/kdelibs4support-5.99.0.tar.xz";
+      sha256 = "074d7qaai4xj2w1534862a13flqfchdr2c6651gdgrw4275cfd85";
+      name = "kdelibs4support-5.99.0.tar.xz";
     };
   };
   kdesignerplugin = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/portingAids/kdesignerplugin-5.98.0.tar.xz";
-      sha256 = "17b0javl6k5zcmx04aqzmh3qdgwvzhf62x603m4pg6xbl3zns67g";
-      name = "kdesignerplugin-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/portingAids/kdesignerplugin-5.99.0.tar.xz";
+      sha256 = "0wvx95nx11b25ib1yqmagvzp2ky7yqdrwaxm03cvhb0y92ymmrmf";
+      name = "kdesignerplugin-5.99.0.tar.xz";
     };
   };
   kdesu = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kdesu-5.98.0.tar.xz";
-      sha256 = "15fbb7zifk4lhnlwvqhs9svzb80qwms03zbrjfnsc1n1wyyfk7v2";
-      name = "kdesu-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kdesu-5.99.0.tar.xz";
+      sha256 = "0chwfman5ka1fgbv5ckr21z93xmbhccv527y43mqa9rwa3gdk4xk";
+      name = "kdesu-5.99.0.tar.xz";
     };
   };
   kdewebkit = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/portingAids/kdewebkit-5.98.0.tar.xz";
-      sha256 = "03bwwgzh1xfj4w7q2cvr7712yrjgf9qhqkqgzypcdb49gpvaq164";
-      name = "kdewebkit-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/portingAids/kdewebkit-5.99.0.tar.xz";
+      sha256 = "1m1x63w6qb4dbr5p9vzg0v5hc0bxk86h2qswm52nx8wagapi1qhp";
+      name = "kdewebkit-5.99.0.tar.xz";
     };
   };
   kdnssd = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kdnssd-5.98.0.tar.xz";
-      sha256 = "0wcjq0g1cdjz9npy31i4rqbx85a95f15w71aamhm8x82l8nysv4g";
-      name = "kdnssd-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kdnssd-5.99.0.tar.xz";
+      sha256 = "071ab2gx19vrl5jcm14w4y0rk431wmmmkzcs8mkcr8rwpdclyca7";
+      name = "kdnssd-5.99.0.tar.xz";
     };
   };
   kdoctools = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kdoctools-5.98.0.tar.xz";
-      sha256 = "0ygpjasdynsmb3c8rdwnc5jminl5f34cmqnihsig831xsq8z6chs";
-      name = "kdoctools-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kdoctools-5.99.0.tar.xz";
+      sha256 = "19p3lkis641cdbbfpld122n242l3980j5x38mwd6slpl2alyz5f6";
+      name = "kdoctools-5.99.0.tar.xz";
     };
   };
   kemoticons = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kemoticons-5.98.0.tar.xz";
-      sha256 = "0f3d0jmpnqkrjn95sbvjzda923rfdgrlxd4k58pmzd0bblxkcxh2";
-      name = "kemoticons-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kemoticons-5.99.0.tar.xz";
+      sha256 = "1fihsp4w9icc47fswnikmdpdwrznrv2zdddc59akd5n308224sys";
+      name = "kemoticons-5.99.0.tar.xz";
     };
   };
   kfilemetadata = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kfilemetadata-5.98.0.tar.xz";
-      sha256 = "1nsvslhs2kiff3r5ji8z931lh6srvjzzvwnv9cs0j74sr46c6rkn";
-      name = "kfilemetadata-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kfilemetadata-5.99.0.tar.xz";
+      sha256 = "15ni3ns6c85a7121nph9c48f9ddna5bfj1134wrn76jwa2scs7vs";
+      name = "kfilemetadata-5.99.0.tar.xz";
     };
   };
   kglobalaccel = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kglobalaccel-5.98.0.tar.xz";
-      sha256 = "1vr6k7lpxsxa6in60ld2wcdqfpaan5xgbmwm3xyr584x6pv737cl";
-      name = "kglobalaccel-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kglobalaccel-5.99.0.tar.xz";
+      sha256 = "0c4wi6kpra34wwvsj12f1bis8jkv4c57jgp9b5k72h04hpnps7a7";
+      name = "kglobalaccel-5.99.0.tar.xz";
     };
   };
   kguiaddons = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kguiaddons-5.98.0.tar.xz";
-      sha256 = "022qf858khdqklq117i223ihpw8mvdcbcfn8cwqmn2cv9qnfxnqj";
-      name = "kguiaddons-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kguiaddons-5.99.0.tar.xz";
+      sha256 = "0kqvf7h98d0bsgqmcfwasi7ik3025g0bi3brx47wrkd3nxjym1zf";
+      name = "kguiaddons-5.99.0.tar.xz";
     };
   };
   kholidays = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kholidays-5.98.0.tar.xz";
-      sha256 = "0ysw52wiyxrkprn0gis85nphpfl1wdb4439i66dfmg7s9nyqpzp0";
-      name = "kholidays-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kholidays-5.99.0.tar.xz";
+      sha256 = "1k165ksmznhx2d5ycmw1lwly7qkmj50113w1qrfqvg16jl6il4zq";
+      name = "kholidays-5.99.0.tar.xz";
     };
   };
   khtml = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/portingAids/khtml-5.98.0.tar.xz";
-      sha256 = "0bflwrp6i2w6a3fq2m2df655495rpnsmqcm7w1f1dzfndc6yd9i5";
-      name = "khtml-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/portingAids/khtml-5.99.0.tar.xz";
+      sha256 = "0vwkii8x6l3sw0nkxvv960frz9qgjxpkxg6cabxvp3v5gcb3fbzr";
+      name = "khtml-5.99.0.tar.xz";
     };
   };
   ki18n = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/ki18n-5.98.0.tar.xz";
-      sha256 = "0b3r53v2ybhlyqpkjv98dv2w9q49yqqxk9qzbyc4mm7ypq4hvl47";
-      name = "ki18n-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/ki18n-5.99.0.tar.xz";
+      sha256 = "1bgq7saadrh9vvx15hyf03cir1nywad63vlg07qpc8ra01ddsi0m";
+      name = "ki18n-5.99.0.tar.xz";
     };
   };
   kiconthemes = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kiconthemes-5.98.0.tar.xz";
-      sha256 = "1qmld8xgabmwx2dh5395pll0a0jgirxhlbqv6aph76jg4lvynkqx";
-      name = "kiconthemes-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kiconthemes-5.99.0.tar.xz";
+      sha256 = "019s0wr00s6c8p70jzi3vr2m5wkc3rsnlc44ldn16z4r4x9wl9m4";
+      name = "kiconthemes-5.99.0.tar.xz";
     };
   };
   kidletime = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kidletime-5.98.0.tar.xz";
-      sha256 = "1jdbjkishqnlzz1qrzyg92xnlsl7w89dmrh0zhzaj9bnr5a3icck";
-      name = "kidletime-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kidletime-5.99.0.tar.xz";
+      sha256 = "1wfwhfzhpsy1m5zm2m99dsg0g9hjns33m4v4714sfpyngzqwlggg";
+      name = "kidletime-5.99.0.tar.xz";
     };
   };
   kimageformats = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kimageformats-5.98.0.tar.xz";
-      sha256 = "0v4jr1lh2qjk453q8mpz94cd98k4kmjrykn8kxrd7zvrkaa4snfy";
-      name = "kimageformats-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kimageformats-5.99.0.tar.xz";
+      sha256 = "1vmi3mi7gg81f556dm8gk7i3k9izr008swpdpyqd3n03zva3drh6";
+      name = "kimageformats-5.99.0.tar.xz";
     };
   };
   kinit = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kinit-5.98.0.tar.xz";
-      sha256 = "04654hz3yipnlhy5gz3bkh988fcfl1lv7608k4xa5qnbsxaqh141";
-      name = "kinit-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kinit-5.99.0.tar.xz";
+      sha256 = "0xq1sqyni7xzcnjiaszaxwhv7q2p4zjp6nixkam356iswkbss0i3";
+      name = "kinit-5.99.0.tar.xz";
     };
   };
   kio = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kio-5.98.0.tar.xz";
-      sha256 = "0z1ikpa3an3qmd26h2v48kxxw1jph21i12x4nawvc4x1dp4vkm1d";
-      name = "kio-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kio-5.99.0.tar.xz";
+      sha256 = "0z587zrmdxg2dld6x6qzkpnqbcar7swz76ihhclwhcsjp94vzlpg";
+      name = "kio-5.99.0.tar.xz";
     };
   };
   kirigami2 = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kirigami2-5.98.0.tar.xz";
-      sha256 = "1l0ggwrprmg5n5y3gxv7h4593fg87d7naxkf30603kkavq0hgks6";
-      name = "kirigami2-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kirigami2-5.99.0.tar.xz";
+      sha256 = "1qh3vpac07582d944zgh3sxsb5i4kn2csa5dj6m52697jfpyp25r";
+      name = "kirigami2-5.99.0.tar.xz";
     };
   };
   kitemmodels = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kitemmodels-5.98.0.tar.xz";
-      sha256 = "1z9swjmll833jxy2ym63zzgi9vl8ld79mgypndqszsrd4mfsbs16";
-      name = "kitemmodels-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kitemmodels-5.99.0.tar.xz";
+      sha256 = "1z52dkrj5pg0c3avm8jph54j4vjfswsnkcmbdnbg6337qs6rvkip";
+      name = "kitemmodels-5.99.0.tar.xz";
     };
   };
   kitemviews = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kitemviews-5.98.0.tar.xz";
-      sha256 = "176gqlinsvdgkbg7kr4qd97mnvcnbymrkcs9kg6hm75qzxcaj8dj";
-      name = "kitemviews-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kitemviews-5.99.0.tar.xz";
+      sha256 = "13gr90sjbpqkzg370d82ji03wn9d3zcnvlhmpkvclbql6knx0q8i";
+      name = "kitemviews-5.99.0.tar.xz";
     };
   };
   kjobwidgets = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kjobwidgets-5.98.0.tar.xz";
-      sha256 = "0f87n5d3h2f9y1z2imfd0jj9108wbcxg7dg4k1c53zar2lrfx4wc";
-      name = "kjobwidgets-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kjobwidgets-5.99.0.tar.xz";
+      sha256 = "1ywqpcw925wl1lcrqpkvdhwj5s4m3n02mghx8pir7w42n36ykxq6";
+      name = "kjobwidgets-5.99.0.tar.xz";
     };
   };
   kjs = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/portingAids/kjs-5.98.0.tar.xz";
-      sha256 = "03is1a5b1sfh1nd011lchgir9nrywvax06ilg9y7z0vsn0ick7ik";
-      name = "kjs-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/portingAids/kjs-5.99.0.tar.xz";
+      sha256 = "0jsy13gjhyl0yhdx7dxxapaqigr9a06bz555pngnfzf6lia15wa0";
+      name = "kjs-5.99.0.tar.xz";
     };
   };
   kjsembed = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/portingAids/kjsembed-5.98.0.tar.xz";
-      sha256 = "0zb4vr0hp73lzc1gfnpq1grwmlpdvnp8awf3ydx4vqjh9n6jbaf2";
-      name = "kjsembed-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/portingAids/kjsembed-5.99.0.tar.xz";
+      sha256 = "0w104v96416bcf18aimxqykmi7d40l2x53g8d91zjclpylxx12gw";
+      name = "kjsembed-5.99.0.tar.xz";
     };
   };
   kmediaplayer = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/portingAids/kmediaplayer-5.98.0.tar.xz";
-      sha256 = "0wcv99xgg9pxijbjl4cmsgmpwb893ira6wd3ys5ihk2nakbvd09x";
-      name = "kmediaplayer-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/portingAids/kmediaplayer-5.99.0.tar.xz";
+      sha256 = "1f2cn1gakjh7m52gsm4294ccn35iwwa35diyd6r8k6fvyf0bn3ny";
+      name = "kmediaplayer-5.99.0.tar.xz";
     };
   };
   knewstuff = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/knewstuff-5.98.0.tar.xz";
-      sha256 = "09mxzpv0l1i5ml963gdnji8rskmi8b2f0hp4rn6ibkcj00z48fgy";
-      name = "knewstuff-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/knewstuff-5.99.0.tar.xz";
+      sha256 = "0bd7shvl6m4gry8cql2p64iba8iim12rsj5shaqp31n512mbc928";
+      name = "knewstuff-5.99.0.tar.xz";
     };
   };
   knotifications = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/knotifications-5.98.0.tar.xz";
-      sha256 = "10whr3wjldaxdvbj6i250rqgsy2m1n606ja1yka571f1fz7laqcd";
-      name = "knotifications-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/knotifications-5.99.0.tar.xz";
+      sha256 = "0arhbhf5hrg943zmr9gs6dq3z7jifica72bqnxpv4jgn05l15c9n";
+      name = "knotifications-5.99.0.tar.xz";
     };
   };
   knotifyconfig = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/knotifyconfig-5.98.0.tar.xz";
-      sha256 = "1qlmgr5rifygp8zk8qfjwm6k72kfyj8x6hvqwy2a59lfi3wgbm07";
-      name = "knotifyconfig-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/knotifyconfig-5.99.0.tar.xz";
+      sha256 = "1k0ryay0vdd0slzcdjlvp3kry7q9v3drx06jl1qwamfjs4ak65xp";
+      name = "knotifyconfig-5.99.0.tar.xz";
     };
   };
   kpackage = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kpackage-5.98.0.tar.xz";
-      sha256 = "1234jq9qqhq2z5afkkniz6w5s1ab9r4x9wamq3c9y08nzjq634py";
-      name = "kpackage-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kpackage-5.99.0.tar.xz";
+      sha256 = "05z459mg0l0gv8749sdsgj9xfhwqgsv2cxwfjsqv06nymgq71jyq";
+      name = "kpackage-5.99.0.tar.xz";
     };
   };
   kparts = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kparts-5.98.0.tar.xz";
-      sha256 = "01gcnywbzrgwlk4cws2rr139r95r201yfal1af3jkd7g2x499vgr";
-      name = "kparts-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kparts-5.99.0.tar.xz";
+      sha256 = "0pkw1r1hr34ppl72blcmsdgp9a37dav7l83nc3dfcfvkhzzj0ch0";
+      name = "kparts-5.99.0.tar.xz";
     };
   };
   kpeople = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kpeople-5.98.0.tar.xz";
-      sha256 = "0wxy8pxkbfqbb4i9v3q912shzck56bk6xra3blhwva82qm9rps0f";
-      name = "kpeople-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kpeople-5.99.0.tar.xz";
+      sha256 = "0gb63gvi61gncmd79i1zdjcgidlmb4xh5ldvp6piydw5kl2z81bz";
+      name = "kpeople-5.99.0.tar.xz";
     };
   };
   kplotting = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kplotting-5.98.0.tar.xz";
-      sha256 = "0hnzyl1x6acv1psdgsa9prpvnm12j71x6w6wbs1b0fl9bv5zw222";
-      name = "kplotting-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kplotting-5.99.0.tar.xz";
+      sha256 = "0yxlzh1ffjs4b3fw7yxkvsxiabm1jw8zgkzzgqvmsjs41h1g8nyq";
+      name = "kplotting-5.99.0.tar.xz";
     };
   };
   kpty = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kpty-5.98.0.tar.xz";
-      sha256 = "0arxbdxldwnrcg5x1vpvkwdd4hayrpqvn08jz6r7zb4s9h1582ww";
-      name = "kpty-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kpty-5.99.0.tar.xz";
+      sha256 = "0vg8s3minm1p2qmhp7i7d0yxvbkzpxibvb76w9kag1ds3lq8k150";
+      name = "kpty-5.99.0.tar.xz";
     };
   };
   kquickcharts = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kquickcharts-5.98.0.tar.xz";
-      sha256 = "1xll5yf8cjziraxgybmhclnsg1i5lgmvh5bqqnwnzncg8anzijhk";
-      name = "kquickcharts-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kquickcharts-5.99.0.tar.xz";
+      sha256 = "0b60jj9w491amciq3cragsyjfzamzakajhvzfb76xpjw2wvjaqb9";
+      name = "kquickcharts-5.99.0.tar.xz";
     };
   };
   kross = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/portingAids/kross-5.98.0.tar.xz";
-      sha256 = "0yjn66r44jxlrm4vz1nf8s64kcw7lmarjpqz1mcgb1n4jc28hs60";
-      name = "kross-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/portingAids/kross-5.99.0.tar.xz";
+      sha256 = "1ml8fylm66dksnx5d3n2p0mndxwspqb25ak3inlf8m2my6asixvv";
+      name = "kross-5.99.0.tar.xz";
     };
   };
   krunner = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/krunner-5.98.0.tar.xz";
-      sha256 = "0kch839xw09h1lddqgdcfwniq6rza5wdyyzcx99hcasn7l60nhsj";
-      name = "krunner-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/krunner-5.99.0.tar.xz";
+      sha256 = "1nf8cvzvbgaynimgf5i3lc632w71zzypbdg8a25lyvvc2n5qf895";
+      name = "krunner-5.99.0.tar.xz";
     };
   };
   kservice = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kservice-5.98.0.tar.xz";
-      sha256 = "0lgwpcdkkbxwq84zp5aymrdwy0iacqxz5ckc89pymcm0bacyhl31";
-      name = "kservice-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kservice-5.99.0.tar.xz";
+      sha256 = "0ra6znqja27g3r4b856h26nchn8h5lzxahazsyx5ndrkx1ranl0s";
+      name = "kservice-5.99.0.tar.xz";
     };
   };
   ktexteditor = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/ktexteditor-5.98.0.tar.xz";
-      sha256 = "1pazi9rz4v95g31s7d26yla8rcb0cgd08mlmdcasywsaxc8nn7vw";
-      name = "ktexteditor-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/ktexteditor-5.99.0.tar.xz";
+      sha256 = "13462wsc5nd71w6hyn010zgmw83ml02kpximazk0pjf6akamqg8j";
+      name = "ktexteditor-5.99.0.tar.xz";
     };
   };
   ktextwidgets = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/ktextwidgets-5.98.0.tar.xz";
-      sha256 = "14ivmpng7x9rsk3x6kyd86jabzqxgjcdrma1im44wacnvisi4llk";
-      name = "ktextwidgets-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/ktextwidgets-5.99.0.tar.xz";
+      sha256 = "1a39nj96hi6wvzig9khp1rfh32hfd25zgmzb5ybz0rpqagqdzs1i";
+      name = "ktextwidgets-5.99.0.tar.xz";
     };
   };
   kunitconversion = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kunitconversion-5.98.0.tar.xz";
-      sha256 = "0lhyg1d1k25kqk94lzy8mb06p4c17limmcrzirnsnxjvhjrc6r05";
-      name = "kunitconversion-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kunitconversion-5.99.0.tar.xz";
+      sha256 = "0bx44j94j2zp68n32zkml101j49pi1zq829aqsl8zxdzyj4qm8ny";
+      name = "kunitconversion-5.99.0.tar.xz";
     };
   };
   kwallet = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kwallet-5.98.0.tar.xz";
-      sha256 = "0kwxkxlk0xlxkjgpjpb40xfl2l9hnhpymb4lxw4zwlxjn81r6sab";
-      name = "kwallet-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kwallet-5.99.0.tar.xz";
+      sha256 = "01raw36fzk3bjih72vi9ixyc0pngbqr6amyvwiy3lmkjd1rnpinj";
+      name = "kwallet-5.99.0.tar.xz";
     };
   };
   kwayland = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kwayland-5.98.0.tar.xz";
-      sha256 = "0c0953gm63xhrqb7aspvf28wi7x31mrgaid23dw5gqphkbgis5qw";
-      name = "kwayland-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kwayland-5.99.0.tar.xz";
+      sha256 = "18k5vmlg1ahxv83892937k4d9h5yz7a06nj0v6dfjcx8wcjj3gm7";
+      name = "kwayland-5.99.0.tar.xz";
     };
   };
   kwidgetsaddons = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kwidgetsaddons-5.98.0.tar.xz";
-      sha256 = "117wki4w2bs1d2pjhi5qpb2b3qhhva6fq9gikba5fb6980kmdayr";
-      name = "kwidgetsaddons-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kwidgetsaddons-5.99.0.tar.xz";
+      sha256 = "0scjrpwbp4p8hkxbvsaamd0y7fx5drq7nl6icfsm5v2v5rpa5kas";
+      name = "kwidgetsaddons-5.99.0.tar.xz";
     };
   };
   kwindowsystem = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kwindowsystem-5.98.0.tar.xz";
-      sha256 = "02l7xmxcilmrxpkkid4m9srl0d8ymqgwpw5j80w3g57p0rahwjl1";
-      name = "kwindowsystem-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kwindowsystem-5.99.0.tar.xz";
+      sha256 = "0xzqlw0nr8icdmwpr6rpi806ryb7wl6pm6cznmdhf19caszkzlgl";
+      name = "kwindowsystem-5.99.0.tar.xz";
     };
   };
   kxmlgui = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/kxmlgui-5.98.0.tar.xz";
-      sha256 = "08n5l3zgkh0fxaqwrfx5mk4j5wq9ylkpxd37751qcivpag7l0x45";
-      name = "kxmlgui-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/kxmlgui-5.99.0.tar.xz";
+      sha256 = "1p2ay1hfkhm3cfzyb7b31y5i7scq0z3cypysryfcnz75zz7wd4ic";
+      name = "kxmlgui-5.99.0.tar.xz";
     };
   };
   kxmlrpcclient = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/portingAids/kxmlrpcclient-5.98.0.tar.xz";
-      sha256 = "09apfrkgvvzv8zwxyjbi5qb145a9awirk02nx474bshgypfqslpb";
-      name = "kxmlrpcclient-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/portingAids/kxmlrpcclient-5.99.0.tar.xz";
+      sha256 = "0rma78pj0h3ss28ncz7km0cd5l1rwwf5vraf0h96apb0vh2y115x";
+      name = "kxmlrpcclient-5.99.0.tar.xz";
     };
   };
   modemmanager-qt = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/modemmanager-qt-5.98.0.tar.xz";
-      sha256 = "0gk4jy3r1451a2dajhnz6lin4lfawc4qdlxp7n7m43ca4d89h13k";
-      name = "modemmanager-qt-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/modemmanager-qt-5.99.0.tar.xz";
+      sha256 = "0wjcrnkgaxq5kqck6fl2328k220byhmc66ss63x7rmz7y3jir17g";
+      name = "modemmanager-qt-5.99.0.tar.xz";
     };
   };
   networkmanager-qt = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/networkmanager-qt-5.98.0.tar.xz";
-      sha256 = "0s1h02v9k8nyl30mw7gayzvpb8bnzzp9crcfqpry7rf02rxv9idw";
-      name = "networkmanager-qt-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/networkmanager-qt-5.99.0.tar.xz";
+      sha256 = "0643dx3jcjrabrhds2d3lh5h9c7dc6q26gg4vb5vrhgwsybqzna9";
+      name = "networkmanager-qt-5.99.0.tar.xz";
     };
   };
   oxygen-icons5 = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/oxygen-icons5-5.98.0.tar.xz";
-      sha256 = "03wk52hqrgj0r73nb4yiq7rnmdn4rrqzrj3cdzbg3flkw5r7wbbq";
-      name = "oxygen-icons5-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/oxygen-icons5-5.99.0.tar.xz";
+      sha256 = "1pak09dps9fwcs6rcbvjdxvivw8ahcvnmzk175ky7xjq065aprlc";
+      name = "oxygen-icons5-5.99.0.tar.xz";
     };
   };
   plasma-framework = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/plasma-framework-5.98.0.tar.xz";
-      sha256 = "1bmwvk0pj0bnb8qhcl0bz82r63nls6h7lzzmkfkdwcwmjifmiqg4";
-      name = "plasma-framework-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/plasma-framework-5.99.0.tar.xz";
+      sha256 = "1ax029s0nmcv4cg6pqgv66hgyj5b4djdvvnmpmzb1003l22aivck";
+      name = "plasma-framework-5.99.0.tar.xz";
     };
   };
   prison = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/prison-5.98.0.tar.xz";
-      sha256 = "1ppqm1f06q8fc1ncvzn9a133npmvlh1qxgvvbpwn6m0a8cr7ac6w";
-      name = "prison-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/prison-5.99.0.tar.xz";
+      sha256 = "1wf1fkqgnyrbd8i2mhkb6baynkkg010f2lbiwbz77jkrkv0vkpl4";
+      name = "prison-5.99.0.tar.xz";
     };
   };
   purpose = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/purpose-5.98.0.tar.xz";
-      sha256 = "0g9ykhsn9dl3y3qp4wm3r7bkdhpl9mcbg671wa26qx3ba8a2jynr";
-      name = "purpose-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/purpose-5.99.0.tar.xz";
+      sha256 = "1bh2rrc3h9r95qv5kn45nhx10vgcfv6y7qfl7r152mrsvas317qy";
+      name = "purpose-5.99.0.tar.xz";
     };
   };
   qqc2-desktop-style = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/qqc2-desktop-style-5.98.0.tar.xz";
-      sha256 = "1af7izd4k220dzngf1nwgcw0bi7vl772lpjrqd9fp9rijh74dx7d";
-      name = "qqc2-desktop-style-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/qqc2-desktop-style-5.99.0.tar.xz";
+      sha256 = "19pykvy9ifnfnhh7587dbb68jnk1bfjyipw3f1gshqr9b9vgjfdx";
+      name = "qqc2-desktop-style-5.99.0.tar.xz";
     };
   };
   solid = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/solid-5.98.0.tar.xz";
-      sha256 = "14bf2k40skhyhrmgyyscg7psm1a8klf4z696pimlwjjhnawjfr06";
-      name = "solid-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/solid-5.99.0.tar.xz";
+      sha256 = "0yyhyqhvb2r374idn70rr74vyjvrgsv604issvx8d8dmvwyldrcb";
+      name = "solid-5.99.0.tar.xz";
     };
   };
   sonnet = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/sonnet-5.98.0.tar.xz";
-      sha256 = "0j4p91xx1scg3jmvq6km7bwfjz5ihafk76yf1byb6aqyw50h3bm3";
-      name = "sonnet-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/sonnet-5.99.0.tar.xz";
+      sha256 = "1r57zhxfcgkp2bh3yqirdyl1s040qjzcsg4jsvvzqp10z408xwgk";
+      name = "sonnet-5.99.0.tar.xz";
     };
   };
   syndication = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/syndication-5.98.0.tar.xz";
-      sha256 = "04py880hxkvidydsqcyjbkq0wv9cp42d7svkdgf74fmzfyfrmrax";
-      name = "syndication-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/syndication-5.99.0.tar.xz";
+      sha256 = "1lfgm0a2wmsssr4vlw5h4gjvci6g11n78y609mzk5hw51989i672";
+      name = "syndication-5.99.0.tar.xz";
     };
   };
   syntax-highlighting = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/syntax-highlighting-5.98.0.tar.xz";
-      sha256 = "092ilbhhs8xaqblc9w1xksapdzvqyazz8lj011wz4762p1nagiq2";
-      name = "syntax-highlighting-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/syntax-highlighting-5.99.0.tar.xz";
+      sha256 = "0yh92dmf6kfannbx1iv90k7g931vlqw82qfvhbk7m8kvggdvy2xy";
+      name = "syntax-highlighting-5.99.0.tar.xz";
     };
   };
   threadweaver = {
-    version = "5.98.0";
+    version = "5.99.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.98/threadweaver-5.98.0.tar.xz";
-      sha256 = "1pwinpz5kscx64kc7dn4qf76m64kxzp92zjk8j2a2s1mx0s0vk2s";
-      name = "threadweaver-5.98.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.99/threadweaver-5.99.0.tar.xz";
+      sha256 = "1j3vcr2kcmd01byklnly239xb07vs9d74vnd7y37zjbg3yx14ina";
+      name = "threadweaver-5.99.0.tar.xz";
     };
   };
 }
