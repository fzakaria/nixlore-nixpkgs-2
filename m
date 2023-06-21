From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] plasma: 5.27.5 -> 5.27.6
Date: Wed, 21 Jun 2023 03:53:35 +0000
Message-ID: <238875.patch.ba36c177cc20@nixpkgs.nixlore.dev>
In-Reply-To: <238875@nixpkgs.nixlore.dev>
References: <238875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238875/commits/ba36c177cc201cebb61bdb7d1c0e04a1880fc656
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7e2f4ffde2638c55123f7495085642e49af89a7d)
---
 pkgs/desktops/plasma-5/fetch.sh |   2 +-
 pkgs/desktops/plasma-5/srcs.nix | 472 ++++++++++++++++----------------
 2 files changed, 237 insertions(+), 237 deletions(-)

diff --git a/pkgs/desktops/plasma-5/fetch.sh b/pkgs/desktops/plasma-5/fetch.sh
index 2b34c52d6124..adc97217cae4 100644
--- a/pkgs/desktops/plasma-5/fetch.sh
+++ b/pkgs/desktops/plasma-5/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/plasma/5.27.5/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/plasma/5.27.6/ -A '*.tar.xz' )
diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
index db17c0437275..b045efce9443 100644
--- a/pkgs/desktops/plasma-5/srcs.nix
+++ b/pkgs/desktops/plasma-5/srcs.nix
@@ -4,475 +4,475 @@
 
 {
   aura-browser = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/aura-browser-5.27.5.tar.xz";
-      sha256 = "0vqw9kxskx3d6wfgrfbhrsw2vy71zr3cwhmfk7qj4vfpmilmsvy5";
-      name = "aura-browser-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/aura-browser-5.27.6.tar.xz";
+      sha256 = "1ppsxzy6hdnnsrrhlx5b7vq1f8v2d1rhfg5j5ypa77ixvi1yglh2";
+      name = "aura-browser-5.27.6.tar.xz";
     };
   };
   bluedevil = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/bluedevil-5.27.5.tar.xz";
-      sha256 = "1vadllkv4fjjwqb30jyawi56jflslw5nc391r0bixg55cpk5llv1";
-      name = "bluedevil-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/bluedevil-5.27.6.tar.xz";
+      sha256 = "0x6zfcdw03kggd4mhkhva2b2v2w2ajzs7svslm1p1p8f41vzivvw";
+      name = "bluedevil-5.27.6.tar.xz";
     };
   };
   breeze = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/breeze-5.27.5.tar.xz";
-      sha256 = "0s68zr21wniqsdkb14lzqz0hj7hb4mbvcwrq7sf8yxf0z1ds7n3h";
-      name = "breeze-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/breeze-5.27.6.tar.xz";
+      sha256 = "0v3cz9phdalvawfjrg3yirn2n4z6h872p12g7hcf8706bdz8v6jx";
+      name = "breeze-5.27.6.tar.xz";
     };
   };
   breeze-grub = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/breeze-grub-5.27.5.tar.xz";
-      sha256 = "0kkrsda7ml3cbvfxb0ng3np1bk61fnl1jndk3c13lyi0jj97na7f";
-      name = "breeze-grub-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/breeze-grub-5.27.6.tar.xz";
+      sha256 = "0lg2fba5v22z666wkbm5a6gzlq79jxski1cqnpp1z5laj7nrh8mv";
+      name = "breeze-grub-5.27.6.tar.xz";
     };
   };
   breeze-gtk = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/breeze-gtk-5.27.5.tar.xz";
-      sha256 = "0s69alp490yhm2v42vkngz99ji4b10n6fd36ybf72m6nnkd6v5f4";
-      name = "breeze-gtk-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/breeze-gtk-5.27.6.tar.xz";
+      sha256 = "1nkbhcsb359sqjampyc7cyl0hfnrx6gsrnqgaskdwk92p49snamc";
+      name = "breeze-gtk-5.27.6.tar.xz";
     };
   };
   breeze-plymouth = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/breeze-plymouth-5.27.5.tar.xz";
-      sha256 = "0k014dvx2sw4hd63n74vjglg8dgyjjlvipxhb5cfp44x7ch52wii";
-      name = "breeze-plymouth-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/breeze-plymouth-5.27.6.tar.xz";
+      sha256 = "0gjg3ddc3g45dnj0lv5k52bf1v403qpgv2nhqrx9z3x43kidb3vc";
+      name = "breeze-plymouth-5.27.6.tar.xz";
     };
   };
   discover = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/discover-5.27.5.tar.xz";
-      sha256 = "06xk780a60f4a1n2052q1wxydjvvb8nlw9r2cj7x4rg02s57hpvq";
-      name = "discover-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/discover-5.27.6.tar.xz";
+      sha256 = "1ici6p7bvvfszcy79lrr5xa6q1kfskxyijfr2pq9lkdhn8sdfq8n";
+      name = "discover-5.27.6.tar.xz";
     };
   };
   drkonqi = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/drkonqi-5.27.5.tar.xz";
-      sha256 = "0mmcp5fzlygcchv5v10mn39iqfxjxig9x8h74n3hq0rw7arax3a4";
-      name = "drkonqi-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/drkonqi-5.27.6.tar.xz";
+      sha256 = "04yam1xjwxi6jbh4r2k0ci7vdjc5cwfg4nn36lb64f5gj2bicppr";
+      name = "drkonqi-5.27.6.tar.xz";
     };
   };
   flatpak-kcm = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/flatpak-kcm-5.27.5.tar.xz";
-      sha256 = "16ms8l7cncbmll808mb0hfjsfjpg1m3f1j38y9zh1hal0rw42xbv";
-      name = "flatpak-kcm-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/flatpak-kcm-5.27.6.tar.xz";
+      sha256 = "0ykzjaz45qxq7bl05chh3fg5b3qd0vdva5jf61dxnn7bksxr9vpw";
+      name = "flatpak-kcm-5.27.6.tar.xz";
     };
   };
   kactivitymanagerd = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/kactivitymanagerd-5.27.5.tar.xz";
-      sha256 = "06dn0cnspp2qsjxa10vz81vrhhb6przr9lcfyia4gi65gdrg82d2";
-      name = "kactivitymanagerd-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/kactivitymanagerd-5.27.6.tar.xz";
+      sha256 = "0bdhqn809jxgrq6j4jx1vf4q3xicqj3yi6557qpqxy34mlr0n606";
+      name = "kactivitymanagerd-5.27.6.tar.xz";
     };
   };
   kde-cli-tools = {
-    version = "5.27.5.1";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/kde-cli-tools-5.27.5.1.tar.xz";
-      sha256 = "sha256-E13W626S1tKdeL6Ls/ag1eBcJrPP2kmLJIB8HihEiIU=";
-      name = "kde-cli-tools-5.27.5.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/kde-cli-tools-5.27.6.tar.xz";
+      sha256 = "1ahgpaa073lg6n7xnrkflqz9cj8sl7f77sla93415hc2pz1v3qmm";
+      name = "kde-cli-tools-5.27.6.tar.xz";
     };
   };
   kde-gtk-config = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/kde-gtk-config-5.27.5.tar.xz";
-      sha256 = "0a0hbif6xvlfg6jm2kmzsfjr2f73c7pxbn8amam6z4h1171bfys7";
-      name = "kde-gtk-config-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/kde-gtk-config-5.27.6.tar.xz";
+      sha256 = "087qj3c46f5wn7vh3nvf0pg40rspja3113phbzapf2sk09b3mwmk";
+      name = "kde-gtk-config-5.27.6.tar.xz";
     };
   };
   kdecoration = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/kdecoration-5.27.5.tar.xz";
-      sha256 = "0hmy621b8zb8jvanw6w6y8mgrfspkl5d92sgl5zx00lqqz2zdyzg";
-      name = "kdecoration-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/kdecoration-5.27.6.tar.xz";
+      sha256 = "1rllab85yzx9s3vfm2j31wxwi1s0js0a6jz7bcy8cv4sk91rpdlx";
+      name = "kdecoration-5.27.6.tar.xz";
     };
   };
   kdeplasma-addons = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/kdeplasma-addons-5.27.5.tar.xz";
-      sha256 = "1y8gaqmbqcjvzpxk6bb7bjgycrmsnw3cjk741csb0xbw66q1ldf9";
-      name = "kdeplasma-addons-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/kdeplasma-addons-5.27.6.tar.xz";
+      sha256 = "11zhpb4gcz4yy2v0j8mfzihi9rj35f83i8bi7iirix0vm100sfrl";
+      name = "kdeplasma-addons-5.27.6.tar.xz";
     };
   };
   kgamma5 = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/kgamma5-5.27.5.tar.xz";
-      sha256 = "1nadx1fgpz1k7c2j93wk4ipzp6pydz8ak1p9p2pv9a24753jcrkv";
-      name = "kgamma5-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/kgamma5-5.27.6.tar.xz";
+      sha256 = "14nn3wsk9w9x8m0mbdmdi86xh6x2946zhzhwdbsfgynjrkn13wb1";
+      name = "kgamma5-5.27.6.tar.xz";
     };
   };
   khotkeys = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/khotkeys-5.27.5.tar.xz";
-      sha256 = "087cws4g8p0fzalspnizsd8fxk3745g9ar03pl746fqyvqk57s43";
-      name = "khotkeys-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/khotkeys-5.27.6.tar.xz";
+      sha256 = "0zixhdnsm3956w2bff6fk1ksvk61ywjkylg690b90l041rhfriyv";
+      name = "khotkeys-5.27.6.tar.xz";
     };
   };
   kinfocenter = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/kinfocenter-5.27.5.tar.xz";
-      sha256 = "0j6w9b4pf353l0dfv8b8a90q4swylqxwx818271abs1bkq271s8b";
-      name = "kinfocenter-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/kinfocenter-5.27.6.tar.xz";
+      sha256 = "06whh4wzc292xvzabv7q6x8wm0gkyd2nsy50vlvk7iy85jayk5nd";
+      name = "kinfocenter-5.27.6.tar.xz";
     };
   };
   kmenuedit = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/kmenuedit-5.27.5.tar.xz";
-      sha256 = "09qiydq3v4yl51cn0l2ndsr54m33n6x3ngz9q18j4nf4pk266qj4";
-      name = "kmenuedit-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/kmenuedit-5.27.6.tar.xz";
+      sha256 = "15j63b2vg5dmgqfin4irv3pz3ws6wvji0b5fdi82fml5hgx4y549";
+      name = "kmenuedit-5.27.6.tar.xz";
     };
   };
   kpipewire = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/kpipewire-5.27.5.tar.xz";
-      sha256 = "166xggr22k2ksnsx97kngc02r8fy0fagd2m7zghdbl5axvf6lcj1";
-      name = "kpipewire-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/kpipewire-5.27.6.tar.xz";
+      sha256 = "12rjwkk272r9r583vgxb64p5nylkcqsfyvbn0lpa6ap8q2zm7mky";
+      name = "kpipewire-5.27.6.tar.xz";
     };
   };
   kscreen = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/kscreen-5.27.5.tar.xz";
-      sha256 = "0s24halra8gnczmlj8kvbqvls1njck2abxbdsvn7gm3rkg1sm5vj";
-      name = "kscreen-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/kscreen-5.27.6.tar.xz";
+      sha256 = "0m7jidcs9xf5xzlnhx2s9qnzn6z80fxhssrxz8i2zqk7xhg6bl6y";
+      name = "kscreen-5.27.6.tar.xz";
     };
   };
   kscreenlocker = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/kscreenlocker-5.27.5.tar.xz";
-      sha256 = "14pch0w4cgsx1q18hssdnjxdbdcparyrqqr9kd5a33zdqbqhg22c";
-      name = "kscreenlocker-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/kscreenlocker-5.27.6.tar.xz";
+      sha256 = "0pgmy4dw41kim7syk4xb2n4g4iz3jjikhwnh3bjianl9h87rc12x";
+      name = "kscreenlocker-5.27.6.tar.xz";
     };
   };
   ksshaskpass = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/ksshaskpass-5.27.5.tar.xz";
-      sha256 = "1mqckg3j5flx02fji7lcqv2iip4nblrzf2wqq23q7six7rljdvgn";
-      name = "ksshaskpass-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/ksshaskpass-5.27.6.tar.xz";
+      sha256 = "1ig8qvjvrl27q1bg34c4lg34yx4pdvcjzxn4jxg6h9wbxdwssk45";
+      name = "ksshaskpass-5.27.6.tar.xz";
     };
   };
   ksystemstats = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/ksystemstats-5.27.5.tar.xz";
-      sha256 = "1y6w6v1vf2bphspk7a3lgwgmz6ahdycbbsrr6qn8mkf9z36q97fm";
-      name = "ksystemstats-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/ksystemstats-5.27.6.tar.xz";
+      sha256 = "0xi3z8pk1byc4wcds0an2ndnw8j5zgq3wr0gm517rc8vck30m0gi";
+      name = "ksystemstats-5.27.6.tar.xz";
     };
   };
   kwallet-pam = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/kwallet-pam-5.27.5.tar.xz";
-      sha256 = "144ijabyj9w2yi9j5r0m945l6ysccwyq27cc0mc21mjyqa6sm6ka";
-      name = "kwallet-pam-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/kwallet-pam-5.27.6.tar.xz";
+      sha256 = "0c38s7iqha94vz2d8dfch4qfb7zpc6k5z7wm33f5x190bw3g1bdp";
+      name = "kwallet-pam-5.27.6.tar.xz";
     };
   };
   kwayland-integration = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/kwayland-integration-5.27.5.tar.xz";
-      sha256 = "1y8qrdyvz61zcxsp9ylz7bg6hp7wk7is5p0n3s25650dlx0grqcs";
-      name = "kwayland-integration-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/kwayland-integration-5.27.6.tar.xz";
+      sha256 = "10rc14ggbs86bq0sky4i3kdwarwk8mh2yx4g77if8vr7z96xpdqh";
+      name = "kwayland-integration-5.27.6.tar.xz";
     };
   };
   kwin = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/kwin-5.27.5.tar.xz";
-      sha256 = "1si01jrhxa6sfqgl2ljl5czyls5mli7b4n6yy6jiws0rb6qjc4mv";
-      name = "kwin-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/kwin-5.27.6.tar.xz";
+      sha256 = "1v4r4h2zbandg43iyww5p66sgv2z90lrri1gijnwjlg9j5gbvmb2";
+      name = "kwin-5.27.6.tar.xz";
     };
   };
   kwrited = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/kwrited-5.27.5.tar.xz";
-      sha256 = "14fcby31017mmplcp5v2mfmfnlds5mgn35b725d06z584xcfrfpj";
-      name = "kwrited-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/kwrited-5.27.6.tar.xz";
+      sha256 = "153q38msna94wy8qbss02hzw7vabfghxs90bq9g9qjsr28428r86";
+      name = "kwrited-5.27.6.tar.xz";
     };
   };
   layer-shell-qt = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/layer-shell-qt-5.27.5.tar.xz";
-      sha256 = "088xilf31485mqxw09v2h7v3dayzd19c6yipmlxpyhzhg6jnmpyc";
-      name = "layer-shell-qt-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/layer-shell-qt-5.27.6.tar.xz";
+      sha256 = "14w7kr5d5s9fg2qkybk5axg11cafc6rrxkivynj5v55zcp52jp76";
+      name = "layer-shell-qt-5.27.6.tar.xz";
     };
   };
   libkscreen = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/libkscreen-5.27.5.tar.xz";
-      sha256 = "0rgbdlchhks5bxicdc8v7388wlg5b6ms9phlp5jfh1l7iprg7br9";
-      name = "libkscreen-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/libkscreen-5.27.6.tar.xz";
+      sha256 = "1ywyg1i9bg0nawndl4hzivd4yfsqk5snls8ak1vyr9xmm8zkgaf1";
+      name = "libkscreen-5.27.6.tar.xz";
     };
   };
   libksysguard = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/libksysguard-5.27.5.tar.xz";
-      sha256 = "052yx04sihlvf7j94y140g9hldq9fjad9ziqdgmczvszy0xbazky";
-      name = "libksysguard-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/libksysguard-5.27.6.tar.xz";
+      sha256 = "1nqv0gxq011acvmqc2rpqrw4l928mcmg4rq2g45qzfmnmas2rjwy";
+      name = "libksysguard-5.27.6.tar.xz";
     };
   };
   milou = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/milou-5.27.5.tar.xz";
-      sha256 = "1602imffywir1il1xsq3n413fjxg4s3w9c49z20yn1igcwz0l6qv";
-      name = "milou-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/milou-5.27.6.tar.xz";
+      sha256 = "1il1sg7xi9p7snz9w3mygpydl6y02r5n24wa14yk23qhphwsgbpy";
+      name = "milou-5.27.6.tar.xz";
     };
   };
   oxygen = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/oxygen-5.27.5.tar.xz";
-      sha256 = "1gby4a9sf666i10nwjv4wswsbi34idcczz0cknfan08ahal4wxpv";
-      name = "oxygen-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/oxygen-5.27.6.tar.xz";
+      sha256 = "01h9vh8gk4ncgwa1p25ps5rm6m180081vh0ryw9x3z1qw893j1m9";
+      name = "oxygen-5.27.6.tar.xz";
     };
   };
   oxygen-sounds = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/oxygen-sounds-5.27.5.tar.xz";
-      sha256 = "0rl55k6h34bcf5pk71942m3bf831ymh4kk89xkimczq4qki33yr1";
-      name = "oxygen-sounds-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/oxygen-sounds-5.27.6.tar.xz";
+      sha256 = "0zijzkr6xqx3lqfccr9fkhmzmvqp5c8025nlh8sy94fi846g7smg";
+      name = "oxygen-sounds-5.27.6.tar.xz";
     };
   };
   plank-player = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/plank-player-5.27.5.tar.xz";
-      sha256 = "0anws5npjdqq0p94fdrqmvyc55x3vwfx8v59l10k8qmj6habarph";
-      name = "plank-player-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/plank-player-5.27.6.tar.xz";
+      sha256 = "1mjn2qvzav3c2sxfnfv2h9bj7cd00vidl85zmljm17nflv9cvwa8";
+      name = "plank-player-5.27.6.tar.xz";
     };
   };
   plasma-bigscreen = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/plasma-bigscreen-5.27.5.tar.xz";
-      sha256 = "1wab0l0cz5a82lgq83s9ipmjqmj5nzzfk689lbz3swxns71qx03n";
-      name = "plasma-bigscreen-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/plasma-bigscreen-5.27.6.tar.xz";
+      sha256 = "097f5whppwla0y7zil7ykyp97glx2wdc05mwd7pk6y2l6d60fhl7";
+      name = "plasma-bigscreen-5.27.6.tar.xz";
     };
   };
   plasma-browser-integration = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/plasma-browser-integration-5.27.5.tar.xz";
-      sha256 = "09frs7yxaiqi10j9f7vnr05nk53mvx0jshjk9wlz1cibcwflb45l";
-      name = "plasma-browser-integration-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/plasma-browser-integration-5.27.6.tar.xz";
+      sha256 = "12hrd6mvhmi649n4jc9pmv116f2cpzd3j90hxlhljixnw4g6vy3j";
+      name = "plasma-browser-integration-5.27.6.tar.xz";
     };
   };
   plasma-desktop = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/plasma-desktop-5.27.5.tar.xz";
-      sha256 = "1c8wx4al96vnz9p02ml8ax6dzna1xvm6gvnn2w3n93v56hqmfasg";
-      name = "plasma-desktop-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/plasma-desktop-5.27.6.tar.xz";
+      sha256 = "10x68lqg6zxb8fajd277lm0qfrdg2jz7m58l3wna4nv9bni5wj72";
+      name = "plasma-desktop-5.27.6.tar.xz";
     };
   };
   plasma-disks = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/plasma-disks-5.27.5.tar.xz";
-      sha256 = "02s8n7da2i2zjqi2q9k8fddqr4868dqyx9bf1lyfag3bb64y447a";
-      name = "plasma-disks-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/plasma-disks-5.27.6.tar.xz";
+      sha256 = "09v4hwx2q8sz0b4qak8xaxnyqj6ccjlgk28fijvmnv61nxb49h1w";
+      name = "plasma-disks-5.27.6.tar.xz";
     };
   };
   plasma-firewall = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/plasma-firewall-5.27.5.tar.xz";
-      sha256 = "0hav4d2pgsvzvr9lw93v3zm473gii44x012fs1gx6dgcaam90b73";
-      name = "plasma-firewall-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/plasma-firewall-5.27.6.tar.xz";
+      sha256 = "1jbcyz92q63gh1ihkrvs4ffp1xjav9miy6n5adhqik9qxpgkqqn8";
+      name = "plasma-firewall-5.27.6.tar.xz";
     };
   };
   plasma-integration = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/plasma-integration-5.27.5.tar.xz";
-      sha256 = "0ywzz2s46kaidzg5cagx2wp4kqndynfssz6a29czpw1811iwbvcd";
-      name = "plasma-integration-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/plasma-integration-5.27.6.tar.xz";
+      sha256 = "1awd9l874gxxkbcfzb76xga1f6firaqpshrapg0492vq33r5vzd5";
+      name = "plasma-integration-5.27.6.tar.xz";
     };
   };
   plasma-mobile = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/plasma-mobile-5.27.5.tar.xz";
-      sha256 = "0h61q8nkwl5adrgm0353l2kada76760rqzwb94xdc7r9cjxjy6yc";
-      name = "plasma-mobile-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/plasma-mobile-5.27.6.tar.xz";
+      sha256 = "16djcga7ljq7zv979im8zd1l1fz7qfw9g2ya6kvdn9mf8li0l98j";
+      name = "plasma-mobile-5.27.6.tar.xz";
     };
   };
   plasma-nano = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/plasma-nano-5.27.5.tar.xz";
-      sha256 = "1w6pq6wrnb3lq2jyfx9lpn11vmfka5rw4mn52cdz8997g4zyrhlj";
-      name = "plasma-nano-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/plasma-nano-5.27.6.tar.xz";
+      sha256 = "02qig2zh6py0i5phcyjln0yawbd6sdx4cm13l2kgi3bl1826kklb";
+      name = "plasma-nano-5.27.6.tar.xz";
     };
   };
   plasma-nm = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/plasma-nm-5.27.5.tar.xz";
-      sha256 = "0bm6ihcg5cgfzz1pcj7zg2bjm8gik3rcjj4mp03ac1v29gj4hbqm";
-      name = "plasma-nm-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/plasma-nm-5.27.6.tar.xz";
+      sha256 = "1jfrd3xi4hyivkwrif6s87f9jasrnsihd7c80sqhwd1k2kl9wr0a";
+      name = "plasma-nm-5.27.6.tar.xz";
     };
   };
   plasma-pa = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/plasma-pa-5.27.5.tar.xz";
-      sha256 = "1241v4igi3d1n2x46vp9qgqvw2gngsk75gx3rnjnivfypxrkzay2";
-      name = "plasma-pa-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/plasma-pa-5.27.6.tar.xz";
+      sha256 = "0kvfhpsiv0nkilirjwsplx67m5zdqc5w6zmp9gkgyym46ax0hxjf";
+      name = "plasma-pa-5.27.6.tar.xz";
     };
   };
   plasma-remotecontrollers = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/plasma-remotecontrollers-5.27.5.tar.xz";
-      sha256 = "04d0rp4jpavn999lbvfni007l98i1zglwv7byrkb494zs40gqylc";
-      name = "plasma-remotecontrollers-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/plasma-remotecontrollers-5.27.6.tar.xz";
+      sha256 = "0ibngr1qy0vpdi6sx071225g354cdsag7j0gv3b6vrhq7s0z66b0";
+      name = "plasma-remotecontrollers-5.27.6.tar.xz";
     };
   };
   plasma-sdk = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/plasma-sdk-5.27.5.tar.xz";
-      sha256 = "05b9n2h7qkxm5yws4mi4f929dassi6hng0p730dx5fw7fsr4a0pi";
-      name = "plasma-sdk-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/plasma-sdk-5.27.6.tar.xz";
+      sha256 = "1gvniypjbd6a866vhs7npdf19004kmrb0b5g5mpkvpa7rzzfqlp3";
+      name = "plasma-sdk-5.27.6.tar.xz";
     };
   };
   plasma-systemmonitor = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/plasma-systemmonitor-5.27.5.tar.xz";
-      sha256 = "0d1ficiqv7zjcc1fkh7jx4f7pcpkygk1pyfm8gsp10i0iwwm3rc2";
-      name = "plasma-systemmonitor-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/plasma-systemmonitor-5.27.6.tar.xz";
+      sha256 = "07cwzcy7qd3b6rlyqjwhc2z567dn5j8gx701b57cs18z0rgv4vkr";
+      name = "plasma-systemmonitor-5.27.6.tar.xz";
     };
   };
   plasma-thunderbolt = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/plasma-thunderbolt-5.27.5.tar.xz";
-      sha256 = "1mchvgh180m8anjznpwihay934c331fqc88l1wyiqqn6072n819i";
-      name = "plasma-thunderbolt-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/plasma-thunderbolt-5.27.6.tar.xz";
+      sha256 = "1ikcbn9awh5zh9ivdm3ysi1dw208byj8d4ls5c9ckclvylkfx7v6";
+      name = "plasma-thunderbolt-5.27.6.tar.xz";
     };
   };
   plasma-vault = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/plasma-vault-5.27.5.tar.xz";
-      sha256 = "1s176masmip1qzv5am3phkwvb7yalmiasgzbx7r2rq705bh2pwkl";
-      name = "plasma-vault-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/plasma-vault-5.27.6.tar.xz";
+      sha256 = "0wxa80m2ppjp8l8nchwcvrmx20j0rgm9ydn93x4w4d4rmi6mypr4";
+      name = "plasma-vault-5.27.6.tar.xz";
     };
   };
   plasma-welcome = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/plasma-welcome-5.27.5.tar.xz";
-      sha256 = "1ddfyi1a2ccs8ny9is0x8fjz0yh2v65sin85nrv6j483n3qqxjfb";
-      name = "plasma-welcome-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/plasma-welcome-5.27.6.tar.xz";
+      sha256 = "0lvvxllhshawj7pjx3d9l53clcnr73x519khgf27fpblil1x0hm8";
+      name = "plasma-welcome-5.27.6.tar.xz";
     };
   };
   plasma-workspace = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/plasma-workspace-5.27.5.tar.xz";
-      sha256 = "05rayz8n3qgpnddr4wpzjwgvk3if4vnnwb1ccpm841zxxsr9a2zd";
-      name = "plasma-workspace-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/plasma-workspace-5.27.6.tar.xz";
+      sha256 = "10w8ix9c29gvykr9970aax7jcz2fi99cafr1kknvj2drgc7zgrhw";
+      name = "plasma-workspace-5.27.6.tar.xz";
     };
   };
   plasma-workspace-wallpapers = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/plasma-workspace-wallpapers-5.27.5.tar.xz";
-      sha256 = "0h6871pwn000jzilhh4w5wa3s017cgkphhj4sxxpqds7q7f5x013";
-      name = "plasma-workspace-wallpapers-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/plasma-workspace-wallpapers-5.27.6.tar.xz";
+      sha256 = "018vvxhs0rlc25hd5kafhzk6anl1yabggby7b5vsqvip2rsma0qk";
+      name = "plasma-workspace-wallpapers-5.27.6.tar.xz";
     };
   };
   plymouth-kcm = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/plymouth-kcm-5.27.5.tar.xz";
-      sha256 = "0r00kmqzkzpjvp3s02h7vjiiyzfpvzn5j158jf6khvb4vywljqjr";
-      name = "plymouth-kcm-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/plymouth-kcm-5.27.6.tar.xz";
+      sha256 = "03qkrdin7s4kx14f518f6amvgd5adavgirjy8mk1zj62mz4f1sy5";
+      name = "plymouth-kcm-5.27.6.tar.xz";
     };
   };
   polkit-kde-agent = {
-    version = "1-5.27.5";
+    version = "1-5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/polkit-kde-agent-1-5.27.5.tar.xz";
-      sha256 = "0brab8hn2qdnxzzx0q37m40h67s00s0zpc2wx1gzbnbl1kzv9qra";
-      name = "polkit-kde-agent-1-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/polkit-kde-agent-1-5.27.6.tar.xz";
+      sha256 = "0k7d9jz49fp4h7gxakqsmj16h5xdv8jw69068sz5mazzczi7lwyz";
+      name = "polkit-kde-agent-1-5.27.6.tar.xz";
     };
   };
   powerdevil = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/powerdevil-5.27.5.tar.xz";
-      sha256 = "03jhzcwg1kjhm8ly3w12slgdxbyycqymijgnh3llrvzgawn8cy83";
-      name = "powerdevil-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/powerdevil-5.27.6.tar.xz";
+      sha256 = "1dbz479ikjy6fi3l701hvhkwhbll1gkibay3vzimb13kyamhy8vb";
+      name = "powerdevil-5.27.6.tar.xz";
     };
   };
   qqc2-breeze-style = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/qqc2-breeze-style-5.27.5.tar.xz";
-      sha256 = "0vcq59m074zvcivlhk0jp7k5vywmamfdq4bsacvsjzxhlvzkvjlh";
-      name = "qqc2-breeze-style-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/qqc2-breeze-style-5.27.6.tar.xz";
+      sha256 = "02hxczlhyy2vwrsrw7hncmhcidany4xirlrw9caxsq4rylp7vszj";
+      name = "qqc2-breeze-style-5.27.6.tar.xz";
     };
   };
   sddm-kcm = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/sddm-kcm-5.27.5.tar.xz";
-      sha256 = "16hrmbl413zy89if8yj9jsvnzv58rvs7w6y5isq33drkzvgz41an";
-      name = "sddm-kcm-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/sddm-kcm-5.27.6.tar.xz";
+      sha256 = "1qmmsvfs22byx5i48icgqh0cdh228yk40946yymacm39iwbsnw6w";
+      name = "sddm-kcm-5.27.6.tar.xz";
     };
   };
   systemsettings = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/systemsettings-5.27.5.tar.xz";
-      sha256 = "1nxla37vr1j1h2vklm6cdzr5h5my9d3m05nr9dr1wcxsmaq4wifm";
-      name = "systemsettings-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/systemsettings-5.27.6.tar.xz";
+      sha256 = "17bqdsaih11wpcmv7qzk701l67431pf2nm8nnrix1s8k3qglfb5w";
+      name = "systemsettings-5.27.6.tar.xz";
     };
   };
   xdg-desktop-portal-kde = {
-    version = "5.27.5";
+    version = "5.27.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.5/xdg-desktop-portal-kde-5.27.5.tar.xz";
-      sha256 = "1aqsiwfhca7nimdflwnq86fai4lhjqpi4pi4xyp8pcgrrwj3zykw";
-      name = "xdg-desktop-portal-kde-5.27.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.6/xdg-desktop-portal-kde-5.27.6.tar.xz";
+      sha256 = "0wzp21l521d9z9mnfgiapzljqpg5qc5ghyzndpr8cz54c2bf9mdf";
+      name = "xdg-desktop-portal-kde-5.27.6.tar.xz";
     };
   };
 }
