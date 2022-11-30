From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma: 5.26.3 -> 5.26.4
Date: Wed, 30 Nov 2022 07:02:04 +0000
Message-ID: <203721.patch.70ef4eba89c2@nixpkgs.nixlore.dev>
In-Reply-To: <203721@nixpkgs.nixlore.dev>
References: <203721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203721/commits/70ef4eba89c23a2aae142c8cc59c4b8994e44702
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor bug fixes all over the place.

(cherry picked from commit 8b542d1f936ebea47560f4406066e54beb9fbb62)
---
 pkgs/desktops/plasma-5/fetch.sh |   2 +-
 pkgs/desktops/plasma-5/srcs.nix | 464 ++++++++++++++++----------------
 2 files changed, 233 insertions(+), 233 deletions(-)

diff --git a/pkgs/desktops/plasma-5/fetch.sh b/pkgs/desktops/plasma-5/fetch.sh
index eb91ba4838fb..da393659b7c4 100644
--- a/pkgs/desktops/plasma-5/fetch.sh
+++ b/pkgs/desktops/plasma-5/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/plasma/5.26.3/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/plasma/5.26.4/ -A '*.tar.xz' )
diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
index 0d5a6010e6fe..f0b263ae4cf4 100644
--- a/pkgs/desktops/plasma-5/srcs.nix
+++ b/pkgs/desktops/plasma-5/srcs.nix
@@ -4,467 +4,467 @@
 
 {
   aura-browser = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/aura-browser-5.26.3.tar.xz";
-      sha256 = "0103avsjplj6zmjql4gcgh2lrmmx87k3dx0wl371vqdf1prgbv2z";
-      name = "aura-browser-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/aura-browser-5.26.4.tar.xz";
+      sha256 = "1gpv2vb0xkjshkg2xyyg3s731kx6268rc5c10gm927129il1p9fs";
+      name = "aura-browser-5.26.4.tar.xz";
     };
   };
   bluedevil = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/bluedevil-5.26.3.tar.xz";
-      sha256 = "1f2dh7d0ds5n8vcnrkx919yvf5g3yrl6zg2rfaiac9vff04afcpj";
-      name = "bluedevil-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/bluedevil-5.26.4.tar.xz";
+      sha256 = "1886nlxszraixsxyg7kn7qzqjwiwxnn6dgbrxw1797z1w4s6s7my";
+      name = "bluedevil-5.26.4.tar.xz";
     };
   };
   breeze = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/breeze-5.26.3.tar.xz";
-      sha256 = "0wn5m8avs1ncvx70lrh5gafnq7sdfd18rvih95cpdbqqs4y222a5";
-      name = "breeze-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/breeze-5.26.4.tar.xz";
+      sha256 = "0sq0b2535d7d8p7ndi3i1k7ix3790mpkqmp1gcfs0a4jni43y2bc";
+      name = "breeze-5.26.4.tar.xz";
     };
   };
   breeze-grub = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/breeze-grub-5.26.3.tar.xz";
-      sha256 = "0qnxcwina2m4imgm02yq2yn2ax2rwncp511gihx49h97cy9yx7i5";
-      name = "breeze-grub-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/breeze-grub-5.26.4.tar.xz";
+      sha256 = "1dl98dwz5l2vljfj41kigngdpfgkrbs09hdmr7dqj8qx1vkfdrp8";
+      name = "breeze-grub-5.26.4.tar.xz";
     };
   };
   breeze-gtk = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/breeze-gtk-5.26.3.tar.xz";
-      sha256 = "0qrz7kkkv00rmaja6a1dmrldy6nfshdsx56k3vji00fwpi03nfja";
-      name = "breeze-gtk-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/breeze-gtk-5.26.4.tar.xz";
+      sha256 = "0kc1dxpp5n1rkik1amkdbci6kivqzzlh9bb53ikixbj3rp2h8g31";
+      name = "breeze-gtk-5.26.4.tar.xz";
     };
   };
   breeze-plymouth = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/breeze-plymouth-5.26.3.tar.xz";
-      sha256 = "0n6skqay6c84411n2hi9sibyhiiqisl2kmd5lwbv748h4x311yz8";
-      name = "breeze-plymouth-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/breeze-plymouth-5.26.4.tar.xz";
+      sha256 = "0h96dcdqgdzqxcrzc4805l14p463ks5zjnvh3r1j73gs8cbrwsxd";
+      name = "breeze-plymouth-5.26.4.tar.xz";
     };
   };
   discover = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/discover-5.26.3.tar.xz";
-      sha256 = "1p9l6q68kyzm40hg6nhp2jsqx6mjscixj1fkmibphj3ps10xsgqf";
-      name = "discover-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/discover-5.26.4.tar.xz";
+      sha256 = "1hl85770yq1bld0x085mqyznq5cjvr7csx9pj9q4783hrjhkvdwc";
+      name = "discover-5.26.4.tar.xz";
     };
   };
   drkonqi = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/drkonqi-5.26.3.tar.xz";
-      sha256 = "0897fkxa3gd7hbvx4h5hhwnxwycgcciyp02aw5m2gmyylav97pb4";
-      name = "drkonqi-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/drkonqi-5.26.4.tar.xz";
+      sha256 = "0p8k9q5mglw4sq2ybi7yy1brjn3p6kkl09smh1fwvpkifg64mv3d";
+      name = "drkonqi-5.26.4.tar.xz";
     };
   };
   kactivitymanagerd = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/kactivitymanagerd-5.26.3.tar.xz";
-      sha256 = "1wv6b5shm8741phhhfldrwzb8pm4jskd3sq242pg8230qh054vrc";
-      name = "kactivitymanagerd-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/kactivitymanagerd-5.26.4.tar.xz";
+      sha256 = "1k15cf0l3cji5y0xkh0sx2xwpc7v77zsj25c3yxydxg03mgq01l4";
+      name = "kactivitymanagerd-5.26.4.tar.xz";
     };
   };
   kde-cli-tools = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/kde-cli-tools-5.26.3.tar.xz";
-      sha256 = "0h76w9nkcc4d15lh7yz260vfh3fv9apx5d7i5m75pb4z9mgcpgzv";
-      name = "kde-cli-tools-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/kde-cli-tools-5.26.4.tar.xz";
+      sha256 = "0kyq3jm3mr8wdcjamswp6hqfh7g7kry28v344y0r9v052d8nvj8z";
+      name = "kde-cli-tools-5.26.4.tar.xz";
     };
   };
   kde-gtk-config = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/kde-gtk-config-5.26.3.tar.xz";
-      sha256 = "1fkiqf92222vsbrq15skn6cynni312r7clbr2xrsxnygwbvsqni7";
-      name = "kde-gtk-config-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/kde-gtk-config-5.26.4.tar.xz";
+      sha256 = "057kfkblngafipar0qpzz5psmq2cq0d8y9vg0451i84kpignggsk";
+      name = "kde-gtk-config-5.26.4.tar.xz";
     };
   };
   kdecoration = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/kdecoration-5.26.3.tar.xz";
-      sha256 = "0ngcqfp0qy8dmd7df35xw5m2pz5azzvpsj0raby370j76s8l92wi";
-      name = "kdecoration-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/kdecoration-5.26.4.tar.xz";
+      sha256 = "0p988y6qw1xiccfcimrdqivc1h1vnfaj3208j157h1kfg40kpz48";
+      name = "kdecoration-5.26.4.tar.xz";
     };
   };
   kdeplasma-addons = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/kdeplasma-addons-5.26.3.tar.xz";
-      sha256 = "13j79097j2x8cmssqikiwlxkkajaj8nnw4md6vl4f51qnrz7h7f4";
-      name = "kdeplasma-addons-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/kdeplasma-addons-5.26.4.tar.xz";
+      sha256 = "183xxr55j3s8nr9cgpdm34d7jm4ijrj6jf3r1mvkih992iryk11r";
+      name = "kdeplasma-addons-5.26.4.tar.xz";
     };
   };
   kgamma5 = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/kgamma5-5.26.3.tar.xz";
-      sha256 = "0pjyqrily8in109ys2bawm3cr0vn4ig788h100l3953wg15alv47";
-      name = "kgamma5-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/kgamma5-5.26.4.tar.xz";
+      sha256 = "0my9jbd6iw1k0jmg2b05k31mv6my1yzqg6ks9kysmsr28d3kgsll";
+      name = "kgamma5-5.26.4.tar.xz";
     };
   };
   khotkeys = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/khotkeys-5.26.3.tar.xz";
-      sha256 = "0pwmf35qfz2vrvc5gwwibxjwwpc5lvlihba77cj6lfw1hn9h203m";
-      name = "khotkeys-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/khotkeys-5.26.4.tar.xz";
+      sha256 = "1kr0bwjghs3a1ibjbd6sh3jjlmy573y4jhld88wdyi69smq28lzh";
+      name = "khotkeys-5.26.4.tar.xz";
     };
   };
   kinfocenter = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/kinfocenter-5.26.3.tar.xz";
-      sha256 = "0fmc34n9yvkrfhgp0akjd9y7mkhjl8jfl485kfij5rrc14zyln65";
-      name = "kinfocenter-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/kinfocenter-5.26.4.tar.xz";
+      sha256 = "0hq5mzxlz3711k14bd5y99mcdipvy25himbzxqm09b5wpn0yihcr";
+      name = "kinfocenter-5.26.4.tar.xz";
     };
   };
   kmenuedit = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/kmenuedit-5.26.3.tar.xz";
-      sha256 = "0bapsrfi9fhj8gw8qbs3f538l1kpawv3k2avkk87zy9cvi9kh1vw";
-      name = "kmenuedit-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/kmenuedit-5.26.4.tar.xz";
+      sha256 = "1869i7bv40di5axlr5xwmv3xnaja1r84h1f9xh8rqmhz1kv2d2y8";
+      name = "kmenuedit-5.26.4.tar.xz";
     };
   };
   kpipewire = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/kpipewire-5.26.3.tar.xz";
-      sha256 = "193wrnz4v8zqi95laa9jpbnd2kmf1y40a57yyhfjhawfijinba5l";
-      name = "kpipewire-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/kpipewire-5.26.4.tar.xz";
+      sha256 = "0d7nlmq5h0kd0lrkv4lc673prchyips2j3jc6igbxyk3v1blw9s6";
+      name = "kpipewire-5.26.4.tar.xz";
     };
   };
   kscreen = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/kscreen-5.26.3.tar.xz";
-      sha256 = "05dcff125vklawf3b8hirbp7fwhjqnpqrlkkaqsxf7w99p3s6bss";
-      name = "kscreen-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/kscreen-5.26.4.tar.xz";
+      sha256 = "1766yqbvm021i4g6fyrm9a2cxdkb6q3pr7igvj7bb8ga3y44ip6p";
+      name = "kscreen-5.26.4.tar.xz";
     };
   };
   kscreenlocker = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/kscreenlocker-5.26.3.tar.xz";
-      sha256 = "0sa56dyxa7mg76z41dn5w7z1snsyqwyxh0nq32izi9bm20zd2f6f";
-      name = "kscreenlocker-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/kscreenlocker-5.26.4.tar.xz";
+      sha256 = "0mz8av4pccnpd7pj3l30isi31s8nram7ymn4hacsmwgzhmqfn9m1";
+      name = "kscreenlocker-5.26.4.tar.xz";
     };
   };
   ksshaskpass = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/ksshaskpass-5.26.3.tar.xz";
-      sha256 = "05kwcwny6lx459p149nwgv09hzjb6w24jafqzxa6rk1k1fb0x5wi";
-      name = "ksshaskpass-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/ksshaskpass-5.26.4.tar.xz";
+      sha256 = "05rdqkr6iyfyxgb5dxwsbhb91ni9fp7ysm73wgj4f40azkk9j91i";
+      name = "ksshaskpass-5.26.4.tar.xz";
     };
   };
   ksystemstats = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/ksystemstats-5.26.3.tar.xz";
-      sha256 = "0il22sx3clkksri9z0k41ssqhb07qvfipnymckja90m70npqb2a2";
-      name = "ksystemstats-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/ksystemstats-5.26.4.tar.xz";
+      sha256 = "0amzb79kba310myc18g6gdfakmzqmlzvmd3c42yz71vjfpywibr3";
+      name = "ksystemstats-5.26.4.tar.xz";
     };
   };
   kwallet-pam = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/kwallet-pam-5.26.3.tar.xz";
-      sha256 = "03haxcdsjwydb1l27lzizk8bqqhyf313044p4f94ii8gdgg1w8l5";
-      name = "kwallet-pam-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/kwallet-pam-5.26.4.tar.xz";
+      sha256 = "0z661sa0bwd30c3jfq0n00jfrhb1mxm7107w23r2hyrdi4i8dsjb";
+      name = "kwallet-pam-5.26.4.tar.xz";
     };
   };
   kwayland-integration = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/kwayland-integration-5.26.3.tar.xz";
-      sha256 = "0hy6xv1009vcmypqaga8mzfsh4nybsrvm107g261hww43qyx2wg5";
-      name = "kwayland-integration-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/kwayland-integration-5.26.4.tar.xz";
+      sha256 = "10p9i7vihigdj63m48lk6c9f56jz1y5sar5lqnr5f9ai7s6na6gh";
+      name = "kwayland-integration-5.26.4.tar.xz";
     };
   };
   kwin = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/kwin-5.26.3.tar.xz";
-      sha256 = "050a5j0dm131a45lggiw47mllzzm4fxf2m1mv5csazzwjrbmz661";
-      name = "kwin-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/kwin-5.26.4.tar.xz";
+      sha256 = "1f80sfzaphcdq0dg1k8wyl6gnxap98yhiwcgski6x4gy0rhdnl16";
+      name = "kwin-5.26.4.tar.xz";
     };
   };
   kwrited = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/kwrited-5.26.3.tar.xz";
-      sha256 = "0jznp1r92z22vk5zqwjh1fk6j5jzw4vygzjjlm4yv426izkw2xdj";
-      name = "kwrited-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/kwrited-5.26.4.tar.xz";
+      sha256 = "1w1yr8adpwx4m118x0w5890yph0n4gi0wdf99d5vhjd8yjcrb1s2";
+      name = "kwrited-5.26.4.tar.xz";
     };
   };
   layer-shell-qt = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/layer-shell-qt-5.26.3.tar.xz";
-      sha256 = "10d4vi70z27n434d71n38m1l8dgdk33155yk97d7rsaicg7s1hq2";
-      name = "layer-shell-qt-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/layer-shell-qt-5.26.4.tar.xz";
+      sha256 = "1hb0fbj9lf3vdfq31y9b6cy4qpzmv30cf1jbvy55rgyhqnk8il7b";
+      name = "layer-shell-qt-5.26.4.tar.xz";
     };
   };
   libkscreen = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/libkscreen-5.26.3.tar.xz";
-      sha256 = "1nfpa4h8yhrkfq39qzlbpfkxp1qvd5k11jv4sgdqv0fs99g8xhzf";
-      name = "libkscreen-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/libkscreen-5.26.4.tar.xz";
+      sha256 = "1w3qhg3q2g6b0dngcq5cm1jghbkqpcyzn9yicrhcllmcp3v540mv";
+      name = "libkscreen-5.26.4.tar.xz";
     };
   };
   libksysguard = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/libksysguard-5.26.3.tar.xz";
-      sha256 = "1lbngciln6q66g2q48xcl7m1j7rb2yjrncpaidr6464a8vffwh69";
-      name = "libksysguard-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/libksysguard-5.26.4.tar.xz";
+      sha256 = "1s5mhnq4vinc2znw2fw45ydljwzy55shjf083s4lnvmj7smlp5gb";
+      name = "libksysguard-5.26.4.tar.xz";
     };
   };
   milou = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/milou-5.26.3.tar.xz";
-      sha256 = "12wjbvw72033havjq91i2prcj4yjynh6h2lc2z6ba9zsp6rsgk41";
-      name = "milou-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/milou-5.26.4.tar.xz";
+      sha256 = "0scx0207jf11w1j8ja7sxfxnkjm5j3g23ip28gmf2q01py05rg00";
+      name = "milou-5.26.4.tar.xz";
     };
   };
   oxygen = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/oxygen-5.26.3.tar.xz";
-      sha256 = "1hczm502afy9ps5qq6pq0zdzvdyn2gsr17072q530fi9mzljbdch";
-      name = "oxygen-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/oxygen-5.26.4.tar.xz";
+      sha256 = "1lj34gccgjqf327732wd5dlk4chpxpdl5w8ci86zd2js42d4gyhk";
+      name = "oxygen-5.26.4.tar.xz";
     };
   };
   oxygen-sounds = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/oxygen-sounds-5.26.3.tar.xz";
-      sha256 = "015mn6smrc5ii5jq8yajqi0ndlaci48cy289ks8q5qspvfd99hrs";
-      name = "oxygen-sounds-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/oxygen-sounds-5.26.4.tar.xz";
+      sha256 = "0c2w5y77jrzmxkd8bv8b95y67i0kjm4kc84wla574s57lcjwyn12";
+      name = "oxygen-sounds-5.26.4.tar.xz";
     };
   };
   plank-player = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/plank-player-5.26.3.tar.xz";
-      sha256 = "16lmsmg6d363giyfw0vwbyznx27fy8p4cvmpgqdzq23zhc20axnm";
-      name = "plank-player-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/plank-player-5.26.4.tar.xz";
+      sha256 = "0b2ss5fj85gf0gnw0xpwrkib1r68nmkvzakk3qgbc9dmgjfbi3wp";
+      name = "plank-player-5.26.4.tar.xz";
     };
   };
   plasma-bigscreen = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/plasma-bigscreen-5.26.3.tar.xz";
-      sha256 = "13mr8xkmvq0lh6fc103nzirkgda3gpry1qwy3azvw65bxxakf7wq";
-      name = "plasma-bigscreen-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/plasma-bigscreen-5.26.4.tar.xz";
+      sha256 = "0kfnh7cy6v8qczvz4z6isy3bx3zrlkz32hwyy3idinpgqih6cm5s";
+      name = "plasma-bigscreen-5.26.4.tar.xz";
     };
   };
   plasma-browser-integration = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/plasma-browser-integration-5.26.3.tar.xz";
-      sha256 = "1bwdl6dzz6cj9753cgivrz1ajxy6qn59g5la4icfp7kn945zw7zm";
-      name = "plasma-browser-integration-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/plasma-browser-integration-5.26.4.tar.xz";
+      sha256 = "0fcz8snq3i4q9bpyd9nw7a1n50bh1sw3qp1sgyz0vp13rcic7fph";
+      name = "plasma-browser-integration-5.26.4.tar.xz";
     };
   };
   plasma-desktop = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/plasma-desktop-5.26.3.tar.xz";
-      sha256 = "1lsw17rkwb91v1kaqg627rg6i3a56q2izj66fcgfy9fl34sc4x31";
-      name = "plasma-desktop-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/plasma-desktop-5.26.4.tar.xz";
+      sha256 = "1llk8bjihjny52f5q9qanp5if3az3mz9slxbrn7882c0xghhr6ba";
+      name = "plasma-desktop-5.26.4.tar.xz";
     };
   };
   plasma-disks = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/plasma-disks-5.26.3.tar.xz";
-      sha256 = "0gjbhnf74vnd1d1zfbdha9qx0jddx8621z80czyrn0b6yz28pmgm";
-      name = "plasma-disks-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/plasma-disks-5.26.4.tar.xz";
+      sha256 = "1mgmqvlwy7nml51l9siw900lg4j85a2djjjcr7bw3mbqnxny5wgj";
+      name = "plasma-disks-5.26.4.tar.xz";
     };
   };
   plasma-firewall = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/plasma-firewall-5.26.3.tar.xz";
-      sha256 = "0ra23mv2n2bsq5hsyl9biiak2s1ii3fpxhbbmyzakp3dnln0vkwx";
-      name = "plasma-firewall-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/plasma-firewall-5.26.4.tar.xz";
+      sha256 = "1iz45gq322r1kb1hps51mjid2k1wqk4amxbv5xlcdlfdwqr7agc1";
+      name = "plasma-firewall-5.26.4.tar.xz";
     };
   };
   plasma-integration = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/plasma-integration-5.26.3.tar.xz";
-      sha256 = "1vfs6hw9pswxgjln13kj5l7hqfh3m40vqrh0yz3zzs574bfj61y7";
-      name = "plasma-integration-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/plasma-integration-5.26.4.tar.xz";
+      sha256 = "0gdzkxscll22s2jj3q4wlz18zb3bm5xsxvikss5phdyw4ppc2qsy";
+      name = "plasma-integration-5.26.4.tar.xz";
     };
   };
   plasma-mobile = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/plasma-mobile-5.26.3.tar.xz";
-      sha256 = "0l4m281bsilswvzhp849x6qnpvzc632p1mlarhwh40gak9ymjx0h";
-      name = "plasma-mobile-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/plasma-mobile-5.26.4.tar.xz";
+      sha256 = "15q6v8vnn45y84jnrkarr3v9x9hng2slxdp5nr1xsa80pvb1j23x";
+      name = "plasma-mobile-5.26.4.tar.xz";
     };
   };
   plasma-nano = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/plasma-nano-5.26.3.tar.xz";
-      sha256 = "1n2nfl8s9vrsr919cpz2pji4f8fa6cmlp5qybib490mnwlw6vy7k";
-      name = "plasma-nano-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/plasma-nano-5.26.4.tar.xz";
+      sha256 = "15jxj90mg3jkx1jmf1dadss3nd9rvjqqr0vvfm5yyf0m45sb11xs";
+      name = "plasma-nano-5.26.4.tar.xz";
     };
   };
   plasma-nm = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/plasma-nm-5.26.3.tar.xz";
-      sha256 = "1q21lnl5y3dm73pl7586bg7whc9fk540ajm3hy0x4p10q28y7yyc";
-      name = "plasma-nm-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/plasma-nm-5.26.4.tar.xz";
+      sha256 = "1x1xcf33jfl01cf1pmz3mbzyzbmchk780wwlij9wva9pbnxg97hy";
+      name = "plasma-nm-5.26.4.tar.xz";
     };
   };
   plasma-pa = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/plasma-pa-5.26.3.tar.xz";
-      sha256 = "01q8jbbdi1hqa6wx8bhas7qzqg3v5mkqrj3lmaq56qvp9rjyg8ik";
-      name = "plasma-pa-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/plasma-pa-5.26.4.tar.xz";
+      sha256 = "0h0rbgcnh16m31wnfklmy2gks4njxy3rlx1kpn6a2q1zzgs3ri3a";
+      name = "plasma-pa-5.26.4.tar.xz";
     };
   };
   plasma-remotecontrollers = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/plasma-remotecontrollers-5.26.3.tar.xz";
-      sha256 = "0hmacs0927pqhxmv89p96g5c71ic2wsn7byvbnp9w9gp4wbgkwc2";
-      name = "plasma-remotecontrollers-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/plasma-remotecontrollers-5.26.4.tar.xz";
+      sha256 = "1pkcwx1br4flga1xlj807aapq274522f2jcl96hlaz1i5w9c4ids";
+      name = "plasma-remotecontrollers-5.26.4.tar.xz";
     };
   };
   plasma-sdk = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/plasma-sdk-5.26.3.tar.xz";
-      sha256 = "0s71clqpc9ncqcz6pjkv4r0zk4v2bl72i1s6mxr7z9qxmhhmi41f";
-      name = "plasma-sdk-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/plasma-sdk-5.26.4.tar.xz";
+      sha256 = "1pm8j2nz3a6icj1pm2lxidldyza4v3j5pq3xaf1pjs9n3vd8j8b5";
+      name = "plasma-sdk-5.26.4.tar.xz";
     };
   };
   plasma-systemmonitor = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/plasma-systemmonitor-5.26.3.tar.xz";
-      sha256 = "11dvzjr083c3ds4cq2ws7d3365c3hdqdpw0r9sca94grs64jigwz";
-      name = "plasma-systemmonitor-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/plasma-systemmonitor-5.26.4.tar.xz";
+      sha256 = "1harn31ia6fsa6wq13mpxxnnw4w98vmspaqmss1a7187hafislf9";
+      name = "plasma-systemmonitor-5.26.4.tar.xz";
     };
   };
   plasma-tests = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/plasma-tests-5.26.3.tar.xz";
-      sha256 = "1m71rhvfl1yls8vlyxpfs7z3aavf42a0lyg94rmb7awzp4qkf7zv";
-      name = "plasma-tests-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/plasma-tests-5.26.4.tar.xz";
+      sha256 = "0h6kk0h64v34vxwa5z466fz2a90sni2sn08rjcpavbhq3rrz16pb";
+      name = "plasma-tests-5.26.4.tar.xz";
     };
   };
   plasma-thunderbolt = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/plasma-thunderbolt-5.26.3.tar.xz";
-      sha256 = "1w0b124xkh8g9kivlxwasb4iqpp5spm40y5hdz08r8faw065fn6g";
-      name = "plasma-thunderbolt-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/plasma-thunderbolt-5.26.4.tar.xz";
+      sha256 = "1g2ppkcp10yrvsy8hd9ylfvbajbj8ixv1y31810qbf8svbg6ihdv";
+      name = "plasma-thunderbolt-5.26.4.tar.xz";
     };
   };
   plasma-vault = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/plasma-vault-5.26.3.tar.xz";
-      sha256 = "09mljjn7z8vbwzfhdxbjnkr8r4anplbb3di2vvfwcgn0yn2m4hmf";
-      name = "plasma-vault-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/plasma-vault-5.26.4.tar.xz";
+      sha256 = "14nf0il3mg23dsbxifnzxxs5lks7zmifnvrny240nvnfwmh58hz4";
+      name = "plasma-vault-5.26.4.tar.xz";
     };
   };
   plasma-workspace = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/plasma-workspace-5.26.3.tar.xz";
-      sha256 = "0ly96nxdiw5sndb1ga2ngqr4s5sslg8gi9ikp0nq4h75wfc1wb0a";
-      name = "plasma-workspace-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/plasma-workspace-5.26.4.tar.xz";
+      sha256 = "06pbghl8gpq63gg9jj29jsizgfq7bcqj9kx48gkqcwvd9gd1q1f9";
+      name = "plasma-workspace-5.26.4.tar.xz";
     };
   };
   plasma-workspace-wallpapers = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/plasma-workspace-wallpapers-5.26.3.tar.xz";
-      sha256 = "1qrwfn8r845giganv9gk7v75827q9js8sygc0dvijg2ilmr56d31";
-      name = "plasma-workspace-wallpapers-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/plasma-workspace-wallpapers-5.26.4.tar.xz";
+      sha256 = "1plw7hxcyl68gwcf2vh650lady4syz75sbhmj97a60nw2fwlxyvv";
+      name = "plasma-workspace-wallpapers-5.26.4.tar.xz";
     };
   };
   plymouth-kcm = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/plymouth-kcm-5.26.3.tar.xz";
-      sha256 = "14np3wnca4nmcr74zbkrnysbfsrbrhxaf0hb96f4rn391kj5m635";
-      name = "plymouth-kcm-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/plymouth-kcm-5.26.4.tar.xz";
+      sha256 = "0kqv4kwsw7j7f1jf0nqr65rgzwd1ps5ax37m9ama1vrcvd87fsma";
+      name = "plymouth-kcm-5.26.4.tar.xz";
     };
   };
   polkit-kde-agent = {
-    version = "1-5.26.3";
+    version = "1-5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/polkit-kde-agent-1-5.26.3.tar.xz";
-      sha256 = "0wd6yjd1qgiqjvvdn575zaa4c3szigk91d5l7a4c4kg4x5yb161g";
-      name = "polkit-kde-agent-1-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/polkit-kde-agent-1-5.26.4.tar.xz";
+      sha256 = "1v07l94jnlcyslq0asy8p3g0wd459rbh1f68icn9r1kcfw8cc1as";
+      name = "polkit-kde-agent-1-5.26.4.tar.xz";
     };
   };
   powerdevil = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/powerdevil-5.26.3.tar.xz";
-      sha256 = "0190rygc748av81iw2a3bl3zkawl0wjpx0761lagvrdj7hm3x35v";
-      name = "powerdevil-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/powerdevil-5.26.4.tar.xz";
+      sha256 = "1samnxv1qiqna2zgzl3pm3bf7br86nrpyvgbcvlsiv03aqbq77x3";
+      name = "powerdevil-5.26.4.tar.xz";
     };
   };
   qqc2-breeze-style = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/qqc2-breeze-style-5.26.3.tar.xz";
-      sha256 = "04nx8519g6dwvacyp8x6n2av4wp65kshqbvbfy32f61lildhkg9c";
-      name = "qqc2-breeze-style-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/qqc2-breeze-style-5.26.4.tar.xz";
+      sha256 = "1q3vmp5g1qmmry5i4gbsfnqwc9287hf8jkmipk6ka5cf6pn0z0qa";
+      name = "qqc2-breeze-style-5.26.4.tar.xz";
     };
   };
   sddm-kcm = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/sddm-kcm-5.26.3.tar.xz";
-      sha256 = "1xfkwqs0aljk1wdmgvw9vqm50d43svlzrkhh7cacy94z9jnaaxia";
-      name = "sddm-kcm-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/sddm-kcm-5.26.4.tar.xz";
+      sha256 = "1sqlwxhff538m6nsglxxkhnmngvfjhavmh6lqapvfsyzkyxxd8fb";
+      name = "sddm-kcm-5.26.4.tar.xz";
     };
   };
   systemsettings = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/systemsettings-5.26.3.tar.xz";
-      sha256 = "1clqw087nk47gb7qbbmc0s9ks2k5ch5ssim2smz7j6gn3d9n3qy3";
-      name = "systemsettings-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/systemsettings-5.26.4.tar.xz";
+      sha256 = "1wl0krqq1865pndvlxs031ki123c3idnmhxrqffrwvk3d74lrn0m";
+      name = "systemsettings-5.26.4.tar.xz";
     };
   };
   xdg-desktop-portal-kde = {
-    version = "5.26.3";
+    version = "5.26.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.3/xdg-desktop-portal-kde-5.26.3.tar.xz";
-      sha256 = "1lx73k85ysyyscz1rpdrw3gq8vj16xsgbcz7gs36qcvzhwvg5pjp";
-      name = "xdg-desktop-portal-kde-5.26.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/xdg-desktop-portal-kde-5.26.4.tar.xz";
+      sha256 = "173z3i0jkm157imw4m25ip0gac325d25gjswc82dza3x2mmisdk3";
+      name = "xdg-desktop-portal-kde-5.26.4.tar.xz";
     };
   };
 }
