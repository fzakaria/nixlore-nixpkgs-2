From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/22] kde-frameworks: 5.81 -> 5.83
Date: Fri, 18 Jun 2021 18:43:27 +0000
Message-ID: <127389.patch.7ef08e7371c7@nixpkgs.nixlore.dev>
In-Reply-To: <127389@nixpkgs.nixlore.dev>
References: <127389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127389/commits/7ef08e7371c77e5bbec7ff65023743a9cd1dbcb6
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Yaroslav Bolyukin <iam@lach.pw>
---
 .../libraries/kde-frameworks/fetch.sh         |   2 +-
 .../libraries/kde-frameworks/srcs.nix         | 664 +++++++++---------
 2 files changed, 333 insertions(+), 333 deletions(-)

diff --git a/pkgs/development/libraries/kde-frameworks/fetch.sh b/pkgs/development/libraries/kde-frameworks/fetch.sh
index 55c1e02a955d..06b491056531 100644
--- a/pkgs/development/libraries/kde-frameworks/fetch.sh
+++ b/pkgs/development/libraries/kde-frameworks/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/frameworks/5.81/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/frameworks/5.83/ -A '*.tar.xz' )
diff --git a/pkgs/development/libraries/kde-frameworks/srcs.nix b/pkgs/development/libraries/kde-frameworks/srcs.nix
index 3d5ad663dd32..a679fefa6daf 100644
--- a/pkgs/development/libraries/kde-frameworks/srcs.nix
+++ b/pkgs/development/libraries/kde-frameworks/srcs.nix
@@ -4,667 +4,667 @@
 
 {
   attica = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/attica-5.81.0.tar.xz";
-      sha256 = "0x1ga3y0kmr2ybgvsmns7imd0agfd5bfc2lf0010ks5s1v50whqr";
-      name = "attica-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/attica-5.83.0.tar.xz";
+      sha256 = "1vmb0ril1z5f5zfazm2py9mjj7g95m98km9h7xl1cp4zkmllgj26";
+      name = "attica-5.83.0.tar.xz";
     };
   };
   baloo = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/baloo-5.81.0.tar.xz";
-      sha256 = "0mnm282mc1yph9x08fkrycb22gsah4km8r7yk3kz20vnrs0wgljy";
-      name = "baloo-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/baloo-5.83.0.tar.xz";
+      sha256 = "0ahhs07s2q64c1ybqyy2l539awjj36v4rhkr2jxlj4j3m89smbss";
+      name = "baloo-5.83.0.tar.xz";
     };
   };
   bluez-qt = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/bluez-qt-5.81.0.tar.xz";
-      sha256 = "13wy3nzbq26616s7pa0sx0jrq81v3bvf6a6dlmp1zzycvbk06jp3";
-      name = "bluez-qt-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/bluez-qt-5.83.0.tar.xz";
+      sha256 = "0fvdac35niy96sn2rbprn8g7can452q9q9n5cf4kma7wznndmf8v";
+      name = "bluez-qt-5.83.0.tar.xz";
     };
   };
   breeze-icons = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/breeze-icons-5.81.0.tar.xz";
-      sha256 = "1844jyair0kjflfq98cakis7xfgbdn7an383f02hp4072kjg127g";
-      name = "breeze-icons-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/breeze-icons-5.83.0.tar.xz";
+      sha256 = "1r3g03mam24g490r87qg5dpxzrf9vlg9bvqg38513nfg1i21k0dj";
+      name = "breeze-icons-5.83.0.tar.xz";
     };
   };
   extra-cmake-modules = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/extra-cmake-modules-5.81.0.tar.xz";
-      sha256 = "10svwghxf5vhbfwz7lza7xid2n1mj6r1n1amv6c616q68fwf8msz";
-      name = "extra-cmake-modules-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/extra-cmake-modules-5.83.0.tar.xz";
+      sha256 = "07pqw3c86qzrlja0ykwjr9d82r9szaq0410gy7zhhckzj6rz7dvj";
+      name = "extra-cmake-modules-5.83.0.tar.xz";
     };
   };
   frameworkintegration = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/frameworkintegration-5.81.0.tar.xz";
-      sha256 = "0vcbm0364zwkyp33nvcl42px6i9hgnp4wl3lg913qvxv1f7pd61v";
-      name = "frameworkintegration-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/frameworkintegration-5.83.0.tar.xz";
+      sha256 = "1axkysrycxw0y3a152n8r4mbnv9vsafdqfdalndqrmpn5szp2ynj";
+      name = "frameworkintegration-5.83.0.tar.xz";
     };
   };
   kactivities = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kactivities-5.81.0.tar.xz";
-      sha256 = "0sskfpc8yfic2s8hvzf7cjk92pxd0idd0xl0azrjnn28ci5kvzvq";
-      name = "kactivities-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kactivities-5.83.0.tar.xz";
+      sha256 = "0yqp75v05dyv5p3zs9qn3cvqhqxq781m8pfip0syhc97x8pckins";
+      name = "kactivities-5.83.0.tar.xz";
     };
   };
   kactivities-stats = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kactivities-stats-5.81.0.tar.xz";
-      sha256 = "0839g6y101qr5mr98ynfm74f554lxx7srnwm3anh7nj6zrlyxrq2";
-      name = "kactivities-stats-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kactivities-stats-5.83.0.tar.xz";
+      sha256 = "1l9gnl3zwlk0z3g5wc6h50nlplxw3kmc4zd18rczm48330v1zgr2";
+      name = "kactivities-stats-5.83.0.tar.xz";
     };
   };
   kapidox = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kapidox-5.81.0.tar.xz";
-      sha256 = "1wq4py1djmcnqf51l52cij43qw44n5fafz00qslxjb0rdakrvzs2";
-      name = "kapidox-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kapidox-5.83.0.tar.xz";
+      sha256 = "0ixgnm2akays9wiv25snr87358wc0ygnfydhlq0cflqqbyzplqs6";
+      name = "kapidox-5.83.0.tar.xz";
     };
   };
   karchive = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/karchive-5.81.0.tar.xz";
-      sha256 = "1flnylyglc2jdb9lfk3dl56wzxdliaaqpg2rzrlclzj14lz3l9hy";
-      name = "karchive-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/karchive-5.83.0.tar.xz";
+      sha256 = "0yg3larnhmfjng7cxbxbmyf3l40ypj5wpyjcq1czfy57a4wrbaaw";
+      name = "karchive-5.83.0.tar.xz";
     };
   };
   kauth = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kauth-5.81.0.tar.xz";
-      sha256 = "1gf93wk95x1fmi4w3ybkj7acwrv7rlz9nw7f1n4nd1w3w7pn403y";
-      name = "kauth-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kauth-5.83.0.tar.xz";
+      sha256 = "1z46695aj7mh4sy6sd1gixwr1xgs3xhbqlxcl63i036n37s7sqfb";
+      name = "kauth-5.83.0.tar.xz";
     };
   };
   kbookmarks = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kbookmarks-5.81.0.tar.xz";
-      sha256 = "0bqgl3vhr5lngajxz7v4l325kcyylj3d1qznaa946dcbsn2wrgzm";
-      name = "kbookmarks-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kbookmarks-5.83.0.tar.xz";
+      sha256 = "0cp733hpxrhmdjng949215p86kjz64fm30sv386j223iys32h3am";
+      name = "kbookmarks-5.83.0.tar.xz";
     };
   };
   kcalendarcore = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kcalendarcore-5.81.0.tar.xz";
-      sha256 = "0a8m8l94cni1fv38sa9wa1mx1m7bnd7qb66wrjrhdd57cfrjij5s";
-      name = "kcalendarcore-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kcalendarcore-5.83.0.tar.xz";
+      sha256 = "07xgjb4l5nsswkjlw352yaqzdfxfj0qyasb6zqlx09sws88fkjzb";
+      name = "kcalendarcore-5.83.0.tar.xz";
     };
   };
   kcmutils = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kcmutils-5.81.0.tar.xz";
-      sha256 = "15q2wvnz8s1g508jbssszzfcgssamdsp7s1vply1677ga8pcspmj";
-      name = "kcmutils-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kcmutils-5.83.0.tar.xz";
+      sha256 = "0r86g01mx9mjmqflvdsw93d1dzzg4rixi5nkxxswqa5dlm4ybqaf";
+      name = "kcmutils-5.83.0.tar.xz";
     };
   };
   kcodecs = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kcodecs-5.81.0.tar.xz";
-      sha256 = "0r757k1rbz1bjk7mc0b2m0ybixai4qfidrs5wvbci971lfsaz4j3";
-      name = "kcodecs-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kcodecs-5.83.0.tar.xz";
+      sha256 = "0nc3a4z5wfvkfp5czjq5fz8zg2i0pvc5l7dk8g4ch0kasymjqd82";
+      name = "kcodecs-5.83.0.tar.xz";
     };
   };
   kcompletion = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kcompletion-5.81.0.tar.xz";
-      sha256 = "15bw6g4ag1s0s3x6390r05i299kl279jrfajna9fxgq3fbjigb7p";
-      name = "kcompletion-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kcompletion-5.83.0.tar.xz";
+      sha256 = "0jlysdbkmkny7m82hhyx4im2hm3dlj385w99cb7wzcx7wxzrmfwg";
+      name = "kcompletion-5.83.0.tar.xz";
     };
   };
   kconfig = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kconfig-5.81.0.tar.xz";
-      sha256 = "13xfy3mhi73na4mv0a8l75ba5c8ddnkkdssmsnxp5kj084w9xpqx";
-      name = "kconfig-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kconfig-5.83.0.tar.xz";
+      sha256 = "1s7fhi7yhw5i4igfimbl0ls095nkl1rnxi2z33bjnam215ba113w";
+      name = "kconfig-5.83.0.tar.xz";
     };
   };
   kconfigwidgets = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kconfigwidgets-5.81.0.tar.xz";
-      sha256 = "1v7xxn6cd17z71cpdyw2qzfqw4vkzy96wwr1zn9dylnvl8mh4xg0";
-      name = "kconfigwidgets-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kconfigwidgets-5.83.0.tar.xz";
+      sha256 = "1hs0zpggfp08dnra1fdzh652ilgas6c69bck31mglwg0bdrn0cnp";
+      name = "kconfigwidgets-5.83.0.tar.xz";
     };
   };
   kcontacts = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kcontacts-5.81.0.tar.xz";
-      sha256 = "15wkspgxqj6zh2pr3f7xqcahihbhf45qnqay1v56ry3vl42gncg4";
-      name = "kcontacts-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kcontacts-5.83.0.tar.xz";
+      sha256 = "0qy04j860944s7hx0x35wjwbj55l2gr8h0p5yvsw2df9rcwl5b94";
+      name = "kcontacts-5.83.0.tar.xz";
     };
   };
   kcoreaddons = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kcoreaddons-5.81.0.tar.xz";
-      sha256 = "1nzyijd8753p9n9fqfb14q30jid2k1j7cvwjqv99l5fxhwbcn35c";
-      name = "kcoreaddons-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kcoreaddons-5.83.0.tar.xz";
+      sha256 = "0mwakqbnf97d45xgys9jzalm9p5gp2xaqmjaxxq6r7qm7jv9jg3j";
+      name = "kcoreaddons-5.83.0.tar.xz";
     };
   };
   kcrash = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kcrash-5.81.0.tar.xz";
-      sha256 = "1irw9blm1xsn26mcyaimd8xnygkdpaqh9m8gpf5gpn2s19iz4f81";
-      name = "kcrash-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kcrash-5.83.0.tar.xz";
+      sha256 = "1ix4rzg72l32rs78scv3jicymapwf59gwginp5dvwhymxdrh5vr9";
+      name = "kcrash-5.83.0.tar.xz";
     };
   };
   kdav = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kdav-5.81.0.tar.xz";
-      sha256 = "0cxiif5pb8frz0dpqx0f9j7g29iaspx13alwzvzavbmi0bwzs00b";
-      name = "kdav-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kdav-5.83.0.tar.xz";
+      sha256 = "0fd07yiyzq1xzz911sh8nz39hfwai84mykf0zwjafrxsff4165q0";
+      name = "kdav-5.83.0.tar.xz";
     };
   };
   kdbusaddons = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kdbusaddons-5.81.0.tar.xz";
-      sha256 = "0gbrmgpd8x16zapbqbyh2ipbvysz3z07qk1fc0cmx5x84x1j7xa9";
-      name = "kdbusaddons-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kdbusaddons-5.83.0.tar.xz";
+      sha256 = "01a9jw8xm23f97a54hjqbpq77bb71pc2gsmd6fzcdqq4l71h83qa";
+      name = "kdbusaddons-5.83.0.tar.xz";
     };
   };
   kdeclarative = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kdeclarative-5.81.0.tar.xz";
-      sha256 = "0s6kal2ppw0vskv7baxvbqfip4hzh8s3399c1j7rahdw67nf9k3x";
-      name = "kdeclarative-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kdeclarative-5.83.0.tar.xz";
+      sha256 = "0h6amiq6hpsi0iyfca7q3m6fm0bf1grn236ypj4r2bs1mjxprals";
+      name = "kdeclarative-5.83.0.tar.xz";
     };
   };
   kded = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kded-5.81.0.tar.xz";
-      sha256 = "1100jrccadj50blq5wmr83wdc3ry46rn86y28dfy4h97cvn1nfsi";
-      name = "kded-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kded-5.83.0.tar.xz";
+      sha256 = "0fwvl08mkci10y1z57chamiq22krhhs97j3gwjg0ihc7qmmrwcb9";
+      name = "kded-5.83.0.tar.xz";
     };
   };
   kdelibs4support = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/portingAids/kdelibs4support-5.81.0.tar.xz";
-      sha256 = "1ck3i46k8sjkqgnaygy5pjqbw1np35sc6nhgxxcm7q84q3cdj536";
-      name = "kdelibs4support-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/portingAids/kdelibs4support-5.83.0.tar.xz";
+      sha256 = "0cp4a37sb0mgshvnvhsxv5s925ksy95z86wv9ng65vkgwd87w6pa";
+      name = "kdelibs4support-5.83.0.tar.xz";
     };
   };
   kdesignerplugin = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/portingAids/kdesignerplugin-5.81.0.tar.xz";
-      sha256 = "1rgnj6bns9dnn0g53xk374knc69ajpprjhyb50ffr0dn7cfcs1s3";
-      name = "kdesignerplugin-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/portingAids/kdesignerplugin-5.83.0.tar.xz";
+      sha256 = "138c9834xiqa20c6w1ad15lznn6if278wsa2sjc681vwkncg2gr0";
+      name = "kdesignerplugin-5.83.0.tar.xz";
     };
   };
   kdesu = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kdesu-5.81.0.tar.xz";
-      sha256 = "176531kcvpmb4sklrqpvx4msna1radd2ki410700yvk0l2v4l2yy";
-      name = "kdesu-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kdesu-5.83.0.tar.xz";
+      sha256 = "1qqznk92054hivk68l3yx81jnivmz34s9pjafxcazwkpknzxkvwy";
+      name = "kdesu-5.83.0.tar.xz";
     };
   };
   kdewebkit = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/portingAids/kdewebkit-5.81.0.tar.xz";
-      sha256 = "022dpmw8r5wkb3pr87fycrybv9j5k2wy8d39rilhjvkqk8s65277";
-      name = "kdewebkit-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/portingAids/kdewebkit-5.83.0.tar.xz";
+      sha256 = "13i5l5q7xz362jvvdbb3zdg70qaz2n3dw95yzzk03yyv6phz4079";
+      name = "kdewebkit-5.83.0.tar.xz";
     };
   };
   kdnssd = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kdnssd-5.81.0.tar.xz";
-      sha256 = "1hl49w55r57abnnwdf4hvyjk7566zbqa24bai3zsq24a4nnm6vii";
-      name = "kdnssd-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kdnssd-5.83.0.tar.xz";
+      sha256 = "1192a0gijzpdmbwwai1iyij24bnbrzxnvxy6dgjdhxvxv7j51xbg";
+      name = "kdnssd-5.83.0.tar.xz";
     };
   };
   kdoctools = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kdoctools-5.81.0.tar.xz";
-      sha256 = "11qayqx47h4h1y2yqzbm8bysdd7xwb2qjmkk59jxpih7xbmpg1ir";
-      name = "kdoctools-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kdoctools-5.83.0.tar.xz";
+      sha256 = "0nrrksl5ckmpsk4rl2zhq2b05c1ygm5a2nxa53rgyj03bh6ym96k";
+      name = "kdoctools-5.83.0.tar.xz";
     };
   };
   kemoticons = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kemoticons-5.81.0.tar.xz";
-      sha256 = "17zv96cfmqg9fxrgm91pn8xwp4f03644g2203c3s7iq3bh8ig3gc";
-      name = "kemoticons-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kemoticons-5.83.0.tar.xz";
+      sha256 = "1h74x9khac7ppj8dpzg1wipva7c2kafvym4vllbaphpbiakg0hww";
+      name = "kemoticons-5.83.0.tar.xz";
     };
   };
   kfilemetadata = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kfilemetadata-5.81.0.tar.xz";
-      sha256 = "0cba7lsjk563ql0hw2rcjxn2khadx1rz7hx4agjb40145f7x931i";
-      name = "kfilemetadata-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kfilemetadata-5.83.0.tar.xz";
+      sha256 = "13h9jiayh8d3g2jjwvq41jj3kjsr6f79znp6phiyidvyvq7gypfn";
+      name = "kfilemetadata-5.83.0.tar.xz";
     };
   };
   kglobalaccel = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kglobalaccel-5.81.0.tar.xz";
-      sha256 = "0adqlfmpfsbbfjiljvbyi4f4blx77qp18anx7npkwh5gjn32hczz";
-      name = "kglobalaccel-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kglobalaccel-5.83.0.tar.xz";
+      sha256 = "1zmg60hjzmvkacdndn5dfc2rgr68q2c9k4hqrx0rf5hnxsxyc1dl";
+      name = "kglobalaccel-5.83.0.tar.xz";
     };
   };
   kguiaddons = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kguiaddons-5.81.0.tar.xz";
-      sha256 = "1q9yrbbsjh98xl3k4yss5h39fd8nz8y5v9sd7vqjmy49mqsyxxz3";
-      name = "kguiaddons-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kguiaddons-5.83.0.tar.xz";
+      sha256 = "1fga0ri62ib6prm7pfx32103zwl4jg87ikxq2b7m6kq87xcjxxij";
+      name = "kguiaddons-5.83.0.tar.xz";
     };
   };
   kholidays = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kholidays-5.81.0.tar.xz";
-      sha256 = "1pcqzwpmyl6jp9w4xvlgj81iyzbazz2kd07g82cjybz0z3jcxs2c";
-      name = "kholidays-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kholidays-5.83.0.tar.xz";
+      sha256 = "1i4qvbfn1rlg0x09fv4pviibjlrq8515056wr71mb6vqxyjirhr2";
+      name = "kholidays-5.83.0.tar.xz";
     };
   };
   khtml = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/portingAids/khtml-5.81.0.tar.xz";
-      sha256 = "0ag23xwl2f9hiwxnwxvwiz3xr07dxpin49li3q98vqq1qzaj1ngp";
-      name = "khtml-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/portingAids/khtml-5.83.0.tar.xz";
+      sha256 = "04zjjgaq7m6wxbi5p1fijvx8sz7imr6x0bjc5cm4i30xgdwa108y";
+      name = "khtml-5.83.0.tar.xz";
     };
   };
   ki18n = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/ki18n-5.81.0.tar.xz";
-      sha256 = "12m7ddyzw80y9y5gqyr7jgdyc5a0fmxa8zzsd41l7418i2sdajrc";
-      name = "ki18n-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/ki18n-5.83.0.tar.xz";
+      sha256 = "0ppg9gxcpgbizg7fchb006ii8fb9r5j164rlvxi38394cdky9gfi";
+      name = "ki18n-5.83.0.tar.xz";
     };
   };
   kiconthemes = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kiconthemes-5.81.0.tar.xz";
-      sha256 = "053a7zdig796zc3rnwdlkscylg6wldn1dk0dxqzn14cb8vkbwizw";
-      name = "kiconthemes-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kiconthemes-5.83.0.tar.xz";
+      sha256 = "08dys6g9jyw46kba7jqk4bchyg33r84nd0mll2v6v5a9lhk16zws";
+      name = "kiconthemes-5.83.0.tar.xz";
     };
   };
   kidletime = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kidletime-5.81.0.tar.xz";
-      sha256 = "12zrd9k27hx8ncywd9ahhbcv5xrn7rrw82pcvdkjmyniz0nazrqv";
-      name = "kidletime-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kidletime-5.83.0.tar.xz";
+      sha256 = "13n9hqzkkk5pspv97f478a4541aqhgddh7g07d78jqsgj8krc3ik";
+      name = "kidletime-5.83.0.tar.xz";
     };
   };
   kimageformats = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kimageformats-5.81.0.tar.xz";
-      sha256 = "0kl68dy1v4p403f52y7igv2w3wq6q2pb7n0r7fbnwz2113bs0cm3";
-      name = "kimageformats-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kimageformats-5.83.0.tar.xz";
+      sha256 = "05w9iprmij05sif3jygwsmxa4ih9bf13vsmsifvl4alzpzpnaffw";
+      name = "kimageformats-5.83.0.tar.xz";
     };
   };
   kinit = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kinit-5.81.0.tar.xz";
-      sha256 = "1wv8qyv4mayi80vczf47mdxxa6km4v7r2kz2j483w53nck5hjz4j";
-      name = "kinit-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kinit-5.83.0.tar.xz";
+      sha256 = "12lck3646llymcsbkhc6130qhq024lkc9rzm6kv6kc2hcggyhr61";
+      name = "kinit-5.83.0.tar.xz";
     };
   };
   kio = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kio-5.81.0.tar.xz";
-      sha256 = "0zn0xh07hajcj3h1v5246a167ffm113k8j36p2xn7lbq368sway6";
-      name = "kio-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kio-5.83.0.tar.xz";
+      sha256 = "1hai5w3k77wnaw576gnhv6db90vng8k4npq2ljbp3jycw0csb9gs";
+      name = "kio-5.83.0.tar.xz";
     };
   };
   kirigami2 = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kirigami2-5.81.0.tar.xz";
-      sha256 = "1bcc2mfb2s4w67q9q35k04mc9154dx1x03vqzclh9ipzdvyjqmyn";
-      name = "kirigami2-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kirigami2-5.83.0.tar.xz";
+      sha256 = "0cpwnqg44j3qb8yqlypkrgjf7fj2nmm90bs0dvmc0jg395z6d3jv";
+      name = "kirigami2-5.83.0.tar.xz";
     };
   };
   kitemmodels = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kitemmodels-5.81.0.tar.xz";
-      sha256 = "0vs75q08x9yi1953rihk3y234wcsjawdxb3g5xb597f961y634w0";
-      name = "kitemmodels-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kitemmodels-5.83.0.tar.xz";
+      sha256 = "1kyjnqg53s8yn9jglwyx0jqqys5y5m3a49iw1v2ck67wi3vyl3b5";
+      name = "kitemmodels-5.83.0.tar.xz";
     };
   };
   kitemviews = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kitemviews-5.81.0.tar.xz";
-      sha256 = "0nmhc675bmilqah9fwwzy4p8rksib90cv8iihxd5c9d9snykk01n";
-      name = "kitemviews-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kitemviews-5.83.0.tar.xz";
+      sha256 = "10p6gpp7mh9cpr1ahg2gh0zq8scd7n856bw899hykdxzajcm06xw";
+      name = "kitemviews-5.83.0.tar.xz";
     };
   };
   kjobwidgets = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kjobwidgets-5.81.0.tar.xz";
-      sha256 = "1gl8ia858jbmj2i9wp4x0mw27p42xm6mg84nj1a8yvvvbazs3hpa";
-      name = "kjobwidgets-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kjobwidgets-5.83.0.tar.xz";
+      sha256 = "1rxmjpxps50wdyvihj5k0sn8flap51ljx3w0x9h5l97ffwd3gfgk";
+      name = "kjobwidgets-5.83.0.tar.xz";
     };
   };
   kjs = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/portingAids/kjs-5.81.0.tar.xz";
-      sha256 = "049aplmp1nlxshwaw0lfhfr09aazxh4vazvb78429gs84j8ir9xr";
-      name = "kjs-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/portingAids/kjs-5.83.0.tar.xz";
+      sha256 = "1fncc9kaqinm7j60hm0nprxl8wcrj31xqzyiasf5wjcx7sykgg58";
+      name = "kjs-5.83.0.tar.xz";
     };
   };
   kjsembed = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/portingAids/kjsembed-5.81.0.tar.xz";
-      sha256 = "0zkazfcrmd0gklzda0hbb4mc493ihsd3dafnmyj6cmgk4lz2w3q9";
-      name = "kjsembed-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/portingAids/kjsembed-5.83.0.tar.xz";
+      sha256 = "0adcihgpgyps5816z4g3hbjaci2z1rkpyzbqz1133cvbcfc41brs";
+      name = "kjsembed-5.83.0.tar.xz";
     };
   };
   kmediaplayer = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/portingAids/kmediaplayer-5.81.0.tar.xz";
-      sha256 = "0z1ji717kwq84i6b2ay9wjhgc4vdkgn1jvwpzgpc1hqs9zly278b";
-      name = "kmediaplayer-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/portingAids/kmediaplayer-5.83.0.tar.xz";
+      sha256 = "02qz56201xz0jns91hfsv6aggl201vja1v136qnp96v8dib8wl1m";
+      name = "kmediaplayer-5.83.0.tar.xz";
     };
   };
   knewstuff = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/knewstuff-5.81.0.tar.xz";
-      sha256 = "0wmf86nndnxs1850bjzbwaag6kjdabz0si7b0p1r6hnwm2km9bnk";
-      name = "knewstuff-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/knewstuff-5.83.0.tar.xz";
+      sha256 = "11z65hvc5r3522zk2a3fdx2wpf78lbq2dbi4lnxcxbgcbss5qfqc";
+      name = "knewstuff-5.83.0.tar.xz";
     };
   };
   knotifications = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/knotifications-5.81.0.tar.xz";
-      sha256 = "04yfrhd098asr45swslnfkzxkb9892izvyam5rf0h93pw78ggmqs";
-      name = "knotifications-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/knotifications-5.83.0.tar.xz";
+      sha256 = "01cdf99cz6v04icqwc5h69j7nzlmm46xkp370zkkhg3k0fzskhic";
+      name = "knotifications-5.83.0.tar.xz";
     };
   };
   knotifyconfig = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/knotifyconfig-5.81.0.tar.xz";
-      sha256 = "0xrd9771g1x0s796pw6wkhl9jj9607pffmlxrj171c8n8hdfyjbs";
-      name = "knotifyconfig-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/knotifyconfig-5.83.0.tar.xz";
+      sha256 = "18z42q7bkzi6izfqkh8wygpz04l7cily35rl225jpnlx3zibhrpx";
+      name = "knotifyconfig-5.83.0.tar.xz";
     };
   };
   kpackage = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kpackage-5.81.0.tar.xz";
-      sha256 = "1r1yv5y2swll38l88w559d8q0n4xizwgjp4qd8bh0vvsn24l65ka";
-      name = "kpackage-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kpackage-5.83.0.tar.xz";
+      sha256 = "07l0nyyxqx4dq82xq7a2m492p8hh2a8xv608gig9whk6pa1h15dc";
+      name = "kpackage-5.83.0.tar.xz";
     };
   };
   kparts = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kparts-5.81.0.tar.xz";
-      sha256 = "1gjqmwg5pjj41vwfsdffvr1gfbkbm12f77rlyfn9gg4z6bjdx47b";
-      name = "kparts-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kparts-5.83.0.tar.xz";
+      sha256 = "1bhs69g4ywss2wvfvhb58rnw1hcbn0xs5ws0677xld87pazpn25y";
+      name = "kparts-5.83.0.tar.xz";
     };
   };
   kpeople = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kpeople-5.81.0.tar.xz";
-      sha256 = "1a63s8c946wrivqs8n680jpmcys8iafyy9j3isl4z5n88df2nnih";
-      name = "kpeople-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kpeople-5.83.0.tar.xz";
+      sha256 = "127079gmdg8gn3jizynnr3avd87zys71mkra47p8sg4ji3is2jrp";
+      name = "kpeople-5.83.0.tar.xz";
     };
   };
   kplotting = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kplotting-5.81.0.tar.xz";
-      sha256 = "1s368amqfqjmr99bz4xc0xfm2sf29s99z3zpwbx2lbjvqh3p5yyb";
-      name = "kplotting-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kplotting-5.83.0.tar.xz";
+      sha256 = "0hcnf4cr9w98sswk1n8qn4fbwnk8b7xcq4w53979zcccls52fj8j";
+      name = "kplotting-5.83.0.tar.xz";
     };
   };
   kpty = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kpty-5.81.0.tar.xz";
-      sha256 = "0la3jpkki1hskxg12nf3r59fw7r9q8n3sc7wcdik9r9c9rhlyjpk";
-      name = "kpty-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kpty-5.83.0.tar.xz";
+      sha256 = "10da18l2w5wx62j79cyd20ph9ayp968c6d6n9g9f9y54afkivzm5";
+      name = "kpty-5.83.0.tar.xz";
     };
   };
   kquickcharts = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kquickcharts-5.81.0.tar.xz";
-      sha256 = "00w2m0pwilldip873w97l9hvgm6gfy1aj6blyzcxn7x1688lv1jz";
-      name = "kquickcharts-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kquickcharts-5.83.0.tar.xz";
+      sha256 = "0mm3kxdp69zi6y8abakgb637313hwadyna9h4qpfmb41lyqa2ak6";
+      name = "kquickcharts-5.83.0.tar.xz";
     };
   };
   kross = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/portingAids/kross-5.81.0.tar.xz";
-      sha256 = "02jsyarn7ihv547b3vv5xwjm1bs58x5lhdnb74v02cwsgb82wlm3";
-      name = "kross-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/portingAids/kross-5.83.0.tar.xz";
+      sha256 = "1n0d730zvhdg94f8ibjqcscg67m22lm8lvlqfzfbibc355hdf4db";
+      name = "kross-5.83.0.tar.xz";
     };
   };
   krunner = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/krunner-5.81.0.tar.xz";
-      sha256 = "1yf04qw82hmz8g9hddyalh73b2dxk492n8g856d5m6ccq89c7ga5";
-      name = "krunner-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/krunner-5.83.0.tar.xz";
+      sha256 = "02nvnjlxma0z9dvn9vrqv1q85723i7in4jqxb1v8m9yxmi04di52";
+      name = "krunner-5.83.0.tar.xz";
     };
   };
   kservice = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kservice-5.81.0.tar.xz";
-      sha256 = "1kb6wz8d879b57hpfi4ybpc9d3r67b205xdjmp3bhz21894haszc";
-      name = "kservice-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kservice-5.83.0.tar.xz";
+      sha256 = "18i9awfkrbx750qfnr3vlpp9w2wrqxrdk9cf6nldmbl0iahr1myc";
+      name = "kservice-5.83.0.tar.xz";
     };
   };
   ktexteditor = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/ktexteditor-5.81.0.tar.xz";
-      sha256 = "1pbxkkqzk4l8n9am5r6w2s1smqwwcc2wagy9in0k80gbyszp9rvm";
-      name = "ktexteditor-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/ktexteditor-5.83.0.tar.xz";
+      sha256 = "17h36aj0m38igr4bfabjzkd66cwj0mxf0s1j7nylmdmpf5g9jck2";
+      name = "ktexteditor-5.83.0.tar.xz";
     };
   };
   ktextwidgets = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/ktextwidgets-5.81.0.tar.xz";
-      sha256 = "04mn22xmhkxqb138b9wf6jxz39dfp8rigdg3pzr5llx6gmrln9y8";
-      name = "ktextwidgets-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/ktextwidgets-5.83.0.tar.xz";
+      sha256 = "16bknjpn574b0xnc8fr8yxg6gc8mnl4f3rh808j4hbs5127xg00a";
+      name = "ktextwidgets-5.83.0.tar.xz";
     };
   };
   kunitconversion = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kunitconversion-5.81.0.tar.xz";
-      sha256 = "1g9i253f3qjpcmfiy12zmbi41gld9fxy89d742b44xc88fhj3z1y";
-      name = "kunitconversion-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kunitconversion-5.83.0.tar.xz";
+      sha256 = "01bic73a5l3avqrq7dyfkn2y8xwkq4l6zscj91ddmjan881g10kf";
+      name = "kunitconversion-5.83.0.tar.xz";
     };
   };
   kwallet = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kwallet-5.81.0.tar.xz";
-      sha256 = "1i05j20847bb9b7348f85fln6spqnkp3c9ysr7yvnm8wfyzrd1gz";
-      name = "kwallet-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kwallet-5.83.0.tar.xz";
+      sha256 = "1sczaykjh15pq7ra4vx4y0vhc71zzjdqr3ab12d1p3ni34smfbzw";
+      name = "kwallet-5.83.0.tar.xz";
     };
   };
   kwayland = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kwayland-5.81.0.tar.xz";
-      sha256 = "1a23zcf6aax1fyq4d6y88flyap8wwkbwnq4vkbybpbnxnkbwl8ny";
-      name = "kwayland-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kwayland-5.83.0.tar.xz";
+      sha256 = "1fgs7m2nimqi5y6yd7jy12klb7vf18qhfzdzikm0ff7rcgrp3k4c";
+      name = "kwayland-5.83.0.tar.xz";
     };
   };
   kwidgetsaddons = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kwidgetsaddons-5.81.0.tar.xz";
-      sha256 = "0hmnlda1hgk6zwx6wnjzqc0b2awv835736sjyczrxcfaxlkfj99g";
-      name = "kwidgetsaddons-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kwidgetsaddons-5.83.0.tar.xz";
+      sha256 = "07a1yk35ss7vayi52hrm0mqkar0yd8w33v5jijga8r69rmmd68s5";
+      name = "kwidgetsaddons-5.83.0.tar.xz";
     };
   };
   kwindowsystem = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kwindowsystem-5.81.0.tar.xz";
-      sha256 = "11ma5vhq8z570danzq9vdwwcq5n6drsm9m3rpvc1vd3kn2mslls7";
-      name = "kwindowsystem-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kwindowsystem-5.83.0.tar.xz";
+      sha256 = "0qfd9js8dy68h5drl62sm61m453vssgfgyzdq33drx1jp16k3bv9";
+      name = "kwindowsystem-5.83.0.tar.xz";
     };
   };
   kxmlgui = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/kxmlgui-5.81.0.tar.xz";
-      sha256 = "1l3a9qzc1x1ai2g1g551w05n2jxshxr03rcy0n8m8lbf518288yv";
-      name = "kxmlgui-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/kxmlgui-5.83.0.tar.xz";
+      sha256 = "1mn3ywmmbggbjf09gpbkrbchmppfixkyq2a4lra3g85dv5yhpr8v";
+      name = "kxmlgui-5.83.0.tar.xz";
     };
   };
   kxmlrpcclient = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/portingAids/kxmlrpcclient-5.81.0.tar.xz";
-      sha256 = "15q3w6wdn5ynhyv5244irq51qbm66bl7799zfs964c0y6dmmm3hg";
-      name = "kxmlrpcclient-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/portingAids/kxmlrpcclient-5.83.0.tar.xz";
+      sha256 = "1pf4sl42f1jhwv42bimvs718bdw1vsbhrs50av4hvrsl7cj8qvwi";
+      name = "kxmlrpcclient-5.83.0.tar.xz";
     };
   };
   modemmanager-qt = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/modemmanager-qt-5.81.0.tar.xz";
-      sha256 = "01rr4j09xqsja7h699yk58xif7qrlbszd0mim4cncy7pkgwn43h6";
-      name = "modemmanager-qt-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/modemmanager-qt-5.83.0.tar.xz";
+      sha256 = "0gbppx9pda881mizx4nddhsakpx2cg0rry1lyv51z3wgrxxy4rjy";
+      name = "modemmanager-qt-5.83.0.tar.xz";
     };
   };
   networkmanager-qt = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/networkmanager-qt-5.81.0.tar.xz";
-      sha256 = "1j26ja4r6ry7134yh8i6rkf6dy6kapnrjap9476mr78ig0d6r2if";
-      name = "networkmanager-qt-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/networkmanager-qt-5.83.0.tar.xz";
+      sha256 = "0vb88fs33szlpg74zf0pa3v08dl5j33lcfvs515y9p1qhkkdg3v1";
+      name = "networkmanager-qt-5.83.0.tar.xz";
     };
   };
   oxygen-icons5 = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/oxygen-icons5-5.81.0.tar.xz";
-      sha256 = "1s0gvicrfw6dl164cccj05rfhp627mqa9ml0j4dvgvknnrgip6hz";
-      name = "oxygen-icons5-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/oxygen-icons5-5.83.0.tar.xz";
+      sha256 = "04768vbwmaajniqpy3vgp6rdkmanv78pvhn8w92hf40k089sv28p";
+      name = "oxygen-icons5-5.83.0.tar.xz";
     };
   };
   plasma-framework = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/plasma-framework-5.81.0.tar.xz";
-      sha256 = "0g36a632kafsvhamk33w46cafg1gyir3kkx12fkhyqll2vlpn0v7";
-      name = "plasma-framework-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/plasma-framework-5.83.0.tar.xz";
+      sha256 = "0p8lizkb09rpjin9rzxjah8y5gzn874jk8z74rba9xpcsxvmzpvs";
+      name = "plasma-framework-5.83.0.tar.xz";
     };
   };
   prison = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/prison-5.81.0.tar.xz";
-      sha256 = "1mrrwhg98br4r9g7lj6gn3w1z2gfh9kr7ycispssjalyp6bdf4yg";
-      name = "prison-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/prison-5.83.0.tar.xz";
+      sha256 = "1j72c7asbzb3n34wgp3w628lyc65d4dx0vd9dfhmb807dgcfryba";
+      name = "prison-5.83.0.tar.xz";
     };
   };
   purpose = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/purpose-5.81.0.tar.xz";
-      sha256 = "0188wxxy6rg6sm722db02nzhmlv3c540zs2qh6h9fbbf1k4h82jf";
-      name = "purpose-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/purpose-5.83.0.tar.xz";
+      sha256 = "0s830i3vqkyraa1ck8ml2c95fp2c31198jm535czxfsfd8w1ml02";
+      name = "purpose-5.83.0.tar.xz";
     };
   };
   qqc2-desktop-style = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/qqc2-desktop-style-5.81.0.tar.xz";
-      sha256 = "1ac4jc6yi6fwndyivc11brlaz3sncxyxzwrfdak8gg579z67zjx5";
-      name = "qqc2-desktop-style-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/qqc2-desktop-style-5.83.0.tar.xz";
+      sha256 = "18gkr34bkqi9z1njm35kz3gsnlll7f7n9f4fink1pvy93plvs361";
+      name = "qqc2-desktop-style-5.83.0.tar.xz";
     };
   };
   solid = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/solid-5.81.0.tar.xz";
-      sha256 = "0w144jdhspjgqpv0xyxr6l6bnh2bazn9jfbw5iim8fj4q5dyr6c1";
-      name = "solid-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/solid-5.83.0.tar.xz";
+      sha256 = "1ijqligf2xxaw833gk0mlywkzsa6n9b9x38ifk4g48i1259sddbk";
+      name = "solid-5.83.0.tar.xz";
     };
   };
   sonnet = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/sonnet-5.81.0.tar.xz";
-      sha256 = "0kin6xngk4bxxn7y06q1pm0vk5s66gh6riv58l051px27m6lwz2a";
-      name = "sonnet-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/sonnet-5.83.0.tar.xz";
+      sha256 = "0bshjqgcb2kl3bfl0zy0f656x47carfg6a25ccdcp6jczby49n5a";
+      name = "sonnet-5.83.0.tar.xz";
     };
   };
   syndication = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/syndication-5.81.0.tar.xz";
-      sha256 = "1fxdhnd8kl0q13434vbkmjan9dakhn9bdrad9d4vd3x11c77ggkn";
-      name = "syndication-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/syndication-5.83.0.tar.xz";
+      sha256 = "0pz2886zsyfs0y4qbrhr58qrxh75qa0b051h3b1vgi23vlcsipsz";
+      name = "syndication-5.83.0.tar.xz";
     };
   };
   syntax-highlighting = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/syntax-highlighting-5.81.0.tar.xz";
-      sha256 = "0paazw8y8kdvwg2waa45az5qgyxi2w5nkfbjg84v1is7yhb065yb";
-      name = "syntax-highlighting-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/syntax-highlighting-5.83.0.tar.xz";
+      sha256 = "0plybipbmxx5f3w7kb1446wiazfzawwa69aplzrdpjhns7n88c2m";
+      name = "syntax-highlighting-5.83.0.tar.xz";
     };
   };
   threadweaver = {
-    version = "5.81.0";
+    version = "5.83.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.81/threadweaver-5.81.0.tar.xz";
-      sha256 = "03mz4zibvmriaa9qxvqsnp3ahjnhylzjj80w5c6nc4jjywmi89af";
-      name = "threadweaver-5.81.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.83/threadweaver-5.83.0.tar.xz";
+      sha256 = "12h9nahhgws5f9ng11nc0cxp3phhlsi68r57vlgyq78glkgcw3jl";
+      name = "threadweaver-5.83.0.tar.xz";
     };
   };
 }
