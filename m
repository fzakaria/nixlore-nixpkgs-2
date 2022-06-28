From: =?utf-8?q?Andr=C3=A9_Vitor_de_Lima_Matos?= <andre.vmatos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde/plasma: 5.25.1 -> 5.25.2
Date: Tue, 28 Jun 2022 16:20:38 +0000
Message-ID: <179458.patch.6f06c56f90a8@nixpkgs.nixlore.dev>
In-Reply-To: <179458@nixpkgs.nixlore.dev>
References: <179458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179458/commits/6f06c56f90a895619a4a90daa158d81bed42e816
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/fetch.sh |   2 +-
 pkgs/desktops/plasma-5/srcs.nix | 424 ++++++++++++++++----------------
 2 files changed, 213 insertions(+), 213 deletions(-)

diff --git a/pkgs/desktops/plasma-5/fetch.sh b/pkgs/desktops/plasma-5/fetch.sh
index f58b02da6fb9..2b8bcdd6ef1f 100644
--- a/pkgs/desktops/plasma-5/fetch.sh
+++ b/pkgs/desktops/plasma-5/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/plasma/5.25.1/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/plasma/5.25.2/ -A '*.tar.xz' )
diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
index 73298c78399e..b2c8f4090938 100644
--- a/pkgs/desktops/plasma-5/srcs.nix
+++ b/pkgs/desktops/plasma-5/srcs.nix
@@ -4,427 +4,427 @@
 
 {
   bluedevil = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/bluedevil-5.25.1.tar.xz";
-      sha256 = "1fdbxz2lk43svp6f0srjhpfhipfimf0nqjnvv62bqzpasv74p13g";
-      name = "bluedevil-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/bluedevil-5.25.2.tar.xz";
+      sha256 = "0sx8qbmig787jmfixmv6ajawv6j846gcbj67szkfw4r4yqpsagr1";
+      name = "bluedevil-5.25.2.tar.xz";
     };
   };
   breeze = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/breeze-5.25.1.tar.xz";
-      sha256 = "13qwxvbdmf3qx7nfarr33q22rn43xsby7l8bjjfn6862l7pqhash";
-      name = "breeze-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/breeze-5.25.2.tar.xz";
+      sha256 = "198vzmhljbwrzn48x7g8caj2qwj3q82n6xlj50lpvxcmc0cv740w";
+      name = "breeze-5.25.2.tar.xz";
     };
   };
   breeze-grub = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/breeze-grub-5.25.1.tar.xz";
-      sha256 = "11ic3cjfvgs2jkwbkzr2xd568ym7x2l99w488qhdhw9fzkk56rrh";
-      name = "breeze-grub-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/breeze-grub-5.25.2.tar.xz";
+      sha256 = "1fnqfmjzlhw1lizax0225qypdm7k4zpxc90s57f2n2173qgi3qfc";
+      name = "breeze-grub-5.25.2.tar.xz";
     };
   };
   breeze-gtk = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/breeze-gtk-5.25.1.tar.xz";
-      sha256 = "0lzh7lrqiw537phfkz6bvqfbyqc4h4rb5bkxcb4s1ryynamy36yh";
-      name = "breeze-gtk-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/breeze-gtk-5.25.2.tar.xz";
+      sha256 = "0vzl0nf39ky3f4jdsmm7hz9kj6yacjjx5mawgzv417zaa6khg8id";
+      name = "breeze-gtk-5.25.2.tar.xz";
     };
   };
   breeze-plymouth = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/breeze-plymouth-5.25.1.tar.xz";
-      sha256 = "0xprjl0bszs2dmn27pvklwxx5qbcsdmrr256jlvljvq5hs5vd9ly";
-      name = "breeze-plymouth-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/breeze-plymouth-5.25.2.tar.xz";
+      sha256 = "026np3kkh6sd0rji7bl2x84za0bpgsljl2dmb3lhwydn93vpv9n1";
+      name = "breeze-plymouth-5.25.2.tar.xz";
     };
   };
   discover = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/discover-5.25.1.tar.xz";
-      sha256 = "1cpmi4qfxlprvj5qamjkxj4lq8038fv1fyldsfhnyi9s4zw6ww9s";
-      name = "discover-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/discover-5.25.2.tar.xz";
+      sha256 = "1cgalkajbpnpn6vzr84sqkvfdvsanx5l9pxhdkrd94s27gbr9l8c";
+      name = "discover-5.25.2.tar.xz";
     };
   };
   drkonqi = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/drkonqi-5.25.1.tar.xz";
-      sha256 = "147azxas0idb0ymcwg15davb5p84czysmsfxmcbrcqlxjkby3dy0";
-      name = "drkonqi-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/drkonqi-5.25.2.tar.xz";
+      sha256 = "1a9y88vkq6qiaiabwy1a13cycj4n79ikn4zdk10zrkgqlnvbyq3y";
+      name = "drkonqi-5.25.2.tar.xz";
     };
   };
   kactivitymanagerd = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/kactivitymanagerd-5.25.1.tar.xz";
-      sha256 = "1jjby09p8hak52syjzaf4wz9hyjz8rylz4jzranrkk3n85znqwk0";
-      name = "kactivitymanagerd-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/kactivitymanagerd-5.25.2.tar.xz";
+      sha256 = "06arr36kapjq0gbvk7wnwdgzn8bj64h2cpcrhvzjwmgh4azsz2ww";
+      name = "kactivitymanagerd-5.25.2.tar.xz";
     };
   };
   kde-cli-tools = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/kde-cli-tools-5.25.1.tar.xz";
-      sha256 = "03v7ws48ywjkaqj87zcw7d0dfi36abpz9bnv9s9qp2y4mnk9x198";
-      name = "kde-cli-tools-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/kde-cli-tools-5.25.2.tar.xz";
+      sha256 = "1s6v8xnx1d51lax02fkrx191jxiw6mbsixiw4hvh91viwdckmwr3";
+      name = "kde-cli-tools-5.25.2.tar.xz";
     };
   };
   kde-gtk-config = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/kde-gtk-config-5.25.1.tar.xz";
-      sha256 = "17sqznjz5sn3xih6l83sx62p0s2sk3p1svqg297x3jq67a9299yj";
-      name = "kde-gtk-config-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/kde-gtk-config-5.25.2.tar.xz";
+      sha256 = "1v5j2jy90mi309v43fgn3fadk0gapzvn48zizns6avc9v6h9kgvq";
+      name = "kde-gtk-config-5.25.2.tar.xz";
     };
   };
   kdecoration = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/kdecoration-5.25.1.tar.xz";
-      sha256 = "15gik2c0370f2rmd7jv3pbxbsjng25g6cwzamq3xaa3gqh6l2b33";
-      name = "kdecoration-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/kdecoration-5.25.2.tar.xz";
+      sha256 = "1ynghykyv0h4g3micdc3qf8xxy3vxrdd01gy31jskisksgjkyvw7";
+      name = "kdecoration-5.25.2.tar.xz";
     };
   };
   kdeplasma-addons = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/kdeplasma-addons-5.25.1.tar.xz";
-      sha256 = "14p69kpyaszir8y4zxnyhxmall291rwcy770w4d0mlc04difki8d";
-      name = "kdeplasma-addons-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/kdeplasma-addons-5.25.2.tar.xz";
+      sha256 = "04n00s6z2cvwax1i8vs1f3by72qzpicsyw3c366kxnaiz3lklqzk";
+      name = "kdeplasma-addons-5.25.2.tar.xz";
     };
   };
   kgamma5 = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/kgamma5-5.25.1.tar.xz";
-      sha256 = "1pc8abx3j91iqb93rsc13bq8sr610zxa91dhy8hr301fmvv9dbg2";
-      name = "kgamma5-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/kgamma5-5.25.2.tar.xz";
+      sha256 = "0z784j2lyrwl0rlxivgcb91rcpziqnvvfhxzdjk8mkc7j9cxznkx";
+      name = "kgamma5-5.25.2.tar.xz";
     };
   };
   khotkeys = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/khotkeys-5.25.1.tar.xz";
-      sha256 = "14i9bdqjf5myacybsplsais70x3rnjnfj9807xxgwnqy5dqbz8hg";
-      name = "khotkeys-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/khotkeys-5.25.2.tar.xz";
+      sha256 = "1yr0zydpsl26gmn4n72lql9n4fxrfbzi405srd2694yaxl5xyzl1";
+      name = "khotkeys-5.25.2.tar.xz";
     };
   };
   kinfocenter = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/kinfocenter-5.25.1.tar.xz";
-      sha256 = "0pyirq0zz8y1pvznw5idjsxwslp0bchfjp72l855z5bwfwh7dmfq";
-      name = "kinfocenter-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/kinfocenter-5.25.2.tar.xz";
+      sha256 = "004sgb89h0024bliha0bzfzx82d0qi62zicnq68jqngbj5hkmaqm";
+      name = "kinfocenter-5.25.2.tar.xz";
     };
   };
   kmenuedit = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/kmenuedit-5.25.1.tar.xz";
-      sha256 = "0v7k9dcawylgdbjklmjn4mv10z6cm6hhp3za9ni88wlgb2vh9mmk";
-      name = "kmenuedit-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/kmenuedit-5.25.2.tar.xz";
+      sha256 = "0d9ldili1zjv4ri1b779zl0kyfxl818n3r7j8cqd3jyfrmh45jgi";
+      name = "kmenuedit-5.25.2.tar.xz";
     };
   };
   kscreen = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/kscreen-5.25.1.tar.xz";
-      sha256 = "1dflaaba001wk5r9n523b1mxib7pd0x5b6dnhis62zn9v5apqhaa";
-      name = "kscreen-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/kscreen-5.25.2.tar.xz";
+      sha256 = "0llassqfn24vkc88pagd0haqdlblg5ha09rw5q4cc6irvqwrvaxa";
+      name = "kscreen-5.25.2.tar.xz";
     };
   };
   kscreenlocker = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/kscreenlocker-5.25.1.tar.xz";
-      sha256 = "1bhl8a1jhzr2iycq6fzkj1sb4bybyqlnxs8rnfw0s4mmcs17lmm7";
-      name = "kscreenlocker-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/kscreenlocker-5.25.2.tar.xz";
+      sha256 = "15zkmxwcv9cdaczxvjpipngv77dqhn0s26678831axfjzh7v89iy";
+      name = "kscreenlocker-5.25.2.tar.xz";
     };
   };
   ksshaskpass = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/ksshaskpass-5.25.1.tar.xz";
-      sha256 = "1mxmjiprcckqn4sgqyj9nk32prvgymscmpv0kfkcsg60phqyz91m";
-      name = "ksshaskpass-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/ksshaskpass-5.25.2.tar.xz";
+      sha256 = "1zwhrzclbg3mxdwif13f9avv01kykwi8b3j9qk4ycfrwdvwidnd6";
+      name = "ksshaskpass-5.25.2.tar.xz";
     };
   };
   ksystemstats = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/ksystemstats-5.25.1.tar.xz";
-      sha256 = "0cp6hsy24g2yhijiyavx5av5djdrypvwrcpzswp8mr86p6b1ii8n";
-      name = "ksystemstats-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/ksystemstats-5.25.2.tar.xz";
+      sha256 = "1i6sg5j97w4nl508yl80v2rnr9zmb5f6ymvjvvkfbigp62yz8gcf";
+      name = "ksystemstats-5.25.2.tar.xz";
     };
   };
   kwallet-pam = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/kwallet-pam-5.25.1.tar.xz";
-      sha256 = "1n9bnlsm4l051hp73hsp9wa14q77pplr855w3j620qz0az2zxwwx";
-      name = "kwallet-pam-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/kwallet-pam-5.25.2.tar.xz";
+      sha256 = "0pffi0jkfib01aqqif5401avkljxsi468wg5nva1fg3h8w9i7xqd";
+      name = "kwallet-pam-5.25.2.tar.xz";
     };
   };
   kwayland-integration = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/kwayland-integration-5.25.1.tar.xz";
-      sha256 = "1r80rj7f8xskiwp7lfzxp92q39gm2y6xy3ip4hv0sgjr2014fb21";
-      name = "kwayland-integration-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/kwayland-integration-5.25.2.tar.xz";
+      sha256 = "1praxpzsbwb7b1p6rsnrmv9wdn5p0j28vch6ydj2qc25f8h7nvfj";
+      name = "kwayland-integration-5.25.2.tar.xz";
     };
   };
   kwin = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/kwin-5.25.1.tar.xz";
-      sha256 = "1srwdx1pw8kjcdmj531f43789fqsa0wj1kkhp0g42wbwj0y9af8x";
-      name = "kwin-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/kwin-5.25.2.tar.xz";
+      sha256 = "1mskwppqv3ismlg4r8fmlrya455mds8ng36lma4acj13vsh1wx2l";
+      name = "kwin-5.25.2.tar.xz";
     };
   };
   kwrited = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/kwrited-5.25.1.tar.xz";
-      sha256 = "0gpql9kzwvv0n2ccq6jwwf9agd1abxc8q45plj48sv09b31bxvhz";
-      name = "kwrited-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/kwrited-5.25.2.tar.xz";
+      sha256 = "02c24ywwrzyz5k54ywh32lx2yrjd0xydn1f20h9h6cx16fmlwdq3";
+      name = "kwrited-5.25.2.tar.xz";
     };
   };
   layer-shell-qt = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/layer-shell-qt-5.25.1.tar.xz";
-      sha256 = "0lh1dy1z08k6c40xdxcbmpdzzm18dq98gb14q6b6snh1jcrvg95c";
-      name = "layer-shell-qt-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/layer-shell-qt-5.25.2.tar.xz";
+      sha256 = "14xk9hjxm267dfb8dxgwdjmws95nqc9ygr51mdzsyxqwis9v1i4m";
+      name = "layer-shell-qt-5.25.2.tar.xz";
     };
   };
   libkscreen = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/libkscreen-5.25.1.tar.xz";
-      sha256 = "1zbdbacmbnczskk8cpr99ph9cn28izvr25x5v5l455dk077qf25g";
-      name = "libkscreen-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/libkscreen-5.25.2.tar.xz";
+      sha256 = "0jy2p87jj39c75jmj95jqpilphwhzqf7m1qljhbrjgr2w1adnz9p";
+      name = "libkscreen-5.25.2.tar.xz";
     };
   };
   libksysguard = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/libksysguard-5.25.1.tar.xz";
-      sha256 = "1xn454ch9ggx67c69hjvhhykprrdys38ych1ap8l3b1j2731vyn6";
-      name = "libksysguard-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/libksysguard-5.25.2.tar.xz";
+      sha256 = "020wxlkj03sj0d81r1f8axw4i78gg45cm3zf6ikhyvka9hbh5xcy";
+      name = "libksysguard-5.25.2.tar.xz";
     };
   };
   milou = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/milou-5.25.1.tar.xz";
-      sha256 = "0al6d26b96j3kx37p34gmqamc1pz7l3shyqf7dxf7j71hh0mrk09";
-      name = "milou-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/milou-5.25.2.tar.xz";
+      sha256 = "15gf3mgbx8z4cahw6w978r5inpn9rfhzj7x5sfhi6w631nasd1yl";
+      name = "milou-5.25.2.tar.xz";
     };
   };
   oxygen = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/oxygen-5.25.1.tar.xz";
-      sha256 = "1ax0vw7mzlln09aajis5vc78snbi3508lg6qbx6vw9m59lpq140v";
-      name = "oxygen-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/oxygen-5.25.2.tar.xz";
+      sha256 = "0d7705s5lp4lac7rn7q7sy2l0n5519zqfpx6746434z505zc1krc";
+      name = "oxygen-5.25.2.tar.xz";
     };
   };
   oxygen-sounds = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/oxygen-sounds-5.25.1.tar.xz";
-      sha256 = "14z23yzqcvwjyy0qbm20xgijrndiw8pk1xf4wdbslny454k0l1q7";
-      name = "oxygen-sounds-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/oxygen-sounds-5.25.2.tar.xz";
+      sha256 = "13hhvfndz57gsdb70jnb12vcich4bfrm0rvb12zaza5j1qk939k7";
+      name = "oxygen-sounds-5.25.2.tar.xz";
     };
   };
   plasma-browser-integration = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/plasma-browser-integration-5.25.1.tar.xz";
-      sha256 = "140j74dbsx0jicz1407h4n1hqsnnvh3mk07w4y7slvf3392fqp6i";
-      name = "plasma-browser-integration-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/plasma-browser-integration-5.25.2.tar.xz";
+      sha256 = "0fyqd160c0ap3z8k2p16x4k8hvbdmnfp2hbx0p93d3acpi9vpqa3";
+      name = "plasma-browser-integration-5.25.2.tar.xz";
     };
   };
   plasma-desktop = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/plasma-desktop-5.25.1.tar.xz";
-      sha256 = "1j1d0j4sdnyfcpv9z4ch6z5z0d7ylkbqcwkhwx0qqs7if8p6f355";
-      name = "plasma-desktop-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/plasma-desktop-5.25.2.tar.xz";
+      sha256 = "09pnxh29xzag90sxdcjw8jafwrlpm8d4bl0xws74df94kqkcira1";
+      name = "plasma-desktop-5.25.2.tar.xz";
     };
   };
   plasma-disks = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/plasma-disks-5.25.1.tar.xz";
-      sha256 = "1ji4gkm36zk4ybdnqzynni0q66nniryfa4p60wqmqr7x97h4376s";
-      name = "plasma-disks-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/plasma-disks-5.25.2.tar.xz";
+      sha256 = "1fvka372hjqb2m6m5479g9w9z96hygiaqm2jzh9f5qn6aj4baq84";
+      name = "plasma-disks-5.25.2.tar.xz";
     };
   };
   plasma-firewall = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/plasma-firewall-5.25.1.tar.xz";
-      sha256 = "0vip17v0860grmqh9sv7vjisnxgpxqs5hw8yw0fdign0dp3yjn33";
-      name = "plasma-firewall-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/plasma-firewall-5.25.2.tar.xz";
+      sha256 = "0gciy4nl7dcghgwcy7kx3zbsgvygs90wfrzr1nkk2vgphgvr4c6c";
+      name = "plasma-firewall-5.25.2.tar.xz";
     };
   };
   plasma-integration = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/plasma-integration-5.25.1.tar.xz";
-      sha256 = "09xpbjp5k28bjvs8nszkzk9mw72zv0v171y495ffn8af6yq35cgj";
-      name = "plasma-integration-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/plasma-integration-5.25.2.tar.xz";
+      sha256 = "1mvzxasr3m2jf7kvx5df0ijilbs7nvw3kxpsa543c2bmp6ib9zla";
+      name = "plasma-integration-5.25.2.tar.xz";
     };
   };
   plasma-mobile = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/plasma-mobile-5.25.1.tar.xz";
-      sha256 = "04dg6xyzj9zg9g80f6l1chg8f9pj0wz4c8szj3mx1cs98lp3bvcy";
-      name = "plasma-mobile-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/plasma-mobile-5.25.2.tar.xz";
+      sha256 = "0jgrw9wp0l289sygpr0mg7zcjg97bdgl039vdabf4ixd721swmz8";
+      name = "plasma-mobile-5.25.2.tar.xz";
     };
   };
   plasma-nano = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/plasma-nano-5.25.1.tar.xz";
-      sha256 = "0acdz8qqkk4rwsfglk06am8s89zyz0jafhqq574bw83znq13xhfy";
-      name = "plasma-nano-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/plasma-nano-5.25.2.tar.xz";
+      sha256 = "1byhcnbjy691jkmhd7pch0rxhi6bbrzhzx47c97mqgxid5a8j0bk";
+      name = "plasma-nano-5.25.2.tar.xz";
     };
   };
   plasma-nm = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/plasma-nm-5.25.1.tar.xz";
-      sha256 = "011i4d612ljvy2b9vv4lqr2ad5yq0qv18nqqjdy3wmj7w1nm4ww9";
-      name = "plasma-nm-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/plasma-nm-5.25.2.tar.xz";
+      sha256 = "1hwxsprrwxap5q707jv9w8i7l3rql33dwh66fwqrjjm5v3ncac48";
+      name = "plasma-nm-5.25.2.tar.xz";
     };
   };
   plasma-pa = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/plasma-pa-5.25.1.tar.xz";
-      sha256 = "1nrsw3f2dj1sd3ibyym7142shwxnsi72j4nkhx02206fcjm5p9d1";
-      name = "plasma-pa-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/plasma-pa-5.25.2.tar.xz";
+      sha256 = "1k925flcmgi78rln7nb0vh43gdf1001wk68n3zdx6wmhscpbjwwd";
+      name = "plasma-pa-5.25.2.tar.xz";
     };
   };
   plasma-sdk = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/plasma-sdk-5.25.1.tar.xz";
-      sha256 = "1cy9c4h6yxqjnylnpy2ai7vsx3c1b9p6ga3771jdb1zgqw55lgg7";
-      name = "plasma-sdk-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/plasma-sdk-5.25.2.tar.xz";
+      sha256 = "15iaw4lggsmd4hhgdkwcp4q3j1y9rxjngc5gxh7ah28ijmq6fnr1";
+      name = "plasma-sdk-5.25.2.tar.xz";
     };
   };
   plasma-systemmonitor = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/plasma-systemmonitor-5.25.1.tar.xz";
-      sha256 = "1l6m5jnqk56r20mv24s567qj4fbv6ixnzsw75pssngn5zmccm6xy";
-      name = "plasma-systemmonitor-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/plasma-systemmonitor-5.25.2.tar.xz";
+      sha256 = "02jw59b7190wqkhyz4w8zcdydxpp9kq1dxd9x51wy0wpcp6igina";
+      name = "plasma-systemmonitor-5.25.2.tar.xz";
     };
   };
   plasma-tests = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/plasma-tests-5.25.1.tar.xz";
-      sha256 = "1vdvyirk53xv77mdj9kd3n8sk9rfgrz7c31h93bs1hybpbkqbc4g";
-      name = "plasma-tests-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/plasma-tests-5.25.2.tar.xz";
+      sha256 = "0zq4w8js35b9p0gih7x92iscmm2snwgm7bclrh29gvxyfsjir8wa";
+      name = "plasma-tests-5.25.2.tar.xz";
     };
   };
   plasma-thunderbolt = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/plasma-thunderbolt-5.25.1.tar.xz";
-      sha256 = "19wjs5sapq4v4wwmhd4fk1pdc4zkn0p0w91vc29mzw7vy51id5w0";
-      name = "plasma-thunderbolt-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/plasma-thunderbolt-5.25.2.tar.xz";
+      sha256 = "1mjh14yfap7jr181xvkar9hgmqzvghb4rs2d45b1ddwz3n340ak6";
+      name = "plasma-thunderbolt-5.25.2.tar.xz";
     };
   };
   plasma-vault = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/plasma-vault-5.25.1.tar.xz";
-      sha256 = "15pad4p9lf6z4nkm0zk82k1zn0x724l68hajvwrhw4qjrr8p2p68";
-      name = "plasma-vault-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/plasma-vault-5.25.2.tar.xz";
+      sha256 = "12z4kcrsp5jy16x4kssc9l7d2acbkg30jyg6f77jqh1ra671y1a5";
+      name = "plasma-vault-5.25.2.tar.xz";
     };
   };
   plasma-workspace = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/plasma-workspace-5.25.1.tar.xz";
-      sha256 = "1pin9x3sz0x39af0cvfna518sx383sr2564f85c7znvyw4qdys0k";
-      name = "plasma-workspace-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/plasma-workspace-5.25.2.tar.xz";
+      sha256 = "16chbhmby9ixyh46xqsa0nd6yhpf3xlk2sv43g34my1hkhp63r6w";
+      name = "plasma-workspace-5.25.2.tar.xz";
     };
   };
   plasma-workspace-wallpapers = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/plasma-workspace-wallpapers-5.25.1.tar.xz";
-      sha256 = "0cpqgp45rbsaynasf1k974fvwwrfv93r68hn6bvka99nh6j4vpki";
-      name = "plasma-workspace-wallpapers-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/plasma-workspace-wallpapers-5.25.2.tar.xz";
+      sha256 = "12r2zfz63xgfv0sxv1px7hbwan9pv3ik5h7lkfhcjbi9bhav2pyr";
+      name = "plasma-workspace-wallpapers-5.25.2.tar.xz";
     };
   };
   plymouth-kcm = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/plymouth-kcm-5.25.1.tar.xz";
-      sha256 = "08sf692fsdffaj91kgw3mg4bgxyy080kx992zb6drnkjmxq6pi93";
-      name = "plymouth-kcm-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/plymouth-kcm-5.25.2.tar.xz";
+      sha256 = "04wfd5a63zbnvsngxpj0jvvhjhcchk2nd0ln8i2zdhhr0xlsbiw1";
+      name = "plymouth-kcm-5.25.2.tar.xz";
     };
   };
   polkit-kde-agent = {
-    version = "1-5.25.1";
+    version = "1-5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/polkit-kde-agent-1-5.25.1.tar.xz";
-      sha256 = "0aawaq09l1ifn7wd9ggj50vv19vj30w8bmfdzwjhj9zgym2s8dc4";
-      name = "polkit-kde-agent-1-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/polkit-kde-agent-1-5.25.2.tar.xz";
+      sha256 = "1hcyw7qzryvqlszqv7lmhmhz7fbjd4961xq7hh18glm53rrz3z31";
+      name = "polkit-kde-agent-1-5.25.2.tar.xz";
     };
   };
   powerdevil = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/powerdevil-5.25.1.tar.xz";
-      sha256 = "0m57mp577liv3cmd4afm834mif688akdir9i89xjmvwdg8cws7n4";
-      name = "powerdevil-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/powerdevil-5.25.2.tar.xz";
+      sha256 = "1ahq10mrnryq87ihj5b6a1ifjnyam7sxcgbr3avc2jpb4q8njmb6";
+      name = "powerdevil-5.25.2.tar.xz";
     };
   };
   qqc2-breeze-style = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/qqc2-breeze-style-5.25.1.tar.xz";
-      sha256 = "00ij7ci9xh125g9n8f1qmlpjjy93hydqi3gf29bfz4vh2lnvfd4l";
-      name = "qqc2-breeze-style-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/qqc2-breeze-style-5.25.2.tar.xz";
+      sha256 = "1l8133qlqhdq8y42yiy0njgfv9lzxlc6fdicfmr21bfvj3aj20mk";
+      name = "qqc2-breeze-style-5.25.2.tar.xz";
     };
   };
   sddm-kcm = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/sddm-kcm-5.25.1.tar.xz";
-      sha256 = "1m371dqj72f3lxyn8bjz0bgxycrz5ik1byzqqhrjkfy3an68vs36";
-      name = "sddm-kcm-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/sddm-kcm-5.25.2.tar.xz";
+      sha256 = "0idr9ckrbyh66m0lbza66z2v24pfzwx04np84242p79kyqgjlljf";
+      name = "sddm-kcm-5.25.2.tar.xz";
     };
   };
   systemsettings = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/systemsettings-5.25.1.tar.xz";
-      sha256 = "1kichbhmsnr3kmlzic4dp3ajbkwrn8q9idjwwffnr48rz1pnb3j3";
-      name = "systemsettings-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/systemsettings-5.25.2.tar.xz";
+      sha256 = "1bz00nnrmpm2kjcapzaxkhx0j4a2vn0nhshgch65h7f3kjp4z0nm";
+      name = "systemsettings-5.25.2.tar.xz";
     };
   };
   xdg-desktop-portal-kde = {
-    version = "5.25.1";
+    version = "5.25.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.25.1/xdg-desktop-portal-kde-5.25.1.tar.xz";
-      sha256 = "15b9wradlqlcipn9q09czc698xsb4q7j6pwgnv8fbaq5na6xgh0s";
-      name = "xdg-desktop-portal-kde-5.25.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.25.2/xdg-desktop-portal-kde-5.25.2.tar.xz";
+      sha256 = "1sjm15z83s6vna78ffn390sdr4pnyw5yl8lq0jz79mkxyz2w4y2h";
+      name = "xdg-desktop-portal-kde-5.25.2.tar.xz";
     };
   };
 }
