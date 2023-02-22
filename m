From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma: 5.27.0 -> 5.27.1
Date: Wed, 22 Feb 2023 14:44:45 +0000
Message-ID: <217700.patch.642c44a28dec@nixpkgs.nixlore.dev>
In-Reply-To: <217700@nixpkgs.nixlore.dev>
References: <217700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217700/commits/642c44a28decfd0bff216a9d6be73c0ce62e44f1
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/fetch.sh |   2 +-
 pkgs/desktops/plasma-5/srcs.nix | 480 ++++++++++++++++----------------
 2 files changed, 241 insertions(+), 241 deletions(-)

diff --git a/pkgs/desktops/plasma-5/fetch.sh b/pkgs/desktops/plasma-5/fetch.sh
index 0c77e43817c6..3839441ed975 100644
--- a/pkgs/desktops/plasma-5/fetch.sh
+++ b/pkgs/desktops/plasma-5/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/plasma/5.27.0/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/plasma/5.27.1/ -A '*.tar.xz' )
diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
index 496223dc8423..b41d381cbaf7 100644
--- a/pkgs/desktops/plasma-5/srcs.nix
+++ b/pkgs/desktops/plasma-5/srcs.nix
@@ -4,483 +4,483 @@
 
 {
   aura-browser = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/aura-browser-5.27.0.tar.xz";
-      sha256 = "0lw7qvvgbyrqy7zb3m4bd0j4j36x26z0nzxm2g84kgddmczf95az";
-      name = "aura-browser-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/aura-browser-5.27.1.tar.xz";
+      sha256 = "1bq89mrfg82j03q9rrinwjc29qi1y7bz74d5k6f0s2f1ff0kvik9";
+      name = "aura-browser-5.27.1.tar.xz";
     };
   };
   bluedevil = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/bluedevil-5.27.0.tar.xz";
-      sha256 = "0wjll668bmdk8xm2vl7p31md8ljwzycnr99y3bli4whczihiclly";
-      name = "bluedevil-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/bluedevil-5.27.1.tar.xz";
+      sha256 = "17nx5f9sjwnb62vdkmiijaq62ayl08szrv889h7m7k7fsxfllyyh";
+      name = "bluedevil-5.27.1.tar.xz";
     };
   };
   breeze = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/breeze-5.27.0.tar.xz";
-      sha256 = "0g68l0kfdsp9halrwpbn3azm3v97gdynpc4y1bwa6j2xxaj5fp4a";
-      name = "breeze-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/breeze-5.27.1.tar.xz";
+      sha256 = "0mripww2p0cvhbifq4vg25g7niv9cn2lpgbx2h3i5swhcbqzk7g1";
+      name = "breeze-5.27.1.tar.xz";
     };
   };
   breeze-grub = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/breeze-grub-5.27.0.tar.xz";
-      sha256 = "0mnga6fhpy10shvbfys6lw0q3hk61vhfa95ykvgv6d5ssavzamyp";
-      name = "breeze-grub-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/breeze-grub-5.27.1.tar.xz";
+      sha256 = "1bn3n64xa84ymq4sdbhlra01i2d9zzbfkf8a1niq50fngf3lg3q8";
+      name = "breeze-grub-5.27.1.tar.xz";
     };
   };
   breeze-gtk = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/breeze-gtk-5.27.0.tar.xz";
-      sha256 = "1apd17b7p8i2i2ls6pdpabzijca4lwdzd4p1srx46wb0slm6fqma";
-      name = "breeze-gtk-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/breeze-gtk-5.27.1.tar.xz";
+      sha256 = "0f51g3aqms6jgvf7hzdwg8dhcirxahb5282f96p19m1nz77dc7vv";
+      name = "breeze-gtk-5.27.1.tar.xz";
     };
   };
   breeze-plymouth = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/breeze-plymouth-5.27.0.tar.xz";
-      sha256 = "103f8v56a8qm1hlnakbzljsv5iyfc3ynry169f2vvsafm40bc6c0";
-      name = "breeze-plymouth-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/breeze-plymouth-5.27.1.tar.xz";
+      sha256 = "1x4ws9zxq3lrrrl062p0wp5ys78pv3m8jvyp9gs5rmm294hwrddx";
+      name = "breeze-plymouth-5.27.1.tar.xz";
     };
   };
   discover = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/discover-5.27.0.tar.xz";
-      sha256 = "0qa9hz7fxf1c9wi5c1x5z345mac3d5prgxxvadv4285c0sxvqidz";
-      name = "discover-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/discover-5.27.1.tar.xz";
+      sha256 = "0705cz9sm8djgyjvplj65v2mv86j5hjkyiry00kcrmgvhv08psdv";
+      name = "discover-5.27.1.tar.xz";
     };
   };
   drkonqi = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/drkonqi-5.27.0.tar.xz";
-      sha256 = "015ivarw48ymsz06jbd2rdqvdmcww93r2msrmmfh7jrzszqh3dlg";
-      name = "drkonqi-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/drkonqi-5.27.1.tar.xz";
+      sha256 = "1j09pzf67jzvw01j82icv7g6y11hr6j9m5xdk1r0cmq1wig5y506";
+      name = "drkonqi-5.27.1.tar.xz";
     };
   };
   flatpak-kcm = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/flatpak-kcm-5.27.0.tar.xz";
-      sha256 = "0318p0pm79kzk4l1rc239h7a7kvswz9vy3kylznn561fazkn3lss";
-      name = "flatpak-kcm-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/flatpak-kcm-5.27.1.tar.xz";
+      sha256 = "1b4ljs5zf49kmyaqkjn2bi0p07hbxr9m6v2c0rns1qkmni0kr0hw";
+      name = "flatpak-kcm-5.27.1.tar.xz";
     };
   };
   kactivitymanagerd = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/kactivitymanagerd-5.27.0.tar.xz";
-      sha256 = "02k8il4sgl63rdkn63hhpsc6pymc9a5p4jv452fiw0vpf2zbj3sn";
-      name = "kactivitymanagerd-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/kactivitymanagerd-5.27.1.tar.xz";
+      sha256 = "1x10vn7dcnxyal1g8755f3v0hzrgqncarng6psh1z4lk2a2ahjic";
+      name = "kactivitymanagerd-5.27.1.tar.xz";
     };
   };
   kde-cli-tools = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/kde-cli-tools-5.27.0.tar.xz";
-      sha256 = "1w5cxbxwfnv5wl04jwchr14c6fx0yf3s3x98d18h87bd0vx3w48m";
-      name = "kde-cli-tools-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/kde-cli-tools-5.27.1.tar.xz";
+      sha256 = "05zbqqby15b2d2ys94zkzy8c9lylcbz7z9gkwwxfhimail3yr7s1";
+      name = "kde-cli-tools-5.27.1.tar.xz";
     };
   };
   kde-gtk-config = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/kde-gtk-config-5.27.0.tar.xz";
-      sha256 = "1bhqxnpgpj69jrfkn0znbnwp7r73gl6qb9xzi1pjj8cqb5bn5skg";
-      name = "kde-gtk-config-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/kde-gtk-config-5.27.1.tar.xz";
+      sha256 = "10f311ygvm9bj5c23kzrc3s9pyb82d0kfdfdpyxii44ndi9fgsfy";
+      name = "kde-gtk-config-5.27.1.tar.xz";
     };
   };
   kdecoration = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/kdecoration-5.27.0.tar.xz";
-      sha256 = "04vw9kyvwq5jg8pw85b96c3ahm8213pf4a03dm49hv1fdzslvjaf";
-      name = "kdecoration-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/kdecoration-5.27.1.tar.xz";
+      sha256 = "1bcprf2fijj459k73xk2j5yw4krwq770n8axxsckzv3a19a440rg";
+      name = "kdecoration-5.27.1.tar.xz";
     };
   };
   kdeplasma-addons = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/kdeplasma-addons-5.27.0.tar.xz";
-      sha256 = "19nr13aipfds1y5zr0a05wb55s7pdzqmpidmm7w9aaxxa5rbg623";
-      name = "kdeplasma-addons-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/kdeplasma-addons-5.27.1.tar.xz";
+      sha256 = "0k9ghh945p4ha1kykw9m67x3p83k6c01gjqds6v7l8hsylazfwb9";
+      name = "kdeplasma-addons-5.27.1.tar.xz";
     };
   };
   kgamma5 = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/kgamma5-5.27.0.tar.xz";
-      sha256 = "1dyfpwfadp2n83lcr3mak3n8h2cxgxs2hv35madah6zf78m5ldw5";
-      name = "kgamma5-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/kgamma5-5.27.1.tar.xz";
+      sha256 = "1rkr6546wlp5rqy9jibzkz3y24zp4ab2qxj2h2h61al0873566yp";
+      name = "kgamma5-5.27.1.tar.xz";
     };
   };
   khotkeys = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/khotkeys-5.27.0.tar.xz";
-      sha256 = "1xyy7511k6a1xlr63qq3qbk8wr1c12skmqzxliijv8q2b7b8dpiz";
-      name = "khotkeys-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/khotkeys-5.27.1.tar.xz";
+      sha256 = "1q1fd4d5258n5d20hmcwr3vv7miarhmsv1k3jv9d9facvagcr5dw";
+      name = "khotkeys-5.27.1.tar.xz";
     };
   };
   kinfocenter = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/kinfocenter-5.27.0.tar.xz";
-      sha256 = "0k9h4m0jzxdyqyfn9pam0ssmhj6lng0l8mn23r7yw6mqi1i01yvl";
-      name = "kinfocenter-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/kinfocenter-5.27.1.tar.xz";
+      sha256 = "0d06kjfm2lagpf4wjsbkv17nlq0i9k6ywyyyn2fclcqayif82i68";
+      name = "kinfocenter-5.27.1.tar.xz";
     };
   };
   kmenuedit = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/kmenuedit-5.27.0.tar.xz";
-      sha256 = "1jb5pjy6flar0hxy9avnryxjmvh0ixyxr7xjbzbwjfx6zzf40i62";
-      name = "kmenuedit-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/kmenuedit-5.27.1.tar.xz";
+      sha256 = "1r45rly95642k20fkn85rnnmpw6zwx4i0r0r0k9azjkp4akkhgg0";
+      name = "kmenuedit-5.27.1.tar.xz";
     };
   };
   kpipewire = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/kpipewire-5.27.0.tar.xz";
-      sha256 = "0mhpi16025bznxgp9lkg44rjxbm541yl39nj1rffpqh3bvhgw600";
-      name = "kpipewire-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/kpipewire-5.27.1.tar.xz";
+      sha256 = "0gdj3ii7wcx6xgsrv3z78jj6j7xmm83qs3fil1ha38d26d6ym0r1";
+      name = "kpipewire-5.27.1.tar.xz";
     };
   };
   kscreen = {
-    version = "5.27.0";
+    version = "5.27.1.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/kscreen-5.27.0.tar.xz";
-      sha256 = "043g0h2lk6k4xqfbma45m91wf93fm0v1vgf49ax6bqx9y3hvb1gw";
-      name = "kscreen-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/kscreen-5.27.1.1.tar.xz";
+      sha256 = "0i3xqxxzvmiq6awipkdn6mypgs7yl64j6nrgxk8vb6qfcgvq5z0d";
+      name = "kscreen-5.27.1.1.tar.xz";
     };
   };
   kscreenlocker = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/kscreenlocker-5.27.0.tar.xz";
-      sha256 = "0xvwlqh6knrj2l9asrkmv7fzwl5xbxm05pgimb9lk1bk67nr0xir";
-      name = "kscreenlocker-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/kscreenlocker-5.27.1.tar.xz";
+      sha256 = "023dpw0liplgnzj3d98n789s51l6sm978jz3z0gp47ym8nd7h1a9";
+      name = "kscreenlocker-5.27.1.tar.xz";
     };
   };
   ksshaskpass = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/ksshaskpass-5.27.0.tar.xz";
-      sha256 = "1p55lf47vznvvprs2wn5c7ccq4iy6cxkqqdl9di02rzj9rf81zbs";
-      name = "ksshaskpass-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/ksshaskpass-5.27.1.tar.xz";
+      sha256 = "1xvsji5fwgj3yqmlwivc2x7vncr38fpvr69bc6y9hfn20czm0pbw";
+      name = "ksshaskpass-5.27.1.tar.xz";
     };
   };
   ksystemstats = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/ksystemstats-5.27.0.tar.xz";
-      sha256 = "1vax9cq33gxv2qaz908bsckrvdpffl975ayliz72f6d2mhsx9r5i";
-      name = "ksystemstats-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/ksystemstats-5.27.1.tar.xz";
+      sha256 = "1wkzklfkd7xc55bvm8a205bpjz449nil0a8yw3iql01im7bnsj67";
+      name = "ksystemstats-5.27.1.tar.xz";
     };
   };
   kwallet-pam = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/kwallet-pam-5.27.0.tar.xz";
-      sha256 = "0kwlinn6xcxqrib4xc200c9dmbq0gk0hmh6ahzd0nvgng6g6bvw7";
-      name = "kwallet-pam-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/kwallet-pam-5.27.1.tar.xz";
+      sha256 = "1k6i5yjc31xhp2pijygx2qs74lr2lh231c9j2cvgxsijdrm18mk6";
+      name = "kwallet-pam-5.27.1.tar.xz";
     };
   };
   kwayland-integration = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/kwayland-integration-5.27.0.tar.xz";
-      sha256 = "0aml251n9amrjiyp6933iz245z3qr5lvpdyxsgnpzlvn652zyfqv";
-      name = "kwayland-integration-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/kwayland-integration-5.27.1.tar.xz";
+      sha256 = "0b3i3wr9gnh0hf23fldvgxj5mjjc1g22ki1l9x592xzsxzvlx2yk";
+      name = "kwayland-integration-5.27.1.tar.xz";
     };
   };
   kwin = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/kwin-5.27.0.tar.xz";
-      sha256 = "1g1rma3ks6i10dvqksa61fi0w0g87gbb73jjzkz0jicbs5823w9c";
-      name = "kwin-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/kwin-5.27.1.tar.xz";
+      sha256 = "1c74jna3lmbrny2v0wc4rlghr1mrd2a6566qqi71zsxib64nf79y";
+      name = "kwin-5.27.1.tar.xz";
     };
   };
   kwrited = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/kwrited-5.27.0.tar.xz";
-      sha256 = "15fxhk9dd0z9pfc99hsb9zqwish8wkbld8kgj8a1nzl5a2dnjnd3";
-      name = "kwrited-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/kwrited-5.27.1.tar.xz";
+      sha256 = "0j1vhzlf29s5i4hqb1mhakp5d9nkjbf2yx6az70n0ckwh999ljzm";
+      name = "kwrited-5.27.1.tar.xz";
     };
   };
   layer-shell-qt = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/layer-shell-qt-5.27.0.tar.xz";
-      sha256 = "1zs3p7fbw3yf24d2zy51pyjlxy9gxs8k78c481yck04sj8vlf3cw";
-      name = "layer-shell-qt-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/layer-shell-qt-5.27.1.tar.xz";
+      sha256 = "0244ixslr52ssv7wm1icdm67akw2v59z2p12wa1fbjd8nwg3fgsy";
+      name = "layer-shell-qt-5.27.1.tar.xz";
     };
   };
   libkscreen = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/libkscreen-5.27.0.tar.xz";
-      sha256 = "16b2j8gfgf12nxwm8pij41yl6ffcjh7h31rw54j6mlx2q7i5lq2h";
-      name = "libkscreen-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/libkscreen-5.27.1.tar.xz";
+      sha256 = "044p4ngnhjjxlc468hjb9758yrraslr36hrhj46cq24s5z42bxz3";
+      name = "libkscreen-5.27.1.tar.xz";
     };
   };
   libksysguard = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/libksysguard-5.27.0.tar.xz";
-      sha256 = "01lsf52kfzp6h964s1aifg4wlf52hba56wf66cq3vi05ghckfbb5";
-      name = "libksysguard-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/libksysguard-5.27.1.tar.xz";
+      sha256 = "0krgmjwy4kl03hqsylfvrs0q9d9h34w3w4aacan40s6xwldvjwhj";
+      name = "libksysguard-5.27.1.tar.xz";
     };
   };
   milou = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/milou-5.27.0.tar.xz";
-      sha256 = "1zs5n37crpqzbycjb5x239fs65wv2ghkx5m87sq65713rs7lmpbx";
-      name = "milou-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/milou-5.27.1.tar.xz";
+      sha256 = "1vis4f4c1qicdg2z01spv0h1dvqkfsdjw7bxmh9rwpa0vlv082ac";
+      name = "milou-5.27.1.tar.xz";
     };
   };
   oxygen = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/oxygen-5.27.0.tar.xz";
-      sha256 = "0vld1m3ac5z2z4k6vp8v5kzib094baj5ndwqvf6ryhyp9v7in3r0";
-      name = "oxygen-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/oxygen-5.27.1.tar.xz";
+      sha256 = "1p468lxmicnw4bn4svq58agmkvci5qkazjxkcjml2fsp79zw5r9j";
+      name = "oxygen-5.27.1.tar.xz";
     };
   };
   oxygen-sounds = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/oxygen-sounds-5.27.0.tar.xz";
-      sha256 = "08brv177p3hlqvkf7chy1s5i45vnbjsjxiqxmac8grfh9dgsjyk6";
-      name = "oxygen-sounds-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/oxygen-sounds-5.27.1.tar.xz";
+      sha256 = "0iqmd7xqv8hc5v254hmi1mzw9f9yimf442bjmp05w17k2chrdg83";
+      name = "oxygen-sounds-5.27.1.tar.xz";
     };
   };
   plank-player = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/plank-player-5.27.0.tar.xz";
-      sha256 = "0ng97dcpfvm5klwnqzc47rv8lwxj0cmidx3igzjgkrl23k4rcxy2";
-      name = "plank-player-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/plank-player-5.27.1.tar.xz";
+      sha256 = "1nii6hc3cphl3946ps5jnz6bfcjp2pwj4nnqsqk6gbpyyyfvp2fm";
+      name = "plank-player-5.27.1.tar.xz";
     };
   };
   plasma-bigscreen = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/plasma-bigscreen-5.27.0.tar.xz";
-      sha256 = "0c2zldcsfqklwv3lsw9fb7q39vsaq5lzxad3wqrhsphz8c8v6yxg";
-      name = "plasma-bigscreen-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/plasma-bigscreen-5.27.1.tar.xz";
+      sha256 = "17iiyh9mjyc09sqv0agg33ibiva3p8vgv3z735l0gxjqfh0zhnw7";
+      name = "plasma-bigscreen-5.27.1.tar.xz";
     };
   };
   plasma-browser-integration = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/plasma-browser-integration-5.27.0.tar.xz";
-      sha256 = "014fn47khppa7ay5sxcz43g81igbx6lpv19whc7p4ik3cp3rzk7i";
-      name = "plasma-browser-integration-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/plasma-browser-integration-5.27.1.tar.xz";
+      sha256 = "0150c7a9m0l8vx8dgm67acc6w4bnlbjcv6gazh9pbh7qh8rpy7ax";
+      name = "plasma-browser-integration-5.27.1.tar.xz";
     };
   };
   plasma-desktop = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/plasma-desktop-5.27.0.tar.xz";
-      sha256 = "0d52a4adjkyah6ab93153mp5af8338mipm9712i9xzylwf73100q";
-      name = "plasma-desktop-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/plasma-desktop-5.27.1.tar.xz";
+      sha256 = "0pf0zwhh952fclmq19jg6c80jmbmzin8qcqqhn9xfdgxjx970yrf";
+      name = "plasma-desktop-5.27.1.tar.xz";
     };
   };
   plasma-disks = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/plasma-disks-5.27.0.tar.xz";
-      sha256 = "1m7hh901p7h0ibj7pgsqhz6jkn07mnw7m1xgs6d43i1n7vnw9hlb";
-      name = "plasma-disks-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/plasma-disks-5.27.1.tar.xz";
+      sha256 = "0qxb0z6c52nalgg358355qwgqnb703n464ncsrwgma2jrq8d44dh";
+      name = "plasma-disks-5.27.1.tar.xz";
     };
   };
   plasma-firewall = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/plasma-firewall-5.27.0.tar.xz";
-      sha256 = "02haqjiim2qk77074likhvmj07120p7cr9lsxjsmhfc4f69wwkh2";
-      name = "plasma-firewall-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/plasma-firewall-5.27.1.tar.xz";
+      sha256 = "1cb6dgh86r2k2jnfk93yswyl9j53ak7hl25hdcbmmflwbdkc474x";
+      name = "plasma-firewall-5.27.1.tar.xz";
     };
   };
   plasma-integration = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/plasma-integration-5.27.0.tar.xz";
-      sha256 = "0ma6ig7gldl26pav4j1svcwxbpmgfq72q6nxzyysrgxzfyk93c1w";
-      name = "plasma-integration-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/plasma-integration-5.27.1.tar.xz";
+      sha256 = "1d00kch9a2bb5dyayxszrj3zydzfmbq1s3dpkqxc24nr2f9lxx87";
+      name = "plasma-integration-5.27.1.tar.xz";
     };
   };
   plasma-mobile = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/plasma-mobile-5.27.0.tar.xz";
-      sha256 = "14a68d6lxm3pfq8znzk0k0f4kq9wpgmmj0zqa5jfr1gapqyrdkmv";
-      name = "plasma-mobile-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/plasma-mobile-5.27.1.tar.xz";
+      sha256 = "009psgg5svgrl0jmzv4fp35vj07nswn2ajj3vmcmp6y4m96n8fn9";
+      name = "plasma-mobile-5.27.1.tar.xz";
     };
   };
   plasma-nano = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/plasma-nano-5.27.0.tar.xz";
-      sha256 = "0sc8fdbbwwn3a1gip31dvwb5pfdl1zk08i795yp5gfjc04kckxs1";
-      name = "plasma-nano-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/plasma-nano-5.27.1.tar.xz";
+      sha256 = "0s804r3sy0md2mn28zjj65zsnjb1sfbnda1003rgfh7brhfly53k";
+      name = "plasma-nano-5.27.1.tar.xz";
     };
   };
   plasma-nm = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/plasma-nm-5.27.0.tar.xz";
-      sha256 = "0p7vqw7nkwpy84lg5w5alkrkaisg56fwsrgvwb43mb54h5pfcd4f";
-      name = "plasma-nm-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/plasma-nm-5.27.1.tar.xz";
+      sha256 = "19d8dcfw9dw9fw4mcpx12fr8mdj178fb2a28zhpyz90mwgip1l97";
+      name = "plasma-nm-5.27.1.tar.xz";
     };
   };
   plasma-pa = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/plasma-pa-5.27.0.tar.xz";
-      sha256 = "0z3njcfr8y9y9025sdz28qvi9fc6vsndfb7zi1wacrrncjxg1wkl";
-      name = "plasma-pa-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/plasma-pa-5.27.1.tar.xz";
+      sha256 = "173xkab86n87hgp4xs7xd1q7qkk7vqcb53vh391vhplpg841k6dx";
+      name = "plasma-pa-5.27.1.tar.xz";
     };
   };
   plasma-remotecontrollers = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/plasma-remotecontrollers-5.27.0.tar.xz";
-      sha256 = "0q8wjr5qi97k4j5lm5wy35r78hf9cwa9sbj170xm5ni2rmdlsb14";
-      name = "plasma-remotecontrollers-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/plasma-remotecontrollers-5.27.1.tar.xz";
+      sha256 = "1x2rbd6y9hwyxwvzpk3rdlp0qq1zyr9m0gz3pr78gxkk5ncznj75";
+      name = "plasma-remotecontrollers-5.27.1.tar.xz";
     };
   };
   plasma-sdk = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/plasma-sdk-5.27.0.tar.xz";
-      sha256 = "0fqbpcw705yy0szbvvnf266bclv9l65v563kmcsryq31y7ji15iz";
-      name = "plasma-sdk-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/plasma-sdk-5.27.1.tar.xz";
+      sha256 = "18qy4wkxmnmngh3jimbk5px0alf451hvyiawk2xdrc848n6yjnmf";
+      name = "plasma-sdk-5.27.1.tar.xz";
     };
   };
   plasma-systemmonitor = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/plasma-systemmonitor-5.27.0.tar.xz";
-      sha256 = "139jyqvwykxc7pfrcrrsyks0jdg3ljw8hg7plqw5n2cd4slx6psx";
-      name = "plasma-systemmonitor-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/plasma-systemmonitor-5.27.1.tar.xz";
+      sha256 = "0r03dbh372f626rn4p8bfzsk1ralxn9ha7dag7dvjf92d4azy088";
+      name = "plasma-systemmonitor-5.27.1.tar.xz";
     };
   };
   plasma-tests = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/plasma-tests-5.27.0.tar.xz";
-      sha256 = "1ncsjiwlx73kc6xzlz1da8xdppw8q1al9k8lm6zj1qvf4mnb62kr";
-      name = "plasma-tests-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/plasma-tests-5.27.1.tar.xz";
+      sha256 = "0dc403xc929hfm2mb46x3hqr5518x0809dgbb01yfxwn0684g157";
+      name = "plasma-tests-5.27.1.tar.xz";
     };
   };
   plasma-thunderbolt = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/plasma-thunderbolt-5.27.0.tar.xz";
-      sha256 = "053xi6vjlavavxqcz5d0b78pnjmswqg0y5kq4r7pqkazj0829ca3";
-      name = "plasma-thunderbolt-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/plasma-thunderbolt-5.27.1.tar.xz";
+      sha256 = "08v7sdkllynfkw93qvaq4f4kgc188swbh5p839kzvp2xmlxqabyf";
+      name = "plasma-thunderbolt-5.27.1.tar.xz";
     };
   };
   plasma-vault = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/plasma-vault-5.27.0.tar.xz";
-      sha256 = "0i5m9jyvpv5rfwms75pw65c4x315lwby0cg7pab3dz2xsy82g2p8";
-      name = "plasma-vault-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/plasma-vault-5.27.1.tar.xz";
+      sha256 = "0inxkj50n2r52k9wyyznz5qr1y01v6s8wphf39ffk7rrccw9ah3f";
+      name = "plasma-vault-5.27.1.tar.xz";
     };
   };
   plasma-welcome = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/plasma-welcome-5.27.0.tar.xz";
-      sha256 = "00pr7bvx1accs1faw149r28qkkjdxmmib2a6m7asyn591pykzbyh";
-      name = "plasma-welcome-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/plasma-welcome-5.27.1.tar.xz";
+      sha256 = "1ay5jk30vihnk7lhxvlwdgz2wqbjh3a1vdiywazc5dxilvhqwg2b";
+      name = "plasma-welcome-5.27.1.tar.xz";
     };
   };
   plasma-workspace = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/plasma-workspace-5.27.0.tar.xz";
-      sha256 = "0fq71fhqn0lx88a7n8rw9jrwkcm720s2c2l1ry9035kmvz94w901";
-      name = "plasma-workspace-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/plasma-workspace-5.27.1.tar.xz";
+      sha256 = "00gyfp12jcaap1i7y8h4pp9jkjddhrwxqyds20bvgi0mh7bkr237";
+      name = "plasma-workspace-5.27.1.tar.xz";
     };
   };
   plasma-workspace-wallpapers = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/plasma-workspace-wallpapers-5.27.0.tar.xz";
-      sha256 = "1pyz1gnbg2n907yi4wlj9gq495145ww50z66q8ykgmix1yxwmjnz";
-      name = "plasma-workspace-wallpapers-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/plasma-workspace-wallpapers-5.27.1.tar.xz";
+      sha256 = "02cgabavzydfn52liqisdaxm1j6abpwk6n0cz5hcqvv574r6hb99";
+      name = "plasma-workspace-wallpapers-5.27.1.tar.xz";
     };
   };
   plymouth-kcm = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/plymouth-kcm-5.27.0.tar.xz";
-      sha256 = "1cbwpqfxlm0vc2hjllqbsy929my1pmmbmb15ggj9m7gmxc59fbaf";
-      name = "plymouth-kcm-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/plymouth-kcm-5.27.1.tar.xz";
+      sha256 = "150m73v1p5jwqm4piqzimm76abgf02mjvpl1pz0p8a4qppklq1fa";
+      name = "plymouth-kcm-5.27.1.tar.xz";
     };
   };
   polkit-kde-agent = {
-    version = "1-5.27.0";
+    version = "1-5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/polkit-kde-agent-1-5.27.0.tar.xz";
-      sha256 = "0mihvr8w9rlqvsh2g19r3zrxp3shaiwlmjcx2w3lx4swiysnyps1";
-      name = "polkit-kde-agent-1-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/polkit-kde-agent-1-5.27.1.tar.xz";
+      sha256 = "1chs9z51dr6dcfcxnvcv06z0ql5rm5xl36i54sxhwi41dkpgybbc";
+      name = "polkit-kde-agent-1-5.27.1.tar.xz";
     };
   };
   powerdevil = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/powerdevil-5.27.0.tar.xz";
-      sha256 = "0gdp2zsx761zkl4r4pj799x6q5jw0yzsljgx5p9cmrl4pvxb89rg";
-      name = "powerdevil-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/powerdevil-5.27.1.tar.xz";
+      sha256 = "09sflq629mfcqm92pa442qv2a3xnc4h1rxcm3px4c48c2halpdjk";
+      name = "powerdevil-5.27.1.tar.xz";
     };
   };
   qqc2-breeze-style = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/qqc2-breeze-style-5.27.0.tar.xz";
-      sha256 = "14aw06dvpqjglm4y0230b3yy2fg3z427ff87f9xn8f96603c8447";
-      name = "qqc2-breeze-style-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/qqc2-breeze-style-5.27.1.tar.xz";
+      sha256 = "03gig61n3s5hg5sc01g35h9mxvhx25qsvlrkkq2px4qs7240ipfr";
+      name = "qqc2-breeze-style-5.27.1.tar.xz";
     };
   };
   sddm-kcm = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/sddm-kcm-5.27.0.tar.xz";
-      sha256 = "1kdb5jyv4lrx02bjyzyaakq4ip4z095sfcipgipgc0w2ayicf1np";
-      name = "sddm-kcm-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/sddm-kcm-5.27.1.tar.xz";
+      sha256 = "04j9awyqlicdfsim60zs5n0mmsk3jd6ihxv34di41x850rmcz2gi";
+      name = "sddm-kcm-5.27.1.tar.xz";
     };
   };
   systemsettings = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/systemsettings-5.27.0.tar.xz";
-      sha256 = "0smsv1kr9c5d7ypi74hvp3hrckk41p62ddhvjvlxw44qvykby597";
-      name = "systemsettings-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/systemsettings-5.27.1.tar.xz";
+      sha256 = "16hpgqgszy05dah0c77amvlc7c5z53drcanj10l02znk7nh97ccy";
+      name = "systemsettings-5.27.1.tar.xz";
     };
   };
   xdg-desktop-portal-kde = {
-    version = "5.27.0";
+    version = "5.27.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.0/xdg-desktop-portal-kde-5.27.0.tar.xz";
-      sha256 = "069fsw47v7p63m05rf2pxllxw7f4agclndvxccyrjyvsv12hrmbh";
-      name = "xdg-desktop-portal-kde-5.27.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.1/xdg-desktop-portal-kde-5.27.1.tar.xz";
+      sha256 = "0ig1xvfwfnvgp5fq4ac520wznllbg78bwaac9vsz4jwflv70axdh";
+      name = "xdg-desktop-portal-kde-5.27.1.tar.xz";
     };
   };
 }
