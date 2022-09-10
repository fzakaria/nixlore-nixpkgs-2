From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] melpa-packages: updated 2022-09-10 (from overlay)
Date: Sat, 10 Sep 2022 18:24:46 +0000
Message-ID: <190706.patch.42470f8650b3@nixpkgs.nixlore.dev>
In-Reply-To: <190706@nixpkgs.nixlore.dev>
References: <190706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190706/commits/42470f8650b30af41472d1af04db9642088a6316
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/recipes-archive-melpa.json | 3073 +++++++++--------
 1 file changed, 1716 insertions(+), 1357 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index 48f2183fcb80..2d254503e8ab 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -1139,8 +1139,8 @@
     "auto-complete",
     "rtags"
    ],
-   "commit": "c628efc9b485470a48aec2692d79f7c140bc5b92",
-   "sha256": "03avv7brbrj69368riq3xg4qh65yzl5cyjn9wc2rbyx4jw2q3p4p"
+   "commit": "b9c680e7ca003c103687e790f740d86daa6b4b17",
+   "sha256": "01f1vv71gimhsm6bzh0fxfmap54qs4wqnc5zj9barr9zvwpqmrbn"
   },
   "stable": {
    "version": [
@@ -1846,8 +1846,8 @@
    "deps": [
     "markup-faces"
    ],
-   "commit": "e0d08ee6d29289a475796e22b2298b028c02b408",
-   "sha256": "1dp3av91rwq87vfgwpgi622imbv0z79znnfx0r6f5i06xn1ag5bv"
+   "commit": "00c59c8d952c92c547cb18ba57dff0f673866670",
+   "sha256": "1bs1kcdfkmhaajbrazj12qghgqv4m11jq0w6bpy8cahlpyhk4f4h"
   },
   "stable": {
    "version": [
@@ -2008,11 +2008,11 @@
   "repo": "Malabarba/aggressive-indent-mode",
   "unstable": {
    "version": [
-    20210701,
-    2224
+    20220817,
+    9
    ],
-   "commit": "cb416faf61c46977c06cf9d99525b04dc109a33c",
-   "sha256": "1mlvdxs4jbxxfj57h2hc6yapgz4zzqj80k4psds116kpp0y2r5ja"
+   "commit": "70b3f0add29faff41e480e82930a231d88ee9ca7",
+   "sha256": "1wxr1z0w5lx5pk1lr7ycss38knar8vb655njlqidlhh1cwbw991v"
   },
   "stable": {
    "version": [
@@ -2062,11 +2062,11 @@
   "url": "https://bitbucket.org/agriggio/ahg",
   "unstable": {
    "version": [
-    20220529,
-    1200
+    20220825,
+    1006
    ],
-   "commit": "d93cc73f79f6c29d533c468112181cd4c7b11935",
-   "sha256": "1jq411g0ryxkqw4wig6mlm0dpjzx87cw3x277bcj796s3nxl95ln"
+   "commit": "0e1bb428e1501155dba3f1cbcd789267263ba264",
+   "sha256": "0qavisfyaza5wsg6lksd85y4izy46lyz4vh7wk6m3y4bjxv6rbyn"
   }
  },
  {
@@ -2228,25 +2228,26 @@
   "repo": "wlemuel/alarm-clock",
   "unstable": {
    "version": [
-    20191204,
-    716
+    20220819,
+    1538
    ],
    "deps": [
     "f"
    ],
-   "commit": "644f331071f8b09a898fae490541908b5054d2e6",
-   "sha256": "0yf2mikpxnfl673rv0w7xp1cvlkgvlmzgaixva3ppz6f0wg3vgz6"
+   "commit": "2ca4e5177d2ca9a21fa52f4b4b75711617d5424c",
+   "sha256": "08wdycs32krva7y9pbb24rj6srp4s302nlld5003idd5h5ds3xcv"
   },
   "stable": {
    "version": [
     1,
-    0
+    0,
+    1
    ],
    "deps": [
     "f"
    ],
-   "commit": "2621d3a492d7f4e10a34d9d1d4af015df55a2b1b",
-   "sha256": "1l1q9hkip9yikvppxscf6vy6wls16ryhgyp1x8640v81xh1jy8jb"
+   "commit": "ec41b150ef5ecdd23e732ff41c14c4d6158bacf9",
+   "sha256": "11afq6lnlqdzbll015fx3031bslwfaz5362qgk2ipgqlk872559h"
   }
  },
  {
@@ -2371,16 +2372,16 @@
   "repo": "jwiegley/alert",
   "unstable": {
    "version": [
-    20220808,
-    510
+    20220818,
+    1606
    ],
    "deps": [
     "cl-lib",
     "gntp",
     "log4e"
    ],
-   "commit": "fb92919739b35ec6e9e6db56ca7c10cf7ef1329d",
-   "sha256": "1yik54ksk1al4kb2m0nc1xmcz8333h45c5w9qfg1w23mfg52g11y"
+   "commit": "c39ce68ed8d80fb996fb78eafc06481a54bf27ce",
+   "sha256": "09qcql44d0pkmr4hnql4al269q2naxpybalkqq0zj3x5zbhy7zs0"
   },
   "stable": {
    "version": [
@@ -2489,11 +2490,11 @@
   "repo": "domtronn/all-the-icons.el",
   "unstable": {
    "version": [
-    20220801,
-    1541
+    20220823,
+    1719
    ],
-   "commit": "6f876fa11ef64af20d9b2a44fdabac6446de51ba",
-   "sha256": "1n975ziy5wyfnmmpak1vsj7nqzm5ciw811pcg7rdmc2ljlc90n5p"
+   "commit": "4a4d6269b8b85b0b15954f063e6ce378630d80c0",
+   "sha256": "0y1dpxv8hha8pcxssayy0gaa7jd15ad0hwpmpixg164xzjn0cnb6"
   },
   "stable": {
    "version": [
@@ -2641,15 +2642,15 @@
   "repo": "seagle0128/all-the-icons-ivy-rich",
   "unstable": {
    "version": [
-    20220625,
-    1332
+    20220810,
+    2027
    ],
    "deps": [
     "all-the-icons",
     "ivy-rich"
    ],
-   "commit": "616a39f71484b15d21d89ca40cd174e0ca15b8f4",
-   "sha256": "0k3lg23jd83cav74rvpmwv3v7b7700ih4jgs2hilwszs8kq2kn5g"
+   "commit": "5b20fd336f248104a9ab1f8cb37c21d636ea2974",
+   "sha256": "1za64mbaaymasc6rxvvly417n3ar6ks412rx3xz2xnd2a088b2dp"
   },
   "stable": {
    "version": [
@@ -2715,8 +2716,8 @@
     20220704,
     644
    ],
-   "commit": "cd007b1627afc450a30183da82e50d611afe6b8e",
-   "sha256": "19fw0ayfha9py11bn564knbi6yzf3cjvzn4pg183mk4lb8h3964h"
+   "commit": "6ba4b3cc6c7891adff408e58e9ed399d9effbea9",
+   "sha256": "1ziqc129n7pvmwpa4s14d2f7d0xs5b4hy3kajsbqdkvfjy1cd3ql"
   },
   "stable": {
    "version": [
@@ -2988,10 +2989,10 @@
  },
  {
   "ename": "ancient-one-dark-theme",
-  "commit": "df6184184228dfdb0b0e4a770c30c67d05a9bf94",
-  "sha256": "064yiab7ll7nwls7p8cyh8glmzr4msmdhl4vvvy45ll5diyfbkfa",
+  "commit": "28c4d0f2fb9519f4d40eea0b11a0404fb8b6c9dd",
+  "sha256": "1rjchaq292x17w0l1zck6h0nl495nb7gwvzxr4hyjk0llkjkln0y",
   "fetcher": "github",
-  "repo": "holodata/ancient-one-dark-emacs",
+  "repo": "sigvt/ancient-one-dark-emacs",
   "unstable": {
    "version": [
     20211030,
@@ -3009,11 +3010,14 @@
   "repo": "fernando-jascovich/android-env.el",
   "unstable": {
    "version": [
-    20200722,
-    1403
+    20220810,
+    1449
    ],
-   "commit": "5c6a6d9449f300eec4f374a5410edc1cbab02e40",
-   "sha256": "182b3fd85q3x5ynnfnjb01phhq1glf1wxj5rz8zx43ddnzz9ahmn"
+   "deps": [
+    "s"
+   ],
+   "commit": "d2890f1156ed184314adbfcf01cdceb6ea79b10d",
+   "sha256": "1innx53w0vrsg6b7h4kiyy97kjjlcwx080h3hlrfrvnmmmawwfl5"
   }
  },
  {
@@ -3271,8 +3275,8 @@
     20200914,
     644
    ],
-   "commit": "5d2d77abbc0c97f5b23d7089797c3ef8796508dc",
-   "sha256": "1ayprcd7alryqz89p5gi3wawbc72210r7j8jw7naind7wwkjz386"
+   "commit": "b382d7d376fad3429940de2fa0d399519e172cfc",
+   "sha256": "1z3nlvpj5m51hb207niqhclsg8i2g138ynsng20ik8ifwm72a1bj"
   },
   "stable": {
    "version": [
@@ -3627,8 +3631,8 @@
  },
  {
   "ename": "apel",
-  "commit": "4976446a8ae40980d502186615902fc05c15ec7c",
-  "sha256": "0zrm8m66p3aqr0108s3cj6z4xqbg2hx37z1pam4c65bqlhh74s8y",
+  "commit": "746947a065c8fd26bfb540c96d869d05a0bd9b53",
+  "sha256": "0cxd1k4xzv1dad402kkhng9k3rjhmiymdih4z4vsg0alngcrdndm",
   "fetcher": "github",
   "repo": "wanderlust/apel",
   "unstable": {
@@ -3648,11 +3652,11 @@
   "repo": "radian-software/apheleia",
   "unstable": {
    "version": [
-    20220620,
-    2151
+    20220821,
+    2221
    ],
-   "commit": "12804a50206c708570104637472411288d6133f5",
-   "sha256": "1dw9d1xm1c1l528bbrm0gckg0qnn9364g37fi41mi10cg6fvi04c"
+   "commit": "04366a90dfc1063c4a22ea2e4ccaa48303a457e0",
+   "sha256": "15zkq1jwsmpapck5njm4dgb8nqpjacpsrbp4c51jmgggys75phcx"
   },
   "stable": {
    "version": [
@@ -3808,11 +3812,11 @@
   "repo": "waymondo/apropospriate-theme",
   "unstable": {
    "version": [
-    20220612,
-    1555
+    20220817,
+    235
    ],
-   "commit": "17ec6fc0f43f7c0bcb970e2b71b8674891a464c7",
-   "sha256": "1w6y3j5r1ngjx08ymqkfp7xjlycrij9bmcnn6pw2jpih3zgzsyny"
+   "commit": "07265cc0122d3bde62615e8f5671e271598d95da",
+   "sha256": "18kdrnx264bf2k59b6355b1fbpqd02c5rjr9sfhafpgwg0265d6h"
   },
   "stable": {
    "version": [
@@ -3942,8 +3946,8 @@
     20210511,
     653
    ],
-   "commit": "a93de7e8fef202163df4657f2ab522b57f70f202",
-   "sha256": "1jmwjz1ldr0lgh3vvpn8y6qzpqzavmdqcgf9jz4sx0v8nd5hr4pn"
+   "commit": "603f9f4d7d9cb37b005b8f10e5105636dc559217",
+   "sha256": "0qip4pcl0mdlymapvksg7853xmqs8v322d6wjk7p2vbh8vb1qp21"
   }
  },
  {
@@ -4067,15 +4071,15 @@
   "repo": "slotThe/arxiv-citation",
   "unstable": {
    "version": [
-    20220706,
-    706
+    20220816,
+    542
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "a10af07419b66559569362ea57d897d988c17760",
-   "sha256": "05109ci3nccisjrn1ycx642zdas126g4vfvszbafb758777x9a02"
+   "commit": "e41d5b90a00b79849cd2fd405b2af75a53b15abe",
+   "sha256": "1j5cgkiksmgl6slacs5q7wrzyd8bqh3q1yn0rivvfn2v2fxzd5fk"
   }
  },
  {
@@ -4274,20 +4278,20 @@
   "repo": "jwiegley/emacs-async",
   "unstable": {
    "version": [
-    20220807,
-    1541
+    20220820,
+    530
    ],
-   "commit": "6d164db151c4ab68242662342f71741b8594762f",
-   "sha256": "08njlpivli93jc8z5sklwas6m1mjizsn8m46dfsswwnxpsl3zsd7"
+   "commit": "73f825fd739875e4b8e10d47d497df402bbb61e7",
+   "sha256": "0rha8s43hx1angz37a80d38m9hlwwl900hy8cljfy2a4cx16h67r"
   },
   "stable": {
    "version": [
     1,
     9,
-    4
+    6
    ],
-   "commit": "67c369555de998eaabd60056dead038c6c50b8fd",
-   "sha256": "0hhpyxb3d531jb2f3wvzx25183f0anm8nxv6mh0p825q2gkm6ly7"
+   "commit": "370ead445f5d0fc21b7338e05a64830c410368a3",
+   "sha256": "1q480ss2jgijdpy6pa4xrjni9pf5q6dwf8hv052fhdpi55bmfdn2"
   }
  },
  {
@@ -4298,15 +4302,15 @@
   "repo": "chuntaro/emacs-async-await",
   "unstable": {
    "version": [
-    20200117,
-    828
+    20220825,
+    946
    ],
    "deps": [
     "iter2",
     "promise"
    ],
-   "commit": "deef2bb343463f5196545f1dd8c2a32d0cb3b146",
-   "sha256": "0aav9qdswnw7ynqlzn0sm34as5fj2d85syxgg8zjabzp6646ay29"
+   "commit": "46cd65bdac59c85ce54e3bf3ce6ea2849a0331d4",
+   "sha256": "1x4i5rbp2srv7cwdm4nm7xkli56r9j7rdlbn5khp6fgaiwzldj6i"
   },
   "stable": {
    "version": [
@@ -4379,8 +4383,8 @@
     20220704,
     644
    ],
-   "commit": "074183f5d4fe77c9b5f1d0c90287a41aaa3e5eff",
-   "sha256": "08dc48b4phwgll55qmc8ha8wakckpv7nraacnzlx589hbjd2dsvx"
+   "commit": "5ddd52c752fc60096ed3cf939d773b60f781e325",
+   "sha256": "0c7lybh5bz21yppjp9vx58vzg3swa0l267hv2pdli7l3cdczbkw6"
   },
   "stable": {
    "version": [
@@ -4403,8 +4407,8 @@
     20220704,
     644
    ],
-   "commit": "14639839f5e206b315c800ab4dc09d2d1693fa0b",
-   "sha256": "0iry5q6vh0528npf50nxxvdv7hzfsb8sni83mnhk1nckldsbwv05"
+   "commit": "e5047b5fd68b540e2653aa5915da80c70201544d",
+   "sha256": "0ascwmiia56b24vshx9kcr54gk4vlz06gdajgjja7y9wj9cq2b1w"
   },
   "stable": {
    "version": [
@@ -4495,8 +4499,8 @@
   "repo": "jyp/attrap",
   "unstable": {
    "version": [
-    20220124,
-    1253
+    20220822,
+    1348
    ],
    "deps": [
     "dash",
@@ -4504,8 +4508,8 @@
     "flycheck",
     "s"
    ],
-   "commit": "19a520ecb99529790906a1fb5599acdf2b4f005f",
-   "sha256": "15jv6bng8xnkng005n1qbbg5lngjyq7mb5q6x3j77bkb3l8pnr9d"
+   "commit": "62fbd5f2665f0001f9c6a2dd0622edda7f4431da",
+   "sha256": "0b1vzhq5s10wifad7x1m5yiwrry9zwxqhpdvkkvyhbzdlf9c2668"
   },
   "stable": {
    "version": [
@@ -4704,8 +4708,8 @@
     "keytar",
     "s"
    ],
-   "commit": "c69176b476c9424a42d19ef8c200fcf2dc850749",
-   "sha256": "10wv8g2m4kvr3yj04v3rs6c65wcqy2n83ql362sn32kh4lp01g4l"
+   "commit": "1f38686e5818eba4d570ce3dec1e2130adc2a648",
+   "sha256": "0zl977a8rsqg4ka8nqnp9fwfh8q1v0lj4s1r62mhiw09gn06nh1k"
   },
   "stable": {
    "version": [
@@ -4848,8 +4852,8 @@
     "cl-lib",
     "popup"
    ],
-   "commit": "8f33bc4fecb653d48d70a4902078f9d493eb882f",
-   "sha256": "03vsf4n150bgvqsrk07pjzfh6g5hlzgn842mqa4nxlzy70xqqdzx"
+   "commit": "561e010b6b5e7df60e59309464d2793ef2c8cd40",
+   "sha256": "0dyb663ja5bdlla4a1dyzvqba5pq3g4dvx99698awnhnf2nxjdpr"
   },
   "stable": {
    "version": [
@@ -5191,8 +5195,8 @@
    "deps": [
     "ht"
    ],
-   "commit": "616c1391646da49aa3b5a6034d0f8d6a987d5e8c",
-   "sha256": "1nw96894f4aylh4rljk15s0wfq0skmcj76b8hpmf3kf51jwq09bq"
+   "commit": "b0cf431f3020c91988cc807a7088b44354935539",
+   "sha256": "1f0wmxrs054ixkr506s02p9bbw0z1adggls20xwh8zjnwvc7718i"
   },
   "stable": {
    "version": [
@@ -5341,8 +5345,8 @@
     20220704,
     639
    ],
-   "commit": "955a25bf371fe7edc7c1c5fdda0578731273c108",
-   "sha256": "00rz98vm2hr7vhqsfyz0fdp82vnq34cpnw8hgp02dv232amldlra"
+   "commit": "7e47763d127ccebcf58aa5fce5daf14260b5d55b",
+   "sha256": "0fjb171qz9jpsr3kjlhm38rxg196r2s4cwajmvbj7x9scfrmqnlq"
   },
   "stable": {
    "version": [
@@ -5640,28 +5644,26 @@
   "repo": "jasonm23/autothemer",
   "unstable": {
    "version": [
-    20220809,
-    906
+    20220824,
+    2009
    ],
    "deps": [
-    "cl-lib",
     "dash"
    ],
-   "commit": "3223cd8867fb75a109e41ccce98ab0e89d0a4f1b",
-   "sha256": "1rwz8hdmycmvak1w5sriwf1pwahham77vyab6jngdw8x9ngxabnx"
+   "commit": "378f8707bdd944f19b6fd4544359e993c9113752",
+   "sha256": "1p7ii7f0w607zxyqnr8ivi0n0sg2p93pi6dpd9kjqywdagqyrnw1"
   },
   "stable": {
    "version": [
     0,
     2,
-    5
+    9
    ],
    "deps": [
-    "cl-lib",
     "dash"
    ],
-   "commit": "3223cd8867fb75a109e41ccce98ab0e89d0a4f1b",
-   "sha256": "1rwz8hdmycmvak1w5sriwf1pwahham77vyab6jngdw8x9ngxabnx"
+   "commit": "378f8707bdd944f19b6fd4544359e993c9113752",
+   "sha256": "1p7ii7f0w607zxyqnr8ivi0n0sg2p93pi6dpd9kjqywdagqyrnw1"
   }
  },
  {
@@ -6320,11 +6322,11 @@
   "repo": "base16-project/base16-emacs",
   "unstable": {
    "version": [
-    20220725,
-    353
+    20220821,
+    127
    ],
-   "commit": "36cd6ed044ee37e399fc5d0db8070ae79fb06800",
-   "sha256": "1v0i80iydmzrd8z1ri1dmg9bqj13xvr21lwvaqpq9jxh7iq1b9a8"
+   "commit": "d70a96152a3d2d66776012ec7e578f93d7c6aa2c",
+   "sha256": "0cn3pbsjyksi1a8hvvm1s3xyanbv5yw71l4ik349ilf7k9l7n23d"
   },
   "stable": {
    "version": [
@@ -6424,14 +6426,14 @@
   "repo": "dykstrom/basic-mode",
   "unstable": {
    "version": [
-    20210316,
-    1253
+    20220823,
+    1148
    ],
    "deps": [
     "seq"
    ],
-   "commit": "eaa5f24d2fb303d9e5d7de2a28c7c18b01532ab6",
-   "sha256": "1qvrf6mdrxzzd66888saddjrg5008rrgk0shg6vsyd39gk2bai22"
+   "commit": "8d7f66ba38d003d7ee6ff271482edfabf146963c",
+   "sha256": "0aq1rkd4bwzwfdbzv19m038akj91476l3d1wsmrndbqsnrpj7ngr"
   },
   "stable": {
    "version": [
@@ -6788,14 +6790,11 @@
   "repo": "Titan-C/cardano.el",
   "unstable": {
    "version": [
-    20220718,
-    1440
-   ],
-   "deps": [
-    "dash"
+    20220810,
+    1529
    ],
-   "commit": "40d04a0baf5c3d1087b18cc03595c573a1b5891d",
-   "sha256": "1z2kvv5im24h7hqmz2yhpar6d6cp4hzhzk6kxgrdrwgywpaf0bdx"
+   "commit": "5e1bf8b8ffa4c75bece7a93feab9858f0e7d676e",
+   "sha256": "0n2zf8pqaylrjy9w2qdir9hch7zhmrkcxnajnrbjswn1cwk8l2mm"
   }
  },
  {
@@ -6838,11 +6837,11 @@
   "repo": "DamienCassou/beginend",
   "unstable": {
    "version": [
-    20220803,
-    1431
+    20220824,
+    1605
    ],
-   "commit": "eb77d82dc88846c5715353b7fd99c9030a2e2ee7",
-   "sha256": "0xswh4wfrnwzwsrxmfsvfm1bcdviwfs2hhdark62l37s5xx6dcc9"
+   "commit": "d0aec04c05911a0d47b34625959e1950ead4e4bd",
+   "sha256": "17m0dv2z8yf3cnc9fbvxcbg6mbk9vycws38rw6x5b05dg4vpi1pf"
   },
   "stable": {
    "version": [
@@ -7002,8 +7001,8 @@
     20220704,
     645
    ],
-   "commit": "9ec8cb24751784cc114263728d7565fd473facd7",
-   "sha256": "1dvl99px3y1wv275ygrm224kpnwaalfdxqwwkx4qbgb8lgmbmha7"
+   "commit": "6ca5c402757710eba2c20c382ea532aa10f054a2",
+   "sha256": "07rfq5ms5ddyc2nb1abcc0xc3yrwcjyzs3xxh96z2n57wbp45y8p"
   },
   "stable": {
    "version": [
@@ -7387,8 +7386,8 @@
     "bind-key",
     "key-chord"
    ],
-   "commit": "e5f64cc6d9d0df3721b319eeecca1f4f49ea86a3",
-   "sha256": "1108x07jf9cfgi5wyy18v0dr6vjpssl19032q9g0vci5mpi5k123"
+   "commit": "e2d173b1200865a9efd5c2066831a230497582c0",
+   "sha256": "1m5987l96xlpxz0aiczc1nifrsjh33z9z7biryb47khdgizhy931"
   },
   "stable": {
    "version": [
@@ -7412,11 +7411,11 @@
   "repo": "jwiegley/use-package",
   "unstable": {
    "version": [
-    20220809,
-    42
+    20220815,
+    1925
    ],
-   "commit": "e5f64cc6d9d0df3721b319eeecca1f4f49ea86a3",
-   "sha256": "1108x07jf9cfgi5wyy18v0dr6vjpssl19032q9g0vci5mpi5k123"
+   "commit": "e2d173b1200865a9efd5c2066831a230497582c0",
+   "sha256": "1m5987l96xlpxz0aiczc1nifrsjh33z9z7biryb47khdgizhy931"
   },
   "stable": {
    "version": [
@@ -8023,8 +8022,8 @@
    "deps": [
     "cl-lib"
    ],
-   "commit": "af929c164c4ffaee0c33ba97c06733f0ce9431d4",
-   "sha256": "0qq3a48650brpif3j8kwg9lm2bk5izv1bm9ff1mk7x0anjkcv1hy"
+   "commit": "449c17b5f25513398173f265b272fc1f9178a6e2",
+   "sha256": "15b4jc1zyv333llar95mq9hwim5izkvxz7jldz55y7d29jax92x6"
   },
   "stable": {
    "version": [
@@ -8106,8 +8105,8 @@
   "repo": "boogie-org/boogie-friends",
   "unstable": {
    "version": [
-    20220726,
-    1637
+    20220815,
+    1808
    ],
    "deps": [
     "cl-lib",
@@ -8116,8 +8115,8 @@
     "flycheck",
     "yasnippet"
    ],
-   "commit": "0a736ab6e9669e755141db5afefbfe8cd5df6961",
-   "sha256": "0mg5w8zvavw4g9iaivsbg1r42vzjjcbzq0zprwl0x09p8z23drga"
+   "commit": "986458f66a4f306e4697b71806c9a797940cf92c",
+   "sha256": "0pzrf6by8nkm4gy1vlramanxiwpxa4jhh6hfxdbmipmjwci1vkq9"
   }
  },
  {
@@ -8190,16 +8189,16 @@
   "repo": "jyp/boon",
   "unstable": {
    "version": [
-    20220502,
-    1850
+    20220822,
+    1348
    ],
    "deps": [
     "dash",
     "expand-region",
     "multiple-cursors"
    ],
-   "commit": "db7b6083d390e3febf82f9af5782e1a36d30093c",
-   "sha256": "1i6wff18rlhdncm8qaz5zmrl4g5bl4h13yw9y635nlzzailmjjvj"
+   "commit": "ccf3e5c0c92f0f73d20f14cad0337e4cb0907a9b",
+   "sha256": "0b1dyi9l2cjqpkc22vv0r7bx5k2imv61zsq5dn93yzrz5sab4kg1"
   },
   "stable": {
    "version": [
@@ -8223,15 +8222,15 @@
   "repo": "emacscollective/borg",
   "unstable": {
    "version": [
-    20220803,
-    1958
+    20220812,
+    1139
    ],
    "deps": [
     "epkg",
     "magit"
    ],
-   "commit": "47122b6559f4990c03e0b26d6e123e7f9f46525b",
-   "sha256": "00ihsfsinjy0cvgb64chixffv6afb5qj5sidq6699g79xpvdhp1i"
+   "commit": "d3cdc176ee72e3e3feac6dd6b527cff5dcf788eb",
+   "sha256": "0nw1vnw60h366a4i97gp2vjly2n4bvj5y645f6wqaabqxbglz463"
   },
   "stable": {
    "version": [
@@ -8722,14 +8721,14 @@
   "repo": "astoff/buffer-env",
   "unstable": {
    "version": [
-    20220728,
-    1835
+    20220811,
+    1159
    ],
    "deps": [
     "compat"
    ],
-   "commit": "7c176d043445ea94fe924a715158c25b91ec4776",
-   "sha256": "0badxbj4whqcz8pkwzhp2fxppgcfqrrf0cciwnxy1nyamcrf0y7z"
+   "commit": "9ccfbd07c4b2e2af38fe315ce7e3d905298d2fdd",
+   "sha256": "1hsf5r96pd3j4s90xym3dkrsnxqg8pwlmrj93p0xvdr493gms2a4"
   }
  },
  {
@@ -8849,20 +8848,20 @@
  },
  {
   "ename": "buffer-sets",
-  "commit": "61d07bbe7201fc991c7ab7ee6299a89d63ddb5e5",
-  "sha256": "1xj9fn2x4kbx8kp999wvz1j68znp7j81zl6rnbaipbx7hjpqrsin",
+  "commit": "1fb027a2f96f47ca0f06d78e37049042fe56b413",
+  "sha256": "0i66zjk6krr9i8y7day535yaa996ipj73lfsiibhv0nz2xzknpjy",
   "fetcher": "git",
-  "url": "https://git.flintfam.org/swf-projects/buffer-sets.git",
+  "url": "https://git.sr.ht/~swflint/buffer-sets",
   "unstable": {
    "version": [
-    20170718,
-    340
+    20220821,
+    1413
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "bc84c2f79a33609cccf3c996101125859b2e26ab",
-   "sha256": "0xw3fs8v3ciw0kvdb2nvs4wk5fjpl012hisv9ypx0nhszzyggrs6"
+   "commit": "d0e4c86960d0a36cabdc34d860722fd304646a88",
+   "sha256": "03c3msy03130glqg1mxcrj1acy6cgvmz8931p2970i5zn3sys7yc"
   }
  },
  {
@@ -8930,8 +8929,8 @@
     20220704,
     646
    ],
-   "commit": "8be8508ad5570b1487d9d2fc1b5aa71558f2d0f5",
-   "sha256": "19k4xxalcirxis6s8gci9hyp8l6vw1dx9z31nnvihb3yd932816i"
+   "commit": "b0c18216904581d6223e76626821a266355830da",
+   "sha256": "1l7rdx7q13v6l1x5brw28whv546hr3k1hqhhrf9qdxygwwyib42d"
   },
   "stable": {
    "version": [
@@ -9329,19 +9328,19 @@
   "repo": "jorgenschaefer/emacs-buttercup",
   "unstable": {
    "version": [
-    20220629,
-    2119
+    20220814,
+    2150
    ],
-   "commit": "62176a39ee6aa990c96e97c13ee4992355f0a122",
-   "sha256": "0j9qaa45r14kyqv44jhnygc03xzvw2k7rfaai99v7xl6a6aj4p8k"
+   "commit": "e2b77ac49cc61c32566f22b84ba304a5703ff7b3",
+   "sha256": "1xymh8nywhb00ylggjfmad1vxqrzw59mzxhd0jhy5c9z8qsvms44"
   },
   "stable": {
    "version": [
     1,
-    25
+    26
    ],
-   "commit": "ba62f80555d46faf49dc451c0ad20f39f6a170ab",
-   "sha256": "0fsysvsypda6b7azc15bpaprq3bwx4gb6rlq2mj6f8rgwdqc8153"
+   "commit": "9022546ebf2f492e9f3ce92e02ed893bcecab027",
+   "sha256": "1zr9lczdr9dfh99n079d5advxm9p32a8f984dx14f3jn5mx750b1"
   }
  },
  {
@@ -9670,6 +9669,21 @@
    "sha256": "04yg0rf6i95s913hs6zn01rajpbc1gk2hcpzkxyjy3mj1lqhh45s"
   }
  },
+ {
+  "ename": "calc-prog-utils",
+  "commit": "bd54f7a1085278bfda388607096917c80095349c",
+  "sha256": "0pihlnh74rclp9qjz1nsf9cgcj3glp4vkbvr2gz48sf83yaa7379",
+  "fetcher": "github",
+  "repo": "Jesse-Millwood/calc-prog-utils",
+  "unstable": {
+   "version": [
+    20220820,
+    1855
+   ],
+   "commit": "190acfda56660a2d75df2d9eac5b14edaccccd80",
+   "sha256": "0p2wl4c5rqr7hfwzb22hx8mj6c2wbk9rlzm41h8h4z8qqhfvv2lr"
+  }
+ },
  {
   "ename": "calendar-norway",
   "commit": "c5d01230027d5cec9da2545a9ce9270a611f6567",
@@ -10010,11 +10024,11 @@
   "repo": "minad/cape",
   "unstable": {
    "version": [
-    20220804,
-    2211
+    20220819,
+    1710
    ],
-   "commit": "ab2f4ec9ec778d256c7e4b3490ecd50269c422f0",
-   "sha256": "1ivhf9xvhxz8k53fk2m03s4967hcyghacgrbg7sc0mywhdf0ba1f"
+   "commit": "f360464007386b36952b4c3ba0a977f056d0ee19",
+   "sha256": "1chf8yqpi4hjd98gm27gzx72j7grhy7zf447cynhphl1lvp9fa96"
   },
   "stable": {
    "version": [
@@ -10036,8 +10050,8 @@
     20210707,
     2310
    ],
-   "commit": "a41bf576b2d4f27696e9366e69072359138612c2",
-   "sha256": "03ag1lzclyx0khz5cai4x1a0zqkllp1xmhgyfj27lla8qr18y8vg"
+   "commit": "577e258e754426ffb731af139de745bce8b44312",
+   "sha256": "0bqcxa4hqfr9a5am0bmb0ixna50009n3gm3zhhq6ngiassqr2dwy"
   },
   "stable": {
    "version": [
@@ -10102,8 +10116,8 @@
     "yaml-mode",
     "yasnippet"
    ],
-   "commit": "40d04a0baf5c3d1087b18cc03595c573a1b5891d",
-   "sha256": "1z2kvv5im24h7hqmz2yhpar6d6cp4hzhzk6kxgrdrwgywpaf0bdx"
+   "commit": "5e1bf8b8ffa4c75bece7a93feab9858f0e7d676e",
+   "sha256": "0n2zf8pqaylrjy9w2qdir9hch7zhmrkcxnajnrbjswn1cwk8l2mm"
   }
  },
  {
@@ -10124,8 +10138,8 @@
     "yaml",
     "yaml-mode"
    ],
-   "commit": "40d04a0baf5c3d1087b18cc03595c573a1b5891d",
-   "sha256": "1z2kvv5im24h7hqmz2yhpar6d6cp4hzhzk6kxgrdrwgywpaf0bdx"
+   "commit": "5e1bf8b8ffa4c75bece7a93feab9858f0e7d676e",
+   "sha256": "0n2zf8pqaylrjy9w2qdir9hch7zhmrkcxnajnrbjswn1cwk8l2mm"
   }
  },
  {
@@ -10467,14 +10481,14 @@
   "repo": "Titan-C/cardano.el",
   "unstable": {
    "version": [
-    20220802,
-    1008
+    20220810,
+    1600
    ],
    "deps": [
     "dash"
    ],
-   "commit": "40d04a0baf5c3d1087b18cc03595c573a1b5891d",
-   "sha256": "1z2kvv5im24h7hqmz2yhpar6d6cp4hzhzk6kxgrdrwgywpaf0bdx"
+   "commit": "5e1bf8b8ffa4c75bece7a93feab9858f0e7d676e",
+   "sha256": "0n2zf8pqaylrjy9w2qdir9hch7zhmrkcxnajnrbjswn1cwk8l2mm"
   }
  },
  {
@@ -10564,11 +10578,11 @@
   "repo": "cdominik/cdlatex",
   "unstable": {
    "version": [
-    20220808,
-    1414
+    20220823,
+    747
    ],
-   "commit": "6fc8a1f2949b1b58b2ef9a56b3417490f1ca3b61",
-   "sha256": "1364prn41fypbr7j985mpbdr0ra4p8niwmrc5xi2s6sr367a2dki"
+   "commit": "6f734db8ab87f11dffb77c33a445140baeb723c4",
+   "sha256": "0pcfv8vhqxpcwmbsyvhy08dk4cbj4kzz05c2c9pfnkbbakxfalvk"
   },
   "stable": {
    "version": [
@@ -10846,8 +10860,8 @@
     20171115,
     2108
    ],
-   "commit": "72e8af1887116a7ee609b1d5f24ecd459388349f",
-   "sha256": "1j9zf96mlk5yw8xcc0inkxcqwn6iyhvp169di05y3i87qdwv3wmr"
+   "commit": "c854fca2bef6929487f5dc828d6a08529f69f47a",
+   "sha256": "0ki9zhssxk1gih9ndndrp8gzg2fmnz1gc94ys65b9cn6y0qyycgf"
   },
   "stable": {
    "version": [
@@ -11002,8 +11016,8 @@
     20220318,
     1007
    ],
-   "commit": "2b930905c23f1cd2fcf3ecad558fde5b708ea1a8",
-   "sha256": "0rjaj1y2nax40j41b8wz32lx0znhr1vvx6x9cf477c8rd9sbfxhj"
+   "commit": "86e04b7182b1205769b03281e56d4f2d53e9fee9",
+   "sha256": "1lc3w8qr79l314v17q3z2lqg3isa49rf51ijbb7fldmzzdzn303s"
   },
   "stable": {
    "version": [
@@ -11680,8 +11694,8 @@
   "repo": "clojure-emacs/cider",
   "unstable": {
    "version": [
-    20220808,
-    1329
+    20220824,
+    759
    ],
    "deps": [
     "clojure-mode",
@@ -11691,14 +11705,14 @@
     "sesman",
     "spinner"
    ],
-   "commit": "9577dbbdae8cffe023442427b97f963b4447983a",
-   "sha256": "01f1is17zkz2gzgf8bpismxk5050syk7yacfyp9ihln27h1hlb4f"
+   "commit": "5bba4856fb42636bd52d1a1ebb4997a8806df759",
+   "sha256": "0v45bj46y0y8v3mi69zak827qpxhhci7ij72nr6p3ij4h24m7980"
   },
   "stable": {
    "version": [
     1,
-    4,
-    1
+    5,
+    0
    ],
    "deps": [
     "clojure-mode",
@@ -11708,8 +11722,8 @@
     "sesman",
     "spinner"
    ],
-   "commit": "11156e7b0cab470f4aab39d3af5ee3cb1e0b09d0",
-   "sha256": "08635ln514nrglx6qyhaq1x7y7lw4mcd659ba8zs071yjiariarm"
+   "commit": "700ded1d6c245e01fca7f364db1561ad1e1bb595",
+   "sha256": "1ih902n8p3pl1apprprkyrlnrp2dxli86y5k09zahy9mglfz2z5n"
   }
  },
  {
@@ -11990,16 +12004,16 @@
   "repo": "emacs-citar/citar",
   "unstable": {
    "version": [
-    20220809,
-    1305
+    20220820,
+    1409
    ],
    "deps": [
     "citeproc",
     "org",
     "parsebib"
    ],
-   "commit": "9d7088c1fe82e9cfa508ead7ef7738c732556644",
-   "sha256": "1n69lkp7298gasm9hlbx9nhgp9ggh8w8ffyvi1rmbj96lcnpsyi9"
+   "commit": "731c0ae81aecca94f7dcc4f2dad51a0cd1c3de68",
+   "sha256": "0ng128j689h6q2hqfizrcnj5b927br363qajnqg2n194s5k997zc"
   },
   "stable": {
    "version": [
@@ -12030,8 +12044,8 @@
     "citar",
     "embark"
    ],
-   "commit": "9d7088c1fe82e9cfa508ead7ef7738c732556644",
-   "sha256": "1n69lkp7298gasm9hlbx9nhgp9ggh8w8ffyvi1rmbj96lcnpsyi9"
+   "commit": "731c0ae81aecca94f7dcc4f2dad51a0cd1c3de68",
+   "sha256": "0ng128j689h6q2hqfizrcnj5b927br363qajnqg2n194s5k997zc"
   },
   "stable": {
    "version": [
@@ -12046,6 +12060,37 @@
    "sha256": "1n69lkp7298gasm9hlbx9nhgp9ggh8w8ffyvi1rmbj96lcnpsyi9"
   }
  },
+ {
+  "ename": "citar-org-roam",
+  "commit": "87aefd56251d20a2a832d27e3170a3e39e39870d",
+  "sha256": "0pxpag791kgyd4hs0jf1dyrc88dhln1303x3san0j55kfmr5hdrs",
+  "fetcher": "github",
+  "repo": "emacs-citar/citar-org-roam",
+  "unstable": {
+   "version": [
+    20220815,
+    114
+   ],
+   "deps": [
+    "citar",
+    "org-roam"
+   ],
+   "commit": "4325e648c228269e519c322d696846a6c1f42f99",
+   "sha256": "0rr5sbl1fcd286h4vbg1b3q1r74l26670bhdx0pialr7rxp67i57"
+  },
+  "stable": {
+   "version": [
+    0,
+    3
+   ],
+   "deps": [
+    "citar",
+    "org-roam"
+   ],
+   "commit": "0ad9639d133011d9d94cdd0496d38f5aa88f2881",
+   "sha256": "1ldfs7g7ixnrwj23draiph4vy6xq7qgw18vhi7vbw6wvkh9fcv9r"
+  }
+ },
  {
   "ename": "citeproc",
   "commit": "20aa56e9a4809cee1082224b1b4e65921a48bda1",
@@ -12054,8 +12099,8 @@
   "repo": "andras-simonyi/citeproc-el",
   "unstable": {
    "version": [
-    20220717,
-    729
+    20220816,
+    1732
    ],
    "deps": [
     "dash",
@@ -12066,8 +12111,8 @@
     "s",
     "string-inflection"
    ],
-   "commit": "406bd9964f1ce531fc45beddcf9ccc44d3456129",
-   "sha256": "0rkwqn9pcimfcyq19wlrcij0kcjyhbwisla7vwbhjj8ang0bq9rm"
+   "commit": "36c4ecdc485a2f264297bb60f82c0afe1a1d64d3",
+   "sha256": "1wcwm6cwmy7zxf9s841q6y3nz11a55ymvbgmp8cd8j24aydn3qpn"
   },
   "stable": {
    "version": [
@@ -12530,8 +12575,8 @@
   "repo": "clojure-emacs/clj-refactor.el",
   "unstable": {
    "version": [
-    20220729,
-    543
+    20220821,
+    1956
    ],
    "deps": [
     "cider",
@@ -12544,14 +12589,14 @@
     "seq",
     "yasnippet"
    ],
-   "commit": "1bd7b09976c05ebd1ff1ee3d5c882af303780b67",
-   "sha256": "0ygq2s9g63lk8v5m4mbkf2411li656wlq9nisadmhlahxk1vs26x"
+   "commit": "cd97626fd952f824564808a2f21b40bfcb59ff0f",
+   "sha256": "1bvy3s953qlca9k8pvd1npl5nbpsbzbp8y41k3h6w588hjdwarsi"
   },
   "stable": {
    "version": [
     3,
     5,
-    5
+    6
    ],
    "deps": [
     "cider",
@@ -12564,8 +12609,8 @@
     "seq",
     "yasnippet"
    ],
-   "commit": "1bd7b09976c05ebd1ff1ee3d5c882af303780b67",
-   "sha256": "0ygq2s9g63lk8v5m4mbkf2411li656wlq9nisadmhlahxk1vs26x"
+   "commit": "cd97626fd952f824564808a2f21b40bfcb59ff0f",
+   "sha256": "1bvy3s953qlca9k8pvd1npl5nbpsbzbp8y41k3h6w588hjdwarsi"
   }
  },
  {
@@ -12844,11 +12889,11 @@
   "repo": "clojure-emacs/clojure-mode",
   "unstable": {
    "version": [
-    20220729,
-    2246
+    20220824,
+    1801
    ],
-   "commit": "ad322e989e56c10c05bb286e5b55a82b1e031d62",
-   "sha256": "12m3yjhy4q0x3ri4xxb9raqg9lmw4hk4jgn436d9zvsk4fr3h1nd"
+   "commit": "52f3e1f981af2adb007ddbf178c9e5625fdc63b6",
+   "sha256": "0qh3k62v3wh9sv666pjm4v4skwmsz2130sqglkmvjf3c6rwj0z5r"
   },
   "stable": {
    "version": [
@@ -12874,8 +12919,8 @@
    "deps": [
     "clojure-mode"
    ],
-   "commit": "ad322e989e56c10c05bb286e5b55a82b1e031d62",
-   "sha256": "12m3yjhy4q0x3ri4xxb9raqg9lmw4hk4jgn436d9zvsk4fr3h1nd"
+   "commit": "52f3e1f981af2adb007ddbf178c9e5625fdc63b6",
+   "sha256": "0qh3k62v3wh9sv666pjm4v4skwmsz2130sqglkmvjf3c6rwj0z5r"
   },
   "stable": {
    "version": [
@@ -12995,15 +13040,15 @@
   "repo": "emacscollective/closql",
   "unstable": {
    "version": [
-    20220422,
-    1601
+    20220821,
+    1814
    ],
    "deps": [
     "compat",
     "emacsql-sqlite"
    ],
-   "commit": "87d2edae8bc3d390bcfc5e909e9c13ff9fce994a",
-   "sha256": "1grxpxrjzziqad840cw5ivp4xym0p3y0p3jwrf1j4dkbp670c75d"
+   "commit": "46b3020acf6655fd8abb4ef60e090629ee33e8c3",
+   "sha256": "1zgn8mg9l7nymc72bii2677lwin63x15avssz47w04j0g3ii6dwz"
   },
   "stable": {
    "version": [
@@ -13176,20 +13221,20 @@
   "url": "https://gitlab.kitware.com/cmake/cmake.git",
   "unstable": {
    "version": [
-    20220617,
-    1532
+    20220823,
+    1201
    ],
-   "commit": "f7a13beaa4e7ef262004e37997ffc5d856fc26f2",
-   "sha256": "0ni5y55h6d6mfa23hkicvkrrk8axh9577w1ipm1zmbrc70ln2rd0"
+   "commit": "9d1ecd72fb45af722da7668d0c7482b7a0b1876f",
+   "sha256": "07a9lj4bklndkg96b2l6a0s8918qgnaxdhn9hn1la83gmhy12183"
   },
   "stable": {
    "version": [
     3,
     24,
-    0
+    1
    ],
-   "commit": "4be24f031a4829db75b85062cc67125035d8831e",
-   "sha256": "1ylp6i2q9lkhcl5kng3sl48dqb4ci1fvl2sj89jm1q4sq0xyl8vf"
+   "commit": "c3793b41573ee584e572ea546527b9350f46a05d",
+   "sha256": "1sq08rxldwv6wq203b5fp3za31fg0ql1qsirqlm0ffsclgvw3za8"
   }
  },
  {
@@ -13475,6 +13520,29 @@
    "sha256": "1xdkm1f04z1h3ivd6zm8hckf3n3fbi5rwybg4dwi5mim6w84i7j9"
   }
  },
+ {
+  "ename": "codespaces",
+  "commit": "385b9c079904e3548dc9ecaf6daf78cd737349fd",
+  "sha256": "0iln27y69zz7d9ls5ddbhh8jax3spjg3pfclpajwfgwncwkl8qgz",
+  "fetcher": "github",
+  "repo": "patrickt/codespaces.el",
+  "unstable": {
+   "version": [
+    20220824,
+    1816
+   ],
+   "commit": "43cf115189b27c7b348b8bb22ef74160d2c942e7",
+   "sha256": "0kw9w8viizb4dmmd21ajpldaxp63hqcradgv1y6qh358q42p2cqd"
+  },
+  "stable": {
+   "version": [
+    0,
+    1
+   ],
+   "commit": "c4757e73e845895e8368fe621fa2bb2bd5a6d49c",
+   "sha256": "0yg2v8q7w5siyrq5jfsdjm8a4jx9mqlqyw6k69snsj95kzgj11g6"
+  }
+ },
  {
   "ename": "codic",
   "commit": "2a2670edb1155f02d1cbe2600db84a82c8f3398b",
@@ -13842,8 +13910,8 @@
    "deps": [
     "s"
    ],
-   "commit": "bda336544e61b45e24927d8850fdb28d4b7c267e",
-   "sha256": "1w4chg2d152sr82mqkxiibf06qh1fbxylzd5asjx9712gy33fy69"
+   "commit": "f54c2ba98d4e73d5504152ae8d61071ed467e39f",
+   "sha256": "1zci73gmzyl3x6rb733b0lxzdzvqsyc60jwza9by8jr7ma6v3c0p"
   },
   "stable": {
    "version": [
@@ -14177,11 +14245,11 @@
   "repo": "company-mode/company-mode",
   "unstable": {
    "version": [
-    20220731,
-    2333
+    20220825,
+    1044
    ],
-   "commit": "f1877a370ca76d5cd6614c527635b2d6983188af",
-   "sha256": "1nis7561w9lbis3bz84is40fychg1gz3i9q3m2h0ml1x0m4ss6lh"
+   "commit": "35408c0ac3a730908fbce0810f8d159eb353c1d5",
+   "sha256": "0chh9zbb7hj64lx2sb7bid2wbyk4qaadkzghslfqybxmsdsizyik"
   },
   "stable": {
    "version": [
@@ -14635,8 +14703,8 @@
     "emojify",
     "ht"
    ],
-   "commit": "cc3ae96fbafa51d71fde802fa3c1e5fad9402158",
-   "sha256": "0hw2pzg1prcjysrxrki0qsfzfqr0gp0mh606lakr33hzkib447xx"
+   "commit": "f877614d3395ba3f2a678b50d79bac6d392c2d2b",
+   "sha256": "1lz7dvkfw5667v2xkak00d3d47dr6dm2jz2hamr8rpw2jh3svpqi"
   },
   "stable": {
    "version": [
@@ -14739,8 +14807,8 @@
     "ht",
     "s"
    ],
-   "commit": "91b76fc475f7eb17a0ae8b94a42625dfb546cc01",
-   "sha256": "1yabv0g07xpj1kfm95ygxa21zgq8r0lq0iyavdv9s56q1aiwpkpq"
+   "commit": "7b54f88d2241073986b0e3d109012ee396cfdb3f",
+   "sha256": "070ysb9cwp6rfash85d633h8ig1rmwdd7x7a4vwrhzhlggidy34l"
   },
   "stable": {
    "version": [
@@ -15092,8 +15160,8 @@
     "maxima",
     "seq"
    ],
-   "commit": "1334f44725bd80a265de858d652f3fde4ae401fa",
-   "sha256": "1h1lqrl3p9qgkicds8v44vdry19g53rya56hdj3cz5q8xj1nisn1"
+   "commit": "1913ee496bb09430e85f76dfadf8ba4d4f95420f",
+   "sha256": "1milqql0p9gp4dn9phn4fw1izf37wizpirvmzh5s71rwzrr6a9ix"
   },
   "stable": {
    "version": [
@@ -15249,8 +15317,8 @@
     "company",
     "org"
    ],
-   "commit": "29a2edb35e18c2627dcfa0641852a55d9639263c",
-   "sha256": "14qvxypgc1cj6ijvkkybl7x5p00435v4rdaw7pvvlf58lc422492"
+   "commit": "4d96750beba7f90478dbf5f4d52eb9c21d538f4a",
+   "sha256": "0k3zhy2173wr8j8m92zik150qiq5y9cd12hpbfrkksybgdpmmaf1"
   }
  },
  {
@@ -15486,15 +15554,15 @@
   "repo": "company-mode/company-quickhelp",
   "unstable": {
    "version": [
-    20211115,
-    1335
+    20220825,
+    1037
    ],
    "deps": [
     "company",
     "pos-tip"
    ],
-   "commit": "3ca2708b4e5190205aca01d65fe1b391963a53f9",
-   "sha256": "120kvdrzbxs7idrqwz8rz59ic3ymq1b586l0qi27y7bdy2pg6njw"
+   "commit": "6660a1b380b9599af9ef1cc617168db83f24b9b7",
+   "sha256": "175zw6jnkr6cf3nl9gvyjj69pzv4w1p19gjid9dkhqy38wyslkr9"
   },
   "stable": {
    "version": [
@@ -15525,8 +15593,8 @@
     "company-quickhelp",
     "popup"
    ],
-   "commit": "70c8a979d82e436dca8595e3ec049c733246f338",
-   "sha256": "1ym333y58b7xadxcf4p3aj8p3yns98q4w20xv3nz2vn58j5ha7ym"
+   "commit": "4968de67d0db8ddae29a03719b31f1be0434cb9f",
+   "sha256": "1i9wwgjsh4akhss924lc0fh776zr2c5ha7ipqka8i0by135mysfh"
   },
   "stable": {
    "version": [
@@ -15632,8 +15700,8 @@
     "company",
     "rtags"
    ],
-   "commit": "c628efc9b485470a48aec2692d79f7c140bc5b92",
-   "sha256": "03avv7brbrj69368riq3xg4qh65yzl5cyjn9wc2rbyx4jw2q3p4p"
+   "commit": "b9c680e7ca003c103687e790f740d86daa6b4b17",
+   "sha256": "01f1vv71gimhsm6bzh0fxfmap54qs4wqnc5zj9barr9zvwpqmrbn"
   },
   "stable": {
    "version": [
@@ -15656,30 +15724,29 @@
   "repo": "Alexander-Miller/company-shell",
   "unstable": {
    "version": [
-    20211013,
-    1725
+    20220822,
+    2014
    ],
    "deps": [
     "cl-lib",
     "company",
     "dash"
    ],
-   "commit": "a77f4de75912aa87314cde92c603b831d5050246",
-   "sha256": "1mh93l6xn9frfvw86vbvs1fz544c7ylja118iaccfl42gr2ypsw9"
+   "commit": "024c2172a0cc8f1b35f173e42fff5f2d938920fc",
+   "sha256": "06nfq2va9vwf5wiqdfrjziv3hjkj36w8p91bicfb92ggv1afg9ra"
   },
   "stable": {
    "version": [
     1,
-    2,
-    1
+    3
    ],
    "deps": [
     "cl-lib",
     "company",
     "dash"
    ],
-   "commit": "acdbf8cba6ad9831d81a77bab7bbfd50f19edd86",
-   "sha256": "1dk927da7g4a39sva9bda978bx6hpiz5kf341fj8sb7xhryvh5r2"
+   "commit": "024c2172a0cc8f1b35f173e42fff5f2d938920fc",
+   "sha256": "06nfq2va9vwf5wiqdfrjziv3hjkj36w8p91bicfb92ggv1afg9ra"
   }
  },
  {
@@ -16221,8 +16288,8 @@
   "repo": "necaris/conda.el",
   "unstable": {
    "version": [
-    20220724,
-    1857
+    20220814,
+    1919
    ],
    "deps": [
     "dash",
@@ -16230,8 +16297,8 @@
     "pythonic",
     "s"
    ],
-   "commit": "a65ed0084876366fd1b238bb2b8b36ee75ac98d8",
-   "sha256": "0w4fb615019w8bav5v67a5y6rb4bs2fbh3kggs3pya96ncr475cr"
+   "commit": "e7f7e72cc058318b9c11499c38c3b0125322e6d6",
+   "sha256": "1vqgqap06zaspl0wy30fn1mxf6g181b6isp59nidbackksn8z6fc"
   },
   "stable": {
    "version": [
@@ -16391,8 +16458,8 @@
    "deps": [
     "compat"
    ],
-   "commit": "e4546edb6f1268c4a13ac3dd1dec8c9b28d7df51",
-   "sha256": "0i5s6hndk7d45fl2idmbqrrddaf1vjcg2qvycm9gs6f568ld1s0m"
+   "commit": "90536f39db3bd9085971998308ee42176613d68f",
+   "sha256": "071dp9dj0xrjbk13mrss1h3as4x04i6lf0cnw1kq3ckaihjw0lar"
   },
   "stable": {
    "version": [
@@ -16671,6 +16738,26 @@
    "sha256": "14dyclspkf1a34nvjj800ckz1phsizq07ps8k4x0ah6ik0hfhy1w"
   }
  },
+ {
+  "ename": "consult-notes",
+  "commit": "bd01544509dfe92d007d1edd47cfff0686a057f5",
+  "sha256": "0s13l1xdbihyp48k9nkflfw257q008imhv2zpfa86g9j04n4h0rz",
+  "fetcher": "github",
+  "repo": "mclear-tools/consult-notes",
+  "unstable": {
+   "version": [
+    20220822,
+    158
+   ],
+   "deps": [
+    "consult",
+    "dash",
+    "s"
+   ],
+   "commit": "fd4091dd3655fdbbbb3fa15cfa96babe17c8b8b5",
+   "sha256": "0q8hg6290gxchqwic4290jnkhg9pd03pd8gj6fxi9n7k72rx418i"
+  }
+ },
  {
   "ename": "consult-notmuch",
   "commit": "e61a3f8cba4e5e303379f80c9fdd773fdde66406",
@@ -16778,26 +16865,25 @@
   "url": "https://codeberg.org/jao/consult-recoll.git",
   "unstable": {
    "version": [
-    20220808,
-    9
+    20220823,
+    1338
    ],
    "deps": [
     "consult"
    ],
-   "commit": "2bd1ed98b23c2b72617fcef11aba7eb969b94ffa",
-   "sha256": "185crk09jyv2hxkkc3xl9fny9w4aa3nnnma1rrwp5lkm6ypr0j03"
+   "commit": "b3724c704b0d7d942c095dedd9e0ce064a8847c9",
+   "sha256": "1f6lmx2brp47f0rqxjpbw3acr9zz3liwp3y68sqq80flssy10msw"
   },
   "stable": {
    "version": [
     0,
-    6,
-    2
+    7
    ],
    "deps": [
     "consult"
    ],
-   "commit": "8299efb610178a73ea809de74f87d724ee6183d6",
-   "sha256": "0k0796sqqbl66s8i8i6icdqj21xghjphsibkakp2nwy65cn5snx7"
+   "commit": "714810486a13bb6adba5be0eaaca7eabe3298927",
+   "sha256": "0353j98ql2nzwq1ffx721b9qv1jgxljx2z3h3z7hyygkc7r95q07"
   }
  },
  {
@@ -17452,14 +17538,14 @@
   "repo": "redguardtoo/counsel-etags",
   "unstable": {
    "version": [
-    20220728,
-    1351
+    20220825,
+    259
    ],
    "deps": [
     "counsel"
    ],
-   "commit": "b109dff190db6706e32ad08deb64b77fc8ad75c7",
-   "sha256": "0qgdhqwhw4pf2aclb602p0hirym28fh38ykmdnhzang2027l16p5"
+   "commit": "e38b12771183fd43fb94c9fa562b20b5efeefc1b",
+   "sha256": "0r4mq4kxbj2kfg3nwni0canp1nvzl7j9jvpi523bj0apfrab1p9v"
   },
   "stable": {
    "version": [
@@ -18089,26 +18175,26 @@
   "repo": "emacsfodder/emacs-theme-creamsody",
   "unstable": {
    "version": [
-    20220808,
-    518
+    20220819,
+    754
    ],
    "deps": [
     "autothemer"
    ],
-   "commit": "f7155dd7a9f53050fcfcaadbec5e0d3511d8c33c",
-   "sha256": "1kk3iis4h26xmrsw579yzz4ici53ci5khysxkp4afi5rc8frz6x9"
+   "commit": "0823101e9886cc31cc48f2d79f354a4fd2c2b9f3",
+   "sha256": "0z81b1xgyalkws9l4dqncmssm98n8c3rzbkhcxisfhv65qpyzci0"
   },
   "stable": {
    "version": [
+    1,
     0,
-    3,
-    16
+    5
    ],
    "deps": [
     "autothemer"
    ],
-   "commit": "f7155dd7a9f53050fcfcaadbec5e0d3511d8c33c",
-   "sha256": "1kk3iis4h26xmrsw579yzz4ici53ci5khysxkp4afi5rc8frz6x9"
+   "commit": "cc16c7ce5d733c5e77ea67342dc655ab8f920684",
+   "sha256": "0wzp3qlahkxic924sslaj8v9npqcjcw3ff87mr0d697z2g1kbwdh"
   }
  },
  {
@@ -18427,11 +18513,11 @@
   "repo": "emacs-csharp/csharp-mode",
   "unstable": {
    "version": [
-    20220704,
-    1242
+    20220819,
+    1351
    ],
-   "commit": "396b5e9b32bb58c9f984a03f5075455af87f7307",
-   "sha256": "07arvkrmg86kzyxyxzmxarb46g2l94q5inzhp4r05xaxhz6jqfp4"
+   "commit": "6e9d1f6b9900d3b8aa4106abf84a89311dfed85f",
+   "sha256": "1shyv3lkilbglqlg0mzaz9aslx3xg9gjp63phdvhsgafvwzpi254"
   },
   "stable": {
    "version": [
@@ -18866,20 +18952,20 @@
   "repo": "russell/cue-mode",
   "unstable": {
    "version": [
-    20220809,
-    1942
+    20220811,
+    1938
    ],
-   "commit": "ebc50a881c6fbce429b0ec6bef8ea91a8310cf46",
-   "sha256": "1n8fx8xkyw9aq8hy02wdm7qdfmv5qj4cq5xdp9vniak3x5r3gwwp"
+   "commit": "31c671d56e7884fa87ad0f1d27d0bb439dc65380",
+   "sha256": "19f71kwdpv5zrzl96wyc9w516cq1naigvyv7g3n7093yzmgwyj4w"
   },
   "stable": {
    "version": [
     1,
     0,
-    10
+    11
    ],
-   "commit": "ebc50a881c6fbce429b0ec6bef8ea91a8310cf46",
-   "sha256": "1n8fx8xkyw9aq8hy02wdm7qdfmv5qj4cq5xdp9vniak3x5r3gwwp"
+   "commit": "31c671d56e7884fa87ad0f1d27d0bb439dc65380",
+   "sha256": "19f71kwdpv5zrzl96wyc9w516cq1naigvyv7g3n7093yzmgwyj4w"
   }
  },
  {
@@ -19011,6 +19097,36 @@
    "sha256": "0507acyr9h4646scx316niq27vir6hl2gsgz7wdbiw0cb2drfkd1"
   }
  },
+ {
+  "ename": "cyanometric-theme",
+  "commit": "a7162105818602f33eb929d0b598272ae1c638ae",
+  "sha256": "0jx3v8n64i7nag8ax3szfs3w537vpzrdqwqsz52v85cmll15n3b0",
+  "fetcher": "github",
+  "repo": "emacsfodder/emacs-theme-cyanometric",
+  "unstable": {
+   "version": [
+    20220822,
+    301
+   ],
+   "deps": [
+    "autothemer"
+   ],
+   "commit": "9b20e33a8cc2c76bfe6ad45916be6881386707f5",
+   "sha256": "0hhwm9dwzf7dqzacxppgq0c64abjn29h0lyf620q40wvhq79qkwj"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    2
+   ],
+   "deps": [
+    "autothemer"
+   ],
+   "commit": "9b20e33a8cc2c76bfe6ad45916be6881386707f5",
+   "sha256": "0hhwm9dwzf7dqzacxppgq0c64abjn29h0lyf620q40wvhq79qkwj"
+  }
+ },
  {
   "ename": "cyberpunk-2019-theme",
   "commit": "1821a436d3d9f7c46cbd198f93951aa35bbf6ad7",
@@ -19165,8 +19281,8 @@
     20211111,
     1407
    ],
-   "commit": "b721a96d13b43f7018ed6f697715e829d0e5a9af",
-   "sha256": "0k19shxpnx4gn34qns83jpdcp1amgrchbcjydx87zrabb1zhbapg"
+   "commit": "3424926e9c8f03061b55516d2516a9f98999399e",
+   "sha256": "15rr4vc241ckg75klf0spwhfn9ws9n0q0ybv5wai8i56sk5nmhxk"
   },
   "stable": {
    "version": [
@@ -19373,8 +19489,8 @@
   "repo": "emacs-lsp/dap-mode",
   "unstable": {
    "version": [
-    20220802,
-    617
+    20220824,
+    623
    ],
    "deps": [
     "bui",
@@ -19387,8 +19503,8 @@
     "posframe",
     "s"
    ],
-   "commit": "e2a37cc0a4ec2da858022badd33ccc086b283075",
-   "sha256": "0a9wb4wasdc8k9bpqx4hs8s9yhhr3lk1wrnbrq160b2iiayk4qss"
+   "commit": "b5a617ff916ea6c50d6d7a6b5584d51a2ea197a0",
+   "sha256": "1pncc3np5gbn3f9bwfbzrl1sm89n2k50liq05vxl5ai0hy7zhaxq"
   },
   "stable": {
    "version": [
@@ -19545,26 +19661,26 @@
   "repo": "emacsfodder/emacs-theme-darktooth",
   "unstable": {
    "version": [
-    20220808,
-    620
+    20220819,
+    754
    ],
    "deps": [
     "autothemer"
    ],
-   "commit": "7ea1435cc2867fcc4f8a133739cdd506f6ac9a2d",
-   "sha256": "19ivnwpmjzg6bgjrpc47symw13c1ipdjx2fif3p4m7r4sbig0412"
+   "commit": "d6f3876d686b9af5a5eb80bc55ae3d17f8ec42b8",
+   "sha256": "1gkkrnz8q6jdp6f46b3dpfxnj7f63xa0icva2m8gy2jiz2v67h4z"
   },
   "stable": {
    "version": [
+    1,
     0,
-    4,
-    1
+    0
    ],
    "deps": [
     "autothemer"
    ],
-   "commit": "7ea1435cc2867fcc4f8a133739cdd506f6ac9a2d",
-   "sha256": "19ivnwpmjzg6bgjrpc47symw13c1ipdjx2fif3p4m7r4sbig0412"
+   "commit": "980071d47c8577613e8777d9290919d0a09700dc",
+   "sha256": "0y9mcgsxbsbil9z8ai89pq1l0r30clxpvnyz5q5681kjmkbg7qn5"
   }
  },
  {
@@ -19741,8 +19857,8 @@
     20220809,
     1358
    ],
-   "commit": "49e5603cac7d028bfc4c679161a20ca40327956c",
-   "sha256": "0hs4hq9rj3xrjcm98gd9b6vyvakhq97gqym4z19h1wkrnhf3rpv0"
+   "commit": "f6ac4a2ba87bd669d196bd4f53ac59191b789dcd",
+   "sha256": "02xmycxlgf4w7wvlj9mf9fi5jjx9clz782n6fx6cnbs50jwbp2ky"
   },
   "stable": {
    "version": [
@@ -19790,8 +19906,8 @@
    "deps": [
     "dashboard"
    ],
-   "commit": "62cc1aa84c9f5a6657fcd5032574a7670eac5aa0",
-   "sha256": "06mc82ibz0rgplhh93g7zjagrwfbn3alrbpy1qw89rphhc4v13n0"
+   "commit": "1f8c66c7d05c3d350f6986841adaa3294f1699d2",
+   "sha256": "0pxg880yv1nb08z60jv3j097xxb6qwvcmgl9rfh2gd6nk6bn297v"
   },
   "stable": {
    "version": [
@@ -20402,8 +20518,8 @@
     "s",
     "wiki-summary"
    ],
-   "commit": "de026f399d5b7fa9286f7733b2e3416c6f234372",
-   "sha256": "1dhf64sb0ja5bs7zfbzkwk40ccqmb35kv3cdhshlmdf9d9fj9jv0"
+   "commit": "c2ca045c76a63ebea45da3808bf1c1df791beae8",
+   "sha256": "1ra0yqzh2ak8zkzis908yy7sh906d6n7d26qrwqygbmz92nbrbqj"
   },
   "stable": {
    "version": [
@@ -20775,11 +20891,11 @@
   "url": "https://git.sr.ht/~niklaseklund/detached.el",
   "unstable": {
    "version": [
-    20220718,
-    1501
+    20220823,
+    2025
    ],
-   "commit": "d8e657cc569da2ad0f1916aa0b5dbc444f0675ff",
-   "sha256": "092j3d7f4fvdb2dz35133wi284q6b02m8d95nnczlwcsrh1ssryp"
+   "commit": "8a76055290aae3e9b555a055498e71591032e995",
+   "sha256": "0mgxd82p8yqj1gdbck30yjv5pa2kggpsc9p9r93m4w9q6inczk11"
   },
   "stable": {
    "version": [
@@ -20813,11 +20929,11 @@
   "repo": "astoff/devdocs.el",
   "unstable": {
    "version": [
-    20220729,
-    923
+    20220811,
+    703
    ],
-   "commit": "60099be5fc5c90d5adc2795b3bfacb492a0adb88",
-   "sha256": "0hxyanl0vy3ajyzrjqgcybp388jxdk139wgwbb0kzw05blr0jzxv"
+   "commit": "61ce83b79dc64e2f99d7f016a09b97e14b331459",
+   "sha256": "1dbffni30h8bx04j4hmia3a6xhzrgxx53yhhvymrrr7144x6i3ap"
   }
  },
  {
@@ -21066,8 +21182,8 @@
    "deps": [
     "cl-lib"
    ],
-   "commit": "dabb7be6283488abd8d232ea8ce590d502713ed8",
-   "sha256": "0j9xq8r4ar6rv6a3gnakm2bzr43r7sqnbgczriifr3ybkssnpzp0"
+   "commit": "283aa2b9df68ed125090d66a0ae664e1fc196b74",
+   "sha256": "1pj49l7d7hb8j46sfpbax98kcbsq4bnyclxi770h35bj41br5i01"
   },
   "stable": {
    "version": [
@@ -21422,8 +21538,8 @@
     20220704,
     648
    ],
-   "commit": "6521793eb1a33d56c78bb1e8e579cdeafd224ed7",
-   "sha256": "06p6aa8k21n975ii6s4aigwm232qibyk5hva4i3y3l7idv6ildn6"
+   "commit": "ace41c25a6ec8bce755a0d83b3abef22db7ea641",
+   "sha256": "03wyfy0k02365m21wjpkxafv2vs64ri9sp22ma81ll689ly436hw"
   },
   "stable": {
    "version": [
@@ -21443,11 +21559,11 @@
   "repo": "gonewest818/dimmer.el",
   "unstable": {
    "version": [
-    20211123,
-    1536
+    20220817,
+    122
    ],
-   "commit": "2f915b100044e09dd647b22085e1696249c4b115",
-   "sha256": "00y6645zjary1sz7517qy5pjwfm5ipsc46sypmdygin65hbbc8wg"
+   "commit": "a5b697580e5aed6168b571ae3d925753428284f8",
+   "sha256": "1lj7pgsyzmd547yq33k4r75vfz3pdqafvnrxcv110hmb7mj3dvr4"
   },
   "stable": {
    "version": [
@@ -22359,14 +22475,14 @@
   "repo": "wbolster/emacs-direnv",
   "unstable": {
    "version": [
-    20220513,
-    656
+    20220812,
+    956
    ],
    "deps": [
     "dash"
    ],
-   "commit": "416ed17efa93503b37eba196a14f967e0899bce4",
-   "sha256": "0s8p96w6jvlcv2fqf3f3a3fkpk0b6a6znj6xr5nwl49xvdivlaw7"
+   "commit": "268536f564b7eba99264a89a9149268eb4bc67ac",
+   "sha256": "1rfr6cby7syshs3fbk83hhb3s4mjp0pfxb4dkznm5sdp259s4rqs"
   },
   "stable": {
    "version": [
@@ -22481,14 +22597,14 @@
   "repo": "alexluigit/dirvish",
   "unstable": {
    "version": [
-    20220809,
-    1208
+    20220824,
+    1107
    ],
    "deps": [
     "transient"
    ],
-   "commit": "2715ecfaa0147078318d3bcc74e95e0086786045",
-   "sha256": "10vpk2hcbij4rpa4z33w2xwg24w1n82n4vd0nk2fyqqm575h7wmi"
+   "commit": "880f426fb780acdd19f932ba99e581c2f276d744",
+   "sha256": "1a8kbav07wcl9bs3rg14ms5h7k6cs7idnkxzxv7qkkfzv7q3zwi4"
   },
   "stable": {
    "version": [
@@ -23358,19 +23474,19 @@
   "repo": "spotify/dockerfile-mode",
   "unstable": {
    "version": [
-    20220806,
-    1709
+    20220822,
+    2021
    ],
-   "commit": "c7e4e2541deb66d266f58c364e33a4a10cefbc2b",
-   "sha256": "0hmzwh8m72rj6cwaxfypnv3fmjrs11iqr15vsdw1rw7m55xi675f"
+   "commit": "52c6c00da1d31c0b6c29c74335b3af63ed6bf06c",
+   "sha256": "0yj80bcrpckdbhfl64r78q0hmk4hd3ry42lx70ky4h8h7f7l1gra"
   },
   "stable": {
    "version": [
     1,
-    7
+    8
    ],
-   "commit": "c7e4e2541deb66d266f58c364e33a4a10cefbc2b",
-   "sha256": "0hmzwh8m72rj6cwaxfypnv3fmjrs11iqr15vsdw1rw7m55xi675f"
+   "commit": "73a8bcc25547b874e1983a75901f6c31708cd104",
+   "sha256": "0bv19mii4h47jllps72h69nwrlbfvwxgca1cl4cdxvpx0zkr6qx7"
   }
  },
  {
@@ -23391,8 +23507,8 @@
     "s",
     "transient"
    ],
-   "commit": "a7f5b4a8b1a43552067ce27bce6080a509c92cff",
-   "sha256": "0dr0m5rrk0vhz1sq3d28pxijlkj030ckxc5mhqv3jpq2xfjwd2gv"
+   "commit": "525b5d42c51995f52f0f82fb41ba8e1d246532d1",
+   "sha256": "05dicql51iaa17qk1ydap8rv276sv1p51w3bbvb3rgbdgz501z0m"
   },
   "stable": {
    "version": [
@@ -23449,11 +23565,11 @@
   "repo": "progfolio/doct",
   "unstable": {
    "version": [
-    20220713,
-    1659
+    20220812,
+    443
    ],
-   "commit": "15974ad8d4d7baa071b5ea33877e9dc117c4153e",
-   "sha256": "0cz0anbp286pcm9ymjlax5p42ifnkkmpcf9q396zl20vgm8xgdib"
+   "commit": "506c22f365b75f5423810c4933856802554df464",
+   "sha256": "03a8z9cwfg87144b0g4ggilr925l561hgmgra9wchxwydixrlnml"
   }
  },
  {
@@ -23545,8 +23661,8 @@
     20220720,
     1218
    ],
-   "commit": "824eae7ecf1cce08fa41f6762a27670815b7f786",
-   "sha256": "0jvq6k9qlyk5g9gvs8yhmq27hgdygplvqn94rcjw77gwsgr568p6"
+   "commit": "f2307b883d6b94b741662dcd160fb7ee24588314",
+   "sha256": "11nad1722fvws02bp02jsh1xbh9h116lzkzjspnqw6rravf5g5cm"
   }
  },
  {
@@ -23586,15 +23702,15 @@
   "repo": "seagle0128/doom-modeline",
   "unstable": {
    "version": [
-    20220805,
-    1037
+    20220816,
+    1627
    ],
    "deps": [
     "compat",
     "shrink-path"
    ],
-   "commit": "1b7463832f21369377bf0a3d8f402241ad8102cb",
-   "sha256": "08cj22njp8xc9mk02wzjvgsxs9w2gvcrr393xqw452x95n59fnr5"
+   "commit": "acac2409e2debfeabcc81a17b6ae67f9622d72ae",
+   "sha256": "1bb9xyvvqzf3im8zikhnz1pcvfvsbp6d9zgjq24pmwjids2japqj"
   },
   "stable": {
    "version": [
@@ -23863,11 +23979,11 @@
   "repo": "david-christiansen/dr-racket-like-unicode",
   "unstable": {
    "version": [
-    20200513,
-    1642
+    20220810,
+    2000
    ],
-   "commit": "70bc1caea6b277e49e1cb29e1926a7b0c83c5ebc",
-   "sha256": "1an4hk9cjg1lhis0japdr371mnf1p4pl5mzl0l1cfkvprbxhzy65"
+   "commit": "d09b9be289e91e25c941107be5e8f52e7c8f0065",
+   "sha256": "06h15xfqh8s58m3dn1vxrwwfg129001s7j3jpfik98prjh7n0d0m"
   },
   "stable": {
    "version": [
@@ -23887,11 +24003,11 @@
   "repo": "dracula/emacs",
   "unstable": {
    "version": [
-    20220804,
-    618
+    20220821,
+    1717
    ],
-   "commit": "37b3979b91b06a0520a0d326bc323b4dda280123",
-   "sha256": "1z4zk38agf2j36gbrj3wmngmk617mc6id8y4c11kvva2fd7l60am"
+   "commit": "fdf057f5e80037814098dc8bb67888886c89a761",
+   "sha256": "1v9p120aaa71x30xixxwglvgfwp7pf5y4503zd6rlj98rmidj96w"
   },
   "stable": {
    "version": [
@@ -24129,8 +24245,8 @@
   "repo": "dtk01/dtk",
   "unstable": {
    "version": [
-    20220808,
-    1529
+    20220821,
+    2228
    ],
    "deps": [
     "cl-lib",
@@ -24138,8 +24254,8 @@
     "s",
     "seq"
    ],
-   "commit": "2a76bd06d95ef0b07cad235b01107051616a5387",
-   "sha256": "1g29af3ds8c0jqk16bnay93z95brnimynp20p7w4n29n7kqfjmhx"
+   "commit": "a9dce9b7639c2b011f42c04820472a9c0717546b",
+   "sha256": "0ghq66dv6acc9z9d04443sq5g50hgc1nqplgcdyrxpfmvxg51cg3"
   }
  },
  {
@@ -24299,8 +24415,8 @@
     20220805,
     1652
    ],
-   "commit": "dcde9174164aa82708d3108eef40287b363cc8ea",
-   "sha256": "18ghh62273ybmzklzccy7qg6xasdfk75906qn06yw4xhkwbxlldg"
+   "commit": "7ce9e8eaf7b65645879c8974dc4f2c5e06876ffa",
+   "sha256": "1hzcbkqcsdni00nhqxp8gy1s0ywk2q92334n1rhs979xrgj2w0d4"
   },
   "stable": {
    "version": [
@@ -24403,11 +24519,11 @@
   "repo": "xenodium/dwim-shell-command",
   "unstable": {
    "version": [
-    20220809,
-    738
+    20220820,
+    1006
    ],
-   "commit": "f89b831f6f66326f63905b800d95bda233bf9765",
-   "sha256": "1msnbqwj9czclndgmgi8mf05lbl4qwi5knq9zsw3ydr262gjaiqq"
+   "commit": "ed5aff8f1176de141cadbd1be6771ef1ce2795f4",
+   "sha256": "0p62iymjklb2a3ch0pyc9gy97as2d60zvy7sqz746xavqv4lm2i4"
   }
  },
  {
@@ -25081,14 +25197,14 @@
   "repo": "joostkremers/ebib",
   "unstable": {
    "version": [
-    20220711,
-    1845
+    20220822,
+    1725
    ],
    "deps": [
     "parsebib"
    ],
-   "commit": "36b487b798cb432a52c2d5d14c3aec74fc7eece9",
-   "sha256": "1h3s236drhcpgxxs8pkq2g3wvw6avk0wp9gr2n5d53pmqhdki63x"
+   "commit": "e1a230b49cb84b2cc8518a8a287cb2291692e68f",
+   "sha256": "1xl5b9sb07l7vldwl1dd62d7zwjbwaljblc4syaz4in0qc0vcp8s"
   },
   "stable": {
    "version": [
@@ -25411,11 +25527,11 @@
   "url": "https://repo.or.cz/edebug-inline-result.git",
   "unstable": {
    "version": [
-    20220210,
-    1357
+    20220820,
+    2240
    ],
-   "commit": "9fb3c48434da24f800833a5ee3419452d5fb83cb",
-   "sha256": "09rqvs1vj6h8k93xi5h2r1vba2hj5dl7bk7x9ry6mcr3m0c2z6di"
+   "commit": "90e401ae3e7b3c85da8b24af940fd97f5e744625",
+   "sha256": "0mg1cnkxn78dnbkdhcm4pg1c0ac8fz8d2d8cpp80lk3xf0axc0jh"
   }
  },
  {
@@ -26781,20 +26897,19 @@
   "repo": "doublep/eldev",
   "unstable": {
    "version": [
-    20220807,
-    1244
+    20220816,
+    1746
    ],
-   "commit": "a9d5607372b0935fb1b84a81bfcbdf60a7bf7ca8",
-   "sha256": "1159kz63fsw116bl42vhfgnzck1g5x6vj41pwz7jl2cx4fgcc7pc"
+   "commit": "067134a9bfe6326de258f0af666a53e13a9b4a93",
+   "sha256": "1w44rhs5m3s85jrc1fhrry214f3d3ffw7yrgrlzmpalyg8mng39m"
   },
   "stable": {
    "version": [
     1,
-    1,
-    3
+    2
    ],
-   "commit": "45ab1502619c8aa389aeaa25b37f40648e697fcb",
-   "sha256": "1dgbwaar8l8nl79mlzf5g1n49f1j9yj4772yfmim9vv8ppxnzbqk"
+   "commit": "df63962605f06f9914b0d33c138000cb583f65c8",
+   "sha256": "1dmi05ry62nszy9w6zyvzh2q5ii57vdyc7mwv3dyfhwx4hqbngs4"
   }
  },
  {
@@ -26969,14 +27084,14 @@
   "repo": "davidshepherd7/electric-operator",
   "unstable": {
    "version": [
-    20220417,
-    809
+    20220814,
+    1439
    ],
    "deps": [
     "dash"
    ],
-   "commit": "f567f03da4a55d6eafa0e6e148ca4884d5370498",
-   "sha256": "1km5ghqldd0avbxr9drps6pik51yfkh2dj2gg4z7jkyvi8i0cxkm"
+   "commit": "281abdae033559fa9a8878ed1dd05a7ade118cfd",
+   "sha256": "1jsmbibas0jsvlv6zi788f6c16qwr2si0wwj038qdq552q4ckvc2"
   },
   "stable": {
    "version": [
@@ -27314,21 +27429,33 @@
  },
  {
   "ename": "elfeed-tube",
-  "commit": "4676a25e2739917f61e6721724ee064d8addca4b",
-  "sha256": "1499aks5whs1vy4lzwhvdgh6fd25va7v7lqcrgkpn8i4nfq4bbg7",
+  "commit": "d3e742cf4b9901f6372679b917cff64e067c8fda",
+  "sha256": "1yimx812wfvcng26k433pc4i3n78qzzmir2z6kpg2y1dn4v3yr72",
   "fetcher": "github",
   "repo": "karthink/elfeed-tube",
   "unstable": {
    "version": [
-    20220716,
-    1217
+    20220823,
+    238
+   ],
+   "deps": [
+    "aio",
+    "elfeed"
+   ],
+   "commit": "18d89f19203423b9e2df59a556c1240746903d8f",
+   "sha256": "0h32bpq8w1j3rbwfqlfj10vvlw21j9rcpqjpp45pw8z6xxb2q0lp"
+  },
+  "stable": {
+   "version": [
+    0,
+    15
    ],
    "deps": [
     "aio",
     "elfeed"
    ],
-   "commit": "a048950b9dc6d33741ed3224d6d8440fe4408742",
-   "sha256": "0a8fj2wy9y2k0qrszd4vbizlgpwywjrkjz1vs7x4smbf9cj5mxaw"
+   "commit": "7e1409e41628d61d8197ca248d910182ae4fc520",
+   "sha256": "1vsrsnvz0ysd36a99zk7n2giv0gxznlnls8zq6lcc0hwqw78i5cq"
   }
  },
  {
@@ -27339,15 +27466,27 @@
   "repo": "karthink/elfeed-tube",
   "unstable": {
    "version": [
-    20220704,
-    1952
+    20220814,
+    42
    ],
    "deps": [
     "elfeed-tube",
     "mpv"
    ],
-   "commit": "a048950b9dc6d33741ed3224d6d8440fe4408742",
-   "sha256": "0a8fj2wy9y2k0qrszd4vbizlgpwywjrkjz1vs7x4smbf9cj5mxaw"
+   "commit": "18d89f19203423b9e2df59a556c1240746903d8f",
+   "sha256": "0h32bpq8w1j3rbwfqlfj10vvlw21j9rcpqjpp45pw8z6xxb2q0lp"
+  },
+  "stable": {
+   "version": [
+    0,
+    15
+   ],
+   "deps": [
+    "elfeed-tube",
+    "mpv"
+   ],
+   "commit": "7e1409e41628d61d8197ca248d910182ae4fc520",
+   "sha256": "1vsrsnvz0ysd36a99zk7n2giv0gxznlnls8zq6lcc0hwqw78i5cq"
   }
  },
  {
@@ -27677,11 +27816,11 @@
   "repo": "elixir-editors/emacs-elixir",
   "unstable": {
    "version": [
-    20220314,
-    1302
+    20220811,
+    353
    ],
-   "commit": "e0d0466d83ec80ddb412bb1473908a21baad1ec3",
-   "sha256": "1whi4ni2jcinwq68yrzcl0q23dhp0b5k3jy5j3m89s2kdv3rwsm9"
+   "commit": "d495ed87a9c507f5939a51c740f119950c83e2ff",
+   "sha256": "1cqiqairhx7chs3n72ii9iqx926hslz9av4m0k1cr52ldnxz1s80"
   },
   "stable": {
    "version": [
@@ -29282,8 +29421,8 @@
     "emojify",
     "request"
    ],
-   "commit": "caaa3a10a9c44aba74f4964b04169b0adedeb2f9",
-   "sha256": "0hk872z33ghv3ppddis83q37qz2iyc3asvw67fr5sfi891hfrswk"
+   "commit": "01d4a14f06d76b6d121be897dea8bc92dad50ee6",
+   "sha256": "0lbfdwyzfbvs584y8ff73fsb7lvr2q0557my0abmr350s0dvrq3w"
   },
   "stable": {
    "version": [
@@ -29763,15 +29902,15 @@
   "repo": "emacscollective/epkg",
   "unstable": {
    "version": [
-    20220510,
-    2036
+    20220822,
+    1221
    ],
    "deps": [
     "closql",
     "compat"
    ],
-   "commit": "4524f9a8f19717c4afb84a184db7841b4ffcbf56",
-   "sha256": "01j2190srr9mkc68f1l9rcpxvqadn4qprddamj351n97079jw4cs"
+   "commit": "f4dc72d130eae2ad4f479671339d1cdebda62811",
+   "sha256": "1jl201pg2sack59bbmwf0rbka6jl1b1lxw45w34zkcwgx54xgjfi"
   },
   "stable": {
    "version": [
@@ -30417,8 +30556,8 @@
     20200914,
     644
    ],
-   "commit": "5d2d77abbc0c97f5b23d7089797c3ef8796508dc",
-   "sha256": "1ayprcd7alryqz89p5gi3wawbc72210r7j8jw7naind7wwkjz386"
+   "commit": "b382d7d376fad3429940de2fa0d399519e172cfc",
+   "sha256": "1z3nlvpj5m51hb207niqhclsg8i2g138ynsng20ik8ifwm72a1bj"
   },
   "stable": {
    "version": [
@@ -30442,17 +30581,17 @@
     20220215,
     1844
    ],
-   "commit": "c58471e58117409c9470a04f9dc1de6c765aa86d",
-   "sha256": "1xhbxcpcvc9vy66qp4ap26cg44dx2j7zarljmmw801ckcmv3ff84"
+   "commit": "95fe8c4fcf670d6b2aff8a23cd7dad034d2c9b67",
+   "sha256": "177wa08fx78dvxaci4j7x72a8p6lmqm3hdn1h6nqifcjbvxs6rbx"
   },
   "stable": {
    "version": [
     25,
     0,
-    3
+    4
    ],
-   "commit": "89c04fb1836fb865565125a4d5880b93e784d856",
-   "sha256": "0zchcm7gv52j30fq5p658h9c593ziirq09kkah6mpsvjfdsmvmgl"
+   "commit": "c028b855ee3f12c835ff3538a90ac5dbc155631b",
+   "sha256": "0bkl08hp80zcsp6sjm8nh9f40nbwi8vp010b77zs2xi38fn7fbvc"
   }
  },
  {
@@ -31054,11 +31193,11 @@
   "repo": "akreisher/eshell-syntax-highlighting",
   "unstable": {
    "version": [
-    20210429,
-    413
+    20220816,
+    2017
    ],
-   "commit": "8e3a685fc6d97af79e1046e5b24385786d8e92f6",
-   "sha256": "15m084kk3ikw85pw9dg5xwc1abbv51a2f0k421vks0bhi37ba1wd"
+   "commit": "1ba39a9ffb2298cd716a4314cf3f369028c7bafe",
+   "sha256": "0w2f5a9cxa365hcc92c24b3kq5dwry3prig57jgnicwmjn5nkqlz"
   },
   "stable": {
    "version": [
@@ -31166,20 +31305,20 @@
   "repo": "DamienCassou/eslint-disable-rule",
   "unstable": {
    "version": [
-    20220328,
-    354
+    20220811,
+    1006
    ],
-   "commit": "7d4cc05d336fbc465f91a87b38bf360efaf76fcf",
-   "sha256": "08428v3w80v16c8a57gd6abfz2jafvrh0sbscsxm07ykcsp7y2cf"
+   "commit": "642ead124172dd470e8ab59fd0645597dc9d8e66",
+   "sha256": "1s7dhc26pbqxkaahr6cag6xk29bdi1iivd3qmkylz1w0zrl33rvk"
   },
   "stable": {
    "version": [
     0,
-    2,
+    3,
     0
    ],
-   "commit": "7d4cc05d336fbc465f91a87b38bf360efaf76fcf",
-   "sha256": "08428v3w80v16c8a57gd6abfz2jafvrh0sbscsxm07ykcsp7y2cf"
+   "commit": "642ead124172dd470e8ab59fd0645597dc9d8e66",
+   "sha256": "1s7dhc26pbqxkaahr6cag6xk29bdi1iivd3qmkylz1w0zrl33rvk"
   }
  },
  {
@@ -31397,11 +31536,11 @@
   "repo": "emacs-ess/ESS",
   "unstable": {
    "version": [
-    20220727,
-    1131
+    20220815,
+    2020
    ],
-   "commit": "b8167727d3c51f7adee6ebcad698ab566b68a55e",
-   "sha256": "1g3bih73fr8vinasw19kag28f1d2z9isxa5n9jk52vi0rcspmsb1"
+   "commit": "9675bf58bd7237e2762e24501ccc5a6b4e031333",
+   "sha256": "127nrx9sd251yr0dg53rra49p4wzgsrxb5f6h5bx29wmfwb7xb67"
   },
   "stable": {
    "version": [
@@ -32015,15 +32154,15 @@
   "repo": "emacs-evil/evil",
   "unstable": {
    "version": [
-    20220809,
-    2107
+    20220825,
+    745
    ],
    "deps": [
     "cl-lib",
     "goto-chg"
    ],
-   "commit": "87a1fc7fdf75feaac1b0fd163ca60694eda1834e",
-   "sha256": "0lp9h23ymzz8xqxr5rxaan8jzj4lynmvcvrc459xvh7dv2j2wl83"
+   "commit": "691d0cd36e6c09ecbc18537b7721dcb6d775e873",
+   "sha256": "043x68j8g0prv71xbpakw781jb56ywsg55bpf7b14lbb36v0mqvz"
   },
   "stable": {
    "version": [
@@ -32216,15 +32355,15 @@
   "repo": "emacs-evil/evil-collection",
   "unstable": {
    "version": [
-    20220809,
-    650
+    20220810,
+    1901
    ],
    "deps": [
     "annalist",
     "evil"
    ],
-   "commit": "c1ede88de9b09f280e4a37c671b6dd540bf1028a",
-   "sha256": "1zx14vm9a7gf38vm4fzby0rg9dgwryp299k735v8f6xghgvpx0k4"
+   "commit": "665d5c99e216c7b18856f7ceda7c91ea5669f904",
+   "sha256": "0vmwd85vc6hcyfzg4zwhsilp6y0kmygnyfn02ham0b6gc2kakz23"
   },
   "stable": {
    "version": [
@@ -33533,8 +33672,8 @@
    "deps": [
     "evil"
    ],
-   "commit": "87a1fc7fdf75feaac1b0fd163ca60694eda1834e",
-   "sha256": "0lp9h23ymzz8xqxr5rxaan8jzj4lynmvcvrc459xvh7dv2j2wl83"
+   "commit": "691d0cd36e6c09ecbc18537b7721dcb6d775e873",
+   "sha256": "043x68j8g0prv71xbpakw781jb56ywsg55bpf7b14lbb36v0mqvz"
   },
   "stable": {
    "version": [
@@ -33736,15 +33875,15 @@
   "repo": "meain/evil-textobj-tree-sitter",
   "unstable": {
    "version": [
-    20220805,
-    1520
+    20220819,
+    1408
    ],
    "deps": [
     "evil",
     "tree-sitter"
    ],
-   "commit": "7ec5835662941ce64201281bc0ed0f31ee34e48a",
-   "sha256": "10kh8idwlcxa9f7f5jmwg1sykm3v1lv50lf3zqn13k1blj0k0ya0"
+   "commit": "f0b887faac1eb1f964e11745e63c1ef53398a7a8",
+   "sha256": "1y2gvf0l6g8gr8kkgy0mi098l5dh2hkmx8nsqid319zr8d4i6cd8"
   }
  },
  {
@@ -34459,11 +34598,11 @@
   "url": "https://repo.or.cz/external-dict.el.git",
   "unstable": {
    "version": [
-    20220801,
-    2349
+    20220816,
+    2136
    ],
-   "commit": "aa051548ca850d15f939acfa82b358f756a761f6",
-   "sha256": "1nnkyy7wi5zkb511bsp8j95p88rd451nfncyvss27ldrscnizjf0"
+   "commit": "680c37f01e5205805dffeef05be00e2196886a8c",
+   "sha256": "01rq6xw86q03br55njh51myzl2v1wfb2z6xpapwfs77rcismx616"
   }
  },
  {
@@ -34787,15 +34926,15 @@
   "repo": "rejeep/f.el",
   "unstable": {
    "version": [
-    20220608,
-    943
+    20220814,
+    1054
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "d2019d4f9625bcc44349c69fe46d6645fd9ff4ff",
-   "sha256": "0vml6p19zwab2zrln2g6g2hb31czlz2rqln5wi8lc37h8lgfx7fy"
+   "commit": "85c91f95f8b98e153fd959ae467b46bf79622c5d",
+   "sha256": "0rb85v52snsh2532na9p4b98lkfd0zz6646frw44k7ydbp29wnd3"
   },
   "stable": {
    "version": [
@@ -35290,8 +35429,8 @@
   "repo": "jumper047/fb2-reader",
   "unstable": {
    "version": [
-    20211214,
-    954
+    20220820,
+    1607
    ],
    "deps": [
     "async",
@@ -35300,8 +35439,8 @@
     "s",
     "visual-fill-column"
    ],
-   "commit": "9dcc0801a7dd302ee0620781ea17868895d3f082",
-   "sha256": "1i74nqivp59129w2n81x86zrf0cy4ws6wyxdsw65nib96jrwg683"
+   "commit": "8138cc3b674c911e92d280b97a5fdbbdf6e3182d",
+   "sha256": "1qg7ndkr4mv5wfgss05iq3gnj2s9nx6pmikli0s3m3cilxp6c53k"
   }
  },
  {
@@ -35519,8 +35658,8 @@
     "f",
     "s"
    ],
-   "commit": "fad2f5ce83800b7ddcd5927bd84d377990446981",
-   "sha256": "08mcbxiqq445cgbgib39c701216ifp9dsk8m4gdbbn9iam3vj3bx"
+   "commit": "24fc776c9647859031fdc44d737aee5b96d2bf51",
+   "sha256": "0gybszfhlndpgw1sidif0ksmlnrw6pfm835j5vxwggkkvk5bn6wz"
   },
   "stable": {
    "version": [
@@ -35693,8 +35832,8 @@
     20220704,
     650
    ],
-   "commit": "7da1dc1259c1b15e28736d27d87f4cef40a3a18d",
-   "sha256": "1ryxay5pdwvcdz85wwmxsdpi1cjr38ybfawgg2pxcbyqizydlyry"
+   "commit": "84f3ba47d7864e9a5ba9fa83770e3f3919751380",
+   "sha256": "0jsc1svbwvlh14ccrabgdpkjv2lx6yiaxzgh3syd89r677da4cwk"
   },
   "stable": {
    "version": [
@@ -36836,8 +36975,8 @@
   "repo": "flycheck/flycheck",
   "unstable": {
    "version": [
-    20220729,
-    1039
+    20220823,
+    1254
    ],
    "deps": [
     "dash",
@@ -36845,8 +36984,8 @@
     "pkg-info",
     "seq"
    ],
-   "commit": "8541a61053bba1f2f31d0791e597cd3c78a21456",
-   "sha256": "1rh76xwiikcq2pbq5i2nf5dx1dsgaqlgmjpcm011w99m0nzg7bvi"
+   "commit": "600b3bffda3862121d96bbc5c1f8990fa9033a82",
+   "sha256": "0nv8ln8mr63kn1c41amj88isl8f3imqhb0bqrpl6g6frm2rfwxkm"
   },
   "stable": {
    "version": [
@@ -37762,8 +37901,8 @@
    "deps": [
     "flycheck"
    ],
-   "commit": "93c5b26ec55d0df54bc230e2de0890fe074f35d3",
-   "sha256": "0f0713a0d9l92cy6xc5y1cg4pg88kq58krlz37bkfq3s20yfz097"
+   "commit": "8a7293dedc6245830580260d2dc70e1001a0ff29",
+   "sha256": "0aqyzv7kz8b75s640dml83a2ckwkjw9s6bmzfkfjjcbxh8jn9d0r"
   },
   "stable": {
    "version": [
@@ -37804,25 +37943,25 @@
   "url": "https://git.umaneti.net/flycheck-grammalecte/",
   "unstable": {
    "version": [
-    20210705,
-    1656
+    20220822,
+    2307
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "59b37e09923290da1c8458e507da43f403f555d2",
-   "sha256": "1l0rq2g9dn90xr75cjz64cyai90m5cayr2b2fdrkkrz70g00pqlr"
+   "commit": "314de13247710410f11d060a214ac4f400c02a71",
+   "sha256": "0xxg98mny4f5x9j9s05an668v0b4d6r6f87nmsfni8wjf3f404zy"
   },
   "stable": {
    "version": [
     2,
-    0
+    1
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "fab1b5071b7fe7a34869ffb8672abad38948c047",
-   "sha256": "040mb9djj4cxpjsjch9i30pi36a2z7grkhnsnfdi5qyh341p4pq0"
+   "commit": "314de13247710410f11d060a214ac4f400c02a71",
+   "sha256": "0xxg98mny4f5x9j9s05an668v0b4d6r6f87nmsfni8wjf3f404zy"
   }
  },
  {
@@ -37841,8 +37980,8 @@
     "grammarly",
     "s"
    ],
-   "commit": "fccdba6a6bfb043031a43c62b3c5b635d52bf723",
-   "sha256": "0f26x7ssvagpilv30hn7wc106m4jbf6qha26jzym4ymyfwj0b503"
+   "commit": "73308f79d98dbb12ae68e2823970edc84a7149ca",
+   "sha256": "1bvrfrnslfsys2q9x9cvfh4q9qnnqi3gsxmnjard03h7h80vqbfa"
   },
   "stable": {
    "version": [
@@ -38267,8 +38406,8 @@
    "deps": [
     "flycheck"
    ],
-   "commit": "53b3e46d47a0e70fd2e5c49fea9134ee9aa41793",
-   "sha256": "1di51jp20ymqkp777rsvwkqzr9vpnpi90b8bd4db5v2ji46xrkjf"
+   "commit": "f267f3075298ef715406f16efc1aba23f53a37ad",
+   "sha256": "06igrpsicszsn4jv094ripb4qn4y2n193ikhlsyjmr9wij1r4l4g"
   },
   "stable": {
    "version": [
@@ -38480,8 +38619,8 @@
    "deps": [
     "flycheck"
    ],
-   "commit": "0a86156fad0d6f02e8e6b4c5594f7173c96d6481",
-   "sha256": "122j1imz755lhfhlnzl4gggghbvpqyq6r6iix3qq60kzb3hpq1b2"
+   "commit": "3b08af9f502d64db26c7e6fea3510155d7e6d185",
+   "sha256": "1f240kpnzwp6qzrj640592vwjs3mgjy6r6n61s7x5flxqhn911c7"
   },
   "stable": {
    "version": [
@@ -39025,8 +39164,8 @@
     "flycheck",
     "rtags"
    ],
-   "commit": "c628efc9b485470a48aec2692d79f7c140bc5b92",
-   "sha256": "03avv7brbrj69368riq3xg4qh65yzl5cyjn9wc2rbyx4jw2q3p4p"
+   "commit": "b9c680e7ca003c103687e790f740d86daa6b4b17",
+   "sha256": "01f1vv71gimhsm6bzh0fxfmap54qs4wqnc5zj9barr9zvwpqmrbn"
   },
   "stable": {
    "version": [
@@ -39184,8 +39323,8 @@
    "deps": [
     "flycheck"
    ],
-   "commit": "54193175c87a4c0bbf7ed16a3e76d6daff35c76f",
-   "sha256": "000fp4qzmc4kbjji03lxwafyvv32r4i7adf29j9s7v7dmdljpndl"
+   "commit": "d52d7edd51e0b06e174b6744e5aa12ab15602cfa",
+   "sha256": "056qqrkrr0slxw8dck5xwxx8xf52j08s2jgh87sb8qn6naq7byz6"
   },
   "stable": {
    "version": [
@@ -39575,8 +39714,8 @@
    "deps": [
     "flymake"
    ],
-   "commit": "d3c632f26a2d13fb288252c288faaf8107b3d86a",
-   "sha256": "1xylljq1j71xr7xmykk2pl816f8lkxf0314ghmhlfx0pxir9xpih"
+   "commit": "238d872c40b2a5ea26710845369cbb15dd37f351",
+   "sha256": "1f0qc8vz9bgwyzavcd06sg02g7q98a9ynprwxa5mn1zhfavmawxh"
   },
   "stable": {
    "version": [
@@ -39803,8 +39942,8 @@
     "grammarly",
     "s"
    ],
-   "commit": "7ad726f27031fbe816885632155851cc2cfcd522",
-   "sha256": "0yzandkqkwnsqm3mahq03l6ki45v8g5hz9fz6krnyg82n5bx32zh"
+   "commit": "2e3c0851b322c21e4147c92f05d2488687eccd8e",
+   "sha256": "0g11iv48ya9dlw5mslqkz1iray90k9c7jbfxhw7imk479x0954ln"
   },
   "stable": {
    "version": [
@@ -40059,14 +40198,14 @@
   "repo": "emacs-languagetool/flymake-languagetool",
   "unstable": {
    "version": [
-    20220704,
-    637
+    20220814,
+    550
    ],
    "deps": [
     "s"
    ],
-   "commit": "857f4f94a7615d7de5305a40045b2b85ae1ff760",
-   "sha256": "1kmqk7hq07lclnbcmwhwnsbrn4qj4qkbq9kimfc0vy7fcd7qb79p"
+   "commit": "0860650caa5538ccb679b5149dffb9b4992cfa75",
+   "sha256": "1v71cdyy836ls9cl7is7cqcg9hvi7fldl33h3c95p5z6vis44djr"
   },
   "stable": {
    "version": [
@@ -40182,8 +40321,8 @@
    "deps": [
     "flymake"
    ],
-   "commit": "394b961b27b1fddc3c7107046a53d47f58757300",
-   "sha256": "0rv1i02lg9x5iidmx6bhf6qw22xv8gmnrd3pspnv6xc7p3bq4gwl"
+   "commit": "a0bc983c6187c03b72a93e78371c391a28321b81",
+   "sha256": "1b0bzbzlqcnr3q3lrcmrvys8azhbvla34f6bmk2gqngavd0jckyh"
   },
   "stable": {
    "version": [
@@ -40271,8 +40410,8 @@
    "deps": [
     "flymake-easy"
    ],
-   "commit": "433fd05b608f06a40bb209fbea76117d896449ed",
-   "sha256": "149yk0l55p2fcvcgy0pqv3iw8mgbskycmb84bqvjg8227a38bks8"
+   "commit": "dca5d00fa1fb3f25d2108e9cbbd0c74b71d8dc64",
+   "sha256": "1gzqgjxvsynzng1aiax484442vx14fj8409f09nmd4prbff3m1zg"
   },
   "stable": {
    "version": [
@@ -41329,8 +41468,8 @@
   "repo": "magit/forge",
   "unstable": {
    "version": [
-    20220622,
-    1929
+    20220821,
+    2143
    ],
    "deps": [
     "closql",
@@ -41344,8 +41483,8 @@
     "transient",
     "yaml"
    ],
-   "commit": "ed8abdafd8b15852538bbe064fef037345772627",
-   "sha256": "0kdj2x3sj7iy9xs2qzw0p7vm2hi7r0brcnqyjwirjj4x5jr6ag61"
+   "commit": "6a820a424465900b0cc7bc54ccdad6491764e581",
+   "sha256": "07y3001wjslc8qzsg7vrr6yndmxh5icdgvwzff239hkgqr9a1ag9"
   },
   "stable": {
    "version": [
@@ -41400,15 +41539,15 @@
   "repo": "lassik/emacs-format-all-the-code",
   "unstable": {
    "version": [
-    20220806,
-    702
+    20220815,
+    632
    ],
    "deps": [
     "inheritenv",
     "language-id"
    ],
-   "commit": "7e375c01eeaacdf33a27b59f6cf1849bb6a0caa5",
-   "sha256": "1xh6bbwcgx6bs78vfmfv5cy16ng7i9k37kr1cpdxfchjl3ylyhw1"
+   "commit": "f5e97b4feaba46be2cde825f22094e4b6e595850",
+   "sha256": "0k02m7h94h31mynkki1gasa4ch176cm0mg05x8zafp2161dhz49n"
   },
   "stable": {
    "version": [
@@ -42179,8 +42318,8 @@
    "deps": [
     "cl-lib"
    ],
-   "commit": "b0badd157101d4b6b184f06726b456a00171b801",
-   "sha256": "11vpvjyh860j0k7rcysa0ssgggrai8fq6q33hqw2wz66pf2xn6bv"
+   "commit": "cda1e5f9ad1d6b55077b7a88f18e89e882e8ffef",
+   "sha256": "06am0vp9c19axd4zjjvpsp7wshrj9b08m3l6zz40fzb215sam7ki"
   },
   "stable": {
    "version": [
@@ -42333,25 +42472,25 @@
   "repo": "jojojames/fussy",
   "unstable": {
    "version": [
-    20220723,
-    1500
+    20220817,
+    1234
    ],
    "deps": [
     "flx"
    ],
-   "commit": "d789dd9eb292ef2ff8a0959dc015f2edc67af6f7",
-   "sha256": "1h08kbd7i1g84rxmwn50rq9h67xmi615wg0yzjzdi0x4f2y56xgi"
+   "commit": "fa62f9624a6847dac594ab9f9a3154105ba2e3ef",
+   "sha256": "16ra07ry0gnkimab125971q32aza1zrc4yw4f73cvvphv4ri9f9m"
   },
   "stable": {
    "version": [
     1,
-    4
+    5
    ],
    "deps": [
     "flx"
    ],
-   "commit": "4526f81bb76b5af3af13e540ff7a5f1ac0d8ed4f",
-   "sha256": "0mk31kf9aj0mmdynv42h3lwzd4x9ys1d9s1r9qyy0kdi8y8vcs21"
+   "commit": "d59703fb6f1e1fcba6c5e1a607cadcceff763621",
+   "sha256": "10pbi6v5xy5fahxl28p244pcnmx6ym7vwzbrkza06szpl7fjv5k9"
   }
  },
  {
@@ -42362,14 +42501,14 @@
   "repo": "diku-dk/futhark-mode",
   "unstable": {
    "version": [
-    20220425,
-    1144
+    20220824,
+    828
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "7fd0a3c6c96ed8afd0249ab0734d9b63d4fd1cb1",
-   "sha256": "06y66lzhw2vl5y3lpcmgn71rpshq07ljah2p2ksgml87qml29r3s"
+   "commit": "adf92a6c38b059f8ead65a08ccebdc5855cf9d1b",
+   "sha256": "0d3inzi0m87qcql0xlppxxprzjn4k8crvds6vmqv7b7wvk86rdjn"
   }
  },
  {
@@ -42407,8 +42546,8 @@
     20211231,
     1837
    ],
-   "commit": "74867a4c991b98cf636ff1a2b81c2a6b41ebbcb9",
-   "sha256": "0rw59nga6phhrzlskq03qwg4k3l4pyn9cdzcmg3vjf1nvssa13g1"
+   "commit": "c848480e81028a29c634c43b8162230cc3601b32",
+   "sha256": "1zvwj0py6148hzdjfdrlzbq7hah4sxlniprkk1w8wdsab4p9hmmg"
   },
   "stable": {
    "version": [
@@ -42641,11 +42780,11 @@
   "repo": "gvol/gap-mode",
   "unstable": {
    "version": [
-    20220503,
-    1555
+    20220815,
+    2355
    ],
-   "commit": "99237f714c28981142674e8cfeb155863c834858",
-   "sha256": "0bjrrjz6k7a83gxad9grmynr14s6mig4cihd21nk6x499fn3ssia"
+   "commit": "afa70e8e396ce15f348612f09146650795fe58f8",
+   "sha256": "1y4djgqnhy7yrv8az0bgpdyhlpgbxz1j9b84bfg95flrwfbbjiy9"
   }
  },
  {
@@ -42811,28 +42950,28 @@
   "repo": "emacs-geiser/geiser",
   "unstable": {
    "version": [
-    20220802,
-    1327
+    20220825,
+    46
    ],
    "deps": [
     "project",
     "transient"
    ],
-   "commit": "bd3d4ab6d7dffd9f8565af32471dc58aaf5a2214",
-   "sha256": "1kz8sl1iyrxx5lrfj4rkzm4xcmgvxwkvxdpw37id2jh0d986x0ql"
+   "commit": "621642856832dff4f80ad60153b240991299d419",
+   "sha256": "10pv8c09hhzbsiq7gvcgaqjcn1sapql841vsky359dzd5nx0jzld"
   },
   "stable": {
    "version": [
     0,
-    23,
-    2
+    25,
+    1
    ],
    "deps": [
     "project",
     "transient"
    ],
-   "commit": "bc0dde310492de733f9ec528d7aeddd57093d05e",
-   "sha256": "1gxa5ba5n7k169klg3zyrl8ywyljmcp006x2fql3s7awz0c98rw0"
+   "commit": "ecfbef1c771f3a5c34f46fb2b387b9669c661d2f",
+   "sha256": "0qm43qkf0rpcbsf5wb7b51m79jvn2fkl19f49acbzjpavx66vn3n"
   }
  },
  {
@@ -43306,16 +43445,16 @@
   "repo": "thisch/gerrit.el",
   "unstable": {
    "version": [
-    20220809,
-    928
+    20220812,
+    2150
    ],
    "deps": [
     "dash",
     "magit",
     "s"
    ],
-   "commit": "eaedb6a200bf76d5add77e4cb00b8b9fd57fd087",
-   "sha256": "0ygdfycpipk3g51kmw419b2r5i4240v1i3hk5xjps0ni4x87i26i"
+   "commit": "4de561d1295d4c86ca9b159ab0c746bedc2d0380",
+   "sha256": "1k1gr6hnb9warbaglhfzarm145afsrv55xdkq6wq6s0imac742ba"
   }
  },
  {
@@ -43606,16 +43745,16 @@
   "repo": "magit/ghub",
   "unstable": {
    "version": [
-    20220624,
-    803
+    20220810,
+    1157
    ],
    "deps": [
     "compat",
     "let-alist",
     "treepy"
    ],
-   "commit": "94f5aa2ddecc6426ebc69a0c67934ccba6ae9797",
-   "sha256": "11ylxrc6hrzzw0z2wd9h375fmg42q637c5nf1n8yxmqfx3skj5bm"
+   "commit": "4e5bb75305a763ef9ccfc1971b3cba4520f290d7",
+   "sha256": "11a5r5bvjh5d1iwiijwvrd1iq5yvlhqjq00n0ral1vwx1f273zba"
   },
   "stable": {
    "version": [
@@ -43906,15 +44045,15 @@
   "repo": "walseb/git-backup-ivy",
   "unstable": {
    "version": [
-    20220412,
-    1914
+    20220816,
+    30
    ],
    "deps": [
     "git-backup",
     "ivy"
    ],
-   "commit": "c53e1bc800963c0d826226c37c22e36f2353c70d",
-   "sha256": "02ilrrgb2vijhd7sylj8dxdbpxh83zxhkkb8m9kqn8mqxpj0ii1g"
+   "commit": "ad6434bcd540de8e3cd9953035680f0a745040d5",
+   "sha256": "1c3ycd4if2ykd7pl7zxlrh6cqgrz158nlx9ynq3cddqglqb0jw6l"
   }
  },
  {
@@ -43981,8 +44120,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "8a0cc83eff98489d3685b8585afdcebbb47c1393",
-   "sha256": "0hf3zyxwhknnkgcms5phwf5qrbzjkj5c8kpmynzb9bwr6ba8yf6p"
+   "commit": "712be4632b0ddc7899ca90db8f9be20d90b4326f",
+   "sha256": "08dk0vdvsxc2pvvk5h3xf2pxb572scsjd4mcj19lqhrzkcwnxgsd"
   },
   "stable": {
    "version": [
@@ -46776,8 +46915,8 @@
     20220704,
     630
    ],
-   "commit": "104a04c3228b3cde2432ae802d739859f96c8509",
-   "sha256": "1akd9bvz736sgwf9wbi97yjaipw6kkrmfz7azb78jl0kwngfzqcc"
+   "commit": "b4c6f5ef2f0b2449d29e45e6fb95fe3b0f3c8bb6",
+   "sha256": "0cv6b9xyx6l59syrxj71xnjjrr8b8inhldxa6ra8sb79q26yag1h"
   },
   "stable": {
    "version": [
@@ -46839,17 +46978,17 @@
  },
  {
   "ename": "goto-last-point",
-  "commit": "20148869e301d236bbf335e8545131488ad57f27",
-  "sha256": "0lns0w7zvi8afsr64kcyn68arrjf7bqmpadw12zj100nnnvs40lh",
-  "fetcher": "github",
-  "repo": "manuel-uberti/goto-last-point",
+  "commit": "5b8fb98e7825176e4661675e064296e98c2b0d8b",
+  "sha256": "0m3ywjxk0p2z5b0q49jz5nddig24f0knqs7yyxzjxil9gq5q2jkr",
+  "fetcher": "git",
+  "url": "https://git.sr.ht/~gitmux/goto-last-point",
   "unstable": {
    "version": [
-    20190525,
-    1855
+    20220816,
+    153
    ],
-   "commit": "6218441a0e644c23e247594aece004e80775d307",
-   "sha256": "1rhf5llw9k6r05wrr870c2m1d6jalz7xz1rsgl1fp01pb4jwq82i"
+   "commit": "0a006c70719f479bc4e3ae75dd2fc84cbb15f049",
+   "sha256": "013nh9lwh22v858bkhwj3mqzwg378ncmjp7y4m2hhbv4ap0ay3vd"
   }
  },
  {
@@ -46863,8 +47002,8 @@
     20220704,
     630
    ],
-   "commit": "b58af255e822b6bb226085592ca471dee6027b95",
-   "sha256": "03cxm3hlxzf2nz30p360jpskiw6279frr8v6jw42ismm6ryvlw4d"
+   "commit": "162f6f3e410365399efed4122321eec23d482e22",
+   "sha256": "1r8sql7cv1a9nf8l31vdygvrjx9vs3k1jbywrswcdpwb4njmxlar"
   },
   "stable": {
    "version": [
@@ -46893,8 +47032,8 @@
     "magit-popup",
     "s"
    ],
-   "commit": "f036314826293cb5df72f124a20b175d17e6daa4",
-   "sha256": "0g1s1rhndb35d9g3p2kbgj6pw022xqijhl61x8k4csgy0fyj1g9b"
+   "commit": "cf96cab7e22d0f7e3dcfaaf6d079b9491d8af7a9",
+   "sha256": "0j90ir14amhigh2rb31n47zhajcm67ymw7svc31y9z744q2gjb6b"
   },
   "stable": {
    "version": [
@@ -47128,8 +47267,8 @@
     "s",
     "websocket"
    ],
-   "commit": "1242c4f26c70697ed2447b7fca41645e8f9daf96",
-   "sha256": "1kwkihvkhrl2ibqjpdy04df0vryqfhn55kpizydhw5hxwipq85i4"
+   "commit": "fa7463ff3692581112c6aadade570744028ecc91",
+   "sha256": "054bna6d2pzvvx7jf0v54v9lpjrd0r4k3yynzvbp92a48dhnap8j"
   },
   "stable": {
    "version": [
@@ -47523,11 +47662,11 @@
   "repo": "gugod/grey-paper-theme",
   "unstable": {
    "version": [
-    20220711,
-    2241
+    20220811,
+    2301
    ],
-   "commit": "10e243316000e85a10b49729745ccd4262d21cda",
-   "sha256": "14hyq5hh4z6lmrh94hc07pdxarw4wy510p55vb7czfmh98z6nl5f"
+   "commit": "760e8d26f5b2aeaa56b91bf435e42b1e5d6f69d7",
+   "sha256": "0wlf35yxd04xfjyyq2xp7bw6bqqz9l8b5cgq897rknjglwk867py"
   }
  },
  {
@@ -47746,26 +47885,26 @@
   "repo": "greduan/emacs-theme-gruvbox",
   "unstable": {
    "version": [
-    20220808,
-    302
+    20220822,
+    1711
    ],
    "deps": [
     "autothemer"
    ],
-   "commit": "9c31dda03e386dbbf7ad206f401528261942fbb3",
-   "sha256": "108xr16kzfqsvwp07xwas93j6pmpwgsshdlj26l8qkfvqz1fvwj5"
+   "commit": "74e8dc88b7fa15bba964f4f1ce1fccd76f523bfd",
+   "sha256": "0i9mgfym6rsdj5kgaz3l9bdif6hbv22l3axxp3cnfhm937spqbvq"
   },
   "stable": {
    "version": [
     1,
-    29,
+    30,
     0
    ],
    "deps": [
     "autothemer"
    ],
-   "commit": "5cc7e7354a778d5e9df5ee6850e2fdd8e02851d1",
-   "sha256": "0ydwr2l3jhqbs3gk5qajirl54vfb8i65qrlzrs04jnsj1pkzq5xa"
+   "commit": "e9f8e6ee52727f6008c125b71a26c80cfa59c0af",
+   "sha256": "1dzaivis9cpqzb53qmkmhijr5l4hl2l3yr2412jxrz2jmqi3q4c5"
   }
  },
  {
@@ -48055,11 +48194,11 @@
   "repo": "Overdr0ne/gumshoe",
   "unstable": {
    "version": [
-    20211229,
-    152
+    20220816,
+    2254
    ],
-   "commit": "2366f1c65cdcf09c6b98ca466110842cd88c9db3",
-   "sha256": "01ha47h7ylkkplxz2bm6h5d773lvvjdgmqh3b9r5asjiyma8zn31"
+   "commit": "5e30a68f1cd80c8bdf67c06afa1fe7642decbef7",
+   "sha256": "1vw7p92qq5ahvzql4pcbza0nzf2rxfxc6i5g64ldv1hgzih0cv56"
   }
  },
  {
@@ -48194,14 +48333,14 @@
   "repo": "hhvm/hack-mode",
   "unstable": {
    "version": [
-    20211224,
-    19
+    20220825,
+    127
    ],
    "deps": [
     "s"
    ],
-   "commit": "a522f61c088ee2a13ab17f289a3131329e59badf",
-   "sha256": "0nz3mcrdkjjmnj0b1n3hs9hy2kbn004w64j2v6f2i8np2k2il6sd"
+   "commit": "26f06ffe82574f98e7da381e48202eceb8ef0793",
+   "sha256": "0sbrrwlr64dkb1dnfblx5l8ypwmcjxwbzf7ppqjnw0n2wx466751"
   },
   "stable": {
    "version": [
@@ -48407,14 +48546,14 @@
   "repo": "alphapapa/hammy.el",
   "unstable": {
    "version": [
-    20220808,
-    1841
+    20220818,
+    2115
    ],
    "deps": [
     "ts"
    ],
-   "commit": "0151ac98064f1b7d2dc542598cc0f6711c065800",
-   "sha256": "1mimgkfywpr9mqahj4r52sj3dp7p8xnb8wir514c3xc2frbgwkff"
+   "commit": "81e0316a98c4788375bc0e50e5d6ba9dd440e586",
+   "sha256": "11nzlnc5dfdpkf6cg0njxjm15p5gfih4v8jbwd7zwah8mm3cci4n"
   }
  },
  {
@@ -48780,26 +48919,26 @@
   "repo": "purplg/hass",
   "unstable": {
    "version": [
-    20220612,
-    2151
+    20220813,
+    1717
    ],
    "deps": [
     "request"
    ],
-   "commit": "9de26718ba6f369c9f161957cbc5136382fc51e1",
-   "sha256": "0jb38idqrh16mfn5hkvl1q96njd4s9s0a6phqjhfs8vpg53f27f9"
+   "commit": "c6d9bd2e29fc2c4f37c0c72f3d136e43f34addbc",
+   "sha256": "0km3gcsd9vn4w9700rzfyfw4vj47sbd39xxn42lgqjw0h1bywdkw"
   },
   "stable": {
    "version": [
     2,
     2,
-    2
+    3
    ],
    "deps": [
     "request"
    ],
-   "commit": "9de26718ba6f369c9f161957cbc5136382fc51e1",
-   "sha256": "0jb38idqrh16mfn5hkvl1q96njd4s9s0a6phqjhfs8vpg53f27f9"
+   "commit": "c6d9bd2e29fc2c4f37c0c72f3d136e43f34addbc",
+   "sha256": "0km3gcsd9vn4w9700rzfyfw4vj47sbd39xxn42lgqjw0h1bywdkw"
   }
  },
  {
@@ -48990,15 +49129,15 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20220807,
-    734
+    20220822,
+    659
    ],
    "deps": [
     "helm-core",
     "popup"
    ],
-   "commit": "1d066466feb786f3477f1e6b3278d6af54666177",
-   "sha256": "0rgwvav867k7y7nx850nzxq14y10bjf1344m8lk8qs9f4kzy2mnh"
+   "commit": "4e99cc8ef66aac2d824c456f58abe833be26c99d",
+   "sha256": "0lldprrgmr7gbnqfp0g7n342hgp3aqbfzv4n9dc51sg1fsdivpz4"
   },
   "stable": {
    "version": [
@@ -49896,14 +50035,14 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20220809,
-    1446
+    20220824,
+    1925
    ],
    "deps": [
     "async"
    ],
-   "commit": "1d066466feb786f3477f1e6b3278d6af54666177",
-   "sha256": "0rgwvav867k7y7nx850nzxq14y10bjf1344m8lk8qs9f4kzy2mnh"
+   "commit": "4e99cc8ef66aac2d824c456f58abe833be26c99d",
+   "sha256": "0lldprrgmr7gbnqfp0g7n342hgp3aqbfzv4n9dc51sg1fsdivpz4"
   },
   "stable": {
    "version": [
@@ -50460,8 +50599,8 @@
    "deps": [
     "helm"
    ],
-   "commit": "c7584ce5e75c7f1b7b31c820fcd30bde4614c663",
-   "sha256": "0spzwm0g2fq3f8fnr23l2vndlbbwa77s1554fmx7ck14qj7l9jfa"
+   "commit": "20656a0c222708101f7738490ace67d822f482f0",
+   "sha256": "0a35gan19b7j3kswl083k37q4ipysmnrnyrv6ncav5my8xgrjj0j"
   },
   "stable": {
    "version": [
@@ -50725,8 +50864,8 @@
     "flx",
     "helm"
    ],
-   "commit": "6098cee7fb274a814e539db85b7a4924d56493e8",
-   "sha256": "05mr4rxa84bpgkbq6yxjg51rffbcfph7q9377mcy1n1fmfxxm1hk"
+   "commit": "a716d266f0042aa2164d51f82aa76932119748fe",
+   "sha256": "1bag2ada7k99znn46f8apg7gz4bm93ya1p645jpgamhc98g3hi08"
   },
   "stable": {
    "version": [
@@ -51526,14 +51665,14 @@
   "repo": "emacs-helm/helm-ls-git",
   "unstable": {
    "version": [
-    20220727,
-    505
+    20220818,
+    553
    ],
    "deps": [
     "helm"
    ],
-   "commit": "9d91c25c7d1776d137fd126f241d0272b6e5f90e",
-   "sha256": "0bxmhi1dr553v1grspig5b16ldwl74dzflf6xqi8kk7wdpk1ir3k"
+   "commit": "fc44fc1015bbc75d16e7d7aa5d971ff1ad85e9e1",
+   "sha256": "1im54c10nv5i0bncdcw8x6mnyy1jh6w9dxg09rkxvy0vjjpv17pr"
   },
   "stable": {
    "version": [
@@ -51796,14 +51935,14 @@
   "repo": "emacs-helm/helm-mu",
   "unstable": {
    "version": [
-    20210816,
-    913
+    20220825,
+    1025
    ],
    "deps": [
     "helm"
    ],
-   "commit": "b85019d01815a4b58d6016c3a30fefa60d8363f2",
-   "sha256": "0dld66r7z525y1b22liq2j8fz248ghj8pxfid66508jpxhh71np3"
+   "commit": "85714ac9a9db6619035c40f5b5a2cae948561b01",
+   "sha256": "1rvq7jbc2a0r2ab6ffxp9rbd907hjppyj4j29mjvm9f5frb2w7f7"
   }
  },
  {
@@ -52004,8 +52143,8 @@
     "org-ql",
     "s"
    ],
-   "commit": "06f1e1be6ff5ef7e2c8c05dc1954bcedcbb6eb0b",
-   "sha256": "0qn3ww9hp08xbmjicd451zcqm3za84wvizjwlzmxi6hqsaxmzpfm"
+   "commit": "d7ada532c7d06e91d6e07800ca22d5fbdb970e3e",
+   "sha256": "0nj1dvg30wj84ayqkjifxi1h0g1kjkm6nhhq59w13pkl2q0w5ygw"
   },
   "stable": {
    "version": [
@@ -52365,16 +52504,16 @@
   "repo": "bbatsov/helm-projectile",
   "unstable": {
    "version": [
-    20220807,
-    350
+    20220820,
+    826
    ],
    "deps": [
     "cl-lib",
     "helm",
     "projectile"
    ],
-   "commit": "6dcc543815984f7f40e99050b1ee3b68a088e160",
-   "sha256": "0xhf56p3svl9bs2gc2sj1i3k6y3wrcbrrh3jfr09pxziffj0300z"
+   "commit": "5813f7286533990783546c9c39c184faa034d1f1",
+   "sha256": "1qrdms3lmr7wspqhd0ygqmyznlc6spy2lnn1n8p4v495nzdygzdh"
   },
   "stable": {
    "version": [
@@ -52763,8 +52902,8 @@
     "helm",
     "rtags"
    ],
-   "commit": "c628efc9b485470a48aec2692d79f7c140bc5b92",
-   "sha256": "03avv7brbrj69368riq3xg4qh65yzl5cyjn9wc2rbyx4jw2q3p4p"
+   "commit": "b9c680e7ca003c103687e790f740d86daa6b4b17",
+   "sha256": "01f1vv71gimhsm6bzh0fxfmap54qs4wqnc5zj9barr9zvwpqmrbn"
   },
   "stable": {
    "version": [
@@ -52898,8 +53037,8 @@
     "s",
     "searcher"
    ],
-   "commit": "521326e61b878bce0db7e1a862ffc890bd59122f",
-   "sha256": "0fxd61k1ry4xwkam965yk0vs5h9l6v918lka7fna92hfww3wz4ik"
+   "commit": "4219ee9e6d173caef7f8a4a586966b054f55d8e2",
+   "sha256": "11w5d2qmbwk7ph6yb2xfdi8waiyvp44yhqqcgz80c071kjjay3s1"
   },
   "stable": {
    "version": [
@@ -54323,8 +54462,8 @@
  },
  {
   "ename": "highlight-parentheses",
-  "commit": "40bb1119bea79bb9e91378c99e2aa60936de013a",
-  "sha256": "0ly9d01ja517psf1sqg12wyljykixi5c6qbhahyjy7n331kkpkmr",
+  "commit": "746947a065c8fd26bfb540c96d869d05a0bd9b53",
+  "sha256": "0zb23w53izwbxdsxfia6ja97jcd4yxl9hf7a9ip46d7m7ncmgkr4",
   "fetcher": "git",
   "url": "https://git.sr.ht/~tsdh/highlight-parentheses.el",
   "unstable": {
@@ -54735,6 +54874,21 @@
    "sha256": "0fwb64ja5ij97308pnd7g6l5mascavcp7jcar8igxv9yyqnw6pfi"
   }
  },
+ {
+  "ename": "hl-indent-scope",
+  "commit": "40d598ab57e33b1fe5838ed89077e2d6668f6ff5",
+  "sha256": "1mm8bgj6qjbkqf9h4mc6hi556byigj9xll5sr9vx5yw3fav4yc1g",
+  "fetcher": "git",
+  "url": "https://codeberg.org/ideasman42/emacs-hl-indent-scope.git",
+  "unstable": {
+   "version": [
+    20220816,
+    426
+   ],
+   "commit": "243b6e4202502439f39ab2a485e4ecf8ea50edbe",
+   "sha256": "14mlpddh5hkxk2db2b46a526df2aap7y4hi9kf70gcz63yjhn07w"
+  }
+ },
  {
   "ename": "hl-prog-extra",
   "commit": "ea2ae0d7f188967cf3b0cb71c4bbba364e59bd61",
@@ -55180,8 +55334,8 @@
  },
  {
   "ename": "howdoyou",
-  "commit": "eb5356c3e094e93c09398bfd628b1594c7e3ec20",
-  "sha256": "0dnlhkpnjag6vk7qyfgzc7p0fs1b01pc3dnm6bgw19ghdp1wvp8y",
+  "commit": "746947a065c8fd26bfb540c96d869d05a0bd9b53",
+  "sha256": "1p9nq6n7y8ldv3acim5nwm0mz9fb510y246ikvpcnx3zqwa0l0wd",
   "fetcher": "github",
   "repo": "thanhvg/emacs-howdoyou",
   "unstable": {
@@ -55206,14 +55360,14 @@
   "url": "https://scm.osdn.net/gitroot/howm/howm.git",
   "unstable": {
    "version": [
-    20211230,
-    1221
+    20220815,
+    1125
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "c381e50f0c771c38306bda37bd972a37a36a5db5",
-   "sha256": "1azzsbvnjbd5y0isl2bq9yjaqbbiivmswkrvyx3mgmq7rw6xvn61"
+   "commit": "9982e74e212014bc8ed67bbe780eb6ca55dc5298",
+   "sha256": "05dfd8sqvv51miwkr82hym5z7byiiv38zsx47b7sqr8kkqj9jcf5"
   }
  },
  {
@@ -55388,8 +55542,8 @@
     20220704,
     652
    ],
-   "commit": "aeabbb7606e033bccbb70d2a1c463ba8a733a4e9",
-   "sha256": "1khzdwyi6qdpazhpbr749wbcybak2x5gqjqyman002dnpwaxy2fb"
+   "commit": "31ebfdaa333c6ef7d5d249de9d859030bfb3cb82",
+   "sha256": "1ldfzkr5v4v2ri0mv84ph9l0hg2kk624b2z42rv5965zsky45n2j"
   },
   "stable": {
    "version": [
@@ -57262,8 +57416,8 @@
    "deps": [
     "impatient-mode"
    ],
-   "commit": "501d8eb255022d832bb30178db154d0004eac18c",
-   "sha256": "0qqg84yyfxc7kb1fxn0kpnsjgi7kphh7cvq9avabl1yiy1s51gq8"
+   "commit": "3d07d3377d8e5cec93f113d57e656f76d2f52afe",
+   "sha256": "03qq2falmnpaz6llay6r6v8gdx8y85awsrcnk902g4b980pflnpy"
   },
   "stable": {
    "version": [
@@ -57376,11 +57530,11 @@
   "repo": "flashcode/impostman",
   "unstable": {
    "version": [
-    20220102,
-    1856
+    20220818,
+    1845
    ],
-   "commit": "5b122f3d5a3421aa2d89bdc9dc4aafaf19cf85d4",
-   "sha256": "095g54cxicd5ysxpw2zaw4i92yxmr3inwacbla34aa0l62lqy5ig"
+   "commit": "16ee00e35e9ee82bb06c6feafb148d98165f822f",
+   "sha256": "1ghwrg7w9b3xhfj2yjxzd9ysbgrb81pkg6gqhiq3n2zsia18i87p"
   },
   "stable": {
    "version": [
@@ -57403,8 +57557,8 @@
     20220704,
     652
    ],
-   "commit": "9d4474980f6955187a0800fd1f5669e3ba291915",
-   "sha256": "0cav7jaa32sslp0db8l59qfiml221i0j7jc6z0m03fahz7z4cvb9"
+   "commit": "3f992c8d4bfcdd92a936621058f677ee0a0ef5a9",
+   "sha256": "0bwdjcb3jn04jp6w31zxj0yjs99bf9n9av6kxcvaagkq9r7w4ajh"
   },
   "stable": {
    "version": [
@@ -57708,11 +57862,11 @@
   "repo": "nonsequitur/inf-ruby",
   "unstable": {
    "version": [
-    20220804,
-    18
+    20220811,
+    949
    ],
-   "commit": "7dfc779dc6038125c516c7c7746994a54b96e409",
-   "sha256": "0jfc3slm0yxd7l533x5x575h8f6hzmzkf0iya6g1sdhw6kibs66h"
+   "commit": "eb7bf95d5b03bdb9b28647c89ea0a73e35fe0ad1",
+   "sha256": "1n7zdjf80saj0mwrlcfalk2s04d1cwsy13swp0dlj17cmjndzp66"
   },
   "stable": {
    "version": [
@@ -58060,11 +58214,11 @@
   "url": "https://codeberg.org/ideasman42/emacs-theme-inkpot.git",
   "unstable": {
    "version": [
-    20220731,
-    435
+    20220819,
+    28
    ],
-   "commit": "a8a09d1c4f9044f89b480fcfec9cc9cd868190e5",
-   "sha256": "0dd6w7ffhhj2z3p1y2gy14byyvhcd7cfg4bvjzbjfd3xq1zb8g0g"
+   "commit": "4a488ddf2cd47949ee627af03743f66ee91177cd",
+   "sha256": "1byl4lrd82y7wr98c3bljfv9q1cpi44j7r7cjx37wmkfp464gq68"
   }
  },
  {
@@ -58654,8 +58808,8 @@
    "deps": [
     "f"
    ],
-   "commit": "08b1102c1f55011952aff818261a9478175a5b92",
-   "sha256": "0fsqa970gqxdrvjkgp468f1shpb7alzh50j1r5bpvkfx9ifdx40h"
+   "commit": "a8c9a9f71c34ba35f9754621ce4f70d19381e807",
+   "sha256": "02i5v16kxfx3zwvrwsb8k3xvzxq7qfqbfvpa0sr9bbqwhkcam2df"
   },
   "stable": {
    "version": [
@@ -59165,8 +59319,8 @@
     "ivy",
     "s"
    ],
-   "commit": "3b78a194298290babd1a35ed689f333a271471b6",
-   "sha256": "18k03gp52qykkphh53sj4q33lbw5mhqraqp0ng0md39cwfdwrxsd"
+   "commit": "30af5edfe6ce27738233050774356f9ab15d05d0",
+   "sha256": "10ln9dvxn2sm1dljxkb442qs685bihwzjh6n20c1zm4kfgw9nml1"
   },
   "stable": {
    "version": [
@@ -59587,8 +59741,8 @@
     "ivy",
     "rtags"
    ],
-   "commit": "c628efc9b485470a48aec2692d79f7c140bc5b92",
-   "sha256": "03avv7brbrj69368riq3xg4qh65yzl5cyjn9wc2rbyx4jw2q3p4p"
+   "commit": "b9c680e7ca003c103687e790f740d86daa6b4b17",
+   "sha256": "01f1vv71gimhsm6bzh0fxfmap54qs4wqnc5zj9barr9zvwpqmrbn"
   },
   "stable": {
    "version": [
@@ -59620,8 +59774,8 @@
     "s",
     "searcher"
    ],
-   "commit": "fcaa8087a0cb9e61bedc2102f47c8b9754968288",
-   "sha256": "00k8xn2jclq27f7y7k5mlqxjn6x3c1jzzsz88cjrrv12ifg698s6"
+   "commit": "0779b4122553375c169ba7a53001c55c9f6e42f9",
+   "sha256": "006df1wdvn5bc1hrkdpffcprvqz1qknhkb6538qz6nbr6kmxs5fr"
   },
   "stable": {
    "version": [
@@ -59761,16 +59915,16 @@
   "repo": "squiter/ivy-youtube",
   "unstable": {
    "version": [
-    20181126,
-    1039
+    20220818,
+    2146
    ],
    "deps": [
     "cl-lib",
     "ivy",
     "request"
    ],
-   "commit": "273788e0d22a06cca1050eb1205d3fbc2245d001",
-   "sha256": "0w0aifinr8v0sdbj0gasqacwh5gmsb0rcg6jwi8ppga944wlkb2y"
+   "commit": "3ef64d912a6b8e239a07d4fb67d6cbc7b3af2223",
+   "sha256": "1h5gr4na6y195s6cwqickxir0irjhl83xgjhfjqvi22rc4xgk07l"
   },
   "stable": {
    "version": [
@@ -59859,24 +60013,6 @@
    "sha256": "08q0hbm4pvp8sf261w1ihqa93sg8blfybfkhq7wrnvgs6kasgwvq"
   }
  },
- {
-  "ename": "jabber-otr",
-  "commit": "9219f685c18c8e799cae3dc43cc1c740c0f67733",
-  "sha256": "114z5bwhkza03yvfa4nmicaih2jdq83lh6micxjimpddsc8fjgi0",
-  "fetcher": "github",
-  "repo": "legoscia/emacs-jabber-otr",
-  "unstable": {
-   "version": [
-    20150918,
-    1144
-   ],
-   "deps": [
-    "jabber"
-   ],
-   "commit": "2692b1530234e0ba9a0d6c1eaa1cbe8679f193c0",
-   "sha256": "0yv86nadp6dfzl05vhk8c1kahg2pcrhfmd3mnfjrngp7ksac5lyf"
-  }
- },
  {
   "ename": "jack-connect",
   "commit": "c0f5c5f8051f3046baebb08f41b0ca0bf0d73c85",
@@ -60627,11 +60763,11 @@
   "repo": "Michael-Allan/Java_Mode_Tamed",
   "unstable": {
    "version": [
-    20220524,
-    2327
+    20220812,
+    145
    ],
-   "commit": "5e8eb048dd398597378eaf20842e410398bd5b55",
-   "sha256": "0qhp1p49b8mjnyr8lxlvwjdhnl36l5byyzb9psnf1iid7f306rki"
+   "commit": "75e484849a43e4ee844c1a63258e9ff1979cd06f",
+   "sha256": "1lpb46vw5gp4fyi0ax7v4gjlrfbsfyjsbdd2380ps347v6z1x2pi"
   }
  },
  {
@@ -61219,14 +61355,14 @@
   "repo": "taku0/json-par",
   "unstable": {
    "version": [
-    20220723,
-    829
+    20220815,
+    1101
    ],
    "deps": [
     "json-mode"
    ],
-   "commit": "2c13ad1bc3c2a62141d3312501d2c2012555972b",
-   "sha256": "1f0aj6dl5f0gjsgkh12rk79akbrrf6whn79jpgmjc0pa22k1v66p"
+   "commit": "4f1fffd2595be3e3af0b5fb1e0c499ecee698273",
+   "sha256": "06wz6kd7y7yiawffkz348q8fw7lqdgh3y6j7waq0fnb6bg4drg9q"
   },
   "stable": {
    "version": [
@@ -61576,8 +61712,8 @@
   "repo": "gcv/julia-snail",
   "unstable": {
    "version": [
-    20220722,
-    547
+    20220812,
+    2248
    ],
    "deps": [
     "dash",
@@ -61587,8 +61723,8 @@
     "spinner",
     "vterm"
    ],
-   "commit": "d275f8a070431d2ce669a2844a28e5a65ee0c430",
-   "sha256": "0bzqgwhc2ks3gblbs78hgbyvxqc5qwvq426l3appx1srh52chizz"
+   "commit": "d411c022b9259d4e31055fc33323f878d07c6b7e",
+   "sha256": "19d8bvh8c6fd7flnl0idfnw54rzvnvd1wqak2ryk2lhpr17jm5zx"
   },
   "stable": {
    "version": [
@@ -61615,14 +61751,14 @@
   "repo": "shg/julia-vterm.el",
   "unstable": {
    "version": [
-    20220720,
-    1410
+    20220825,
+    554
    ],
    "deps": [
     "vterm"
    ],
-   "commit": "698ca35da04d99f25c8f075e8342015434f6a662",
-   "sha256": "0n6nif6vci5dxq1s9vv2awf953pa2g5snpzg61jxbqsv533rn01y"
+   "commit": "a82419796dbd2faf70b7cb41f484ccf36e6ae5dd",
+   "sha256": "1m2i9r02lk2inz87v5sk6zjhr0wkf8fbjwvzk80w1srga7f3ml4j"
   },
   "stable": {
    "version": [
@@ -62074,10 +62210,10 @@
  },
  {
   "ename": "kaleidoscope-evil-state-flash",
-  "commit": "148d47626879be1608f35827ef82a28274ff4de3",
-  "sha256": "17a4nmdi6h0z4va3kiw4ivaywiisblz6cicypk9d3g9sl92drcvq",
-  "fetcher": "github",
-  "repo": "algernon/kaleidoscope.el",
+  "commit": "54f7c5e02f28bdf04be147fb2994cb589c77cfdf",
+  "sha256": "10vjkin1qcwyi21cbqhph3gxbbyknwzdfm1kncbbbcrqi6dj0a1f",
+  "fetcher": "git",
+  "url": "https://git.madhouse-project.org/algernon/kaleidoscope.el",
   "unstable": {
    "version": [
     20170728,
@@ -62136,8 +62272,8 @@
     20160826,
     1139
    ],
-   "commit": "eda4f8666486689d36317db7dbda54fb73d3e3d2",
-   "sha256": "1m0s1kdgz1psiidpxcrzm8qmvmrmk5g2k8lz1lq357z482l4i7ll"
+   "commit": "9785fdca081a44ebb9869347b26130c4c3c4474e",
+   "sha256": "0awck4wgz21x0pcpv12s5ryvj10190hfnkrbhzsrs3fvc1gk4dgp"
   }
  },
  {
@@ -62759,8 +62895,8 @@
     20220704,
     626
    ],
-   "commit": "4b874662b2eb19d31426faa061d1307359f10013",
-   "sha256": "1frbnm2zsag28yz84zpsm17lfm623awx826n3b6ycy24j3vkibkp"
+   "commit": "ecbc2677de1cb68bb8b8e405304d7dfe6bce5668",
+   "sha256": "151aaxlh4v3h7yak0qljqi4dbxmzbjh0v7g81an42zail1825gn6"
   },
   "stable": {
    "version": [
@@ -63015,8 +63151,8 @@
     20210318,
     2106
    ],
-   "commit": "714f4935085d4ac0c220fdf7183fb35175f8bcad",
-   "sha256": "0kmsqg6z490sywvkqmiz13r6cikbzg20rnxhis7xv6swfncq7w6d"
+   "commit": "2d9755ad8a82ba0777299cbc1666bed25278db94",
+   "sha256": "0bly219vmhxwvkaahgq4d92qr03davqdk0w84g3c3spl4iwhigsx"
   },
   "stable": {
    "version": [
@@ -63506,26 +63642,26 @@
   "repo": "emacsfodder/kurecolor",
   "unstable": {
    "version": [
-    20220808,
-    1456
+    20220818,
+    1336
    ],
    "deps": [
     "s"
    ],
-   "commit": "e4f4ee32f54c0c71551dbe5e4419d2c2727130bf",
-   "sha256": "04rck57mri2r0w9i69fyhwql0ka9g8vcicqjz1k9pl7a5lb5f6vc"
+   "commit": "e4b02142bb955e7f3f621b405520a42f9dd35aec",
+   "sha256": "1a3pq1px5876yps22gp71pb35qprma60nwm8sfzaxwi4s596h4az"
   },
   "stable": {
    "version": [
     1,
-    3,
-    2
+    4,
+    3
    ],
    "deps": [
     "s"
    ],
-   "commit": "2016973e92651f25518e130405155bb8728339e3",
-   "sha256": "0n6lgh3y6qx8rym74ll1z26cc7hihdxb3qny4ymrcyycywh2kmnq"
+   "commit": "528aefe83362b7d41fa7fe212033328b7a1577ef",
+   "sha256": "1bl9g0d3wzg7zqq3i24hfk7p3bpxl928hm7p00pp6sikncdz1sy9"
   }
  },
  {
@@ -63692,19 +63828,19 @@
   "repo": "zakudriver/lacquer",
   "unstable": {
    "version": [
-    20220809,
-    635
+    20220811,
+    649
    ],
-   "commit": "676919f5fc301451fcfb8553c3f8262a65c36192",
-   "sha256": "09irbdnw4crpp572hpv29hdcjp31l1a3rvhdz01v1i5hzbq59p9n"
+   "commit": "70650105be1b4c1ade34c0a1c3263d80b2388593",
+   "sha256": "0rzdc2v9gfj3mh2dvpb90ikvyk67cbmd6snadpraawypajgr7vyc"
   },
   "stable": {
    "version": [
     1,
-    1
+    2
    ],
-   "commit": "71bf9e8464ae240db17204dd2b968260a9c4c305",
-   "sha256": "1y2vdypmr0bbmfm4xh6ss8r6rq41mpxgkrlrcfmxdlal1qzx93vy"
+   "commit": "70650105be1b4c1ade34c0a1c3263d80b2388593",
+   "sha256": "0rzdc2v9gfj3mh2dvpb90ikvyk67cbmd6snadpraawypajgr7vyc"
   }
  },
  {
@@ -63893,11 +64029,11 @@
   "repo": "lassik/emacs-language-id",
   "unstable": {
    "version": [
-    20220702,
-    529
+    20220810,
+    1351
    ],
-   "commit": "1d05bb74075879351a33fedc363a5f375a18b8e5",
-   "sha256": "0msirbjyf5daaycq3zvwsl4gxhk5lw1nxd492wzj4rb1m7dm4wk4"
+   "commit": "ba65c244ac931dbf9e8569f080dedffed88fb029",
+   "sha256": "1lyx8ywra09fw0pmlkzx3hbb7wqhxl2dmzdkj90f7wz2da1q1568"
   },
   "stable": {
    "version": [
@@ -64020,15 +64156,15 @@
   "repo": "Malabarba/latex-extra",
   "unstable": {
    "version": [
-    20170817,
-    147
+    20220817,
+    5
    ],
    "deps": [
     "auctex",
     "cl-lib"
    ],
-   "commit": "82d99b8b0c2db20e5270749582e03bcc2443ffb5",
-   "sha256": "15m7zvdhg5z7d8alrw66p703wdp5r57lxrgq3zz7xc4hscwghlb1"
+   "commit": "a81e7588448f85c5fcc3f3fc71cf957d0928a656",
+   "sha256": "0sajg5vmygnkcnmkrpf8r7c4b8v95hgsv1y6pz868jpznmldnxkb"
   },
   "stable": {
    "version": [
@@ -64889,11 +65025,11 @@
   "repo": "rvirding/lfe",
   "unstable": {
    "version": [
-    20220709,
-    1956
+    20220822,
+    911
    ],
-   "commit": "d10af0a774d6d9c41ea78fe0185fdd0065a05d66",
-   "sha256": "1v9xawdmbbrqcax1n47dgysjr14nv1db63kmrjs8qq0ci9jb66dc"
+   "commit": "f7cfdd30620448df1b058467ac160b34d4b8105b",
+   "sha256": "07xccdww2bsz5jgd19xj7kn9drgqncamvl6px31qw6h2799x81g1"
   },
   "stable": {
    "version": [
@@ -65035,11 +65171,11 @@
   "repo": "andyetitmoves/libmpdee",
   "unstable": {
    "version": [
-    20160117,
-    2301
+    20220821,
+    1554
    ],
-   "commit": "a6ca3b7d6687f3ba60996b9b5044ad1d3b228290",
-   "sha256": "039awlam3nrgkxrarcapfyc2myvc77aw7whrkcsjjybzylpzv0pr"
+   "commit": "cbc92f7245a80803851c36669b5275868d4cdd17",
+   "sha256": "1csmrw0dlmqnghs0cqgw9g88q83x85pk9jj4531bjf9cjg40b22f"
   }
  },
  {
@@ -65139,8 +65275,8 @@
    "deps": [
     "request"
    ],
-   "commit": "8182fa959477388b61c3a5d226e88e63ca2e87d3",
-   "sha256": "1azzb9cyc4k9sj0gab22d5qx2jfbxzzs89185jzhabappyf4zj5z"
+   "commit": "a926f07abc7b4daa22944f0e9ce393fe45094a5f",
+   "sha256": "1x6sb9r3bskjlksxdh65pqrk0saixb8ixjah30iwcyxhliammb9x"
   },
   "stable": {
    "version": [
@@ -65155,6 +65291,21 @@
    "sha256": "1z6qd4bcpwdpvi6w9yrkrnk2ypllhm6k4zjl8v1p8k0j93dbn3ny"
   }
  },
+ {
+  "ename": "ligature",
+  "commit": "cab410fbe3e418503ed9e8262ad5fcf8e3967455",
+  "sha256": "0j0mm7aj194cpwwkjb4gm1raxj24j1dlvfjpaqxr36hzp23jfipw",
+  "fetcher": "github",
+  "repo": "mickeynp/ligature.el",
+  "unstable": {
+   "version": [
+    20220808,
+    1225
+   ],
+   "commit": "5eb950ada991705fdda4456970b0321241ee2bfa",
+   "sha256": "0dv58y4mifx9in3cfwk5d92aggyv5y1kymp94kxz1k8kdki8pa53"
+  }
+ },
  {
   "ename": "light-soap-theme",
   "commit": "053be1123bb934d80b4d6db0e7e39b59771be035",
@@ -65181,8 +65332,8 @@
     20220209,
     755
    ],
-   "commit": "5c772aac623b4216d06de5c73683402fd43f34ed",
-   "sha256": "1ly7p0503ydx364r2pnvwjwn4r86crmr8xmvlmifnwks79pb45hh"
+   "commit": "9642210b1ad3eecf9b273a3a70657841b35681b8",
+   "sha256": "0rj29m3k7s611k90nd4k7im135gcj4q8x5z9kj2063pz742iwi9k"
   },
   "stable": {
    "version": [
@@ -65211,8 +65362,8 @@
     "indicators",
     "ov"
    ],
-   "commit": "1b2dfa899409f4af2896fce6b9acbe98072abd59",
-   "sha256": "1xxmvdgqfj3lv33vn4pw3rdrxjmqypf09hh5w1jr69xbyl2ahzzp"
+   "commit": "3928cf1ba8492b8c0d79340ad7ba5bb5badb5374",
+   "sha256": "08y4l4qh6np8fvpipd2dfr81q0xiz7x3ra67c47ljayhxmz6056j"
   },
   "stable": {
    "version": [
@@ -65472,8 +65623,8 @@
     20220704,
     654
    ],
-   "commit": "2d8df67f62b3aba0ea3c1dcdd41d83e39e3d8f8f",
-   "sha256": "1x8allkw2az7g6nz9fbak917rd0gydhvcaqs66xx61qhz26sfr0z"
+   "commit": "e2d62849a2295dbc9d457cfcfadca3769ee62199",
+   "sha256": "08mvh4magjqqn018p6j5bz3nv0yi2i9a8c5968gw5m8db0hvlhfp"
   },
   "stable": {
    "version": [
@@ -65588,8 +65739,8 @@
   "repo": "abo-abo/lispy",
   "unstable": {
    "version": [
-    20220804,
-    1946
+    20220817,
+    1839
    ],
    "deps": [
     "ace-window",
@@ -65598,8 +65749,8 @@
     "swiper",
     "zoutline"
    ],
-   "commit": "cdb7d32f2195ca2ed8df237aa6826bbd177b2813",
-   "sha256": "000f87v26fdy3ydqiisa53xhrnpf8phkjqxr60wyr8s7r6ng69y9"
+   "commit": "887a5a0a296fb361bdc6bb56974a5ac901c5ad21",
+   "sha256": "180p3930kfmdr5isxi3wsslqjb2i1a2sdjf1a1ing8x9f0iplvg9"
   },
   "stable": {
    "version": [
@@ -65977,14 +66128,11 @@
   "repo": "Atreyagaurav/litex-mode",
   "unstable": {
    "version": [
-    20220415,
-    1704
-   ],
-   "deps": [
-    "cl-lib"
+    20220823,
+    2231
    ],
-   "commit": "5d5750af2990c050c8d36baa4b8e7a45850d5a6a",
-   "sha256": "0kfij90iqslc6lnlpvj0hmfhfrfhp28ljd4zj6gv8wz02aldkjgd"
+   "commit": "c4a1071fcf6d2bec9eb367ede8c33b190e9ff802",
+   "sha256": "0bm3zx2ylrcs8apid2g6a6m5f27ahkvavqbprld5d0mfb1m42lw2"
   },
   "stable": {
    "version": [
@@ -66066,8 +66214,8 @@
     20220518,
     204
    ],
-   "commit": "a700f04e9865cbb6da498681a09d7ea607b3883c",
-   "sha256": "0wmaxghjq6vmky0spfdgynmpkz748j5q9lx9nlqqylp60gw334nc"
+   "commit": "351820438f6f416ac9bc991a4d120cd6a4720158",
+   "sha256": "015f36bnhpkpsc8ig9ap3drwsv6w8vp8byksmjgl82lf396gzjza"
   },
   "stable": {
    "version": [
@@ -66462,8 +66610,8 @@
     "ht",
     "s"
    ],
-   "commit": "c5c2e8c3850417d8c1b0733b77a364002805863c",
-   "sha256": "0ifjv4c13jd2cgq3l3n88bsca2nayk40wm3v08a86ywmr9bpfrfb"
+   "commit": "7c110d94a7d17c55fc1fac489f307f2e6055d82e",
+   "sha256": "0cijmmqx66ar092mqnpmqn804qmnh8bqs7vv4wpg1pk6dq8k9mqp"
   },
   "stable": {
    "version": [
@@ -66697,15 +66845,15 @@
   "repo": "okamsn/loopy",
   "unstable": {
    "version": [
-    20220731,
-    202
+    20220821,
+    1746
    ],
    "deps": [
     "map",
     "seq"
    ],
-   "commit": "10a9be5f0b143dee454bb64d2b5146e4509553d6",
-   "sha256": "0khsnpr1x834zm453ff8ri2i7kyhgxrn782nkzhc4blk6bjljr5p"
+   "commit": "e3835d4013da423cbdabbeac889a9a2a70ef17c7",
+   "sha256": "0ipj3927wdhdl8m7rmwills0337bs6j8wlk2n5ws31sjfhlqpfhw"
   },
   "stable": {
    "version": [
@@ -66736,8 +66884,8 @@
     "dash",
     "loopy"
    ],
-   "commit": "10a9be5f0b143dee454bb64d2b5146e4509553d6",
-   "sha256": "0khsnpr1x834zm453ff8ri2i7kyhgxrn782nkzhc4blk6bjljr5p"
+   "commit": "e3835d4013da423cbdabbeac889a9a2a70ef17c7",
+   "sha256": "0ipj3927wdhdl8m7rmwills0337bs6j8wlk2n5ws31sjfhlqpfhw"
   },
   "stable": {
    "version": [
@@ -66799,14 +66947,14 @@
   "repo": "abo-abo/lpy",
   "unstable": {
    "version": [
-    20201027,
-    1425
+    20220818,
+    1613
    ],
    "deps": [
     "lispy"
    ],
-   "commit": "076ce9acb68f6ac1b39127b634a91ffd865d13d8",
-   "sha256": "10sab50wmr3zn7jgzx93201ymhmacqacn3m2qllsqkfw2gpsi6dn"
+   "commit": "ce78a4613458790cc785c1687af7eed8f0d8d66c",
+   "sha256": "1vxrjy6k030hcbclblgcaaw7h6k17kl3n9zla08527525c0gma01"
   }
  },
  {
@@ -66817,15 +66965,15 @@
   "repo": "LaurenceWarne/lsp-cfn.el",
   "unstable": {
    "version": [
-    20220707,
-    824
+    20220822,
+    1545
    ],
    "deps": [
     "lsp-mode",
     "yaml-mode"
    ],
-   "commit": "8228864e0b16f7107300fb6b8ba595bb84f016fd",
-   "sha256": "1gshnby7682ymqk6n10n6sr42grlbbwny1n887s5w348z6vlxq93"
+   "commit": "55203d41d767c091511599fca236c1f9c39cd58a",
+   "sha256": "0xmv3aqlfp4qk9vmahzmn58m8m0i7929x1mwy2rh33jx08v67xv3"
   }
  },
  {
@@ -66940,8 +67088,8 @@
     "request",
     "s"
    ],
-   "commit": "ece2c7d8c119213d4622deca756f4affedbabc42",
-   "sha256": "1yfvmdcpa9qr2vmh6lkxip5vmxj5z7rb9k4fn1xvbw5hbdljpmgx"
+   "commit": "1fa44a3f9ccffb09021bf05a5e7d905061fe5a95",
+   "sha256": "0rsx9aysb3a2h0yp48ij58dfzh2hb106f9kxmz3124xx6xs5f0mq"
   },
   "stable": {
    "version": [
@@ -67037,8 +67185,8 @@
   "repo": "emacs-lsp/lsp-java",
   "unstable": {
    "version": [
-    20220623,
-    455
+    20220825,
+    450
    ],
    "deps": [
     "dap-mode",
@@ -67050,8 +67198,8 @@
     "request",
     "treemacs"
    ],
-   "commit": "a1aff851bcf4f397f2a968557d213db1fede0c8a",
-   "sha256": "1qbgs2r92fbrhwxdpwzmfmac7vhcfc26i90a23pxk50dbh5byyyb"
+   "commit": "13b92b097f91f9296ca65a1dc3eda992315c67ea",
+   "sha256": "1dzcrlwdsnvm1l0jiwqn2q48nzx792dhrvab5jhfqlva4ivw5h0x"
   },
   "stable": {
    "version": [
@@ -67198,8 +67346,8 @@
    "deps": [
     "lsp-mode"
    ],
-   "commit": "18b0e8608408f9e913d89075e78c2b4e3f69cf1c",
-   "sha256": "1a0vlcnw7dzaz3ypav7ws5nfs8p8rg7rfjm302fbf8sz167rb2xq"
+   "commit": "b673fce2c46d00da216a32a6c04558c3cbb68939",
+   "sha256": "02l5hy10rvqnzjx7hfp5g2cn4cggq10bj31j7q9n66qy76smbi5a"
   },
   "stable": {
    "version": [
@@ -67268,8 +67416,8 @@
   "repo": "emacs-lsp/lsp-mode",
   "unstable": {
    "version": [
-    20220808,
-    1239
+    20220824,
+    721
    ],
    "deps": [
     "dash",
@@ -67279,8 +67427,8 @@
     "markdown-mode",
     "spinner"
    ],
-   "commit": "ece9bcdc01953c794533b734b24931485c0070fb",
-   "sha256": "11xn75rxlgm9xfwbfb9mdk8snh9rnlvyyncvlb54mc3y7xdqhy9q"
+   "commit": "9c47b6d44f6fd78410f13e496d83682dbd52da0e",
+   "sha256": "0gn63a5bmnf8l3ddq7rw2afmy3r7i5z92zy7zfkprq92322ibzks"
   },
   "stable": {
    "version": [
@@ -67594,15 +67742,15 @@
   "repo": "merrickluo/lsp-tailwindcss",
   "unstable": {
    "version": [
-    20220601,
-    1509
+    20220816,
+    1602
    ],
    "deps": [
     "f",
     "lsp-mode"
    ],
-   "commit": "09377d5bbb742f11c458481905ddbb022dd2b0da",
-   "sha256": "090ymnd24cd2665b9kb32yxwvbbrcxc884s68b9g1x59z7wmw42g"
+   "commit": "6cff7196d0742a359a58c21a719a2cd436006e12",
+   "sha256": "0sxs6p4sglk753q6q2ysqbfr7gbybqc5l76y8f4ima6i66sjn4jm"
   },
   "stable": {
    "version": [
@@ -67661,16 +67809,16 @@
   "repo": "emacs-lsp/lsp-ui",
   "unstable": {
    "version": [
-    20220723,
-    1213
+    20220823,
+    1626
    ],
    "deps": [
     "dash",
     "lsp-mode",
     "markdown-mode"
    ],
-   "commit": "8d4fa5a14f5b5c6f57bc69f454eba6861ed2ba9f",
-   "sha256": "1z3gfv6ca1ssyyaggzpaljybzrilh77lzqrixm9napzfv3aa795w"
+   "commit": "d8cce7dc154aa3216c080dd5c6fb827bdba9a312",
+   "sha256": "0b7gfyrrzxr3x6vr7mcl3ha60ssmhk77fc250impxqg62ckr2nbx"
   },
   "stable": {
    "version": [
@@ -68005,14 +68153,14 @@
   "repo": "amake/macports.el",
   "unstable": {
    "version": [
-    20220808,
-    41
+    20220820,
+    1110
    ],
    "deps": [
     "transient"
    ],
-   "commit": "4e5e80721df474d1a4fa8c8ad4123d6435b8b4ac",
-   "sha256": "1wb56g1xd0avby1hqxk7q71fbdnaxqhaq1gmc8zcxlr3adip4lna"
+   "commit": "771f1a71ac9e93b4328089ec133ef2dd0f287b0c",
+   "sha256": "1hzv2i7dn6q1wyal12s72rd74zxfrxs69ic0bhh40a11089zjll3"
   }
  },
  {
@@ -68199,8 +68347,8 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20220806,
-    702
+    20220821,
+    1819
    ],
    "deps": [
     "compat",
@@ -68210,8 +68358,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "8a0cc83eff98489d3685b8585afdcebbb47c1393",
-   "sha256": "0hf3zyxwhknnkgcms5phwf5qrbzjkj5c8kpmynzb9bwr6ba8yf6p"
+   "commit": "712be4632b0ddc7899ca90db8f9be20d90b4326f",
+   "sha256": "08dk0vdvsxc2pvvk5h3xf2pxb572scsjd4mcj19lqhrzkcwnxgsd"
   },
   "stable": {
    "version": [
@@ -68577,8 +68725,8 @@
     "libgit",
     "magit"
    ],
-   "commit": "8a0cc83eff98489d3685b8585afdcebbb47c1393",
-   "sha256": "0hf3zyxwhknnkgcms5phwf5qrbzjkj5c8kpmynzb9bwr6ba8yf6p"
+   "commit": "712be4632b0ddc7899ca90db8f9be20d90b4326f",
+   "sha256": "08dk0vdvsxc2pvvk5h3xf2pxb572scsjd4mcj19lqhrzkcwnxgsd"
   },
   "stable": {
    "version": [
@@ -68628,9 +68776,37 @@
   "ename": "magit-p4",
   "commit": "e6c16a59ca48a0b17cae90354e8929d31a5eef1f",
   "sha256": "1c5qv1f2d8c114a5z21j0nkw285k3gx787l0c3cd9ls7awxfp1is",
-  "error": "Not in archive",
   "fetcher": "github",
-  "repo": "emacsorphanage/magit-p4"
+  "repo": "emacsorphanage/magit-p4",
+  "unstable": {
+   "version": [
+    20220822,
+    2022
+   ],
+   "deps": [
+    "cl-lib",
+    "magit",
+    "magit-popup",
+    "p4"
+   ],
+   "commit": "0fd0f882eb14510714393c15c2ccb8d2c259f01e",
+   "sha256": "0wdclkkqlfswqbsg8ld1gqji1rnxpl8s00ym7imgqdf1is961qj1"
+  },
+  "stable": {
+   "version": [
+    1,
+    2,
+    1
+   ],
+   "deps": [
+    "cl-lib",
+    "magit",
+    "magit-popup",
+    "p4"
+   ],
+   "commit": "0fd0f882eb14510714393c15c2ccb8d2c259f01e",
+   "sha256": "0wdclkkqlfswqbsg8ld1gqji1rnxpl8s00ym7imgqdf1is961qj1"
+  }
  },
  {
   "ename": "magit-patch-changelog",
@@ -68726,15 +68902,15 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20220803,
-    2341
+    20220810,
+    1158
    ],
    "deps": [
     "compat",
     "dash"
    ],
-   "commit": "8a0cc83eff98489d3685b8585afdcebbb47c1393",
-   "sha256": "0hf3zyxwhknnkgcms5phwf5qrbzjkj5c8kpmynzb9bwr6ba8yf6p"
+   "commit": "712be4632b0ddc7899ca90db8f9be20d90b4326f",
+   "sha256": "08dk0vdvsxc2pvvk5h3xf2pxb572scsjd4mcj19lqhrzkcwnxgsd"
   },
   "stable": {
    "version": [
@@ -68753,9 +68929,33 @@
   "ename": "magit-stgit",
   "commit": "72a38bbc5bba53dfb971f17213287caf0d190db0",
   "sha256": "1spli6yq258zwx95y16s27hr7hlc2h0kc9mjnvjjl13y2l6shm0i",
-  "error": "Not in archive",
   "fetcher": "github",
-  "repo": "emacsorphanage/magit-stgit"
+  "repo": "emacsorphanage/magit-stgit",
+  "unstable": {
+   "version": [
+    20220822,
+    2023
+   ],
+   "deps": [
+    "magit",
+    "magit-popup"
+   ],
+   "commit": "cd1e04e63002ea47f7b858dbe475e90150ae6c00",
+   "sha256": "01s16dwmbm3yiibd09i39dqabh1bga1lccyyww689jis5iz1jd09"
+  },
+  "stable": {
+   "version": [
+    2,
+    2,
+    1
+   ],
+   "deps": [
+    "magit",
+    "magit-popup"
+   ],
+   "commit": "cd1e04e63002ea47f7b858dbe475e90150ae6c00",
+   "sha256": "01s16dwmbm3yiibd09i39dqabh1bga1lccyyww689jis5iz1jd09"
+  }
  },
  {
   "ename": "magit-svn",
@@ -68765,15 +68965,15 @@
   "repo": "emacsorphanage/magit-svn",
   "unstable": {
    "version": [
-    20210426,
-    2114
+    20220314,
+    1451
    ],
    "deps": [
     "magit",
     "transient"
    ],
-   "commit": "350493217afdb7637564e089f475909adecd9208",
-   "sha256": "1v1y4fir1plz4kj0cvkcd29wibli4dw7vp4fmbxq4df76d8iy8yd"
+   "commit": "b8277081db90977247ae3900ea6afeb0ca644d36",
+   "sha256": "1ywwylxasgyk6gldypvbn6hlbmkp24rx6kcd0qvxsp39bbd0in50"
   },
   "stable": {
    "version": [
@@ -68827,8 +69027,8 @@
   "repo": "alphapapa/magit-todos",
   "unstable": {
    "version": [
-    20220326,
-    519
+    20220822,
+    2224
    ],
    "deps": [
     "async",
@@ -68840,8 +69040,8 @@
     "s",
     "transient"
    ],
-   "commit": "67fd80c2f10aec4d5b2a24b5d3d53c08cc1f05dc",
-   "sha256": "00hs3a9hpxmwsrd8xxwn9cpxk69x5ghmxq205aqpr7mjigcg7n2d"
+   "commit": "c5030cc27c7c1a48db52b0134bf2648a59a43176",
+   "sha256": "0j32zslcbiaq2a6ppyzdq4x59payya5hzd2kpw3mdj0p479byz19"
   },
   "stable": {
    "version": [
@@ -69335,8 +69535,8 @@
    "deps": [
     "manage-minor-mode"
    ],
-   "commit": "e47d0e1856f0a9eb9935abdaf6e14e67ef2ab4cc",
-   "sha256": "1aqmm5r0wqdfvac3nqwpali2b8lk7vwjs9fww5dhcwmsna8mr9vk"
+   "commit": "dd1c23ecaeaabba8d72f2a0822eefd6a2df9fcb7",
+   "sha256": "0zf0fga88sl34dnzfmdv5161wp8y7avrr4phka984gmjghplmkpc"
   },
   "stable": {
    "version": [
@@ -69881,8 +70081,8 @@
     20220704,
     753
    ],
-   "commit": "14f490b8683bdce53a6272fcc28a9b4137f86a24",
-   "sha256": "0vkf98hbcla6gl4xvy0wln87msjh5wf9dhnyscbqavgwql6m07k9"
+   "commit": "8a54972a893d28ba79dcd832d55c446a8db43d62",
+   "sha256": "14p382gz8fkx8r34v3b1p460i3c2wx79q34l08rjskg5511zgaf5"
   },
   "stable": {
    "version": [
@@ -69962,15 +70162,15 @@
   "url": "https://codeberg.org/martianh/mastodon.el",
   "unstable": {
    "version": [
-    20220808,
-    1410
+    20220820,
+    1427
    ],
    "deps": [
     "request",
     "seq"
    ],
-   "commit": "3ff8f250c3a0e0ab0670cf7af72a2607950e4b5e",
-   "sha256": "1w3mk7y37jw8m69c1vsjx7z0d4qvzsys1022x070dfjxvis1s8r7"
+   "commit": "003fada37fee8e2e0b627f10356fcfd64c86a616",
+   "sha256": "12iw8alzmvm11pbrj353zpm4c7gk9p6vg7nn4k24h7qz32naalbc"
   },
   "stable": {
    "version": [
@@ -70017,16 +70217,16 @@
   "repo": "matsievskiysv/math-preview",
   "unstable": {
    "version": [
-    20220604,
-    1107
+    20220812,
+    430
    ],
    "deps": [
     "dash",
     "json",
     "s"
    ],
-   "commit": "a7254ba89a524f30c1acfdbde07a179271f02658",
-   "sha256": "1d1s1ff49xb5rdmphgx2g5n5mmjrkrdi38wqijlkr6jj15d5lrig"
+   "commit": "226f2be25d74f6f8224eb7aa96dfb1985aeac722",
+   "sha256": "0bl28b7pb80jbjvqjc1ir1had5yr5p4nr09zbj3mdxm6nxwz7p9w"
   },
   "stable": {
    "version": [
@@ -70179,8 +70379,8 @@
     "s",
     "test-simple"
    ],
-   "commit": "1334f44725bd80a265de858d652f3fde4ae401fa",
-   "sha256": "1h1lqrl3p9qgkicds8v44vdry19g53rya56hdj3cz5q8xj1nisn1"
+   "commit": "1913ee496bb09430e85f76dfadf8ba4d4f95420f",
+   "sha256": "1milqql0p9gp4dn9phn4fw1izf37wizpirvmzh5s71rwzrr6a9ix"
   },
   "stable": {
    "version": [
@@ -70623,8 +70823,8 @@
     20220630,
     1249
    ],
-   "commit": "be753d9412387aedcf32aba88a1be9bcd33d97ba",
-   "sha256": "1cpa9x45w54l4mqqmc8z3s5gscggw37gb6z9i7wwss86fj1wgclh"
+   "commit": "60518062c77e1d27a7d135a24a7c31bbf27290ba",
+   "sha256": "0sqmp7gsjdlh8jdi8sp17smx3da9pl6r45888r6j2g8ivh3x0zbh"
   },
   "stable": {
    "version": [
@@ -70652,8 +70852,8 @@
     "auto-complete",
     "merlin"
    ],
-   "commit": "be753d9412387aedcf32aba88a1be9bcd33d97ba",
-   "sha256": "1cpa9x45w54l4mqqmc8z3s5gscggw37gb6z9i7wwss86fj1wgclh"
+   "commit": "60518062c77e1d27a7d135a24a7c31bbf27290ba",
+   "sha256": "0sqmp7gsjdlh8jdi8sp17smx3da9pl6r45888r6j2g8ivh3x0zbh"
   },
   "stable": {
    "version": [
@@ -70685,8 +70885,8 @@
     "company",
     "merlin"
    ],
-   "commit": "be753d9412387aedcf32aba88a1be9bcd33d97ba",
-   "sha256": "1cpa9x45w54l4mqqmc8z3s5gscggw37gb6z9i7wwss86fj1wgclh"
+   "commit": "60518062c77e1d27a7d135a24a7c31bbf27290ba",
+   "sha256": "0sqmp7gsjdlh8jdi8sp17smx3da9pl6r45888r6j2g8ivh3x0zbh"
   },
   "stable": {
    "version": [
@@ -70747,8 +70947,8 @@
     "iedit",
     "merlin"
    ],
-   "commit": "be753d9412387aedcf32aba88a1be9bcd33d97ba",
-   "sha256": "1cpa9x45w54l4mqqmc8z3s5gscggw37gb6z9i7wwss86fj1wgclh"
+   "commit": "60518062c77e1d27a7d135a24a7c31bbf27290ba",
+   "sha256": "0sqmp7gsjdlh8jdi8sp17smx3da9pl6r45888r6j2g8ivh3x0zbh"
   },
   "stable": {
    "version": [
@@ -70981,20 +71181,21 @@
   "repo": "org2blog/org2blog",
   "unstable": {
    "version": [
-    20210422,
-    326
+    20220824,
+    148
    ],
-   "commit": "68695ed0e012379556d57f9564ac5ad8cd68fbb8",
-   "sha256": "1qk9kshi4hyy0fni3gb383m0yvj4fmgidiab6vhnms5zgghj4kl7"
+   "commit": "b641fbcf33ac2b8a0de7b80536b42ce035428625",
+   "sha256": "0wy98gfj7vfmw8rj2zal1jrywsi7p8k4jr5m9rnwhj8v8ld1cw7d"
   },
   "stable": {
    "version": [
     1,
     1,
-    11
+    12,
+    1
    ],
-   "commit": "c1b386f3522054f063f4ac60730397ed1f724478",
-   "sha256": "0d0s9hxjvv39n1rik894yh7d20aw120r6cadyp4hqw4n24j8cs5q"
+   "commit": "b641fbcf33ac2b8a0de7b80536b42ce035428625",
+   "sha256": "0wy98gfj7vfmw8rj2zal1jrywsi7p8k4jr5m9rnwhj8v8ld1cw7d"
   }
  },
  {
@@ -71076,8 +71277,8 @@
   "repo": "danielsz/meyvn-el",
   "unstable": {
    "version": [
-    20220723,
-    1800
+    20220821,
+    2242
    ],
    "deps": [
     "cider",
@@ -71087,8 +71288,8 @@
     "projectile",
     "s"
    ],
-   "commit": "20878c2c059d1302b169f6c0252641a176a3f327",
-   "sha256": "1lhds8k74rcqqd71j02y4n2ci3sh4xyc6d0475qj8sam3j6f329w"
+   "commit": "43b2061f907dda533abd3136dccdb1ce467ec6c0",
+   "sha256": "0jrqxk0sf6360sm7b78cbmdkhi4ihgdjsyxgw5qn8xl81n41xas1"
   },
   "stable": {
    "version": [
@@ -71110,8 +71311,8 @@
     20220806,
     306
    ],
-   "commit": "3cea4223657cdbb32fcb0afc54bb736388dfbd5e",
-   "sha256": "018spmlvb30x8qxvsr8avbngvcn0qcvzyh5520jwrm0q0yhnvb4x"
+   "commit": "d547c39a164a7de0c7d2dee800f565313a6c53a6",
+   "sha256": "0ydbdxj9y528f95xi97ji1d0pi67s90gk2b56z8s0dy2gw4zklcw"
   },
   "stable": {
    "version": [
@@ -71281,11 +71482,11 @@
   "repo": "erikbackman/mindre-theme",
   "unstable": {
    "version": [
-    20220725,
-    1404
+    20220819,
+    1
    ],
-   "commit": "b8a2942524c75aa94505ee05c82ecfb803f04f7f",
-   "sha256": "0svnmxmr1wip6f6aq6j8mg4w155znmkm8mmk70k4kl92dc9l2f6i"
+   "commit": "9fd58e5d60d786451bf2d2836947d0c7ab25c896",
+   "sha256": "10dvknibjk79as96j8ghxv4zy4s44p9v4v4465912wlzari29zs8"
   }
  },
  {
@@ -72189,26 +72390,26 @@
  },
  {
   "ename": "modus-themes",
-  "commit": "efe3a60d8d9f467713e928b3890233c1224c3128",
-  "sha256": "1j4vp4j6z916mh0b2g5rzii0h9xnl1ambiaqvl5i8jycmwd38gg0",
+  "commit": "746947a065c8fd26bfb540c96d869d05a0bd9b53",
+  "sha256": "09mbsb1l80mzkyk16ixx3dn3zdwz4lyw8n1pcphiiv0b7d6q0l25",
   "fetcher": "git",
   "url": "https://git.sr.ht/~protesilaos/modus-themes",
   "unstable": {
    "version": [
-    20220809,
-    1644
+    20220823,
+    1919
    ],
-   "commit": "2b0c31b94ddb82307181dcf0078cee2f3c187aec",
-   "sha256": "14lm9vn2w3nm5iszi2ghsdzw6krf3lp28l91hn2xhijv8364v3pd"
+   "commit": "777089c0ffaabadc10cefead3737fabe24b9004c",
+   "sha256": "16n87jns4i72369zm5xsa7skqcrq6bf5w1bxwn7q5w4h1694ry2g"
   },
   "stable": {
    "version": [
     2,
-    5,
+    6,
     0
    ],
-   "commit": "64f9378a5114399f3a47c9d23136af677c25e513",
-   "sha256": "0ng85240zabw87ac53xnrlrafp10ns5wn6dgv9d1jxvnq40p7zqz"
+   "commit": "976f52b34a23b9d42cbc94f2a31636af5771a5d6",
+   "sha256": "1zl1gd3jlkanjmlsxmwhqaiwyblp6kzznfjnw9cq8ah2390y9n1c"
   }
  },
  {
@@ -72851,8 +73052,8 @@
     20210306,
     1053
    ],
-   "commit": "d1f5657f9b43fdf06852424cfb4f1a6fe2bc5171",
-   "sha256": "0hwdas1njbf8iy5shhr4ijblq2ksznby83mz8q793qrbfxi1d2dy"
+   "commit": "72f91f31936afa9b8f0bece819bb767915a7f14d",
+   "sha256": "044zpskdi84c6i0spn5502svpgvlhabiadmc6l57144m7k383djh"
   },
   "stable": {
    "version": [
@@ -73712,14 +73913,14 @@
   "repo": "magnars/multiple-cursors.el",
   "unstable": {
    "version": [
-    20220613,
-    2122
+    20220821,
+    932
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "225fc0e889e094bfd2913cfd448084cb49211ac6",
-   "sha256": "0j0958ziik1wpdxb4clyxcl1fzs6ar51vlk8rrqdzwb8if8h9z21"
+   "commit": "1e4842d1297241a5277bfd5c7bfab9e8711da60a",
+   "sha256": "0qrkgbihbax422x0y0hhdx9aflplp4cbc089ry3dbzyl09s7mwfl"
   },
   "stable": {
    "version": [
@@ -73924,15 +74125,15 @@
   "repo": "agzam/mw-thesaurus.el",
   "unstable": {
    "version": [
-    20220629,
-    2024
+    20220822,
+    2112
    ],
    "deps": [
     "dash",
     "request"
    ],
-   "commit": "39d27eb4511588160b72078b67e11ce645dc76ee",
-   "sha256": "0nrql6vlbibymrq12pcwa65qqqw922lqf71xh228wcgnj94mhxhl"
+   "commit": "bae48760b09f750359ef702875fdde783be2ce4d",
+   "sha256": "1adi97y6qx5shn3mfx0f420ad051wx641f3y78s4sr2qgd2y0787"
   }
  },
  {
@@ -74192,11 +74393,11 @@
   "repo": "kenranunderscore/emacs-naga-theme",
   "unstable": {
    "version": [
-    20220724,
-    2023
+    20220824,
+    2032
    ],
-   "commit": "c5ef0baf1d2e95bc613e99700c38a1227cabe187",
-   "sha256": "133d871a1rrapnkjv5nhll1gc14ih3n045v5brmmr642w97ri9dh"
+   "commit": "5f22695256f909667ee416d5f26abc1bc809daf9",
+   "sha256": "13g3r32xxcskcdbxjpmj5q8dks4pzil53q9hvg3j0h4622519y5c"
   }
  },
  {
@@ -74778,8 +74979,8 @@
     20220514,
     2039
    ],
-   "commit": "77f33fc765decce01d5ad7905e908ccbf2233307",
-   "sha256": "1cz04p6lh4wrr8b8f09qfp98mghvzw9bbabd73xqhiyzx969948c"
+   "commit": "2e08696672f64fcacfa148c45f255c8c1bd441f8",
+   "sha256": "1ca5nw713n38cv550d706d70rphzvxnvgf9wrf16xyadqd766lfd"
   },
   "stable": {
    "version": [
@@ -75317,8 +75518,8 @@
     20181024,
     1439
    ],
-   "commit": "d4017a2b1ea642f12dabe05ec99b2a16c93e99aa",
-   "sha256": "1clg0v1kl6aspwssw90qdrzdvd3dw9d86ffh6wydl45v6mylq0d1"
+   "commit": "b5f521a16173f51995523da436d1fe5bbd4dbd46",
+   "sha256": "17f0jqiaqwaj794z8svz2k4r4q0cwhygkxj9qj48whkjlgzi1wkg"
   },
   "stable": {
    "version": [
@@ -75478,11 +75679,11 @@
   "repo": "jwiegley/nix-update-el",
   "unstable": {
    "version": [
-    20220809,
-    412
+    20220816,
+    2212
    ],
-   "commit": "1dd1434a2fcc054ad0046cca0563a292e890d59b",
-   "sha256": "10h6q8j6p9pvhja6ldpbh1s57lq0wpzy11wcbqknsyv0wpbrcpwk"
+   "commit": "aab70a38165575a9cb41726f1cc67df60fbf2832",
+   "sha256": "01cc86wvlwl5sy758vcjhwwh1has4ng6sqyrsd5y610qahs8cbib"
   }
  },
  {
@@ -75758,16 +75959,16 @@
   "repo": "thomp/noaa",
   "unstable": {
    "version": [
-    20220803,
-    1427
+    20220812,
+    1535
    ],
    "deps": [
     "kv",
     "request",
     "s"
    ],
-   "commit": "beacb05f7298228dce4d494fb41c73d26991e15c",
-   "sha256": "1ak7c2qy80idk1izs3xjw7nlsd9hjvig5qxqf1bwmiqrrdbcqsgs"
+   "commit": "c691e770da0f1ed5b83c656087dfbc2ff231bef7",
+   "sha256": "01whmrfikxmxz2dmg1hy7myp68cvnblvb9blvk872k30y8yv074n"
   }
  },
  {
@@ -75989,8 +76190,8 @@
   "repo": "p3r7/norns.el",
   "unstable": {
    "version": [
-    20220707,
-    1006
+    20220821,
+    1614
    ],
    "deps": [
     "dash",
@@ -75999,8 +76200,8 @@
     "s",
     "websocket"
    ],
-   "commit": "fea64be77d413ef3d8442a9699b3bfc53859ae80",
-   "sha256": "0wllc4qmfc7jc2jlri7bwbkpm5745g8fzpjp6k9pawja5yl0rw7y"
+   "commit": "022b433334cd1db4f83e77f055cd89e9f857076d",
+   "sha256": "0bbzna234f5ldmjn9nfh1msxi8m8fs31zl8fswsk20cdgd58mba2"
   }
  },
  {
@@ -76056,19 +76257,19 @@
   "url": "https://git.notmuchmail.org/git/notmuch",
   "unstable": {
    "version": [
-    20220807,
-    1005
+    20220811,
+    1025
    ],
-   "commit": "6d6d2a5fe7a04cc8de43d6b27844c50f02d749ed",
-   "sha256": "0rv19isfggcxzwd7d071i1rh4mix4hf7bnj21w20c6kvryfpfr2b"
+   "commit": "76c3147613d0cb624573a5ba1ac7d0a5f81113bc",
+   "sha256": "029rw79niz8r50h1nfv9v5j7ckvkp0i99nwac23v9cfdwkb439n4"
   },
   "stable": {
    "version": [
     0,
-    36
+    37
    ],
-   "commit": "a9b5f8959a20bbce774dec8a65a8b207555e52bd",
-   "sha256": "0dxvavdn97gicsjdfbrfbx1qz140ri3qdyfyxs5xxmmmc3c6gxjd"
+   "commit": "c864b59942d510a4f6a1a46db1b8e13b7f40f7ee",
+   "sha256": "1ql0rm8krsrg4lrcs164j338kr357051arwn9y3rw5bmv6jvxkq4"
   }
  },
  {
@@ -77685,14 +77886,14 @@
   "repo": "alf/ob-restclient.el",
   "unstable": {
    "version": [
-    20220618,
-    2139
+    20220819,
+    2228
    ],
    "deps": [
     "restclient"
    ],
-   "commit": "3ac834b02b8276aae1b760312612c3b940598f90",
-   "sha256": "10x1ll090ihgjgzr76194mfc1z7yh3sr19dh0h561910gy97w2wk"
+   "commit": "1b021ce1c67c97fa1aa4d2c0816edb7add129e48",
+   "sha256": "1bcjj01q5n9w2cch6brbz8pzwnwsmdlgaa4sf5s97b9frmqb2ffg"
   }
  },
  {
@@ -77721,11 +77922,11 @@
   "repo": "micanzhang/ob-rust",
   "unstable": {
    "version": [
-    20210204,
-    244
+    20220824,
+    1923
    ],
-   "commit": "30fe7e7181f44443d02e905dda77f83ec4944e76",
-   "sha256": "103j84iblzw87p12w1vjinfsq6zif47lvmjzs0456d8kwli0hpkp"
+   "commit": "be059d231fafeb24a658db212a55ccdc55c0c500",
+   "sha256": "0r6ckhnyr824s4isz8z6hbd7ix9fyg9pha115km9pvafhcw05xdn"
   }
  },
  {
@@ -77938,8 +78139,8 @@
     "org",
     "swift-mode"
    ],
-   "commit": "31cfe991eb171bb0d2f53cf621be1b9d91573ac3",
-   "sha256": "1l2n4ijf3sfgj05xzvnb1cd9k24ynh2cg36yj386bq7kadamympc"
+   "commit": "0a568c309eb2601b6e832e6c1661fdc908d761ca",
+   "sha256": "1pdppwfg1j07pisxakphyj9zys4b2dz61wy435386h53cil9408b"
   }
  },
  {
@@ -78160,36 +78361,35 @@
   "repo": "licht1stein/obsidian.el",
   "unstable": {
    "version": [
-    20220808,
-    2351
+    20220824,
+    1728
    ],
    "deps": [
-    "company",
     "dash",
     "elgrep",
     "markdown-mode",
-    "org",
-    "s"
+    "s",
+    "yaml"
    ],
-   "commit": "49b4712b407a3542bbba50d3f74e1bb45025e255",
-   "sha256": "1x9y6mq72f3p53fcp6p2jv48xjph1i704d7q46gn1hvxbpryvhzz"
+   "commit": "324d614d36c2dc9dd5326952b7c44d40453b2b9d",
+   "sha256": "0lv7j3l8fkfpvpm7367cildjvs1khkw05918hrz5ssyljsvp49pq"
   },
   "stable": {
    "version": [
     1,
     1,
-    0
+    2
    ],
    "deps": [
-    "company",
     "dash",
     "elgrep",
     "markdown-mode",
     "org",
-    "s"
+    "s",
+    "yaml"
    ],
-   "commit": "ef5f4174acdc8c6ef38707103f2a05223ad4481b",
-   "sha256": "1l88ixp3nyi7j4302pdkgi02vmyqm7amk46cz5pkwh8lf74pk9jc"
+   "commit": "0952bcbac335a8eebe6f7d40458eb3342474ab42",
+   "sha256": "0x7z9jvz1fa0b8wjsaxmcb8snf4l1s1z4va80ivn4wck0an4f9c9"
   }
  },
  {
@@ -78218,8 +78418,8 @@
     20220707,
     751
    ],
-   "commit": "9cbd8150c28f70ba6315c347a833a4ac8c85c481",
-   "sha256": "071fsdl67c0wis521i2w7mw85ijavxc7c458minanwqamabjvsck"
+   "commit": "aabb34f3eced86d1b834b6bbcbb258816f540508",
+   "sha256": "00ryzyq4w140nsjm784f6r3raab3rz5ip8cb9hsx0azxihqp72yy"
   },
   "stable": {
    "version": [
@@ -78773,8 +78973,8 @@
  },
  {
   "ename": "omnisharp",
-  "commit": "e327c483be04de32638b420c5b4e043d12a2cd01",
-  "sha256": "0gh0wwdpdx2cjf95pcagj52inf7mrmiq7x8p0x5c7lvl4pfzhh87",
+  "commit": "746947a065c8fd26bfb540c96d869d05a0bd9b53",
+  "sha256": "1h6va10yyz21vp3h6z1g49gxd7s9h70pi6cmq93zycc6h8gnj0g4",
   "fetcher": "github",
   "repo": "OmniSharp/omnisharp-emacs",
   "unstable": {
@@ -79134,6 +79334,36 @@
    "sha256": "12q09kdcgv6hl1hmgarl73j4g9gi4h7sj865655mdja0ns9n1pdb"
   }
  },
+ {
+  "ename": "orangey-bits-theme",
+  "commit": "b32596675ebc0c403abdad2cda8b1eba7d548765",
+  "sha256": "17rcbjxd5v8qkzzmh6nskxzs4n9d9jnd93dnr8z7n7xyawjzkvlw",
+  "fetcher": "github",
+  "repo": "emacsfodder/emacs-theme-orangey-bits",
+  "unstable": {
+   "version": [
+    20220822,
+    324
+   ],
+   "deps": [
+    "autothemer"
+   ],
+   "commit": "b3b8844c41792e08b65342f9479e1738d4e329c2",
+   "sha256": "0wx8cdvdqsx2z41x515drywgh78xlbrdqap2pz8jv56nq3mj63s1"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    2
+   ],
+   "deps": [
+    "autothemer"
+   ],
+   "commit": "533856d399cb4098300bcaf4a2d20920395746f8",
+   "sha256": "0a7xs9rwj2n44zny3fw9h65lz721bql4jdzanj9z7fx544r54x46"
+  }
+ },
  {
   "ename": "orca",
   "commit": "f4d9cf89c58a9b36b7c2a42de2aecb3b60001908",
@@ -79322,30 +79552,30 @@
   "repo": "eyeinsky/org-anki",
   "unstable": {
    "version": [
-    20220712,
-    1916
+    20220817,
+    655
    ],
    "deps": [
     "dash",
     "promise",
     "request"
    ],
-   "commit": "4c3b27efe8eed9a9c8b5636fb15b86975ef7e00e",
-   "sha256": "19vig86ivx4gycfa54yi8k66zkp45sp8b082673xkmhrvvnnjm0a"
+   "commit": "4ed63cbebb35d7427d92652df209b0450655e5ac",
+   "sha256": "0zsrvkp4cp65yzqhhx5bzj6bskrjwzvgnsf9nxpf0m0wdcpqxvv6"
   },
   "stable": {
    "version": [
     1,
     0,
-    4
+    5
    ],
    "deps": [
     "dash",
     "promise",
     "request"
    ],
-   "commit": "4c3b27efe8eed9a9c8b5636fb15b86975ef7e00e",
-   "sha256": "19vig86ivx4gycfa54yi8k66zkp45sp8b082673xkmhrvvnnjm0a"
+   "commit": "4ed63cbebb35d7427d92652df209b0450655e5ac",
+   "sha256": "0zsrvkp4cp65yzqhhx5bzj6bskrjwzvgnsf9nxpf0m0wdcpqxvv6"
   }
  },
  {
@@ -79386,11 +79616,11 @@
   "repo": "bkaestner/org-arbeitszeit",
   "unstable": {
    "version": [
-    20220328,
-    1951
+    20220816,
+    1447
    ],
-   "commit": "60e6adfe457bcc4ee47e3e5805b6b40544f98ee0",
-   "sha256": "0m93d60bybw2sjw75h65y76r9aspdfpv846pwm6xvjph9v614dgy"
+   "commit": "b22ae3292b24772aa37dd5a54cd551f7312b6213",
+   "sha256": "0ns1s0n0nckwkr6akrk2sdwwc0xj636qry1jvvys3rp2irjh6g0s"
   }
  },
  {
@@ -79439,26 +79669,26 @@
   "repo": "yilkalargaw/org-auto-tangle",
   "unstable": {
    "version": [
-    20220809,
-    1711
+    20220812,
+    2327
    ],
    "deps": [
     "async"
    ],
-   "commit": "69c4aa39f33c157f124db81050928838aee54704",
-   "sha256": "04i7clcsalq56raw356cn5fis5ghc3dlcrmvs375pd6gwv85rlks"
+   "commit": "2494a6f78c9db5311123abc7cad119851a29a55c",
+   "sha256": "1kn1jsbv97ps280lcdx19d6hs7pvz7q9ng67xlb1kwjb680pa7rl"
   },
   "stable": {
    "version": [
     0,
-    5,
-    1
+    6,
+    0
    ],
    "deps": [
     "async"
    ],
-   "commit": "bce665c79fc29f1e80f1eae7db7e91c56b0788fc",
-   "sha256": "0gj3sqzg5zzqb84vbf08wyqkynyz0zzs4hy5q83zgz02mwwjbv01"
+   "commit": "2494a6f78c9db5311123abc7cad119851a29a55c",
+   "sha256": "1kn1jsbv97ps280lcdx19d6hs7pvz7q9ng67xlb1kwjb680pa7rl"
   }
  },
  {
@@ -79486,8 +79716,8 @@
  },
  {
   "ename": "org-babel-eval-in-repl",
-  "commit": "855ea20024b606314f8590129259747cac0bcc97",
-  "sha256": "0brqp0w9s28ibws4idlm1rw09lsfa98l5wbpwm64rvlixhs6zlnx",
+  "commit": "746947a065c8fd26bfb540c96d869d05a0bd9b53",
+  "sha256": "00glg9sscvzkfyp0gf989yqwqz67y607n545x4rchz2bnqw8w2wa",
   "fetcher": "github",
   "repo": "diadochos/org-babel-eval-in-repl",
   "unstable": {
@@ -80772,8 +81002,8 @@
     "dash",
     "request"
    ],
-   "commit": "93629335727d855e8795470e78282c9dc532c839",
-   "sha256": "050sf6i8y28hl0d90y0hr4p5gzmsf3v728ghrj7y0hfvq0r3bhwj"
+   "commit": "f6e9b905ff3c6212aca8182764e1371fb71c309f",
+   "sha256": "17kasngsy8pyxlwy264bs62hix0npjb49klrfmfkax7mxlkzx152"
   },
   "stable": {
    "version": [
@@ -80843,16 +81073,16 @@
   "repo": "SqrtMinusOne/org-journal-tags",
   "unstable": {
    "version": [
-    20220805,
-    1001
+    20220815,
+    1604
    ],
    "deps": [
     "magit-section",
     "org-journal",
     "transient"
    ],
-   "commit": "66b4dcd6084242008a430aedb27e5834671b5f99",
-   "sha256": "1l352pqpmhld74qgkzq9i6inkppgiy145cmr0zyjk0803gry0g67"
+   "commit": "c7db858aef69501b2878a7c2aed4ad0447842b4e",
+   "sha256": "142wrq9k494aks4lxbq80pkm39nqkbdpfw69mlh33skmwvsfzzsf"
   },
   "stable": {
    "version": [
@@ -80951,14 +81181,14 @@
   "url": "https://repo.or.cz/org-link-beautify.git",
   "unstable": {
    "version": [
-    20220701,
-    359
+    20220822,
+    1337
    ],
    "deps": [
     "all-the-icons"
    ],
-   "commit": "ee06be6d82d36330cf0f96544e7cfcfdc1b7bb02",
-   "sha256": "1dnlnk1gin48bc36798y9swj0q96gnsyrdf6sjq7asfm821zv68k"
+   "commit": "5309895a7616e04a55a9dd397100adfe35fcec60",
+   "sha256": "0fzd65p38s1xr3xcji2gficl1lxrb1ip9hnd7hlrab955www2ip7"
   }
  },
  {
@@ -81198,11 +81428,11 @@
   "repo": "minad/org-modern",
   "unstable": {
    "version": [
-    20220730,
-    827
+    20220821,
+    1927
    ],
-   "commit": "c82b50a61d04571e11c242fb91944753d8bf945c",
-   "sha256": "0x6i69balwp5gzalgfcnb0m6gz78ca6vdj7qlx354awnxsd70nhz"
+   "commit": "23347906b826656c5054b8e35714a1c3d74bdcc4",
+   "sha256": "1mqzyrs400yfpss1mrfw4yn9fp1rskklzd7wlcg533l1cvggsp25"
   },
   "stable": {
    "version": [
@@ -81832,8 +82062,8 @@
   "repo": "alphapapa/org-ql",
   "unstable": {
    "version": [
-    20220718,
-    1844
+    20220819,
+    838
    ],
    "deps": [
     "dash",
@@ -81847,8 +82077,8 @@
     "transient",
     "ts"
    ],
-   "commit": "06f1e1be6ff5ef7e2c8c05dc1954bcedcbb6eb0b",
-   "sha256": "0qn3ww9hp08xbmjicd451zcqm3za84wvizjwlzmxi6hqsaxmzpfm"
+   "commit": "d7ada532c7d06e91d6e07800ca22d5fbdb970e3e",
+   "sha256": "0nj1dvg30wj84ayqkjifxi1h0g1kjkm6nhhq59w13pkl2q0w5ygw"
   },
   "stable": {
    "version": [
@@ -82124,8 +82354,8 @@
   "repo": "jkitchin/org-ref",
   "unstable": {
    "version": [
-    20220808,
-    1445
+    20220818,
+    1215
    ],
    "deps": [
     "avy",
@@ -82140,8 +82370,8 @@
     "parsebib",
     "s"
    ],
-   "commit": "4c9128f8cff3f5393efecf9c7547c630331a0299",
-   "sha256": "10kmkwyrfklzllgq5a5j5531whsjlq2mba2mh1cd14fvha5dwvd9"
+   "commit": "a65e3020759ca695c843965295f43d5f3e4fe6c3",
+   "sha256": "14aakjacj296rd2cqm4v2vgwykaaxwr0zgh33y20rygrjx10q18z"
   },
   "stable": {
    "version": [
@@ -82217,28 +82447,28 @@
   "repo": "akirak/org-reverse-datetree",
   "unstable": {
    "version": [
-    20220731,
-    1246
+    20220824,
+    1824
    ],
    "deps": [
     "dash",
     "org"
    ],
-   "commit": "e53d0fde875d137eeb03eddd6b50d3c827f9947f",
-   "sha256": "1syksy6c914d1z57zjiyqfmfpi6lpw2nfyw321mc4fr3m2l8wzzv"
+   "commit": "5794fd8d1aa7bf89abb37f79574118951ad036a6",
+   "sha256": "1p29f9svvzlf2l8pr23azdgrqg4ab8b2jlhx4gz0z0xxmf8yd6iy"
   },
   "stable": {
    "version": [
     0,
     3,
-    13
+    14
    ],
    "deps": [
     "dash",
     "org"
    ],
-   "commit": "e53d0fde875d137eeb03eddd6b50d3c827f9947f",
-   "sha256": "1syksy6c914d1z57zjiyqfmfpi6lpw2nfyw321mc4fr3m2l8wzzv"
+   "commit": "311a8bff2fa0a6ccf83311c648d2cd045d765bc6",
+   "sha256": "1427w3bv5rsaq07877lb3w9v5b0il6hgzdg52yf9kx22z5f7qgqr"
   }
  },
  {
@@ -82384,8 +82614,8 @@
     "simple-httpd",
     "websocket"
    ],
-   "commit": "c75fc7506ee7f03840a9a93ed9336d7ed24551aa",
-   "sha256": "0mkcd2622np8s5qz2zvx7lch6dc586xqmn6914gi4ym7nvklf3zy"
+   "commit": "16a8da9e5107833032893bc4c0680b368ac423ac",
+   "sha256": "0l5cbd0al5idc9pckl4885vp3449awvz5sgz0r998say5xxsajii"
   }
  },
  {
@@ -82756,8 +82986,8 @@
   "repo": "alphapapa/org-super-agenda",
   "unstable": {
    "version": [
-    20210928,
-    916
+    20220817,
+    2351
    ],
    "deps": [
     "dash",
@@ -82766,8 +82996,8 @@
     "s",
     "ts"
    ],
-   "commit": "3108bc3f725818f0e868520d2c243abe9acbef4e",
-   "sha256": "172kjz03byizc972h8qh5hp5lrjqxp8x7cpcqykzj5j4db670ym1"
+   "commit": "fcc860190682274989fef15385c37c02895078df",
+   "sha256": "1yk2rw6k7cb34j2n0wc0jkdsx8y1aacp865dmjja3jk8n7ab2rrz"
   },
   "stable": {
    "version": [
@@ -82943,15 +83173,15 @@
   "url": "https://repo.or.cz/org-tag-beautify.git",
   "unstable": {
    "version": [
-    20220723,
-    758
+    20220820,
+    102
    ],
    "deps": [
     "all-the-icons",
     "org-pretty-tags"
    ],
-   "commit": "b9c6ffcc206ffaeafbe6e3ef9561ce6a8e0f30ad",
-   "sha256": "1apxxhjmz04myl99fm88la941n69a5sw6pkcxaz7svga1cnpdj9l"
+   "commit": "28eceb17131a4a5de79ce06f867bce49d1a04b78",
+   "sha256": "0smsww8k9vpz0i0sxlw1ys49zrdgl88yxz4iw832p3c6k0hpp0sd"
   }
  },
  {
@@ -83543,14 +83773,14 @@
   "repo": "ymherklotz/emacs-zettelkasten",
   "unstable": {
    "version": [
-    20220727,
-    859
+    20220819,
+    2335
    ],
    "deps": [
     "org"
    ],
-   "commit": "edba7bcfdc054ad0ff1952bb525f5709a687db25",
-   "sha256": "06rb7frgw1vja7azsd9cxzkbvlr7xpzapgqypsc777szncz06xhi"
+   "commit": "505fd41dea012e743962c3a376c1e63e7a1e127e",
+   "sha256": "13pf2ygyizqk3axfl7s246an9w1ih38jq1knzy5f4qn2pf5k2zjs"
   },
   "stable": {
    "version": [
@@ -83573,8 +83803,8 @@
   "repo": "org2blog/org2blog",
   "unstable": {
    "version": [
-    20210929,
-    17
+    20220824,
+    148
    ],
    "deps": [
     "htmlize",
@@ -83582,14 +83812,15 @@
     "metaweblog",
     "xml-rpc"
    ],
-   "commit": "68695ed0e012379556d57f9564ac5ad8cd68fbb8",
-   "sha256": "1qk9kshi4hyy0fni3gb383m0yvj4fmgidiab6vhnms5zgghj4kl7"
+   "commit": "b641fbcf33ac2b8a0de7b80536b42ce035428625",
+   "sha256": "0wy98gfj7vfmw8rj2zal1jrywsi7p8k4jr5m9rnwhj8v8ld1cw7d"
   },
   "stable": {
    "version": [
     1,
     1,
-    11
+    12,
+    1
    ],
    "deps": [
     "htmlize",
@@ -83597,8 +83828,8 @@
     "metaweblog",
     "xml-rpc"
    ],
-   "commit": "c1b386f3522054f063f4ac60730397ed1f724478",
-   "sha256": "0d0s9hxjvv39n1rik894yh7d20aw120r6cadyp4hqw4n24j8cs5q"
+   "commit": "b641fbcf33ac2b8a0de7b80536b42ce035428625",
+   "sha256": "0wy98gfj7vfmw8rj2zal1jrywsi7p8k4jr5m9rnwhj8v8ld1cw7d"
   }
  },
  {
@@ -83763,8 +83994,8 @@
     "ht",
     "s"
    ],
-   "commit": "1f422f6f3fa569a6c238ac34aec0320934f06208",
-   "sha256": "06d71kkn5kasfg9x977vdcd6pbnj44jzalp9igwm6qh5k7krklr3"
+   "commit": "9a35d8d3d660ac9d4f0a8d15b78cca4d7ed35f74",
+   "sha256": "0wpxygjwa0m981lm3rjyxp5hlv7fn9zfwg1jx3mjnnzrmw6v6q6y"
   },
   "stable": {
    "version": [
@@ -83967,8 +84198,8 @@
     20220715,
     16
    ],
-   "commit": "9fba876c51d070832e15c888bf81609c4145f233",
-   "sha256": "0pck6pgyr55xf8g0kwrshal7jm64nxclhdm9ys8wx6vi7mvdqnb7"
+   "commit": "f72980693976648cfdaef32b51b78f1209683d0e",
+   "sha256": "1ffc6ikf15267q904ds8qf209xpgz61lx3665n3v7pfk64c5s0q0"
   },
   "stable": {
    "version": [
@@ -84439,6 +84670,26 @@
    "sha256": "1pry1xw2p01b18ks5n0xs895qqqci7v2nrwjiil2vr3m1ys92ymc"
   }
  },
+ {
+  "ename": "ouroboros",
+  "commit": "b505d4228b84bf8656dd9b20e0783be8924cbc12",
+  "sha256": "19lzv8gmy1s88vr4cg3hlk6pd3p2ap1qw3kw9vpm20vi0imyamdy",
+  "fetcher": "github",
+  "repo": "Titan-C/cardano.el",
+  "unstable": {
+   "version": [
+    20220810,
+    1617
+   ],
+   "deps": [
+    "bech32",
+    "cbor",
+    "dash"
+   ],
+   "commit": "5e1bf8b8ffa4c75bece7a93feab9858f0e7d676e",
+   "sha256": "0n2zf8pqaylrjy9w2qdir9hch7zhmrkcxnajnrbjswn1cwk8l2mm"
+  }
+ },
  {
   "ename": "outline-magic",
   "commit": "a98ad2ef680eef541ee82e8a65ed73e524df98a1",
@@ -84624,8 +84875,8 @@
     20200425,
     1601
    ],
-   "commit": "e02b835a08919ead079d7221d513348ac02ba92e",
-   "sha256": "0fy8739fbhmixgjxgd1j5v2rjkwhsqac5kczx3mdjlfd2w55k3h7"
+   "commit": "4fea116272aa16593d4bf23cdbd2998074a593a7",
+   "sha256": "1b7v66yzgck7wxpi4wbap9a6w9w3afd3x3n8flz63x1mzd986ywi"
   },
   "stable": {
    "version": [
@@ -85811,11 +86062,11 @@
   "repo": "melpa/package-build",
   "unstable": {
    "version": [
-    20220625,
-    1438
+    20220815,
+    1311
    ],
-   "commit": "0a47905f0cefac5a4043c923efe6d80b03a79551",
-   "sha256": "0w4l189pcbx9a511w8fflq481ryg4l6q4q7i2rk10b9kg3v00zkb"
+   "commit": "b137f76ae76dd7c2e9648a352a679099f1b0f101",
+   "sha256": "11h62pmnisp4va4gf0pdwgyrvzm2ikbgkh000fbap1g04a6jx076"
   },
   "stable": {
    "version": [
@@ -86390,16 +86641,16 @@
   "repo": "atgreen/paperless",
   "unstable": {
    "version": [
-    20201130,
-    1241
+    20220819,
+    226
    ],
    "deps": [
     "cl-lib",
     "f",
     "s"
    ],
-   "commit": "2db39586a2914f78f345379511d0e8cea4c96b86",
-   "sha256": "03ckcbhpiys3p0jambrlcapba6sv7jn101kikvj2jp66vygdnsn0"
+   "commit": "f230acbc01588bb2ec99426832099b7fb7bad6c0",
+   "sha256": "1glxxmm28w7yklr86m743mg068k24hbnvfx6xyb48d3fq568r2d0"
   }
  },
  {
@@ -87462,16 +87713,16 @@
   "repo": "vedang/pdf-tools",
   "unstable": {
    "version": [
-    20220723,
-    2329
+    20220823,
+    513
    ],
    "deps": [
     "let-alist",
     "nadvice",
     "tablist"
    ],
-   "commit": "bb0b71f5bafd81d0b5647c4ec48fafa0bb6f6c21",
-   "sha256": "1j6aj6sxw82n8pvwylwcnrgi95d6n5fpa0g75lphfgkaqk9nbgmw"
+   "commit": "1a0a30c54dc3effdba4781a2983115d4b6993260",
+   "sha256": "1gy7d25iplix02h9kqxxvfrxfwr2gm11xdmmx9ckbj3q51b5gi1r"
   },
   "stable": {
    "version": [
@@ -88868,14 +89119,14 @@
   "repo": "xuchunyang/pinyin.el",
   "unstable": {
    "version": [
-    20180620,
-    1241
+    20220815,
+    1239
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "e5508e5aa1ad4cfa05a7f4d299e5a155b288ec4c",
-   "sha256": "1bzs6i88b5d7bk9pg2q654kvbychz27rl1srhkq9lvqx91g8zbz2"
+   "commit": "b7a0aad8ff35e50d1c536df4c0e73fc7e9d06700",
+   "sha256": "1cbs4mhf9bxhz8552dfdfr09v8abi6ppvm9arykwp7s5pnj7c705"
   }
  },
  {
@@ -90267,30 +90518,30 @@
   "repo": "SqrtMinusOne/pomm.el",
   "unstable": {
    "version": [
-    20220315,
-    2038
+    20220815,
+    824
    ],
    "deps": [
     "alert",
     "seq",
     "transient"
    ],
-   "commit": "2a2673bdc8e2c2af99040b14e97b39271806bf79",
-   "sha256": "09w3m2gb0qv3cr3kklv37rgpcaxvyp21sdjmb15c26cf0i8rc86c"
+   "commit": "42f03d6ff29109038b31a8647f1acdc80fb867be",
+   "sha256": "19laxxwjcxbz1jsh19w5871jlj93ar0h071bi6syx2xf2n3yza6j"
   },
   "stable": {
    "version": [
     0,
-    1,
-    4
+    2,
+    0
    ],
    "deps": [
     "alert",
     "seq",
     "transient"
    ],
-   "commit": "596eed778fa30e7b33910f015543eda13abd1888",
-   "sha256": "0arhl9x9d4d1s4x5qcf1kn9hkwgsrs6sjn0rky10pgja7gqh6214"
+   "commit": "0942131ac3f2d20cc1004eecdb99ec0db1271c31",
+   "sha256": "1d302d5ffin1ckgbbj041rd9dwadh88n03ax0ja4gg03g2r3y5ci"
   }
  },
  {
@@ -90478,8 +90729,8 @@
     20211231,
     1823
    ],
-   "commit": "c65905aa1a3ac32d1dbc8c1060605621e6143f80",
-   "sha256": "1bvw8fwjwsrhx2z8mmlsmzxmjqin1yrg045sn2pma2gxls85bqv8"
+   "commit": "34c2684a6fb9a98683951b4a68f542622d17952f",
+   "sha256": "0svgyyrzfgyb05ki738b99n7cyzhvrsgb6v2cslz3nd2lipq4q6b"
   },
   "stable": {
    "version": [
@@ -90807,6 +91058,30 @@
    "sha256": "112s6qb80sn44b1cxggqfci89wymxvvwkwl7nknfnr2dzd58lzzy"
   }
  },
+ {
+  "ename": "power-mode",
+  "commit": "bc58af06aa1973d1a3fdad0c8a150b26f82bd35b",
+  "sha256": "0mvjngp90gx2qpvi6w2baf6ngw2jrkh8q5rnmy81d54bk0d19dfv",
+  "fetcher": "github",
+  "repo": "elizagamedev/power-mode.el",
+  "unstable": {
+   "version": [
+    20220817,
+    429
+   ],
+   "commit": "1641a01ecca254db4094e166893a073b7f9288d0",
+   "sha256": "0z3wbj1skialwm2s0rzyzqlj364gx6ryi29x2wk1jhrvvdjnbgwr"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    0
+   ],
+   "commit": "313698d9c7766c17b077a70b31a2d0f52496d767",
+   "sha256": "1nkqn8jmnv4l2ydj9jipk3mz76kbz1gfk3iz986wgj8h2317vbzy"
+  }
+ },
  {
   "ename": "powerline",
   "commit": "f805053cd4dd9ed53ee0df17ad69429bc62325bb",
@@ -90968,8 +91243,8 @@
   "repo": "blahgeek/emacs-pr-review",
   "unstable": {
    "version": [
-    20220629,
-    1556
+    20220815,
+    1610
    ],
    "deps": [
     "ghub",
@@ -90977,8 +91252,8 @@
     "magit-section",
     "markdown-mode"
    ],
-   "commit": "e4db206f2ca9baf65ca7757234bc2baf5634d8cb",
-   "sha256": "0fl69419hiifmpvphfyhh6z9h7b5qcgpsm6r8z8c0ysang7l7y26"
+   "commit": "8033aed0f6c16464b822489b137ba2f3ffe787de",
+   "sha256": "1c2gxvxv1fyqdabbhv859axq90xjwaf8c573z3db61iq97hvcvxc"
   }
  },
  {
@@ -91651,8 +91926,8 @@
     20220704,
     658
    ],
-   "commit": "5c35af3e456f1300f0e170d74da87e563b6cc222",
-   "sha256": "190g3iqzb2kv3z59b4zbf110g8yzxx64ml1c6ix194w76faghxix"
+   "commit": "8ce8f7cf2b228795dc76af0128cc66c7d7aac3be",
+   "sha256": "1lrspsfn4q9c1zfrpw9kbkjf4c47xhgs08qb3f88dscz84yawdxp"
   },
   "stable": {
    "version": [
@@ -91709,8 +91984,8 @@
     20220720,
     2110
    ],
-   "commit": "509ac9a01cd344ee9bfa1bfebed6565dd4cfedd7",
-   "sha256": "0a256hcjyl7qlx08bfqcsacl3kpwgzdf458p4r1sxrwd0b1lz1g9"
+   "commit": "a8809cc1a50cfdedaf7bed2810249ae262884716",
+   "sha256": "0bmx9a1g199axj9ypqisvfyf1517czw23zg96x1wdzqrpw3cb7cx"
   }
  },
  {
@@ -91811,8 +92086,8 @@
     20220720,
     2109
    ],
-   "commit": "2d348279876f3073176048d903f9672f3c933ca5",
-   "sha256": "05in97rym6nc91nyshbdk4i1g013gsgzgs5r5nhsshpa9glwpv55"
+   "commit": "2bc01068d532ca338d3e24b1793e7ba69fadf419",
+   "sha256": "01d4crfii9hxmxrmdljkm80v16lfqqmpm35g3rs20z1wbjsjy8hy"
   }
  },
  {
@@ -92223,8 +92498,8 @@
  },
  {
   "ename": "proof-general",
-  "commit": "5bab170dd89e99f7c8430a11e6a2d8191b60f746",
-  "sha256": "0fx1avmkwi8ilmv0lxk6pp91hd6saycggca52z8rvjz66h9rmq3c",
+  "commit": "746947a065c8fd26bfb540c96d869d05a0bd9b53",
+  "sha256": "0kphsh3gl6g0lisxh9yqpxk5s3kgwvlwgcfv32mc30ddzs8p7mvj",
   "fetcher": "github",
   "repo": "ProofGeneral/PG",
   "unstable": {
@@ -92336,8 +92611,8 @@
     20220303,
     1716
    ],
-   "commit": "e83492d94a8ce8ef529b829da0df4e458ee05908",
-   "sha256": "1b42aaj76vdhangx9awwi8lv1vr5kh4m956mzzcbn0ydgml7zxp5"
+   "commit": "cde4f478772edd5e8f0d80255d7d85067ed7c515",
+   "sha256": "1lrrgk7yynn49mh1491gxw2ii7d3pdzc49hl2bl2i67giq4wcxx6"
   },
   "stable": {
    "version": [
@@ -93404,8 +93679,8 @@
     20210411,
     1931
    ],
-   "commit": "50f369047078810311f11c7d8cc2ad98fad7ea67",
-   "sha256": "1mpdn680jrg783857xdrcrvjc6hcw502b92jqf8hfywa12qcylm8"
+   "commit": "32116ae72cff8cec0d57160c6505a1c6ec43fc7e",
+   "sha256": "1cc5p5bx0mriv8h1sbybzxxrcmvsl35vcwjagh0c7s1sbjsrnq0c"
   },
   "stable": {
    "version": [
@@ -93752,11 +94027,11 @@
   "repo": "python-mode-devs/python-mode",
   "unstable": {
    "version": [
-    20220726,
-    1741
+    20220817,
+    2017
    ],
-   "commit": "23f8f55d3e5ce34b19f74c78928a43914df38696",
-   "sha256": "1ar1x8k3pl05zffbz6aj239j22523vgxiiikdxj5515w0rddk06k"
+   "commit": "765af4569eaf93c07c6aecdf7f134022677f9620",
+   "sha256": "0hfkncpz7vl9d2qi8ab9zfdrvjqsw69cw33nwcd2pn1qm08l7zw7"
   },
   "stable": {
    "version": [
@@ -94136,8 +94411,8 @@
     "leaf",
     "quelpa"
    ],
-   "commit": "bd306aed20349ac96472a05da096c584f9c17408",
-   "sha256": "1ridwj8svsx7mg33nwk5qh0g5cwvf1hb67h99pcs3i5a17vmycdx"
+   "commit": "e7e610662018fe187697b3be3b4fe3a0aae49e73",
+   "sha256": "1y82gfnwygiws2brpl8jdw5srpa2w9nfi4ivbgn49fwlg3afywng"
   },
   "stable": {
    "version": [
@@ -94434,11 +94709,11 @@
   "repo": "greghendershott/racket-mode",
   "unstable": {
    "version": [
-    20220809,
-    1724
+    20220818,
+    1323
    ],
-   "commit": "194fe14888fb653219ed6e605377884673fb6308",
-   "sha256": "1simri1lrg32qpxhzpxgj7g6zms6j5l442pdk9yf95x6fxxwc24i"
+   "commit": "56df0bdf81070a45a524c94cbfe6354ad613dcbe",
+   "sha256": "1hyh7incbncf7a01blwm89qwy3nzjmnf4x3z3x9idpwqd2pg485d"
   }
  },
  {
@@ -95132,8 +95407,8 @@
     20220711,
     911
    ],
-   "commit": "40d04a0baf5c3d1087b18cc03595c573a1b5891d",
-   "sha256": "1z2kvv5im24h7hqmz2yhpar6d6cp4hzhzk6kxgrdrwgywpaf0bdx"
+   "commit": "5e1bf8b8ffa4c75bece7a93feab9858f0e7d676e",
+   "sha256": "0n2zf8pqaylrjy9w2qdir9hch7zhmrkcxnajnrbjswn1cwk8l2mm"
   }
  },
  {
@@ -95182,16 +95457,16 @@
   "repo": "realgud/realgud",
   "unstable": {
    "version": [
-    20211107,
-    2210
+    20220818,
+    1750
    ],
    "deps": [
     "load-relative",
     "loc-changes",
     "test-simple"
    ],
-   "commit": "45f7e4409470abf964c7cb1d526248e4fa7078e0",
-   "sha256": "1xb1k6cl8xvjy1l16r4l0f2s0isac579apizyly6p8d7y45kzdky"
+   "commit": "aff03aeef1e40d2abb244240bab9787f4b3e6035",
+   "sha256": "15i0x5brbmhh6fif9djnc27gpx5fyh3wnljcxhhy6qrp4whj3van"
   },
   "stable": {
    "version": [
@@ -96431,11 +96706,11 @@
   "repo": "canatella/repo-el",
   "unstable": {
    "version": [
-    20191201,
-    38
+    20220820,
+    1554
    ],
-   "commit": "7b3ce731f1209d74113cb65a2d6aa6f54ce8ed27",
-   "sha256": "0jgiawdnzjlrpx2j1y6djwbqncdpmyfd31q1qf1890049y8ppxnb"
+   "commit": "e504aa831bfa38ddadce293face28b3c9d9ff9b7",
+   "sha256": "1clmh8khr7i95zw1m64pjch8zwnr8gd7vcrzz5rx0xlqrd3hd3d7"
   },
   "stable": {
    "version": [
@@ -96490,11 +96765,11 @@
   "repo": "tkf/emacs-request",
   "unstable": {
    "version": [
-    20220614,
-    1604
+    20220814,
+    2158
    ],
-   "commit": "38ed1d2e64138eb16a9d8ed2987cff2e01b4a93b",
-   "sha256": "0c8jmw4jif6vcizz2ba9yvh334ci45q7alhsayij0rwmwawgykgc"
+   "commit": "91313f1e00302b7e60d2043d8104bccf72aae80b",
+   "sha256": "1n0idvr3akfawb71a1p20i9984r9gn6y1pnl8k6ffk7lmhpfa0zr"
   },
   "stable": {
    "version": [
@@ -96521,8 +96796,8 @@
     "deferred",
     "request"
    ],
-   "commit": "38ed1d2e64138eb16a9d8ed2987cff2e01b4a93b",
-   "sha256": "0c8jmw4jif6vcizz2ba9yvh334ci45q7alhsayij0rwmwawgykgc"
+   "commit": "91313f1e00302b7e60d2043d8104bccf72aae80b",
+   "sha256": "1n0idvr3akfawb71a1p20i9984r9gn6y1pnl8k6ffk7lmhpfa0zr"
   },
   "stable": {
    "version": [
@@ -96792,8 +97067,8 @@
     "f",
     "s"
    ],
-   "commit": "ccc5d8c61d386bb817863624fea0dba1273e7255",
-   "sha256": "1rmxpw3an4kdjmzv3qbh1gb1anc3pb5a0zxl6mh2yrppwggyh29c"
+   "commit": "3d9a05c0bd3a80600a0544f420b77eba9a1f86c4",
+   "sha256": "03smgdqa7lvq1ycdxqsnawkv51ljfax8nxffx4b65nzzgb3iyq5l"
   },
   "stable": {
    "version": [
@@ -96909,11 +97184,11 @@
   "repo": "kmuto/review-el",
   "unstable": {
    "version": [
-    20220809,
-    1250
+    20220817,
+    1010
    ],
-   "commit": "d0ec3357ae80e745e3a2b00012dd577e276b88d0",
-   "sha256": "13lcwhy47p4d6fk6x0xh726q8ka5l41hzqri00rbdafz0dzflbj4"
+   "commit": "2b24db8d85a1c40dbd67be195caa79c9df1e0f4b",
+   "sha256": "0hw8spbhdwgaaggf8vrmkpg5zdy9s71ygcj8rlp4acw7cfcp6sbx"
   }
  },
  {
@@ -97707,11 +97982,11 @@
   "repo": "Andersbakken/rtags",
   "unstable": {
    "version": [
-    20211101,
-    2149
+    20220818,
+    1535
    ],
-   "commit": "c628efc9b485470a48aec2692d79f7c140bc5b92",
-   "sha256": "03avv7brbrj69368riq3xg4qh65yzl5cyjn9wc2rbyx4jw2q3p4p"
+   "commit": "b9c680e7ca003c103687e790f740d86daa6b4b17",
+   "sha256": "01f1vv71gimhsm6bzh0fxfmap54qs4wqnc5zj9barr9zvwpqmrbn"
   },
   "stable": {
    "version": [
@@ -97736,8 +98011,8 @@
    "deps": [
     "rtags"
    ],
-   "commit": "c628efc9b485470a48aec2692d79f7c140bc5b92",
-   "sha256": "03avv7brbrj69368riq3xg4qh65yzl5cyjn9wc2rbyx4jw2q3p4p"
+   "commit": "b9c680e7ca003c103687e790f740d86daa6b4b17",
+   "sha256": "01f1vv71gimhsm6bzh0fxfmap54qs4wqnc5zj9barr9zvwpqmrbn"
   }
  },
  {
@@ -98149,11 +98424,11 @@
   "repo": "bard/emacs-run-command",
   "unstable": {
    "version": [
-    20210529,
-    1505
+    20220821,
+    1421
    ],
-   "commit": "ce2d69feeffb9ef9815ef5b5e32f236763197a10",
-   "sha256": "132gsmgqnfzx8q0f4gchjzhm3wqm5frjrsb8q9cmqsa5y2g7qjmf"
+   "commit": "0ac25bc1acae652ffb58c48a3853cd1dcd7b40a4",
+   "sha256": "0c455f4jv0c2mmvk37s3cs56gbxbw3h6lbc53q76xnm16hg8b0nv"
   }
  },
  {
@@ -98277,11 +98552,11 @@
   "repo": "rust-lang/rust-mode",
   "unstable": {
    "version": [
-    20220626,
-    1126
+    20220819,
+    1203
    ],
-   "commit": "01ba44166cf16d9b78d99f2fa0c3c54c0f206894",
-   "sha256": "1mcvalgsilg1lsmnxpsg6qjd4z0k2d5dfij92gdqhzgc3188ad1p"
+   "commit": "894487d44c1664a9005cafd625fa99b54ff66c85",
+   "sha256": "0dwxf634d1wsnw85iyrxdcbbrqvcsk313bh53mhzmpljsyhinzzw"
   },
   "stable": {
    "version": [
@@ -98324,8 +98599,8 @@
   "repo": "brotzeit/rustic",
   "unstable": {
    "version": [
-    20220715,
-    1010
+    20220824,
+    858
    ],
    "deps": [
     "dash",
@@ -98339,13 +98614,13 @@
     "spinner",
     "xterm-color"
    ],
-   "commit": "baef1faba8c73587455f8582ee6ba3ef32077a69",
-   "sha256": "0vbwcbslbmrh3jmwb2m2jk394s0jnbsw26lmcg0fs17byxfzssv4"
+   "commit": "e279b7d60fa87b54264a8ba6c05604b8178e0d01",
+   "sha256": "0lj3wgiyrv3mma49k1ijlfhaj3d16fg0brdb9bshz0kizjlwzjx4"
   },
   "stable": {
    "version": [
     3,
-    2
+    3
    ],
    "deps": [
     "dash",
@@ -98359,8 +98634,8 @@
     "spinner",
     "xterm-color"
    ],
-   "commit": "0bd7932ebe30c19068b8c4fc154e00787a678200",
-   "sha256": "000awxvnwxg2hmhhn6yd9pnvflr91npfs2v1p5y7hcwg1d6mmvgk"
+   "commit": "868757f5675e602d924a15ca7f716fdfd4a873f2",
+   "sha256": "088g6arlbq7czxyg5f31zmcm0gla7qh4vapaaskf6866yyqhizvb"
   }
  },
  {
@@ -98429,11 +98704,11 @@
   "repo": "magnars/s.el",
   "unstable": {
    "version": [
-    20210616,
-    619
+    20220816,
+    956
    ],
-   "commit": "08661efb075d1c6b4fa812184c1e5e90c08795a9",
-   "sha256": "02hcjnf8n0nzqysqi9g7kqykxmn8nwhsx1scrq6wj1iibc16nh0p"
+   "commit": "07c57d3562da534d1b18a0fb21e12cd6ae6ff4d7",
+   "sha256": "1mlb0wjsjrsm1qrr0kymzqx14qzalqyawh0b4jxgpsdaidlvfnp6"
   },
   "stable": {
    "version": [
@@ -98570,6 +98845,30 @@
    "sha256": "18c6l36sdc3any2fccm49wiyrda97pnd07jdir22wfl5wba7xnj8"
   }
  },
+ {
+  "ename": "sakura-theme",
+  "commit": "0009711939d1e18e8543be0a1c318f3cdc3024c4",
+  "sha256": "18xxsdxhbmg0cq4fi00pk05d6dqic2hc6lj988hlz1f0p0h2w30s",
+  "fetcher": "github",
+  "repo": "emacsfodder/emacs-theme-sakura",
+  "unstable": {
+   "version": [
+    20220822,
+    254
+   ],
+   "commit": "49f6fbb9f0f5d0129c2fc23c09be2c6bfc7ada0a",
+   "sha256": "1hkglja81k7qgvai35bq3169hizgwc9ci0h0s7g3sz1p9q4bdx2h"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    1
+   ],
+   "commit": "d78648632a94dd5354d2fed0f94fcb7aece29132",
+   "sha256": "0nxj6gx5virv95sfxbasvr2mh427w5srzjsfawhf58ixif8wkhd0"
+  }
+ },
  {
   "ename": "salesforce-utils",
   "commit": "855ea20024b606314f8590129259747cac0bcc97",
@@ -99413,8 +99712,8 @@
     "dash",
     "f"
    ],
-   "commit": "6debf99431a5cb4d1db55e5379453c6a181a133f",
-   "sha256": "18jl7ccv7b4p9gr9dkqpidkwazqly7nic99x29av0f8vicmg00w3"
+   "commit": "54330eabcc5c47019b9ab51d6b3fc035deebbab0",
+   "sha256": "1mkcr2jgczrgbyrv8db3ghc8h1lba8wx6nc6m3lmzi44niacm06d"
   },
   "stable": {
    "version": [
@@ -100393,11 +100692,11 @@
   "repo": "qhga/shanty-themes",
   "unstable": {
    "version": [
-    20220623,
-    1528
+    20220816,
+    1830
    ],
-   "commit": "906104f6a6b185efc19285fcc3bc943f094fb594",
-   "sha256": "1gxb0sgq2ng9l7nfjbwjzc0ylxdgms018srs6550d779mi5gc8b7"
+   "commit": "9ddd8ccd94b51ad5b19ee7097dcfccb3588b5eef",
+   "sha256": "0j0vf6v4cw9v661zk1hcm3cnxl0lgfk5bpd7xwdah8v38mb02k8w"
   }
  },
  {
@@ -100798,11 +101097,11 @@
   "repo": "emacs-w3m/emacs-w3m",
   "unstable": {
    "version": [
-    20220809,
-    115
+    20220823,
+    543
    ],
-   "commit": "a8e2e5c7b7576afd7b097b40c6ca39e5717f97a5",
-   "sha256": "0vqq69jkx11d8m9g9v2m4zvpq3khkdhvgzvpcszvic4fvaa65jpc"
+   "commit": "e185b54d13fb7eac7d045daf6a83731d9ef79231",
+   "sha256": "0mbv68g1q98dysjvhdxwf3gcwwmihy6ni3b4r4kz6klyfr2jwqim"
   }
  },
  {
@@ -100877,8 +101176,8 @@
     20220704,
     659
    ],
-   "commit": "1a332666192f377dca933b0da71e6528b288fc09",
-   "sha256": "166af5nmhskkaih955prgbdyqhl3gms20x9wlaj2ckhqapdgikdk"
+   "commit": "61e8b5f867b3b139bdaa8a0079fe11447b5ca886",
+   "sha256": "002mr608yrir3krillg6y9h8l3hwx0mq8wg07a7jhqbx32zhsgjz"
   },
   "stable": {
    "version": [
@@ -101269,8 +101568,8 @@
     20220806,
     401
    ],
-   "commit": "3e1889daa10ea6950b130e29991296d150fd9679",
-   "sha256": "0579qmb3sspk438v2qrp3gkfn0cwydp3x7s3lvya7lfs4ywmqcpv"
+   "commit": "c76ed684e36f1a81914cd8dfcfe7efe2d061468e",
+   "sha256": "1i7jbvnhm7pvbqa2yswd92ixpyfqydr1lgbgpjpca613s278kn8n"
   },
   "stable": {
    "version": [
@@ -101297,8 +101596,8 @@
     "sideline",
     "vc-msg"
    ],
-   "commit": "574592a8ecc171112d4ac2575f9cac51ff5eb184",
-   "sha256": "08msa23fgwhfwnyl8dmakv32qa8fkzqfspcgc0bliqrxh6dpcjr5"
+   "commit": "b0db4abe5c1c74e15c0844f60a94e8bcb1e29d11",
+   "sha256": "1m8bmf8ymrsfrmws8964sx9b4z2jswy84gcn11ph7z8kiisr7dd6"
   },
   "stable": {
    "version": [
@@ -101330,8 +101629,8 @@
     "ht",
     "sideline"
    ],
-   "commit": "7f11c14c938a88a35728b04add991903486ddd31",
-   "sha256": "0y30iw3psllf0g8llvzm8sd0kkhazhn433fwq0nq6hy21rm4r12x"
+   "commit": "72e94b34c58e9497abb4f997d2de9f5978b50fa3",
+   "sha256": "1vizkq0c4vjwjbcbwvpza3i2apnynqk40hvn4kk3bl7sw2flcfnm"
   },
   "stable": {
    "version": [
@@ -101361,8 +101660,8 @@
    "deps": [
     "sideline"
    ],
-   "commit": "a6c6e9e4e64a12040adadaf351f3e83a0e2954e6",
-   "sha256": "1gf0jfs4gnvp2n4d1nix84sqr3a8np0hf05f1prhk0z2sr4ils8k"
+   "commit": "d105be829dc621bbc50158da3dbed7a5e304f8a8",
+   "sha256": "1hy6sckfwy51lw1mi3r6bxvb0kfwh688d0rx6a092nzwrnj4f6q7"
   },
   "stable": {
    "version": [
@@ -101395,8 +101694,8 @@
     "s",
     "sideline"
    ],
-   "commit": "b340c1e9a6d26ad4b3afe6aa660d62e8cebd66c8",
-   "sha256": "00y2jsvk0a1jjp0jw6r49pqmcbmrgrsrrhjkxvh13765i89x3fck"
+   "commit": "4495fd9c7d926b0caf2d041c8deb7833f4be06be",
+   "sha256": "01sl6admcylr93gn6si4hgngnyr3b1kr5s4hdfzxgsxw8qahvms9"
   },
   "stable": {
    "version": [
@@ -102307,17 +102606,17 @@
  },
  {
   "ename": "slow-keys",
-  "commit": "5d16756967dd9077399b92cde2ddd7784739b693",
-  "sha256": "03p0qx8a3g8mapjhdf9pjp3n0ng2pxmizpqn87wk8mbc8cmlwk2w",
-  "fetcher": "github",
-  "repo": "manuel-uberti/slow-keys",
+  "commit": "5e0cbc811ff757c3e0ae349ceb047dfa8515f396",
+  "sha256": "1zjdq087xqnpx2hpyz0zr0ld0pz0c7l7wll5fvxp9y73k33jf640",
+  "fetcher": "git",
+  "url": "https://git.sr.ht/~gitmux/slow-keys",
   "unstable": {
    "version": [
-    20180831,
-    459
+    20220807,
+    1425
    ],
-   "commit": "b89b4fbddb4b6b95fcc7301ec543ea535b2cc4d7",
-   "sha256": "06gr15dlz910azxzlwwbqimy2pvpncw2p3iixm6r4kbb41ycpn87"
+   "commit": "ec69a853a40bc5650c1b30cd866acb16e0a2dd8a",
+   "sha256": "1b6rz830chirjirs0ish2r6kphy16nv4pr285rkcdpbk700kbw0n"
   }
  },
  {
@@ -103306,8 +103605,8 @@
    "deps": [
     "transient"
    ],
-   "commit": "0dfeaff6079558c39081c2c078c41369da01903b",
-   "sha256": "0mir9ic4ywhyhhsn7y2qwy2s5h4qlrxz11mrs6680d2ki1bnyc81"
+   "commit": "849a74c24597c72818f194cf410087fc7c07f3d1",
+   "sha256": "1ri4g5a0cw7ldmznqkr78zvd033mazki01m0x7g1xisc181s57rb"
   },
   "stable": {
    "version": [
@@ -103795,11 +104094,26 @@
   "repo": "emacsfodder/emacs-soothe-theme",
   "unstable": {
    "version": [
-    20141027,
-    1441
+    20220825,
+    729
+   ],
+   "deps": [
+    "autothemer"
+   ],
+   "commit": "36c3a8be287d59a1514e59674ed2ebc9c936eb1d",
+   "sha256": "038268wccb5l36cdnhhlcivc1hvpm33rh1a9igm83kyc7y6l6k2x"
+  },
+  "stable": {
+   "version": [
+    2,
+    0,
+    3
+   ],
+   "deps": [
+    "autothemer"
    ],
-   "commit": "0786fe70c6c1b4ddcfb932fdc6862b9611cfc09b",
-   "sha256": "10gh1hvxq9gm29r6qzlnva7vjidd7n4kih4z2ihyvbvy9za20xqw"
+   "commit": "36c3a8be287d59a1514e59674ed2ebc9c936eb1d",
+   "sha256": "038268wccb5l36cdnhhlcivc1hvpm33rh1a9igm83kyc7y6l6k2x"
   }
  },
  {
@@ -104191,19 +104505,19 @@
   "repo": "nashamri/spacemacs-theme",
   "unstable": {
    "version": [
-    20220430,
-    2248
+    20220817,
+    1546
    ],
-   "commit": "bd376f705d6eb7afd9a1dfa0c1bd407e869d1e9f",
-   "sha256": "1kxnnmnj7pbli7lybxvhhd63q376i65il8zxnjig0p13pyh5j1mv"
+   "commit": "e04d1f21107a1565861625209bb9c46a7aa43cc5",
+   "sha256": "1yz8xg9ni9290nly5b93djkzk9235q6k4lhb5ghs6snr0r39157n"
   },
   "stable": {
    "version": [
     0,
-    2
+    3
    ],
-   "commit": "b45fcdcd47a10362a782f27370b2f54714ad9f62",
-   "sha256": "15l9hb8f08nkxsaj8pxbg2mip4pp2msnrl0nvlq22zg40gh7pqsn"
+   "commit": "e04d1f21107a1565861625209bb9c46a7aa43cc5",
+   "sha256": "1yz8xg9ni9290nly5b93djkzk9235q6k4lhb5ghs6snr0r39157n"
   }
  },
  {
@@ -104274,14 +104588,14 @@
   "repo": "ljos/sparql-mode",
   "unstable": {
    "version": [
-    20210701,
-    1202
+    20220824,
+    1323
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "ceb370b3879841f8809cc3f9b1b87e898f10562f",
-   "sha256": "05vbsfyck0nxa0bsg7jjshjzh7719gx6z6i9i4ayxcfygh3wh6xz"
+   "commit": "15960092e8ce8ebe6a6afd82202ccf47cb306e76",
+   "sha256": "1wlwn2f6r00fj7wk1pymrha2rpfrd3b2ggmcjsz74f7ixc0y4c2k"
   },
   "stable": {
    "version": [
@@ -104319,11 +104633,11 @@
   "repo": "condy0919/spdx.el",
   "unstable": {
    "version": [
-    20220803,
-    148
+    20220824,
+    154
    ],
-   "commit": "cefebe6215b4065827553f2e0cb87c31c5893e5e",
-   "sha256": "060nbh6bq55d1vv0ln67kdp6am7fad6i6zpjvfdf5252gsz63lds"
+   "commit": "3e9b59dbdb81a8ade36f21ae57690df5922a67b5",
+   "sha256": "1c01v5mdqvsn01pxcd7h7qrr2cqxl6hgpisz8m3gigabj0lx1r6d"
   }
  },
  {
@@ -104376,22 +104690,19 @@
   "repo": "dakra/speed-type",
   "unstable": {
    "version": [
-    20220809,
-    1119
+    20220815,
+    1458
    ],
-   "commit": "e2fda90683945d9fff9f5b48ee080eebe3994fb9",
-   "sha256": "0cngw8v8n7byskiyyjq2lxz95kz34xr5gb5z8m42rwk780mn6hz2"
+   "commit": "304cb8cd6c30d07577d7d864fd32858a29a73dba",
+   "sha256": "0n7rcb0bfw5d22fmy0kb14i4z88z0p4k23zxq5i23srcskihbkl8"
   },
   "stable": {
    "version": [
     1,
-    2
-   ],
-   "deps": [
-    "cl-lib"
+    3
    ],
-   "commit": "5ef695f7159aa1f20c7c9e55f0c39bcdacce8d21",
-   "sha256": "17xh7f1ps6bfs55a08d0jjma2hs117fv4j90w4xif0n2h49m4pjp"
+   "commit": "657946280a540587831494415b16df3194ae7c52",
+   "sha256": "0nnvk3qnn61hg5rgwpiy1dqg6sqfh1m5256sbsk2pwrdmk54k85k"
   }
  },
  {
@@ -104447,11 +104758,11 @@
   "url": "https://codeberg.org/ideasman42/emacs-spell-fu.git",
   "unstable": {
    "version": [
-    20220802,
-    1151
+    20220822,
+    2347
    ],
-   "commit": "bfd017fd1985418a1b101c1e497510ce24bb0348",
-   "sha256": "1gv2596kq06x90cscc5bhwsisrm3pipiwh5gmq11j28dj0mih3pf"
+   "commit": "2288af944af74f03f4fdb298d0aa7e62ed805c04",
+   "sha256": "048akpwrfnhl0r4sx8g422x0pv71980kwa0ny84isxjc4xqjc97l"
   }
  },
  {
@@ -105055,11 +105366,11 @@
   "repo": "srfi-explorations/emacs-srfi",
   "unstable": {
    "version": [
-    20220724,
-    11
+    20220812,
+    2051
    ],
-   "commit": "10c36b101cadfdded4d7b78d920fc2919a7d674e",
-   "sha256": "0y2rc30k1dn4w3s2s75789f33vn6r9v1g2i7agkihjyp4sc4zmsa"
+   "commit": "a17dabd0c45c4481de48e00ce390f5968d95111d",
+   "sha256": "0031xdisf7s57mpqv44f6lwnqmhb51xg25hy2r30x801mz0v8caw"
   },
   "stable": {
    "version": [
@@ -105490,11 +105801,11 @@
   "repo": "stacked-git/stgit",
   "unstable": {
    "version": [
-    20200606,
-    1308
+    20220822,
+    1637
    ],
-   "commit": "1d829904702be42f057e89686cfc07e7051d7b05",
-   "sha256": "1vcbjg0hrndrcs6mmdnynv2ly9cl4gwp3zqbp2av9w95lx8ynqif"
+   "commit": "af04cf8247f7b2adc71e618dbff6006faca1af5a",
+   "sha256": "01jax58bq7m5z67ikdblzyyh6sibq23hmyi7y3z5k08ikvjkxbj9"
   },
   "stable": {
    "version": [
@@ -105543,11 +105854,11 @@
   "repo": "motform/stimmung-themes",
   "unstable": {
    "version": [
-    20220808,
-    1150
+    20220823,
+    919
    ],
-   "commit": "9c8391cbc69bb44576b333af5caec84221d7b596",
-   "sha256": "1fwmns83vlbin272zy4nnwbbjlr3zjlh0shb661jlxvbqbi25p9p"
+   "commit": "fc9f685fee717f52a249a72189bbdccb225bc122",
+   "sha256": "0a40ddrpqd3ylf1ylnaxvmrr966z8qqv8xh796nacmr5klbmzc6i"
   }
  },
  {
@@ -105714,11 +106025,11 @@
   "repo": "akicho8/string-inflection",
   "unstable": {
    "version": [
-    20210918,
-    419
+    20220812,
+    1259
    ],
-   "commit": "fd7926ac17293e9124b31f706a4e8f38f6a9b855",
-   "sha256": "0wskrp3v5gi3b3s9471ijkdncnfd888qd50c72rv2p8846174paj"
+   "commit": "f848c68221f0c474a4f060884d8f7a86f44f42d4",
+   "sha256": "188qlhaisrfbhh9646gqvmz0ksqd00vrbc3lb2gfhigadyfzm15j"
   },
   "stable": {
    "version": [
@@ -106791,11 +107102,11 @@
   "repo": "dimitri/switch-window",
   "unstable": {
    "version": [
-    20210808,
-    742
+    20220812,
+    2137
    ],
-   "commit": "8d9fe251d8d38b223d643df975876356ddfc1b98",
-   "sha256": "0qc004gpyzf0hpsjr1xhsnfnn0g2jkpfxzvysa05p9nwglfpsn09"
+   "commit": "71ef2f54c97f3fd2e7ff7964d82e6562eb6282f7",
+   "sha256": "186100j93in5dm1h3xl1sg892yfz8nvssap2hsy5kh6aw1am412y"
   },
   "stable": {
    "version": [
@@ -107027,8 +107338,8 @@
   "repo": "countvajhula/symex.el",
   "unstable": {
    "version": [
-    20220705,
-    1558
+    20220811,
+    235
    ],
    "deps": [
     "evil",
@@ -107040,8 +107351,8 @@
     "seq",
     "undo-tree"
    ],
-   "commit": "533eb8ad0ce43c6a7667a2c8a9a8fd6ae275c820",
-   "sha256": "1al6d586rip99q42farhh117li0d14in0vvy4dy2lm68nk7b095n"
+   "commit": "adebb7aa1dedac88585bd1077ac81f97df3bd7d5",
+   "sha256": "0bhm3nvnhmnr2djsig9vqzpsk5plsx6q1zv5hbnwyjcrawm6d9rs"
   },
   "stable": {
    "version": [
@@ -107740,17 +108051,17 @@
  },
  {
   "ename": "tangonov-theme",
-  "commit": "a9595a5239a1f1003a269e7c7b52804ccb692d30",
-  "sha256": "13dlllb7j03sigydwm3j6p4fh5dp7pi9bywvrarhnxrhh6wmdizv",
-  "fetcher": "github",
-  "repo": "trev-dev/tangonov-theme",
+  "commit": "76cd5a26b05fdba0bf979e7d34a0a3ab981de47c",
+  "sha256": "01fap05nfx28zbj72661z55bl7x7jmvgcwq2lgwaaa8m08si883k",
+  "fetcher": "git",
+  "url": "https://git.sr.ht/~trevdev/tangonov-theme",
   "unstable": {
    "version": [
-    20220808,
-    1727
+    20220816,
+    2316
    ],
-   "commit": "fdef90a7795549181276d51d679eacb6e8e74e74",
-   "sha256": "09izx2k8kpcck63qpwjpsbb5952zzynsa9cdbh3irmkkck9i3bnp"
+   "commit": "18c0c07b03a963b0c625f66c77f1f0755a0ca22a",
+   "sha256": "0xy0p5h5s3rzxs97q9l66a1kv0z0gzzlfn76dp61rkaqgpclakwf"
   }
  },
  {
@@ -107985,21 +108296,21 @@
  },
  {
   "ename": "telega",
-  "commit": "e5d96e72c0fb942e001f3001ce907be0117705a7",
-  "sha256": "1qn6gw8dqh335am0wx6dnfc7qxw8djypvvzbk5sl1zmzsg562sbq",
+  "commit": "746947a065c8fd26bfb540c96d869d05a0bd9b53",
+  "sha256": "15k4nl78fp7nl6nr6wf49ngbpx8659mx3ypfwq7b3pfmanawp7wp",
   "fetcher": "github",
   "repo": "zevlg/telega.el",
   "unstable": {
    "version": [
-    20220713,
-    2342
+    20220819,
+    506
    ],
    "deps": [
     "rainbow-identifiers",
     "visual-fill-column"
    ],
-   "commit": "11c0c785ed9e479b65514a10022d5c34984aab59",
-   "sha256": "0g4lk0lp4hj05hvl7pyxfc9lpmaknlr85h71sawpnvkr8853v2as"
+   "commit": "42a0dd0e30a82a8e34eaccf6e7a1366f4621d49d",
+   "sha256": "1psgkb2k5w1f3r6ik4gby9w5qinhwdimb6yhsqz06y9a2d9g97rm"
   },
   "stable": {
    "version": [
@@ -108471,11 +108782,11 @@
   "repo": "davidshepherd7/terminal-here",
   "unstable": {
    "version": [
-    20220519,
-    552
+    20220814,
+    2056
    ],
-   "commit": "c16a500926416c09cd2faee6ab9541686b51e34f",
-   "sha256": "1iv1c2mbvhn00ha46c6f98j9syc71xhjpk8m5wa5p32sk4wcc9f4"
+   "commit": "3cc7c57599630036714183b973b47d559fa46a9a",
+   "sha256": "0kzr1y2731hnqbx1qq894my8vnl42zlnkwssm24lnxdcb6qbd616"
   },
   "stable": {
    "version": [
@@ -108519,8 +108830,8 @@
     "cl-lib",
     "json"
    ],
-   "commit": "ef50c6f0269a6fd9ce742d0a87647d60a0ef850f",
-   "sha256": "1c3zamvcambi9l91vilc0sbyzn21jj89n9j02simza4ffyn9xix9"
+   "commit": "5f1f83b1689d4954d62e794d9a89c57709099c27",
+   "sha256": "1chpq59hrxlf5bnjcahmlm6k896jxi74mafj5i5q3d82i88qv8m6"
   },
   "stable": {
    "version": [
@@ -108552,8 +108863,8 @@
     "cl-lib",
     "tern"
    ],
-   "commit": "ef50c6f0269a6fd9ce742d0a87647d60a0ef850f",
-   "sha256": "1c3zamvcambi9l91vilc0sbyzn21jj89n9j02simza4ffyn9xix9"
+   "commit": "5f1f83b1689d4954d62e794d9a89c57709099c27",
+   "sha256": "1chpq59hrxlf5bnjcahmlm6k896jxi74mafj5i5q3d82i88qv8m6"
   },
   "stable": {
    "version": [
@@ -109018,8 +109329,8 @@
    "deps": [
     "cl-lib"
    ],
-   "commit": "e6e8efd740df0b68db89805ba72492818dba61ab",
-   "sha256": "1cy1s9iyv2c4c2kld42aricar4s5d0irdhsqb8rsbbriif50vpvd"
+   "commit": "617c3674193c38d34e5b01d5d936318cc421eedd",
+   "sha256": "0351l334h0wsnjp61ldahcax06hrjiv5m2yswfgwppg78j0lpsb6"
   },
   "stable": {
    "version": [
@@ -109155,18 +109466,18 @@
     20200212,
     1903
    ],
-   "commit": "8d346673d83b8019c1637e8396ed4635d5c2ddb0",
-   "sha256": "06zhd2v80j6flxiqdavpyq87v8yvnixjv98agpsabh1lrvl4cday"
+   "commit": "1e2c611272f9943c85286275151a4a81ce59e52f",
+   "sha256": "1zxqirgk6fw6ps8jx2ln1mqr8nylyia0yq0wpzzlxr0ifhpk6jk9"
   },
   "stable": {
    "version": [
     2022,
     8,
-    8,
+    22,
     0
    ],
-   "commit": "68ac4169a6e95bb94540f222cd6b3f9f2ed3f868",
-   "sha256": "1nb9waad0ijgd1ah2d9jipwjplx9mdn61bsxcpvqcpswy326ymad"
+   "commit": "27f978d8a30a7499377854a25e1f0dab64ae0152",
+   "sha256": "1vspyssn5kacbpzxl69x9v0mry1rsmd96vc8rhf8n3z6i4bdjhrj"
   }
  },
  {
@@ -109222,8 +109533,8 @@
    "deps": [
     "haskell-mode"
    ],
-   "commit": "4356f6309a3686cbb5e4d298f265baadb855b945",
-   "sha256": "07syq66z3b4nnxf67zljsvnmmd0im76vd24kw660qcls5fj4k3ps"
+   "commit": "22cb3d3ebd7fb7acec349e040f977495e44aec8b",
+   "sha256": "0iy9qckjv9zbyg7bacqhihk8m4ws1kf6pd93vclsa1p6aa30jps7"
   },
   "stable": {
    "version": [
@@ -109311,6 +109622,24 @@
    "sha256": "1qxhrm852j93sqi1lznlrjn7s0vscsixm48g46ja70gl320chyzm"
   }
  },
+ {
+  "ename": "time-block",
+  "commit": "9f7b6f0801b42358e021ec13897b1146e0f8c4e4",
+  "sha256": "10p61y2897n873x986f30kghiq60b72jz98lbzarwx55vf1l63hc",
+  "fetcher": "git",
+  "url": "https://git.sr.ht/~swflint/time-block-command",
+  "unstable": {
+   "version": [
+    20220821,
+    1431
+   ],
+   "deps": [
+    "ts"
+   ],
+   "commit": "4ac663b5196567326b82fe76c9930c116bed5596",
+   "sha256": "0w1iqzdy0zf885wcag77jb21snx2k5wy4m3ckdj24gnjsa6r6inj"
+  }
+ },
  {
   "ename": "time-ext",
   "commit": "f8e4328cae9b4759a75da0b26ea8b68821bc71af",
@@ -109871,14 +110200,14 @@
   "repo": "nagy/tokei.el",
   "unstable": {
    "version": [
-    20220422,
-    2234
+    20220823,
+    2058
    ],
    "deps": [
     "magit-section"
    ],
-   "commit": "181021cd881eecd604a546d4a717866a81c7a511",
-   "sha256": "0gcjlcfxd4bg123gjf7d0vfvfd6zpd0da8svynglca1qhp77jkx1"
+   "commit": "86fbca422f580a95eb30247e46891184f3ac5c18",
+   "sha256": "0nn8v9x0dczw0ingibclc1v8fnhjiwl14vm1qjcng9dcr2pbp7mq"
   },
   "stable": {
    "version": [
@@ -109990,20 +110319,20 @@
   "repo": "trevorpogue/topspace",
   "unstable": {
    "version": [
-    20220803,
-    2258
+    20220824,
+    134
    ],
-   "commit": "fa67b67e1ae41adb44de0e5180a6cab922da6bb0",
-   "sha256": "1v78pmv6554qb9b4s2i19vvxncsp914qblyyv95zbq8id3k3v606"
+   "commit": "4f090520174cab0fa752765b7c18885efb6cce11",
+   "sha256": "1qx4ablzj4w16780g6lk97lyhsmip6s2yjlb3nwpivn9979py9m4"
   },
   "stable": {
    "version": [
     0,
     3,
-    0
+    1
    ],
-   "commit": "6ed32d242666b4a38276de433aca9f6387dd867b",
-   "sha256": "1yxcig19wkr0592iips3bh7mj1g9yhv0v2yaw19jaxqg1rzg3hip"
+   "commit": "33c2a6f0a11d1d88cdb2065c5a897e33507f4c86",
+   "sha256": "16jcw01nh09lcd3xmq88iw0sq77ginyvnpkcjwds1bixmyl1frw1"
   }
  },
  {
@@ -110376,8 +110705,8 @@
    "deps": [
     "compat"
    ],
-   "commit": "3b267425c0fe93a518a703d814cff3cf6a304a97",
-   "sha256": "04xdaap7hqx42mpwwxdvlmmsffbdv107jqkvy6pifwjl2mmz2p5v"
+   "commit": "6b9c93af9c1d1646be4445656c46ee9390c9f129",
+   "sha256": "1kvjn30cy03729ma74qzplr6lcwcqgh2lbvj409jhq1ksmzbh35a"
   },
   "stable": {
    "version": [
@@ -110530,8 +110859,8 @@
     20220704,
     640
    ],
-   "commit": "9f3c5ef4029f992fe94b70d54b8d00f0a4cbce1c",
-   "sha256": "19ail8y13ywp0rzl1r78iyg7176nijlqjw348is83kdv6qbf8fcc"
+   "commit": "7a8dc6ac88536e4ce7bdaf47bd2da06a77336f5a",
+   "sha256": "0di5amih9sskglj30nlhrkggda7vix32zvck2mjg7bwx4r4kz6ns"
   },
   "stable": {
    "version": [
@@ -110779,26 +111108,26 @@
   "repo": "emacs-tree-sitter/tree-sitter-langs",
   "unstable": {
    "version": [
-    20220508,
-    636
+    20220821,
+    1313
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "deb2d8674be8f777ace50e15c7c041aeddb1d0b2",
-   "sha256": "1p2zbb6ac7wi6x6zpbczcmpkb2p45md2csd2bj43d8s56ckzw5mp"
+   "commit": "5c6900a66a6b3a5d4ae6bde5199b5288c09af43b",
+   "sha256": "0arj78dbinvki0yvgmj4p4blf9gb2c140sgphddnzfh134lvpkl9"
   },
   "stable": {
    "version": [
     0,
     12,
-    0
+    1
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "deb2d8674be8f777ace50e15c7c041aeddb1d0b2",
-   "sha256": "1p2zbb6ac7wi6x6zpbczcmpkb2p45md2csd2bj43d8s56ckzw5mp"
+   "commit": "5c6900a66a6b3a5d4ae6bde5199b5288c09af43b",
+   "sha256": "0arj78dbinvki0yvgmj4p4blf9gb2c140sgphddnzfh134lvpkl9"
   }
  },
  {
@@ -110858,8 +111187,8 @@
     "pfuture",
     "s"
    ],
-   "commit": "aa3f4547c3cb32b0b6b25bfab215228d9d848162",
-   "sha256": "0srm2gnhakng4sfi5yz8iikbijxpfxgqjhdxwgc5sybdnn2dkqha"
+   "commit": "89ade54c0e96f1c6f6abe5c5373c46c3355c91be",
+   "sha256": "1qhxh88p20l9yhxv0w98rvb5g4ldlgzqy3034kl8jgaqfhwvr2i7"
   },
   "stable": {
    "version": [
@@ -110895,8 +111224,8 @@
     "all-the-icons",
     "treemacs"
    ],
-   "commit": "aa3f4547c3cb32b0b6b25bfab215228d9d848162",
-   "sha256": "0srm2gnhakng4sfi5yz8iikbijxpfxgqjhdxwgc5sybdnn2dkqha"
+   "commit": "89ade54c0e96f1c6f6abe5c5373c46c3355c91be",
+   "sha256": "1qhxh88p20l9yhxv0w98rvb5g4ldlgzqy3034kl8jgaqfhwvr2i7"
   },
   "stable": {
    "version": [
@@ -110926,8 +111255,8 @@
     "evil",
     "treemacs"
    ],
-   "commit": "aa3f4547c3cb32b0b6b25bfab215228d9d848162",
-   "sha256": "0srm2gnhakng4sfi5yz8iikbijxpfxgqjhdxwgc5sybdnn2dkqha"
+   "commit": "89ade54c0e96f1c6f6abe5c5373c46c3355c91be",
+   "sha256": "1qhxh88p20l9yhxv0w98rvb5g4ldlgzqy3034kl8jgaqfhwvr2i7"
   },
   "stable": {
    "version": [
@@ -110956,8 +111285,8 @@
    "deps": [
     "treemacs"
    ],
-   "commit": "aa3f4547c3cb32b0b6b25bfab215228d9d848162",
-   "sha256": "0srm2gnhakng4sfi5yz8iikbijxpfxgqjhdxwgc5sybdnn2dkqha"
+   "commit": "89ade54c0e96f1c6f6abe5c5373c46c3355c91be",
+   "sha256": "1qhxh88p20l9yhxv0w98rvb5g4ldlgzqy3034kl8jgaqfhwvr2i7"
   },
   "stable": {
    "version": [
@@ -110987,8 +111316,8 @@
     "pfuture",
     "treemacs"
    ],
-   "commit": "aa3f4547c3cb32b0b6b25bfab215228d9d848162",
-   "sha256": "0srm2gnhakng4sfi5yz8iikbijxpfxgqjhdxwgc5sybdnn2dkqha"
+   "commit": "89ade54c0e96f1c6f6abe5c5373c46c3355c91be",
+   "sha256": "1qhxh88p20l9yhxv0w98rvb5g4ldlgzqy3034kl8jgaqfhwvr2i7"
   },
   "stable": {
    "version": [
@@ -111020,8 +111349,8 @@
     "persp-mode",
     "treemacs"
    ],
-   "commit": "aa3f4547c3cb32b0b6b25bfab215228d9d848162",
-   "sha256": "0srm2gnhakng4sfi5yz8iikbijxpfxgqjhdxwgc5sybdnn2dkqha"
+   "commit": "89ade54c0e96f1c6f6abe5c5373c46c3355c91be",
+   "sha256": "1qhxh88p20l9yhxv0w98rvb5g4ldlgzqy3034kl8jgaqfhwvr2i7"
   },
   "stable": {
    "version": [
@@ -111053,8 +111382,8 @@
     "perspective",
     "treemacs"
    ],
-   "commit": "aa3f4547c3cb32b0b6b25bfab215228d9d848162",
-   "sha256": "0srm2gnhakng4sfi5yz8iikbijxpfxgqjhdxwgc5sybdnn2dkqha"
+   "commit": "89ade54c0e96f1c6f6abe5c5373c46c3355c91be",
+   "sha256": "1qhxh88p20l9yhxv0w98rvb5g4ldlgzqy3034kl8jgaqfhwvr2i7"
   },
   "stable": {
    "version": [
@@ -111085,8 +111414,8 @@
     "projectile",
     "treemacs"
    ],
-   "commit": "aa3f4547c3cb32b0b6b25bfab215228d9d848162",
-   "sha256": "0srm2gnhakng4sfi5yz8iikbijxpfxgqjhdxwgc5sybdnn2dkqha"
+   "commit": "89ade54c0e96f1c6f6abe5c5373c46c3355c91be",
+   "sha256": "1qhxh88p20l9yhxv0w98rvb5g4ldlgzqy3034kl8jgaqfhwvr2i7"
   },
   "stable": {
    "version": [
@@ -111116,8 +111445,8 @@
     "dash",
     "treemacs"
    ],
-   "commit": "aa3f4547c3cb32b0b6b25bfab215228d9d848162",
-   "sha256": "0srm2gnhakng4sfi5yz8iikbijxpfxgqjhdxwgc5sybdnn2dkqha"
+   "commit": "89ade54c0e96f1c6f6abe5c5373c46c3355c91be",
+   "sha256": "1qhxh88p20l9yhxv0w98rvb5g4ldlgzqy3034kl8jgaqfhwvr2i7"
   },
   "stable": {
    "version": [
@@ -111325,15 +111654,15 @@
   "repo": "alphapapa/ts.el",
   "unstable": {
    "version": [
-    20210813,
-    1617
+    20220822,
+    2313
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "3fee71ceefac71ba55eb34829d7e94bb3df37cee",
-   "sha256": "1041zwlslj70rfjmpcxbib4h05rclhykr7i7pckvz7smsh4w3p2i"
+   "commit": "552936017cfdec89f7fc20c254ae6b37c3f22c5b",
+   "sha256": "18lif159zndl19ddz9rfq12l90770858yasfns21ryl1yrq3aifr"
   },
   "stable": {
    "version": [
@@ -111744,11 +112073,11 @@
   "repo": "emacs-typescript/typescript.el",
   "unstable": {
    "version": [
-    20220805,
-    2008
+    20220815,
+    1954
    ],
-   "commit": "d1123e0e96da3535a22380e9345249730e756966",
-   "sha256": "0lp2mbfzpvcr08kgk2mgrlmpzxkq4kbaj53qsv6jbkfdcbv48x3i"
+   "commit": "d79551c67ff5f2bd5f651eb411cdc66ceeb787e3",
+   "sha256": "0r57nxcwdpjckpv6lrk310p3hjivnlyfvqpfg9jd86y37bbaw8fa"
   },
   "stable": {
    "version": [
@@ -112175,8 +112504,8 @@
     20220616,
     1950
    ],
-   "commit": "6bc351c4cb49ccc7210801e6b54ecc2993289b92",
-   "sha256": "0vvz0s5jq2a9dlqbnq18mlkh4dkpp8kizkjyn7jk38npqy4syyv1"
+   "commit": "ee8a3cff8abadbfcd1b3c51e8622d32a104c99c4",
+   "sha256": "04lcbxjrclnijannx1hdkkcg6vyvm16jkns8ix89bk3sj0j3wgk0"
   },
   "stable": {
    "version": [
@@ -112930,14 +113259,14 @@
   "repo": "jwiegley/use-package",
   "unstable": {
    "version": [
-    20220809,
-    42
+    20220819,
+    553
    ],
    "deps": [
     "bind-key"
    ],
-   "commit": "e5f64cc6d9d0df3721b319eeecca1f4f49ea86a3",
-   "sha256": "1108x07jf9cfgi5wyy18v0dr6vjpssl19032q9g0vci5mpi5k123"
+   "commit": "e2d173b1200865a9efd5c2066831a230497582c0",
+   "sha256": "1m5987l96xlpxz0aiczc1nifrsjh33z9z7biryb47khdgizhy931"
   },
   "stable": {
    "version": [
@@ -112969,8 +113298,8 @@
     "key-chord",
     "use-package"
    ],
-   "commit": "e5f64cc6d9d0df3721b319eeecca1f4f49ea86a3",
-   "sha256": "1108x07jf9cfgi5wyy18v0dr6vjpssl19032q9g0vci5mpi5k123"
+   "commit": "e2d173b1200865a9efd5c2066831a230497582c0",
+   "sha256": "1m5987l96xlpxz0aiczc1nifrsjh33z9z7biryb47khdgizhy931"
   },
   "stable": {
    "version": [
@@ -113032,8 +113361,8 @@
     "system-packages",
     "use-package"
    ],
-   "commit": "e5f64cc6d9d0df3721b319eeecca1f4f49ea86a3",
-   "sha256": "1108x07jf9cfgi5wyy18v0dr6vjpssl19032q9g0vci5mpi5k123"
+   "commit": "e2d173b1200865a9efd5c2066831a230497582c0",
+   "sha256": "1m5987l96xlpxz0aiczc1nifrsjh33z9z7biryb47khdgizhy931"
   },
   "stable": {
    "version": [
@@ -113119,8 +113448,8 @@
     20220704,
     700
    ],
-   "commit": "6473227e4e26896db099d54bd2ba1d05619395bc",
-   "sha256": "1mf2r3c6dhx39j5kr2nv5mc7nh99hi2bz361al0kw5r5shk0mvid"
+   "commit": "9fd4d37c3fce9d0f3743172f50ed7c4cb17b822d",
+   "sha256": "06fl5baxdylgsdfn97823ljmwyk3ly6rxirgw6wrf62qx5kz0a3i"
   },
   "stable": {
    "version": [
@@ -113898,6 +114227,36 @@
    "sha256": "0w8v0ivwq3i42mxfxk5zvlx1lz4di06dpd93j2j13ns5h46vxhc0"
   }
  },
+ {
+  "ename": "vegetative-theme",
+  "commit": "5fcab9f039aae62707ab953440dbb4a65f6964db",
+  "sha256": "1m1wgas1qfb53lfd1jbmys9x1bn4qyyi3nw211d060dmj9dggp01",
+  "fetcher": "github",
+  "repo": "emacsfodder/emacs-theme-vegetative",
+  "unstable": {
+   "version": [
+    20220822,
+    353
+   ],
+   "deps": [
+    "autothemer"
+   ],
+   "commit": "db60ce0fe327ae7e4371545179ed94483b1132a8",
+   "sha256": "1cqrrkp8dhwh73ypfhw3hzn2siy7s23kfafn61y6qgkxm2hnhj0j"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    2
+   ],
+   "deps": [
+    "autothemer"
+   ],
+   "commit": "db60ce0fe327ae7e4371545179ed94483b1132a8",
+   "sha256": "1cqrrkp8dhwh73ypfhw3hzn2siy7s23kfafn61y6qgkxm2hnhj0j"
+  }
+ },
  {
   "ename": "verb",
   "commit": "3802b91f39ef7800afd49589d398182cb191b756",
@@ -114622,11 +114981,11 @@
   "repo": "emacs-vs/vs-dark-theme",
   "unstable": {
    "version": [
-    20220703,
-    809
+    20220817,
+    733
    ],
-   "commit": "87b1b300375bb9f06f92e253c6941113b9bce5b4",
-   "sha256": "1za8p2xj5drn71xx1yvy8k96576z3rfgfcjgj4h697ldlsbz3xgi"
+   "commit": "bf0e9d763ccff2add31f441261903986f9cbc702",
+   "sha256": "02a73gnw3c92pslyis7p2yq4lz8h5pk970izvml5ifpf86raqcnq"
   },
   "stable": {
    "version": [
@@ -114645,11 +115004,11 @@
   "repo": "emacs-vs/vs-light-theme",
   "unstable": {
    "version": [
-    20220703,
-    806
+    20220817,
+    737
    ],
-   "commit": "af9c8ee7e99ec4ffb20d15512efafc49d509f5db",
-   "sha256": "1cvvhckf3s21v7bs20jgza57dazm6ck6k8lzlmj6f3fmhif27hvx"
+   "commit": "38c45512dc74b1221ad3364c560c2eb65ced8ff4",
+   "sha256": "0ydzsfbq4mkfmah4h6n4mb48f0pzfdjflqhrza5sniymgjw2mv56"
   },
   "stable": {
    "version": [
@@ -114722,11 +115081,11 @@
   "repo": "akermu/emacs-libvterm",
   "unstable": {
    "version": [
-    20220613,
-    1614
+    20220822,
+    1158
    ],
-   "commit": "3155a477b43c1567d754768f5be79296440ebaf8",
-   "sha256": "1pki7ih33n09k0q23053xc6vwn9gcvas91g3z5y19b9c5nr9b1sr"
+   "commit": "f104e3a11c9ff33ccc0e086cffaadc9549e9e8b1",
+   "sha256": "1pcqj1w3gi5bqwwb45z30zmhd2klrq76w1vbxf7l9kq9j5m590x9"
   }
  },
  {
@@ -114737,14 +115096,14 @@
   "repo": "jixiuf/vterm-toggle",
   "unstable": {
    "version": [
-    20220606,
-    1524
+    20220820,
+    1608
    ],
    "deps": [
     "vterm"
    ],
-   "commit": "02519323aa0a2e6af641cd205b230f48a04a5ca3",
-   "sha256": "15na73bil1kfyg3915d1gm7lsl6k4p81x7ybwr79lx8qpw9rlqvg"
+   "commit": "b94522e3a4ddaae098f4711aadce675e891cdec8",
+   "sha256": "1glzc23mvfn84h3v8pqpncm67xljxvpn04qkjrzpw982lwgi6bjz"
   }
  },
  {
@@ -114980,11 +115339,11 @@
   "repo": "emacs-w3m/emacs-w3m",
   "unstable": {
    "version": [
-    20220805,
-    157
+    20220823,
+    543
    ],
-   "commit": "a8e2e5c7b7576afd7b097b40c6ca39e5717f97a5",
-   "sha256": "0vqq69jkx11d8m9g9v2m4zvpq3khkdhvgzvpcszvic4fvaa65jpc"
+   "commit": "e185b54d13fb7eac7d045daf6a83731d9ef79231",
+   "sha256": "0mbv68g1q98dysjvhdxwf3gcwwmihy6ni3b4r4kz6klyfr2jwqim"
   }
  },
  {
@@ -115491,11 +115850,11 @@
   "repo": "fxbois/web-mode",
   "unstable": {
    "version": [
-    20220615,
-    602
+    20220820,
+    1935
    ],
-   "commit": "7b5459f58c381f31eed257480b000a9a46209094",
-   "sha256": "054jawhk1cd3bjr6b320bmbjkmpx3mbp7fyn9l20gm4h5sjs4y70"
+   "commit": "de9dfa3ac3cd54e6acb4f9d9d1343f8d4eabd363",
+   "sha256": "0rwifqcn1m5s82vqpi0jk9zx0vz2i2bj5m5jjc1grkgkfhf2psr8"
   },
   "stable": {
    "version": [
@@ -115732,20 +116091,20 @@
   "repo": "xgqt/emacs-websearch",
   "unstable": {
    "version": [
-    20220809,
-    1338
+    20220823,
+    42
    ],
-   "commit": "362bf974532e01c31d4abb340ed3f749da385175",
-   "sha256": "104ajdhxm9hsc7zrs1lxzqscnlnd01vs7s7y72fb0n03f5jyg853"
+   "commit": "9336601462ce29822e6aa14db01d923a4bd1c6ef",
+   "sha256": "0vwsi1ibmw4947bm7c1yz6jvgphilh7039akckfknc6dpacic2r6"
   },
   "stable": {
    "version": [
-    1,
+    2,
     0,
     0
    ],
-   "commit": "c20c42177ee9268ac29dc00ab6533719ad5c59bc",
-   "sha256": "104ajdhxm9hsc7zrs1lxzqscnlnd01vs7s7y72fb0n03f5jyg853"
+   "commit": "a39858c0b81817e3defd7b02583287a4d020bc25",
+   "sha256": "0vwsi1ibmw4947bm7c1yz6jvgphilh7039akckfknc6dpacic2r6"
   }
  },
  {
@@ -116054,11 +116413,11 @@
   "repo": "justbur/emacs-which-key",
   "unstable": {
    "version": [
-    20220518,
-    1941
+    20220811,
+    1616
    ],
-   "commit": "1ab1d0cc88843c9a614ed3226c5a1070e32e4823",
-   "sha256": "0i4wxihcly3i8pgmw1gv7lriqcyis9q476akvwrdgjwxnn2gmk0w"
+   "commit": "8093644032854b1cdf3245ce4e3c7b6673f741bf",
+   "sha256": "1s2c7jdkgxq4rajd1c2n6bkmds7xgkmff1849nviixqsdxxcb0mf"
   },
   "stable": {
    "version": [
@@ -116825,14 +117184,14 @@
   "repo": "magit/with-editor",
   "unstable": {
    "version": [
-    20220608,
-    1017
+    20220810,
+    1159
    ],
    "deps": [
     "compat"
    ],
-   "commit": "cfcbc2731e402b9169c0dc03e89b5b57aa988502",
-   "sha256": "02kdsksjn76g4fcqxnidzdy1zql25650fpdjjsx2ccdnbyj9fqax"
+   "commit": "1d5860cfd05d6805018bd071b8f9b56493ba11c6",
+   "sha256": "1h6ddc9jkhk77yncfzk4pz14idci8a06lc8hl4ipcp9mcdrjikzb"
   },
   "stable": {
    "version": [
@@ -116852,11 +117211,11 @@
   "repo": "twlz0ne/with-emacs.el",
   "unstable": {
    "version": [
-    20200210,
-    1543
+    20220814,
+    444
    ],
-   "commit": "9f99bec56f87e53deb9f33b364eda77677a17eb9",
-   "sha256": "0ay860skpnbv6a8xid0hhz9vx33ks2vkdicvpm3a4qngp932jvnp"
+   "commit": "fb9ef454a4bb2d6de3415807b4858a20a9cc0dad",
+   "sha256": "0dldr2m3lhg68xx6bznkyi2kjfpgbqn849cbh3sdi8njp829vbqb"
   }
  },
  {
@@ -117577,11 +117936,11 @@
   "repo": "jobbflykt/x509-mode",
   "unstable": {
    "version": [
-    20220705,
-    757
+    20220819,
+    541
    ],
-   "commit": "49fbab6166d03e5d4c8b856de6ef04b99ba16eb4",
-   "sha256": "0kjfrqavz76mbiabzl01hywgjgfrn86a28y86kh01dd7f9njll97"
+   "commit": "a2ec552b454c22f027da5acc44f20f51a531e2e5",
+   "sha256": "0rxcyvckmwblr44pd7jnxsf8b60zrgnrmryvflnkl79cn2zpdyf9"
   }
  },
  {
@@ -117704,8 +118063,8 @@
   "repo": "dandavison/xenops",
   "unstable": {
    "version": [
-    20220421,
-    1320
+    20220821,
+    1111
    ],
    "deps": [
     "aio",
@@ -117715,8 +118074,8 @@
     "f",
     "s"
    ],
-   "commit": "a2c685b3bb2257da49af771caa02325aa41fa699",
-   "sha256": "12iy5fk3vz4rfyw848nb9dnnc4l338s9wm981w17k73wf37gnv89"
+   "commit": "4d75c1cd5ee7afba62af3a39a1f43432b295c29c",
+   "sha256": "11sxypdpf31hmimskqqg9fd6qnycmx9wr2274ghws9l7mn20df60"
   }
  },
  {
@@ -118425,8 +118784,8 @@
    "deps": [
     "yaml"
    ],
-   "commit": "3e698c625c716a1f85e64b9b839241cb56f0db92",
-   "sha256": "0c0p07g6zjpfnmac368iigw63zl7fylxawx8rbmcwzkb5yrbq4xq"
+   "commit": "4f2b032a75871b1ece2c465ca41fd54e615e4d25",
+   "sha256": "070fj01kw672cnmj1mcgzdn2zc63vrnj5d9whzclxssgrmrbs462"
   },
   "stable": {
    "version": [
@@ -118541,8 +118900,8 @@
     20220317,
     935
    ],
-   "commit": "4c959b300ce52665c92e04e524dda5ed051c34f3",
-   "sha256": "0kb2a4hcmaczn279hbgk0jv88hsjznv1kqpkgkadszd02q53n0cl"
+   "commit": "8a9738f2d4b3454a01c755ca690cdef881f12843",
+   "sha256": "1b7cr2jvij66n3rlkicmsjnqak9ff5mfh40zgbcydc1b0ni6wvqy"
   }
  },
  {
@@ -119171,11 +119530,11 @@
   "repo": "bbatsov/zenburn-emacs",
   "unstable": {
    "version": [
-    20220710,
-    623
+    20220823,
+    442
    ],
-   "commit": "cff73bfea8deef2c97cc1ceac4b03702702c4a83",
-   "sha256": "1nj4zbf0551whlzgx4gc0p0l5223ag1rwjmjsvk08knvr14jnjm5"
+   "commit": "2db3a34f50ec4dd6e2cae92bab639ccfc742b3cc",
+   "sha256": "1iqshfkf4xchymmf340bdh6vl555z50l2wd3r3g063gf03vxsr5a"
   },
   "stable": {
    "version": [
@@ -119543,14 +119902,14 @@
   "repo": "ymherklotz/emacs-zettelkasten",
   "unstable": {
    "version": [
-    20220727,
-    1137
+    20220819,
+    2351
    ],
    "deps": [
     "s"
    ],
-   "commit": "edba7bcfdc054ad0ff1952bb525f5709a687db25",
-   "sha256": "06rb7frgw1vja7azsd9cxzkbvlr7xpzapgqypsc777szncz06xhi"
+   "commit": "505fd41dea012e743962c3a376c1e63e7a1e127e",
+   "sha256": "13pf2ygyizqk3axfl7s246an9w1ih38jq1knzy5f4qn2pf5k2zjs"
   },
   "stable": {
    "version": [
@@ -119660,11 +120019,11 @@
   "repo": "localauthor/zk",
   "unstable": {
    "version": [
-    20220722,
-    1626
+    20220820,
+    1139
    ],
-   "commit": "d997b13e7a03f7c3c7411183641bd0dc89526ec9",
-   "sha256": "04nqd7mhv8s2sp68vk14x4p9gmw4z9gayvyl5zl5ilv1zlchkiwv"
+   "commit": "843e33acaa8e0a2caa8cd5fbbcc7ab66693efe06",
+   "sha256": "08ijhxd45gv4glfihv8m6r12ypjmr4gdfpyi09lyn7j3jw2m1wqp"
   },
   "stable": {
    "version": [
@@ -119683,14 +120042,14 @@
   "repo": "localauthor/zk",
   "unstable": {
    "version": [
-    20220723,
-    1824
+    20220821,
+    1327
    ],
    "deps": [
     "zk"
    ],
-   "commit": "d997b13e7a03f7c3c7411183641bd0dc89526ec9",
-   "sha256": "04nqd7mhv8s2sp68vk14x4p9gmw4z9gayvyl5zl5ilv1zlchkiwv"
+   "commit": "843e33acaa8e0a2caa8cd5fbbcc7ab66693efe06",
+   "sha256": "08ijhxd45gv4glfihv8m6r12ypjmr4gdfpyi09lyn7j3jw2m1wqp"
   },
   "stable": {
    "version": [
@@ -119712,15 +120071,15 @@
   "repo": "localauthor/zk-luhmann",
   "unstable": {
    "version": [
-    20220713,
-    1653
+    20220820,
+    1643
    ],
    "deps": [
     "zk",
     "zk-index"
    ],
-   "commit": "566fa6a5933455a3f42f700bc91f9f9958878861",
-   "sha256": "15h28v1aljbwril0mx5swk6vy0972qymxiki2y7a6wsczx252zrh"
+   "commit": "304536486ccae8129dd681265d199062f2026891",
+   "sha256": "1b4nmf7dicp11hn7sp0p1j5wg5fix9fg32wky29wgr8p3qsnr9wl"
   }
  },
  {
