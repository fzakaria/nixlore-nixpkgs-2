From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] plasma5: 5.20.90 -> 5.21.0
Date: Fri, 22 Jan 2021 20:40:09 +0000
Message-ID: <110536.patch.cfaf8647df69@nixpkgs.nixlore.dev>
In-Reply-To: <110536@nixpkgs.nixlore.dev>
References: <110536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110536/commits/cfaf8647df69b30b1ffea94410ef9523c1b6c5ca
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Yaroslav Bolyukin <iam@lach.pw>
---
 pkgs/desktops/plasma-5/fetch.sh |   2 +-
 pkgs/desktops/plasma-5/srcs.nix | 416 ++++++++++++++++----------------
 2 files changed, 209 insertions(+), 209 deletions(-)

diff --git a/pkgs/desktops/plasma-5/fetch.sh b/pkgs/desktops/plasma-5/fetch.sh
index e6f0d185fc86..1a29cdadc34e 100644
--- a/pkgs/desktops/plasma-5/fetch.sh
+++ b/pkgs/desktops/plasma-5/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/unstable/plasma/5.20.90/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/plasma/5.21.0/ -A '*.tar.xz' )
diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
index 6aa0b4a6dfe0..d8caf49def1f 100644
--- a/pkgs/desktops/plasma-5/srcs.nix
+++ b/pkgs/desktops/plasma-5/srcs.nix
@@ -4,419 +4,419 @@
 
 {
   bluedevil = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/bluedevil-5.20.90.tar.xz";
-      sha256 = "0fqnwkg666kqai9wb8rprjbpf4fd2rirl9p14249z635y37nxigx";
-      name = "bluedevil-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/bluedevil-5.21.0.tar.xz";
+      sha256 = "1ywrkfgkfmqjhmvi0q6lsw1svk36aizr3x25v48r46mbcppcxrwg";
+      name = "bluedevil-5.21.0.tar.xz";
     };
   };
   breeze = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/breeze-5.20.90.tar.xz";
-      sha256 = "1f14kl70yzpcirgcc9absp15hkkcs1md49hj8zd8cyqfy2va9ppp";
-      name = "breeze-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/breeze-5.21.0.tar.xz";
+      sha256 = "1qqqd9y6y707dj3kasl4wr6i73vy55vjvbzi3xs00cp382si0wdw";
+      name = "breeze-5.21.0.tar.xz";
     };
   };
   breeze-grub = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/breeze-grub-5.20.90.tar.xz";
-      sha256 = "1sy4245bhsr0gvdj75d1v7gahsmiz6p5jviai77m4c2vshh8s1g8";
-      name = "breeze-grub-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/breeze-grub-5.21.0.tar.xz";
+      sha256 = "0mvasvvyf6bxr3g1sfc7fii9qdgnrild61h87hw86gy48mvs838s";
+      name = "breeze-grub-5.21.0.tar.xz";
     };
   };
   breeze-gtk = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/breeze-gtk-5.20.90.tar.xz";
-      sha256 = "14khgqgp7j14y1l1pxpmp6n39jzzyn5ma76m8xn901hqv9638c63";
-      name = "breeze-gtk-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/breeze-gtk-5.21.0.tar.xz";
+      sha256 = "15d3yw7zjkrfahmw7rysjvw4vwy7qmicah4pan57hiyj20zryakl";
+      name = "breeze-gtk-5.21.0.tar.xz";
     };
   };
   breeze-plymouth = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/breeze-plymouth-5.20.90.tar.xz";
-      sha256 = "0r5yvlmwm3dxz140npk93b45rmy4vhhip1sy7xcm89q03v4y1j8r";
-      name = "breeze-plymouth-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/breeze-plymouth-5.21.0.tar.xz";
+      sha256 = "116z28rv5qgjadczaw8qsjxl12v2yd4y7cm8zhw9nxbvww9g2k6k";
+      name = "breeze-plymouth-5.21.0.tar.xz";
     };
   };
   discover = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/discover-5.20.90.tar.xz";
-      sha256 = "01apxnlkk6hzwx23k334jj6qnpdywp7bymrmh55pf61hn7rj7n25";
-      name = "discover-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/discover-5.21.0.tar.xz";
+      sha256 = "0316sm9mamk0kz3wqikdfc97hk3qd7g4zhjdgghx5plj52jafghc";
+      name = "discover-5.21.0.tar.xz";
     };
   };
   drkonqi = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/drkonqi-5.20.90.tar.xz";
-      sha256 = "0ksz1z6p3axq70z252gkwa70kvg200hyw6sn18mha2h6g9hw46gw";
-      name = "drkonqi-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/drkonqi-5.21.0.tar.xz";
+      sha256 = "1ryqrc679f3w75f5df5n72aq2hbgw9jf7rbnss1468iwkaj3gmys";
+      name = "drkonqi-5.21.0.tar.xz";
     };
   };
   kactivitymanagerd = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/kactivitymanagerd-5.20.90.tar.xz";
-      sha256 = "00d7m71z5jgbbmsgyhawsqp8fzsqa062z1dmhvx0jjkdvrgvc04s";
-      name = "kactivitymanagerd-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/kactivitymanagerd-5.21.0.tar.xz";
+      sha256 = "0rhdg9kxlpbyzs1lj41f6yixvwh7h87xnwaswyf7z7yfcw9vy2jz";
+      name = "kactivitymanagerd-5.21.0.tar.xz";
     };
   };
   kde-cli-tools = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/kde-cli-tools-5.20.90.tar.xz";
-      sha256 = "1syq034ikyhc3bhqx946jw71j7bngkppg3i9swlr7w19pb68g4nv";
-      name = "kde-cli-tools-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/kde-cli-tools-5.21.0.tar.xz";
+      sha256 = "136pyvm24gh51bvrjrs139vaic037ylzz6w4ddjxary0zi4kl1gn";
+      name = "kde-cli-tools-5.21.0.tar.xz";
     };
   };
   kdecoration = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/kdecoration-5.20.90.tar.xz";
-      sha256 = "144wby86zbz3npbk7m3zf18aap05spxv79wn2vddb6n1d7722ryb";
-      name = "kdecoration-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/kdecoration-5.21.0.tar.xz";
+      sha256 = "03aglly2d4mrizzana8w11vbd3lpmy50z97kwlk8lpqml7yqnap3";
+      name = "kdecoration-5.21.0.tar.xz";
     };
   };
   kde-gtk-config = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/kde-gtk-config-5.20.90.tar.xz";
-      sha256 = "1qan8d9ird6svp8c8l7x01ssx76ckmyq5wdwvlsp94kbm8590gsj";
-      name = "kde-gtk-config-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/kde-gtk-config-5.21.0.tar.xz";
+      sha256 = "0midb0x8aq4pc62w3vkdhg2k7hkdm1hmx2zwyxx14443yh9kq7km";
+      name = "kde-gtk-config-5.21.0.tar.xz";
     };
   };
   kdeplasma-addons = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/kdeplasma-addons-5.20.90.tar.xz";
-      sha256 = "0vjw0750fkigvzrdbzl4zdjbyvrb0q5lxzywkhz38qwrs60k3hyi";
-      name = "kdeplasma-addons-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/kdeplasma-addons-5.21.0.tar.xz";
+      sha256 = "01zvx00m0yda0xw26swb7v99kvb4dcq1cgbrm02rkzvmh52yaqrk";
+      name = "kdeplasma-addons-5.21.0.tar.xz";
     };
   };
   kgamma5 = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/kgamma5-5.20.90.tar.xz";
-      sha256 = "0060g40lxzycww1kh18qncygbxgf66vva10yqr1ibhkip806jcm8";
-      name = "kgamma5-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/kgamma5-5.21.0.tar.xz";
+      sha256 = "0lg23wixrpq57645k3c1h78pj6ykdfmihacmwali9lsysnb0a3h4";
+      name = "kgamma5-5.21.0.tar.xz";
     };
   };
   khotkeys = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/khotkeys-5.20.90.tar.xz";
-      sha256 = "1clbbzrj0ixz8xzjnd2agmjmxvs6r61kgykfk9ihagnv6varbffq";
-      name = "khotkeys-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/khotkeys-5.21.0.tar.xz";
+      sha256 = "06prv641mqmmbjjlpylvnawkcfnz5c96cxsc1k0h8fiazlf04dp9";
+      name = "khotkeys-5.21.0.tar.xz";
     };
   };
   kinfocenter = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/kinfocenter-5.20.90.tar.xz";
-      sha256 = "1k4r8aia60g5mki2490c9xrlnqgvibdnyk1lpcmin8r474yg2b15";
-      name = "kinfocenter-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/kinfocenter-5.21.0.tar.xz";
+      sha256 = "027x8mjwa7p4nj6ksvqrn27vrvj2aymbkpnz7nd8v7fdn7hi6whp";
+      name = "kinfocenter-5.21.0.tar.xz";
     };
   };
   kmenuedit = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/kmenuedit-5.20.90.tar.xz";
-      sha256 = "0jq9hjjmpg47ca675rnss3sagvxgxwpr525nngp8ivc7aa154wmf";
-      name = "kmenuedit-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/kmenuedit-5.21.0.tar.xz";
+      sha256 = "1lfvh7i19yfj6i2i3ccpdcxawzya7rp1rx7dp9lb42y4spx1ddaa";
+      name = "kmenuedit-5.21.0.tar.xz";
     };
   };
   kscreen = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/kscreen-5.20.90.tar.xz";
-      sha256 = "1rlvgxyly3s2g1iplqqz5irj9987y4gd6jbngrap1mc47kdbvr3a";
-      name = "kscreen-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/kscreen-5.21.0.tar.xz";
+      sha256 = "043h5mf85qgxha43399ri74y0zknaq04rja8jzn17xqx9l6s9sna";
+      name = "kscreen-5.21.0.tar.xz";
     };
   };
   kscreenlocker = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/kscreenlocker-5.20.90.tar.xz";
-      sha256 = "1hxllh1fg87gq6wa8lwawvakwxvbhlj2lmk9mlqg41hwh48g24ah";
-      name = "kscreenlocker-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/kscreenlocker-5.21.0.tar.xz";
+      sha256 = "115hds7sa1ssc42pjc22jv8d0vdxxwd9cyhgd5czpy5s51famffk";
+      name = "kscreenlocker-5.21.0.tar.xz";
     };
   };
   ksshaskpass = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/ksshaskpass-5.20.90.tar.xz";
-      sha256 = "1zia38ji2mcrv79l4wda38d3cvhipnsnj12j2s1c1l3bmz93n2q1";
-      name = "ksshaskpass-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/ksshaskpass-5.21.0.tar.xz";
+      sha256 = "0zsbhfhk00rm6g9bi1hs98r67wnb612kxfqi315a1mnm30nascbi";
+      name = "ksshaskpass-5.21.0.tar.xz";
     };
   };
   ksysguard = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/ksysguard-5.20.90.tar.xz";
-      sha256 = "07xsiqfqa5fbkf6x4bwrj2rmd3n7qfp1zf6gq1is05gi43zdki8q";
-      name = "ksysguard-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/ksysguard-5.21.0.tar.xz";
+      sha256 = "1z16b892laj8yf9bqmma8099i5w7a2lnhkjiw5cqlczxcd44m9iw";
+      name = "ksysguard-5.21.0.tar.xz";
     };
   };
   kwallet-pam = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/kwallet-pam-5.20.90.tar.xz";
-      sha256 = "1zccrj4c8ay78r251v454zd10a7zg0lbxrpl47g4fcvclby29d2k";
-      name = "kwallet-pam-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/kwallet-pam-5.21.0.tar.xz";
+      sha256 = "07v9qslv2l92f5rzdv555slwdppdndvhjj6zpc672m572hljqm67";
+      name = "kwallet-pam-5.21.0.tar.xz";
     };
   };
   kwayland-integration = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/kwayland-integration-5.20.90.tar.xz";
-      sha256 = "0nl50i5wvz1rigfmzhladzjdskvs1snmx1hzhxb83ab8yn35jhsf";
-      name = "kwayland-integration-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/kwayland-integration-5.21.0.tar.xz";
+      sha256 = "0g8lkilf5mr72fw10fwcck3nnbh1izazqj2r121zx52aqilr1mxx";
+      name = "kwayland-integration-5.21.0.tar.xz";
     };
   };
   kwayland-server = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/kwayland-server-5.20.90.tar.xz";
-      sha256 = "0fmrcm35cnqk2hxs03smmp4gk3a7xa1ldizj34897lxdp10rbvrq";
-      name = "kwayland-server-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/kwayland-server-5.21.0.tar.xz";
+      sha256 = "0c8q25pqh7zx8kmzsxbs4dsm90nk81pspzchxwh1h4gc3c8h2zz6";
+      name = "kwayland-server-5.21.0.tar.xz";
     };
   };
   kwin = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/kwin-5.20.90.tar.xz";
-      sha256 = "0py0xz1j8npq8iwcf3lks8xj16lj8kib7r1cij3q7ayx7l58inka";
-      name = "kwin-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/kwin-5.21.0.tar.xz";
+      sha256 = "18g5k6c7g94szd5g84i8abvy7xnddap7jlhnw8s92zvhab0y9w6w";
+      name = "kwin-5.21.0.tar.xz";
     };
   };
   kwrited = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/kwrited-5.20.90.tar.xz";
-      sha256 = "0s952ib7j8pq5rhvwsxqz5yvizvfvihb45xn0rrd2x7nv7zi70qp";
-      name = "kwrited-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/kwrited-5.21.0.tar.xz";
+      sha256 = "0i784dvfgfn5vr8pmiffpln3nhk0x97vpxgfp6dyxg0ljwswpq3a";
+      name = "kwrited-5.21.0.tar.xz";
     };
   };
   libkscreen = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/libkscreen-5.20.90.tar.xz";
-      sha256 = "06pfcaa5lylbsrdr7k14z0cf4idn90xwvqwglyq2m5gvhiqjv346";
-      name = "libkscreen-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/libkscreen-5.21.0.tar.xz";
+      sha256 = "0r83b4lanq8w748jczgpn5zi7aijmsw5x50lk1kvxbzyrjq0xis2";
+      name = "libkscreen-5.21.0.tar.xz";
     };
   };
   libksysguard = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/libksysguard-5.20.90.tar.xz";
-      sha256 = "0dmbr138jjpliasrglcs6kjalaix5q60m9jm23q046cgqb928d6l";
-      name = "libksysguard-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/libksysguard-5.21.0.tar.xz";
+      sha256 = "11kf54vxs8pf3llifrlnpmr18cchzs16dl0a60z86qnx672fhvqf";
+      name = "libksysguard-5.21.0.tar.xz";
     };
   };
   milou = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/milou-5.20.90.tar.xz";
-      sha256 = "1msjy4315503q0vsbfbj2x9raqxsg0sq2iy7zshsnbg6i8bnqvjh";
-      name = "milou-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/milou-5.21.0.tar.xz";
+      sha256 = "1msfn1189plhjv70cjsl38rlhk5cz6zfwm08vig8h1b18z6qg6c7";
+      name = "milou-5.21.0.tar.xz";
     };
   };
   oxygen = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/oxygen-5.20.90.tar.xz";
-      sha256 = "12vnjdv14065p737plzly0921sww53lj5haa2bvd53nnxwf06ikc";
-      name = "oxygen-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/oxygen-5.21.0.tar.xz";
+      sha256 = "0qsmi7wix9hd6i99cgw8sz7pd3v1ki56b7i2jmzi1ffwx5919hyw";
+      name = "oxygen-5.21.0.tar.xz";
     };
   };
   plasma-browser-integration = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/plasma-browser-integration-5.20.90.tar.xz";
-      sha256 = "0l8dh06b83b98hprs0lw6n71649v0lnmgid4kdxmng415g4jizd1";
-      name = "plasma-browser-integration-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/plasma-browser-integration-5.21.0.tar.xz";
+      sha256 = "038x40vhbm150n8vwyl3zx5a93bm5xazcijicjlvxbva7dzvha7k";
+      name = "plasma-browser-integration-5.21.0.tar.xz";
     };
   };
   plasma-desktop = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/plasma-desktop-5.20.90.tar.xz";
-      sha256 = "1a53z21k544zrn68n2m8rfdh32zpnbk1sb51a92i90z6mplmcg31";
-      name = "plasma-desktop-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/plasma-desktop-5.21.0.tar.xz";
+      sha256 = "0pnlh693gl9z7s61bx7z6wy7nsnv1grkhqp3rrdinx1n281d9igb";
+      name = "plasma-desktop-5.21.0.tar.xz";
     };
   };
   plasma-disks = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/plasma-disks-5.20.90.tar.xz";
-      sha256 = "0lklfwqg1iiya3zdn6i5ffqww1gpydygnvvlq3r6nlyfgk7zkv5a";
-      name = "plasma-disks-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/plasma-disks-5.21.0.tar.xz";
+      sha256 = "0b6p1j1jbz44wwmvf0w5vqjimsya3n24n296scgiq3nrdjzshjd9";
+      name = "plasma-disks-5.21.0.tar.xz";
     };
   };
   plasma-firewall = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/plasma-firewall-5.20.90.tar.xz";
-      sha256 = "09z5fapd6azikh3zw361rgy77dlbvzhiq48b8rfx7bg05krgmjmk";
-      name = "plasma-firewall-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/plasma-firewall-5.21.0.tar.xz";
+      sha256 = "1j76gs8xrchqjwcr3lhzsg5caf2mbm0afcxypfyix5gxjz0galss";
+      name = "plasma-firewall-5.21.0.tar.xz";
     };
   };
   plasma-integration = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/plasma-integration-5.20.90.tar.xz";
-      sha256 = "1x58z1kify5m7j6y2xx409qdla7gi5bhj3dw6nphijc0cqi61msx";
-      name = "plasma-integration-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/plasma-integration-5.21.0.tar.xz";
+      sha256 = "10vpywq8jbfp62mkfn0bsziipbq0kzkyp4arpq0x5n9ssfxl507v";
+      name = "plasma-integration-5.21.0.tar.xz";
     };
   };
   plasma-nano = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/plasma-nano-5.20.90.tar.xz";
-      sha256 = "148jrhrf2zw4328i8rdbhpvjiivfcqwgkw6217h7sfpp6jz30y81";
-      name = "plasma-nano-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/plasma-nano-5.21.0.tar.xz";
+      sha256 = "0cnj0k4yqxjamrj1fsp2s4d8j067n5bkzr1h51kin1m396mq1msi";
+      name = "plasma-nano-5.21.0.tar.xz";
     };
   };
   plasma-nm = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/plasma-nm-5.20.90.tar.xz";
-      sha256 = "0mgjahczf7g6xxba2c3h0h6p4121pa0mvb8xyq4d85y39gp8ljz7";
-      name = "plasma-nm-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/plasma-nm-5.21.0.tar.xz";
+      sha256 = "0pp3hflfd1v9wmv5h71i1aaw0gwi6xbwcnvsr13hvb4d71vwm6vx";
+      name = "plasma-nm-5.21.0.tar.xz";
     };
   };
   plasma-pa = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/plasma-pa-5.20.90.tar.xz";
-      sha256 = "04pcssh569yb2j3af9jgnaipwr1bggy407v5x2xc4ax8n61cpzal";
-      name = "plasma-pa-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/plasma-pa-5.21.0.tar.xz";
+      sha256 = "19vgk3j7bw8fcvvkgpd90dxyqhxb6wi2rbw89knd2hk3rb7akpj8";
+      name = "plasma-pa-5.21.0.tar.xz";
     };
   };
   plasma-phone-components = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/plasma-phone-components-5.20.90.tar.xz";
-      sha256 = "0nnbyvsrmnmgsbryap38c3vz5xb93pc9mdbyxjv08h07x433k2as";
-      name = "plasma-phone-components-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/plasma-phone-components-5.21.0.tar.xz";
+      sha256 = "1hg3nk4dvbsn4vf3n07xxcm74p5q1gp2cv8rkcxy5g92p13xxva4";
+      name = "plasma-phone-components-5.21.0.tar.xz";
     };
   };
   plasma-sdk = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/plasma-sdk-5.20.90.tar.xz";
-      sha256 = "1j2i1krk4w392skx29hsm2jccqnfrvjx5mnax42066bbjs4gnz10";
-      name = "plasma-sdk-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/plasma-sdk-5.21.0.tar.xz";
+      sha256 = "0qn59yv3sd8yp87sbnnfn2m0wn95clica1fq4zw3bh0zlgw0l2wk";
+      name = "plasma-sdk-5.21.0.tar.xz";
     };
   };
   plasma-systemmonitor = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/plasma-systemmonitor-5.20.90.tar.xz";
-      sha256 = "10vlmakpbwx1vcgdnb0dfhjladizr047dr9jbryj7nwc21j5ljn3";
-      name = "plasma-systemmonitor-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/plasma-systemmonitor-5.21.0.tar.xz";
+      sha256 = "0h6m6i11szj7c2rf67js84x6xycs4lbf5vx8lrgw1rqn3i02yxcp";
+      name = "plasma-systemmonitor-5.21.0.tar.xz";
     };
   };
   plasma-tests = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/plasma-tests-5.20.90.tar.xz";
-      sha256 = "1p07h5qbb4hrk770kg4n9zpx2yxml5xbk3a0r2zw13awjwrnphzz";
-      name = "plasma-tests-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/plasma-tests-5.21.0.tar.xz";
+      sha256 = "1z49dl8bmni9k19d5j9sa3nd02p02m5x4w9cb75w5w1ciaq3sqb5";
+      name = "plasma-tests-5.21.0.tar.xz";
     };
   };
   plasma-thunderbolt = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/plasma-thunderbolt-5.20.90.tar.xz";
-      sha256 = "0jybgq2k45azni0csg2qijxz4zagv5j66vvwslncy2rwwapcdzs1";
-      name = "plasma-thunderbolt-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/plasma-thunderbolt-5.21.0.tar.xz";
+      sha256 = "1kywxh06yfsqih517hly3ra18a3rq278imyvkrj5b4fjsczc404g";
+      name = "plasma-thunderbolt-5.21.0.tar.xz";
     };
   };
   plasma-vault = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/plasma-vault-5.20.90.tar.xz";
-      sha256 = "0y7czrfpwja5px4lmvrjh1p5xngwbavhpk4g6h2vb4gzshz338kq";
-      name = "plasma-vault-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/plasma-vault-5.21.0.tar.xz";
+      sha256 = "13la88yi85hi85r4cs3jxwhhm1m1z7l8pgjfcfm6n75jm0ij7fya";
+      name = "plasma-vault-5.21.0.tar.xz";
     };
   };
   plasma-workspace = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/plasma-workspace-5.20.90.tar.xz";
-      sha256 = "064qlf1jvrw9svh7sjab06vlip9x6vzv8a4rh40b09d235ci2ihb";
-      name = "plasma-workspace-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/plasma-workspace-5.21.0.tar.xz";
+      sha256 = "1m6bl1n2qd88kvx9vccpbw16kg4rg0zs2vbl81gli2wamnxhnzzs";
+      name = "plasma-workspace-5.21.0.tar.xz";
     };
   };
   plasma-workspace-wallpapers = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/plasma-workspace-wallpapers-5.20.90.tar.xz";
-      sha256 = "171jcdlr1zpnagqghix1m08r9jwq738mcxlzh9c4fxh122x34hk4";
-      name = "plasma-workspace-wallpapers-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/plasma-workspace-wallpapers-5.21.0.tar.xz";
+      sha256 = "11w3129xrgyj91jp3pm1iy7fi088g1jybh4a5fagmac4x0hlwsz7";
+      name = "plasma-workspace-wallpapers-5.21.0.tar.xz";
     };
   };
   plymouth-kcm = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/plymouth-kcm-5.20.90.tar.xz";
-      sha256 = "1aj7w2k1m5901c7m6jsbsr041ydwgl6k630gxhva1s3p7g94mp9n";
-      name = "plymouth-kcm-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/plymouth-kcm-5.21.0.tar.xz";
+      sha256 = "07zjb75qcmhz3cinyvmlx44pibi4p540kmghr79n8z5z314dzzir";
+      name = "plymouth-kcm-5.21.0.tar.xz";
     };
   };
   polkit-kde-agent = {
-    version = "1-5.20.90";
+    version = "1-5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/polkit-kde-agent-1-5.20.90.tar.xz";
-      sha256 = "0q4gy13gan68kv9fw81pv4k3x9cwx1zl8d0szrdcsjf99fc00y9d";
-      name = "polkit-kde-agent-1-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/polkit-kde-agent-1-5.21.0.tar.xz";
+      sha256 = "12z8m08w8gwkfv32hggwacvrai7slijs3vbf1rwc0q9bma564ra5";
+      name = "polkit-kde-agent-1-5.21.0.tar.xz";
     };
   };
   powerdevil = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/powerdevil-5.20.90.tar.xz";
-      sha256 = "0dihcn6qyzclywnm38wj57mbwsr8cp861nj676lzwi7ijdw34y4q";
-      name = "powerdevil-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/powerdevil-5.21.0.tar.xz";
+      sha256 = "1fr9d7721i7l3cmyi1q9yyl4xmmbyc0vhxrrn2v7sjs27hgf1sd3";
+      name = "powerdevil-5.21.0.tar.xz";
     };
   };
   qqc2-breeze-style = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/qqc2-breeze-style-5.20.90.tar.xz";
-      sha256 = "0zm9cmw5hh47f3l0kv77zqcph610irh80ayqpj4was0jmng2v47n";
-      name = "qqc2-breeze-style-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/qqc2-breeze-style-5.21.0.tar.xz";
+      sha256 = "0by7js52w14vb7ma29shhb1wzl8wprq9xdy966003yxz1jx1nqkf";
+      name = "qqc2-breeze-style-5.21.0.tar.xz";
     };
   };
   sddm-kcm = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/sddm-kcm-5.20.90.tar.xz";
-      sha256 = "04cm6kaww8nmbvbj6xgfhbv076kjf8hy0acwhn4dbr20d3j8sixr";
-      name = "sddm-kcm-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/sddm-kcm-5.21.0.tar.xz";
+      sha256 = "12hyyh92zvi1bx6r60fynz1zadi8jv25id4zx7qhsb36fk49h9l9";
+      name = "sddm-kcm-5.21.0.tar.xz";
     };
   };
   systemsettings = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/systemsettings-5.20.90.tar.xz";
-      sha256 = "1hjs4adrh6kpc4d537268fln27ah47gp9ksbaivppnx9qy884hr7";
-      name = "systemsettings-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/systemsettings-5.21.0.tar.xz";
+      sha256 = "02p3qbw28q6rjrpqkv2d5znx0rkscqcbx3f4d8yjb7g4ba88c043";
+      name = "systemsettings-5.21.0.tar.xz";
     };
   };
   xdg-desktop-portal-kde = {
-    version = "5.20.90";
+    version = "5.21.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.20.90/xdg-desktop-portal-kde-5.20.90.tar.xz";
-      sha256 = "1l1vphw5crysr912fp4nf6g1jmzbyvdkv04b4735lr0i4chk1ja0";
-      name = "xdg-desktop-portal-kde-5.20.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.0/xdg-desktop-portal-kde-5.21.0.tar.xz";
+      sha256 = "0fakwl100ry210vvslxz94p83y52lvy44acsbb42aln07z7j9kvp";
+      name = "xdg-desktop-portal-kde-5.21.0.tar.xz";
     };
   };
 }
