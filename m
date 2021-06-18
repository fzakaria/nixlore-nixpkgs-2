From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/22] plasma5: 5.22.0 -> 5.22.2
Date: Fri, 18 Jun 2021 18:43:44 +0000
Message-ID: <127389.patch.e63a0d64c403@nixpkgs.nixlore.dev>
In-Reply-To: <127389@nixpkgs.nixlore.dev>
References: <127389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127389/commits/e63a0d64c40341493dee6109537c0dacd29934ff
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
index 8877cceddbcd..559700ee86ad 100644
--- a/pkgs/desktops/plasma-5/fetch.sh
+++ b/pkgs/desktops/plasma-5/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/plasma/5.22.0/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/plasma/5.22.2/ -A '*.tar.xz' )
diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
index 1fd19d103340..aa369f8d9d3d 100644
--- a/pkgs/desktops/plasma-5/srcs.nix
+++ b/pkgs/desktops/plasma-5/srcs.nix
@@ -4,427 +4,427 @@
 
 {
   bluedevil = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/bluedevil-5.22.0.tar.xz";
-      sha256 = "0fnza3scslhr4y7fi6bmhqjvmqblds9svcm4x9p9d4n2ncy5lxyc";
-      name = "bluedevil-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/bluedevil-5.22.2.1.tar.xz";
+      sha256 = "1ipv6afc40a4q6gifzi8hp723p0p81a41f7mxz5xwzqcxxrdr90l";
+      name = "bluedevil-5.22.2.1.tar.xz";
     };
   };
   breeze = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/breeze-5.22.0.tar.xz";
-      sha256 = "1vwn5w7syi69f6v5nhvc1kh54yj4i76hj22ldzxprzmspw02sg8v";
-      name = "breeze-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/breeze-5.22.2.1.tar.xz";
+      sha256 = "02hi5jx366imbwcmql82da73jrsf64pmlfgh9c8bz3kqrlw5kqnl";
+      name = "breeze-5.22.2.1.tar.xz";
     };
   };
   breeze-grub = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/breeze-grub-5.22.0.tar.xz";
-      sha256 = "1hzdhn3ylsp2gn9z7dlf6prsxrzwf3fqirm8cwr2vq82siwa4402";
-      name = "breeze-grub-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/breeze-grub-5.22.2.1.tar.xz";
+      sha256 = "0vial16xp9s1s9vsaa4pyxnj5n94cym7ylcxnkhmqzl7z9mrykd3";
+      name = "breeze-grub-5.22.2.1.tar.xz";
     };
   };
   breeze-gtk = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/breeze-gtk-5.22.0.tar.xz";
-      sha256 = "03v159m7wz7dmcwdwxfbwyqg24kl3zy39synk95nz15kghnzkq9c";
-      name = "breeze-gtk-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/breeze-gtk-5.22.2.1.tar.xz";
+      sha256 = "1vc8lxbkaax12d4dx4wnyjnd4pfs484p04w7fpx884k84r06ldl2";
+      name = "breeze-gtk-5.22.2.1.tar.xz";
     };
   };
   breeze-plymouth = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/breeze-plymouth-5.22.0.tar.xz";
-      sha256 = "18cx829hpnpyb03j7a82jigh78pxjky7zz1rf71p85lz8cn3pvpi";
-      name = "breeze-plymouth-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/breeze-plymouth-5.22.2.1.tar.xz";
+      sha256 = "1k0xpjr7gg13gxxmla6s7rnlyajps6y6wiwyiddfqj3rl98x3ib4";
+      name = "breeze-plymouth-5.22.2.1.tar.xz";
     };
   };
   discover = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/discover-5.22.0.tar.xz";
-      sha256 = "04m8hrqz40cijqjhlqdk00n32a48gjzm8rm3m56n0p7ksbwx61d6";
-      name = "discover-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/discover-5.22.2.1.tar.xz";
+      sha256 = "15vwhg37656vhjvl58fxy0gl9yc6f8wlrryplvpxm1yb9pz3b81k";
+      name = "discover-5.22.2.1.tar.xz";
     };
   };
   drkonqi = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/drkonqi-5.22.0.tar.xz";
-      sha256 = "10r805k7lzd8hds3fls8x3qcic3gfjqmwmz2s2l7l2p5gk1fb8mk";
-      name = "drkonqi-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/drkonqi-5.22.2.1.tar.xz";
+      sha256 = "03fk2m6m0w33xgxzcppjrrpg0mrgg1xyjj2674ad0dnmjyp82c3d";
+      name = "drkonqi-5.22.2.1.tar.xz";
     };
   };
   kactivitymanagerd = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/kactivitymanagerd-5.22.0.tar.xz";
-      sha256 = "0l19zhnwc63kk499h4c4mykhh3jcvxxl2c0i39z4psc641wjp25q";
-      name = "kactivitymanagerd-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/kactivitymanagerd-5.22.2.1.tar.xz";
+      sha256 = "1sd09xy8sxprmfnkh9n2xzzm4ny4qmsiw8sycn52fjwpnj69b2cr";
+      name = "kactivitymanagerd-5.22.2.1.tar.xz";
     };
   };
   kde-cli-tools = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/kde-cli-tools-5.22.0.tar.xz";
-      sha256 = "1r27p8bslbsfb3i71xaz6nmz2ka5l3aryadp8p0818caimcwpgi8";
-      name = "kde-cli-tools-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/kde-cli-tools-5.22.2.1.tar.xz";
+      sha256 = "1hlhrj0a5hf9z86m6flj1qzsvl3wbdpb7zmvagrkpjj67xysczgk";
+      name = "kde-cli-tools-5.22.2.1.tar.xz";
     };
   };
   kdecoration = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/kdecoration-5.22.0.tar.xz";
-      sha256 = "1d6mar9kxasdrlq6wqdmjb6m3p2i6r4x6yvgc11fg6fq49mk49sy";
-      name = "kdecoration-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/kdecoration-5.22.2.1.tar.xz";
+      sha256 = "1avdz2rvrdfdb5hk82vmgh2grbnyz5av63a1lcinjklrpafn1nj6";
+      name = "kdecoration-5.22.2.1.tar.xz";
     };
   };
   kde-gtk-config = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/kde-gtk-config-5.22.0.tar.xz";
-      sha256 = "0zmigwj2rsa40pxmvk6yq90w8b7pbkqhmz21laic0ps2sfyvll0z";
-      name = "kde-gtk-config-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/kde-gtk-config-5.22.2.1.tar.xz";
+      sha256 = "0absshw3p105yr1m38sd79gmzdz54q711ydqbcqglyh7r6h1jhx8";
+      name = "kde-gtk-config-5.22.2.1.tar.xz";
     };
   };
   kdeplasma-addons = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/kdeplasma-addons-5.22.0.tar.xz";
-      sha256 = "1v436mrnf5hbqy6fyaljkcv4k2ihx0n5881fmbqrx5sg5cs9kqs2";
-      name = "kdeplasma-addons-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/kdeplasma-addons-5.22.2.1.tar.xz";
+      sha256 = "08q0l9p2bgyv3w5022g0g7nlkbhy3nm9nf8rl9mzjmzxrmdnm1yv";
+      name = "kdeplasma-addons-5.22.2.1.tar.xz";
     };
   };
   kgamma5 = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/kgamma5-5.22.0.tar.xz";
-      sha256 = "0b4k2k4fabpcs80xxai7s2byckfdnq48hpix8pxp6x2bj587cvir";
-      name = "kgamma5-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/kgamma5-5.22.2.1.tar.xz";
+      sha256 = "1h7mrfv17wcgyl7qxm90n8ad1wahrkribrdfk24q4x1hls4qv6bi";
+      name = "kgamma5-5.22.2.1.tar.xz";
     };
   };
   khotkeys = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/khotkeys-5.22.0.tar.xz";
-      sha256 = "169nvlqyk02jwk7pfl3bzvgb69bw4ylsrfshyrdmjg7kbmh9m6k8";
-      name = "khotkeys-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/khotkeys-5.22.2.1.tar.xz";
+      sha256 = "1wdhxljyw7ax461ih7qrscsf9i034wyc0fswybnrbmnr9pwckf5z";
+      name = "khotkeys-5.22.2.1.tar.xz";
     };
   };
   kinfocenter = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/kinfocenter-5.22.0.tar.xz";
-      sha256 = "08lsaps5654d1gc2am4z5hr31j31m0hj77yhc7lv9d6s9a33r18z";
-      name = "kinfocenter-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/kinfocenter-5.22.2.1.tar.xz";
+      sha256 = "0l0smj8jbz8nmjb6hh8r4zqamns7vqv3pxxxgk3wa037175k1iil";
+      name = "kinfocenter-5.22.2.1.tar.xz";
     };
   };
   kmenuedit = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/kmenuedit-5.22.0.tar.xz";
-      sha256 = "0gwz5p3qk2n5a0d4a28ixl5jjnyc3hjpij0za8gwci8vcqszq3l1";
-      name = "kmenuedit-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/kmenuedit-5.22.2.1.tar.xz";
+      sha256 = "0q7zpmy50adsl6swmr3ynnds00gg5bc4c5w7ajph86vy87paa5jn";
+      name = "kmenuedit-5.22.2.1.tar.xz";
     };
   };
   kscreen = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/kscreen-5.22.0.tar.xz";
-      sha256 = "17si6l1rimxlyczkkmqgxg9kn5wvkkj85xfjm7vw37r67f6mx02z";
-      name = "kscreen-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/kscreen-5.22.2.1.tar.xz";
+      sha256 = "1nrabgml1wyk9kp5dnn6i4kq55fhm5k62a7n4xky3xj8009fb59k";
+      name = "kscreen-5.22.2.1.tar.xz";
     };
   };
   kscreenlocker = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/kscreenlocker-5.22.0.tar.xz";
-      sha256 = "0xfw1yrv3razj7yin5jk5i7pa9rrfafk63mvwqwx0jxn8yjczslz";
-      name = "kscreenlocker-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/kscreenlocker-5.22.2.1.tar.xz";
+      sha256 = "0il32gs3688xvy27y816p3g0i773s5zgi0lwc43s7j5a64bcjg2f";
+      name = "kscreenlocker-5.22.2.1.tar.xz";
     };
   };
   ksshaskpass = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/ksshaskpass-5.22.0.tar.xz";
-      sha256 = "15zldgdkfqyciw2r94rnj8iq6vyfnrfrxcaz52rpzprk71hmdy31";
-      name = "ksshaskpass-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/ksshaskpass-5.22.2.1.tar.xz";
+      sha256 = "1qymxy84mg956sjlcxl3ql4nk1xvn0pjci8vs83h4spiysj3ilrl";
+      name = "ksshaskpass-5.22.2.1.tar.xz";
     };
   };
   ksystemstats = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/ksystemstats-5.22.0.tar.xz";
-      sha256 = "01whxn1jckc20m9mpkazlx2ncd5swh28hbqlbyvyd0s98qd2ywp0";
-      name = "ksystemstats-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/ksystemstats-5.22.2.1.tar.xz";
+      sha256 = "15zjiiczxp7pv9q4jql5k8mbd8fpsvhjfg84z878l62562i9dwxw";
+      name = "ksystemstats-5.22.2.1.tar.xz";
     };
   };
   kwallet-pam = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/kwallet-pam-5.22.0.tar.xz";
-      sha256 = "0mfn2ib3vx0d7aflyl80xbgci252fyvfk64nhci44lqx5yxh2726";
-      name = "kwallet-pam-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/kwallet-pam-5.22.2.1.tar.xz";
+      sha256 = "0dsgmifbd6jvydpmlhhf58gwajwbp5sw7ih7hinrxd96i70nj20n";
+      name = "kwallet-pam-5.22.2.1.tar.xz";
     };
   };
   kwayland-integration = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/kwayland-integration-5.22.0.tar.xz";
-      sha256 = "0jb9a6nn9yykp2i8hw59jvwrlcrkbzrhgvbi9l4qxcqaa8z56j13";
-      name = "kwayland-integration-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/kwayland-integration-5.22.2.1.tar.xz";
+      sha256 = "1s4i87axlfxvgpwdfjx5cklqvwc2nbbak343gw3bjijv2s5awikk";
+      name = "kwayland-integration-5.22.2.1.tar.xz";
     };
   };
   kwayland-server = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/kwayland-server-5.22.0.tar.xz";
-      sha256 = "150nxf6y4xz0pr9847rgpg84zlfszhmsha178rh50zkzqiqphqc4";
-      name = "kwayland-server-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/kwayland-server-5.22.2.1.tar.xz";
+      sha256 = "1ri5fc8znn2wissyxx6jrkk7d4bryidp7xkn7m5pz2bjjm9bywcd";
+      name = "kwayland-server-5.22.2.1.tar.xz";
     };
   };
   kwin = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/kwin-5.22.0.tar.xz";
-      sha256 = "008frh2kkhn4686pmmzjw8wvlqycx22c8nhccph1wns47piczrjn";
-      name = "kwin-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/kwin-5.22.2.1.tar.xz";
+      sha256 = "0rh1ys4mjjam1gprp54w5acj2hwrm7737mrqxm1kkj0lygn70x68";
+      name = "kwin-5.22.2.1.tar.xz";
     };
   };
   kwrited = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/kwrited-5.22.0.tar.xz";
-      sha256 = "0683k1361jkg12fg1hvnn27rl29906c4vy94hm5kz8n8v1syp7h6";
-      name = "kwrited-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/kwrited-5.22.2.1.tar.xz";
+      sha256 = "07lyi83x2slwgqhgn1llyq49wn4xlcm2wbglr0bsd3nj5n0qsx2j";
+      name = "kwrited-5.22.2.1.tar.xz";
     };
   };
   layer-shell-qt = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/layer-shell-qt-5.22.0.tar.xz";
-      sha256 = "1xyamll4r3mfh2b8m4mj0x5yxy8y8hlzn6rg7wxa8nl82sbz623y";
-      name = "layer-shell-qt-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/layer-shell-qt-5.22.2.1.tar.xz";
+      sha256 = "053f4kssp67f9mh87klkq73f3x7khc0vml6wphvbiv02rviac8cm";
+      name = "layer-shell-qt-5.22.2.1.tar.xz";
     };
   };
   libkscreen = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/libkscreen-5.22.0.tar.xz";
-      sha256 = "1sws54375yfzjp8dx40q5118dzc2rgr3z32h9nkppz0xzwfwlc06";
-      name = "libkscreen-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/libkscreen-5.22.2.1.tar.xz";
+      sha256 = "195s6slxnq91dyvhci22hchqdb4clmzq938hmviz2vfyzcdssarq";
+      name = "libkscreen-5.22.2.1.tar.xz";
     };
   };
   libksysguard = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/libksysguard-5.22.0.tar.xz";
-      sha256 = "1a874rbdvy14i15xyldqqskfkm1x3343winxnqf4lp3xmwx9glx2";
-      name = "libksysguard-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/libksysguard-5.22.2.1.tar.xz";
+      sha256 = "11s95p99jdg0shy3kzzazl1nhss18hvrdagd3pqzdx5cjimcs2gr";
+      name = "libksysguard-5.22.2.1.tar.xz";
     };
   };
   milou = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/milou-5.22.0.tar.xz";
-      sha256 = "1zag6nbvg2ylf4k4k4b4v3094k6891ay2828hy890p8fyrz4cf7f";
-      name = "milou-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/milou-5.22.2.1.tar.xz";
+      sha256 = "13qgalqv0dkjwzgh7i909v9dkzpwgzilzh2p5a537sykdyb2sn2d";
+      name = "milou-5.22.2.1.tar.xz";
     };
   };
   oxygen = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/oxygen-5.22.0.tar.xz";
-      sha256 = "0id7smj7i4m84zzn7mcig8m2239sp56nly1c5056sphfsxnh37hs";
-      name = "oxygen-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/oxygen-5.22.2.1.tar.xz";
+      sha256 = "08sc04sxm8hjv2z7dji5k67p70j9cbw6khznx5s3ivkjwvr7rawx";
+      name = "oxygen-5.22.2.1.tar.xz";
     };
   };
   plasma-browser-integration = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/plasma-browser-integration-5.22.0.tar.xz";
-      sha256 = "1lkg76l5y1dd34r9wkkvi39adhhldgwhdgs8dcw9n9vasfh31i88";
-      name = "plasma-browser-integration-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/plasma-browser-integration-5.22.2.1.tar.xz";
+      sha256 = "0gkw0mcxmc5vghg63n5jppci1dkm2z27cq8knbvjn33rilswg2yj";
+      name = "plasma-browser-integration-5.22.2.1.tar.xz";
     };
   };
   plasma-desktop = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/plasma-desktop-5.22.0.tar.xz";
-      sha256 = "1afqq30vlbdiy4fiqhgf11a4ap6lpf4g309ilnmq8zhm6q09iy7l";
-      name = "plasma-desktop-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/plasma-desktop-5.22.2.1.tar.xz";
+      sha256 = "0j2jkx2alcl4z3kj3hhfwzd0p8pls9xl5slvcwmhwsgdfzbcqmab";
+      name = "plasma-desktop-5.22.2.1.tar.xz";
     };
   };
   plasma-disks = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/plasma-disks-5.22.0.tar.xz";
-      sha256 = "0q7b7y9llk9mbnpnwyac73bddg6s85ha9frd94r2aqkzal61yncb";
-      name = "plasma-disks-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/plasma-disks-5.22.2.1.tar.xz";
+      sha256 = "0i5wadi6s4l5afprgpxb5wv9x5v1cafi2mqx14l4l7k3sa5vxdd0";
+      name = "plasma-disks-5.22.2.1.tar.xz";
     };
   };
   plasma-firewall = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/plasma-firewall-5.22.0.tar.xz";
-      sha256 = "05fnncdnl9qgikj4bscc9k68mmwqgcl4li5wyc4k23hh98cb0byb";
-      name = "plasma-firewall-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/plasma-firewall-5.22.2.1.tar.xz";
+      sha256 = "1svr6q36wcjx0ccihh44akzwm5cvy7294hys28xv5yjdg6x2n8wy";
+      name = "plasma-firewall-5.22.2.1.tar.xz";
     };
   };
   plasma-integration = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/plasma-integration-5.22.0.tar.xz";
-      sha256 = "13ih5riybd1vw4zz1x22dw5hj70sp8cs35v27nlvnb48dcz8gxs8";
-      name = "plasma-integration-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/plasma-integration-5.22.2.1.tar.xz";
+      sha256 = "01hv0qkmn6w0v40maxjglql6w2k4kclm99j4k9bapl9knsg0281z";
+      name = "plasma-integration-5.22.2.1.tar.xz";
     };
   };
   plasma-nano = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/plasma-nano-5.22.0.tar.xz";
-      sha256 = "0srg6fw8rhqg379qdnc63xz4q1v8496snc2bpyca4i7y561hkwir";
-      name = "plasma-nano-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/plasma-nano-5.22.2.1.tar.xz";
+      sha256 = "05cizgh98x13h3z29cvkq4qvy4mq9q0g0rj9asspjki3qm1hibpf";
+      name = "plasma-nano-5.22.2.1.tar.xz";
     };
   };
   plasma-nm = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/plasma-nm-5.22.0.tar.xz";
-      sha256 = "0xd96z37a03x5lxijghngydvs066rkgy3nwvjx1s5jlmsnlz010v";
-      name = "plasma-nm-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/plasma-nm-5.22.2.1.tar.xz";
+      sha256 = "1wsdgzjw5a5h73877xxvj0pk39j62291csj50gjkg39figcj2ixg";
+      name = "plasma-nm-5.22.2.1.tar.xz";
     };
   };
   plasma-pa = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/plasma-pa-5.22.0.tar.xz";
-      sha256 = "0ha7kpny7iwdszai1azm00d6a880w54cdhy8l87n8vrw62i3nvvd";
-      name = "plasma-pa-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/plasma-pa-5.22.2.1.tar.xz";
+      sha256 = "0r6i493633ymkwh09n6gx7avwm5gqlq5qf4zhdavswfcg4h0izhz";
+      name = "plasma-pa-5.22.2.1.tar.xz";
     };
   };
   plasma-phone-components = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/plasma-phone-components-5.22.0.tar.xz";
-      sha256 = "1bz1pgvn72y704wcb993jblgzghrnjkx80pn7dsyhix6l5jw29li";
-      name = "plasma-phone-components-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/plasma-phone-components-5.22.2.1.tar.xz";
+      sha256 = "0qg3h07mzf7lkfrwbxrv4r91971sfbp9w16r8282vza2ynpf325q";
+      name = "plasma-phone-components-5.22.2.1.tar.xz";
     };
   };
   plasma-sdk = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/plasma-sdk-5.22.0.tar.xz";
-      sha256 = "0lkmnzm7zm2vs8a0z955p1sf50zzqqf6z1gkk609rqch00clqdlh";
-      name = "plasma-sdk-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/plasma-sdk-5.22.2.1.tar.xz";
+      sha256 = "0mvfbss9l26l0kim1x4w4zlvzk48hm2fbnwpbr7cqw0iq4jfxhkp";
+      name = "plasma-sdk-5.22.2.1.tar.xz";
     };
   };
   plasma-systemmonitor = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/plasma-systemmonitor-5.22.0.tar.xz";
-      sha256 = "1jkmwg7h64nh9aggmn9lvfc7a89mbs6kjhvxmgjprxal0wpw583g";
-      name = "plasma-systemmonitor-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/plasma-systemmonitor-5.22.2.1.tar.xz";
+      sha256 = "0ndp94605j2mgzib8557ankn63vybh9ilnqh8zsv5k3mzili3vfd";
+      name = "plasma-systemmonitor-5.22.2.1.tar.xz";
     };
   };
   plasma-tests = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/plasma-tests-5.22.0.tar.xz";
-      sha256 = "09mc7zlxypwx6igamjgd3jzn5zxscxqqk3yyrgiv25qji33dklf5";
-      name = "plasma-tests-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/plasma-tests-5.22.2.1.tar.xz";
+      sha256 = "13sjnf1msk5v71a6rnvfib9hplqcw35122kj8pyzl5ihwnl7ln26";
+      name = "plasma-tests-5.22.2.1.tar.xz";
     };
   };
   plasma-thunderbolt = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/plasma-thunderbolt-5.22.0.tar.xz";
-      sha256 = "1y1dp591qpqk4m3agka4qyyjdk8vi3h9pwnkg2cpdlkbcsklg47s";
-      name = "plasma-thunderbolt-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/plasma-thunderbolt-5.22.2.1.tar.xz";
+      sha256 = "1cidp2mrsqawdb0vhj1v0d2r9biwdagccdyln5csgkbmdvcq6iir";
+      name = "plasma-thunderbolt-5.22.2.1.tar.xz";
     };
   };
   plasma-vault = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/plasma-vault-5.22.0.tar.xz";
-      sha256 = "1awn5rhvlvg95bn2kyanyzxclq0ki07h55384y2qxf19bsyblfqz";
-      name = "plasma-vault-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/plasma-vault-5.22.2.1.tar.xz";
+      sha256 = "1f6z38kj3qq3wyv27lj7q6l5hd12h2mwi2i2z9bj6snjgabbxayq";
+      name = "plasma-vault-5.22.2.1.tar.xz";
     };
   };
   plasma-workspace = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/plasma-workspace-5.22.0.tar.xz";
-      sha256 = "0z5ppf5sq7hp6zslwqgaazdga25k9vl0xyilcxcgg1wd40q1mm0y";
-      name = "plasma-workspace-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/plasma-workspace-5.22.2.1.tar.xz";
+      sha256 = "0q23xsh67mym5zmrifvnk5aw677fngjsqidr92rq0d73rc32v01w";
+      name = "plasma-workspace-5.22.2.1.tar.xz";
     };
   };
   plasma-workspace-wallpapers = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/plasma-workspace-wallpapers-5.22.0.tar.xz";
-      sha256 = "056g8924sqqp3zk99xlc00n5gd1fvdg7pqyg5sgzagi9vqw7s18x";
-      name = "plasma-workspace-wallpapers-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/plasma-workspace-wallpapers-5.22.2.1.tar.xz";
+      sha256 = "15h40xhb7s2kr07jggn9gnggsrwnq29gjm45ywz2z01cayg9frcm";
+      name = "plasma-workspace-wallpapers-5.22.2.1.tar.xz";
     };
   };
   plymouth-kcm = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/plymouth-kcm-5.22.0.tar.xz";
-      sha256 = "03nxl6k2s3w4k50dvda09f7wm7ybar7qx0ayhdhfx9f96j2dg1mr";
-      name = "plymouth-kcm-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/plymouth-kcm-5.22.2.1.tar.xz";
+      sha256 = "04y21bp1fcr3sb5p0k7hsrimdy04j118g7p11sddad7dv16a4krd";
+      name = "plymouth-kcm-5.22.2.1.tar.xz";
     };
   };
   polkit-kde-agent = {
-    version = "1-5.22.0";
+    version = "1-5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/polkit-kde-agent-1-5.22.0.tar.xz";
-      sha256 = "0h6jyc6yrbf7jc7vr2a4ly7wa63fyrak8lix2r9bmsz260sg5jl3";
-      name = "polkit-kde-agent-1-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/polkit-kde-agent-1-5.22.2.1.tar.xz";
+      sha256 = "0jpp0xkvh3zv5p4axrpr38laikn2c29afrkglly9xdan7hdw4nfb";
+      name = "polkit-kde-agent-1-5.22.2.1.tar.xz";
     };
   };
   powerdevil = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/powerdevil-5.22.0.tar.xz";
-      sha256 = "1h9vfs0adgharcmb66kr54myshzikp7ahbhdqv05rv6jrahc3and";
-      name = "powerdevil-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/powerdevil-5.22.2.1.tar.xz";
+      sha256 = "15mp2bwn485jazs95iwsd2bcji4ipfn1axm0n9x0l4pmsqzbavwm";
+      name = "powerdevil-5.22.2.1.tar.xz";
     };
   };
   qqc2-breeze-style = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/qqc2-breeze-style-5.22.0.tar.xz";
-      sha256 = "0vq2n0nd3ppmg3z8f0s3xyrlcav5bfahjazjd301v19fakxj74p6";
-      name = "qqc2-breeze-style-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/qqc2-breeze-style-5.22.2.1.tar.xz";
+      sha256 = "10grjvm9gnw4a5c9p104fzzxgrz0n6hx34harnwxvk7a9921ry81";
+      name = "qqc2-breeze-style-5.22.2.1.tar.xz";
     };
   };
   sddm-kcm = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/sddm-kcm-5.22.0.tar.xz";
-      sha256 = "0kcd717byx4791z17sirp88vwzfx4lbar1i2696q6nciv49w3zn1";
-      name = "sddm-kcm-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/sddm-kcm-5.22.2.1.tar.xz";
+      sha256 = "10c96ryzzq5d9crgnawa4pji3w2cfylikr0kx9335xsl6pi16bfz";
+      name = "sddm-kcm-5.22.2.1.tar.xz";
     };
   };
   systemsettings = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/systemsettings-5.22.0.tar.xz";
-      sha256 = "1vyrp6pln3j9vwd4q0wd77d6qsc1rhrl4v3r7qywhzazrkp6k3k6";
-      name = "systemsettings-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/systemsettings-5.22.2.1.tar.xz";
+      sha256 = "1i1jrgbfrc0x16j3jkfmiwp07ap7sy4g83ijij8s3maxc6mbyxj4";
+      name = "systemsettings-5.22.2.1.tar.xz";
     };
   };
   xdg-desktop-portal-kde = {
-    version = "5.22.0";
+    version = "5.22.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.0/xdg-desktop-portal-kde-5.22.0.tar.xz";
-      sha256 = "1j6s8jg7viqlmclz6c7wg428qrwiy0c19h38drrrrbalxxl0z4sv";
-      name = "xdg-desktop-portal-kde-5.22.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.22.2/xdg-desktop-portal-kde-5.22.2.1.tar.xz";
+      sha256 = "065jg40p3xj802bscvhrcv49f849mf1lqp24jip5cicf2jmai5c7";
+      name = "xdg-desktop-portal-kde-5.22.2.1.tar.xz";
     };
   };
 }
