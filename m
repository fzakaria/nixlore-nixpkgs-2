From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/22] plasma5: 5.22.2 -> 5.22.3
Date: Fri, 18 Jun 2021 18:43:45 +0000
Message-ID: <127389.patch.1eddedbaad88@nixpkgs.nixlore.dev>
In-Reply-To: <127389@nixpkgs.nixlore.dev>
References: <127389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127389/commits/1eddedbaad887c74adb1ed96f203f0bb6311b755
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Yaroslav Bolyukin <iam@lach.pw>
---
 pkgs/desktops/plasma-5/fetch.sh |   2 +-
 pkgs/desktops/plasma-5/srcs.nix | 424 ++++++++++++++++----------------
 2 files changed, 213 insertions(+), 213 deletions(-)

diff --git a/pkgs/desktops/plasma-5/fetch.sh b/pkgs/desktops/plasma-5/fetch.sh
index 559700ee86ad..d03f3e86fdd2 100644
--- a/pkgs/desktops/plasma-5/fetch.sh
+++ b/pkgs/desktops/plasma-5/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/plasma/5.22.2/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/plasma/5.22.3/ -A '*.tar.xz' )
diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
index aa369f8d9d3d..675cb51e09b7 100644
--- a/pkgs/desktops/plasma-5/srcs.nix
+++ b/pkgs/desktops/plasma-5/srcs.nix
@@ -4,427 +4,427 @@
 
 {
   bluedevil = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/bluedevil-5.22.2.1.tar.xz";
-      sha256 = "1ipv6afc40a4q6gifzi8hp723p0p81a41f7mxz5xwzqcxxrdr90l";
-      name = "bluedevil-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/bluedevil-5.22.3.tar.xz";
+      sha256 = "1qgq4c3c1jmhssq9yllx69df58a884w39ng9z2ddl3kvph6c1f4m";
+      name = "bluedevil-5.22.3.tar.xz";
     };
   };
   breeze = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/breeze-5.22.2.1.tar.xz";
-      sha256 = "02hi5jx366imbwcmql82da73jrsf64pmlfgh9c8bz3kqrlw5kqnl";
-      name = "breeze-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/breeze-5.22.3.tar.xz";
+      sha256 = "1r10y41l6l2xhmwvy2q03icp6b4163pav98bdrwysrx7pvlj131b";
+      name = "breeze-5.22.3.tar.xz";
     };
   };
   breeze-grub = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/breeze-grub-5.22.2.1.tar.xz";
-      sha256 = "0vial16xp9s1s9vsaa4pyxnj5n94cym7ylcxnkhmqzl7z9mrykd3";
-      name = "breeze-grub-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/breeze-grub-5.22.3.tar.xz";
+      sha256 = "06i0k2s7arfwjzcr972c1zs2kpkxvl57ih9nz5idd0lshamc36gy";
+      name = "breeze-grub-5.22.3.tar.xz";
     };
   };
   breeze-gtk = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/breeze-gtk-5.22.2.1.tar.xz";
-      sha256 = "1vc8lxbkaax12d4dx4wnyjnd4pfs484p04w7fpx884k84r06ldl2";
-      name = "breeze-gtk-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/breeze-gtk-5.22.3.tar.xz";
+      sha256 = "1gvx1ip8jkc7pj6bciy3514bkmlazliz60sxdab8b6m00lb0rwng";
+      name = "breeze-gtk-5.22.3.tar.xz";
     };
   };
   breeze-plymouth = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/breeze-plymouth-5.22.2.1.tar.xz";
-      sha256 = "1k0xpjr7gg13gxxmla6s7rnlyajps6y6wiwyiddfqj3rl98x3ib4";
-      name = "breeze-plymouth-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/breeze-plymouth-5.22.3.tar.xz";
+      sha256 = "03px2jk50plalpnzj6xsbkpqxmj5vkxl7r6y60g7dxf6d4hv15dr";
+      name = "breeze-plymouth-5.22.3.tar.xz";
     };
   };
   discover = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/discover-5.22.2.1.tar.xz";
-      sha256 = "15vwhg37656vhjvl58fxy0gl9yc6f8wlrryplvpxm1yb9pz3b81k";
-      name = "discover-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/discover-5.22.3.tar.xz";
+      sha256 = "1893wwq4m40z6k64n97vqgxkhwcgbhw4q5m5cs0dpczx1803sa8y";
+      name = "discover-5.22.3.tar.xz";
     };
   };
   drkonqi = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/drkonqi-5.22.2.1.tar.xz";
-      sha256 = "03fk2m6m0w33xgxzcppjrrpg0mrgg1xyjj2674ad0dnmjyp82c3d";
-      name = "drkonqi-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/drkonqi-5.22.3.tar.xz";
+      sha256 = "09jf0rdpb1k2fbbqg3p5ypk7jhp2nls19x1zc8rphnsr1hwxxsb3";
+      name = "drkonqi-5.22.3.tar.xz";
     };
   };
   kactivitymanagerd = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/kactivitymanagerd-5.22.2.1.tar.xz";
-      sha256 = "1sd09xy8sxprmfnkh9n2xzzm4ny4qmsiw8sycn52fjwpnj69b2cr";
-      name = "kactivitymanagerd-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/kactivitymanagerd-5.22.3.tar.xz";
+      sha256 = "1i2hs9204vi41d3jb6hr050g9v0jm5in07nqyxy1wxw2bmpncisx";
+      name = "kactivitymanagerd-5.22.3.tar.xz";
     };
   };
   kde-cli-tools = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/kde-cli-tools-5.22.2.1.tar.xz";
-      sha256 = "1hlhrj0a5hf9z86m6flj1qzsvl3wbdpb7zmvagrkpjj67xysczgk";
-      name = "kde-cli-tools-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/kde-cli-tools-5.22.3.tar.xz";
+      sha256 = "1w5c65fd0p2xz185prkrr6ys0cy3wasfkbfv1q4qiniwxjipa3q4";
+      name = "kde-cli-tools-5.22.3.tar.xz";
     };
   };
   kdecoration = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/kdecoration-5.22.2.1.tar.xz";
-      sha256 = "1avdz2rvrdfdb5hk82vmgh2grbnyz5av63a1lcinjklrpafn1nj6";
-      name = "kdecoration-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/kdecoration-5.22.3.tar.xz";
+      sha256 = "1bgygqi37yc34nhlf5w32zgz0qvrga9kh7ickxc2gydslvjwaq5p";
+      name = "kdecoration-5.22.3.tar.xz";
     };
   };
   kde-gtk-config = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/kde-gtk-config-5.22.2.1.tar.xz";
-      sha256 = "0absshw3p105yr1m38sd79gmzdz54q711ydqbcqglyh7r6h1jhx8";
-      name = "kde-gtk-config-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/kde-gtk-config-5.22.3.tar.xz";
+      sha256 = "1mq10qbp3jm4mdbkday1afwa0nj9zx8clvaw51qxprcphg4csjy8";
+      name = "kde-gtk-config-5.22.3.tar.xz";
     };
   };
   kdeplasma-addons = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/kdeplasma-addons-5.22.2.1.tar.xz";
-      sha256 = "08q0l9p2bgyv3w5022g0g7nlkbhy3nm9nf8rl9mzjmzxrmdnm1yv";
-      name = "kdeplasma-addons-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/kdeplasma-addons-5.22.3.tar.xz";
+      sha256 = "1hd3lv9sjlhab91lsxbg6rkgjcp50zy7n3sj51hdcbsdi8fjr9nh";
+      name = "kdeplasma-addons-5.22.3.tar.xz";
     };
   };
   kgamma5 = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/kgamma5-5.22.2.1.tar.xz";
-      sha256 = "1h7mrfv17wcgyl7qxm90n8ad1wahrkribrdfk24q4x1hls4qv6bi";
-      name = "kgamma5-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/kgamma5-5.22.3.tar.xz";
+      sha256 = "1v7jak4bpj5vhzqzq07v9v6b24xqp52k00dx43w2dhsh0vaas9sc";
+      name = "kgamma5-5.22.3.tar.xz";
     };
   };
   khotkeys = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/khotkeys-5.22.2.1.tar.xz";
-      sha256 = "1wdhxljyw7ax461ih7qrscsf9i034wyc0fswybnrbmnr9pwckf5z";
-      name = "khotkeys-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/khotkeys-5.22.3.tar.xz";
+      sha256 = "0070nk02nwsbnikvf7qjw0wdxkpfv6nvyv1sw68whnm0xjgxnkl5";
+      name = "khotkeys-5.22.3.tar.xz";
     };
   };
   kinfocenter = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/kinfocenter-5.22.2.1.tar.xz";
-      sha256 = "0l0smj8jbz8nmjb6hh8r4zqamns7vqv3pxxxgk3wa037175k1iil";
-      name = "kinfocenter-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/kinfocenter-5.22.3.tar.xz";
+      sha256 = "1qkbhic99ddd55z3wvnhx1ykiy2ydanw32gs7gww8i0adwh0jc3b";
+      name = "kinfocenter-5.22.3.tar.xz";
     };
   };
   kmenuedit = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/kmenuedit-5.22.2.1.tar.xz";
-      sha256 = "0q7zpmy50adsl6swmr3ynnds00gg5bc4c5w7ajph86vy87paa5jn";
-      name = "kmenuedit-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/kmenuedit-5.22.3.tar.xz";
+      sha256 = "1ldvx0mvzx3ym7aqz9hk044nn33b97n5bh757v8kwi8fy6yk10xx";
+      name = "kmenuedit-5.22.3.tar.xz";
     };
   };
   kscreen = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/kscreen-5.22.2.1.tar.xz";
-      sha256 = "1nrabgml1wyk9kp5dnn6i4kq55fhm5k62a7n4xky3xj8009fb59k";
-      name = "kscreen-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/kscreen-5.22.3.tar.xz";
+      sha256 = "09ai5l3rnhsq3fy1faqg8q3hrikmsjq7gvh1rsw542v9ii37bgjn";
+      name = "kscreen-5.22.3.tar.xz";
     };
   };
   kscreenlocker = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/kscreenlocker-5.22.2.1.tar.xz";
-      sha256 = "0il32gs3688xvy27y816p3g0i773s5zgi0lwc43s7j5a64bcjg2f";
-      name = "kscreenlocker-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/kscreenlocker-5.22.3.tar.xz";
+      sha256 = "119jbpvni7id6d1kidi8n4nsxscisyc8ifd5a4q7y73sspdr46fp";
+      name = "kscreenlocker-5.22.3.tar.xz";
     };
   };
   ksshaskpass = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/ksshaskpass-5.22.2.1.tar.xz";
-      sha256 = "1qymxy84mg956sjlcxl3ql4nk1xvn0pjci8vs83h4spiysj3ilrl";
-      name = "ksshaskpass-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/ksshaskpass-5.22.3.tar.xz";
+      sha256 = "1vgnz3j83yypymwqzi9r314zwgvaqp82akyfwzzfw60csb6vqdfr";
+      name = "ksshaskpass-5.22.3.tar.xz";
     };
   };
   ksystemstats = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/ksystemstats-5.22.2.1.tar.xz";
-      sha256 = "15zjiiczxp7pv9q4jql5k8mbd8fpsvhjfg84z878l62562i9dwxw";
-      name = "ksystemstats-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/ksystemstats-5.22.3.tar.xz";
+      sha256 = "0p19lcn8rmpxnnwa6crn9id6pwxixmh68yx6j3cy7z2l3ngfrnka";
+      name = "ksystemstats-5.22.3.tar.xz";
     };
   };
   kwallet-pam = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/kwallet-pam-5.22.2.1.tar.xz";
-      sha256 = "0dsgmifbd6jvydpmlhhf58gwajwbp5sw7ih7hinrxd96i70nj20n";
-      name = "kwallet-pam-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/kwallet-pam-5.22.3.tar.xz";
+      sha256 = "0x2dw5rgqr0hysdbd4d7nqx4wkxh511xhwfikrgbc3m13vs7l8dg";
+      name = "kwallet-pam-5.22.3.tar.xz";
     };
   };
   kwayland-integration = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/kwayland-integration-5.22.2.1.tar.xz";
-      sha256 = "1s4i87axlfxvgpwdfjx5cklqvwc2nbbak343gw3bjijv2s5awikk";
-      name = "kwayland-integration-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/kwayland-integration-5.22.3.tar.xz";
+      sha256 = "096a8b4pjc1l57jq08x7x181biichrjp5i3s9kyp2kkd09lk0niz";
+      name = "kwayland-integration-5.22.3.tar.xz";
     };
   };
   kwayland-server = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/kwayland-server-5.22.2.1.tar.xz";
-      sha256 = "1ri5fc8znn2wissyxx6jrkk7d4bryidp7xkn7m5pz2bjjm9bywcd";
-      name = "kwayland-server-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/kwayland-server-5.22.3.tar.xz";
+      sha256 = "0c5xcnj29d5j9zqj4qnqgs5732aqi6xqpxqwid20v551lf24kc6n";
+      name = "kwayland-server-5.22.3.tar.xz";
     };
   };
   kwin = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/kwin-5.22.2.1.tar.xz";
-      sha256 = "0rh1ys4mjjam1gprp54w5acj2hwrm7737mrqxm1kkj0lygn70x68";
-      name = "kwin-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/kwin-5.22.3.tar.xz";
+      sha256 = "03kd07p1hm6s8vkfjr1rlbjj9bpc48k5ynfb364dkypbfin5p6dw";
+      name = "kwin-5.22.3.tar.xz";
     };
   };
   kwrited = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/kwrited-5.22.2.1.tar.xz";
-      sha256 = "07lyi83x2slwgqhgn1llyq49wn4xlcm2wbglr0bsd3nj5n0qsx2j";
-      name = "kwrited-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/kwrited-5.22.3.tar.xz";
+      sha256 = "063hmj24i3hvaw6wzjqs56ln6p9jjfz08f9r04wgzgg01zzyznjn";
+      name = "kwrited-5.22.3.tar.xz";
     };
   };
   layer-shell-qt = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/layer-shell-qt-5.22.2.1.tar.xz";
-      sha256 = "053f4kssp67f9mh87klkq73f3x7khc0vml6wphvbiv02rviac8cm";
-      name = "layer-shell-qt-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/layer-shell-qt-5.22.3.tar.xz";
+      sha256 = "0jnfhq86419f9y0vs6l7z3n2f63xy7mwz1s0992zx44ambvwfpnq";
+      name = "layer-shell-qt-5.22.3.tar.xz";
     };
   };
   libkscreen = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/libkscreen-5.22.2.1.tar.xz";
-      sha256 = "195s6slxnq91dyvhci22hchqdb4clmzq938hmviz2vfyzcdssarq";
-      name = "libkscreen-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/libkscreen-5.22.3.tar.xz";
+      sha256 = "1whhxzbl8sh63490c222y2dn6qcx9rp8wxsmx8mpx9i7p0x3rl01";
+      name = "libkscreen-5.22.3.tar.xz";
     };
   };
   libksysguard = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/libksysguard-5.22.2.1.tar.xz";
-      sha256 = "11s95p99jdg0shy3kzzazl1nhss18hvrdagd3pqzdx5cjimcs2gr";
-      name = "libksysguard-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/libksysguard-5.22.3.tar.xz";
+      sha256 = "0sjrm3g4wxscv0p9vkw0p6vr1hdysmngc1l57a26cg1z920zidjh";
+      name = "libksysguard-5.22.3.tar.xz";
     };
   };
   milou = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/milou-5.22.2.1.tar.xz";
-      sha256 = "13qgalqv0dkjwzgh7i909v9dkzpwgzilzh2p5a537sykdyb2sn2d";
-      name = "milou-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/milou-5.22.3.tar.xz";
+      sha256 = "0qcy7snn3r16x0vyz57xv60fnjl565pfq9rd265n3w6543ivc09r";
+      name = "milou-5.22.3.tar.xz";
     };
   };
   oxygen = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/oxygen-5.22.2.1.tar.xz";
-      sha256 = "08sc04sxm8hjv2z7dji5k67p70j9cbw6khznx5s3ivkjwvr7rawx";
-      name = "oxygen-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/oxygen-5.22.3.tar.xz";
+      sha256 = "1fp425ifzk5fxapkwdc4q8xfyajs2skqg83sf1gqh9qsyniw47m5";
+      name = "oxygen-5.22.3.tar.xz";
     };
   };
   plasma-browser-integration = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/plasma-browser-integration-5.22.2.1.tar.xz";
-      sha256 = "0gkw0mcxmc5vghg63n5jppci1dkm2z27cq8knbvjn33rilswg2yj";
-      name = "plasma-browser-integration-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/plasma-browser-integration-5.22.3.tar.xz";
+      sha256 = "16mpzycxpag946l6fivr5gv5ns5wlmxq7q8mwmhmffa0byg87wxs";
+      name = "plasma-browser-integration-5.22.3.tar.xz";
     };
   };
   plasma-desktop = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/plasma-desktop-5.22.2.1.tar.xz";
-      sha256 = "0j2jkx2alcl4z3kj3hhfwzd0p8pls9xl5slvcwmhwsgdfzbcqmab";
-      name = "plasma-desktop-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/plasma-desktop-5.22.3.tar.xz";
+      sha256 = "046n6wxbdmjxhv1xvvdkb2vy76cpb7nkj7x5zpkmjy2ifa2q6nxx";
+      name = "plasma-desktop-5.22.3.tar.xz";
     };
   };
   plasma-disks = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/plasma-disks-5.22.2.1.tar.xz";
-      sha256 = "0i5wadi6s4l5afprgpxb5wv9x5v1cafi2mqx14l4l7k3sa5vxdd0";
-      name = "plasma-disks-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/plasma-disks-5.22.3.tar.xz";
+      sha256 = "1a36mgd32743jmnib2gc9x5yg8ipv7zpjwjq087b39k7sr16c40l";
+      name = "plasma-disks-5.22.3.tar.xz";
     };
   };
   plasma-firewall = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/plasma-firewall-5.22.2.1.tar.xz";
-      sha256 = "1svr6q36wcjx0ccihh44akzwm5cvy7294hys28xv5yjdg6x2n8wy";
-      name = "plasma-firewall-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/plasma-firewall-5.22.3.tar.xz";
+      sha256 = "09300mbq6g193k3bk51g0a21idw5lfvibciiw6dqpn4dxynb8i0d";
+      name = "plasma-firewall-5.22.3.tar.xz";
     };
   };
   plasma-integration = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/plasma-integration-5.22.2.1.tar.xz";
-      sha256 = "01hv0qkmn6w0v40maxjglql6w2k4kclm99j4k9bapl9knsg0281z";
-      name = "plasma-integration-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/plasma-integration-5.22.3.tar.xz";
+      sha256 = "02xsw10zn3p17zb6nqgbjlsmy6ayxyyr6krnmqdg5xz03p6m9whq";
+      name = "plasma-integration-5.22.3.tar.xz";
     };
   };
   plasma-nano = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/plasma-nano-5.22.2.1.tar.xz";
-      sha256 = "05cizgh98x13h3z29cvkq4qvy4mq9q0g0rj9asspjki3qm1hibpf";
-      name = "plasma-nano-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/plasma-nano-5.22.3.tar.xz";
+      sha256 = "100ljwavpm02dvf0msp2al2hrjb2ki1zpm57bwkfaqj40knir6p6";
+      name = "plasma-nano-5.22.3.tar.xz";
     };
   };
   plasma-nm = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/plasma-nm-5.22.2.1.tar.xz";
-      sha256 = "1wsdgzjw5a5h73877xxvj0pk39j62291csj50gjkg39figcj2ixg";
-      name = "plasma-nm-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/plasma-nm-5.22.3.tar.xz";
+      sha256 = "1imq4j5a62idqjp0bqwbz2rqc9ln1dwxxarxkq68jiw7bvyy0rix";
+      name = "plasma-nm-5.22.3.tar.xz";
     };
   };
   plasma-pa = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/plasma-pa-5.22.2.1.tar.xz";
-      sha256 = "0r6i493633ymkwh09n6gx7avwm5gqlq5qf4zhdavswfcg4h0izhz";
-      name = "plasma-pa-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/plasma-pa-5.22.3.tar.xz";
+      sha256 = "184a89qfn58ylakqjh524p3n4knvch85klz534jzxdxzb8kjmn0a";
+      name = "plasma-pa-5.22.3.tar.xz";
     };
   };
   plasma-phone-components = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/plasma-phone-components-5.22.2.1.tar.xz";
-      sha256 = "0qg3h07mzf7lkfrwbxrv4r91971sfbp9w16r8282vza2ynpf325q";
-      name = "plasma-phone-components-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/plasma-phone-components-5.22.3.tar.xz";
+      sha256 = "1plp49acy83a1ls7i9aafckb62grwhsqv1i7l3hrzdd1ci7gsmxl";
+      name = "plasma-phone-components-5.22.3.tar.xz";
     };
   };
   plasma-sdk = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/plasma-sdk-5.22.2.1.tar.xz";
-      sha256 = "0mvfbss9l26l0kim1x4w4zlvzk48hm2fbnwpbr7cqw0iq4jfxhkp";
-      name = "plasma-sdk-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/plasma-sdk-5.22.3.tar.xz";
+      sha256 = "0hn7im5wb2jka2q1g5gyp9hr8n000raxpk1rfcr09i8yrc6xhsnj";
+      name = "plasma-sdk-5.22.3.tar.xz";
     };
   };
   plasma-systemmonitor = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/plasma-systemmonitor-5.22.2.1.tar.xz";
-      sha256 = "0ndp94605j2mgzib8557ankn63vybh9ilnqh8zsv5k3mzili3vfd";
-      name = "plasma-systemmonitor-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/plasma-systemmonitor-5.22.3.tar.xz";
+      sha256 = "1lz4j5cv405jfbx4bl522wica0xylc33hgsf8v5915d3i074z669";
+      name = "plasma-systemmonitor-5.22.3.tar.xz";
     };
   };
   plasma-tests = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/plasma-tests-5.22.2.1.tar.xz";
-      sha256 = "13sjnf1msk5v71a6rnvfib9hplqcw35122kj8pyzl5ihwnl7ln26";
-      name = "plasma-tests-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/plasma-tests-5.22.3.tar.xz";
+      sha256 = "0qvgmk4idxr4ajj33frrsa2xpdgr53am4cvzs70g6fk3wfjm0b9z";
+      name = "plasma-tests-5.22.3.tar.xz";
     };
   };
   plasma-thunderbolt = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/plasma-thunderbolt-5.22.2.1.tar.xz";
-      sha256 = "1cidp2mrsqawdb0vhj1v0d2r9biwdagccdyln5csgkbmdvcq6iir";
-      name = "plasma-thunderbolt-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/plasma-thunderbolt-5.22.3.tar.xz";
+      sha256 = "1f5vnf4zacgzvg9rbga90mcgjzfhrqq1qbbf16syi0xkbg031prz";
+      name = "plasma-thunderbolt-5.22.3.tar.xz";
     };
   };
   plasma-vault = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/plasma-vault-5.22.2.1.tar.xz";
-      sha256 = "1f6z38kj3qq3wyv27lj7q6l5hd12h2mwi2i2z9bj6snjgabbxayq";
-      name = "plasma-vault-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/plasma-vault-5.22.3.tar.xz";
+      sha256 = "13vdbmbsz6bfjdsbhwv29rm515h7bk11lqc6hk2178yh9p4xn6nk";
+      name = "plasma-vault-5.22.3.tar.xz";
     };
   };
   plasma-workspace = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/plasma-workspace-5.22.2.1.tar.xz";
-      sha256 = "0q23xsh67mym5zmrifvnk5aw677fngjsqidr92rq0d73rc32v01w";
-      name = "plasma-workspace-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/plasma-workspace-5.22.3.tar.xz";
+      sha256 = "1mm4lpx094v62h05qlg0rbgk10g8aisnnr82ynyal4m1awahlp6r";
+      name = "plasma-workspace-5.22.3.tar.xz";
     };
   };
   plasma-workspace-wallpapers = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/plasma-workspace-wallpapers-5.22.2.1.tar.xz";
-      sha256 = "15h40xhb7s2kr07jggn9gnggsrwnq29gjm45ywz2z01cayg9frcm";
-      name = "plasma-workspace-wallpapers-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/plasma-workspace-wallpapers-5.22.3.tar.xz";
+      sha256 = "0xay6zfrvz535n5cl3w40x63b5mvqmzmmha4csbwhingqrxyxqp3";
+      name = "plasma-workspace-wallpapers-5.22.3.tar.xz";
     };
   };
   plymouth-kcm = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/plymouth-kcm-5.22.2.1.tar.xz";
-      sha256 = "04y21bp1fcr3sb5p0k7hsrimdy04j118g7p11sddad7dv16a4krd";
-      name = "plymouth-kcm-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/plymouth-kcm-5.22.3.tar.xz";
+      sha256 = "0xwn827xi0fwvwsrb69q6k8xgbgdjjhb50v4d9icy1n7dfjlbw19";
+      name = "plymouth-kcm-5.22.3.tar.xz";
     };
   };
   polkit-kde-agent = {
-    version = "1-5.22.2.1";
+    version = "1-5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/polkit-kde-agent-1-5.22.2.1.tar.xz";
-      sha256 = "0jpp0xkvh3zv5p4axrpr38laikn2c29afrkglly9xdan7hdw4nfb";
-      name = "polkit-kde-agent-1-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/polkit-kde-agent-1-5.22.3.tar.xz";
+      sha256 = "16jdrqgibm9iv1j7vl9n8k7q4sqjqmvzcndq67wyva2lvy2xhjcw";
+      name = "polkit-kde-agent-1-5.22.3.tar.xz";
     };
   };
   powerdevil = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/powerdevil-5.22.2.1.tar.xz";
-      sha256 = "15mp2bwn485jazs95iwsd2bcji4ipfn1axm0n9x0l4pmsqzbavwm";
-      name = "powerdevil-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/powerdevil-5.22.3.tar.xz";
+      sha256 = "1i7zx8ykp73g8mav1k8jiizfz4f3lzjvsjf0ky74hklc610hgvb4";
+      name = "powerdevil-5.22.3.tar.xz";
     };
   };
   qqc2-breeze-style = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/qqc2-breeze-style-5.22.2.1.tar.xz";
-      sha256 = "10grjvm9gnw4a5c9p104fzzxgrz0n6hx34harnwxvk7a9921ry81";
-      name = "qqc2-breeze-style-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/qqc2-breeze-style-5.22.3.tar.xz";
+      sha256 = "1pfpmqs4469sfk753915jjg78a61jjswzq2ckg1mrvpvjm6c3m3n";
+      name = "qqc2-breeze-style-5.22.3.tar.xz";
     };
   };
   sddm-kcm = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/sddm-kcm-5.22.2.1.tar.xz";
-      sha256 = "10c96ryzzq5d9crgnawa4pji3w2cfylikr0kx9335xsl6pi16bfz";
-      name = "sddm-kcm-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/sddm-kcm-5.22.3.tar.xz";
+      sha256 = "1cp421qk5plp0l3h0z3v6kkfm2qc3j1xk1q7xgfw7s6scrxkj1gp";
+      name = "sddm-kcm-5.22.3.tar.xz";
     };
   };
   systemsettings = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/systemsettings-5.22.2.1.tar.xz";
-      sha256 = "1i1jrgbfrc0x16j3jkfmiwp07ap7sy4g83ijij8s3maxc6mbyxj4";
-      name = "systemsettings-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/systemsettings-5.22.3.tar.xz";
+      sha256 = "0hg999vk4nw8hpyl0wmy1h0bcgd9jc7xd1y073bd28bjjpywn5vq";
+      name = "systemsettings-5.22.3.tar.xz";
     };
   };
   xdg-desktop-portal-kde = {
-    version = "5.22.2.1";
+    version = "5.22.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.2/xdg-desktop-portal-kde-5.22.2.1.tar.xz";
-      sha256 = "065jg40p3xj802bscvhrcv49f849mf1lqp24jip5cicf2jmai5c7";
-      name = "xdg-desktop-portal-kde-5.22.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.3/xdg-desktop-portal-kde-5.22.3.tar.xz";
+      sha256 = "1ggcnwvpp32912jgi2ly1541456kwk18q7a7z7l913vhfyrmsa5q";
+      name = "xdg-desktop-portal-kde-5.22.3.tar.xz";
     };
   };
 }
