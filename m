From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] plasma5: 5.26.1 -> 5.26.2
Date: Thu, 27 Oct 2022 05:46:38 +0000
Message-ID: <198010.patch.514e8397afdf@nixpkgs.nixlore.dev>
In-Reply-To: <198010@nixpkgs.nixlore.dev>
References: <198010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198010/commits/514e8397afdfd592e565947c2ff1a2b80350f543
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KDE Plasma 5.26.2, Bugfix Release for October
https://kde.org/announcements/plasma/5/5.26.2/
---
 pkgs/desktops/plasma-5/fetch.sh |   2 +-
 pkgs/desktops/plasma-5/srcs.nix | 464 ++++++++++++++++----------------
 2 files changed, 233 insertions(+), 233 deletions(-)

diff --git a/pkgs/desktops/plasma-5/fetch.sh b/pkgs/desktops/plasma-5/fetch.sh
index afa3c3c44554..2536cf52d71c 100644
--- a/pkgs/desktops/plasma-5/fetch.sh
+++ b/pkgs/desktops/plasma-5/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/plasma/5.26.1/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/plasma/5.26.2/ -A '*.tar.xz' )
diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
index 2fba00e6adc9..68598128986f 100644
--- a/pkgs/desktops/plasma-5/srcs.nix
+++ b/pkgs/desktops/plasma-5/srcs.nix
@@ -4,467 +4,467 @@
 
 {
   aura-browser = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/aura-browser-5.26.1.tar.xz";
-      sha256 = "16phw9v5xa9ywf549l3biqmjq47x6dr2myvf0qjpfzf1wv0vgk3q";
-      name = "aura-browser-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/aura-browser-5.26.2.tar.xz";
+      sha256 = "04kxvw89hq39b3smjhbvlxd4mzlh8y18vw7132m8ign9jkfzrvzx";
+      name = "aura-browser-5.26.2.tar.xz";
     };
   };
   bluedevil = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/bluedevil-5.26.1.tar.xz";
-      sha256 = "0s7j76q0fzvpy7qaaclxw5bzwfyjzh0gg6wsm0kjbpfcr09mnl64";
-      name = "bluedevil-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/bluedevil-5.26.2.tar.xz";
+      sha256 = "1q6szqs0asdl4s7q24pkm49nhf0dvpa0sfnhpfczk7bkyf83i64r";
+      name = "bluedevil-5.26.2.tar.xz";
     };
   };
   breeze = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/breeze-5.26.1.tar.xz";
-      sha256 = "0l38wyjgmz9a3iyg8n96l8s0qa22bwv3mla1dwjk5kx4mdayq3wv";
-      name = "breeze-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/breeze-5.26.2.tar.xz";
+      sha256 = "1rbdb3sqb3im2kbyjmjplv9dn7i060f1a4nzpa2zg4pym647pljx";
+      name = "breeze-5.26.2.tar.xz";
     };
   };
   breeze-grub = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/breeze-grub-5.26.1.tar.xz";
-      sha256 = "0640g2g8pwsvqaypvv33s25lxxymc2gvciw9l7hdjbgfci0v5vf0";
-      name = "breeze-grub-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/breeze-grub-5.26.2.tar.xz";
+      sha256 = "0dzk17kn85bbzld0pyjpxcrmyhdfnnccaa05zhq5dnwfa8zfkjk7";
+      name = "breeze-grub-5.26.2.tar.xz";
     };
   };
   breeze-gtk = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/breeze-gtk-5.26.1.tar.xz";
-      sha256 = "1ppvp6ji9mzz2wd3im12zagj1ak300psrgngjy5zzmrqspnfdny6";
-      name = "breeze-gtk-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/breeze-gtk-5.26.2.tar.xz";
+      sha256 = "1a50jm321jrn2ydsb23b21pzzfwdp5wr0apl7qsqylrc619nfn21";
+      name = "breeze-gtk-5.26.2.tar.xz";
     };
   };
   breeze-plymouth = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/breeze-plymouth-5.26.1.tar.xz";
-      sha256 = "0cg2q94jqnp6n85hsdyz2r743gk5vnb8mfqjfdyrdim7ma9w83wp";
-      name = "breeze-plymouth-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/breeze-plymouth-5.26.2.tar.xz";
+      sha256 = "0xdxv81zav72dpy0hkbf4jvsgk53ack3y21qpxjjr1xxmh592mmi";
+      name = "breeze-plymouth-5.26.2.tar.xz";
     };
   };
   discover = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/discover-5.26.1.tar.xz";
-      sha256 = "0whsgyx00bq37sfi46r350c39p54yc5qxsrz91bv2dmkp897m82a";
-      name = "discover-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/discover-5.26.2.tar.xz";
+      sha256 = "0znmyfdifx6k2d0d798bb6fx446qjjsng2m8q938xrnw0bapd48x";
+      name = "discover-5.26.2.tar.xz";
     };
   };
   drkonqi = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/drkonqi-5.26.1.tar.xz";
-      sha256 = "1xq39458a2pg32pm3niv2c8jh7jr9gx8fi60zfg22lqsl0xicxis";
-      name = "drkonqi-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/drkonqi-5.26.2.tar.xz";
+      sha256 = "07ww27qjxn4h6x58y3mz2bdfxfh11ypg0kc45zy7zbn2fn4lp80g";
+      name = "drkonqi-5.26.2.tar.xz";
     };
   };
   kactivitymanagerd = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/kactivitymanagerd-5.26.1.tar.xz";
-      sha256 = "1a2pqaicg1zd0cbr94ipjb0bbcrvpbg4jcvd7f061yh14agh32mq";
-      name = "kactivitymanagerd-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/kactivitymanagerd-5.26.2.tar.xz";
+      sha256 = "1fxix3mfn966ah3q838pf8yh6x3z4grk4xnw1471jr1fkxi7vhfy";
+      name = "kactivitymanagerd-5.26.2.tar.xz";
     };
   };
   kde-cli-tools = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/kde-cli-tools-5.26.1.tar.xz";
-      sha256 = "0n0dzi7g8jkk2rmcp4z9jyj5s321kfdaacmqr5hffj8f5mz0hrjs";
-      name = "kde-cli-tools-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/kde-cli-tools-5.26.2.tar.xz";
+      sha256 = "0vwcxrdhqqdmbk56d6r9y83fms3zbqcps9spqpnvxsksz51p7079";
+      name = "kde-cli-tools-5.26.2.tar.xz";
     };
   };
   kde-gtk-config = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/kde-gtk-config-5.26.1.tar.xz";
-      sha256 = "1zy0ddfzkmd9z0ahkvbvxl3gz5k620digfqk7a1pfq1cqc3mypln";
-      name = "kde-gtk-config-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/kde-gtk-config-5.26.2.tar.xz";
+      sha256 = "0fv2n9n4bsffzz1864cbp1nww9gijx7pi1l5rr0p27dz3mcp403q";
+      name = "kde-gtk-config-5.26.2.tar.xz";
     };
   };
   kdecoration = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/kdecoration-5.26.1.tar.xz";
-      sha256 = "0jw5xsl9vipirj864015xv0pj7szg4ppn10ppmmym8h5h4gi5k41";
-      name = "kdecoration-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/kdecoration-5.26.2.tar.xz";
+      sha256 = "1dcy4a2pbn9m17paxdpmmca2bbqrj6jqgjmnvmb1bp75j8lpwrl1";
+      name = "kdecoration-5.26.2.tar.xz";
     };
   };
   kdeplasma-addons = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/kdeplasma-addons-5.26.1.tar.xz";
-      sha256 = "1209s0hlr6vpdivg9iixh2dnl3wydz0xi0wjzh64a0niq8vi11an";
-      name = "kdeplasma-addons-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/kdeplasma-addons-5.26.2.tar.xz";
+      sha256 = "01lfr2q2qj3rnl97bg3ndd1nb442jkb9j3vwvw3kyrds40vzb5l7";
+      name = "kdeplasma-addons-5.26.2.tar.xz";
     };
   };
   kgamma5 = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/kgamma5-5.26.1.tar.xz";
-      sha256 = "1kvzh3izz0rr7nc7vhyvwamdmxzlnf8kdyaf0yzqin0h953y1pix";
-      name = "kgamma5-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/kgamma5-5.26.2.tar.xz";
+      sha256 = "1akvdans47h7a2knfpvzqb5a6nyyr3fakf93afijnwj0ijdmp74c";
+      name = "kgamma5-5.26.2.tar.xz";
     };
   };
   khotkeys = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/khotkeys-5.26.1.tar.xz";
-      sha256 = "0ypjrbjrbi1g9dj4mwrw712xzar20263wprsh3ih19kazpd1ihgn";
-      name = "khotkeys-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/khotkeys-5.26.2.tar.xz";
+      sha256 = "0c2nnkd3c2mbkpl9dj1hq3rf6qkb4jdcv27vwsrx843aavgdhlpz";
+      name = "khotkeys-5.26.2.tar.xz";
     };
   };
   kinfocenter = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/kinfocenter-5.26.1.tar.xz";
-      sha256 = "0prl6z9b3nna13ynkh87w4rfv4j9pw0scsgknwninq55pgjx5hy0";
-      name = "kinfocenter-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/kinfocenter-5.26.2.tar.xz";
+      sha256 = "0axhrq5db92na5pg9v4rx0hqas4b2915lk4vlzg3mlwfvwldy0d2";
+      name = "kinfocenter-5.26.2.tar.xz";
     };
   };
   kmenuedit = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/kmenuedit-5.26.1.tar.xz";
-      sha256 = "1xisb06ip243jz9giynil13nsf85s7hq5m2ww9n5dxzypm3iydrq";
-      name = "kmenuedit-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/kmenuedit-5.26.2.tar.xz";
+      sha256 = "1blk6j0464wrzq59cdr32b1li920r5lqbpihicxmq4d19s5pj6rz";
+      name = "kmenuedit-5.26.2.tar.xz";
     };
   };
   kpipewire = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/kpipewire-5.26.1.tar.xz";
-      sha256 = "1mqirqfaw1ndacc9n494z8npmnl12841l6w0vdjp3x0pqayfbji7";
-      name = "kpipewire-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/kpipewire-5.26.2.tar.xz";
+      sha256 = "10qh38j3krgs16qidyzg65hmxlmmajfkx0csccs7hfazmh6mihny";
+      name = "kpipewire-5.26.2.tar.xz";
     };
   };
   kscreen = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/kscreen-5.26.1.tar.xz";
-      sha256 = "1vmxvn36qipxgb8z1nmprxcxb6w8d2s8gpw13b2826hrvzxqvl2i";
-      name = "kscreen-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/kscreen-5.26.2.tar.xz";
+      sha256 = "047f5w9z1ka7ckr2q3ssii7bs9i81iyvmx45qi54jz3issbgdr3g";
+      name = "kscreen-5.26.2.tar.xz";
     };
   };
   kscreenlocker = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/kscreenlocker-5.26.1.tar.xz";
-      sha256 = "0zc6fr7qyz9y02p1fkv088vljhhblfdafmqbxbhv2283vyf5ncfy";
-      name = "kscreenlocker-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/kscreenlocker-5.26.2.tar.xz";
+      sha256 = "12bw3sqxmc3f909w81mkxm7sfx6pi27998rdk39abrav17r5khyi";
+      name = "kscreenlocker-5.26.2.tar.xz";
     };
   };
   ksshaskpass = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/ksshaskpass-5.26.1.tar.xz";
-      sha256 = "0mx25pcb02jcvbh8mxs7rl4wqh3sdnrgl3jphp43qd0s4ajg3xdk";
-      name = "ksshaskpass-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/ksshaskpass-5.26.2.tar.xz";
+      sha256 = "11gh9m7pqnm0clrv3gvnrcgp7ivmjzmm696wnh0xq9g3zxi1wz85";
+      name = "ksshaskpass-5.26.2.tar.xz";
     };
   };
   ksystemstats = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/ksystemstats-5.26.1.tar.xz";
-      sha256 = "1kxdy27rb9bb2i07kiw5yz8fzjsp21kjng5d6qk27dhh8igm7yr7";
-      name = "ksystemstats-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/ksystemstats-5.26.2.tar.xz";
+      sha256 = "0xak1wrb2mc59r7cv4dpkafa6pllra4q4ajwpdzmmdmf32rbwabi";
+      name = "ksystemstats-5.26.2.tar.xz";
     };
   };
   kwallet-pam = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/kwallet-pam-5.26.1.tar.xz";
-      sha256 = "0c3kvw7q780yd0lqvbxkvr087wmxv02bdk69a9gp0m8lkrqisacm";
-      name = "kwallet-pam-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/kwallet-pam-5.26.2.tar.xz";
+      sha256 = "1js6ay4zq0vfm3d6cw6zd7avyf1ii4k9ib1g2r6pxm84rl2b3x28";
+      name = "kwallet-pam-5.26.2.tar.xz";
     };
   };
   kwayland-integration = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/kwayland-integration-5.26.1.tar.xz";
-      sha256 = "09c0f14qihrl7126b1ppf9k7mlvgfa031ypjwj1ylq6iz2s101vl";
-      name = "kwayland-integration-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/kwayland-integration-5.26.2.tar.xz";
+      sha256 = "1nfmpfbkd3zxlz60n63zgmir83qqx5alrk53293vq4w7hin2hilf";
+      name = "kwayland-integration-5.26.2.tar.xz";
     };
   };
   kwin = {
-    version = "5.26.1";
+    version = "5.26.2.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/kwin-5.26.1.tar.xz";
-      sha256 = "18vzizmnmgfn57yc0h00mwbhr6i4zbckxw34xa01f6d4mnvw9b63";
-      name = "kwin-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/kwin-5.26.2.1.tar.xz";
+      sha256 = "0r1kby1g82spirhli88vjbb01a3xwqxgd2svhf78yp7q4q9957kw";
+      name = "kwin-5.26.2.1.tar.xz";
     };
   };
   kwrited = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/kwrited-5.26.1.tar.xz";
-      sha256 = "17al2apif992mdqxil9qsa6ya5bi0d17i9pr9sbxcyncn87i8fh7";
-      name = "kwrited-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/kwrited-5.26.2.tar.xz";
+      sha256 = "14n5j04946r2fvwflyxiyari6iv144mgl3jxj8rrqxa6xs2mw090";
+      name = "kwrited-5.26.2.tar.xz";
     };
   };
   layer-shell-qt = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/layer-shell-qt-5.26.1.tar.xz";
-      sha256 = "155l9nqjxg3hkis51f6m4mjzzy5bvidx4g0qn4ggwxa2ybd8waa8";
-      name = "layer-shell-qt-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/layer-shell-qt-5.26.2.tar.xz";
+      sha256 = "0ll4f0ddkh8c4bpb21hzgy15hrzzil09ls1fd3frs4y51i4f4pcz";
+      name = "layer-shell-qt-5.26.2.tar.xz";
     };
   };
   libkscreen = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/libkscreen-5.26.1.tar.xz";
-      sha256 = "09i5qwm13lsdw3kag91zq3ycxc14488lnk27vad55qmh4ys7nkys";
-      name = "libkscreen-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/libkscreen-5.26.2.tar.xz";
+      sha256 = "198jvlmai0knxbklr85kykhzzqny8gk2vyq61p7vhkmlx2fpbfis";
+      name = "libkscreen-5.26.2.tar.xz";
     };
   };
   libksysguard = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/libksysguard-5.26.1.tar.xz";
-      sha256 = "180zdan1vs41j8n29qv10fs8yq1nm1m9pd0v99aqcd0v6aqf2x8p";
-      name = "libksysguard-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/libksysguard-5.26.2.tar.xz";
+      sha256 = "0h3b5dsycdqbxv9jl5bdwbgsx7fnp4lmv5kd968sybqmnhx5cbds";
+      name = "libksysguard-5.26.2.tar.xz";
     };
   };
   milou = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/milou-5.26.1.tar.xz";
-      sha256 = "1nxwf8wcbk9kklx3ccfafklil07y5n8jrshvabwrff993wd6w43p";
-      name = "milou-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/milou-5.26.2.tar.xz";
+      sha256 = "0bc1ji99qxwakpw8cpx46hpgy6m7g85dffmhssm5xn6yl94jsxy0";
+      name = "milou-5.26.2.tar.xz";
     };
   };
   oxygen = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/oxygen-5.26.1.tar.xz";
-      sha256 = "00jvb089lq7vqz387bsgdwi30mabpg4w8di2jn8jsiy4xmvcjy5s";
-      name = "oxygen-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/oxygen-5.26.2.tar.xz";
+      sha256 = "0slsbd9k39v01vm50k4skn7wcff753x1ilrmsw8mf1wvna018x3x";
+      name = "oxygen-5.26.2.tar.xz";
     };
   };
   oxygen-sounds = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/oxygen-sounds-5.26.1.tar.xz";
-      sha256 = "1dfhdsz9k1r1dlsws50fnblag3h0z6jd0xl3za87qnrgrgnvc3l3";
-      name = "oxygen-sounds-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/oxygen-sounds-5.26.2.tar.xz";
+      sha256 = "1yg4awf53j5vx5kx3mhj9rafmkalx406xac3xq8qbxgp4pl6h58d";
+      name = "oxygen-sounds-5.26.2.tar.xz";
     };
   };
   plank-player = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/plank-player-5.26.1.tar.xz";
-      sha256 = "1qg0psgklvz3dwkn4lhhy8a49vvqkzkz2k2fj7g7yhizh73y2nmy";
-      name = "plank-player-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/plank-player-5.26.2.tar.xz";
+      sha256 = "1wah5m9qsv0wj2dc9c5q51fhp8a43bfnah33gh52yjhrdks235hq";
+      name = "plank-player-5.26.2.tar.xz";
     };
   };
   plasma-bigscreen = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/plasma-bigscreen-5.26.1.tar.xz";
-      sha256 = "1hl9828f5rc4vpkc9ykxa5cips7im3l98z9ar22x3la99n1z172y";
-      name = "plasma-bigscreen-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/plasma-bigscreen-5.26.2.tar.xz";
+      sha256 = "1ir53s062rfdvdgdb2ir01qzhdvyq87qlhwihzz5f8zkf2w2hzhn";
+      name = "plasma-bigscreen-5.26.2.tar.xz";
     };
   };
   plasma-browser-integration = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/plasma-browser-integration-5.26.1.tar.xz";
-      sha256 = "0qz8w1mqjsbi65snppppddcqxfzadiprk86cvwqqna0psq9xlhcn";
-      name = "plasma-browser-integration-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/plasma-browser-integration-5.26.2.tar.xz";
+      sha256 = "1llqqybz6bkqqpqpbmgmbf3diqvgf81axzhnwwxzid8m5akyjbf9";
+      name = "plasma-browser-integration-5.26.2.tar.xz";
     };
   };
   plasma-desktop = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/plasma-desktop-5.26.1.tar.xz";
-      sha256 = "0diaff7qhm33h9fvd7mm1s8q2rar8q5yj8b664qbhlykg59gqsay";
-      name = "plasma-desktop-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/plasma-desktop-5.26.2.tar.xz";
+      sha256 = "00f26lb2ssp2smqr20900326i8sbhn3wg5m18v8bah9w3wlzwk3z";
+      name = "plasma-desktop-5.26.2.tar.xz";
     };
   };
   plasma-disks = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/plasma-disks-5.26.1.tar.xz";
-      sha256 = "0aaf6h43bqisiclw2qb8lzjhy472zdhqvx44y606i34crr7c5fl8";
-      name = "plasma-disks-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/plasma-disks-5.26.2.tar.xz";
+      sha256 = "0lsa01ycywjklvp51sbrv5rc43w9c1d0mackwdnjhxpzgdwwjvjc";
+      name = "plasma-disks-5.26.2.tar.xz";
     };
   };
   plasma-firewall = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/plasma-firewall-5.26.1.tar.xz";
-      sha256 = "0ahjh75bfa54slia8qsfs5dxk1k6bfijzdx1xpwq7y3k50mmbhs8";
-      name = "plasma-firewall-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/plasma-firewall-5.26.2.tar.xz";
+      sha256 = "1mqd70m5ydb9kccgzqa85pxx7sxqwkg3y8wx8kpqly64qyn360ig";
+      name = "plasma-firewall-5.26.2.tar.xz";
     };
   };
   plasma-integration = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/plasma-integration-5.26.1.tar.xz";
-      sha256 = "02zjvh582k67xgnw13i1yn13d6dj1d5dq065l84wcxbqh943qxqx";
-      name = "plasma-integration-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/plasma-integration-5.26.2.tar.xz";
+      sha256 = "0i1vxmadwanv1q0jn0jqpcza6bghbbs6cr9hvc8m1z2rldzxbyhi";
+      name = "plasma-integration-5.26.2.tar.xz";
     };
   };
   plasma-mobile = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/plasma-mobile-5.26.1.tar.xz";
-      sha256 = "1gcbyxf3m6rsv42qbbsz719wkwx33vgkcf70cgnbmkdk710qvx23";
-      name = "plasma-mobile-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/plasma-mobile-5.26.2.tar.xz";
+      sha256 = "188zkg15qhqvgpl3qa0ddpzbhhh40v8f1nqmj3s12cv1cy2a1r63";
+      name = "plasma-mobile-5.26.2.tar.xz";
     };
   };
   plasma-nano = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/plasma-nano-5.26.1.tar.xz";
-      sha256 = "1f9c6gjmxg3bdcjifwm0r6bcklkzqlii02z3hmpnz5v1dh77xs48";
-      name = "plasma-nano-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/plasma-nano-5.26.2.tar.xz";
+      sha256 = "195mkjmdpsfpv14194cmry9cx779p89if38j91avaf21ckhbbdvy";
+      name = "plasma-nano-5.26.2.tar.xz";
     };
   };
   plasma-nm = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/plasma-nm-5.26.1.tar.xz";
-      sha256 = "1zxqd8fizdm0kcljcs8q94mik4bm541c20lf6r2iq3ywxg6pd62i";
-      name = "plasma-nm-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/plasma-nm-5.26.2.tar.xz";
+      sha256 = "0qgb65bmiw6arhgdswk6ljawb5g4j7j5rr10ph5bahhgy3gggfpx";
+      name = "plasma-nm-5.26.2.tar.xz";
     };
   };
   plasma-pa = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/plasma-pa-5.26.1.tar.xz";
-      sha256 = "0hpvli0s6cm6lbcjqw24vaqwpzih76lyqkvb1vjb5cyhx3sg3x4a";
-      name = "plasma-pa-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/plasma-pa-5.26.2.tar.xz";
+      sha256 = "02qjpwyjsz22j57p3mcf8dnc1akcrb8na5zrk8a7w6bmpjk1qx3f";
+      name = "plasma-pa-5.26.2.tar.xz";
     };
   };
   plasma-remotecontrollers = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/plasma-remotecontrollers-5.26.1.tar.xz";
-      sha256 = "19phan3vcvvb46g4jakfgz6dmqw46zh1x6g84acm9bjac8hyzq45";
-      name = "plasma-remotecontrollers-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/plasma-remotecontrollers-5.26.2.tar.xz";
+      sha256 = "147i8wn8wpjw1gialmxpq2gd2vgdrk6dxd5s2xa447ix2ni7spvs";
+      name = "plasma-remotecontrollers-5.26.2.tar.xz";
     };
   };
   plasma-sdk = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/plasma-sdk-5.26.1.tar.xz";
-      sha256 = "0hkhc5ria6wp0agfjzfxq65jx32554i4j73w7qzalrn7d666g2ci";
-      name = "plasma-sdk-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/plasma-sdk-5.26.2.tar.xz";
+      sha256 = "037i9zmi4db65sfj0jlsbjd1rskbv8vmnzpkh9x9lhizr59smawq";
+      name = "plasma-sdk-5.26.2.tar.xz";
     };
   };
   plasma-systemmonitor = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/plasma-systemmonitor-5.26.1.tar.xz";
-      sha256 = "1y6wrmjq1p6l6n4627lj3f597crpxdkl8brazv9qc2gvd100m4j6";
-      name = "plasma-systemmonitor-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/plasma-systemmonitor-5.26.2.tar.xz";
+      sha256 = "08kbix3cvgvjww7rn3pch9v23brmhk3dmibw9s1cylh5wkfpdqfy";
+      name = "plasma-systemmonitor-5.26.2.tar.xz";
     };
   };
   plasma-tests = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/plasma-tests-5.26.1.tar.xz";
-      sha256 = "0l597ib95397vbgsb99gpw0m2qa2xwyq5l3940wnl0y61sh7n769";
-      name = "plasma-tests-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/plasma-tests-5.26.2.tar.xz";
+      sha256 = "0fpn71gws68qffgj052wcmslg4kg4a8pkasi8i51dmjflggvdcpp";
+      name = "plasma-tests-5.26.2.tar.xz";
     };
   };
   plasma-thunderbolt = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/plasma-thunderbolt-5.26.1.tar.xz";
-      sha256 = "08kw6rbz9s7f5nzpcy553lljk0qj53csliwms8v6f0klxippjg3f";
-      name = "plasma-thunderbolt-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/plasma-thunderbolt-5.26.2.tar.xz";
+      sha256 = "00nxizzwscihfzqwf7yha93zal27i4bgq7kk9jsriipmwws81v47";
+      name = "plasma-thunderbolt-5.26.2.tar.xz";
     };
   };
   plasma-vault = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/plasma-vault-5.26.1.tar.xz";
-      sha256 = "0qx15jxf2ghcv0mn48198z4j5h923cggcby748xw9j10b1v09wif";
-      name = "plasma-vault-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/plasma-vault-5.26.2.tar.xz";
+      sha256 = "0v0cjdm79za4zk8yrs2yqzjn19n7cxfj14vr4lg2dj79dawjb0a9";
+      name = "plasma-vault-5.26.2.tar.xz";
     };
   };
   plasma-workspace = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/plasma-workspace-5.26.1.tar.xz";
-      sha256 = "0rlg1ah8nzzp8szf1n61598qg64i7chmwaqvj9pf914px7chj1yw";
-      name = "plasma-workspace-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/plasma-workspace-5.26.2.tar.xz";
+      sha256 = "0jzq5j8w94yd5nqvv66vcx6dhbh77qna2sijmv2xr6nlcvhdzs9j";
+      name = "plasma-workspace-5.26.2.tar.xz";
     };
   };
   plasma-workspace-wallpapers = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/plasma-workspace-wallpapers-5.26.1.tar.xz";
-      sha256 = "1l4ac3g5k73m7lqa04iwd1qkkdvd6bsvjpafz0nip6z0c7ywskg2";
-      name = "plasma-workspace-wallpapers-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/plasma-workspace-wallpapers-5.26.2.tar.xz";
+      sha256 = "1kjy4i7i7lyj9i5cpd28fp5p8gs7sfnvxnlw7wbg3w11hn3bq3pf";
+      name = "plasma-workspace-wallpapers-5.26.2.tar.xz";
     };
   };
   plymouth-kcm = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/plymouth-kcm-5.26.1.tar.xz";
-      sha256 = "093rb9ajr8d9s4phvg181bn410rc5qcm29nf3mzldqfznvwigks8";
-      name = "plymouth-kcm-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/plymouth-kcm-5.26.2.tar.xz";
+      sha256 = "0hdrj61n3gqah0hhgnxwb53qbivgqhz26g6bmsq8ns6xpl4n179q";
+      name = "plymouth-kcm-5.26.2.tar.xz";
     };
   };
   polkit-kde-agent = {
-    version = "1-5.26.1";
+    version = "1-5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/polkit-kde-agent-1-5.26.1.tar.xz";
-      sha256 = "0p7jm2ijjasjc44bz0kqqil1vsgnl70fj8xpshcm5vdy90s4b9l6";
-      name = "polkit-kde-agent-1-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/polkit-kde-agent-1-5.26.2.tar.xz";
+      sha256 = "036jrvkcj6cbpb9zbjpj5ajprlbd5ks6yj16qlq1m2f2gapds33j";
+      name = "polkit-kde-agent-1-5.26.2.tar.xz";
     };
   };
   powerdevil = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/powerdevil-5.26.1.tar.xz";
-      sha256 = "0qx5c0hr0l038c0n6v4i4vf35i1lpjsbnapghl5a7w6mi7jlfv4l";
-      name = "powerdevil-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/powerdevil-5.26.2.tar.xz";
+      sha256 = "003r8g9in4qm2mjbdwbnmc3a04y9s5wkng1l211xj1b6dq7mb354";
+      name = "powerdevil-5.26.2.tar.xz";
     };
   };
   qqc2-breeze-style = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/qqc2-breeze-style-5.26.1.tar.xz";
-      sha256 = "1yr0rrsqd5lxmplk78jhpw42cpv4jhn1xjlsxyz9lhriq12b2xrs";
-      name = "qqc2-breeze-style-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/qqc2-breeze-style-5.26.2.tar.xz";
+      sha256 = "0am38p1xmi4amc38g0ra361b0bi5wr5qvhpfjsdx23qnigdfq31s";
+      name = "qqc2-breeze-style-5.26.2.tar.xz";
     };
   };
   sddm-kcm = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/sddm-kcm-5.26.1.tar.xz";
-      sha256 = "0gy5b9904xqw22gy4d8z27953vz32k39smp3vn7h1zqx9h1wr5d4";
-      name = "sddm-kcm-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/sddm-kcm-5.26.2.tar.xz";
+      sha256 = "0wbajgflnm46jf3gkk7gbrrw11rkagi525vwa8rvcxdh7ll2h1w3";
+      name = "sddm-kcm-5.26.2.tar.xz";
     };
   };
   systemsettings = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/systemsettings-5.26.1.tar.xz";
-      sha256 = "0dia2inxrqwdrg3ss8l6l7basd7m9bc8rpkhy7sydrxvx9ps5a2p";
-      name = "systemsettings-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/systemsettings-5.26.2.tar.xz";
+      sha256 = "03f9g8wiikvpyzanzr6arx8021prn2q2jydq2vj3cy6ap5wrkn29";
+      name = "systemsettings-5.26.2.tar.xz";
     };
   };
   xdg-desktop-portal-kde = {
-    version = "5.26.1";
+    version = "5.26.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.1/xdg-desktop-portal-kde-5.26.1.tar.xz";
-      sha256 = "0n1jvk37ai0rqc43511zhfn4f8gx6adrfwplg8mp7i2m3j18d85a";
-      name = "xdg-desktop-portal-kde-5.26.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.2/xdg-desktop-portal-kde-5.26.2.tar.xz";
+      sha256 = "0wswmpn176gciv3liqx5fa9cbh2ig5vnz6275bxyqc9clx810drn";
+      name = "xdg-desktop-portal-kde-5.26.2.tar.xz";
     };
   };
 }
