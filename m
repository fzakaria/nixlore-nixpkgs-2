From: =?utf-8?q?Andr=C3=A9_Vitor_de_Lima_Matos?= <andre.vmatos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] plasma5: 5.23.2 -> 5.23.3
Date: Wed, 10 Nov 2021 11:45:50 +0000
Message-ID: <145347.patch.a192536d7c0b@nixpkgs.nixlore.dev>
In-Reply-To: <145347@nixpkgs.nixlore.dev>
References: <145347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145347/commits/a192536d7c0b74bc07d84e79b76057b096717564
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/fetch.sh |   2 +-
 pkgs/desktops/plasma-5/srcs.nix | 428 ++++++++++++++++----------------
 2 files changed, 215 insertions(+), 215 deletions(-)

diff --git a/pkgs/desktops/plasma-5/fetch.sh b/pkgs/desktops/plasma-5/fetch.sh
index d6b54869122c..91031ac618fb 100644
--- a/pkgs/desktops/plasma-5/fetch.sh
+++ b/pkgs/desktops/plasma-5/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/plasma/5.23.2/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/plasma/5.23.3/ -A '*.tar.xz' )
diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
index 9e45140d2b62..70cb748709e9 100644
--- a/pkgs/desktops/plasma-5/srcs.nix
+++ b/pkgs/desktops/plasma-5/srcs.nix
@@ -4,427 +4,427 @@
 
 {
   bluedevil = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/bluedevil-5.23.2.tar.xz";
-      sha256 = "0whg8d95vm6zc4vzdlffyvm5kqhi5b501z3749zx743jx8r125nb";
-      name = "bluedevil-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/bluedevil-5.23.3.tar.xz";
+      sha256 = "1n6h2m4z67vl0mv0hs0g5xff1vcj03w0nhx4hkhy66hly556nq8x";
+      name = "bluedevil-5.23.3.tar.xz";
     };
   };
   breeze = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/breeze-5.23.2.tar.xz";
-      sha256 = "1b2n0wcwfp96k76cmm8llr6cvdxvpb6h17r0r4rnl4ypg36i03sb";
-      name = "breeze-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/breeze-5.23.3.tar.xz";
+      sha256 = "1514y4k52bc71nljihj655d7swk2qvr168i0j2xqcm0w4aiz4jmv";
+      name = "breeze-5.23.3.tar.xz";
     };
   };
   breeze-grub = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/breeze-grub-5.23.2.tar.xz";
-      sha256 = "0zbych6hyfxjc4rl0m9nij6vgyg66s4b51vm5rjd9p0s6zhipzrl";
-      name = "breeze-grub-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/breeze-grub-5.23.3.tar.xz";
+      sha256 = "1nwhjw0nkdg94znh7h80byrq8vpa1f20ph1m4fhlj233nfskw0zy";
+      name = "breeze-grub-5.23.3.tar.xz";
     };
   };
   breeze-gtk = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/breeze-gtk-5.23.2.tar.xz";
-      sha256 = "1ays2z6gmy1yx4ka5fjcmymlvq67p2wjwijciw4ambx1bxz6s5ci";
-      name = "breeze-gtk-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/breeze-gtk-5.23.3.tar.xz";
+      sha256 = "0wq313laj7nlsw3d6p1prq1d4gic5lz2ipklj4dq4vsvsh99ggvn";
+      name = "breeze-gtk-5.23.3.tar.xz";
     };
   };
   breeze-plymouth = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/breeze-plymouth-5.23.2.tar.xz";
-      sha256 = "1lpri3rnfip9a24wrdm5b959l9lqkgk48l5ngisfly3619jz5aml";
-      name = "breeze-plymouth-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/breeze-plymouth-5.23.3.tar.xz";
+      sha256 = "047clfgqcrplwi3158pw1r868yyqlxs7iqqy861wzlsmjz9qzqdl";
+      name = "breeze-plymouth-5.23.3.tar.xz";
     };
   };
   discover = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/discover-5.23.2.tar.xz";
-      sha256 = "0560qrq6c7hd29cjhxvl9qyn4a97vzp5hwgdlbzmrw6kcyjy83cy";
-      name = "discover-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/discover-5.23.3.tar.xz";
+      sha256 = "056wcvk44r11rycnn12xf8r5psxqnm0f6i6z6nc5100sqkhip6p0";
+      name = "discover-5.23.3.tar.xz";
     };
   };
   drkonqi = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/drkonqi-5.23.2.tar.xz";
-      sha256 = "0ilg9x2ipncsbjms2l97dd0vdnay4jpsrbvamvfavdffqvzibd9f";
-      name = "drkonqi-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/drkonqi-5.23.3.tar.xz";
+      sha256 = "14yc6nq3z6jm8siq2r15nzsqxpawk5iqy9ghmmwy9xa4vf18dxy5";
+      name = "drkonqi-5.23.3.tar.xz";
     };
   };
   kactivitymanagerd = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/kactivitymanagerd-5.23.2.tar.xz";
-      sha256 = "1y4bmwwakz9k9rkqslh1n9cnn4jvmrdc0hd760fqsf80z1v7k2dh";
-      name = "kactivitymanagerd-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/kactivitymanagerd-5.23.3.tar.xz";
+      sha256 = "0rizk05v19qqymrjh7vswcp80a4rpyffmq7kg88pv5k11fcjqw5b";
+      name = "kactivitymanagerd-5.23.3.tar.xz";
     };
   };
   kde-cli-tools = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/kde-cli-tools-5.23.2.tar.xz";
-      sha256 = "1zphp97g3mpz86h00d1blkj568dwfdgvl4jqx81v1s6p7dcr1wl7";
-      name = "kde-cli-tools-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/kde-cli-tools-5.23.3.tar.xz";
+      sha256 = "0f8wab6n4klxj4yy4l4k3q3pdqlz9718mbjydnsmn1jgn20shsa0";
+      name = "kde-cli-tools-5.23.3.tar.xz";
     };
   };
-  kdecoration = {
-    version = "5.23.2";
+  kde-gtk-config = {
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/kdecoration-5.23.2.tar.xz";
-      sha256 = "0p36grnjfnl71kqqrkvr18pr72mia81x8rnvnzb3r5abc5kbna6k";
-      name = "kdecoration-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/kde-gtk-config-5.23.3.tar.xz";
+      sha256 = "12w2jv0mi39c2g1w3g3c68m80ailcm98hibk1mg885r36gx9kskb";
+      name = "kde-gtk-config-5.23.3.tar.xz";
     };
   };
-  kde-gtk-config = {
-    version = "5.23.2";
+  kdecoration = {
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/kde-gtk-config-5.23.2.tar.xz";
-      sha256 = "0bwwlqnzdn2w9dsx64hlmy1rgc69549c89lqj0yj858prncb82d6";
-      name = "kde-gtk-config-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/kdecoration-5.23.3.tar.xz";
+      sha256 = "134jmp5l2bvl042a5a1f1d66mqi4g7vrpmrn3gi7ysi34w1ylfc8";
+      name = "kdecoration-5.23.3.tar.xz";
     };
   };
   kdeplasma-addons = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/kdeplasma-addons-5.23.2.tar.xz";
-      sha256 = "0jqbhkmq2w2q6my1vhw07j6lqxmcpb5cn5vaz7pl4ax8rqiy5i76";
-      name = "kdeplasma-addons-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/kdeplasma-addons-5.23.3.tar.xz";
+      sha256 = "139wzfj21k32m36014sas3ad5qdc0df4131ckj1shlz882w4l3dw";
+      name = "kdeplasma-addons-5.23.3.tar.xz";
     };
   };
   kgamma5 = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/kgamma5-5.23.2.tar.xz";
-      sha256 = "168pc6rnxbmwrkpsghfaqjvza0m3cnvzcvlr860lkp91vqqq32b6";
-      name = "kgamma5-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/kgamma5-5.23.3.tar.xz";
+      sha256 = "06wzcpsjqy5pw3s6qg32l6qg9jf61bbpjwh802182balfq2jl0y5";
+      name = "kgamma5-5.23.3.tar.xz";
     };
   };
   khotkeys = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/khotkeys-5.23.2.tar.xz";
-      sha256 = "1pd2p46cc955z1s34jccqw81ps07nl4q4s4qzra0i831j7xsa9ib";
-      name = "khotkeys-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/khotkeys-5.23.3.tar.xz";
+      sha256 = "1ccjlr3q1lsmmdmh30wbrdaardvhivdzm9vrd46d301rdz6gyv86";
+      name = "khotkeys-5.23.3.tar.xz";
     };
   };
   kinfocenter = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/kinfocenter-5.23.2.tar.xz";
-      sha256 = "0bgdgd0n68fb5kaqdqyng9fvf3mjparrnjdp246i68kkclci5nym";
-      name = "kinfocenter-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/kinfocenter-5.23.3.tar.xz";
+      sha256 = "09yz5grzwzgs1cg39j18zy7af8azy2lbg4bkkmh7wayv8pngj4gv";
+      name = "kinfocenter-5.23.3.tar.xz";
     };
   };
   kmenuedit = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/kmenuedit-5.23.2.tar.xz";
-      sha256 = "1jr25zdplndjhw8qb6c2xf255v73c85pcy7ps7x80g0y34pz2h1x";
-      name = "kmenuedit-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/kmenuedit-5.23.3.tar.xz";
+      sha256 = "006kkg7jzwp4icik1hv95wcpw5sb1l1s94wnljvxdfdjkgzjxq55";
+      name = "kmenuedit-5.23.3.tar.xz";
     };
   };
   kscreen = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/kscreen-5.23.2.tar.xz";
-      sha256 = "1wc0ydyi5vbm3mpjqrkcxjz22gsz2xzw3xw48161z9aikfhhn44v";
-      name = "kscreen-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/kscreen-5.23.3.tar.xz";
+      sha256 = "1x4qlycb1dxw36s3zyyrjfmfvwvwk8f8r0jls6hq8gqkl810abhw";
+      name = "kscreen-5.23.3.tar.xz";
     };
   };
   kscreenlocker = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/kscreenlocker-5.23.2.tar.xz";
-      sha256 = "1yfqj5g7zvayah53pz0bgmmz8q8hd2rmk5ndzacfl7qrz3dxq2g6";
-      name = "kscreenlocker-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/kscreenlocker-5.23.3.tar.xz";
+      sha256 = "0wjcrikx3q533qz9wi0z3jm4k0lc09w2xsxr4iw1hh3afsd6jr34";
+      name = "kscreenlocker-5.23.3.tar.xz";
     };
   };
   ksshaskpass = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/ksshaskpass-5.23.2.tar.xz";
-      sha256 = "1icb5z7hnyrhh29krp5pgxm214w4lkq4k29laa8a1jryp3igqm1l";
-      name = "ksshaskpass-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/ksshaskpass-5.23.3.tar.xz";
+      sha256 = "0dcych5zcv8fqmy1lhwpbfzj75ihs648d8ppfr0nj15mm2pgnvhx";
+      name = "ksshaskpass-5.23.3.tar.xz";
     };
   };
   ksystemstats = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/ksystemstats-5.23.2.tar.xz";
-      sha256 = "0m1ijvqr5b09b4hmr81hi5wvf8d79vg36hkmq9r2digr76pf1ni4";
-      name = "ksystemstats-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/ksystemstats-5.23.3.tar.xz";
+      sha256 = "13jic16480rxhdwz0z49di19sxdi7rgvg61lg5i00w9mm6mbph3l";
+      name = "ksystemstats-5.23.3.tar.xz";
     };
   };
   kwallet-pam = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/kwallet-pam-5.23.2.tar.xz";
-      sha256 = "105dpcb6zskqkbnhd5sl4igb0r87dza383m0qqffqfriwvjf9v6z";
-      name = "kwallet-pam-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/kwallet-pam-5.23.3.tar.xz";
+      sha256 = "0axxk7szp5kn5hhlxh2mjzbwzaj4g1yn40ymgb6dga10h1nfdkd8";
+      name = "kwallet-pam-5.23.3.tar.xz";
     };
   };
   kwayland-integration = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/kwayland-integration-5.23.2.tar.xz";
-      sha256 = "0fchl5bjyn9vkj2rzqhlg3jzi2gp993l3c6skviyfqkvp3fq91bl";
-      name = "kwayland-integration-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/kwayland-integration-5.23.3.tar.xz";
+      sha256 = "01gm3xbaih22v33bd9142xnrli13yxmib42pj8rnczhczrpnc3z3";
+      name = "kwayland-integration-5.23.3.tar.xz";
     };
   };
   kwayland-server = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/kwayland-server-5.23.2.tar.xz";
-      sha256 = "03cc0hm99gyr07kbk6vkqxs3nngsnl51smbpwg5rb3lycij38f1j";
-      name = "kwayland-server-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/kwayland-server-5.23.3.tar.xz";
+      sha256 = "1hjh278iaz3ydf9bqy2fmm4hsvc60hrqw4hlc3ddcadp28dhg3gx";
+      name = "kwayland-server-5.23.3.tar.xz";
     };
   };
   kwin = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/kwin-5.23.2.tar.xz";
-      sha256 = "1fpq3r93lk0wmzckd8jkw4fcdggl75mjyj59j9ivijnb8an7vfpz";
-      name = "kwin-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/kwin-5.23.3.tar.xz";
+      sha256 = "04w8vnz3rzd9g1j1f4fbgyxjvxqrhasx6f2vqkrrh4cd56ndmcbz";
+      name = "kwin-5.23.3.tar.xz";
     };
   };
   kwrited = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/kwrited-5.23.2.tar.xz";
-      sha256 = "1czaq3gzyb5v153626rxb54512nkhlpsypf4aghdr9c32n12vgd4";
-      name = "kwrited-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/kwrited-5.23.3.tar.xz";
+      sha256 = "0156syandkq0s76xrrcz6nkxa6jgpf1a6nbkdw0a8biyxs5md644";
+      name = "kwrited-5.23.3.tar.xz";
     };
   };
   layer-shell-qt = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/layer-shell-qt-5.23.2.tar.xz";
-      sha256 = "0pw9k1g7g5fjq6hkmri546pph1rycyay97gvw8ngzx67v0n9phlg";
-      name = "layer-shell-qt-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/layer-shell-qt-5.23.3.tar.xz";
+      sha256 = "15y7p0a59779aqxnsryqirsxslbvbig733i5s3n5jmg98y40712a";
+      name = "layer-shell-qt-5.23.3.tar.xz";
     };
   };
   libkscreen = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/libkscreen-5.23.2.tar.xz";
-      sha256 = "1shlw9wa01ilfhh57i6752mm62qjhj0w0q5qz6kvga3gmzmwp6sf";
-      name = "libkscreen-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/libkscreen-5.23.3.tar.xz";
+      sha256 = "0kazvsahnk7ngld12lp1c07c34x9kal03fy8g7w9bgdha3j7xmdq";
+      name = "libkscreen-5.23.3.tar.xz";
     };
   };
   libksysguard = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/libksysguard-5.23.2.tar.xz";
-      sha256 = "1knbik3r2bv11vzc17k9971bgrd7dsk9d7j4s5323schymmbzypq";
-      name = "libksysguard-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/libksysguard-5.23.3.tar.xz";
+      sha256 = "0ma4b0w08j0f46ivh9grci7wfh4z5j8nml83kcvnain1nwzprha0";
+      name = "libksysguard-5.23.3.tar.xz";
     };
   };
   milou = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/milou-5.23.2.tar.xz";
-      sha256 = "0nshc6bbbjyrs2sah1q0y5msrdhhrzz24fbgqvh871csb9lh3idz";
-      name = "milou-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/milou-5.23.3.tar.xz";
+      sha256 = "0myvm9bkq189cfla7yqiwmbb5z2cm90rq5ll655n2c7zk3lqnn0d";
+      name = "milou-5.23.3.tar.xz";
     };
   };
   oxygen = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/oxygen-5.23.2.tar.xz";
-      sha256 = "1k2bibgwdzwad87xyr31231b5jfk2m2x348layz41f3zl33mj1cp";
-      name = "oxygen-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/oxygen-5.23.3.tar.xz";
+      sha256 = "0r79xadvg7l4nsziy78wydhn4f0223fjc2xd60zih1dwmgapgf0z";
+      name = "oxygen-5.23.3.tar.xz";
     };
   };
   plasma-browser-integration = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/plasma-browser-integration-5.23.2.tar.xz";
-      sha256 = "08zf8qjcq538fg7zpw73qdcvp4a88vxvvm297y7gch37h9nrbmgg";
-      name = "plasma-browser-integration-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/plasma-browser-integration-5.23.3.tar.xz";
+      sha256 = "0r3sq6w73qn246nddf4f8lbym8k4wp2ycfr2laz888b5cjf9df97";
+      name = "plasma-browser-integration-5.23.3.tar.xz";
     };
   };
   plasma-desktop = {
-    version = "5.23.2.1";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/plasma-desktop-5.23.2.1.tar.xz";
-      sha256 = "0d2r6bxj04078acdlv6dzvy4jamcj1d49bafa4430hcqrxjy8scg";
-      name = "plasma-desktop-5.23.2.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/plasma-desktop-5.23.3.tar.xz";
+      sha256 = "01259pqncx3gcpanrmhal51dn4y8xcrs16pl5bjnasdn9r8mlhs3";
+      name = "plasma-desktop-5.23.3.tar.xz";
     };
   };
   plasma-disks = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/plasma-disks-5.23.2.tar.xz";
-      sha256 = "0phv135v4jav17nb2f7cwvmcxk6sqr582jvw1y34vfphjgg8z3kw";
-      name = "plasma-disks-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/plasma-disks-5.23.3.tar.xz";
+      sha256 = "1qwxhasmycn6ah2pv46z8vvls85lfwxm4z61q13l63a50489a05b";
+      name = "plasma-disks-5.23.3.tar.xz";
     };
   };
   plasma-firewall = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/plasma-firewall-5.23.2.tar.xz";
-      sha256 = "1h0zjzx7anhsbpx64q6pg3nh3w329nap3d1sqz5jg2iishql8jnz";
-      name = "plasma-firewall-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/plasma-firewall-5.23.3.tar.xz";
+      sha256 = "0kqb7sxysh6gq143rmmznv95mx4275bp1xfrlys518yn97clnwqq";
+      name = "plasma-firewall-5.23.3.tar.xz";
     };
   };
   plasma-integration = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/plasma-integration-5.23.2.tar.xz";
-      sha256 = "116hnkfwh4q1ssmayqjx1slam3fmhmdqwd89bc5rzhw0amf1vvy8";
-      name = "plasma-integration-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/plasma-integration-5.23.3.tar.xz";
+      sha256 = "0q53b43yl5s1pvlqpmic2x8q5inawk66n8wng7rzgcfv9d3imhrn";
+      name = "plasma-integration-5.23.3.tar.xz";
     };
   };
   plasma-nano = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/plasma-nano-5.23.2.tar.xz";
-      sha256 = "110d5qwlfg6jngxf19kqgzj0j8izqyqid0pvd10dwahp7sbsrq3q";
-      name = "plasma-nano-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/plasma-nano-5.23.3.tar.xz";
+      sha256 = "0ijygajn78c97s8ys8m2zn52zx45kxhk857hppkxp4jqpd5psf34";
+      name = "plasma-nano-5.23.3.tar.xz";
     };
   };
   plasma-nm = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/plasma-nm-5.23.2.tar.xz";
-      sha256 = "0pphzdm5ccl045jvzp83lrcscrhrng12a7sl3mjqa1ghzfbyg2x0";
-      name = "plasma-nm-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/plasma-nm-5.23.3.tar.xz";
+      sha256 = "157almdi3br1qdfr0lwfdwc60fbizkwmpw3j2czk2sdsvm58rhgf";
+      name = "plasma-nm-5.23.3.tar.xz";
     };
   };
   plasma-pa = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/plasma-pa-5.23.2.tar.xz";
-      sha256 = "05f3hfvp387l968w1h8mwydzvm4kdvyyz1zvphpws8x2izwgjksn";
-      name = "plasma-pa-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/plasma-pa-5.23.3.tar.xz";
+      sha256 = "0md3vb2iffn4qdnj4msyn6j3hvidnsxzp2dfsnb3n0yp29niwxqk";
+      name = "plasma-pa-5.23.3.tar.xz";
     };
   };
   plasma-phone-components = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/plasma-phone-components-5.23.2.tar.xz";
-      sha256 = "1rfkxs3v37768fw51wm850smj75c3bcyl3xxl256kqm9rcb4n1gk";
-      name = "plasma-phone-components-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/plasma-phone-components-5.23.3.tar.xz";
+      sha256 = "1w8yqczr0933vhca5id32vg1k2np6n6hkh58n4x3z3xpdxpb5d4c";
+      name = "plasma-phone-components-5.23.3.tar.xz";
     };
   };
   plasma-sdk = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/plasma-sdk-5.23.2.tar.xz";
-      sha256 = "043qpvx6kwzpm80cqvr40y5dhw45ivb5qzc902jfc1288l3qgh1s";
-      name = "plasma-sdk-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/plasma-sdk-5.23.3.tar.xz";
+      sha256 = "0fb9g6vhsaxd6h6889jyhnxp86g7rwkmyiafq72hx6ikv69wyvbi";
+      name = "plasma-sdk-5.23.3.tar.xz";
     };
   };
   plasma-systemmonitor = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/plasma-systemmonitor-5.23.2.tar.xz";
-      sha256 = "0nsva84h46kx7hyv3qz2jmqgiw9mdglyxlhz3x1ywl0m4g91mgq7";
-      name = "plasma-systemmonitor-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/plasma-systemmonitor-5.23.3.tar.xz";
+      sha256 = "1jlgfrkdw785x9bib2hzxjyd70b9aqgcp1w6lk75bhgkrz85kz8p";
+      name = "plasma-systemmonitor-5.23.3.tar.xz";
     };
   };
   plasma-tests = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/plasma-tests-5.23.2.tar.xz";
-      sha256 = "0b8mb39vgxlrrsllyq8x83ny4i302w0hs9dgbjg909fmwddlz3k3";
-      name = "plasma-tests-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/plasma-tests-5.23.3.tar.xz";
+      sha256 = "1fgl09c0ir8w128z4l0bggszjsvsqncb42k44vn6i6d0qdisxdgh";
+      name = "plasma-tests-5.23.3.tar.xz";
     };
   };
   plasma-thunderbolt = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/plasma-thunderbolt-5.23.2.tar.xz";
-      sha256 = "13h5ai0bq3nafsaa2bmgdsy10ychlqm8rnvfqypkx9y52jy9jcwc";
-      name = "plasma-thunderbolt-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/plasma-thunderbolt-5.23.3.tar.xz";
+      sha256 = "0vzdzsl6isg24j0830lg7is47kpmpvsni7gf4vri2l8a6fy7ibav";
+      name = "plasma-thunderbolt-5.23.3.tar.xz";
     };
   };
   plasma-vault = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/plasma-vault-5.23.2.tar.xz";
-      sha256 = "0d9iynky3fxsd6lr7db51aynjz7yz51n21brgwghld4dyfyh0hsf";
-      name = "plasma-vault-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/plasma-vault-5.23.3.tar.xz";
+      sha256 = "061zq00mz1aamam4pc4kbbzdx4mi07iiach6w52n0c9d1bz16ym2";
+      name = "plasma-vault-5.23.3.tar.xz";
     };
   };
   plasma-workspace = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/plasma-workspace-5.23.2.tar.xz";
-      sha256 = "0wivjcl5s6llsq8vhi2qiw6gj0a6vppaqvmd1qihpsxgrb763lnv";
-      name = "plasma-workspace-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/plasma-workspace-5.23.3.tar.xz";
+      sha256 = "0mz2aanm46s88lwm1s2nwm8yfanj78rnx1y14ppzm4dx0lrjx046";
+      name = "plasma-workspace-5.23.3.tar.xz";
     };
   };
   plasma-workspace-wallpapers = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/plasma-workspace-wallpapers-5.23.2.tar.xz";
-      sha256 = "00aam10k8zmlzw0v9jv5k0gwcjizrvpcyd3nx8m3zyiv6b2jw1g9";
-      name = "plasma-workspace-wallpapers-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/plasma-workspace-wallpapers-5.23.3.tar.xz";
+      sha256 = "1kz4xqzgwnhp1wmqmgadn0jjc9033i2bm8hiycqkahhj603k552s";
+      name = "plasma-workspace-wallpapers-5.23.3.tar.xz";
     };
   };
   plymouth-kcm = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/plymouth-kcm-5.23.2.tar.xz";
-      sha256 = "1qgg2d5lrnv5g42ikjnyby3lkxm6iaa1kxw13sdzyv5s6234q7qp";
-      name = "plymouth-kcm-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/plymouth-kcm-5.23.3.tar.xz";
+      sha256 = "1fa26h19g4f2fhpisp1jsl1niis50fbkdss7j1nqg44jih0g0qyf";
+      name = "plymouth-kcm-5.23.3.tar.xz";
     };
   };
   polkit-kde-agent = {
-    version = "1-5.23.2";
+    version = "1-5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/polkit-kde-agent-1-5.23.2.tar.xz";
-      sha256 = "1fldyflcpwhjym9z3rsi90mfjan15w28gwd1s53kiy2fzvmvj0a0";
-      name = "polkit-kde-agent-1-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/polkit-kde-agent-1-5.23.3.tar.xz";
+      sha256 = "1r5sqxzj5r9xqn3iwsfj06f1w69q41j4wq2z11kndnjad0pwrf3r";
+      name = "polkit-kde-agent-1-5.23.3.tar.xz";
     };
   };
   powerdevil = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/powerdevil-5.23.2.tar.xz";
-      sha256 = "0f6nhla8gsxil4i0f6np9vjs7f4hgikfw0m6zwp67qqlh9n83mxi";
-      name = "powerdevil-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/powerdevil-5.23.3.tar.xz";
+      sha256 = "0hcb22dy4hslzrk3md6amzm51hlmv08747f34x5drdl10cg98mzb";
+      name = "powerdevil-5.23.3.tar.xz";
     };
   };
   qqc2-breeze-style = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/qqc2-breeze-style-5.23.2.tar.xz";
-      sha256 = "09bpvydpinqhc5vrx92fzw9ga6xynpvzxhwrq95dwdp3801kwkgy";
-      name = "qqc2-breeze-style-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/qqc2-breeze-style-5.23.3.tar.xz";
+      sha256 = "0716mw6dgpzwkaiinp8vphvxj3vrb95v7zckh4pgdky8ahxv655l";
+      name = "qqc2-breeze-style-5.23.3.tar.xz";
     };
   };
   sddm-kcm = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/sddm-kcm-5.23.2.tar.xz";
-      sha256 = "0xq9qyy56vhrwa0m4yvhp0all8m13jzhyhflc2y0d82cb4sn10yh";
-      name = "sddm-kcm-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/sddm-kcm-5.23.3.tar.xz";
+      sha256 = "0sb9sjdbhafjcx2nf2ffzjh14gyambj1w32gjz29fl15xjbmvqnr";
+      name = "sddm-kcm-5.23.3.tar.xz";
     };
   };
   systemsettings = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/systemsettings-5.23.2.tar.xz";
-      sha256 = "0vr22bj0nwp55qximbdn47y4208nhybqiz8pc6fqr2hdg9582s8i";
-      name = "systemsettings-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/systemsettings-5.23.3.tar.xz";
+      sha256 = "0i8vc1y95jd3g5vcgzixd73mn1r9s2jg9ix5nwfq4i5ihi0a0ph1";
+      name = "systemsettings-5.23.3.tar.xz";
     };
   };
   xdg-desktop-portal-kde = {
-    version = "5.23.2";
+    version = "5.23.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.23.2/xdg-desktop-portal-kde-5.23.2.tar.xz";
-      sha256 = "0ji02bscvdjcifibrjx5mk1ga91892hj3f6jcyiycd2xj4sqbcnf";
-      name = "xdg-desktop-portal-kde-5.23.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.3/xdg-desktop-portal-kde-5.23.3.tar.xz";
+      sha256 = "1aajlgccl1z9m49a016ixr2hiy231wyx6xnmpbvjx9h1b52b3rpz";
+      name = "xdg-desktop-portal-kde-5.23.3.tar.xz";
     };
   };
 }
