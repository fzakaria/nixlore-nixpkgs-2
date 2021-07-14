From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] plasmaMobileGear: 21.06 -> 21.07
Date: Wed, 14 Jul 2021 05:28:57 +0000
Message-ID: <130151.patch.e4767481a3fb@nixpkgs.nixlore.dev>
In-Reply-To: <130151@nixpkgs.nixlore.dev>
References: <130151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130151/commits/e4767481a3fbd51f4169bc1675f1dfa3166012a4
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - https://www.plasma-mobile.org/2021/07/20/plasma-mobile-gear-21-07/

(Nothing new)
---
 pkgs/applications/plasma-mobile/fetch.sh |   2 +-
 pkgs/applications/plasma-mobile/srcs.nix | 146 +++++++++++------------
 2 files changed, 74 insertions(+), 74 deletions(-)

diff --git a/pkgs/applications/plasma-mobile/fetch.sh b/pkgs/applications/plasma-mobile/fetch.sh
index 754fc3d1ce34..7531dafc63f3 100644
--- a/pkgs/applications/plasma-mobile/fetch.sh
+++ b/pkgs/applications/plasma-mobile/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( http://download.kde.org/stable/plasma-mobile/21.06 -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/plasma-mobile/21.07/ -A '*.tar.xz' )
diff --git a/pkgs/applications/plasma-mobile/srcs.nix b/pkgs/applications/plasma-mobile/srcs.nix
index 509770a4d91e..f8bb5cbdefa2 100644
--- a/pkgs/applications/plasma-mobile/srcs.nix
+++ b/pkgs/applications/plasma-mobile/srcs.nix
@@ -1,150 +1,150 @@
 # DO NOT EDIT! This file is generated automatically.
-# Command: ./maintainers/scripts/fetch-kde-qt.sh pkgs/applications/plasma-mobile/
+# Command: ./maintainers/scripts/fetch-kde-qt.sh pkgs/applications/plasma-mobile
 { fetchurl, mirror }:
 
 {
   alligator = {
-    version = "21.06";
+    version = "21.07";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.06/alligator-21.06.tar.xz";
-      sha256 = "18f1hsfl5glmrs778z8xkcszcs7fj148giz9bs5adg1sczjdja2j";
-      name = "alligator-21.06.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/21.07/alligator-21.07.tar.xz";
+      sha256 = "1zcx21wabsvk42lhcqqw911f26zilbh70vhlp2vpl5f8adhjl9ak";
+      name = "alligator-21.07.tar.xz";
     };
   };
   angelfish = {
-    version = "21.06";
+    version = "21.07";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.06/angelfish-21.06.tar.xz";
-      sha256 = "0yvp307gbj3c8wk7cyk2hdh1r1gy1x7j2mbr8pkl6sfyy0djcy48";
-      name = "angelfish-21.06.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/21.07/angelfish-21.07.tar.xz";
+      sha256 = "0znxzs261924an756bqhnm7y9placxd3ar8fi48vcp3x34kczm3v";
+      name = "angelfish-21.07.tar.xz";
     };
   };
   calindori = {
-    version = "21.06";
+    version = "21.07";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.06/calindori-21.06.tar.xz";
-      sha256 = "0ivfy9n7gcbxpyk6d6zlaj6xnzcvgrn01svild61cza5vcp1dp28";
-      name = "calindori-21.06.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/21.07/calindori-21.07.tar.xz";
+      sha256 = "00c4iklzfd4ap1nm6nh3dl5fzcsmf35i4dhyhz242byriz0k5gw2";
+      name = "calindori-21.07.tar.xz";
     };
   };
   kalk = {
-    version = "21.06";
+    version = "21.07";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.06/kalk-21.06.tar.xz";
-      sha256 = "06i9z3x8c5yiylzk272cbmp88q1bk6plspp6zckwzbmi19pkvmki";
-      name = "kalk-21.06.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/21.07/kalk-21.07.tar.xz";
+      sha256 = "142cy2jz2dnlsmghwnsgb2a4kmxbcr0mw9lxrn98rxfd4bb33pki";
+      name = "kalk-21.07.tar.xz";
     };
   };
   kasts = {
-    version = "21.06";
+    version = "21.07";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.06/kasts-21.06.tar.xz";
-      sha256 = "0kayg137haqfjb2j7bc61vnqq2gp0f24n41lqygwnndh2wyl22x0";
-      name = "kasts-21.06.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/21.07/kasts-21.07.tar.xz";
+      sha256 = "1ivdvhr9z3awa0pr531y4zyp2h63g1whr0kralak2k5n0wpzy44r";
+      name = "kasts-21.07.tar.xz";
     };
   };
   kclock = {
-    version = "21.06";
+    version = "21.07";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.06/kclock-21.06.tar.xz";
-      sha256 = "1h91l2ip15kfd2p85r96npib34gms7zacnn8dqb4j2m6znxjh9ib";
-      name = "kclock-21.06.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/21.07/kclock-21.07.tar.xz";
+      sha256 = "0b1264qpwrw6rbszwbaafbah0awgik4pjq7i3q36w14b5wmjyg64";
+      name = "kclock-21.07.tar.xz";
     };
   };
   keysmith = {
-    version = "21.06";
+    version = "21.07";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.06/keysmith-21.06.tar.xz";
-      sha256 = "01v05m327av4hwn50slay8w1flsgh2as06z582r08y4rrn2q6crg";
-      name = "keysmith-21.06.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/21.07/keysmith-21.07.tar.xz";
+      sha256 = "1vbcxabibxvzh97x028g6vzlgrbi1niiqj89p0icvjz7bsjzfiy7";
+      name = "keysmith-21.07.tar.xz";
     };
   };
   koko = {
-    version = "21.06";
+    version = "21.07";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.06/koko-21.06.tar.xz";
-      sha256 = "117v8m68i4yq0j1lr2xm1c08474xlscxdnxv979gjcz0ghw402q2";
-      name = "koko-21.06.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/21.07/koko-21.07.tar.xz";
+      sha256 = "0sg4h1imb5zxkbn16ybsbiydqimah2cm9asrbjwgnr47ydx176hn";
+      name = "koko-21.07.tar.xz";
     };
   };
   kongress = {
-    version = "21.06";
+    version = "21.07";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.06/kongress-21.06.tar.xz";
-      sha256 = "03nm9jnhv5nqq8l9qp6xxk96vl44dias9y9y59agcs9lz16vxxvz";
-      name = "kongress-21.06.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/21.07/kongress-21.07.tar.xz";
+      sha256 = "0j3jj5xkb1l5bxqz2hi8y66xpi145phrkdgxysq444fwdxp7pr2l";
+      name = "kongress-21.07.tar.xz";
     };
   };
   krecorder = {
-    version = "21.06";
+    version = "21.07";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.06/krecorder-21.06.tar.xz";
-      sha256 = "1l2wq9hwd1dimc8n35hd7cckh8mcjabjv936qzk32c7pychxnz5f";
-      name = "krecorder-21.06.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/21.07/krecorder-21.07.tar.xz";
+      sha256 = "18vyhykwr5az2g2d8m8p8il7znffqzivrfix7r7aqizj7jf46l0y";
+      name = "krecorder-21.07.tar.xz";
     };
   };
   ktrip = {
-    version = "21.06";
+    version = "21.07";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.06/ktrip-21.06.tar.xz";
-      sha256 = "172y49g7h60dksd96fim67c1lmqfpha83rvh5r0hljla8x4jjrip";
-      name = "ktrip-21.06.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/21.07/ktrip-21.07.tar.xz";
+      sha256 = "1aglj0s72ilpb4fgkk6v6i0yg0l3g2918k8whvm63k98y0jwa7r9";
+      name = "ktrip-21.07.tar.xz";
     };
   };
   kweather = {
-    version = "21.06";
+    version = "21.07";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.06/kweather-21.06.tar.xz";
-      sha256 = "0ja0bagsk5rbdmgpakc236vlx1dfk5bnr60cdb1da7pswvxz9gfn";
-      name = "kweather-21.06.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/21.07/kweather-21.07.tar.xz";
+      sha256 = "092fx2w2bv80d6kddj93xw942a85mjbrbzsjqrg9msdbakcxfaal";
+      name = "kweather-21.07.tar.xz";
     };
   };
   plasma-dialer = {
-    version = "21.06";
+    version = "21.07";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.06/plasma-dialer-21.06.tar.xz";
-      sha256 = "1b6zdswy5wfbzcmpy5hmblbv95hb5bwdh6bi7f1r196aw74j4hxl";
-      name = "plasma-dialer-21.06.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/21.07/plasma-dialer-21.07.tar.xz";
+      sha256 = "1f69cfjdjxnldg03xrdrm9jaavmrpc7l8plnfmvria24dq8bzkx0";
+      name = "plasma-dialer-21.07.tar.xz";
     };
   };
   plasma-phonebook = {
-    version = "21.06";
+    version = "21.07";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.06/plasma-phonebook-21.06.tar.xz";
-      sha256 = "0a5vkvysjmp3lbwn9s1pfjijk9mc0yvyp3xshg0w8bz5ky06rs8f";
-      name = "plasma-phonebook-21.06.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/21.07/plasma-phonebook-21.07.tar.xz";
+      sha256 = "0cw3wm2pm3q9d80b23p7ina9jpbq6f8j662plyhdz2dq18c9dyni";
+      name = "plasma-phonebook-21.07.tar.xz";
     };
   };
   plasma-settings = {
-    version = "21.06";
+    version = "21.07";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.06/plasma-settings-21.06.tar.xz";
-      sha256 = "1lvjjdrgk5cxxzsb2knlbh27n7ji1plpcxr2lycfv0fjq51rjsjg";
-      name = "plasma-settings-21.06.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/21.07/plasma-settings-21.07.tar.xz";
+      sha256 = "0cyvbjj4j0778bqslrydllgri7j72jj04yi3rlb7n6i4a5ziaibd";
+      name = "plasma-settings-21.07.tar.xz";
     };
   };
   qmlkonsole = {
-    version = "21.06";
+    version = "21.07";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.06/qmlkonsole-21.06.tar.xz";
-      sha256 = "15rwn0rhx4c7mn68494ylg8ng1pb4afhwwndiarr8fzmi29fgx8l";
-      name = "qmlkonsole-21.06.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/21.07/qmlkonsole-21.07.tar.xz";
+      sha256 = "1y8jv8bspzinxbzz6aj6fwp8118k15vxcqs0jlyjd912kkjpg978";
+      name = "qmlkonsole-21.07.tar.xz";
     };
   };
   spacebar = {
-    version = "21.06";
+    version = "21.07";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.06/spacebar-21.06.tar.xz";
-      sha256 = "14wk35yk7crp9449x23yy8sxg8cnxb7gp6fhnws8zc89w3l2faqn";
-      name = "spacebar-21.06.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/21.07/spacebar-21.07.tar.xz";
+      sha256 = "0xqffhzzs0gzyzdyajksfghzsgsls0f0sbykmywqsk3a0jpr0d1w";
+      name = "spacebar-21.07.tar.xz";
     };
   };
   tokodon = {
-    version = "21.06";
+    version = "21.07";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.06/tokodon-21.06.tar.xz";
-      sha256 = "1xzjq3sqdccarq9a3w54hajqnhlg3lplg17f81sy9yld1as4rria";
-      name = "tokodon-21.06.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/21.07/tokodon-21.07.tar.xz";
+      sha256 = "08mjh75h3ckvmkprjvarjhhkqq8nldyblzlz2q5rmmg682v6mf7v";
+      name = "tokodon-21.07.tar.xz";
     };
   };
 }
