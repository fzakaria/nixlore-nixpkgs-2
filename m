From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] plasma5: 5.21.0 -> 5.21.1
Date: Fri, 22 Jan 2021 20:40:13 +0000
Message-ID: <110536.patch.1a4ab2408dcc@nixpkgs.nixlore.dev>
In-Reply-To: <110536@nixpkgs.nixlore.dev>
References: <110536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110536/commits/1a4ab2408dccadb9fb74dfff1c5abfb0d22f76d2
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
index 1a29cdadc34e..1a739585efe0 100644
--- a/pkgs/desktops/plasma-5/fetch.sh
+++ b/pkgs/desktops/plasma-5/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/plasma/5.21.0/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/plasma/5.21.1/ -A '*.tar.xz' )
diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
index d8caf49def1f..96a60ac5e4b1 100644
--- a/pkgs/desktops/plasma-5/srcs.nix
+++ b/pkgs/desktops/plasma-5/srcs.nix
@@ -4,419 +4,419 @@
 
 {
   bluedevil = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/bluedevil-5.21.0.tar.xz";
-      sha256 = "1ywrkfgkfmqjhmvi0q6lsw1svk36aizr3x25v48r46mbcppcxrwg";
-      name = "bluedevil-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/bluedevil-5.21.1.tar.xz";
+      sha256 = "0b69gacp5cbl32m92k2j36cqq38lpxlybx3wnzj1148j6wvfbajn";
+      name = "bluedevil-5.21.1.tar.xz";
     };
   };
   breeze = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/breeze-5.21.0.tar.xz";
-      sha256 = "1qqqd9y6y707dj3kasl4wr6i73vy55vjvbzi3xs00cp382si0wdw";
-      name = "breeze-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/breeze-5.21.1.tar.xz";
+      sha256 = "1xdpsc4nf0556x9iimszi287jjks8qpqi45n81iccbcz91i5bnb5";
+      name = "breeze-5.21.1.tar.xz";
     };
   };
   breeze-grub = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/breeze-grub-5.21.0.tar.xz";
-      sha256 = "0mvasvvyf6bxr3g1sfc7fii9qdgnrild61h87hw86gy48mvs838s";
-      name = "breeze-grub-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/breeze-grub-5.21.1.tar.xz";
+      sha256 = "0w0kkdqliliy72f41xps0a2mr0rf4kn08immichcvrm47r9bjr37";
+      name = "breeze-grub-5.21.1.tar.xz";
     };
   };
   breeze-gtk = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/breeze-gtk-5.21.0.tar.xz";
-      sha256 = "15d3yw7zjkrfahmw7rysjvw4vwy7qmicah4pan57hiyj20zryakl";
-      name = "breeze-gtk-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/breeze-gtk-5.21.1.tar.xz";
+      sha256 = "14xq2796n8927362851kffpvxxscw82sm5j9ghsb24hr860zcdk7";
+      name = "breeze-gtk-5.21.1.tar.xz";
     };
   };
   breeze-plymouth = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/breeze-plymouth-5.21.0.tar.xz";
-      sha256 = "116z28rv5qgjadczaw8qsjxl12v2yd4y7cm8zhw9nxbvww9g2k6k";
-      name = "breeze-plymouth-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/breeze-plymouth-5.21.1.tar.xz";
+      sha256 = "0xgxmh5gnjz8r5h97arsb1ddvizfpajw6zfwrkrsiw0kxkb0ppn9";
+      name = "breeze-plymouth-5.21.1.tar.xz";
     };
   };
   discover = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/discover-5.21.0.tar.xz";
-      sha256 = "0316sm9mamk0kz3wqikdfc97hk3qd7g4zhjdgghx5plj52jafghc";
-      name = "discover-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/discover-5.21.1.tar.xz";
+      sha256 = "1a1wmils7ijkvn1x5gqrdg3rv7mcnh0gaaig9ca555qqc2ab0ivl";
+      name = "discover-5.21.1.tar.xz";
     };
   };
   drkonqi = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/drkonqi-5.21.0.tar.xz";
-      sha256 = "1ryqrc679f3w75f5df5n72aq2hbgw9jf7rbnss1468iwkaj3gmys";
-      name = "drkonqi-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/drkonqi-5.21.1.tar.xz";
+      sha256 = "1iqk9mg5bi5yn9ccalwva8yshamrmsx4kfww8imxv8mhmq9p4mib";
+      name = "drkonqi-5.21.1.tar.xz";
     };
   };
   kactivitymanagerd = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/kactivitymanagerd-5.21.0.tar.xz";
-      sha256 = "0rhdg9kxlpbyzs1lj41f6yixvwh7h87xnwaswyf7z7yfcw9vy2jz";
-      name = "kactivitymanagerd-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/kactivitymanagerd-5.21.1.tar.xz";
+      sha256 = "1wzwkyylk4qsiab7jzlw62mfv5r3pxdk3vqyydca112836nhbdj3";
+      name = "kactivitymanagerd-5.21.1.tar.xz";
     };
   };
   kde-cli-tools = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/kde-cli-tools-5.21.0.tar.xz";
-      sha256 = "136pyvm24gh51bvrjrs139vaic037ylzz6w4ddjxary0zi4kl1gn";
-      name = "kde-cli-tools-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/kde-cli-tools-5.21.1.tar.xz";
+      sha256 = "0835323rbb3akhzdnjxb2myfbfz0wh3c5j1jih4l9zqr0ixx9lb3";
+      name = "kde-cli-tools-5.21.1.tar.xz";
     };
   };
   kdecoration = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/kdecoration-5.21.0.tar.xz";
-      sha256 = "03aglly2d4mrizzana8w11vbd3lpmy50z97kwlk8lpqml7yqnap3";
-      name = "kdecoration-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/kdecoration-5.21.1.tar.xz";
+      sha256 = "1qy848hvqiar3vj7cz0srszybqj9sf5lfip8ws0fwllqgsa5v505";
+      name = "kdecoration-5.21.1.tar.xz";
     };
   };
   kde-gtk-config = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/kde-gtk-config-5.21.0.tar.xz";
-      sha256 = "0midb0x8aq4pc62w3vkdhg2k7hkdm1hmx2zwyxx14443yh9kq7km";
-      name = "kde-gtk-config-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/kde-gtk-config-5.21.1.tar.xz";
+      sha256 = "0nq741x9flnyzhgj5h4r1774b11211ab0lcclhlji9ch7kqxs8dc";
+      name = "kde-gtk-config-5.21.1.tar.xz";
     };
   };
   kdeplasma-addons = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/kdeplasma-addons-5.21.0.tar.xz";
-      sha256 = "01zvx00m0yda0xw26swb7v99kvb4dcq1cgbrm02rkzvmh52yaqrk";
-      name = "kdeplasma-addons-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/kdeplasma-addons-5.21.1.tar.xz";
+      sha256 = "0xpki1kabdm4fwifx0xsb0isig9dnzks4zfglrkg9g0nafahsbf8";
+      name = "kdeplasma-addons-5.21.1.tar.xz";
     };
   };
   kgamma5 = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/kgamma5-5.21.0.tar.xz";
-      sha256 = "0lg23wixrpq57645k3c1h78pj6ykdfmihacmwali9lsysnb0a3h4";
-      name = "kgamma5-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/kgamma5-5.21.1.tar.xz";
+      sha256 = "1316l73jj4b41mrsk1vba3g4mdj0q6hxazqqkvzrcinzwr34p3l2";
+      name = "kgamma5-5.21.1.tar.xz";
     };
   };
   khotkeys = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/khotkeys-5.21.0.tar.xz";
-      sha256 = "06prv641mqmmbjjlpylvnawkcfnz5c96cxsc1k0h8fiazlf04dp9";
-      name = "khotkeys-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/khotkeys-5.21.1.tar.xz";
+      sha256 = "1kp6s1qgzz6j5z4widy5hqnwyh90vw3adf47jk54msdzlh2ak0q7";
+      name = "khotkeys-5.21.1.tar.xz";
     };
   };
   kinfocenter = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/kinfocenter-5.21.0.tar.xz";
-      sha256 = "027x8mjwa7p4nj6ksvqrn27vrvj2aymbkpnz7nd8v7fdn7hi6whp";
-      name = "kinfocenter-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/kinfocenter-5.21.1.tar.xz";
+      sha256 = "1fy5985f4zf9v656dfb30c95pkbasx2302qamdxpfhrl465nqn5d";
+      name = "kinfocenter-5.21.1.tar.xz";
     };
   };
   kmenuedit = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/kmenuedit-5.21.0.tar.xz";
-      sha256 = "1lfvh7i19yfj6i2i3ccpdcxawzya7rp1rx7dp9lb42y4spx1ddaa";
-      name = "kmenuedit-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/kmenuedit-5.21.1.tar.xz";
+      sha256 = "1cksy6fn9mx96jnlglzmg0n9817vmypl1lwxdyxncxzw275k0c05";
+      name = "kmenuedit-5.21.1.tar.xz";
     };
   };
   kscreen = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/kscreen-5.21.0.tar.xz";
-      sha256 = "043h5mf85qgxha43399ri74y0zknaq04rja8jzn17xqx9l6s9sna";
-      name = "kscreen-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/kscreen-5.21.1.tar.xz";
+      sha256 = "0w199x0ig7vv7ki17v5paipw1jkkiavj6296zmpbnxn88n6i8jw3";
+      name = "kscreen-5.21.1.tar.xz";
     };
   };
   kscreenlocker = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/kscreenlocker-5.21.0.tar.xz";
-      sha256 = "115hds7sa1ssc42pjc22jv8d0vdxxwd9cyhgd5czpy5s51famffk";
-      name = "kscreenlocker-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/kscreenlocker-5.21.1.tar.xz";
+      sha256 = "1qpmysv7cby0bir4qyr1if3zc1ky43fyzhhxfqc69mcx803iabyv";
+      name = "kscreenlocker-5.21.1.tar.xz";
     };
   };
   ksshaskpass = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/ksshaskpass-5.21.0.tar.xz";
-      sha256 = "0zsbhfhk00rm6g9bi1hs98r67wnb612kxfqi315a1mnm30nascbi";
-      name = "ksshaskpass-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/ksshaskpass-5.21.1.tar.xz";
+      sha256 = "11avkc3qqskq8pkdsq1jikpdh9izghv3algbf67lwl236s8mmdzk";
+      name = "ksshaskpass-5.21.1.tar.xz";
     };
   };
   ksysguard = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/ksysguard-5.21.0.tar.xz";
-      sha256 = "1z16b892laj8yf9bqmma8099i5w7a2lnhkjiw5cqlczxcd44m9iw";
-      name = "ksysguard-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/ksysguard-5.21.1.tar.xz";
+      sha256 = "1fnccjs04b3pvdb8wwmw03g8x4h7zw5q4pxh0gfy7w705w3wkxwm";
+      name = "ksysguard-5.21.1.tar.xz";
     };
   };
   kwallet-pam = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/kwallet-pam-5.21.0.tar.xz";
-      sha256 = "07v9qslv2l92f5rzdv555slwdppdndvhjj6zpc672m572hljqm67";
-      name = "kwallet-pam-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/kwallet-pam-5.21.1.tar.xz";
+      sha256 = "0ybdyalppfypvq26j6lxjfz2zm41kw1nlsyh857z06f0s65257zb";
+      name = "kwallet-pam-5.21.1.tar.xz";
     };
   };
   kwayland-integration = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/kwayland-integration-5.21.0.tar.xz";
-      sha256 = "0g8lkilf5mr72fw10fwcck3nnbh1izazqj2r121zx52aqilr1mxx";
-      name = "kwayland-integration-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/kwayland-integration-5.21.1.tar.xz";
+      sha256 = "0s0gljcfv3sjh63d8bcjmzqgvxrqzjbxj8dsyi68w187dxzca8b4";
+      name = "kwayland-integration-5.21.1.tar.xz";
     };
   };
   kwayland-server = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/kwayland-server-5.21.0.tar.xz";
-      sha256 = "0c8q25pqh7zx8kmzsxbs4dsm90nk81pspzchxwh1h4gc3c8h2zz6";
-      name = "kwayland-server-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/kwayland-server-5.21.1.tar.xz";
+      sha256 = "00d14d8q3jw1h2yyn49wpxndwl5v1clxnialrqgkyli6qkwkf29m";
+      name = "kwayland-server-5.21.1.tar.xz";
     };
   };
   kwin = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/kwin-5.21.0.tar.xz";
-      sha256 = "18g5k6c7g94szd5g84i8abvy7xnddap7jlhnw8s92zvhab0y9w6w";
-      name = "kwin-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/kwin-5.21.1.tar.xz";
+      sha256 = "035w7b9cfg3hv9kw3rab1y9xw4r51psz7csx7nki05nwzx84812s";
+      name = "kwin-5.21.1.tar.xz";
     };
   };
   kwrited = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/kwrited-5.21.0.tar.xz";
-      sha256 = "0i784dvfgfn5vr8pmiffpln3nhk0x97vpxgfp6dyxg0ljwswpq3a";
-      name = "kwrited-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/kwrited-5.21.1.tar.xz";
+      sha256 = "15xsjkxqx48wpzjawv4qpbgh8a48sfrmldgcwhn1cscq8s0marh3";
+      name = "kwrited-5.21.1.tar.xz";
     };
   };
   libkscreen = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/libkscreen-5.21.0.tar.xz";
-      sha256 = "0r83b4lanq8w748jczgpn5zi7aijmsw5x50lk1kvxbzyrjq0xis2";
-      name = "libkscreen-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/libkscreen-5.21.1.tar.xz";
+      sha256 = "0hrgmnvyv5v5d15wj1gynyzk83jj8p9cjhz0q2l41n2rh81rw52z";
+      name = "libkscreen-5.21.1.tar.xz";
     };
   };
   libksysguard = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/libksysguard-5.21.0.tar.xz";
-      sha256 = "11kf54vxs8pf3llifrlnpmr18cchzs16dl0a60z86qnx672fhvqf";
-      name = "libksysguard-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/libksysguard-5.21.1.tar.xz";
+      sha256 = "14zafjp0ikqgkdr8a04idj08xami2xn8cw3scgwfcix3y7mv0ip8";
+      name = "libksysguard-5.21.1.tar.xz";
     };
   };
   milou = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/milou-5.21.0.tar.xz";
-      sha256 = "1msfn1189plhjv70cjsl38rlhk5cz6zfwm08vig8h1b18z6qg6c7";
-      name = "milou-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/milou-5.21.1.tar.xz";
+      sha256 = "095mk7592r4fwkw5f3p8mgc0p2wg8wi347qx8s1yblwjcml86a5f";
+      name = "milou-5.21.1.tar.xz";
     };
   };
   oxygen = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/oxygen-5.21.0.tar.xz";
-      sha256 = "0qsmi7wix9hd6i99cgw8sz7pd3v1ki56b7i2jmzi1ffwx5919hyw";
-      name = "oxygen-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/oxygen-5.21.1.tar.xz";
+      sha256 = "1s5bzdj5l515g4biarrzmkc7vpi0hqbk75rjjkr11fsvkghhphwg";
+      name = "oxygen-5.21.1.tar.xz";
     };
   };
   plasma-browser-integration = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/plasma-browser-integration-5.21.0.tar.xz";
-      sha256 = "038x40vhbm150n8vwyl3zx5a93bm5xazcijicjlvxbva7dzvha7k";
-      name = "plasma-browser-integration-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/plasma-browser-integration-5.21.1.tar.xz";
+      sha256 = "0m99il47932ybsdp5z7apgb9l991wdhbrm3sninflcrg6ag9myp3";
+      name = "plasma-browser-integration-5.21.1.tar.xz";
     };
   };
   plasma-desktop = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/plasma-desktop-5.21.0.tar.xz";
-      sha256 = "0pnlh693gl9z7s61bx7z6wy7nsnv1grkhqp3rrdinx1n281d9igb";
-      name = "plasma-desktop-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/plasma-desktop-5.21.1.tar.xz";
+      sha256 = "1ligy1ps3ajrsg6lvb9ailirgc52sswbknp0zn53n8gka176c555";
+      name = "plasma-desktop-5.21.1.tar.xz";
     };
   };
   plasma-disks = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/plasma-disks-5.21.0.tar.xz";
-      sha256 = "0b6p1j1jbz44wwmvf0w5vqjimsya3n24n296scgiq3nrdjzshjd9";
-      name = "plasma-disks-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/plasma-disks-5.21.1.tar.xz";
+      sha256 = "0py662wlqbx5408rjbxnsa5ccnsaqx2wfy84fvjs4vl73wqmi2nl";
+      name = "plasma-disks-5.21.1.tar.xz";
     };
   };
   plasma-firewall = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/plasma-firewall-5.21.0.tar.xz";
-      sha256 = "1j76gs8xrchqjwcr3lhzsg5caf2mbm0afcxypfyix5gxjz0galss";
-      name = "plasma-firewall-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/plasma-firewall-5.21.1.tar.xz";
+      sha256 = "19q7w9m1vj7gs5d3prraciw00iy0ywjfxlpjhxjiq0s0s0icf1hb";
+      name = "plasma-firewall-5.21.1.tar.xz";
     };
   };
   plasma-integration = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/plasma-integration-5.21.0.tar.xz";
-      sha256 = "10vpywq8jbfp62mkfn0bsziipbq0kzkyp4arpq0x5n9ssfxl507v";
-      name = "plasma-integration-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/plasma-integration-5.21.1.tar.xz";
+      sha256 = "0i51grmjkf9k6z1aq4j69wqdwdnn4rcryvi7b9lfpqaz1phsqhq7";
+      name = "plasma-integration-5.21.1.tar.xz";
     };
   };
   plasma-nano = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/plasma-nano-5.21.0.tar.xz";
-      sha256 = "0cnj0k4yqxjamrj1fsp2s4d8j067n5bkzr1h51kin1m396mq1msi";
-      name = "plasma-nano-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/plasma-nano-5.21.1.tar.xz";
+      sha256 = "0qz14rmnlpk8mc1lgk854zlp032znc27j0wg6a7zsljikbx90dzm";
+      name = "plasma-nano-5.21.1.tar.xz";
     };
   };
   plasma-nm = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/plasma-nm-5.21.0.tar.xz";
-      sha256 = "0pp3hflfd1v9wmv5h71i1aaw0gwi6xbwcnvsr13hvb4d71vwm6vx";
-      name = "plasma-nm-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/plasma-nm-5.21.1.tar.xz";
+      sha256 = "0lg9fkk4lag5pi648jv66b8mzp645xx75y4zylj87yz3i8h9may4";
+      name = "plasma-nm-5.21.1.tar.xz";
     };
   };
   plasma-pa = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/plasma-pa-5.21.0.tar.xz";
-      sha256 = "19vgk3j7bw8fcvvkgpd90dxyqhxb6wi2rbw89knd2hk3rb7akpj8";
-      name = "plasma-pa-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/plasma-pa-5.21.1.tar.xz";
+      sha256 = "17vxvvrii3q46k22k3v94hicvxw7cdfl4rgaqbb8rvy94f2dhvir";
+      name = "plasma-pa-5.21.1.tar.xz";
     };
   };
   plasma-phone-components = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/plasma-phone-components-5.21.0.tar.xz";
-      sha256 = "1hg3nk4dvbsn4vf3n07xxcm74p5q1gp2cv8rkcxy5g92p13xxva4";
-      name = "plasma-phone-components-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/plasma-phone-components-5.21.1.tar.xz";
+      sha256 = "1fzjwc1x40n8wxq9fqm83j07yg9zniilmafcsv0rd80k6v99691i";
+      name = "plasma-phone-components-5.21.1.tar.xz";
     };
   };
   plasma-sdk = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/plasma-sdk-5.21.0.tar.xz";
-      sha256 = "0qn59yv3sd8yp87sbnnfn2m0wn95clica1fq4zw3bh0zlgw0l2wk";
-      name = "plasma-sdk-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/plasma-sdk-5.21.1.tar.xz";
+      sha256 = "0s18lgp8baan9s9qr8wwaq3ah668255whz9xpl2xl1qv9qnr5v28";
+      name = "plasma-sdk-5.21.1.tar.xz";
     };
   };
   plasma-systemmonitor = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/plasma-systemmonitor-5.21.0.tar.xz";
-      sha256 = "0h6m6i11szj7c2rf67js84x6xycs4lbf5vx8lrgw1rqn3i02yxcp";
-      name = "plasma-systemmonitor-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/plasma-systemmonitor-5.21.1.tar.xz";
+      sha256 = "1mfmlnsa2iy4wrdi2hghrapd7j02k3xkv4cfv44pw29i5iihvx6a";
+      name = "plasma-systemmonitor-5.21.1.tar.xz";
     };
   };
   plasma-tests = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/plasma-tests-5.21.0.tar.xz";
-      sha256 = "1z49dl8bmni9k19d5j9sa3nd02p02m5x4w9cb75w5w1ciaq3sqb5";
-      name = "plasma-tests-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/plasma-tests-5.21.1.tar.xz";
+      sha256 = "1qxlwvxwkqgxy6kvd9dqp7wg02gc4j37az20gxglm5s4jf9j47kr";
+      name = "plasma-tests-5.21.1.tar.xz";
     };
   };
   plasma-thunderbolt = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/plasma-thunderbolt-5.21.0.tar.xz";
-      sha256 = "1kywxh06yfsqih517hly3ra18a3rq278imyvkrj5b4fjsczc404g";
-      name = "plasma-thunderbolt-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/plasma-thunderbolt-5.21.1.tar.xz";
+      sha256 = "1v6yjxk30wpr86f1m7zn9sm5vvagcjmqz8b3s9sliv0z69n50fzx";
+      name = "plasma-thunderbolt-5.21.1.tar.xz";
     };
   };
   plasma-vault = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/plasma-vault-5.21.0.tar.xz";
-      sha256 = "13la88yi85hi85r4cs3jxwhhm1m1z7l8pgjfcfm6n75jm0ij7fya";
-      name = "plasma-vault-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/plasma-vault-5.21.1.tar.xz";
+      sha256 = "0mfjmmn3s2piqg8idmndh1klrr3fllka0lx6ckx7bmj1g7z3kr0d";
+      name = "plasma-vault-5.21.1.tar.xz";
     };
   };
   plasma-workspace = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/plasma-workspace-5.21.0.tar.xz";
-      sha256 = "1m6bl1n2qd88kvx9vccpbw16kg4rg0zs2vbl81gli2wamnxhnzzs";
-      name = "plasma-workspace-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/plasma-workspace-5.21.1.tar.xz";
+      sha256 = "0aq2158sijlgz3baslj57kzhmdx3m0zir80qz1svw94grfszjc2a";
+      name = "plasma-workspace-5.21.1.tar.xz";
     };
   };
   plasma-workspace-wallpapers = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/plasma-workspace-wallpapers-5.21.0.tar.xz";
-      sha256 = "11w3129xrgyj91jp3pm1iy7fi088g1jybh4a5fagmac4x0hlwsz7";
-      name = "plasma-workspace-wallpapers-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/plasma-workspace-wallpapers-5.21.1.tar.xz";
+      sha256 = "1pfgzzfhwdgczhrgizwi7rvav1hawwv6zra8nlqnfia8rc4mjs3n";
+      name = "plasma-workspace-wallpapers-5.21.1.tar.xz";
     };
   };
   plymouth-kcm = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/plymouth-kcm-5.21.0.tar.xz";
-      sha256 = "07zjb75qcmhz3cinyvmlx44pibi4p540kmghr79n8z5z314dzzir";
-      name = "plymouth-kcm-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/plymouth-kcm-5.21.1.tar.xz";
+      sha256 = "1il5a60db4brgs0ifmbxhq1ncqg80pkz5pnddbb3vwiwgwrsjziw";
+      name = "plymouth-kcm-5.21.1.tar.xz";
     };
   };
   polkit-kde-agent = {
-    version = "1-5.21.0";
+    version = "1-5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/polkit-kde-agent-1-5.21.0.tar.xz";
-      sha256 = "12z8m08w8gwkfv32hggwacvrai7slijs3vbf1rwc0q9bma564ra5";
-      name = "polkit-kde-agent-1-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/polkit-kde-agent-1-5.21.1.tar.xz";
+      sha256 = "1lm6rl3lfimlfw7yaqk81jdrdi31qbz951vzcss4prwa1iqdi7b2";
+      name = "polkit-kde-agent-1-5.21.1.tar.xz";
     };
   };
   powerdevil = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/powerdevil-5.21.0.tar.xz";
-      sha256 = "1fr9d7721i7l3cmyi1q9yyl4xmmbyc0vhxrrn2v7sjs27hgf1sd3";
-      name = "powerdevil-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/powerdevil-5.21.1.tar.xz";
+      sha256 = "08a9wl97lpcm0qz438ha8avdc6ybsij5vvy3p0ijkdn1psq2974b";
+      name = "powerdevil-5.21.1.tar.xz";
     };
   };
   qqc2-breeze-style = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/qqc2-breeze-style-5.21.0.tar.xz";
-      sha256 = "0by7js52w14vb7ma29shhb1wzl8wprq9xdy966003yxz1jx1nqkf";
-      name = "qqc2-breeze-style-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/qqc2-breeze-style-5.21.1.tar.xz";
+      sha256 = "1k4zl5hbbyk2v9gila8whkh7yniv3nwcgdc73ysc75ivqyzydsix";
+      name = "qqc2-breeze-style-5.21.1.tar.xz";
     };
   };
   sddm-kcm = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/sddm-kcm-5.21.0.tar.xz";
-      sha256 = "12hyyh92zvi1bx6r60fynz1zadi8jv25id4zx7qhsb36fk49h9l9";
-      name = "sddm-kcm-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/sddm-kcm-5.21.1.tar.xz";
+      sha256 = "0j76zwmn2r62hjzv1gni44a9admd38x2s8s30qfc1dzc7nkv61sh";
+      name = "sddm-kcm-5.21.1.tar.xz";
     };
   };
   systemsettings = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/systemsettings-5.21.0.tar.xz";
-      sha256 = "02p3qbw28q6rjrpqkv2d5znx0rkscqcbx3f4d8yjb7g4ba88c043";
-      name = "systemsettings-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/systemsettings-5.21.1.tar.xz";
+      sha256 = "0kzg3raa2f3lwb5qs10g8kzmv6px8fk4z2sq5jnjl3n9zqgzykkr";
+      name = "systemsettings-5.21.1.tar.xz";
     };
   };
   xdg-desktop-portal-kde = {
-    version = "5.21.0";
+    version = "5.21.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.21.0/xdg-desktop-portal-kde-5.21.0.tar.xz";
-      sha256 = "0fakwl100ry210vvslxz94p83y52lvy44acsbb42aln07z7j9kvp";
-      name = "xdg-desktop-portal-kde-5.21.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.21.1/xdg-desktop-portal-kde-5.21.1.tar.xz";
+      sha256 = "1xfnwycrq51sz1r57misrz8acq6yd1vrr5gjir4f1ynfclhf9aj6";
+      name = "xdg-desktop-portal-kde-5.21.1.tar.xz";
     };
   };
 }
