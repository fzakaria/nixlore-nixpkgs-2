From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] melpa-packages: updated 2023-08-26 (from overlay)
Date: Sat, 26 Aug 2023 13:36:56 +0000
Message-ID: <251596.patch.1301f973f471@nixpkgs.nixlore.dev>
In-Reply-To: <251596@nixpkgs.nixlore.dev>
References: <251596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251596/commits/1301f973f471db09255333a9651659eda7d34731
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/recipes-archive-melpa.json | 3629 ++++++++++-------
 1 file changed, 2133 insertions(+), 1496 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index e7800bd4a0d6f..24c5203e7fea7 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -31,11 +31,11 @@
   "repo": "willvaughn/emacs-0x0",
   "unstable": {
    "version": [
-    20230528,
-    1625
+    20230823,
+    2214
    ],
-   "commit": "09cdeda5ed91a03f26b2aedab3b75812edd1ee8d",
-   "sha256": "1y1fqn4a5qkiz74qixdbzx6qvmhfp8v4fbqj54pz72a7i5xp87h6"
+   "commit": "04f95142b25d8bb701f239539176df6617dcd982",
+   "sha256": "0vj9vrfkgm7plp5mvq22fm9sln11j9763g3wd2w6c82rlsk6dhva"
   }
  },
  {
@@ -64,11 +64,11 @@
   "url": "https://hg.sr.ht/~zck/game-2048",
   "unstable": {
    "version": [
-    20200417,
-    259
+    20230809,
+    356
    ],
-   "commit": "aad4a590ea91f9a3256233b9b345e9159c6993f2",
-   "sha256": "1jd50m5w0g0yplzms4qvkxx16f7xsbm9h7sdrw1p130gbij252l3"
+   "commit": "8175ca5191175183b9522141dcb55d30673d2323",
+   "sha256": "1wv54wpmfjv3nca00nds7jhr4widcpanaa7nfgfhdw9aihqb0l0s"
   }
  },
  {
@@ -1029,30 +1029,30 @@
   "repo": "xcwen/ac-php",
   "unstable": {
    "version": [
-    20230522,
-    1329
+    20230529,
+    1404
    ],
    "deps": [
     "ac-php-core",
     "auto-complete",
     "yasnippet"
    ],
-   "commit": "4c678709e1e1f1673a83b9eb01875e457c6ca658",
-   "sha256": "01j5jz10ic67hlnrx8zdg3crswd2zc9rw5v7hyzl6548wcs48ag2"
+   "commit": "7b89fbf25360cc146aee9b2b2ca60f3462b21078",
+   "sha256": "0fmp1595v06dgmx9skxphknaagf9ds9l7ygi7lzxas1s8d05dj10"
   },
   "stable": {
    "version": [
     2,
-    4,
-    2
+    5,
+    0
    ],
    "deps": [
     "ac-php-core",
     "auto-complete",
     "yasnippet"
    ],
-   "commit": "e29075f810af73f6bf7803eebf15d96bffee7154",
-   "sha256": "08vfdp7q6x5fk2nn5dl884cyysxrl2gw8f16g7wqvf7v24jmx71d"
+   "commit": "7b89fbf25360cc146aee9b2b2ca60f3462b21078",
+   "sha256": "0fmp1595v06dgmx9skxphknaagf9ds9l7ygi7lzxas1s8d05dj10"
   }
  },
  {
@@ -1080,8 +1080,8 @@
   "stable": {
    "version": [
     2,
-    4,
-    2
+    5,
+    0
    ],
    "deps": [
     "dash",
@@ -1091,8 +1091,8 @@
     "s",
     "xcscope"
    ],
-   "commit": "e29075f810af73f6bf7803eebf15d96bffee7154",
-   "sha256": "08vfdp7q6x5fk2nn5dl884cyysxrl2gw8f16g7wqvf7v24jmx71d"
+   "commit": "7b89fbf25360cc146aee9b2b2ca60f3462b21078",
+   "sha256": "0fmp1595v06dgmx9skxphknaagf9ds9l7ygi7lzxas1s8d05dj10"
   }
  },
  {
@@ -1703,6 +1703,21 @@
    "sha256": "1y0k282nsn6y18ai8vky3yy78ay2a6lgv5lhrmh0xl0r8hydv21g"
   }
  },
+ {
+  "ename": "ada-ts-mode",
+  "commit": "f67bb3c6a2c0572e50e9f6460894e0e5bb732cd5",
+  "sha256": "12ddrdg0m7csa8kw7a6sfc7vddny711kg8cxbnhdlrplngnb6mdz",
+  "fetcher": "github",
+  "repo": "brownts/ada-ts-mode",
+  "unstable": {
+   "version": [
+    20230814,
+    1220
+   ],
+   "commit": "4fbfc5bac2aebe6c10ba27165a1d85b85ebe5f93",
+   "sha256": "11f2yxpq8xafa4z7xl3qqzwhwf4jq950v90q9hmxsm8ig8nh1wm2"
+  }
+ },
  {
   "ename": "adafruit-wisdom",
   "commit": "18483af52c26f719fbfde626db84a67750bf4754",
@@ -2960,8 +2975,8 @@
   "repo": "pythonic-emacs/anaconda-mode",
   "unstable": {
    "version": [
-    20230516,
-    2238
+    20230821,
+    2131
    ],
    "deps": [
     "dash",
@@ -2969,8 +2984,8 @@
     "pythonic",
     "s"
    ],
-   "commit": "1fd13a0f20fcc9e841e2d5c9af73c0b23f09cf39",
-   "sha256": "0wi148hgzcn3vbq2hdjjxyrxyzk29hrwfy0bzj0nmvbp4rydmjaz"
+   "commit": "9dbd65b034cef519c01f63703399ae59651f85ca",
+   "sha256": "14h0437i46hacnqi82rvc8bq3lgchhznq9ab5l49mmizq5fv25wq"
   },
   "stable": {
    "version": [
@@ -3191,6 +3206,21 @@
    "sha256": "0zjd5yid333shvjm4zy3p7zdpa09xcl96gc4wvi2paxjad6iqhwz"
   }
  },
+ {
+  "ename": "anki-editor-view",
+  "commit": "a0b6e1c0ac6f28130bb53489924ef4a0d8e17e73",
+  "sha256": "08xlpv8ybzvpg2xyp6x56636wig43z1r2fpqcrbsn7i9dfg697nr",
+  "fetcher": "gitlab",
+  "repo": "vherrmann/anki-editor-view",
+  "unstable": {
+   "version": [
+    20230807,
+    806
+   ],
+   "commit": "6ad8c6be4f44de0c33eab012e507320b732d4800",
+   "sha256": "0cq960q11lpic6zcw71z2ap80jzrzgcwwy2vwhgc1zwi8k8l9i4q"
+  }
+ },
  {
   "ename": "anki-mode",
   "commit": "fc02d06e7c7e9230e4b082923b889e1e83676263",
@@ -3703,11 +3733,11 @@
   "repo": "radian-software/apheleia",
   "unstable": {
    "version": [
-    20230527,
-    1755
+    20230812,
+    25
    ],
-   "commit": "f85b48e2eee0983acfe5b3a2684856358714ac6f",
-   "sha256": "0q6znaypd9f6lw6110cyaj9kyld9b70bgl3gyslvx3q427iwgjg0"
+   "commit": "706d6bd347b6d25a54148666ea4d33f16b3915c6",
+   "sha256": "1nmlkhnvgz80634x9g107wdcqpgkrjf20g47vwax8qqnl3rnv5hw"
   },
   "stable": {
    "version": [
@@ -4594,16 +4624,16 @@
   "repo": "jyp/attrap",
   "unstable": {
    "version": [
-    20230707,
-    1457
+    20230810,
+    808
    ],
    "deps": [
     "dash",
     "f",
     "s"
    ],
-   "commit": "1019b86f5398dadef61efc76fefe8fa8be1193a8",
-   "sha256": "0g1zfmv9v8nfkz3y3hfspvrwh64mk6v73dsclmvpaq4lhjcdva0j"
+   "commit": "bb61a4bc3d85a76e807f1ecede17031b51c8caed",
+   "sha256": "01jf1rp1inwig72j4n752cvk29c9zi5kc68mqnsj51cqga3w42xi"
   },
   "stable": {
    "version": [
@@ -4948,20 +4978,20 @@
   "repo": "emacscollective/auto-compile",
   "unstable": {
    "version": [
-    20230714,
-    16
+    20230825,
+    2030
    ],
-   "commit": "6ed8e29d23c6c91f8c98f18ff745d2475d6f6a38",
-   "sha256": "0rqyf4jz6j820jw5ky1b1phrgms48ifphk5lv02av4jsg0cvsz1q"
+   "commit": "113db4d7f546b2829fed23e2c9bcb4fdac63ff57",
+   "sha256": "1wq8kl6659yyx8gb6m95mrrqh9bjpx4y7c6injvsqil3jkaff9xv"
   },
   "stable": {
    "version": [
     1,
     8,
-    1
+    2
    ],
-   "commit": "3a255903643227c0db10ca2371c33ba9e8ec9924",
-   "sha256": "0p2znbid7a32shgh1zidrr53hv79dhw1jcjaad2aglqfqjz7a3qn"
+   "commit": "113db4d7f546b2829fed23e2c9bcb4fdac63ff57",
+   "sha256": "1wq8kl6659yyx8gb6m95mrrqh9bjpx4y7c6injvsqil3jkaff9xv"
   }
  },
  {
@@ -5339,8 +5369,8 @@
  },
  {
   "ename": "auto-indent-mode",
-  "commit": "49af78177278e7072c70fde0eaa5bb82490ebe9d",
-  "sha256": "1nk78p8lqs8cx90asfs8iaqnwwyy8fi5bafaprm9c0nrxz299ibz",
+  "commit": "890ec47013f1638d3b12f2d08118bf64c104be2b",
+  "sha256": "0x171w7vba1kny3qh1fwhnkqxmadv06pv3gq7h36ljvxa9hx8jvh",
   "fetcher": "github",
   "repo": "mattfidler/auto-indent-mode.el",
   "unstable": {
@@ -5827,11 +5857,11 @@
   "repo": "avkoval/avk-emacs-themes",
   "unstable": {
    "version": [
-    20220908,
-    1022
+    20230825,
+    922
    ],
-   "commit": "598a2a56601db1f474ed3f34a1cc4fb37921c21a",
-   "sha256": "1k8qc2hyklhbc7hjv0vpj3vwv1dszzp3xi26alz332392pls048q"
+   "commit": "abe6fd059e0a7e8fcf2eb95b16c3dfac5620b1e7",
+   "sha256": "0x98lvnkf75lf6c5vaqa6j3qi7k1p3ryf0rqq3lqgid94i2kwv3v"
   }
  },
  {
@@ -6138,26 +6168,26 @@
   "repo": "licht1stein/babashka.el",
   "unstable": {
    "version": [
-    20230704,
-    1224
+    20230808,
+    2140
    ],
    "deps": [
     "parseedn"
    ],
-   "commit": "0714564d2092d37751085ac729712f05c2bb1b91",
-   "sha256": "1gwc7acm46ii1jx86d6rnihi3ga4601nyq411zgp8rm4xj9c1xrl"
+   "commit": "1721f68ea8e34e8a6ab2759a04c1a01cedfdd319",
+   "sha256": "0yjqwshwhcfylajfsks1xvkgqarcnlhwfdy3i587jdw799434vb0"
   },
   "stable": {
    "version": [
     1,
     0,
-    5
+    6
    ],
    "deps": [
     "parseedn"
    ],
-   "commit": "0cf130ce8427e17389d5741ef7952c4c8334d928",
-   "sha256": "08ryg66kmj3l9yc3527sjyln5irs49x9ccsf1y64h2adgkbn58qr"
+   "commit": "1721f68ea8e34e8a6ab2759a04c1a01cedfdd319",
+   "sha256": "0yjqwshwhcfylajfsks1xvkgqarcnlhwfdy3i587jdw799434vb0"
   }
  },
  {
@@ -7781,27 +7811,48 @@
   }
  },
  {
-  "ename": "binky-mode",
-  "commit": "c83e9c76261a7de6a41ba93782a52f912120ea75",
-  "sha256": "0b6p43blrdb28czqxj4ykj8zbq6jix49g7rsig3c6dn7cj4rqzxv",
+  "ename": "binky",
+  "commit": "4e4f21a42809d6f8ab4eec7479a2cfffc3d9cf32",
+  "sha256": "1vac13hnwczqx9cx1xm8j7nzy9x5jfp7f9kz3pkairagrf7dm3yb",
   "fetcher": "github",
-  "repo": "liuyinz/binky-mode",
+  "repo": "liuyinz/binky.el",
   "unstable": {
    "version": [
-    20230729,
-    1330
+    20230826,
+    340
    ],
-   "commit": "150f65c408f791f8a8526f6c4666dcbbbea3e219",
-   "sha256": "0dp3zj0dk46df3qc7dy05k822w2dnj147chvz387ldk94rqnmsb0"
+   "commit": "a7850d15a8c516f62e58d5e54c339a8c5e8cd0d4",
+   "sha256": "1ynnj9x3zp9h7hq7x7ygmwz93a05iqm2m36fb05s357rladkaxvd"
   },
   "stable": {
    "version": [
     1,
     2,
-    1
+    2
    ],
-   "commit": "466699c923e9b7035ed8d5b45e2abec96838ae8f",
-   "sha256": "0l8zppilkwin4ww73d66nw6a2hchj05cnv2q0vczw49b7zqikyh9"
+   "commit": "517cf094751004bee43f29a35939075b7555abca",
+   "sha256": "1rw84gfyzl70xmkxxakl1527ifpdnn6cdjknkis0s9pdp4ix7kvm"
+  }
+ },
+ {
+  "ename": "biome",
+  "commit": "c5ac1eae36f6ec7aeeca2e5a829f05e9660b3e5d",
+  "sha256": "0qmzymfw8ysq0dvi70y0b5mdi3njik92k0bxwd8710mqn3kq4hpa",
+  "fetcher": "github",
+  "repo": "SqrtMinusOne/biome",
+  "unstable": {
+   "version": [
+    20230819,
+    1424
+   ],
+   "deps": [
+    "compat",
+    "ct",
+    "request",
+    "transient"
+   ],
+   "commit": "fc52a2b7ac1a08050499c5eb378d012cd26d0856",
+   "sha256": "1099abqa7vwx0g9vna3rq8f02k7k3kx6w7kx0rcfwsiscqlklc52"
   }
  },
  {
@@ -7978,11 +8029,11 @@
   "repo": "pythonic-emacs/blacken",
   "unstable": {
    "version": [
-    20230224,
-    1336
+    20230821,
+    1738
    ],
-   "commit": "1e80b970b130d5c33031f2539c89eb2f13da2572",
-   "sha256": "0v3ny3mrnx4b1aghg7nk62hgvv6qm7lbagh7p07hysf9m1241pcg"
+   "commit": "15084b386561cd3672e9fc8cdce4647b60693111",
+   "sha256": "1a6is65q13jvzzlnvb8rmkss9akvrr8z8aa9sjixpqisia70xlz8"
   },
   "stable": {
    "version": [
@@ -8002,11 +8053,11 @@
   "repo": "gdonald/blackjack-el",
   "unstable": {
    "version": [
-    20230715,
-    1645
+    20230821,
+    41
    ],
-   "commit": "af909a17285c3e570b6f8703518ff1f18c8bf421",
-   "sha256": "12lqhnidfbm0jldpi6v923l1mp4q2w2pykjiqjj2v8jvn4nv88yw"
+   "commit": "7f9072630a159b59a146346b5dae24ab8fb5f290",
+   "sha256": "1wnm2v9cv0idyks8q6qrxrsby0adpap5ywy9ab602jjidf6ajxm4"
   },
   "stable": {
    "version": [
@@ -8378,6 +8429,42 @@
    "sha256": "0lmqrcy80nw6vmf81kh6q39x8pwhzrj6lbk31xpl8mvwnpqaykmn"
   }
  },
+ {
+  "ename": "boa-ide",
+  "commit": "aa6e5983d110dbc1dda2c8b63158acc5011727fd",
+  "sha256": "176bkgz6im2rdm5yb4wgdahk0clzf3lwgdh129rw6f6zcxhj3182",
+  "fetcher": "github",
+  "repo": "boalang/syntax-highlight",
+  "unstable": {
+   "version": [
+    20230813,
+    2036
+   ],
+   "deps": [
+    "boa-mode",
+    "json-mode",
+    "json-snatcher",
+    "project"
+   ],
+   "commit": "e1f960ada937be747ea2ec302bea155092e5c06b",
+   "sha256": "1ncnk58whrjrkg2xx9x54q33zs55ilnj0wrcjpj9rd6nrrg1arqi"
+  }
+ },
+ {
+  "ename": "boa-mode",
+  "commit": "aa6e5983d110dbc1dda2c8b63158acc5011727fd",
+  "sha256": "0s57g4z1fxqa8ip1lnnb4ykg09f6i80j77wvl7mx1sxgf9g5rjdj",
+  "fetcher": "github",
+  "repo": "boalang/syntax-highlight",
+  "unstable": {
+   "version": [
+    20230730,
+    2216
+   ],
+   "commit": "892f2a33ef95db9f19b45deb8309652534f91efd",
+   "sha256": "1wwnfxr3rp0q5sf0921ljmq4gcb4qkfxlm1zp4y9skqdr7m20zrn"
+  }
+ },
  {
   "ename": "bog",
   "commit": "19fd0bf2f8e52c79120c492a6dcabdd51b465d35",
@@ -8559,16 +8646,16 @@
   "repo": "jyp/boon",
   "unstable": {
    "version": [
-    20230720,
-    1235
+    20230815,
+    905
    ],
    "deps": [
     "dash",
     "expand-region",
     "multiple-cursors"
    ],
-   "commit": "75b30ef8703efb9ffba12e92685ad82e3ab55962",
-   "sha256": "1866m1zy3hm8rcmc74zxmd6xcb4jwwl9znklgs3xxdb87si86hls"
+   "commit": "ea3b39b6920959d8cb87698087912ab1ab9f90b3",
+   "sha256": "192zby67j34zfxbpgi7n5m6rkb8r2yzma5b46hy0pfm0sy3pyqyf"
   },
   "stable": {
    "version": [
@@ -8664,10 +8751,10 @@
    "version": [
     2,
     2,
-    0
+    1
    ],
-   "commit": "7113961cbd139bd0c2122a92cc41331dbabf45a8",
-   "sha256": "0vv2gaav1m4z2xdk0k3ragmv4kcnzv7p3v97lkjl1wbfmk5nhz07"
+   "commit": "537ffcb2e1be043ddc24706d04e711fa58648f89",
+   "sha256": "1blni7kjskg6y9ycvhwq3srfvh891xhfnjbh5h2zl0pb5szpllqi"
   }
  },
  {
@@ -9416,8 +9503,8 @@
   "repo": "alphapapa/bufler.el",
   "unstable": {
    "version": [
-    20221031,
-    1852
+    20230810,
+    1721
    ],
    "deps": [
     "dash",
@@ -9426,8 +9513,8 @@
     "map",
     "pretty-hydra"
    ],
-   "commit": "bf5fdccbae6bb6dc51e31dc282805e32bb41e412",
-   "sha256": "142ql507mb7w6l3mr1y4914znnikab5vh8sm2q35pfvka383k1r7"
+   "commit": "505784d20927f8f880746341b7d9e43ac455fe56",
+   "sha256": "16b3n6dwbzr5bbff9b980v3fqgm5bzilyg7dra51cv5cgz6sbcmc"
   },
   "stable": {
    "version": [
@@ -10324,8 +10411,8 @@
   "repo": "chenyanming/calibredb.el",
   "unstable": {
    "version": [
-    20230118,
-    954
+    20230809,
+    927
    ],
    "deps": [
     "dash",
@@ -10335,8 +10422,8 @@
     "s",
     "transient"
    ],
-   "commit": "0ea8ccc41bbf4c6d105d9d2eddffa25d040f0e8d",
-   "sha256": "1dha52nv0gscy4bp1z5z40l15nzqbpl0frgjx08i7mbzf55a3nlv"
+   "commit": "588039aeb471c0bdabea36dab5e1c37441d38fed",
+   "sha256": "1kvnyc3gz6p8l0ssf9cqb9iwyf7wl3df9gnz9dp00v2hvx797y63"
   },
   "stable": {
    "version": [
@@ -10503,25 +10590,25 @@
   "repo": "minad/cape",
   "unstable": {
    "version": [
-    20230713,
-    1735
+    20230820,
+    1609
    ],
    "deps": [
     "compat"
    ],
-   "commit": "5b28cd43f2efa19dbf5053f164cce622a4b5bdae",
-   "sha256": "1kpyvl0c2v49b1d0lnvqi9pa20ry9889dncrqmg7h6ns5m0886rj"
+   "commit": "4645762f1acfa7203f587e5757d60483e7c04e4a",
+   "sha256": "1jaqzv7c656q5s6mvfwijsim7ds26hfbyrjd2vas1h0xfqrxppfd"
   },
   "stable": {
    "version": [
     0,
-    16
+    17
    ],
    "deps": [
     "compat"
    ],
-   "commit": "c8e3a75f2b1096fbb09c9f4b3f60ab1fdcfee13b",
-   "sha256": "1dvqfi41bkw1bi930kjww1yjrdmpk86ji9p7spa8dd0lrc3fh2c7"
+   "commit": "7bec22b26be62bc0dab0c2a1ba6bc4b33fcabba1",
+   "sha256": "1kzhiffzv20rwjcx0iywj39hxibw0wga9ck77yam9xv7ips2mav4"
   }
  },
  {
@@ -10542,10 +10629,10 @@
    "version": [
     1,
     0,
-    0
+    1
    ],
-   "commit": "928c8390d4d562bd32dc79a42eb64e9bdba572d8",
-   "sha256": "0fkkzxhn05sa0h0sdkm77gza07jagg6r3vq4w1jaiklfswjwbd1l"
+   "commit": "c7f810a76ca88ff28613fa165927e0269255aab0",
+   "sha256": "14fmiki4hlrxfah1j5qmlfpi2pjjn2ppzgnsk00yarhc8y58kfv6"
   }
  },
  {
@@ -10880,11 +10967,11 @@
   "repo": "catppuccin/emacs",
   "unstable": {
    "version": [
-    20230711,
-    1235
+    20230812,
+    31
    ],
-   "commit": "73f3e90de767a72444db424d3a10ba18b57ac1be",
-   "sha256": "0iawvp4pwxbnqyd6wpdawx9y5awz0pn16mz8a19kblvay412fyga"
+   "commit": "7bd297677be5fbcffbbcbacbb1b47a0866b22339",
+   "sha256": "0bm9bk3v8fimmidfkq9h3l6p7sr51qq3aklrpbzjw3fbl7hlsy8g"
   },
   "stable": {
    "version": [
@@ -10948,11 +11035,11 @@
   "repo": "Titan-C/cardano.el",
   "unstable": {
    "version": [
-    20230606,
-    1150
+    20230810,
+    1653
    ],
-   "commit": "cf85424b305e8f89debb756dc67eebc84639f711",
-   "sha256": "09649ahqjp8kgi89s93qfqz3f27sf28qdmd8nyramz1yppklfia2"
+   "commit": "ba624ad3f8b726bee1d8dcb0a2a9e2b658bb4c9b",
+   "sha256": "09i7lvdjv947d1w16hxv5vskvvx4vrnv9spv808x618qd5nldls2"
   }
  },
  {
@@ -10993,15 +11080,15 @@
   "repo": "emacs-lsp/emacs-ccls",
   "unstable": {
    "version": [
-    20230111,
-    1754
+    20230815,
+    731
    ],
    "deps": [
     "dash",
     "lsp-mode"
    ],
-   "commit": "29d231590fad39b4d658d9262859e60669edb9b0",
-   "sha256": "09a4hs80577mliqlb9ahgz3kc3xvr9kpw9qvlv7cycd4x56ngy0k"
+   "commit": "47f8caa374f38eba7d557f61aac000164387a33f",
+   "sha256": "0l699zav5211ac1w0jbag1x6fb4dcfpwkrinlplzyqswjji1qv00"
   }
  },
  {
@@ -11042,11 +11129,11 @@
   "repo": "cdominik/cdlatex",
   "unstable": {
    "version": [
-    20230709,
-    1511
+    20230823,
+    631
    ],
-   "commit": "a0153ef8898b0604be5e690de02a37cad56d3f17",
-   "sha256": "1hs0f0sql36afpp3mfkzcxb1m8b7mswdjsfpl9m7gypmywj5a2jv"
+   "commit": "9177058889e2dc985737006bf019d94d63074f13",
+   "sha256": "0kkcbcag2wswwp3izf54qgwfvizzx01y47kyrflglavl1z5hclfc"
   },
   "stable": {
    "version": [
@@ -11492,11 +11579,11 @@
   "repo": "GrammarSoft/cg3",
   "unstable": {
    "version": [
-    20230804,
-    1037
+    20230816,
+    1122
    ],
-   "commit": "c22f5572c0946b0d21f4d489308ea0ce9f305ea0",
-   "sha256": "0lz98f5lic1wlbwdj8j85kgsjrsbbmy61q9cqn2bjki272bcfzjf"
+   "commit": "611ffa634c5af98843fa9477bcc5d6ee657da9f1",
+   "sha256": "0pvj137xmdgb41pl87ws1842nlkhhfpwlzvk2ch2xf9s7xs7f43s"
   },
   "stable": {
    "version": [
@@ -11663,14 +11750,14 @@
   "repo": "xenodium/chatgpt-shell",
   "unstable": {
    "version": [
-    20230806,
-    1418
+    20230807,
+    1640
    ],
    "deps": [
     "shell-maker"
    ],
-   "commit": "c5f470a182027b6afde3e39558837e22c7fe282a",
-   "sha256": "0249xpryafjsp9ghacshkqiw0nf56adl60aqhnpcy5wza5mkm516"
+   "commit": "b2e46cfa69d7cc514b5c2f9a31c1ca63a8bdea1d",
+   "sha256": "058ir6pfd4jzswry9rap161rz15f59k8d1zxxwbkm9ixisqkldby"
   }
  },
  {
@@ -12055,14 +12142,14 @@
   "repo": "breatheoutbreathein/chordpro-mode.el",
   "unstable": {
    "version": [
-    20230725,
-    1841
+    20230821,
+    750
    ],
    "deps": [
     "compat"
    ],
-   "commit": "e0e0840fdce7bc689a3233545d43cc4776822563",
-   "sha256": "1v82yablsi7ywri40gkyvx3ly3kz5jxxalgj3cqr2b9vphngn0w6"
+   "commit": "819a0913ca7967d4069f02fbfb24654352cb2a89",
+   "sha256": "18qdiz1kfwi1kf436hz82zdgi2l94h7y5lkpb21z2948hrw38a6d"
   },
   "stable": {
    "version": [
@@ -12286,8 +12373,8 @@
   "repo": "clojure-emacs/cider",
   "unstable": {
    "version": [
-    20230804,
-    1656
+    20230825,
+    1358
    ],
    "deps": [
     "clojure-mode",
@@ -12298,8 +12385,8 @@
     "spinner",
     "transient"
    ],
-   "commit": "eedbab26684cb1ce01a940b5b0da9ff78aeb4eac",
-   "sha256": "02xm1d80z91mmg1l8pgfb4grfp7bfjk0lqsgrw35gfc49x5lf47r"
+   "commit": "253c22f420199ce1eb9abb104ac4222d0098bca9",
+   "sha256": "1yykzg6hv1qscmla4cvw2ndpwg2qain3lgf07wygjxz0a8i91s0x"
   },
   "stable": {
    "version": [
@@ -12832,19 +12919,20 @@
   "repo": "akater/elisp-cl-format",
   "unstable": {
    "version": [
-    20210831,
-    530
+    20230818,
+    1726
    ],
-   "commit": "ad1a4fb6bc91e65ea90bcf6792cc5a1be5380f9d",
-   "sha256": "10z53j111wvgy0fbnxm3mpc9an75dblvy5zkq9733vjliycbbgv4"
+   "commit": "42b662d27eefa458c1a39bea1836d6ada740b863",
+   "sha256": "0z6mia20xs42i176i9d5zn8p5911bs8ibwhag8a9znwcg30kh2r1"
   },
   "stable": {
    "version": [
     1,
-    2
+    2,
+    1
    ],
-   "commit": "ad1a4fb6bc91e65ea90bcf6792cc5a1be5380f9d",
-   "sha256": "10z53j111wvgy0fbnxm3mpc9an75dblvy5zkq9733vjliycbbgv4"
+   "commit": "42b662d27eefa458c1a39bea1836d6ada740b863",
+   "sha256": "0z6mia20xs42i176i9d5zn8p5911bs8ibwhag8a9znwcg30kh2r1"
   }
  },
  {
@@ -12902,14 +12990,14 @@
   "repo": "emacsmirror/clang-format",
   "unstable": {
    "version": [
-    20191106,
-    950
+    20230809,
+    2200
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "e48ff8ae18dc7ab6118c1f6752deb48cb1fc83ac",
-   "sha256": "1l64r9rr59g26mlph6r8pkn8vzadmh3mh8gvv398kz8skayfa55f"
+   "commit": "bce0bb4ca17ecb6e6927074920945cef2a78f5b6",
+   "sha256": "1v99876wi8kld5wc7nhmm7gmp36i29x21y9mjzi4mq5zq2kqlpr6"
   }
  },
  {
@@ -13073,11 +13161,11 @@
   "repo": "llaisdy/clingo-mode",
   "unstable": {
    "version": [
-    20220502,
-    2020
+    20230825,
+    1941
    ],
-   "commit": "cf56ce6b5c50506f6cea27e1dde0441dd8d15ee9",
-   "sha256": "1v3q3zhx7vf81dkyr2z8ljw8as4c8zcycinhx915aqjj85d923h7"
+   "commit": "8ea6ab5fa7dca439ec0e1dca8f3cdf7ace43390d",
+   "sha256": "0n13i8xkwz6r42qmd7id4bbzhj0q3lnsrvq0hl6y22c1awqi9dr7"
   },
   "stable": {
    "version": [
@@ -13159,14 +13247,14 @@
   "repo": "Fuco1/clippy.el",
   "unstable": {
    "version": [
-    20230118,
-    1924
+    20230822,
+    1348
    ],
    "deps": [
     "pos-tip"
    ],
-   "commit": "85aec3129ff17f71ea4541cfadbb7b56b31a7474",
-   "sha256": "0zx45rlsj184v4gshnzpqzdmyl9g541z70jhhw0rj8im62pnnrbi"
+   "commit": "1e764902b3e9dbb11d5f02bc36c3b7ff4275f528",
+   "sha256": "1bc3a58xxvp9mjna47pcfnzk9h8akjwjn6jjlm2nsllmznzwa3pg"
   }
  },
  {
@@ -13363,8 +13451,8 @@
  },
  {
   "ename": "clmemo",
-  "commit": "e98b438990dc0dbda264fb4bf7a3237a2661baab",
-  "sha256": "03qa79ip0gqinj1kk898lcvixk98hf6gknz0yc2fnqcrm642k2vs",
+  "commit": "890ec47013f1638d3b12f2d08118bf64c104be2b",
+  "sha256": "1gg2ny2jdz58qkpp2idvh727crrvwk3007zr9mxl4b9kz1xfxbnn",
   "fetcher": "github",
   "repo": "ataka/clmemo",
   "unstable": {
@@ -13566,20 +13654,20 @@
   "repo": "clojure-emacs/clojure-mode",
   "unstable": {
    "version": [
-    20230626,
-    715
+    20230823,
+    1720
    ],
-   "commit": "0e62583b5198f71856e4d7b80e1099789d47f2ed",
-   "sha256": "1gzr506mj2w8jigvdpsmp9jm4kb5k5v076wda2jz5dpbw4jgj5ms"
+   "commit": "192a46653fdc27601905f97a044d47764fee1f4e",
+   "sha256": "03j44n8nj5wc1rvk3pv96wjl3fwindqadwq0w8l6g6ajjs9lz3l6"
   },
   "stable": {
    "version": [
     5,
     16,
-    1
+    2
    ],
-   "commit": "0e62583b5198f71856e4d7b80e1099789d47f2ed",
-   "sha256": "1gzr506mj2w8jigvdpsmp9jm4kb5k5v076wda2jz5dpbw4jgj5ms"
+   "commit": "dae21f8807c80297b9d69aefac4c3864c56d50af",
+   "sha256": "0axqdzq4rjjxsxx4b8n2g2gf82wrznbzdilp2kv831wyl33z29mk"
   }
  },
  {
@@ -13590,26 +13678,26 @@
   "repo": "clojure-emacs/clojure-mode",
   "unstable": {
    "version": [
-    20230626,
-    715
+    20230823,
+    1720
    ],
    "deps": [
     "clojure-mode"
    ],
-   "commit": "0e62583b5198f71856e4d7b80e1099789d47f2ed",
-   "sha256": "1gzr506mj2w8jigvdpsmp9jm4kb5k5v076wda2jz5dpbw4jgj5ms"
+   "commit": "192a46653fdc27601905f97a044d47764fee1f4e",
+   "sha256": "03j44n8nj5wc1rvk3pv96wjl3fwindqadwq0w8l6g6ajjs9lz3l6"
   },
   "stable": {
    "version": [
     5,
     16,
-    1
+    2
    ],
    "deps": [
     "clojure-mode"
    ],
-   "commit": "0e62583b5198f71856e4d7b80e1099789d47f2ed",
-   "sha256": "1gzr506mj2w8jigvdpsmp9jm4kb5k5v076wda2jz5dpbw4jgj5ms"
+   "commit": "dae21f8807c80297b9d69aefac4c3864c56d50af",
+   "sha256": "0axqdzq4rjjxsxx4b8n2g2gf82wrznbzdilp2kv831wyl33z29mk"
   }
  },
  {
@@ -13682,20 +13770,20 @@
   "repo": "clojure-emacs/clojure-ts-mode",
   "unstable": {
    "version": [
-    20230805,
-    1336
+    20230825,
+    147
    ],
-   "commit": "2d78f6be4f37196ae3a22c51ce2b39f126f003ee",
-   "sha256": "1cr3l34hsz45p7y08ca8kkj5kpac0paxiyvkg5mi0zpgb93p7jwi"
+   "commit": "3e4c55fab14e0885a411f6018fb8aedb04afc49d",
+   "sha256": "14fbdckkqv7c7rwbwbs7v4ca3vf75l4lsi38sksnsf3as3byj6vf"
   },
   "stable": {
    "version": [
     0,
     1,
-    1
+    4
    ],
-   "commit": "019298655e0f76e5fb24150149d647bfab546eb8",
-   "sha256": "1jj1slchaph0x67k7jpwzyzl50c5ya4b32pzp68yjrvyz3nqnj9k"
+   "commit": "329a39ba3bd5d1832893416ef05bacb8c7678268",
+   "sha256": "0a1vhpr3zivfq11sy2pwqhxx2q5lxn2da4h0m6hlczcfn4995jlx"
   }
  },
  {
@@ -13741,15 +13829,15 @@
   "repo": "magit/closql",
   "unstable": {
    "version": [
-    20230520,
-    1519
+    20230806,
+    2058
    ],
    "deps": [
     "compat",
     "emacsql"
    ],
-   "commit": "85ac7b8a894a4e259439d79eb6bd6f5129770905",
-   "sha256": "06xf5nkmzzn7rlxzg7fnc12jcyh06kkcn84a0v248kahbdsqn3sg"
+   "commit": "ea49aa1d12ad7fb5d8e9f87eec033732aff1ee7a",
+   "sha256": "1njwvgmnxcbzb3103jpzqd1ddgk84bym29295qymz01n8f1rc4qf"
   },
   "stable": {
    "version": [
@@ -13934,20 +14022,20 @@
   "url": "https://gitlab.kitware.com/cmake/cmake.git",
   "unstable": {
    "version": [
-    20230725,
-    1758
+    20230823,
+    1325
    ],
-   "commit": "b5c54d9c8a1fdfdbf1a133040029a4924b69185e",
-   "sha256": "1snh1g7123f4vmjrcqjpw3a36jlysab5hxrf1jvl3r7ccxjdcm45"
+   "commit": "c3977582b77f8b5a4ccacf460a262ff0a75d3cc5",
+   "sha256": "1alrsqa2d29pshs36pbfx1r2dssagg15fjvxqc7vj2663dj12bc7"
   },
   "stable": {
    "version": [
     3,
     27,
-    1
+    4
    ],
-   "commit": "b5c54d9c8a1fdfdbf1a133040029a4924b69185e",
-   "sha256": "1snh1g7123f4vmjrcqjpw3a36jlysab5hxrf1jvl3r7ccxjdcm45"
+   "commit": "c3977582b77f8b5a4ccacf460a262ff0a75d3cc5",
+   "sha256": "1alrsqa2d29pshs36pbfx1r2dssagg15fjvxqc7vj2663dj12bc7"
   }
  },
  {
@@ -14822,10 +14910,10 @@
    "version": [
     1,
     3,
-    0
+    1
    ],
-   "commit": "3dfdd58495c46a37708344a57c5c52beca6b2c1c",
-   "sha256": "08pi3y12i6wx69aj09nk5qd6lplwxq5wz3m7w5701988q39x62xl"
+   "commit": "69415caa1a381063d3e794912dfe88f672854ab0",
+   "sha256": "05ypgsdrgqj8105bvd17jn7w633y3ysbr5sgz33m7kj1ca7sl9ga"
   }
  },
  {
@@ -15003,8 +15091,8 @@
   "repo": "pythonic-emacs/company-anaconda",
   "unstable": {
    "version": [
-    20200404,
-    1859
+    20230821,
+    2126
    ],
    "deps": [
     "anaconda-mode",
@@ -15013,8 +15101,8 @@
     "dash",
     "s"
    ],
-   "commit": "da1566db41a68809ef7f91ebf2de28118067c89b",
-   "sha256": "1x260p0fj33xg6hkrz9q9dqrpibp4yn2n9is3a6s4xxfb485rz0g"
+   "commit": "14867265e474f7a919120bbac74870c3256cbacf",
+   "sha256": "0xxisqkixafbazz8ryki6yb0l3phh20h4fjnsf64i5imr742cmfs"
   },
   "stable": {
    "version": [
@@ -16064,30 +16152,30 @@
   "repo": "xcwen/ac-php",
   "unstable": {
    "version": [
-    20230522,
-    1329
+    20230529,
+    1404
    ],
    "deps": [
     "ac-php-core",
     "cl-lib",
     "company"
    ],
-   "commit": "4c678709e1e1f1673a83b9eb01875e457c6ca658",
-   "sha256": "01j5jz10ic67hlnrx8zdg3crswd2zc9rw5v7hyzl6548wcs48ag2"
+   "commit": "7b89fbf25360cc146aee9b2b2ca60f3462b21078",
+   "sha256": "0fmp1595v06dgmx9skxphknaagf9ds9l7ygi7lzxas1s8d05dj10"
   },
   "stable": {
    "version": [
     2,
-    4,
-    2
+    5,
+    0
    ],
    "deps": [
     "ac-php-core",
     "cl-lib",
     "company"
    ],
-   "commit": "e29075f810af73f6bf7803eebf15d96bffee7154",
-   "sha256": "08vfdp7q6x5fk2nn5dl884cyysxrl2gw8f16g7wqvf7v24jmx71d"
+   "commit": "7b89fbf25360cc146aee9b2b2ca60f3462b21078",
+   "sha256": "0fmp1595v06dgmx9skxphknaagf9ds9l7ygi7lzxas1s8d05dj10"
   }
  },
  {
@@ -16561,14 +16649,14 @@
   "repo": "enzuru/company-spell",
   "unstable": {
    "version": [
-    20230723,
-    2249
+    20230813,
+    1849
    ],
    "deps": [
     "company"
    ],
-   "commit": "34c3e40af2e8b97e137478d98c5982e3fb2ceb3c",
-   "sha256": "11k5kzbd8kb6r4bkwlrb7c7ail5414n1skrnj6lx7yxi803hbr0b"
+   "commit": "67505e492def67ae7bcf438882977fd857e94785",
+   "sha256": "0s5na38l28njk1xbr40rq13dbaf466pk7kx5zkjwzf4hdhxcpdfx"
   }
  },
  {
@@ -16899,19 +16987,19 @@
   "repo": "mohkale/compile-multi",
   "unstable": {
    "version": [
-    20230616,
-    2101
+    20230822,
+    1933
    ],
-   "commit": "fbf513c2e427ec1880b47dfd578128dff0f2083e",
-   "sha256": "0wa2f4m52p31dina83awh8xpl136dmgnp2fryclsa13pr71zw291"
+   "commit": "28595f31c4c9b37c2e342cd7bb4b7f1553d18943",
+   "sha256": "13wk8p0r79hhq68yqwg16y05idnx3q0432yhkngrmmkswk9jd2wl"
   },
   "stable": {
    "version": [
     0,
-    3
+    5
    ],
-   "commit": "663ba7a263cba7706c6b9053fd8eb910e0d97699",
-   "sha256": "1lixbgvj41a7b3mm1hgmd9r3x3scb8wp76z6j0yg2ilm4i4wsk3j"
+   "commit": "28595f31c4c9b37c2e342cd7bb4b7f1553d18943",
+   "sha256": "13wk8p0r79hhq68yqwg16y05idnx3q0432yhkngrmmkswk9jd2wl"
   }
  },
  {
@@ -16922,14 +17010,25 @@
   "repo": "mohkale/compile-multi",
   "unstable": {
    "version": [
-    20230618,
-    2022
+    20230822,
+    1933
+   ],
+   "deps": [
+    "all-the-icons-completion"
+   ],
+   "commit": "28595f31c4c9b37c2e342cd7bb4b7f1553d18943",
+   "sha256": "13wk8p0r79hhq68yqwg16y05idnx3q0432yhkngrmmkswk9jd2wl"
+  },
+  "stable": {
+   "version": [
+    0,
+    5
    ],
    "deps": [
     "all-the-icons-completion"
    ],
-   "commit": "0625042d50dd629c62af8cdc5457fa9d7179468e",
-   "sha256": "05863s31hy00hpxfksm9dbky1r8yxvqg144n54gfifzrb4cz42g8"
+   "commit": "28595f31c4c9b37c2e342cd7bb4b7f1553d18943",
+   "sha256": "13wk8p0r79hhq68yqwg16y05idnx3q0432yhkngrmmkswk9jd2wl"
   }
  },
  {
@@ -17240,14 +17339,14 @@
   "repo": "minad/consult",
   "unstable": {
    "version": [
-    20230729,
-    2329
+    20230821,
+    2055
    ],
    "deps": [
     "compat"
    ],
-   "commit": "be4fdb6246fb2cada13459fbabae5dd0553e1fd9",
-   "sha256": "0h2rqpahfay4kk9gkq5agxmx4a8na2qm6ixkls6bnbrw411yykp8"
+   "commit": "5b7a9d0f506374f500a1216146f3dca3cb10306b",
+   "sha256": "0lpfh7cwn9ivwgm9dk9ag1rvdx09gwh3030myyij5hdsppp9sfic"
   },
   "stable": {
    "version": [
@@ -17347,15 +17446,27 @@
   "repo": "mohkale/compile-multi",
   "unstable": {
    "version": [
-    20230620,
-    1848
+    20230822,
+    1933
+   ],
+   "deps": [
+    "compile-multi",
+    "consult"
+   ],
+   "commit": "28595f31c4c9b37c2e342cd7bb4b7f1553d18943",
+   "sha256": "13wk8p0r79hhq68yqwg16y05idnx3q0432yhkngrmmkswk9jd2wl"
+  },
+  "stable": {
+   "version": [
+    0,
+    5
    ],
    "deps": [
     "compile-multi",
     "consult"
    ],
-   "commit": "111db49b4debe3f56b643a5917e14da3d0e36988",
-   "sha256": "1rjzbryggwc21mkiafp4dfcykrkhs7fbh082h10cs9jhn0z88x21"
+   "commit": "28595f31c4c9b37c2e342cd7bb4b7f1553d18943",
+   "sha256": "13wk8p0r79hhq68yqwg16y05idnx3q0432yhkngrmmkswk9jd2wl"
   }
  },
  {
@@ -17732,15 +17843,15 @@
   "repo": "OlMon/consult-projectile",
   "unstable": {
    "version": [
-    20220617,
-    1042
+    20230821,
+    406
    ],
    "deps": [
     "consult",
     "projectile"
    ],
-   "commit": "5ef1ada3be767ea766255801050210f5d796deec",
-   "sha256": "1x0h9jbgkm32gs75hha3cwk5l24mpq0lmsik03msnc4wl2kvpnhm"
+   "commit": "400439c56d17bca7888f7d143d8a11f84900a406",
+   "sha256": "1abd2dw3zpiln9pd7l3j78wl3lwapcmf1ilijv3vin9g0wqb7hmn"
   }
  },
  {
@@ -18094,14 +18205,14 @@
   "url": "https://code.bsdgeek.org/adam/corfu-candidate-overlay",
   "unstable": {
    "version": [
-    20230706,
-    635
+    20230814,
+    1537
    ],
    "deps": [
     "corfu"
    ],
-   "commit": "b1f83e3e7598d199c4691d56c768125c8cd2d157",
-   "sha256": "00wrqdx2khl86h8n1ahqllk5p17ybc0b4w980yg6qdshpww86an1"
+   "commit": "265438b16155e899d82a869aebca16105665c998",
+   "sha256": "0i36g2i7435pby32vcapv4ydmp6rqn0r51qm91wqyzan1f3n3qck"
   },
   "stable": {
    "version": [
@@ -18274,14 +18385,14 @@
   "repo": "ideasman42/emacs-counsel-at-point",
   "unstable": {
    "version": [
-    20230116,
-    951
+    20230808,
+    1344
    ],
    "deps": [
     "counsel"
    ],
-   "commit": "a84cc0e409325d051208c43dfcabcebaa0d98ba3",
-   "sha256": "1zycq0hvvi466rzfk240jzsi3gydgd8pgilsa49qnmrqf19fhb51"
+   "commit": "08f45559597ffbff2e9ecda35bacaaa4dae26fc2",
+   "sha256": "1dhq1c4m3zz2wl6wkvdc0acv9b5j1iasm2kjb3s66ci7sqlif06g"
   }
  },
  {
@@ -18461,14 +18572,14 @@
   "repo": "redguardtoo/counsel-etags",
   "unstable": {
    "version": [
-    20221213,
-    209
+    20230808,
+    1227
    ],
    "deps": [
     "counsel"
    ],
-   "commit": "a65c03d2a82bae2571993b77b980f2f27c138ecb",
-   "sha256": "05wwy9rphwm753xxiab25dl3v9f4h59g9zydzpnrh7wpi3yldi68"
+   "commit": "ffa6b962204478995a3005fc825172bcdbbcc0e1",
+   "sha256": "0gs84gxxvfdv76glqv6zngfy5arq8by4gwzyy8rx17n3m6sifc5b"
   },
   "stable": {
    "version": [
@@ -19117,14 +19228,14 @@
   "repo": "emacsfodder/emacs-theme-creamsody",
   "unstable": {
    "version": [
-    20220912,
-    851
+    20230818,
+    130
    ],
    "deps": [
     "autothemer"
    ],
-   "commit": "ac27451f395d1718a05de636dde9a69a2f0cd558",
-   "sha256": "1f0ii025crk44mbpfximma0kd6hl12gg6ilhfs7pifzygywkknl8"
+   "commit": "f00210c2d7a85f88c604916c5e619c6270775f96",
+   "sha256": "1y54jv8nbszkij2mgj4332nj336hrcg19g5smz1y53srlln7wwsz"
   },
   "stable": {
    "version": [
@@ -19479,8 +19590,8 @@
   "repo": "hlolli/csound-mode",
   "unstable": {
    "version": [
-    20230529,
-    1850
+    20230825,
+    946
    ],
    "deps": [
     "dash",
@@ -19488,8 +19599,8 @@
     "multi",
     "shut-up"
    ],
-   "commit": "a40a225f5e1f807719c68f5a486998eb98a9ddeb",
-   "sha256": "1b9lhbprglicgaw9yrl5040vw13n6y9a3k2wp4c3cjj5jl9rzr47"
+   "commit": "21b2841696fed1b3d8103ad58202d5604326fcc1",
+   "sha256": "1kwn0hrcl23icq5phz5h6y9likpcnm54mkqrwcvsnzwvdz0jl5xd"
   },
   "stable": {
    "version": [
@@ -20408,14 +20519,14 @@
   "repo": "xenodium/chatgpt-shell",
   "unstable": {
    "version": [
-    20230709,
-    2036
+    20230807,
+    1640
    ],
    "deps": [
     "shell-maker"
    ],
-   "commit": "1ec51235295f4685f6cc1a7601255fdcabffc1b3",
-   "sha256": "1yijz5hx5pidl29kfzf7skdvmvkl8vj7xnlha5p1r2v9l54n5asq"
+   "commit": "b2e46cfa69d7cc514b5c2f9a31c1ca63a8bdea1d",
+   "sha256": "058ir6pfd4jzswry9rap161rz15f59k8d1zxxwbkm9ixisqkldby"
   }
  },
  {
@@ -20441,8 +20552,8 @@
   "repo": "jyp/dante",
   "unstable": {
    "version": [
-    20221116,
-    840
+    20230808,
+    658
    ],
    "deps": [
     "company",
@@ -20453,8 +20564,8 @@
     "lcr",
     "s"
    ],
-   "commit": "914d4f21252a66fe526abedebe24703bc73397d9",
-   "sha256": "07qkd90babkdffpxsp2ha0q3ixwp21szyy7c1k8frqsv0gl0dm02"
+   "commit": "ca47f8cc1392c7045db7da8b4fafe86b7c044e90",
+   "sha256": "1r6b5z4ipv5bhx153bsc2fn534vni6rnyamq5ldzyzxyb4i3m5dl"
   },
   "stable": {
    "version": [
@@ -20482,8 +20593,8 @@
   "repo": "emacs-lsp/dap-mode",
   "unstable": {
    "version": [
-    20230626,
-    1814
+    20230822,
+    603
    ],
    "deps": [
     "bui",
@@ -20496,8 +20607,8 @@
     "posframe",
     "s"
    ],
-   "commit": "450ef663a0e3333f515f974103d64fdc8e38ed5c",
-   "sha256": "1qj1bxyr8x1bw95dwx2q8bxwyq00f67bb6qcbvvx69q0rhil1d7d"
+   "commit": "096070aacff875a09c13e596e5d60a55e0f07ab1",
+   "sha256": "16fvhyzddyqjsnvbhr9d3fziz910jfm0ch4hqn9ddczvmnza4h4g"
   },
   "stable": {
    "version": [
@@ -20663,26 +20774,26 @@
   "repo": "emacsfodder/emacs-theme-darktooth",
   "unstable": {
    "version": [
-    20221014,
-    1418
+    20230818,
+    157
    ],
    "deps": [
     "autothemer"
    ],
-   "commit": "fd3df73a4d937fa9e12f0b18acb009a9d40f245e",
-   "sha256": "0dvfk9kyza6yq0jn9g2ffb5gv07xnjg6myxkqfxpll7m2s0zasi7"
+   "commit": "6910ebd3ec2441487a730ef98df591d6b1e0c671",
+   "sha256": "03jrdyvna5nbs3787dgiija4va7r6z7ynmdd0bg8isfpn2nnspzh"
   },
   "stable": {
    "version": [
     1,
     0,
-    1
+    2
    ],
    "deps": [
     "autothemer"
    ],
-   "commit": "c64c1dd0e2364197ca9ac6410392eade27a55909",
-   "sha256": "1bx757mhv2vpjdxc4hna6vfvazddbj8al7p1i47kz64qvgfvnab5"
+   "commit": "6910ebd3ec2441487a730ef98df591d6b1e0c671",
+   "sha256": "03jrdyvna5nbs3787dgiija4va7r6z7ynmdd0bg8isfpn2nnspzh"
   }
  },
  {
@@ -21250,16 +21361,16 @@
   "repo": "Wilfred/deadgrep",
   "unstable": {
    "version": [
-    20230429,
-    429
+    20230816,
+    1728
    ],
    "deps": [
     "dash",
     "s",
     "spinner"
    ],
-   "commit": "0313e17a4df7bc8a344b2bc23a319c45d14f9689",
-   "sha256": "1dvvyy2c3r6aycpz6dsc7pvmgj38cxv2qcgqbl0pvnhadpw55s5h"
+   "commit": "f720ce8cf958cf7bb5588512de9eb1b8526e417c",
+   "sha256": "0p8iy3dgx0zf79w936psjd4dlfjyx38kvkwvgwwdaq2r6nsmy1sv"
   },
   "stable": {
    "version": [
@@ -21988,11 +22099,11 @@
   "repo": "susam/devil",
   "unstable": {
    "version": [
-    20230730,
-    832
+    20230816,
+    2251
    ],
-   "commit": "1985300ce84abd712be93b271b27c3bdb164231d",
-   "sha256": "1pr9yf6f37sz5qy1snn8ag5bvg6lza7q635jh8jhaqqfp37jvv1y"
+   "commit": "95677d158fba0f0248e9cf5aa1357bee4b293d8e",
+   "sha256": "0xi41n5m2j6hl1x4hqj8gxik99ymygvlqcvbhjq3pyq9bmazqpx2"
   },
   "stable": {
    "version": [
@@ -22087,10 +22198,10 @@
  },
  {
   "ename": "dic-lookup-w3m",
-  "commit": "30de78c9cf83de30093a5647976eeaf552d4b2cb",
-  "sha256": "1kwbmzzf8sj4bn5kicmlp2hzv8ydcikwmdy7s40ggkgf1mk9zvqr",
+  "commit": "7831b1f80a0a8f9a804f13884d6e65150727ef3d",
+  "sha256": "1f3xjk744aqdyj10dkbad4wqbi69z9mg3sss4jllrnb5pw42ldhk",
   "fetcher": "github",
-  "repo": "emacsorphanage/dic-lookup-w3m",
+  "repo": "emacsattic/dic-lookup-w3m",
   "unstable": {
    "version": [
     20180526,
@@ -22198,11 +22309,11 @@
   "repo": "ideasman42/emacs-diff-ansi",
   "unstable": {
    "version": [
-    20230501,
-    2304
+    20230808,
+    1343
    ],
-   "commit": "9992b0be2eac8c1bd8051f2ca8de4dc593dc6ff8",
-   "sha256": "0i67ryg24rdsp8hafl71fym207n8pvnzlq9rak1zrhgqqrizwp6a"
+   "commit": "c14d1f6c58ddf579cba86b95d160f71589c8cd04",
+   "sha256": "11mwkwmvdz3lwwd03ck6nsjzwxg0i0sxk8p1w8952w2dv5kdwfg0"
   }
  },
  {
@@ -22228,14 +22339,14 @@
   "repo": "dgutov/diff-hl",
   "unstable": {
    "version": [
-    20230714,
-    27
+    20230807,
+    1516
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "d9e34f7b8110b7f753c237d0d0b3f267f3ca4779",
-   "sha256": "1y32468c9mqanscml9igfi4ypmrfswa2vqk5i4sd94isk2rr9pa9"
+   "commit": "b5651f1c57b42e0f38e01a8fc8c7df9bc76d5d38",
+   "sha256": "0w7qhdkgqkk6z306n2c0cx188bbqqsg5vdbxbv1z7pgb3nwdc8ad"
   },
   "stable": {
    "version": [
@@ -23106,11 +23217,11 @@
   "repo": "thomp/dired-launch",
   "unstable": {
    "version": [
-    20220916,
-    1836
+    20230812,
+    604
    ],
-   "commit": "519a6a49b56978b53e88a005490175cb913ec7fa",
-   "sha256": "12fzpkzxk9zm0b7zmlakp2kvg400g90wp6mw1nybancncf0k27i2"
+   "commit": "b2639051a2cbc56be7f9b5df2f4391c159770a6d",
+   "sha256": "0kbfx8h53d7av46izqrhyhmn396xlf67417pcq9p3npa5yywxs19"
   }
  },
  {
@@ -23351,15 +23462,15 @@
   "repo": "stsquad/dired-rsync",
   "unstable": {
    "version": [
-    20230714,
-    1459
+    20230822,
+    1350
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "95607fc7eb84e792122b52d2b1d62f49199a2a37",
-   "sha256": "1zvsmpvham670i807rs8f2f0h73yk4fpaavj0hzksqcl5ykh4fgr"
+   "commit": "5bcb851f3bf9c4f7c07299fcc25be7c408a68cda",
+   "sha256": "0lgqq7lh6pkg5mr9b2ilpkyw1gjrdr4frq26vjkmrl95wwphbc32"
   },
   "stable": {
    "version": [
@@ -24290,8 +24401,8 @@
   "repo": "pythonic-emacs/djangonaut",
   "unstable": {
    "version": [
-    20200503,
-    921
+    20230821,
+    1713
    ],
    "deps": [
     "f",
@@ -24299,8 +24410,8 @@
     "pythonic",
     "s"
    ],
-   "commit": "75f642114e3997308a1e7e67c3025738cecee0fe",
-   "sha256": "1bka2nj2hqhpjiwdghp56y7z3jdxrpqw10s9divpa910mk33vay8"
+   "commit": "f360e3b39dc830a0380e82b6f3c475a466d7dda6",
+   "sha256": "19d29xl8m2770ag8g7djd8l7fgi494zr17ncl0imgh993r769dqd"
   }
  },
  {
@@ -24444,11 +24555,11 @@
   "repo": "ideasman42/emacs-doc-show-inline",
   "unstable": {
    "version": [
-    20230319,
-    528
+    20230808,
+    1344
    ],
-   "commit": "261554a788e9cc6c0ba538a732667e514fab70c6",
-   "sha256": "0mabixl9ngd6v1h6qncsgqia8dslwghramf9lw82shp7m2gfmikx"
+   "commit": "dc914d79b99fc76694d356ea786eb39aab74649a",
+   "sha256": "028z0qlnbysi3zyfh7mwgy23dzgfpl1anh8pni8zmwy7ld78idgb"
   }
  },
  {
@@ -24496,8 +24607,8 @@
   "repo": "Silex/docker.el",
   "unstable": {
    "version": [
-    20230302,
-    2046
+    20230823,
+    937
    ],
    "deps": [
     "aio",
@@ -24506,8 +24617,8 @@
     "tablist",
     "transient"
    ],
-   "commit": "4a308e6b2184a1b7745df5a8b8adafb29b3f7157",
-   "sha256": "0fa61yfr7bys4cmhhkkcpdbczn19x0b3gqyybhdfpn4cqsrfr83d"
+   "commit": "0899a56c41589e179d3b42994480802d8472e5b3",
+   "sha256": "00kx4dffncgf5rrcsj614dkhxlw65dmjrbrvqd1v8h02w1925p9l"
   },
   "stable": {
    "version": [
@@ -24612,14 +24723,14 @@
   "repo": "emacs-pe/docker-tramp.el",
   "unstable": {
    "version": [
-    20220219,
-    420
+    20230809,
+    511
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "930d7b46c180d8a13240a028c1b40af84f2a3219",
-   "sha256": "05966l3af9lg4nlsz6wrq282ipwxh19ggirfyabjrr1syw3v2crn"
+   "commit": "19d0771db4e6b89e19c00af5806438e315779c15",
+   "sha256": "1bsmv64vzy4319wvkdljmcxk17xrghmimb9siqs6h2crq7warxhn"
   },
   "stable": {
    "version": [
@@ -24884,29 +24995,30 @@
   "repo": "seagle0128/doom-modeline",
   "unstable": {
    "version": [
-    20230806,
-    952
+    20230823,
+    552
    ],
    "deps": [
     "compat",
     "nerd-icons",
     "shrink-path"
    ],
-   "commit": "07bc0220582899cbecaed7d182c8ee9a9964acde",
-   "sha256": "1s5f5hg97fpr0i3k81dnw12xgqykj4rcic6mw82nlhsb9l5a0h5b"
+   "commit": "259ff6a1862b9860f9280f940fe949562766e62b",
+   "sha256": "0az1z6s09lwwby5anidbjghkzxk0qnhh03wyakxf93zq7jz3m303"
   },
   "stable": {
    "version": [
-    3,
     4,
-    0
+    0,
+    1
    ],
    "deps": [
     "compat",
+    "nerd-icons",
     "shrink-path"
    ],
-   "commit": "63eb9d3548c7d4be1774b50cdc2169262dd43100",
-   "sha256": "1z5cqn33v7sjihs05ycz1yzi5wcg90yn3cy09qj9g5g8pjs8qdki"
+   "commit": "87a10ad1a082996eb049d0a6236e936098172ce3",
+   "sha256": "0pwfmj01cqij84dig5qj86n7f4cva5mdjqahr0061byrlv9xrpzb"
   }
  },
  {
@@ -24958,6 +25070,36 @@
    "sha256": "120pcas0l1m6w551qxfcl2fx0aysjqp91nn47zdxrr8rs01654wr"
   }
  },
+ {
+  "ename": "dot-env",
+  "commit": "82f93c384afed71679d93333137787885f137705",
+  "sha256": "141s6fi9zb5h414fql3f3wzxjf4n0vsf55ysvv5xhyzim621rn6d",
+  "fetcher": "github",
+  "repo": "amodelbello/dot-env.el",
+  "unstable": {
+   "version": [
+    20230820,
+    2014
+   ],
+   "deps": [
+    "s"
+   ],
+   "commit": "83ce690e8ef9175fc621c85d5fbef4f7ace7b7a8",
+   "sha256": "13zhl3p2i4284fb7ivwai9c55mb8rcjgg92nz4hixlhvnq2myg7a"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    1
+   ],
+   "deps": [
+    "s"
+   ],
+   "commit": "83ce690e8ef9175fc621c85d5fbef4f7ace7b7a8",
+   "sha256": "13zhl3p2i4284fb7ivwai9c55mb8rcjgg92nz4hixlhvnq2myg7a"
+  }
+ },
  {
   "ename": "dot-mode",
   "commit": "855ea20024b606314f8590129259747cac0bcc97",
@@ -25464,19 +25606,19 @@
   "repo": "jscheid/dtrt-indent",
   "unstable": {
    "version": [
-    20230725,
-    1615
+    20230814,
+    2156
    ],
-   "commit": "69d8e93c33050b073228be2e8ec0b3ca52989f9b",
-   "sha256": "1d9bvbw31yrp14yl3yypwbxybdhzl3ybjiprbh1qcniv929lnydq"
+   "commit": "be07f4979a5b402a0cf5311c86c30b89ca0e1ee4",
+   "sha256": "19a1zsgipw2klwkjq8cxcjrv0lwfkgvyw57ixs43bxhfr315jfrm"
   },
   "stable": {
    "version": [
     1,
-    13
+    14
    ],
-   "commit": "69d8e93c33050b073228be2e8ec0b3ca52989f9b",
-   "sha256": "1d9bvbw31yrp14yl3yypwbxybdhzl3ybjiprbh1qcniv929lnydq"
+   "commit": "be07f4979a5b402a0cf5311c86c30b89ca0e1ee4",
+   "sha256": "19a1zsgipw2klwkjq8cxcjrv0lwfkgvyw57ixs43bxhfr315jfrm"
   }
  },
  {
@@ -25702,11 +25844,11 @@
   "repo": "sadiq/dwim-coder-mode",
   "unstable": {
    "version": [
-    20230801,
-    403
+    20230826,
+    450
    ],
-   "commit": "271d9c06ecdfadf19e0eaa788c8b90626090d4c1",
-   "sha256": "1qssz8crzj5q8c6r4fd90ynl5jsi7drq6pkmv0a82kllzvrqvqrq"
+   "commit": "6d1f3846761f33f2dffc345a866d15e78606bde7",
+   "sha256": "1g36aqsmhvqzcjwhhnpmqnav1jn5id55ibfgw83bzgbhn1qzmmgr"
   }
  },
  {
@@ -26170,11 +26312,11 @@
   "repo": "earthly/earthly-emacs",
   "unstable": {
    "version": [
-    20230302,
-    1709
+    20230809,
+    2250
    ],
-   "commit": "a242a4d68ebefce81879823c54155e0a04d3ea4a",
-   "sha256": "1wycm065l60jviqvy5a5qkkcq5xdfnb8bhjcgq15ip93ks6p4bgi"
+   "commit": "3029e5ab06171ca5947041e95053561e10e5ba41",
+   "sha256": "0947czc3n6a8g065qnl8pa75sp16cs2dmc31s3gvp3c3lvnb3nkd"
   }
  },
  {
@@ -27164,6 +27306,21 @@
    "sha256": "0lisiyg7ngvf6jg3715ds9v5557kmsdjgii3fk9vdnpxvn18xrw7"
   }
  },
+ {
+  "ename": "eff",
+  "commit": "a2842090e19f49dd538ed10a69430b12302e6028",
+  "sha256": "0mgb5w6ffh95wdbkbcbc3jqa93g54khiacpipazs5ar8pvzf3dl1",
+  "fetcher": "github",
+  "repo": "oxidase/eff",
+  "unstable": {
+   "version": [
+    20230613,
+    958
+   ],
+   "commit": "3ad6a3f3886c532149f9a1c8c740ab95940ab63b",
+   "sha256": "0fp4qgxw6nx90bp2mxll3qxg35sd3f4yl76fgc3bv2zj8q8349p1"
+  }
+ },
  {
   "ename": "efire",
   "commit": "4150455d424326667390f72f6edd22b274d9fa01",
@@ -27523,16 +27680,16 @@
   "repo": "kostafey/ejc-sql",
   "unstable": {
    "version": [
-    20230702,
-    2048
+    20230822,
+    1534
    ],
    "deps": [
     "clomacs",
     "dash",
     "spinner"
    ],
-   "commit": "cfb2a3b00d16c6b8575b84d4963ac0c21f91fa05",
-   "sha256": "07b4384cgpbx98438jay5py6yir9q97djs7a0458ss9zmphr31d9"
+   "commit": "c99a257c18dbcca02a63172b4f1c2a947c908d8e",
+   "sha256": "14vkq7lnrgm7ypa6sx73jlm1k2i8y01347gd4nw7g19vdfdgx016"
   },
   "stable": {
    "version": [
@@ -27573,32 +27730,32 @@
   "repo": "ahyatt/ekg",
   "unstable": {
    "version": [
-    20230620,
-    1807
+    20230810,
+    316
    ],
    "deps": [
     "triples"
    ],
-   "commit": "9fa918ae4b3a7a8541e570fc358174346d875e85",
-   "sha256": "0zcwryxskaz3b7bfyw7651sf5rgnf1dgs9yr7mk3d1g6kwh38q2q"
+   "commit": "c668d397add6b84a7e35dfae04cdfb2be451f032",
+   "sha256": "0yyhr3wl9dxhqqbjw2c67h5y7lz4s3ww4fk810mlcrmjraymy95z"
   },
   "stable": {
    "version": [
     0,
     3,
-    2
+    3
    ],
    "deps": [
     "triples"
    ],
-   "commit": "9fa918ae4b3a7a8541e570fc358174346d875e85",
-   "sha256": "0zcwryxskaz3b7bfyw7651sf5rgnf1dgs9yr7mk3d1g6kwh38q2q"
+   "commit": "c668d397add6b84a7e35dfae04cdfb2be451f032",
+   "sha256": "0yyhr3wl9dxhqqbjw2c67h5y7lz4s3ww4fk810mlcrmjraymy95z"
   }
  },
  {
   "ename": "el-autoyas",
-  "commit": "cc4845343dbb8f8294394f6850788e4f1fe6b99b",
-  "sha256": "0hh5j79f3z82nmb3kqry8k8lgc1qswk6ni3g9jg60pasc3wkbh6c",
+  "commit": "890ec47013f1638d3b12f2d08118bf64c104be2b",
+  "sha256": "1c54c2dd4l9s868hr4cij43rk2bid7qgz93x1b7ln43mxiq95x4h",
   "fetcher": "github",
   "repo": "mattfidler/el-autoyas.el",
   "unstable": {
@@ -28107,17 +28264,17 @@
  },
  {
   "ename": "eldev",
-  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
-  "sha256": "1grpz4nf77bhxbzfl7b14wj1kxj759y0qbs6kwqpjgyzadfgar88",
+  "commit": "6d94da66938ea895c0b32bb54057c3b36bebf36d",
+  "sha256": "11plii1q276ravzb3qi2h25rfadvx4j5l55lj7ldjar8rxvilhij",
   "fetcher": "github",
-  "repo": "doublep/eldev",
+  "repo": "emacs-eldev/eldev",
   "unstable": {
    "version": [
-    20230805,
-    1640
+    20230823,
+    1748
    ],
-   "commit": "5ac5f26869cf4bcd96adc00edd254a845197e77a",
-   "sha256": "09la42dr6pkxrbsrz4gzcf5bwrmcvyd7hbmi4fs5jfabfya2h2kp"
+   "commit": "9aeb720a75e58956677f548890147a59f05da136",
+   "sha256": "18jw8zg8dydzhsqcp1lvvyw0fb2yczhdr96n23hzvbjyap7a8806"
   },
   "stable": {
    "version": [
@@ -28137,11 +28294,11 @@
   "repo": "casouri/eldoc-box",
   "unstable": {
    "version": [
-    20230803,
-    51
+    20230810,
+    503
    ],
-   "commit": "b5aa4814326f592d15332c5da4e62ed513fa85d7",
-   "sha256": "1p5ffjblpz6cmnsp6km3mayqzvs2xcy1sqyxqz1zwjm7z8fzfma0"
+   "commit": "73345daa47a5612f298896e5eb044e10a79496e7",
+   "sha256": "0ra8akja47zph1fln86yrj4nmrl7qswm3fr46bl0kdqz1ijh1363"
   },
   "stable": {
    "version": [
@@ -28560,18 +28717,16 @@
   "repo": "remyhonig/elfeed-org",
   "unstable": {
    "version": [
-    20221118,
-    852
+    20230824,
+    2034
    ],
    "deps": [
     "cl-lib",
-    "dash",
     "elfeed",
-    "org",
-    "s"
+    "org"
    ],
-   "commit": "3242ec0519800a58f20480c8a6e3b3337d137084",
-   "sha256": "1qp5a7gmrf8hy9zvi237shnff2jcrs2s6iln4pd5l6hqb74akdrq"
+   "commit": "3438d0748063637dbe121993c7ca4f5f8f3b5a74",
+   "sha256": "1yzx2ndpsfxp7cvnd1rk0dfaq73wm8awbk1jn9wwzhi9qk2x9wb7"
   }
  },
  {
@@ -28644,15 +28799,15 @@
   "repo": "SqrtMinusOne/elfeed-summary",
   "unstable": {
    "version": [
-    20221210,
-    1349
+    20230823,
+    925
    ],
    "deps": [
     "elfeed",
     "magit-section"
    ],
-   "commit": "ccbaf85d9ea442203027e784a42b21686f3a87d8",
-   "sha256": "124cadn3b0l5lyc0vv3wz581nhad0pa0fn82wcnjvihx5p7fg7j1"
+   "commit": "6bad19a7d4b2375233cd3ff571e2e6ed55d457b2",
+   "sha256": "0h5x8w5v8a6gs0vlmp1xs9pfnv4bg0sxa719m9q3jdrzarafqmzl"
   },
   "stable": {
    "version": [
@@ -28803,14 +28958,14 @@
   "repo": "TobiasZawada/elgrep",
   "unstable": {
    "version": [
-    20211221,
-    852
+    20230814,
+    1215
    ],
    "deps": [
     "async"
    ],
-   "commit": "f8124c699b6a4abfb471269bc26afbcc8136f476",
-   "sha256": "08f5kbbgmpg0nc0i148xbbm4dsp34nkr73m6ipx0fwi9dcldk8z1"
+   "commit": "329eaf2e9e994e5535c7f7fe2685ec21d8323384",
+   "sha256": "0pyj662inq00k1kpxw07gpxmiwhfj3vajg1s97a2rh97m4f7rqpz"
   },
   "stable": {
    "version": [
@@ -28848,11 +29003,11 @@
   "repo": "ideasman42/emacs-elisp-autofmt",
   "unstable": {
    "version": [
-    20230731,
-    1350
+    20230820,
+    648
    ],
-   "commit": "f2bd5119861bbcd3ebada76d44441ce96de49bed",
-   "sha256": "1r1260jsr6gicnw8papm4xsnpjl8yfl7ga7cm18284qjwkqqrm6n"
+   "commit": "fb280f362a1ef5015841ac6b97697cba9784d86c",
+   "sha256": "06wh3cc90mkh81l44b1iww28ksblr3psan43fjs9d0adzmibmy04"
   }
  },
  {
@@ -29445,20 +29600,20 @@
   "repo": "dochang/elpa-clone",
   "unstable": {
    "version": [
-    20230804,
-    449
+    20230808,
+    1523
    ],
-   "commit": "e7645c5d588591d0e566d56df53ec6f0b2df53f1",
-   "sha256": "0r7cy7xpbiqdi2qqrkd0z2lifdi9kjws4kmc36hrhjhbsibq5kaf"
+   "commit": "dfbb68ac183b8c3e6e370c45032790ed7cf52165",
+   "sha256": "0lvwa14i1s9dhrpv35gqw3ra5bl006km0k2ygs8issy6vy9y3jll"
   },
   "stable": {
    "version": [
     0,
-    3,
+    4,
     0
    ],
-   "commit": "1d130c251690f24c23b77a4e4570157fca881d8f",
-   "sha256": "0swcpvlh08mrw27yv7a5wbsvlxv72yr5gbzzap9x2bjd839d3ndf"
+   "commit": "dfbb68ac183b8c3e6e370c45032790ed7cf52165",
+   "sha256": "0lvwa14i1s9dhrpv35gqw3ra5bl006km0k2ygs8issy6vy9y3jll"
   }
  },
  {
@@ -29801,15 +29956,15 @@
   "repo": "aki-s/elscreen-tab",
   "unstable": {
    "version": [
-    20201229,
-    1428
+    20230810,
+    2114
    ],
    "deps": [
     "dash",
     "elscreen"
    ],
-   "commit": "6ad77f972bde05e4e3d44f0d33b68ac41655e5f1",
-   "sha256": "0az5csc243p48g7mbx5yv16kg3171ykqy1zyw9wi3dwv07gqhyyb"
+   "commit": "21c1f3d3ec47f8b5e31bb0b26b4f60864e49e966",
+   "sha256": "10myk53igq9246166b2dvk2m3qvnbsbi9m16bs7fibwgmbrspx77"
   },
   "stable": {
    "version": [
@@ -30119,8 +30274,8 @@
  },
  {
   "ename": "emacsql-sqlite-builtin",
-  "commit": "402d5f088111264aaca5196da9ca3ffada3220c6",
-  "sha256": "0zxs2vlpxa9a2c7j9s0bpab7z5hjayr9jagamnaxa5cq8a488v8s",
+  "commit": "62abfe3f85904858c9a1651ab98df763612f1b51",
+  "sha256": "10v2bf0av7li9q90csa6b478hjhfq83kr7laqvrcxxdx4kwi6cr3",
   "fetcher": "github",
   "repo": "magit/emacsql",
   "unstable": {
@@ -30137,8 +30292,8 @@
  },
  {
   "ename": "emacsql-sqlite-module",
-  "commit": "402d5f088111264aaca5196da9ca3ffada3220c6",
-  "sha256": "1p951ya66k0va5zjg49jy2dl1il9ajc2rf6p5mnymp0iwmg76r6i",
+  "commit": "62abfe3f85904858c9a1651ab98df763612f1b51",
+  "sha256": "1nhwc1yk0w3sa9x454j8gyi77h2d31dzvfph56xvfaa7r5i4a0j0",
   "fetcher": "github",
   "repo": "magit/emacsql",
   "unstable": {
@@ -30258,14 +30413,14 @@
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20230805,
-    1458
+    20230824,
+    1403
    ],
    "deps": [
     "compat"
    ],
-   "commit": "d8bf793f478e2f7b314c90edb188fa3ded6dc6da",
-   "sha256": "0brc20ikkvlhf2c62qyrkbd06l4lzzkx3caifs37v2qi681mm4nq"
+   "commit": "4215d79df51e14d4fbe66237fd9264a54661c22d",
+   "sha256": "1n9j3hhhhjsrw4wz1ickcwm08khw5l38jg50s481ld1zrlprh8gb"
   },
   "stable": {
    "version": [
@@ -30463,16 +30618,16 @@
   "url": "https://git.savannah.gnu.org/git/emms.git",
   "unstable": {
    "version": [
-    20230727,
-    1543
+    20230818,
+    1438
    ],
    "deps": [
     "cl-lib",
     "nadvice",
     "seq"
    ],
-   "commit": "8ad5cf981b24cd9c7748232a843fafd2d62f6e15",
-   "sha256": "06xn06srkv54midyrhdbbnmgmlk4j8djqdm80ji8d62h99a05yyh"
+   "commit": "4567938c2c4182ba1ad01e7b3133d32a10095fb5",
+   "sha256": "17c9g7f02r35fjwyqm5dyna7aq977j5lilqd94sapk4wrhxnryk5"
   },
   "stable": {
    "version": [
@@ -30841,14 +30996,14 @@
   "repo": "isamert/empv.el",
   "unstable": {
    "version": [
-    20230805,
-    1633
+    20230820,
+    1340
    ],
    "deps": [
     "s"
    ],
-   "commit": "60df27d081735a65d63c0c64207fd9a0a10683fa",
-   "sha256": "1mb1p29z25sdja3bbm7akh0ca40q1d6b3m44qb8qvikxpb6wkj13"
+   "commit": "1721a581d68f211a7f0104554858ea2afb1723ff",
+   "sha256": "1lhgvc0pg5q5dfqj5phqvfhzd762rp9yycif4badfgvpp804vjr6"
   },
   "stable": {
    "version": [
@@ -31143,15 +31298,15 @@
   "repo": "purcell/envrc",
   "unstable": {
    "version": [
-    20230804,
-    652
+    20230809,
+    600
    ],
    "deps": [
     "inheritenv",
     "seq"
    ],
-   "commit": "d8fe5d293253a0d431034cd7294e6fb561c4950f",
-   "sha256": "1a4ixhvs53ymcm0fjlvnh47rd0sp23w4ngns4m0ydcs5vq8hwq5m"
+   "commit": "dbb8f3e580909d1942fa4e27381b6f97b668b3c2",
+   "sha256": "03i4xjndzxdpj7f0fkmrzsyd8h8mjl3ipr0ymajwzpxvw6w729sj"
   },
   "stable": {
    "version": [
@@ -31288,8 +31443,8 @@
   "repo": "emacscollective/epkg",
   "unstable": {
    "version": [
-    20230730,
-    2121
+    20230810,
+    1304
    ],
    "deps": [
     "closql",
@@ -31297,8 +31452,8 @@
     "emacsql",
     "llama"
    ],
-   "commit": "dfb66853b1dabdbcda1c4565db418a644968da7d",
-   "sha256": "0hs1zlknm9qv29dp2a5dmsygq7l531zbd91axn4f3wl2sb1bmx5c"
+   "commit": "b22da65653418290dc93f7c8b167e8600cdaedb0",
+   "sha256": "0ww33n02av72a1c1wk2j1q2xrikmqrqzbzwnjq00m3i3z01bm3nc"
   },
   "stable": {
    "version": [
@@ -32594,19 +32749,19 @@
   "repo": "zwild/eshell-prompt-extras",
   "unstable": {
    "version": [
-    20210925,
-    110
+    20230815,
+    1251
    ],
-   "commit": "c2078093323206b91a1b1f5786d79faa00b76be7",
-   "sha256": "1zchbl59jkay46w8rf2skza71al2xf9lqsssjd22s5h5vwkl64kn"
+   "commit": "f490ab511a36166f09b97811495b09d72c9d37f9",
+   "sha256": "04wgffj43lw1i853s8vkw8hvjx29vv5lnmhjyqcclwfnbj7ddvn9"
   },
   "stable": {
    "version": [
     1,
-    0
+    1
    ],
-   "commit": "356a540f9365b2f37f8a8cfb9c0e0e1994d12f4a",
-   "sha256": "0gb07mns23dgqqr6qfy7d6ndizy15sqgbgfaig6k5xbjnwi02v9g"
+   "commit": "f490ab511a36166f09b97811495b09d72c9d37f9",
+   "sha256": "04wgffj43lw1i853s8vkw8hvjx29vv5lnmhjyqcclwfnbj7ddvn9"
   }
  },
  {
@@ -32975,11 +33130,11 @@
   "repo": "emacs-ess/ESS",
   "unstable": {
    "version": [
-    20230803,
-    600
+    20230807,
+    1422
    ],
-   "commit": "d3e1a54020bbb96e15376aa3e7099b2f3650f79f",
-   "sha256": "1zwawj6412nr9yrgrkzh01xkwzj7bsq4mk213yp74klwrnd2vh5n"
+   "commit": "d8914196ceb2061d850cc899aed79342519972ff",
+   "sha256": "11pkachbn0lj4qx8xmaaknrx8223hrmq55vqs6apl1a9s9dg62bs"
   },
   "stable": {
    "version": [
@@ -33617,15 +33772,15 @@
   "repo": "emacs-evil/evil",
   "unstable": {
    "version": [
-    20230806,
-    1536
+    20230823,
+    737
    ],
    "deps": [
     "cl-lib",
     "goto-chg"
    ],
-   "commit": "2b1e18552216a05014fa5ffe4cb54f595b1008a7",
-   "sha256": "1qwx2lym90225s1ckzjhnx6m9iv1k7h09zxg6a279kzrx4l03qn3"
+   "commit": "a667d8857f8a64249b53a4c45805ed6d62da4e5d",
+   "sha256": "0xmfm0rjw37lqma3dr09l1989wlm8v37ln3w4p9ajjx18v9cj5vr"
   },
   "stable": {
    "version": [
@@ -33818,15 +33973,15 @@
   "repo": "emacs-evil/evil-collection",
   "unstable": {
    "version": [
-    20230724,
-    1631
+    20230808,
+    459
    ],
    "deps": [
     "annalist",
     "evil"
    ],
-   "commit": "286d69de179cf70c00963a998a4beb826b51414a",
-   "sha256": "1a91n86arx99f6qf04h9ffj2adp5r4jb070znfy9l3w7m07b4564"
+   "commit": "1ad283f5b7ac9320ac3d41bccfc71a52f714563a",
+   "sha256": "0cw6qy5xz4w0wmpf9cniy1y5s6xm2v84vl6dffvav30sn09apv5z"
   },
   "stable": {
    "version": [
@@ -33917,15 +34072,15 @@
   "repo": "cute-jumper/evil-embrace.el",
   "unstable": {
    "version": [
-    20220211,
-    606
+    20230820,
+    445
    ],
    "deps": [
     "embrace",
     "evil-surround"
    ],
-   "commit": "7b5a539cfe7db238d860122c793a0cb2d329cc6e",
-   "sha256": "03b53626ywq9qdqzsb92321lc0fzjqb674kwkssjrxlz6hhn5hlq"
+   "commit": "3081d37811b6a3dfaaf01d578c7ab7a746c6064d",
+   "sha256": "13rqkdhhzvnw3s49zm3v9xska8j8l1mr85czcfaf5vrm99lx8rl3"
   },
   "stable": {
    "version": [
@@ -34929,15 +35084,15 @@
   "repo": "hlissner/evil-snipe",
   "unstable": {
    "version": [
-    20220428,
-    1432
+    20230821,
+    1602
    ],
    "deps": [
     "cl-lib",
     "evil"
    ],
-   "commit": "c07788c35cf8cd8e652a494322fdc0643e30a89f",
-   "sha256": "06zhpsmn67f2n0f2yqzcv978l10nkvdr25kkl3cwkhhj9a56x62g"
+   "commit": "c2108d3932fcd2f75ac3e48250d6badd668f5b4f",
+   "sha256": "1h7vh24fvbbrq6vl2dfamfm20rxx9dx1rjfs639psksy57nj58j1"
   },
   "stable": {
    "version": [
@@ -35023,14 +35178,14 @@
   "repo": "emacs-evil/evil-surround",
   "unstable": {
    "version": [
-    20230627,
-    2052
+    20230819,
+    836
    ],
    "deps": [
     "evil"
    ],
-   "commit": "4a21d756b76a50e0c0619555836c9aa98f103d3d",
-   "sha256": "1ja7fylbd6zmgdffkf5nvj7f5xyd11a9359q5wfqppd4jyd8c024"
+   "commit": "8fad8540c490d94a820004f227552ca08e3e3857",
+   "sha256": "0mdqyc35hxcj2rz704nns3vyafkvd3a5lyir2cz1559p6pn89ip7"
   },
   "stable": {
    "version": [
@@ -35111,14 +35266,14 @@
   "repo": "emacs-evil/evil",
   "unstable": {
    "version": [
-    20220425,
-    2132
+    20230820,
+    2246
    ],
    "deps": [
     "evil"
    ],
-   "commit": "008a6cdb12f15e748979a7d1c2f26c34c84dedbf",
-   "sha256": "1hxhw1rsm0wbrhz85gfabncanijpxd47g5yrdnl3bbm499z1gsvg"
+   "commit": "4beec94d14fc4180c41314edff997dbb9c422a23",
+   "sha256": "1w9k9xksln82pjlgyc081vyyim6bx4bds0p81vh054d41arvkk3f"
   },
   "stable": {
    "version": [
@@ -35314,20 +35469,17 @@
  },
  {
   "ename": "evil-textobj-tree-sitter",
-  "commit": "fcddf8865ace77c50846d55ac77c615bd8f3af63",
-  "sha256": "1zns7rr449m186h8br4xv77n26qjdq4whc2nyil8lmkhixr3q4ny",
+  "commit": "fc5b27dd4aa32f75844bf6db7e9e0f44275631ea",
+  "sha256": "1bfb5r758viwhknsbzgvn4ahqzyry0sxc6brjmcgj1xrja2kgld3",
   "fetcher": "github",
   "repo": "meain/evil-textobj-tree-sitter",
   "unstable": {
    "version": [
-    20230704,
-    1451
-   ],
-   "deps": [
-    "tree-sitter"
+    20230817,
+    557
    ],
-   "commit": "e8bb9d63deeb2953ff9600e1633de667b3d7673e",
-   "sha256": "1fwj7ybzmdc11arcagsms7s0z8wndzr2wj6dqc9p4zxfviccck3n"
+   "commit": "19979843f5fc437917f9a4dae977f5e6d4793726",
+   "sha256": "1mqh6zqjnbdmqblqpv1409rmx7h1wqprp1z7h68mvmyl80c8r6bd"
   }
  },
  {
@@ -35338,14 +35490,14 @@
   "repo": "mamapanda/evil-traces",
   "unstable": {
    "version": [
-    20230731,
-    212
+    20230820,
+    2255
    ],
    "deps": [
     "evil"
    ],
-   "commit": "d4c53bd6addbe1bce7c77fdc10314f24451a2ecf",
-   "sha256": "1aih7rb2cs1cdqvmncchv0hg1rv1q5y685a1hb0pv9acs5kcdjxm"
+   "commit": "3b4e08c522d1a4c6f458ab5dc21914fd307333a1",
+   "sha256": "077g5xbilq1k588ygnsagph57971xm1azlash1wxcnd8a3n1szgv"
   }
  },
  {
@@ -35868,8 +36020,8 @@
   "repo": "anonimitoraf/exercism.el",
   "unstable": {
    "version": [
-    20230530,
-    2230
+    20230822,
+    1147
    ],
    "deps": [
     "a",
@@ -35881,8 +36033,8 @@
     "s",
     "transient"
    ],
-   "commit": "807ad7c9889b5a774f34ad65c6de0d40d74f253f",
-   "sha256": "10s1laffbdqbz0qmnrzsbr7yijf284kajcnm0s693b6ckifgqdc7"
+   "commit": "6b3d7ba0347aeb17098eb6d7656176a91280f88b",
+   "sha256": "18b0mb83dqy5vr2cw91zg3ix8bqvprpbfny6p38327s7dxdjnapb"
   }
  },
  {
@@ -36427,11 +36579,19 @@
   "repo": "thblt/eziam-theme-emacs",
   "unstable": {
    "version": [
-    20221121,
-    1609
+    20230820,
+    917
    ],
-   "commit": "7fba717293072d0afdbd1c45351ddf47b26b3064",
-   "sha256": "14v23aqyl971yaw00xmqymlmw6abkx1biflqy1q0908q6fzg170n"
+   "commit": "8223acc0218130ad2493c1476ad3736ee4fdbb8f",
+   "sha256": "1q37lxfskq88rp1alhfjik1grpczgxn82l3fjgy01gs17qx7k579"
+  },
+  "stable": {
+   "version": [
+    5,
+    1
+   ],
+   "commit": "8223acc0218130ad2493c1476ad3736ee4fdbb8f",
+   "sha256": "1q37lxfskq88rp1alhfjik1grpczgxn82l3fjgy01gs17qx7k579"
   }
  },
  {
@@ -36442,15 +36602,15 @@
   "repo": "rejeep/f.el",
   "unstable": {
    "version": [
-    20230704,
-    1346
+    20230823,
+    1159
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "19e1da061e759b05e8c480b426287a063ca39484",
-   "sha256": "1ljamkq8hz35gbnh5hb9f7vsavn2g3m8d4qnshlbkwj5hscm72ir"
+   "commit": "ab3ee3811c53f9c2144ff45130361f3da242ffa2",
+   "sha256": "07jsgq8jx1dxwlij61pbzsmlb047jsbk1ssr1d8301kssaa9qls8"
   },
   "stable": {
    "version": [
@@ -36652,11 +36812,11 @@
   "repo": "ideasman42/emacs-fancy-compilation",
   "unstable": {
    "version": [
-    20230718,
-    2326
+    20230824,
+    22
    ],
-   "commit": "a200d2ac5d7aa7ad04dfcf255d199415e7105702",
-   "sha256": "0rabjf8pplhwbzmgg7pgxp0mbh47irrv08zy1l8sz6xgmhbc2qip"
+   "commit": "32dc801a921428e4abaeb826449c86fc3c96c0f8",
+   "sha256": "1hk4dkddrgdy1l03dscmnsgghp1y92mkngkacr7vv8wx3lsixm8w"
   }
  },
  {
@@ -37071,6 +37231,21 @@
    "sha256": "1cxjygg05v8s96c8z6plk3hl34jaiwg7s7dl7dsk20rj5f54kgw7"
   }
  },
+ {
+  "ename": "fedi",
+  "commit": "4dd943e9c188b820677795ab5446ddeaf37e3af4",
+  "sha256": "1dksh9ccpqk6c3psfd94ah4dnk0bn8wccfhpf7qnnkzamdyf23c6",
+  "fetcher": "codeberg",
+  "repo": "martianh/fedi.el",
+  "unstable": {
+   "version": [
+    20230820,
+    1912
+   ],
+   "commit": "0ff6bd3f57a799e2b3caadf0e0f1cf9ce3068dfb",
+   "sha256": "0lcdr03nlbrnnn3r2hzd6kmqafv8lvilik0zrlr8bp646459ikln"
+  }
+ },
  {
   "ename": "feebleline",
   "commit": "782295d8c530878bd0e20cde7e7f7f8f640953dd",
@@ -37147,11 +37322,11 @@
   "repo": "technomancy/fennel-mode",
   "unstable": {
    "version": [
-    20230715,
-    1855
+    20230825,
+    1315
    ],
-   "commit": "8f721285e12382b72c2f7a769d21fd332461eb2a",
-   "sha256": "12yhlmc8hi7ly3qzgn8iarvhla7gaciywyxfmz5f8pm69mcgiibf"
+   "commit": "6afdcbaa7880fe2b0e4c3088d530d844f9af8f9a",
+   "sha256": "1wzsd1mkcix5hsa9j9c9sw47s3pcqgbzc42ncqv25r6byqjcmz5p"
   }
  },
  {
@@ -37273,27 +37448,28 @@
   "repo": "Artawower/file-info.el",
   "unstable": {
    "version": [
-    20230427,
-    714
+    20230822,
+    1634
    ],
    "deps": [
     "browse-at-remote",
     "hydra"
    ],
-   "commit": "cb06d793b7e1ba769189f2002236305eba002660",
-   "sha256": "10yxkmbkya1gcankdbbwj0gjam8vy0h03i06hp5ivk7j6sfp22l5"
+   "commit": "5dcf0df5be52a264690e81d9911306879371e4d9",
+   "sha256": "0jcwz2zv2a4vckfxg4pjdir15j54wbibpnlasyx222x3wixq2767"
   },
   "stable": {
    "version": [
     0,
-    6
+    6,
+    1
    ],
    "deps": [
     "browse-at-remote",
     "hydra"
    ],
-   "commit": "0c9eb805f5600045cd0870747abc801e8a6e3ffa",
-   "sha256": "1dvicckk6qb1k1nxdfss096ffxcpynj0gw9jn9cg8liw861w3y7m"
+   "commit": "c6892a0d3bab0c10c85f2fbdfe859547cd051eb8",
+   "sha256": "0marj6mvzmdyfsy0a94y46lzx703f4zxja34dz04a83gxmg1wcmh"
   }
  },
  {
@@ -37819,11 +37995,11 @@
   "repo": "IBM/firrtl-mode",
   "unstable": {
    "version": [
-    20200329,
-    2002
+    20230815,
+    1312
    ],
-   "commit": "fa40141411a876ce7a1a9d6d3fe47134bc1fa954",
-   "sha256": "1pj7b8ppkbjp8q5dzw5v086v8lp1gv1il6qc65l4nlm8p5iicvzq"
+   "commit": "45ec466d2945c2893ca4d6b24ff3816fceb8f1b2",
+   "sha256": "0k6n9js7af5asj1cxpplc7blw92mrdp1s3p2pdcdbxkrk9qx020r"
   }
  },
  {
@@ -38234,15 +38410,15 @@
   "repo": "plandes/flex-compile",
   "unstable": {
    "version": [
-    20230805,
-    1653
+    20230808,
+    1453
    ],
    "deps": [
     "buffer-manage",
     "dash"
    ],
-   "commit": "58890e08800059550565a20dc7029e8bcccc55de",
-   "sha256": "1q5604da9b9gmg1ci5931fzwrqzkc5n5f02mcfvdk7vfhsakdlaj"
+   "commit": "17b2b16f8867312a868f338a49ba8615d2d23461",
+   "sha256": "0c37vzfd5c4k502bbx6qnc6046dsqy75g6nmaxx756f6p6nng5vq"
   },
   "stable": {
    "version": [
@@ -38280,23 +38456,23 @@
   "repo": "wanderlust/flim",
   "unstable": {
    "version": [
-    20230205,
-    1423
+    20230808,
+    1153
    ],
    "deps": [
     "apel",
     "oauth2"
    ],
-   "commit": "2cf5a7891090faca8de725b1d3743dcedf233ea2",
-   "sha256": "1wsnipyl3blldcl8ynmpj1mxfvl7kjmxd8gapl83vqd3r0l9cr6q"
+   "commit": "80b8121f05a5a0d7fcfe3e54085467a646dd2028",
+   "sha256": "02shd2mp9ywncn0wxgrijn0i8fa69kfx1y6nh5jjd64dyiczmskk"
   }
  },
  {
   "ename": "flimenu",
-  "commit": "0ffc67a266de3d58553b27325b7fc6937df425be",
-  "sha256": "1xr28kprkq9xwy2f7b3wnjr25a8avm2lfcyi8853jygkm2vmnsx1",
+  "commit": "c6f5bc020afdb543abe1a033f657f1dc3539893a",
+  "sha256": "1bf7jzk4fd3slhqgk9s1kvy62cb1zm6p3vzb9h0s3aai81798ymi",
   "fetcher": "github",
-  "repo": "IvanMalison/flimenu",
+  "repo": "colonelpanic8/flimenu",
   "unstable": {
    "version": [
     20200810,
@@ -38448,11 +38624,11 @@
   "repo": "amake/flutter.el",
   "unstable": {
    "version": [
-    20221225,
-    944
+    20230811,
+    458
    ],
-   "commit": "684f15ea19c4a7947eda945cb6e58a67baec8e90",
-   "sha256": "0nqzy8b27nxfpg7gh5wdh1h3dbsapa4nh4gs0yx2x1a4r3v2lh0v"
+   "commit": "64b3f50a2008357359f1c4eea0e97c93070df7d4",
+   "sha256": "0vhxszc3km670aslcfmi56xvvv130g8bknh6pyqnic4x3zsvm9jz"
   }
  },
  {
@@ -38581,8 +38757,8 @@
   "repo": "flycheck/flycheck",
   "unstable": {
    "version": [
-    20230306,
-    414
+    20230813,
+    620
    ],
    "deps": [
     "dash",
@@ -38590,8 +38766,8 @@
     "pkg-info",
     "seq"
    ],
-   "commit": "5f2ef177cb21ae8b73714575802beef04abd0f5e",
-   "sha256": "1bcd6527rnr0d51jkzvmvn1iz0z8phmm1yyvi1wjv96vf8y39cd9"
+   "commit": "773c3eb31ebeb6bb2f9f57d28177882ca7073df0",
+   "sha256": "0x01d41gqvgi7r96snswrik6l2nb1wzf6nd1wzm47a1qj0l46061"
   },
   "stable": {
    "version": [
@@ -38607,6 +38783,36 @@
    "sha256": "0dx6wqxz1yfp4shas4yn6abqc8bz21ks3glcyzznm3xspjdaq21s"
   }
  },
+ {
+  "ename": "flycheck-actionlint",
+  "commit": "325a02f78d732e8054d091fb82a69984cd3b5385",
+  "sha256": "05lpvskmlrn78jy2xwb20c8fi9jv1xq2bk6prwi91lqj36k4cf0v",
+  "fetcher": "github",
+  "repo": "tirimia/flycheck-actionlint",
+  "unstable": {
+   "version": [
+    20230802,
+    913
+   ],
+   "deps": [
+    "flycheck"
+   ],
+   "commit": "f3baf396b534f8b874d3ae885cc1dd53b5098dff",
+   "sha256": "14jjfgxgsaqnn36c51isx55lxbidyxh9dq3qa1baf44p259xy44p"
+  },
+  "stable": {
+   "version": [
+    0,
+    2,
+    0
+   ],
+   "deps": [
+    "flycheck"
+   ],
+   "commit": "f3baf396b534f8b874d3ae885cc1dd53b5098dff",
+   "sha256": "14jjfgxgsaqnn36c51isx55lxbidyxh9dq3qa1baf44p259xy44p"
+  }
+ },
  {
   "ename": "flycheck-ameba",
   "commit": "043b5acb0552272c523d642fd9f9dca438087068",
@@ -39601,14 +39807,14 @@
   "repo": "flycheck/flycheck-google-cpplint",
   "unstable": {
    "version": [
-    20220616,
-    1802
+    20230816,
+    734
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "93c5b26ec55d0df54bc230e2de0890fe074f35d3",
-   "sha256": "0f0713a0d9l92cy6xc5y1cg4pg88kq58krlz37bkfq3s20yfz097"
+   "commit": "59feb38c47cf95176636afc65325741a2d9ae6f3",
+   "sha256": "0d8ncrklyb6sslp8p64wjc92qfxrb3d1mx7ja2yf3g6jhs5r9p9n"
   },
   "stable": {
    "version": [
@@ -39801,6 +40007,25 @@
    "sha256": "136mdg21a8sqxhijsjsvpli7r7sb40nmf80p6gmgb1ghwmhlm8k3"
   }
  },
+ {
+  "ename": "flycheck-hl-todo",
+  "commit": "a088fc1ccb920a9c3d1bd32e4b1c7ac886fb17fe",
+  "sha256": "1ivdc0fxcb4y26517awv63flwf225qym8q54b40j7hlaxglndmzx",
+  "fetcher": "github",
+  "repo": "alvarogonzalezsotillo/flycheck-hl-todo",
+  "unstable": {
+   "version": [
+    20230807,
+    1500
+   ],
+   "deps": [
+    "flycheck",
+    "hl-todo"
+   ],
+   "commit": "16b66ea07e9d31950093ef0ff97d42b8e7ebf10f",
+   "sha256": "13f1anzf3013ia9ccp70sx9py2wpm64h1i9hadp504mmd14aqrgs"
+  }
+ },
  {
   "ename": "flycheck-hledger",
   "commit": "502709e2195bf0001891e438081e274fa3824af3",
@@ -41314,6 +41539,36 @@
    "sha256": "0rxw86xi9xgr0fp6wmd6hgqgqr9flk7p4lcr0052jhlwknj1nrx0"
   }
  },
+ {
+  "ename": "flymake-actionlint",
+  "commit": "c903a2d13307aabc11a963ebc36a438ef75c4b6c",
+  "sha256": "0b21fdhba0xxwa0197iml6f959v84f4jbcf2s1lhridq2wlijk3n",
+  "fetcher": "github",
+  "repo": "ROCKTAKEY/flymake-actionlint",
+  "unstable": {
+   "version": [
+    20230731,
+    753
+   ],
+   "deps": [
+    "flymake-easy"
+   ],
+   "commit": "98a47bc6ae2d31f699e98caf8093d5bb8cc04771",
+   "sha256": "1bcnqgwdyf7c8zim7jfaz2pfnldafnlqg65cklbydyhsa1rflh5b"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    0
+   ],
+   "deps": [
+    "flymake-easy"
+   ],
+   "commit": "59d1f17a52bd48ad39f18900c8c77255f9f37718",
+   "sha256": "1qg145crrkfbpfkqjisvshwr1x7xlvz4b2sj0srzcchnmrmn10l4"
+  }
+ },
  {
   "ename": "flymake-aspell",
   "commit": "b46e83f2ea2c4df1ef343c79c7e249605c9639b3",
@@ -41329,6 +41584,21 @@
    "sha256": "0b4758l06sy9lp9knvcgz9gy283rsf0g2m3qgpg3aya8bnja14dr"
   }
  },
+ {
+  "ename": "flymake-clippy",
+  "commit": "86d2018564549dfa7d67c9bc9fd9a790ec9173c2",
+  "sha256": "1ccv32dlzrvihq69bi3c2anryj7zafvlpbga11f4zy31qfi6ad2y",
+  "fetcher": "sourcehut",
+  "repo": "mgmarlow/flymake-clippy",
+  "unstable": {
+   "version": [
+    20230808,
+    2328
+   ],
+   "commit": "f488c7df2f56635dea0576ea2872c4c94b584a67",
+   "sha256": "1p43q8sqiimaz2m1hxgvb9b5l7cqiazwlw2rcivpma0xk4dhka1l"
+  }
+ },
  {
   "ename": "flymake-coffee",
   "commit": "cae2ac3513e371a256be0f1a7468e38e686c2487",
@@ -41588,14 +41858,25 @@
   "repo": "purcell/flymake-flycheck",
   "unstable": {
    "version": [
-    20220313,
-    924
+    20230826,
+    749
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "850a3f2f6908db5d4a3739e385b2c9fb3ad488f9",
-   "sha256": "1axr0wgmjr58fhhl2zwh5l4wd9x8h66rv2917ynxwq61p955wi87"
+   "commit": "cc50a97ee1384d260c56aca257a1dbf770084330",
+   "sha256": "05and3jmmfsdi1lhqg7lpsph5rn2p1jj036blrd762ipqb4s90v4"
+  },
+  "stable": {
+   "version": [
+    0,
+    1
+   ],
+   "deps": [
+    "flycheck"
+   ],
+   "commit": "bd278d47ee2cc4ea6b8bd1dcf502023f39823563",
+   "sha256": "0crf4c3488jfka685m04pr3g2maqpfxdnjx99x39ln3p8k3ld3r1"
   }
  },
  {
@@ -42352,6 +42633,24 @@
    "sha256": "1j6v1hdwp1jidx9i28gfkzp9hllzkw3r5qd3ggrb96lbqc5hmyi5"
   }
  },
+ {
+  "ename": "flymake-relint",
+  "commit": "955201925a17e1259eb17872c772701620c43003",
+  "sha256": "1p67r3g8pk3fq7kqfh37k4vizpkvhs5daiq3406ljyp5q3nscij8",
+  "fetcher": "github",
+  "repo": "liuyinz/flymake-relint",
+  "unstable": {
+   "version": [
+    20230803,
+    120
+   ],
+   "deps": [
+    "relint"
+   ],
+   "commit": "cded537b8208e87632e1fb5b9bdc819a736eb9a3",
+   "sha256": "17p3ffbjv362gbncajfpj3113h1iaz0hd7zq6svfwqhd22075xg6"
+  }
+ },
  {
   "ename": "flymake-ruby",
   "commit": "cae2ac3513e371a256be0f1a7468e38e686c2487",
@@ -43199,11 +43498,11 @@
   "repo": "usaoc/elisp-for",
   "unstable": {
    "version": [
-    20230507,
-    702
+    20230808,
+    1022
    ],
-   "commit": "81f97e3f10c3ea9eb29759c2442dcf919d95d842",
-   "sha256": "08kgmd96fr4wy4win7hx213bndjy411rhnzn6cd3blhmvv2cirmz"
+   "commit": "9af133104995be358c019fa24301db7d8c55e9ff",
+   "sha256": "1jaf3qn6z3jid83srkvcj97xs44d0miv4kq8dabns6sahl51gqql"
   },
   "stable": {
    "version": [
@@ -43303,8 +43602,8 @@
   "repo": "magit/forge",
   "unstable": {
    "version": [
-    20230723,
-    47
+    20230808,
+    2212
    ],
    "deps": [
     "closql",
@@ -43318,8 +43617,8 @@
     "transient",
     "yaml"
    ],
-   "commit": "ecbcce94a5581077f8e1cda3e3f2a66c6dd52766",
-   "sha256": "1nq6xiq1hsrl0y7md16ddnkr2ycrsdbf2jjqjyaj3ldvdx9zbs6d"
+   "commit": "dc777b64ad33d0b70dc2067af8401a9598d21764",
+   "sha256": "16n0a2376b5516g05g4ax42bl20kylpa1sdbkwvphd7n58agvz95"
   },
   "stable": {
    "version": [
@@ -43608,20 +43907,20 @@
  },
  {
   "ename": "frame-mode",
-  "commit": "1e83da89eeee834cc14c0b128d55ef3634f76fd0",
-  "sha256": "0ch58x07fnsx3v3r9cvcmqrqws121m8achjilhqk988hkg7y47c8",
+  "commit": "3d66f9db06b33aa019467cef0a8eba6c3fa2b530",
+  "sha256": "1jhzqlvl23i8y8fpzrrnjh0h7phss0wc333krd9c890c8r1q7yfc",
   "fetcher": "github",
-  "repo": "IvanMalison/frame-mode",
+  "repo": "colonelpanic8/frame-mode",
   "unstable": {
    "version": [
-    20190710,
-    2030
+    20230823,
+    1850
    ],
    "deps": [
     "s"
    ],
-   "commit": "ae2366969927c9f89ea07c999bef382b0b47cac1",
-   "sha256": "0fr4rc6axgk98sinsmqr6zhd2ba4djijmbpkha2vs1qn31p1z4g7"
+   "commit": "ab5e568a7c7259d31c252c263458bd76490241d0",
+   "sha256": "044ppidaapay08nw4gv85ir5ivxwwbys0gdvg6mbpf142qk093hb"
   }
  },
  {
@@ -44182,25 +44481,25 @@
   "repo": "factor/factor",
   "unstable": {
    "version": [
-    20230120,
-    1737
+    20230824,
+    1321
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "25236d56df9b39c607a6af75d4e16273201031bd",
-   "sha256": "0rd0hgcxafbji2gs7lwxbcchcq8qai1yrrh6rld3cfwi83qkm3jn"
+   "commit": "e10b64dbc53a8583098e73580a1eb9ff4ce0c709",
+   "sha256": "0fscknmhqc1lzjrv920wlch33vbxkys4290n51r9mrgz830lg41s"
   },
   "stable": {
    "version": [
     0,
-    98
+    99
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "7999e72aecc3c5bc4019d43dc4697f49678cc3b4",
-   "sha256": "0d8zs78xnk1wqh821hs8zyjv9lphj2xmxclnr969y1d9axcblaxj"
+   "commit": "e10b64dbc53a8583098e73580a1eb9ff4ce0c709",
+   "sha256": "0fscknmhqc1lzjrv920wlch33vbxkys4290n51r9mrgz830lg41s"
   }
  },
  {
@@ -44707,11 +45006,11 @@
   "repo": "wavexx/gcode-mode.el",
   "unstable": {
    "version": [
-    20221205,
-    116
+    20230823,
+    2141
    ],
-   "commit": "3b17b5ba85e5a05dac79b15b5231ad41f0a0fce5",
-   "sha256": "1i515clygcknp3f1rcf5kl63cx29vmqqkmfg4gk78s1pdika06qi"
+   "commit": "4b54553a698d81e52dde14037df94774c7f30b95",
+   "sha256": "13nafw4rz1xfzcag0390xxs1nqadplvkrkiw72h0i8y2kwa9yya3"
   }
  },
  {
@@ -44823,25 +45122,26 @@
   "repo": "emacs-geiser/geiser",
   "unstable": {
    "version": [
-    20230719,
-    2251
+    20230806,
+    1857
    ],
    "deps": [
     "project"
    ],
-   "commit": "761c65be5763a0cac161f2d9ea9dec510f58b83d",
-   "sha256": "1xzh5wfdgjq5ajd3siq07byy1a0hp7vmlv3qy06f87jk6k97plww"
+   "commit": "d743a8cd1df4101a6dc2226ccfc3b4883ec761c5",
+   "sha256": "1jbjhljjbwz2inh8x0ivsx6l1amm550cji6q2rdaay2jl8a8db0q"
   },
   "stable": {
    "version": [
     0,
-    29
+    29,
+    1
    ],
    "deps": [
     "project"
    ],
-   "commit": "761c65be5763a0cac161f2d9ea9dec510f58b83d",
-   "sha256": "1xzh5wfdgjq5ajd3siq07byy1a0hp7vmlv3qy06f87jk6k97plww"
+   "commit": "d743a8cd1df4101a6dc2226ccfc3b4883ec761c5",
+   "sha256": "1jbjhljjbwz2inh8x0ivsx6l1amm550cji6q2rdaay2jl8a8db0q"
   }
  },
  {
@@ -45436,8 +45736,8 @@
   "repo": "sigma/gh.el",
   "unstable": {
    "version": [
-    20221204,
-    1817
+    20230825,
+    1217
    ],
    "deps": [
     "cl-lib",
@@ -45445,8 +45745,8 @@
     "marshal",
     "pcache"
    ],
-   "commit": "e1423a54fc97924e75d1fde27911c3c678a7d6c3",
-   "sha256": "1fr4pikcjasqy41g86pjwhz3alky42m2z7ziag051xhcd8nlm51s"
+   "commit": "b5a8d8209340d49ad82dab22d23dae0434499fdf",
+   "sha256": "1vab2qdjyv4c3hfp09vbkqanfwj8ip7zi64gqbg93kf1aig1qgl9"
   },
   "stable": {
    "version": [
@@ -45993,16 +46293,16 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20230731,
-    908
+    20230821,
+    1659
    ],
    "deps": [
     "compat",
     "transient",
     "with-editor"
    ],
-   "commit": "9e95c2381375cb064d54a6afe70d61140da6fa30",
-   "sha256": "1cyinp10lrgc3f68k55dxaaf3xj1pr28yflr2y2f6wms93yka2gs"
+   "commit": "6f54443aaaa0a822cc245dc6c66d2033c7dc0900",
+   "sha256": "17imm868lq6np7hc3w3fccfmh39ai0rdkmj8gxm81wpy8i8b7lsf"
   },
   "stable": {
    "version": [
@@ -46798,10 +47098,10 @@
  },
  {
   "ename": "github-search",
-  "commit": "733a808400858513137e0e3d7d38b5b25e8ddc5a",
-  "sha256": "1pwrzbbwnq0il5494561fyvkr0vmm5jqlvpffgkk28c54vs7ms0b",
+  "commit": "1d8f08be65df326c35df502d819b4a4c5bff8145",
+  "sha256": "0bki9kwhnf54ypzxpdqlwzbz7k4yc8slv3sz1q3wqrkdi2fldiqz",
   "fetcher": "github",
-  "repo": "IvanMalison/github-search",
+  "repo": "colonelpanic8/github-search",
   "unstable": {
    "version": [
     20190624,
@@ -47063,10 +47363,10 @@
  },
  {
   "ename": "gitolite-clone",
-  "commit": "855ea20024b606314f8590129259747cac0bcc97",
-  "sha256": "0mv2bdfqqq47wgikkm5kwpr8gajylf1yzk2j6cxljz09amgq6c8q",
+  "commit": "8095219ddb48e584df8a7c8b02ac4b80e4cd401c",
+  "sha256": "1ql2spba267kvlw5xmbp0wfy9qw4gz6jwbm7bmxpghxrqwm4d90q",
   "fetcher": "github",
-  "repo": "IvanMalison/gitolite-clone",
+  "repo": "colonelpanic8/gitolite-clone",
   "unstable": {
    "version": [
     20160609,
@@ -47546,11 +47846,11 @@
   "repo": "hexmode/gnus-alias",
   "unstable": {
    "version": [
-    20150316,
-    42
+    20230818,
+    1830
    ],
-   "commit": "9447d3ccb4c0e75d0468899cccff7aa249657bac",
-   "sha256": "1i278npayv3kfxxd1ypi9n83q5l402sbc1zkm11pf8g006ifqsp4"
+   "commit": "cf1783a9294bc2f72bfafcaea288c159c4e3dee5",
+   "sha256": "0cs0cyi7hj7ga9aiqz4dafc07xrk3l5g9zzlbda9l90xbvyfssa0"
   }
  },
  {
@@ -48108,11 +48408,11 @@
   "repo": "dominikh/go-mode.el",
   "unstable": {
    "version": [
-    20230624,
-    2315
+    20230823,
+    2304
    ],
-   "commit": "f21347ae9cf68ea33031bf5125896e8f16c8183c",
-   "sha256": "17shrclbv0agz579wgsc49rlypx02x1w4zyikijdb4fz0lzq8skr"
+   "commit": "8dce1e3ba1cdc34a856ad53c8421413cfe33660e",
+   "sha256": "0l002gcjmwrfkc4972hc8sal6xaja05s50rg7cbv2q9axb18rcqj"
   },
   "stable": {
    "version": [
@@ -49013,11 +49313,11 @@
   "repo": "brownts/gpr-ts-mode",
   "unstable": {
    "version": [
-    20230719,
-    1141
+    20230813,
+    1727
    ],
-   "commit": "2fac9f29e446c202566e0cc83042de33758aad17",
-   "sha256": "1w54vckl4axjr599rm8q7slkjyrrfrfgnqc0s4yczh3fh95l9i9g"
+   "commit": "2e4f89743b115b3e09f0574d0a6e67a7422c554c",
+   "sha256": "0g5pxggra2ijlfyw25bp4j8i741pmn0mxy0srqdwvhjlmpy57nhr"
   }
  },
  {
@@ -49117,14 +49417,14 @@
   "repo": "karthink/gptel",
   "unstable": {
    "version": [
-    20230806,
-    41
+    20230813,
+    1808
    ],
    "deps": [
     "transient"
    ],
-   "commit": "c0ffce0849c8596d763d0ad603b9d67f75e93161",
-   "sha256": "11i5w3fb5x231xg4swmkgr022805rs8q3lv54g42111hv4a1d3xr"
+   "commit": "f0b18c5f8bad3fb67f8e2c40b97ad0104aded723",
+   "sha256": "0v1nafa15qqk0m7j1yb7p2dqgf33hk3a5jyihk48vi8nzrabkyrh"
   },
   "stable": {
    "version": [
@@ -50441,11 +50741,11 @@
   "repo": "idlip/haki",
   "unstable": {
    "version": [
-    20230802,
-    729
+    20230814,
+    1414
    ],
-   "commit": "522948af6b7d562d70e366dfce152464f058b8ea",
-   "sha256": "0wyqagjlqnd8r40k33s5h5lm3fclgaaws48crigprf6rs307hqvm"
+   "commit": "bfa02d87b8b56965fbcc84d2662799a8e78198f6",
+   "sha256": "0kgqdzf9q3pxpmdn6kppjchv973v8nkghdp3rd83gkkjifgg7kjm"
   }
  },
  {
@@ -50877,19 +51177,19 @@
   "repo": "haskell/haskell-mode",
   "unstable": {
    "version": [
-    20230806,
-    1107
+    20230816,
+    1227
    ],
-   "commit": "79af559b6d750aff32a916a81cc4fb63ecfd588d",
-   "sha256": "03j94fgw1bljbjqmikbn9mnrfifxf7g9zrb727zmnnrjwyi0wd4n"
+   "commit": "3e146c1a89db257bb75c7b33fa2a5a1a85aabd51",
+   "sha256": "1vckkl5jhijzqwfj9q26rjdkwhavci1v8wf9wjy3c5hsid3vd0bz"
   },
   "stable": {
    "version": [
     17,
-    3
+    4
    ],
-   "commit": "6695ab8c601eae863b415dc3cc81d576471e3ce6",
-   "sha256": "0q7rqksxj0imp5mj3pb8api47fsrmcrh9graqkqg2mh9fvlprykq"
+   "commit": "79af559b6d750aff32a916a81cc4fb63ecfd588d",
+   "sha256": "03j94fgw1bljbjqmikbn9mnrfifxf7g9zrb727zmnnrjwyi0wd4n"
   }
  },
  {
@@ -51204,30 +51504,30 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20230806,
-    1431
+    20230825,
+    2026
    ],
    "deps": [
     "helm-core",
     "popup",
     "wfnames"
    ],
-   "commit": "663e98024c4ec322766010183901b2a4067fac68",
-   "sha256": "1a9785x2zw87zar2ywj7l7p9xc67n0bdz3vmi0325aqz4swbmfym"
+   "commit": "ba715602380efe758e3d1714106fc9e65ec8e793",
+   "sha256": "1m7x3jby0rh7103fmbigc3q4kiflns2yb7nyj32z4hy0z3fmpz3w"
   },
   "stable": {
    "version": [
     3,
     9,
-    3
+    4
    ],
    "deps": [
     "helm-core",
     "popup",
     "wfnames"
    ],
-   "commit": "e347a2c98438e2dbb5b1f681729f00c0e816ffc6",
-   "sha256": "1mqr16vdlc2fqm5xkfrx5ll5iv61i7b63l1mpv48sl5rv2g8kb44"
+   "commit": "497f479ec113583c2570c03a526c999e3d410f95",
+   "sha256": "0p3031qa3vdy483yw4hvhrrs1xcfhgl7f0ab5m8kixfnr3facad9"
   }
  },
  {
@@ -52079,26 +52379,26 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20230806,
-    517
+    20230824,
+    817
    ],
    "deps": [
     "async"
    ],
-   "commit": "e347a2c98438e2dbb5b1f681729f00c0e816ffc6",
-   "sha256": "1mqr16vdlc2fqm5xkfrx5ll5iv61i7b63l1mpv48sl5rv2g8kb44"
+   "commit": "46819f85af7b879df1118bf7f997ffb64da3f98a",
+   "sha256": "0ivlcp5b2mmy6snyx7k8zkvgma66wiz00ggbkf4kfibyranx6qzp"
   },
   "stable": {
    "version": [
     3,
     9,
-    3
+    4
    ],
    "deps": [
     "async"
    ],
-   "commit": "e347a2c98438e2dbb5b1f681729f00c0e816ffc6",
-   "sha256": "1mqr16vdlc2fqm5xkfrx5ll5iv61i7b63l1mpv48sl5rv2g8kb44"
+   "commit": "497f479ec113583c2570c03a526c999e3d410f95",
+   "sha256": "0p3031qa3vdy483yw4hvhrrs1xcfhgl7f0ab5m8kixfnr3facad9"
   }
  },
  {
@@ -53663,15 +53963,28 @@
   "repo": "julienXX/helm-lobste.rs",
   "unstable": {
    "version": [
-    20150213,
-    1546
+    20230820,
+    1403
    ],
    "deps": [
     "cl-lib",
     "helm"
    ],
-   "commit": "4121b232aeded2f82ad2c8a85c7dda17ef9d97bb",
-   "sha256": "0nkmc17ggyfi7iz959mvzh6q7116j44zqwi7ydm9i8z49xfpzafy"
+   "commit": "3a1af0d063ca24fe0187daff12110171b942c7d3",
+   "sha256": "1kmj8nms1lsfj00n4s1bpnl8l4z3sqfrk4f03px0xwgzi77bvk4a"
+  },
+  "stable": {
+   "version": [
+    0,
+    8,
+    0
+   ],
+   "deps": [
+    "cl-lib",
+    "helm"
+   ],
+   "commit": "3a1af0d063ca24fe0187daff12110171b942c7d3",
+   "sha256": "1kmj8nms1lsfj00n4s1bpnl8l4z3sqfrk4f03px0xwgzi77bvk4a"
   }
  },
  {
@@ -53682,14 +53995,14 @@
   "repo": "emacs-helm/helm-ls-git",
   "unstable": {
    "version": [
-    20230621,
-    1538
+    20230819,
+    1409
    ],
    "deps": [
     "helm"
    ],
-   "commit": "78418a73ca7e796bc95da47a0f3d6bfa0af382b5",
-   "sha256": "1giwvi1ds7s9ljymjmk36r10cxa1jc2gbssl67m0bqmpsi3vzxmq"
+   "commit": "d48113dd727073d99c2dc4ac39d5daf1676133e5",
+   "sha256": "00r26y6bdlhymhxrmr1ib3kl3p5c8naqsj9y29lml8b2r4phhr1i"
   },
   "stable": {
    "version": [
@@ -54180,8 +54493,8 @@
  },
  {
   "ename": "helm-org-recent-headings",
-  "commit": "9ac277ed37b6dd8b7c9d31a283442d5365d9e7f9",
-  "sha256": "0n2bqiaqyk2hkbwa5wk9y1wyms9vin95f515m8crkqyh7g2rnsia",
+  "commit": "e6bad1e40f5598e7f910edc06592a02f3e44141f",
+  "sha256": "1wb2z6m63fc1491vb8265anskhs1hx5haa2gbj7mp2q7ymjvvs3d",
   "fetcher": "github",
   "repo": "alphapapa/org-recent-headings",
   "unstable": {
@@ -54208,8 +54521,8 @@
   "repo": "alphapapa/org-rifle",
   "unstable": {
    "version": [
-    20221024,
-    1943
+    20230821,
+    1927
    ],
    "deps": [
     "dash",
@@ -54217,8 +54530,8 @@
     "helm",
     "s"
    ],
-   "commit": "74725b63e71b1c941f354e6c8a2cf8b5ee7ef563",
-   "sha256": "0qfr98i07k2irxfgw92nhwpab9q7lbzfyczkj0qlkwn9lrdj6blk"
+   "commit": "03a52265040b8c6510a8269213d750c451779c38",
+   "sha256": "0wgphpa9qymrc36i4wniwm9dddx6inmj2mdv7hkb1kbld3b5apsg"
   },
   "stable": {
    "version": [
@@ -54439,15 +54752,15 @@
   "repo": "tumashu/helm-posframe",
   "unstable": {
    "version": [
-    20211103,
-    236
+    20230822,
+    2030
    ],
    "deps": [
     "helm",
     "posframe"
    ],
-   "commit": "87461b52b6f3f378c63642a33f584d4a4ba28351",
-   "sha256": "1hmf1l6hmir0kvpl5h0wk4l17nmk0lfi659lvg89jc1sm18v2xv9"
+   "commit": "0b6bb016f0ff4980860a9d00574de311748c40b0",
+   "sha256": "1asw6q53xbk7xc0da4w03f8p5z3jhfhg16ggwslgwxx8vjv5zvg7"
   }
  },
  {
@@ -55916,8 +56229,8 @@
   "repo": "Wilfred/helpful",
   "unstable": {
    "version": [
-    20230730,
-    1732
+    20230808,
+    1519
    ],
    "deps": [
     "dash",
@@ -55925,8 +56238,8 @@
     "f",
     "s"
    ],
-   "commit": "6f8991a72c83d904725a9d6c00de2cabbef32de9",
-   "sha256": "14f1bdcpd8jq912d0rsyj9ajxf8p98rgyc7msx1c24wrknaspjh0"
+   "commit": "c57ff0d284b50ff430fe1f13fd48deaa0d1a910e",
+   "sha256": "1hw4v1nm71yzlk9pcyp1gi79fwhsadb1a8jqrf9flbglc6bpnz78"
   },
   "stable": {
    "version": [
@@ -56011,8 +56324,8 @@
   "repo": "licht1stein/heroku.el",
   "unstable": {
    "version": [
-    20230704,
-    1217
+    20230811,
+    1244
    ],
    "deps": [
     "dash",
@@ -56020,14 +56333,14 @@
     "transient",
     "ts"
    ],
-   "commit": "22b2b8442de444011fb2306f6a50bbe898cd1fc3",
-   "sha256": "0cv0jabbhl49dfks718bcl5hjq6niamyrsarlq87hqbw6603i5qb"
+   "commit": "b76db3801d759baece7865b238e99e494506dbeb",
+   "sha256": "1k7l7l2fhxyphbcrbdvj5rk98ma9xylcvlv9fm28ccd8ynzdfsrg"
   },
   "stable": {
    "version": [
     1,
     0,
-    0
+    1
    ],
    "deps": [
     "dash",
@@ -56035,8 +56348,8 @@
     "transient",
     "ts"
    ],
-   "commit": "22b2b8442de444011fb2306f6a50bbe898cd1fc3",
-   "sha256": "0cv0jabbhl49dfks718bcl5hjq6niamyrsarlq87hqbw6603i5qb"
+   "commit": "b76db3801d759baece7865b238e99e494506dbeb",
+   "sha256": "1k7l7l2fhxyphbcrbdvj5rk98ma9xylcvlv9fm28ccd8ynzdfsrg"
   }
  },
  {
@@ -56983,11 +57296,11 @@
   "repo": "ideasman42/emacs-hl-prog-extra",
   "unstable": {
    "version": [
-    20230709,
-    2303
+    20230820,
+    39
    ],
-   "commit": "3ac2508a2220138ef97155624cb2f12e74b985a2",
-   "sha256": "0dm27j3m8ibrylfmmcvksimq6dl6d1xxrrfm6g105vim92rv86fv"
+   "commit": "b9a6a5d982b000d26ab365f16b4d5fdced2a3736",
+   "sha256": "0hl0bh1gnjianlx9kb451432afj9126kcqd9p03x6bicymfb67h2"
   }
  },
  {
@@ -57020,14 +57333,14 @@
   "repo": "tarsius/hl-todo",
   "unstable": {
    "version": [
-    20230428,
-    1332
+    20230816,
+    1415
    ],
    "deps": [
     "compat"
    ],
-   "commit": "b27cddf7373408681cc949c8ef829f87a01ed3f3",
-   "sha256": "1d9mkbd33zyx540ilp1vz8fgckvxv0qd2vyjgz11zh1qv1pfk8gh"
+   "commit": "0faf8569b67f5b23891416d9e7a67e3843338f2a",
+   "sha256": "0pl1iylf76vhfzhrqxbsknh9mw0gfqzng22i2aasjd0ljdgh4nxi"
   },
   "stable": {
    "version": [
@@ -57334,11 +57647,11 @@
   "repo": "axelf4/hotfuzz",
   "unstable": {
    "version": [
-    20230528,
-    1112
+    20230824,
+    1457
    ],
-   "commit": "8bd60d49918995fb9640cfbc2dd149299e7756a8",
-   "sha256": "07ryqqjjvqsckkibx9nvzlbv5w86r136y21jdwrqvrl7adz6w42y"
+   "commit": "3076cb250d0cb7ac6c3ec746dc4ccfea09ccdb25",
+   "sha256": "0hc13big8cnqf19cjcdwq9k1plpc9401hf2ddxf4vd0gyqlxlsxn"
   }
  },
  {
@@ -57426,16 +57739,16 @@
   "repo": "thanhvg/emacs-howdoyou",
   "unstable": {
    "version": [
-    20220715,
-    1720
+    20230816,
+    1650
    ],
    "deps": [
     "org",
     "promise",
     "request"
    ],
-   "commit": "f6c659a45f59a08546578c169524a12f0945c29b",
-   "sha256": "1iljws88j4jdqxyzcgssak3sra54645my8ls4n8lf6fygcnbvg2c"
+   "commit": "5a8d7878689d2c4fedbe040268bd5a43c169d16f",
+   "sha256": "0qmpwrw5slzrk7amicw9qj9pqz1wq1i7vkknvv85vbyvp0r6qz7b"
   }
  },
  {
@@ -58049,8 +58362,8 @@
   "repo": "ushin/hyperdrive.el",
   "unstable": {
    "version": [
-    20230725,
-    2050
+    20230826,
+    559
    ],
    "deps": [
     "compat",
@@ -58058,8 +58371,8 @@
     "persist",
     "plz"
    ],
-   "commit": "470684f3ef3ac49615691160ee42caaa27ca40ba",
-   "sha256": "0bnhjnhb1gqk4svn4r3czwzjcaxa4ca202isj2fykzdnxn1xlki0"
+   "commit": "74c5e32fae0077ea3cf8b4ff85a5468adf5ed953",
+   "sha256": "0h1shris8x9h0fsxr7mi7nwl9pi6bsc7c19arym5g8k9s2g54ihs"
   }
  },
  {
@@ -58262,20 +58575,20 @@
   "repo": "ngraves/ibrowse.el",
   "unstable": {
    "version": [
-    20230720,
-    715
+    20230813,
+    2116
    ],
-   "commit": "ed345cf0c4bd617caf8377dcf6472a4ebd68abd8",
-   "sha256": "043q3p7zlgnf2wiflfx63x8krdm5wxkb6zd9rzrddd6j5j2npzzh"
+   "commit": "0ace95c948b8fae87aaf08cc2b80ceb0b1713835",
+   "sha256": "0dqdldb5hmb6r99fkx1cjfr1b40nvf4i6hh44rk8y78kw9yfd4s1"
   },
   "stable": {
    "version": [
     0,
     2,
-    0
+    3
    ],
-   "commit": "2f82f9db95d45cb541ef22eceb7e16638d88ab36",
-   "sha256": "04ksiqgfg1xxych2hvqrf8yyrp3w2ah52q4sdf626pj3hp0vh1iv"
+   "commit": "0ace95c948b8fae87aaf08cc2b80ceb0b1713835",
+   "sha256": "0dqdldb5hmb6r99fkx1cjfr1b40nvf4i6hh44rk8y78kw9yfd4s1"
   }
  },
  {
@@ -58324,25 +58637,27 @@
   "repo": "purcell/ibuffer-projectile",
   "unstable": {
    "version": [
-    20200805,
-    604
+    20230817,
+    610
    ],
    "deps": [
-    "projectile"
+    "projectile",
+    "seq"
    ],
-   "commit": "ecbe482804a217b1471593f6c7a8b3d64f3cdc47",
-   "sha256": "0gcars1zmfrysq1n3bv40nwqsk821bz3pffrsjw14fg2mwjpmaxq"
+   "commit": "710ecac1578273bf31debe52870f5844472e3428",
+   "sha256": "1n9fqkwjxilzlb86ia95pjdv8lbgvsp8lwkw47v9kjvq2vnmarv5"
   },
   "stable": {
    "version": [
     0,
-    3
+    4
    ],
    "deps": [
-    "projectile"
+    "projectile",
+    "seq"
    ],
-   "commit": "504b0edaa0d937ce60ccc8fdf09f2dae0a90fbaf",
-   "sha256": "18cqxnwzzbkcj9jcaw89b210432yzhrl1dwsv48p0jbhfnr17k41"
+   "commit": "710ecac1578273bf31debe52870f5844472e3428",
+   "sha256": "1n9fqkwjxilzlb86ia95pjdv8lbgvsp8lwkw47v9kjvq2vnmarv5"
   }
  },
  {
@@ -58410,22 +58725,25 @@
   "repo": "purcell/ibuffer-vc",
   "unstable": {
    "version": [
-    20230530,
-    1713
+    20230817,
+    606
    ],
-   "commit": "ac07ed3db55059bfa4b22e762ad9475dda37f1a1",
-   "sha256": "1zw3pdvli3if4rl8r4mah3sbsxhl47325siqq3qs0k1bmwgyg0mf"
+   "deps": [
+    "seq"
+   ],
+   "commit": "1388d2ea18287c74a79d053619dbdfa9090c26a2",
+   "sha256": "0mnxh6annmys4h1xhc2c7l7ajp4pwvdg68n30x7a21ad9qlvizil"
   },
   "stable": {
    "version": [
     0,
-    11
+    12
    ],
    "deps": [
-    "cl-lib"
+    "seq"
    ],
-   "commit": "1249c1e30cf11badfe032ac3b1058f24ba510ace",
-   "sha256": "1mgn7b786j4hwq1ks012hxxgvrfn5rz90adi2j190gmjz60rc5g5"
+   "commit": "1388d2ea18287c74a79d053619dbdfa9090c26a2",
+   "sha256": "0mnxh6annmys4h1xhc2c7l7ajp4pwvdg68n30x7a21ad9qlvizil"
   }
  },
  {
@@ -59141,28 +59459,28 @@
   "repo": "KarimAziev/igist",
   "unstable": {
    "version": [
-    20230806,
-    1423
+    20230819,
+    1105
    ],
    "deps": [
     "ghub",
     "transient"
    ],
-   "commit": "87e71a596ae004f0ee3480753a03ab76f9eb927c",
-   "sha256": "1haq4cibqxbbj0wz51q3fbqsaz7qapjxkdal1d8yc7lmqdpjfd7d"
+   "commit": "64e6b1a865f51a02116a26ebac7e80b852e9e563",
+   "sha256": "0mk77p5iw04jrndjkz93kxsih1fqqc668w398nw9f62dir8lzl5v"
   },
   "stable": {
    "version": [
     1,
-    1,
-    0
+    4,
+    1
    ],
    "deps": [
     "ghub",
     "transient"
    ],
-   "commit": "b8944d96746c3a77d7a6340b679c69025a6ee840",
-   "sha256": "0y24i1wjhrn2mvzkbq4a6kqb372mcdvfs36qmwm08lxpwnr3s0fi"
+   "commit": "64e6b1a865f51a02116a26ebac7e80b852e9e563",
+   "sha256": "0mk77p5iw04jrndjkz93kxsih1fqqc668w398nw9f62dir8lzl5v"
   }
  },
  {
@@ -59752,11 +60070,11 @@
   "repo": "jcs-elpa/indent-control",
   "unstable": {
    "version": [
-    20220930,
-    2107
+    20230817,
+    2115
    ],
-   "commit": "586b955dde5a0699fca76db28ad0d6c3e4141a27",
-   "sha256": "00jjkfa7aj5sssdsbkyh7crs2y6j3h9gyj3gmdapj8hk1wkbnc9a"
+   "commit": "f8f5511c4bffb1371bcb3b712b32ae6c832c15bb",
+   "sha256": "0wkwv2fjgsy4avarf6s4znjxaj2jscmlc8phpjhwdph627zpgyvb"
   },
   "stable": {
    "version": [
@@ -59818,9 +60136,21 @@
   "ename": "indent-lint",
   "commit": "570bde6b4b89eb74eaf47dda64004cd575f9d953",
   "sha256": "0q2d5bbbz79krrhg60glxj62j017g3wrac66cjzlkk1zf37x8fll",
-  "error": "Not in archive",
   "fetcher": "github",
   "repo": "conao3/indent-lint.el",
+  "unstable": {
+   "version": [
+    20230822,
+    46
+   ],
+   "deps": [
+    "async",
+    "async-await",
+    "promise"
+   ],
+   "commit": "aee76faf54a55e0bcb5dc07a667d7f5999299c9b",
+   "sha256": "19yixxsrwdm4wqch5011mk4gimsyh9rqzvrxkg7l7baa7am8v902"
+  },
   "stable": {
    "version": [
     1,
@@ -60049,11 +60379,11 @@
   "repo": "nonsequitur/inf-ruby",
   "unstable": {
    "version": [
-    20230304,
-    1512
+    20230822,
+    1406
    ],
-   "commit": "6f1df882ab319758af43877fa20465f6566efbf3",
-   "sha256": "11my63lfb3lcd2df0ych1hq3c3jcriws4ljvrmx1qqgxphli3dsm"
+   "commit": "03475ac1cca410ee63a523f5c63f859cfafe1aeb",
+   "sha256": "0dc01y4cnkv2sbk93nc4y4wk49qd38zkzr9n86qdzcaqg6qqpgz0"
   },
   "stable": {
    "version": [
@@ -61209,14 +61539,14 @@
   "repo": "pythonic-emacs/isortify",
   "unstable": {
    "version": [
-    20221121,
-    1816
+    20230821,
+    1632
    ],
    "deps": [
     "pythonic"
    ],
-   "commit": "2751fb23eea4a40437e7d9bca77cbc9c06b44f3d",
-   "sha256": "09j042cl7mvhbp1r1fzxl17qc9z5ba0s6h5nwjx1yph7x1f7gmcf"
+   "commit": "5ee404c5bee2772b4f3ee424df0a5b0aef7e6982",
+   "sha256": "1m4pxjxkxb8j2haxaynx7k2n8d1128jnmdbcxl63plr0x8a97z2f"
   }
  },
  {
@@ -62623,11 +62953,11 @@
   "repo": "donderom/jazz-theme",
   "unstable": {
    "version": [
-    20230722,
-    1307
+    20230814,
+    1916
    ],
-   "commit": "1905841af1df7b7075dcc8e1e3df4a9b5022f4a8",
-   "sha256": "08c9yhk00dwiyp73pgjdbyjngsmj8gpfkzb2x2sigsnwzv0hg8zn"
+   "commit": "b936b392e3ea3b6968530e3d5e5fccb9c454b5f8",
+   "sha256": "19gkn5i685nyzgbapfkwgyyl9av2qlgpa0r8kwnvp1ynsgl4jlxm"
   }
  },
  {
@@ -63064,14 +63394,14 @@
   "repo": "minad/jinx",
   "unstable": {
    "version": [
-    20230730,
-    1200
+    20230816,
+    2045
    ],
    "deps": [
     "compat"
    ],
-   "commit": "416b76abd9c3155797329c2204cf50e535ad566c",
-   "sha256": "0j49mhy9xhm79b5pi64fl1gzlqcf0vw48kjww0d7xf7g76zq5a3c"
+   "commit": "417d95002fbf6737d6463e56d2633badff25522c",
+   "sha256": "0ymnn00y5w09ccy1y9nzij8ajgpgwjnpp8c7jpdhsgsv91wj0py9"
   },
   "stable": {
    "version": [
@@ -63149,11 +63479,11 @@
   "repo": "ideasman42/emacs-jit-lock-stealth-progress",
   "unstable": {
    "version": [
-    20230117,
-    117
+    20230808,
+    1342
    ],
-   "commit": "0a6881b887f846f224c939c598bf0807bde2018e",
-   "sha256": "1m57j6m9f1x79bgffgh86f9ffpmvk06vph2shk0ap1is4qbbckqx"
+   "commit": "46d7a8a02a01c81125e35c81fdec5295bb4cbcd2",
+   "sha256": "0gzp5ml553kz5abh6fby11h4f3fqrbl8p5vr21c9yifc7wwjhc37"
   }
  },
  {
@@ -63297,11 +63627,11 @@
   "repo": "ljos/jq-mode",
   "unstable": {
    "version": [
-    20220610,
-    1119
+    20230823,
+    1003
    ],
-   "commit": "071c1c29bac30351ad338136f2b625e5601365cd",
-   "sha256": "0idn59kab5y764vs9wnyrdfi4nf9rqyh727yv245afcq71g8zpzs"
+   "commit": "4d9e98e21642007bc32ba75a5c259760f1fcf451",
+   "sha256": "1jifbpa1wgljrzxyg93dhzcxrfmlnxnwlrgfs6627wl4sijh0msi"
   },
   "stable": {
    "version": [
@@ -63687,15 +64017,15 @@
   "repo": "isamert/jsdoc.el",
   "unstable": {
    "version": [
-    20230331,
-    647
+    20230808,
+    2224
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "10606a37f70cbf419590bbbc292fe1e800435ed5",
-   "sha256": "1pzklbg7nnlh94n7npf8iykgqzias4zj8a4qpymz8viq4ar4lswh"
+   "commit": "98129da2d6f4b938f9833be3f760d30ebd2986aa",
+   "sha256": "186kp34gsb4bjjpdv9bajrg3hxhp2gqlvbnaz4gbyp4dyqmwq1fq"
   }
  },
  {
@@ -63790,14 +64120,14 @@
   "repo": "taku0/json-par",
   "unstable": {
    "version": [
-    20230520,
-    549
+    20230819,
+    339
    ],
    "deps": [
     "json-mode"
    ],
-   "commit": "8d6f6adb24c08896fbc285b7144202074c2d6244",
-   "sha256": "0himbsm42sgjc576p45r1v5jqpr91lzi2s54lrj45gf0bixgvql3"
+   "commit": "9fff40e04a1956af6fcf48b5206e81143aec23f3",
+   "sha256": "05yxvl11b1nlv7f3wfxi7ai1q7h6pv6bqz2js0l1na9iy6qb3c7d"
   },
   "stable": {
    "version": [
@@ -63946,11 +64276,11 @@
   "repo": "iwahbe/jsonian",
   "unstable": {
    "version": [
-    20230724,
-    1446
+    20230826,
+    259
    ],
-   "commit": "43ab410a017f01bff89f83de3b450da46691e6a2",
-   "sha256": "062p516gqah2bkwcci7nxb1ccj4rk8rcxxss6h1rqfifmn0i1lgp"
+   "commit": "75ecae8a3f449b324706700e4e336abe46b8de04",
+   "sha256": "1637mrcgny5afl4n117w8r2aj9gnpiwlaljh7ckl91xchamhq0qa"
   },
   "stable": {
    "version": [
@@ -64159,8 +64489,8 @@
   "repo": "gcv/julia-snail",
   "unstable": {
    "version": [
-    20230804,
-    2013
+    20230822,
+    2225
    ],
    "deps": [
     "dash",
@@ -64169,8 +64499,8 @@
     "s",
     "spinner"
    ],
-   "commit": "a88755dcb46380d6df2cf54c8e82d5aa15780768",
-   "sha256": "0i4f8bixhzvf7zjpyw118qdrg19kl8kh8b3fq9hfsikgjv9fancx"
+   "commit": "42765152415657c04a413c241d13ed736226da29",
+   "sha256": "0crgs46cmi2h8jxbm45916zwn0yqhi9dzwg5dfx2jwxl0k4fkcvz"
   },
   "stable": {
    "version": [
@@ -64228,25 +64558,25 @@
   "repo": "shg/julia-vterm.el",
   "unstable": {
    "version": [
-    20220912,
-    246
+    20230815,
+    2318
    ],
    "deps": [
     "vterm"
    ],
-   "commit": "e4d1c28935c47429442ddfcd735cb8d8c2d8db66",
-   "sha256": "0q11f5f7j7rwzd4n1r84cfzx8cw631h4nfykjqrm5zbgkc9zmfd0"
+   "commit": "6d67b618a6f2714d283095b088b12859fb663df9",
+   "sha256": "02al9s2fb9a1nf6s31szbh0pxw32rljj8fpmx9bs132c54x79ph8"
   },
   "stable": {
    "version": [
     0,
-    20
+    22
    ],
    "deps": [
     "vterm"
    ],
-   "commit": "738b9eb50b9febbca2bdcd5e880450eec707c1ee",
-   "sha256": "0fj7qxxizpz7lhq2nf47mfphcb1kjndgkvihhzjhvmhdxn0apmms"
+   "commit": "e4d1c28935c47429442ddfcd735cb8d8c2d8db66",
+   "sha256": "0q11f5f7j7rwzd4n1r84cfzx8cw631h4nfykjqrm5zbgkc9zmfd0"
   }
  },
  {
@@ -64442,29 +64772,30 @@
   "repo": "psibi/justl.el",
   "unstable": {
    "version": [
-    20230612,
-    1546
+    20230821,
+    318
    ],
    "deps": [
     "f",
+    "inheritenv",
     "s",
     "transient"
    ],
-   "commit": "e5393959ecfa935de99757ea83da2ad6777e5def",
-   "sha256": "0lrb1kczsnjs3ni72k912b08jssymy1hm9nj9ajz2vv9m71wjizl"
+   "commit": "30350ded297b74980e0cafb75030001a21531acf",
+   "sha256": "0gp0xfjr4a39gxx971wshd0xb0wdkkdc0lvnj87894kl3pq37fc2"
   },
   "stable": {
    "version": [
     0,
-    12
+    13
    ],
    "deps": [
     "f",
     "s",
     "transient"
    ],
-   "commit": "e5393959ecfa935de99757ea83da2ad6777e5def",
-   "sha256": "0lrb1kczsnjs3ni72k912b08jssymy1hm9nj9ajz2vv9m71wjizl"
+   "commit": "d8fae037a873b51e0b14b137f1c2b813dc89b853",
+   "sha256": "18br70n3jv6pxm3hrvlj5g01ja7lhkqw9661fz28v63liidnpbkh"
   }
  },
  {
@@ -64929,14 +65260,15 @@
   "repo": "seokbeomKim/kconfig-ref",
   "unstable": {
    "version": [
-    20230805,
-    737
+    20230814,
+    1052
    ],
    "deps": [
+    "emacsql",
     "projectile"
    ],
-   "commit": "d2f27295053805c5ef4eea5f74e1920f4a24cb25",
-   "sha256": "0ypbv9ydwdkph9jhg7bzwskz6ihdwidqgxbyspb8mwwgrsq91zgi"
+   "commit": "a3f602032cd3b9a7167505bd8ad0f156ae34c0b8",
+   "sha256": "06gdjmnxl6aciclqjha56z5q4k0ix6yy4mabgy5smqnd2j2z4myk"
   }
  },
  {
@@ -65566,28 +65898,28 @@
   "repo": "khoj-ai/khoj",
   "unstable": {
    "version": [
-    20230802,
-    655
+    20230817,
+    553
    ],
    "deps": [
     "dash",
     "transient"
    ],
-   "commit": "e6e3acdbe41ab98a538c217309542e88b9d1d57c",
-   "sha256": "0pbcamjkxcs1d3n7psp0ikwg7fkll5x9sbb6392wmncsx1i441rs"
+   "commit": "3ff4e19dd218c57af8da05b0b7c0c7349f99bb97",
+   "sha256": "146q54ias8j9hjd4vfxfwspkh9di0hfxvqfavjgz0xznjr9rcg20"
   },
   "stable": {
    "version": [
     0,
-    10,
+    11,
     1
    ],
    "deps": [
     "dash",
     "transient"
    ],
-   "commit": "e6e3acdbe41ab98a538c217309542e88b9d1d57c",
-   "sha256": "0pbcamjkxcs1d3n7psp0ikwg7fkll5x9sbb6392wmncsx1i441rs"
+   "commit": "3ff4e19dd218c57af8da05b0b7c0c7349f99bb97",
+   "sha256": "146q54ias8j9hjd4vfxfwspkh9di0hfxvqfavjgz0xznjr9rcg20"
   }
  },
  {
@@ -65830,11 +66162,11 @@
   "repo": "WammKD/emacs-klere-theme",
   "unstable": {
    "version": [
-    20230214,
-    213
+    20230822,
+    144
    ],
-   "commit": "61d2cd649a1cf57ce61063f76b395f21f358372e",
-   "sha256": "006130dd83h5d3qxj7x8j64pxq05mq0rcyx68i5n2lfwj94k6sv5"
+   "commit": "fa83ea76c92705bc3c1b881b615a666ae3acae28",
+   "sha256": "1p5hig507vdrs9fwdhsydq00vysjyb1b4yscjfq1rfc637qqgcxl"
   }
  },
  {
@@ -66434,16 +66766,16 @@
   "repo": "isamert/lab.el",
   "unstable": {
    "version": [
-    20230805,
-    30
+    20230819,
+    1456
    ],
    "deps": [
     "memoize",
     "request",
     "s"
    ],
-   "commit": "01d481ca41cc122899ad94a97153f81fe6e7f65e",
-   "sha256": "0nyip0kli5baiyshj1389najk8zzh948i1kmq287nzsy02ljgyfv"
+   "commit": "44cc2630adaa02f902bcf28fa05f3a9039dda005",
+   "sha256": "1s027dmf2awd8qyrg33zr3slbwkpc00c586cld5kp5ky5gawaxsv"
   }
  },
  {
@@ -66493,11 +66825,11 @@
   "repo": "zakudriver/lacquer",
   "unstable": {
    "version": [
-    20230206,
-    756
+    20230824,
+    725
    ],
-   "commit": "8a4e7dc1827862ad025f2af5354ca377cc660939",
-   "sha256": "05h8ycdmqds016m17hz86v4xnlsy060lmfrjddy3cazwzgs1a4s1"
+   "commit": "c8a0fb81f18001b3d510f545ba253ed4f9a50f5b",
+   "sha256": "0vdaq863q0hk79y5i2j9py732b22d7vcdnlcsan88j4rr1c5zbc3"
   },
   "stable": {
    "version": [
@@ -66823,14 +67155,14 @@
   "repo": "slotThe/change-env",
   "unstable": {
    "version": [
-    20230220,
-    637
+    20230810,
+    542
    ],
    "deps": [
     "auctex"
    ],
-   "commit": "748cdbb4bbf29a2e5053cf3d965e95cc7db67fac",
-   "sha256": "1kca90skv4pp7j08jgbhhkmvr5aiwp88gpdx869g53nqy8ssishh"
+   "commit": "968f38f0699c72ed5e8be2d0531424d16280f0f4",
+   "sha256": "04ivfpp1rm4zf47s11qkc9g1dnvymy5xm62q842g77icf12vgv0m"
   }
  },
  {
@@ -66926,15 +67258,15 @@
   "repo": "enricoflor/latex-table-wizard",
   "unstable": {
    "version": [
-    20230516,
-    1857
+    20230821,
+    1507
    ],
    "deps": [
     "auctex",
     "transient"
    ],
-   "commit": "2998be936aa31415051ee2a8d2912424045d966c",
-   "sha256": "13liqmp7s24lqkq1583qas3y0idgnplk3zjrswm8v4sn80i79vjr"
+   "commit": "9dcc3d62ce2be04946b67cc023f8655c0a14aa7a",
+   "sha256": "1db8fb995gz5ndmlp9q3gxwhnrf1gf6dsipkglm9bnacg5kv9mq2"
   },
   "stable": {
    "version": [
@@ -67432,11 +67764,11 @@
   "repo": "ledger/ledger-mode",
   "unstable": {
    "version": [
-    20230727,
-    615
+    20230810,
+    1707
    ],
-   "commit": "846dd204dbf7d181947a5b6445ca19b37b3b06b0",
-   "sha256": "1rc7b5l5v9d2f59n92s3rqjnsr9gclgbzn1595m2j2lvw6li7pmn"
+   "commit": "6ca9e1b487ba642dbc28a2d81e0dbbb1a5a617ba",
+   "sha256": "1rj9lq5k0h0slqs9qp1f2aqnd23ghq4g3kmi8ndwnj565zqwmz3y"
   },
   "stable": {
    "version": [
@@ -67682,20 +68014,20 @@
   "repo": "fniessen/emacs-leuven-theme",
   "unstable": {
    "version": [
-    20230523,
-    841
+    20230812,
+    1827
    ],
-   "commit": "59123b1f0a4a1d195bf1726bf82371e3455470a8",
-   "sha256": "142y0x25cpagz3rgm9qzslpcc42ln3zx2fjn2n785gm3g4rhxf77"
+   "commit": "b73a51a71ab8424bc2da8891f28e5239eac1236c",
+   "sha256": "159y2l4qj5gk1c9676mm5nrmpdljb4jm6sc933gq6q4p34wvrmgc"
   },
   "stable": {
    "version": [
     1,
     1,
-    5
+    7
    ],
-   "commit": "59123b1f0a4a1d195bf1726bf82371e3455470a8",
-   "sha256": "142y0x25cpagz3rgm9qzslpcc42ln3zx2fjn2n785gm3g4rhxf77"
+   "commit": "b73a51a71ab8424bc2da8891f28e5239eac1236c",
+   "sha256": "159y2l4qj5gk1c9676mm5nrmpdljb4jm6sc933gq6q4p34wvrmgc"
   }
  },
  {
@@ -67931,11 +68263,11 @@
   "repo": "mpdel/libmpdel",
   "unstable": {
    "version": [
-    20221229,
-    916
+    20230816,
+    839
    ],
-   "commit": "e7d35ba9254ead1516133f182a01f6161ae26388",
-   "sha256": "03bavca89cf7dsjmg7hb48qnvca41ndiij33iw5yjjhbq1zyj8r4"
+   "commit": "ca5397f1d66462e11c9ff4a49d308d92aef31b29",
+   "sha256": "1170lmj79r3hm05j58l9fgxsn57027pa9syplbqhv37cgpram6np"
   },
   "stable": {
    "version": [
@@ -68093,20 +68425,20 @@
   "repo": "ligolang/ligo",
   "unstable": {
    "version": [
-    20230803,
-    1446
+    20230815,
+    1212
    ],
-   "commit": "bdd69fa7cd9adc8756ca9e688ede0335672e29cf",
-   "sha256": "1625fwwc7n02zgppshmqqvzw0792527irnwx1qhdslx5pvcjbljp"
+   "commit": "d59593717f7600faba4d20d4a2a2fe851df96317",
+   "sha256": "0gz0wlsf3mm7fx9axizvp2g7n921qai5lxawa3fkbf9xsvc3adwi"
   },
   "stable": {
    "version": [
     0,
-    71,
+    72,
     0
    ],
-   "commit": "bdd69fa7cd9adc8756ca9e688ede0335672e29cf",
-   "sha256": "1625fwwc7n02zgppshmqqvzw0792527irnwx1qhdslx5pvcjbljp"
+   "commit": "d59593717f7600faba4d20d4a2a2fe851df96317",
+   "sha256": "0gz0wlsf3mm7fx9axizvp2g7n921qai5lxawa3fkbf9xsvc3adwi"
   }
  },
  {
@@ -69485,28 +69817,27 @@
   "repo": "doublep/logview",
   "unstable": {
    "version": [
-    20230730,
-    1641
+    20230818,
+    1411
    ],
    "deps": [
     "datetime",
     "extmap"
    ],
-   "commit": "32d833559100da489896e8791c9c6284ccb32ea5",
-   "sha256": "021363pgvapvmb08dy0x6m4lb8bvd6nvwix075hm7hxg03a9kvkb"
+   "commit": "cabaf93f1df86c92aa022dde4a92d92371d72572",
+   "sha256": "0l09ayjwj5fwampbpfzdfn83h2vcj1l8n0hh91r9p1lvl1kz9lsw"
   },
   "stable": {
    "version": [
     0,
-    16,
-    4
+    17
    ],
    "deps": [
     "datetime",
     "extmap"
    ],
-   "commit": "ae54a3f4d86be541d3d25e36db3f615cb2d7c4f6",
-   "sha256": "1454dhy3nzhbqfg02n4kx9q5q99a9299gjwlx94zd6i5yhvi3b6c"
+   "commit": "a0f0ad3e0145eab382ff325cc95ec8ccbd6d68e3",
+   "sha256": "0i23hyxypagz0rs7wb5l77xwz38wxng21p57n5f0vnz4p24yv108"
   }
  },
  {
@@ -69642,16 +69973,16 @@
   "repo": "okamsn/loopy",
   "unstable": {
    "version": [
-    20230506,
-    2230
+    20230812,
+    1837
    ],
    "deps": [
     "compat",
     "map",
     "seq"
    ],
-   "commit": "fdc5f6cf687bdde7b19f9252d1d6c0f49d0ede54",
-   "sha256": "1arkrg9rx7dd8lnwa6y3qrl4z3r81mmdl3mg9had230mpd9bwij5"
+   "commit": "9cae74c01fff32b02e8b4ac082a8fca5d8da7a7d",
+   "sha256": "1b44f9n0h21z3nfd8nfq4hqzcg29s3wwmics0730r6y5h87sjbjf"
   },
   "stable": {
    "version": [
@@ -69826,8 +70157,8 @@
   "repo": "emacs-lsp/lsp-docker",
   "unstable": {
    "version": [
-    20230627,
-    1601
+    20230824,
+    947
    ],
    "deps": [
     "dash",
@@ -69837,8 +70168,8 @@
     "s",
     "yaml"
    ],
-   "commit": "175b587e0def23d4560abdb06b12e05ea469aaea",
-   "sha256": "16rzvz159zc963via5bajrs2xhhl0d73ycw3i7calqsp31x4747q"
+   "commit": "6b7701917417e4e74961185051c147e1bf003750",
+   "sha256": "0xnc9lbjflwdhslp8z44dk0dqsq4x9zirwbzgfg95ai2z76ldmny"
   }
  },
  {
@@ -69881,8 +70212,8 @@
   "repo": "emacs-grammarly/lsp-grammarly",
   "unstable": {
    "version": [
-    20221231,
-    1655
+    20230814,
+    1827
    ],
    "deps": [
     "grammarly",
@@ -69891,8 +70222,8 @@
     "request",
     "s"
    ],
-   "commit": "6d111728f9d062d723bb88bd462b6eafe5cafe3f",
-   "sha256": "05gqsz3jdvh1ni11jkvzy6qghz9nwr25yr21dabqcmc2zxld0j6n"
+   "commit": "ac651a717af5e1effcd853846957fa0e85d82061",
+   "sha256": "0rzl1qv1q2sjizxwxx8i1v4wjr0h04xz96aklvg8z810gi3vf92g"
   },
   "stable": {
    "version": [
@@ -69919,15 +70250,15 @@
   "repo": "emacs-lsp/lsp-haskell",
   "unstable": {
    "version": [
-    20230104,
-    1508
+    20230824,
+    850
    ],
    "deps": [
     "haskell-mode",
     "lsp-mode"
    ],
-   "commit": "3249cde75fb411f95fe173c222b848182fd0b752",
-   "sha256": "06n16v278wzzh1iq4lp0k508dnynrz5c0qbv86hksm7sa4a4w4s7"
+   "commit": "c443f1536404c252dbd16cf44eb47cabdcd6c45f",
+   "sha256": "05gmys1sljpn4lx8c5rn8gyfyjdiyyzj3rc4qwyaqz6db915p3pv"
   }
  },
  {
@@ -69989,8 +70320,8 @@
   "repo": "emacs-lsp/lsp-java",
   "unstable": {
    "version": [
-    20230801,
-    943
+    20230815,
+    717
    ],
    "deps": [
     "dap-mode",
@@ -70002,8 +70333,8 @@
     "request",
     "treemacs"
    ],
-   "commit": "79882a2d2956c00a15b9497903ba0cc4da754cba",
-   "sha256": "1nifbr9pg75x3f4npp6lyy59j8r61r7sga536yn3afk6wf75kip9"
+   "commit": "08d41ba445f2830a51995de11f7f2c0ba9a826fd",
+   "sha256": "0ippkg4sly57hrqlap6bp0j7m5a9n4prd075zyxz2ln36c4fgqm7"
   },
   "stable": {
    "version": [
@@ -70052,14 +70383,14 @@
   "repo": "fredcamps/lsp-jedi",
   "unstable": {
    "version": [
-    20220430,
-    18
+    20230824,
+    1908
    ],
    "deps": [
     "lsp-mode"
    ],
-   "commit": "5e3eb3e160c2d38b8bd2b5cd3b86fa4f823f9330",
-   "sha256": "0kax988drrzsx103v71bz4vczh4bg0n80arrzm4r6sgrk01219j0"
+   "commit": "3c828df8dd422dbb94856cc99db6f9acb52b871d",
+   "sha256": "0a89328vnarndv0a4xfpb4yap6i00q9prlxijg66bkg5l5gchlcl"
   },
   "stable": {
    "version": [
@@ -70178,8 +70509,8 @@
   "repo": "emacs-lsp/lsp-metals",
   "unstable": {
    "version": [
-    20230721,
-    1656
+    20230817,
+    827
    ],
    "deps": [
     "dap-mode",
@@ -70192,8 +70523,8 @@
     "scala-mode",
     "treemacs"
    ],
-   "commit": "926e680add8a9648b20962bc97336343456236a1",
-   "sha256": "1hz1hxqrkmr9xkpdbvl0ngjmm6r762s0yfc4sxkbxxiacb11g5ix"
+   "commit": "811f02e4416d208102350ea48404e0310ffea647",
+   "sha256": "0q5piqh9k6sg8788dg3s0q59drgbj5d2sf444f413ryr3dph2gbk"
   },
   "stable": {
    "version": [
@@ -70223,8 +70554,8 @@
   "repo": "emacs-lsp/lsp-mode",
   "unstable": {
    "version": [
-    20230806,
-    1507
+    20230823,
+    446
    ],
    "deps": [
     "dash",
@@ -70235,8 +70566,8 @@
     "markdown-mode",
     "spinner"
    ],
-   "commit": "5c36d25a4f411bfbe01ced442a186b75c661c1f1",
-   "sha256": "1z69rwp0dhz1l714b60xzcqh0nga760fyiwfzhsn3wcb0fb91mxf"
+   "commit": "f8ed844b6e23c7717fb69d6c645aa41f0772c557",
+   "sha256": "0xra5cvaw4ai4zbf2xvkw5jlmbgm56cgkhzdzbyrkai57phjmd8y"
   },
   "stable": {
    "version": [
@@ -70286,15 +70617,15 @@
   "repo": "emacs-lsp/lsp-origami",
   "unstable": {
    "version": [
-    20211016,
-    1045
+    20230815,
+    704
    ],
    "deps": [
     "lsp-mode",
     "origami"
    ],
-   "commit": "5b88ab77dc2696c93fa5dd9debe183821c533b71",
-   "sha256": "0chf7b8qdgzm173crpbz3vl3kjhgcdsmkprz8bf6w3qb5lpvaysw"
+   "commit": "86aa06517910141c3d5054eea5f7723461fce6a6",
+   "sha256": "1nvz60iwdh5wkcflyk53lfwsd2yjniribvw95x9968sf9icf2dqw"
   },
   "stable": {
    "version": [
@@ -70498,16 +70829,16 @@
   "repo": "emacs-lsp/lsp-sonarlint",
   "unstable": {
    "version": [
-    20220510,
-    1802
+    20230814,
+    1954
    ],
    "deps": [
     "dash",
     "ht",
     "lsp-mode"
    ],
-   "commit": "a429be2aea7797369a3c751ef54e3554733117be",
-   "sha256": "11rgfn9sdwxsncc4xrchiqn9dbqi3zirjvbz91kc5rvjv436077b"
+   "commit": "d131779950d5d45c3129eb088cef5fd11099f47c",
+   "sha256": "0qr9cmk148rcvn0swnvhicyy89n6lw8gkchxvvd8lwwl4ky6x9pb"
   },
   "stable": {
    "version": [
@@ -70532,14 +70863,14 @@
   "repo": "emacs-lsp/lsp-sourcekit",
   "unstable": {
    "version": [
-    20210905,
-    2017
+    20230815,
+    717
    ],
    "deps": [
     "lsp-mode"
    ],
-   "commit": "97ff36b228a61e69734c7180f33cc6951b1a600f",
-   "sha256": "1pal3mga7nwfcvri1cffsjgcbbhk7wd1icd622qspqgq0zkfs8jd"
+   "commit": "1cd5e7d2699598a97bdbcd289d9a88b249db474c",
+   "sha256": "173xqk02k3sh0xblnj12zyj8fh79z1my4vm0yv5mdddyq15b1pqy"
   }
  },
  {
@@ -70580,8 +70911,8 @@
   "repo": "emacs-lsp/lsp-treemacs",
   "unstable": {
    "version": [
-    20230703,
-    629
+    20230811,
+    611
    ],
    "deps": [
     "dash",
@@ -70590,8 +70921,8 @@
     "lsp-mode",
     "treemacs"
    ],
-   "commit": "7be7f30c2ddc6d392a1ff0304d439d0cf14b2771",
-   "sha256": "1g5sp5bcv1cks48rvvw0j8cczhnlnpx7lx05pvalaxxhlnyvx9zj"
+   "commit": "e66ae2196503d4e84334519e56b4388feffa5060",
+   "sha256": "1x3qylhhk862l88s80r6paagyjh8bw8kamx4hpwh429r88mb9l6v"
   },
   "stable": {
    "version": [
@@ -70617,16 +70948,16 @@
   "repo": "emacs-lsp/lsp-ui",
   "unstable": {
    "version": [
-    20230116,
-    2024
+    20230811,
+    552
    ],
    "deps": [
     "dash",
     "lsp-mode",
     "markdown-mode"
    ],
-   "commit": "295d8984da06a745b0a36c56e28ce915bc389adb",
-   "sha256": "1s3vc0rpwwck1g61gh55nq6sqaf7rq16yqg5ayj45z3gd4gd29xf"
+   "commit": "0dd39900c8ed8145d207985cb2f65cedd1ffb410",
+   "sha256": "1p6lrxvbrq3lv7a1xmbbrsjmgw75p2ay7bpbgdvimrv56fcdys96"
   },
   "stable": {
    "version": [
@@ -70651,11 +70982,11 @@
   "repo": "immerrr/lua-mode",
   "unstable": {
    "version": [
-    20221218,
-    605
+    20230810,
+    931
    ],
-   "commit": "ad639c62e38a110d8d822c4f914af3e20b40ccc4",
-   "sha256": "1p653jbijnjfcgv66k2gjzcg6flqhzfyab8l7b0sf89zwbmkil3r"
+   "commit": "7eb8eaa420c25477c830623b830fd18dc350cdfb",
+   "sha256": "12bv7rlhz8gncg142780ri4mhzrzd06xjrg8i0mwxb2rn8i0nidc"
   },
   "stable": {
    "version": [
@@ -70745,11 +71076,11 @@
   "repo": "hawk/lux",
   "unstable": {
    "version": [
-    20220328,
-    1301
+    20230823,
+    844
    ],
-   "commit": "f9335e885611c2a5d65c449facdad72c28b3ff9c",
-   "sha256": "1vm92yaicxafb2c9lw9q1f2012aj9c7pz4g30nv0i0qrygyffg05"
+   "commit": "f3b8efa86568e88c71da92fd44b1000bfe006825",
+   "sha256": "0z9qkdkn4mhpxv9vl3jwdmybl7507lvdiw8mp4hixrqkc1cck1hl"
   }
  },
  {
@@ -70976,14 +71307,14 @@
   "repo": "amake/macports.el",
   "unstable": {
    "version": [
-    20230427,
-    1110
+    20230814,
+    1525
    ],
    "deps": [
     "transient"
    ],
-   "commit": "1bd8406c84a80204f69f8bc328ab842a049a1aab",
-   "sha256": "1sdyw8ry9vjwygzvx9g1siilxvzax7hsj305dxn0dzxk1h8mcwly"
+   "commit": "0a99de715b1f62a01d8128dfaef263a168ee05e4",
+   "sha256": "1nh92wm6w0a1jl7j5kabwqi56q86j66577z9252kv61cdzy74lb5"
   }
  },
  {
@@ -71017,14 +71348,14 @@
   "repo": "emacsorphanage/macrostep",
   "unstable": {
    "version": [
-    20230518,
-    1911
+    20230813,
+    2123
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "633586421e7fc14072cc1ca1655c1103b81a9093",
-   "sha256": "1sxvp1q8naf0328l9fs90nk8bzsv485sajx4khh77nwkz3v4sr9f"
+   "commit": "0b04a89f698c335c9ea492553470a8d45c113edd",
+   "sha256": "1735wqjb1n5q0pckh2sch2vqr7z2ycl6ns4rr5q3wvf5njpb22sv"
   },
   "stable": {
    "version": [
@@ -71147,14 +71478,14 @@
   "repo": "roadrunner1776/magik",
   "unstable": {
    "version": [
-    20230804,
-    949
+    20230817,
+    1258
    ],
    "deps": [
     "compat"
    ],
-   "commit": "aa75213fad924a2ca72c6e2ac526f4d40a53682c",
-   "sha256": "0g0k0fxbkjkkbkajkymrwigfb381kvy6vfan6hlkbjhqp5y631fp"
+   "commit": "327be988d4c9938ca5d04b6e37bc922525b6de93",
+   "sha256": "0jp3fkgd6jdg1zqpfycd7ry94n7cl1pp8m0mxii6rx52pnrw520c"
   },
   "stable": {
    "version": [
@@ -71174,8 +71505,8 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20230804,
-    1052
+    20230821,
+    1700
    ],
    "deps": [
     "compat",
@@ -71186,8 +71517,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "dd6ecd5fe59087b5658f0a99e1d946e7fbf2dbea",
-   "sha256": "031ss0ls8z1wwz7kzasrdwrnvbs21fcyqmhxr8w4k39yanhlh7x8"
+   "commit": "f8353f575e9ed968715a685d69501e5c105f2aee",
+   "sha256": "0ycd0hqv80pkbk9gjvz44y7v0bilq2z0hij3yrbbmghhwvr58hgd"
   },
   "stable": {
    "version": [
@@ -71677,15 +72008,15 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20230731,
-    912
+    20230805,
+    1908
    ],
    "deps": [
     "compat",
     "dash"
    ],
-   "commit": "e8152c76bf636805c0eb9027083d0ff10d28d1a8",
-   "sha256": "0i1wi8gbngdykbzrv9pf111qbcwi52lyhr1a3vmswwcr9d33z2qf"
+   "commit": "d73a3b11db7c25175cf710b1b135ff7e07125115",
+   "sha256": "1334jllz1lsjqdxgs4bz6yv6yywnn4jbgp24c1n50n10mngnp66s"
   },
   "stable": {
    "version": [
@@ -71817,8 +72148,8 @@
   "repo": "alphapapa/magit-todos",
   "unstable": {
    "version": [
-    20230307,
-    549
+    20230826,
+    213
    ],
    "deps": [
     "async",
@@ -71830,8 +72161,8 @@
     "s",
     "transient"
    ],
-   "commit": "7724259a008144b8cfc6cacdae3e764f207a03e7",
-   "sha256": "184b650lsq9h93ibx8lmr9xn5kjmr0czxx2vzdn8frkbrhdig0sw"
+   "commit": "8da7a8e9008281999567a2fb39f2d13d102abfbb",
+   "sha256": "1kssa48w53hn1a92m5j5qh2pp0snvpa3c3y3kcyjl5qyv6cczp3p"
   },
   "stable": {
    "version": [
@@ -72631,11 +72962,11 @@
   "repo": "jrblevin/markdown-mode",
   "unstable": {
    "version": [
-    20230804,
-    305
+    20230820,
+    2349
    ],
-   "commit": "50ac14ffe4e23224c74adf2b90a4833ccb62a416",
-   "sha256": "1jcygpcf6mwjhs8bzzl7zkvs0zfvm1r9rp9ngjji55av1ypz2ncn"
+   "commit": "c71548a58f9b611a6670ba8e9036d3d8e8435bf8",
+   "sha256": "0zbja5wi4dy1brhz982cw4if3xjrfnsqdr5nbl0kh78f0fz8kc9r"
   },
   "stable": {
    "version": [
@@ -72705,30 +73036,30 @@
   "repo": "jasonm23/markdown-soma",
   "unstable": {
    "version": [
-    20220802,
-    956
+    20230819,
+    340
    ],
    "deps": [
     "dash",
     "f",
     "s"
    ],
-   "commit": "e604b9e4a65bbd2057befbfaebfa73d00bd9826a",
-   "sha256": "1rz96x42g5cigzhmpvimxh8c9hb576kyzgnnbkd0jbn8ag0aw4zw"
+   "commit": "a80ed319a835efeaf7d71f49df0be143939bcc13",
+   "sha256": "11p486r79rklfqad7ar9cbyg4czla59fl0zcc0asa5zgdav17mww"
   },
   "stable": {
    "version": [
     0,
-    3,
-    1
+    4,
+    0
    ],
    "deps": [
     "dash",
     "f",
     "s"
    ],
-   "commit": "e604b9e4a65bbd2057befbfaebfa73d00bd9826a",
-   "sha256": "1rz96x42g5cigzhmpvimxh8c9hb576kyzgnnbkd0jbn8ag0aw4zw"
+   "commit": "a80ed319a835efeaf7d71f49df0be143939bcc13",
+   "sha256": "11p486r79rklfqad7ar9cbyg4czla59fl0zcc0asa5zgdav17mww"
   }
  },
  {
@@ -72961,16 +73292,16 @@
   "repo": "martianh/mastodon.el",
   "unstable": {
    "version": [
-    20230725,
-    1217
+    20230822,
+    1652
    ],
    "deps": [
     "persist",
     "request",
     "ts"
    ],
-   "commit": "20dec8871c9bb5f5e418bfc197e7533b5e3065e3",
-   "sha256": "15cfjny99yw5frdp8nlyazlwgscvfvbinsj0fbdfprxf50k2zjs6"
+   "commit": "b54fc1b6d405024c2b5c6019e60ee7ed0744b66c",
+   "sha256": "02gwahrpy6lz50iaicbqyj9q496200iw3prbkm00jp18vqlpxdgn"
   },
   "stable": {
    "version": [
@@ -73236,20 +73567,20 @@
   "repo": "dochang/mb-url",
   "unstable": {
    "version": [
-    20230804,
-    504
+    20230811,
+    442
    ],
-   "commit": "f4512a7f85dcc858404922deda1aaa952baf4e00",
-   "sha256": "08adj17bigsrf7jjrsvk4cg0ipj9a430cgi4h7ickarns2wwlia2"
+   "commit": "a9f1e8ab46858c35a600ce304748a7db65400bef",
+   "sha256": "1bihsi0qlvkz817jbbw3352rvmb9iy73l4m9gqr33ca3sxs6qavq"
   },
   "stable": {
    "version": [
     0,
-    11,
+    12,
     0
    ],
-   "commit": "a6e5209a3569857836c5f6e58eb33ec98a9f6700",
-   "sha256": "0rypc37pr2v57fqkr50aaqrp2159lxw8llmvflkxl9zk3fwnrm80"
+   "commit": "a9f1e8ab46858c35a600ce304748a7db65400bef",
+   "sha256": "1bihsi0qlvkz817jbbw3352rvmb9iy73l4m9gqr33ca3sxs6qavq"
   }
  },
  {
@@ -73701,20 +74032,20 @@
   "repo": "meow-edit/meow",
   "unstable": {
    "version": [
-    20230801,
-    37
+    20230822,
+    2304
    ],
-   "commit": "5af47984895fb7b9a5a65a8d919ba62680a975da",
-   "sha256": "0q0yyhqrmvxqf4kw37rk9a44csyb2w88xw19z2r2w04lflp9qs8d"
+   "commit": "f553db183a47b23d037b1a7f1cab48b0b4798a37",
+   "sha256": "1xd9v2ac44kxkbd1va70v7mfccmpnchgl7ipnhikq9y8jha02brr"
   },
   "stable": {
    "version": [
     1,
     4,
-    3
+    4
    ],
-   "commit": "023183656e86165c293359969ddf6f2566b4cb65",
-   "sha256": "12361i7g1kg7hyhxzq3swxjad64zxj33dkjgwx6gc7zd640hqphx"
+   "commit": "f553db183a47b23d037b1a7f1cab48b0b4798a37",
+   "sha256": "1xd9v2ac44kxkbd1va70v7mfccmpnchgl7ipnhikq9y8jha02brr"
   }
  },
  {
@@ -75119,20 +75450,20 @@
   "repo": "DCsunset/modaled",
   "unstable": {
    "version": [
-    20230625,
-    1448
+    20230825,
+    152
    ],
-   "commit": "fc520f46780736147ab015d825c7332a9dd1a855",
-   "sha256": "1hps3klzl17sjdsjkgy35b7akvqs5cs8xwh9jnvcak4sfzdgzz0b"
+   "commit": "98f58e6857877bc1b593e86ee0ee61ad64daaf24",
+   "sha256": "1x9zc9c2w7slihc2zkbc5msx48fjhcmsmc6kp7ljhgnz8v1dlvig"
   },
   "stable": {
    "version": [
     0,
-    4,
+    6,
     0
    ],
-   "commit": "fc520f46780736147ab015d825c7332a9dd1a855",
-   "sha256": "1hps3klzl17sjdsjkgy35b7akvqs5cs8xwh9jnvcak4sfzdgzz0b"
+   "commit": "98f58e6857877bc1b593e86ee0ee61ad64daaf24",
+   "sha256": "1x9zc9c2w7slihc2zkbc5msx48fjhcmsmc6kp7ljhgnz8v1dlvig"
   }
  },
  {
@@ -75394,11 +75725,11 @@
   "repo": "protesilaos/modus-themes",
   "unstable": {
    "version": [
-    20230804,
-    933
+    20230825,
+    337
    ],
-   "commit": "a42240aa71dd80336b62868b16effbbbbb280a4b",
-   "sha256": "0sas3zymw5n8gs4jn3k9cbd7lsgrwzq51kc18dnffx3ijq27gl7r"
+   "commit": "b23c84e6b44e13ed12758eda05ab9d5f75928315",
+   "sha256": "1k2mh9sqamwa3xcd3rf3i0r29qww2bdbihhq4kc8yqwpvn605n6a"
   },
   "stable": {
    "version": [
@@ -75418,11 +75749,11 @@
   "repo": "kuanyui/moe-theme.el",
   "unstable": {
    "version": [
-    20230518,
-    1108
+    20230818,
+    554
    ],
-   "commit": "41bab7a3974b81dc40226bfd1e0190e2d7e57db0",
-   "sha256": "0svzk4czirvjpfr1s00wdksnpd0hqj64xwlxnl33jmpnkscp29yz"
+   "commit": "51795cd85ea5f01f3b2a82476914419a5bd89a55",
+   "sha256": "157mqrlwwkf5pzpnxf5y69qjr0nf4rb6xj40pph8h5gdb9pqdchh"
   },
   "stable": {
    "version": [
@@ -75585,11 +75916,11 @@
   "repo": "ideasman42/emacs-mono-complete",
   "unstable": {
    "version": [
-    20230405,
-    529
+    20230808,
+    1345
    ],
-   "commit": "29436788b9ebe8a147b1deece6e86151528880f5",
-   "sha256": "1x423ga1p8svfwizaj3bd84q2f3qnvlq880zrni7r2fh3jizxwqf"
+   "commit": "d22df33d3523f1c0adf62bc0546da22792a2852d",
+   "sha256": "0g0xlxn33yi8v0smncwjz46mxnc742zryssmf1w4k00856ydd6bm"
   }
  },
  {
@@ -76127,11 +76458,11 @@
   "repo": "google/mozc",
   "unstable": {
    "version": [
-    20230804,
-    1700
+    20230807,
+    1644
    ],
-   "commit": "e6bc2b6c959758bbec5125e6f478aad437572699",
-   "sha256": "0mhrxxfyjzvrb8q26m9kqlrc40xfnryh0vl77r3h1z4sx7ywyh5q"
+   "commit": "9a925ee918e4b9c0266fb61b5cb2735f21ee6f1a",
+   "sha256": "1lfkn09jrw50slzd127vwypflhyd1sjl38sd98k3nksnkdp4kski"
   },
   "stable": {
    "version": [
@@ -76905,10 +77236,10 @@
  },
  {
   "ename": "multi-line",
-  "commit": "0f8eee6798a0ba71d437a1cbf82e360a5b60eafb",
-  "sha256": "1aadmijnjr029s1qq4gk8xyl9m8xb5x5774b8i3jyfixyjqvhvwp",
+  "commit": "8871b78c8a5e370108b2ad73dec9a0332db08cbf",
+  "sha256": "0zhfk8svv563ql85k52jsyr0llpynq65dyki5m7mnk9yix9ngw8d",
   "fetcher": "github",
-  "repo": "IvanMalison/multi-line",
+  "repo": "colonelpanic8/multi-line",
   "unstable": {
    "version": [
     20230721,
@@ -77411,26 +77742,26 @@
   "repo": "redguardtoo/mybigword",
   "unstable": {
    "version": [
-    20221219,
-    1033
+    20230809,
+    904
    ],
    "deps": [
     "avy"
    ],
-   "commit": "b070c907455e4edd129d3471f338172a5868cc04",
-   "sha256": "1l9km7rgidz1ppqrkrnxqzm1c4gjhdp9sxphxv45rqlz9xxllk53"
+   "commit": "13574e2c47a670df4b776b88bd633b2e8a82b2b2",
+   "sha256": "1dpbgm1800l2hb656830z682s4kpdyyd6g8acq1mig1synixspkh"
   },
   "stable": {
    "version": [
     0,
-    2,
-    4
+    3,
+    0
    ],
    "deps": [
     "avy"
    ],
-   "commit": "b070c907455e4edd129d3471f338172a5868cc04",
-   "sha256": "1l9km7rgidz1ppqrkrnxqzm1c4gjhdp9sxphxv45rqlz9xxllk53"
+   "commit": "13574e2c47a670df4b776b88bd633b2e8a82b2b2",
+   "sha256": "1dpbgm1800l2hb656830z682s4kpdyyd6g8acq1mig1synixspkh"
   }
  },
  {
@@ -77614,11 +77945,11 @@
   "repo": "kenranunderscore/emacs-naga-theme",
   "unstable": {
    "version": [
-    20230619,
-    417
+    20230824,
+    1740
    ],
-   "commit": "ae4f53eac2c16024f845faace9f43d9a656489b5",
-   "sha256": "1y4hagnqpwry2k10zisnr3q6gy97fwl69r369ramx4cl0fd3bn04"
+   "commit": "00f3bac7bc11fde37fa60e66442e8c13a6159a81",
+   "sha256": "110r3zkcgj2qilsrq4x4ivqrhf9sda70qnha58hwyhiyacnlazk4"
   }
  },
  {
@@ -78286,26 +78617,26 @@
   "repo": "jaypei/emacs-neotree",
   "unstable": {
    "version": [
-    20200324,
-    1946
+    20230815,
+    219
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "98fe21334affaffe2334bf7c987edaf1980d2d0b",
-   "sha256": "1m4d5l48k1frbkspk6wlzhbjn133bj7spp5chlgv8p4p9rpnc2zr"
+   "commit": "2b0cb8285352202c62b1e46a8aa265a5e4f9d966",
+   "sha256": "1ar32yv9mrvg2q0wdi3da9hzk70ml5jj7wjrcnnmhdmi4sigzjpg"
   },
   "stable": {
    "version": [
     0,
-    5,
-    2
+    6,
+    0
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "5e1271655170f4cdc6849258e383c548a4e6e3d0",
-   "sha256": "0hx72fq10772bbyqrj7mhhp02k26cccjxdadiqm1ykainhfmn1x0"
+   "commit": "53c0e55034644236ee3761037e0dcfcd1c881c45",
+   "sha256": "1rwm8j48ks9fa5q3g8crpfzbikxfjj5m13w9ylimg34xniycrlq2"
   }
  },
  {
@@ -78316,11 +78647,11 @@
   "repo": "rainstormstudio/nerd-icons.el",
   "unstable": {
    "version": [
-    20230801,
-    747
+    20230825,
+    322
    ],
-   "commit": "60ed056a72a4a93e75be32d4727be047eb2bce40",
-   "sha256": "1l5ns4fhqpzxw09x87xbxkvwpmsrldh0735ka432z2pczgnpqn71"
+   "commit": "4cce6882c852e5370bca27cb2255a2a83f094cc7",
+   "sha256": "1ix5dl9rc34b0w64hsj0c253fa5hl2rnqypl2brmszbdfxmx50cc"
   }
  },
  {
@@ -79057,6 +79388,30 @@
    "sha256": "0hwk5bxwcjsvrjvzcq7xgma8rqirann067mm4p9i8iy20f9515dx"
   }
  },
+ {
+  "ename": "nix-ts-mode",
+  "commit": "568c5226265ec062c71818f74197b5620589b46a",
+  "sha256": "1aa4grbk9rqfw37zivakv5a4fs8rrlrfdqg4ajnbafd320d0jfm2",
+  "fetcher": "github",
+  "repo": "remi-gelinas/nix-ts-mode",
+  "unstable": {
+   "version": [
+    20230821,
+    1334
+   ],
+   "commit": "670023ec3d4e2f667a387a27990b4879e06ef60b",
+   "sha256": "0rwimbq6mp3z2xhhp535ysq44rcljc8swvaxsgfr5zvidpl2xh43"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    2
+   ],
+   "commit": "670023ec3d4e2f667a387a27990b4879e06ef60b",
+   "sha256": "0rwimbq6mp3z2xhhp535ysq44rcljc8swvaxsgfr5zvidpl2xh43"
+  }
+ },
  {
   "ename": "nix-update",
   "commit": "c59e828d4cad3d75344b34b9666349250e53b6ea",
@@ -79583,20 +79938,20 @@
   "url": "https://git.sr.ht/~ashton314/nordic-night",
   "unstable": {
    "version": [
-    20230727,
-    1928
+    20230822,
+    1608
    ],
-   "commit": "ae953b9c4046901e269dedcb62276c035efc2098",
-   "sha256": "0q0j52fw2lk0az993f40l9sx50bmhzp9bag76avglkcm4kgbxmgm"
+   "commit": "66aa555af2552fe6d1efd3170f199edd0d44fced",
+   "sha256": "1hjmdsr9v0pcci94ivhcc71mqjmrp8l4zj7p7s9rlg0l2yh3gaxd"
   },
   "stable": {
    "version": [
-    1,
-    1,
-    0
+    2,
+    0,
+    2
    ],
-   "commit": "424a6eee0c3e1d18dacc60e4ae341d0816d95a49",
-   "sha256": "0qsdf06p49r2lavl7pvgaxb2233f3ikzap1f8ir5fhpcj5gyi0ps"
+   "commit": "012dc83458dd3d453106806b2590058d5d0f1fdd",
+   "sha256": "1mffyld638k488zwbn64q17xl9ihaa5dyjvyq74yp4yfn72dsyvc"
   }
  },
  {
@@ -79636,18 +79991,19 @@
   "repo": "p3r7/norns.el",
   "unstable": {
    "version": [
-    20230715,
-    858
+    20230820,
+    2157
    ],
    "deps": [
     "dash",
     "f",
+    "lua-mode",
     "request",
     "s",
     "websocket"
    ],
-   "commit": "1a342900d70b306578f6e1ab8daabc62a8a610fd",
-   "sha256": "1z84g5wy38zsimkw485l33vd75b602w42v9hm7irjrcnspwpyspq"
+   "commit": "7e8b73b621db7494a22914b16c614ef80521f7f7",
+   "sha256": "06aqqnzwjb0ldy2k00qvy7iv5ihsx5vwbcqvnmwv3rh5xbzdhsnw"
   }
  },
  {
@@ -79914,11 +80270,11 @@
   "repo": "muirmanders/emacs-nova-theme",
   "unstable": {
    "version": [
-    20210512,
-    1802
+    20230824,
+    401
    ],
-   "commit": "1498f756a4c1c9ea9740cd3208f74d071283b930",
-   "sha256": "0jbk5wwv5dfcp4y19azl3jjcjlzr1547w1g1grq6kwpc69r5x2bf"
+   "commit": "c11aea3ce572cc940bc201cb5a33c0d2014cf8c4",
+   "sha256": "1d6bxaww8djmd0va8i8nih1d5w5g9ai6jnzhv4hwg3b46clv13j0"
   }
  },
  {
@@ -80257,15 +80613,15 @@
   "repo": "douglasdavis/numpydoc.el",
   "unstable": {
    "version": [
-    20230725,
-    212
+    20230811,
+    1708
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "5cb26db4f6b63a588ad7b8d2ec22ebf0f56f1076",
-   "sha256": "1ld5m75mmfb7kp18sww5blvlazk0j1j0yhdkhsx1m624dq5rag1c"
+   "commit": "77e2893442c6e20af9c99b9ba2c6c11988fe0e80",
+   "sha256": "03mfvgb1kbz0a90app8gsp8h2s0qhizdkrzafxp0pwmppxiaadg2"
   },
   "stable": {
    "version": [
@@ -81182,15 +81538,15 @@
   "repo": "shg/ob-julia-vterm.el",
   "unstable": {
    "version": [
-    20221102,
-    756
+    20230815,
+    2332
    ],
    "deps": [
     "julia-vterm",
     "queue"
    ],
-   "commit": "e0069ff1d8ebf0be13cc24b980579577b5e343d8",
-   "sha256": "10ljjgraasg34mfj2dfcl4bb3mnd4bwizxbzfjdw9w9hhbdf9icn"
+   "commit": "22f8825185231654397ae31e2a586ec39f98ab6f",
+   "sha256": "1pvb602lrgrncbzqly9ga0rzxvlypysqzp2njf808jipdd9b2bja"
   },
   "stable": {
    "version": [
@@ -81993,8 +82349,8 @@
   "repo": "licht1stein/obsidian.el",
   "unstable": {
    "version": [
-    20230722,
-    632
+    20230821,
+    1111
    ],
    "deps": [
     "dash",
@@ -82003,14 +82359,14 @@
     "s",
     "yaml"
    ],
-   "commit": "907e38cfe1f4c781b66d156862ac26cdb9c1cff0",
-   "sha256": "1xkc7ax2v6m5xr1912k0xb2fv7xy119nzhl570l8nlrz5ggqv5xd"
+   "commit": "c7cec01bcc4bbee18c9e5b5e7ddb33e4b09d03ff",
+   "sha256": "12f2ldr9ywniqygs0wdvmmd1fb42pmqzw7zdmlfk32qqvcg09nfp"
   },
   "stable": {
    "version": [
     1,
     3,
-    2
+    4
    ],
    "deps": [
     "dash",
@@ -82019,8 +82375,8 @@
     "s",
     "yaml"
    ],
-   "commit": "907e38cfe1f4c781b66d156862ac26cdb9c1cff0",
-   "sha256": "1xkc7ax2v6m5xr1912k0xb2fv7xy119nzhl570l8nlrz5ggqv5xd"
+   "commit": "659ae9fc8dd17c5315a325b1639e7d881ec6e9c2",
+   "sha256": "0ykggbmi0p5xxgsr3090fa67axdgrg8nj3fzqwqdj9r64jjkpn2v"
   }
  },
  {
@@ -82115,14 +82471,14 @@
   "repo": "k32/occurx-mode",
   "unstable": {
    "version": [
-    20230605,
-    1357
+    20230822,
+    1841
    ],
    "deps": [
     "rbit"
    ],
-   "commit": "e17c67b3701339270b3428172cce0ea237810e5f",
-   "sha256": "1i9gpzphr5iy4q82mln4amh7i0hds49z8j9v1zari4nrpc7r897j"
+   "commit": "71ecab6b1cdf6159a02cef3dd7d2610c45cbaf02",
+   "sha256": "0lm9m44h7ppclnxl9x6zjzxlj3nya64njpxjlwqqwicd0r8bc0fr"
   }
  },
  {
@@ -83210,20 +83566,20 @@
   "repo": "rksm/org-ai",
   "unstable": {
    "version": [
-    20230803,
-    2124
+    20230820,
+    1230
    ],
-   "commit": "be19a2cefca360629eeb61e3cea0dc60e55cf897",
-   "sha256": "104ihjbnlx6pjc8sslp4bmqpq4p5syzqf50lsn9a4n9r7bmfd4k4"
+   "commit": "e188f2b3506da47452142746f7ea9e08e97a9c09",
+   "sha256": "1lhkq98yjs64p8r6zwvazv9ip853qh3j2vzapwf0cmxh5j02r55k"
   },
   "stable": {
    "version": [
     0,
     3,
-    11
+    12
    ],
-   "commit": "be19a2cefca360629eeb61e3cea0dc60e55cf897",
-   "sha256": "104ihjbnlx6pjc8sslp4bmqpq4p5syzqf50lsn9a4n9r7bmfd4k4"
+   "commit": "ff17ddddb6f37647cbb39878261661372012c5f5",
+   "sha256": "0g6bgdf7r8a1zm08sx9736gg6wa3mvcmjnfy8x5ncpggc0gjnhz0"
   }
  },
  {
@@ -83761,32 +84117,32 @@
  },
  {
   "ename": "org-category-capture",
-  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
-  "sha256": "1sl5kxnvzhd5xzfr75spyk9334n8njd253j653d9xky7ipl2fhdg",
+  "commit": "e6a147fc61c16efbb5750460a8cae8bcec9e6bea",
+  "sha256": "0m1nzn6ibgdwbrk337id8fwwc147pliq7kk950bysadjpqqckgxi",
   "fetcher": "github",
-  "repo": "IvanMalison/org-projectile",
+  "repo": "colonelpanic8/org-project-capture",
   "unstable": {
    "version": [
-    20220114,
-    730
+    20230817,
+    816
    ],
    "deps": [
     "org"
    ],
-   "commit": "bc5a2401b456c42c4346d59fa77d633770b6efea",
-   "sha256": "11x7v60cx9i03q20d3chgdqlvlx1k3m68zkrghkcf7jxdhxv7259"
+   "commit": "ad8daa991698df265a21b161e62a41e04979d98f",
+   "sha256": "0sdj9iwl1nsq0d3fqkpna6343zp09l4ffk4jqf0w3lmsnm62wf8a"
   },
   "stable": {
    "version": [
-    1,
+    3,
     1,
     0
    ],
    "deps": [
     "org"
    ],
-   "commit": "48f621b595e748c5e03431f237facf258ffc9443",
-   "sha256": "00n2msmwcjjiibrhrvpawzgz6qcjjfy9qnii1iaass0038g4bd89"
+   "commit": "214a6068c467323a795b27996c1e7b75ae42dc68",
+   "sha256": "1fdbxwmrs96118hrm8sbfdbpfigankdqklq011pykf9lhc4627nv"
   }
  },
  {
@@ -83815,14 +84171,14 @@
   "repo": "Chobbes/org-chef",
   "unstable": {
    "version": [
-    20220422,
-    300
+    20230814,
+    1312
    ],
    "deps": [
     "org"
    ],
-   "commit": "6a786e77e67a715b3cd4f5128b59d501614928af",
-   "sha256": "0ik5akhsh9aji6n477i1jnk0wnljj7n1d0ybp8szgj2nr5258mhk"
+   "commit": "66d434b52a306222fe7e13ce4c0cec4a0408fbac",
+   "sha256": "1ccd6y5323mjsfga79lii4kx3lg183g8vj796yz076ggbfi4nm6s"
   }
  },
  {
@@ -84608,11 +84964,11 @@
   "repo": "minshall/org-grep",
   "unstable": {
    "version": [
-    20230424,
-    2005
+    20230821,
+    2356
    ],
-   "commit": "428cfc2e2c35867272d32f82cadaea46772e3609",
-   "sha256": "0gq7nvyydc0lvdf51m8p9k4cacggnalxni504bx3278av78qxk73"
+   "commit": "64d23c2ca11ca68db85fc2c500377c9151e8e40b",
+   "sha256": "1jgy0p6ih4sc7y68cd38pwydbck30km1l0142rvfgg4w4q0ld451"
   },
   "stable": {
    "version": [
@@ -84868,14 +85224,14 @@
   "repo": "shg/org-inline-pdf.el",
   "unstable": {
    "version": [
-    20230522,
-    1428
+    20230815,
+    2356
    ],
    "deps": [
     "org"
    ],
-   "commit": "cd61240b598c6c175b84a670f9362f37b4d5589c",
-   "sha256": "0dm4j5fx88hr1a7s6kk4f4fbrqd0an2xr5mqki5wmrwsl9wl4698"
+   "commit": "3a22dca889e8fa815274adcc73bb31a31f5ed992",
+   "sha256": "04rfv4qsyhc8w23hbzw8k5f292lafkgf1n0gbbkgc93gifx91s4f"
   },
   "stable": {
    "version": [
@@ -84955,16 +85311,16 @@
   "repo": "ahungry/org-jira",
   "unstable": {
    "version": [
-    20230413,
-    441
+    20230816,
+    2037
    ],
    "deps": [
     "cl-lib",
     "dash",
     "request"
    ],
-   "commit": "63a74d4458f512f0825e9f55491baad3ee4e9c4b",
-   "sha256": "0hk1w0bsf100qc3wvfa2a90qi98g0fz9hw1lpp34m71cig1wz5lj"
+   "commit": "ad60d2834eb37d55f4ee89788818c9bc4b2125b1",
+   "sha256": "0y6340w9vdglqrkky5zvq8l7p6ilxyhviczkpcnvgpy612fawcy3"
   },
   "stable": {
    "version": [
@@ -85142,15 +85498,15 @@
   "url": "https://repo.or.cz/org-link-beautify.git",
   "unstable": {
    "version": [
-    20230806,
-    817
+    20230807,
+    1144
    ],
    "deps": [
     "fb2-reader",
     "nerd-icons"
    ],
-   "commit": "9c6d4c832419d91d0ab2fc5395239d33cc47f2ec",
-   "sha256": "0iswjq8q6lf07v3r0xsb01z2wll6vz3879jq4r4qgcil023n239x"
+   "commit": "af5fdf59fb77424845ac98416826bb9c42e15528",
+   "sha256": "0ysfxw9by3ykf8z6vz5f432vfayzxk1zlcp970a41hd1r7l64sij"
   }
  },
  {
@@ -85390,14 +85746,14 @@
   "repo": "minad/org-modern",
   "unstable": {
    "version": [
-    20230702,
-    805
+    20230816,
+    2034
    ],
    "deps": [
     "compat"
    ],
-   "commit": "63372bda43a9d0dd9940c1ec3c53f752b642ac41",
-   "sha256": "0fpc6pf1chjs9bb4m9hzacny3cdxvnpvwsf0vrbbz3vy9sf1a30c"
+   "commit": "905a601796d02283e94a603b6011a537ee7e6090",
+   "sha256": "1c71vl3hz4m6r1jylxa0jx7lqyabi2ljacxcfi4w3rjvihr9bffp"
   },
   "stable": {
    "version": [
@@ -85728,8 +86084,8 @@
   "repo": "emacsorphanage/org-page",
   "unstable": {
    "version": [
-    20170807,
-    224
+    20230825,
+    1118
    ],
    "deps": [
     "cl-lib",
@@ -85741,8 +86097,8 @@
     "org",
     "simple-httpd"
    ],
-   "commit": "50430ababf73a2d090881a952e9770badaf7478b",
-   "sha256": "1xph0pdcbzlxfnbhhad2jgkznrl2vs76yl3jd29ny4xsl0n3gglw"
+   "commit": "e1788a84dd918f025149b64c02a90919742281e2",
+   "sha256": "0xwnmrsxgg2v80kn8vdqq3hw1h44qp1xk0966vdgygymb1rq7rj8"
   },
   "stable": {
    "version": [
@@ -85948,62 +86304,96 @@
   }
  },
  {
-  "ename": "org-projectile",
-  "commit": "9d7a7ab98f364d3d5e93f83f0cb3d80a95f28689",
-  "sha256": "0xdkd5pkyi6yfqi4przgp5mpklyxfxv0cww285zdlh00rzl935cw",
+  "ename": "org-project-capture",
+  "commit": "184abaf387666122a5a1cf43ec0fff511b451f90",
+  "sha256": "0x7h808vgz5a28dvk26qfmgdp633wy3j2fa7370s4w2allw9la8j",
   "fetcher": "github",
-  "repo": "IvanMalison/org-projectile",
+  "repo": "colonelpanic8/org-project-capture",
   "unstable": {
    "version": [
-    20230802,
-    2300
+    20230817,
+    816
    ],
    "deps": [
     "dash",
     "org-category-capture",
-    "projectile",
     "s"
    ],
-   "commit": "b2a6ab28acef4a70d0305c29df41f682c4144533",
-   "sha256": "0dkvz2p420ffiy7mmx21nfwc8x324fh6hyirdhg1m19zi7rjagvb"
+   "commit": "ad8daa991698df265a21b161e62a41e04979d98f",
+   "sha256": "0sdj9iwl1nsq0d3fqkpna6343zp09l4ffk4jqf0w3lmsnm62wf8a"
   },
   "stable": {
    "version": [
-    1,
+    3,
     1,
     0
    ],
    "deps": [
     "dash",
     "org-category-capture",
-    "projectile",
     "s"
    ],
-   "commit": "48f621b595e748c5e03431f237facf258ffc9443",
-   "sha256": "00n2msmwcjjiibrhrvpawzgz6qcjjfy9qnii1iaass0038g4bd89"
+   "commit": "214a6068c467323a795b27996c1e7b75ae42dc68",
+   "sha256": "1fdbxwmrs96118hrm8sbfdbpfigankdqklq011pykf9lhc4627nv"
+  }
+ },
+ {
+  "ename": "org-projectile",
+  "commit": "d7cefcb02ab49c4505228262101fc23cb1db0c79",
+  "sha256": "1j5cm8pynyxaar0dl9bv58xh72q2n0v68amavw22acjff4sziicd",
+  "fetcher": "github",
+  "repo": "colonelpanic8/org-project-capture",
+  "unstable": {
+   "version": [
+    20230817,
+    851
+   ],
+   "deps": [
+    "dash",
+    "org-category-capture",
+    "org-project-capture",
+    "projectile"
+   ],
+   "commit": "4ca2667d498fa259772e46ff5e101285446d70b6",
+   "sha256": "1p56ng1v0795bkgkk18w6494hvq5j3j6h48yhr8smz69k46amm3y"
+  },
+  "stable": {
+   "version": [
+    3,
+    1,
+    0
+   ],
+   "deps": [
+    "dash",
+    "org-category-capture",
+    "org-project-capture",
+    "projectile"
+   ],
+   "commit": "214a6068c467323a795b27996c1e7b75ae42dc68",
+   "sha256": "1fdbxwmrs96118hrm8sbfdbpfigankdqklq011pykf9lhc4627nv"
   }
  },
  {
   "ename": "org-projectile-helm",
-  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
-  "sha256": "1zs3f4g5pn2l1gz1yfbbldm6d8ypzn8581ppgzbw3mvhcxxz23bj",
+  "commit": "e6a147fc61c16efbb5750460a8cae8bcec9e6bea",
+  "sha256": "19l314nrx9ivqb8k7myg3nlh7a96r15l89a5q68x9wj8jh32k6cx",
   "fetcher": "github",
-  "repo": "IvanMalison/org-projectile",
+  "repo": "colonelpanic8/org-project-capture",
   "unstable": {
    "version": [
-    20180601,
-    1822
+    20230817,
+    801
    ],
    "deps": [
     "helm",
     "org-projectile"
    ],
-   "commit": "674e3cdda4a3ea4bdcc369dae032d49dfb5c5765",
-   "sha256": "02ia5i8aal9gck248v6kqzffsp09mmf4cispdbhqkp83mz96bxdn"
+   "commit": "214a6068c467323a795b27996c1e7b75ae42dc68",
+   "sha256": "1fdbxwmrs96118hrm8sbfdbpfigankdqklq011pykf9lhc4627nv"
   },
   "stable": {
    "version": [
-    1,
+    3,
     1,
     0
    ],
@@ -86011,8 +86401,8 @@
     "helm",
     "org-projectile"
    ],
-   "commit": "48f621b595e748c5e03431f237facf258ffc9443",
-   "sha256": "00n2msmwcjjiibrhrvpawzgz6qcjjfy9qnii1iaass0038g4bd89"
+   "commit": "214a6068c467323a795b27996c1e7b75ae42dc68",
+   "sha256": "1fdbxwmrs96118hrm8sbfdbpfigankdqklq011pykf9lhc4627nv"
   }
  },
  {
@@ -86179,28 +86569,28 @@
   "repo": "oer/org-re-reveal",
   "unstable": {
    "version": [
-    20230607,
-    1503
+    20230824,
+    1005
    ],
    "deps": [
     "htmlize",
     "org"
    ],
-   "commit": "592985019905447d5f1fd6e24d14bfa9f4adf2f3",
-   "sha256": "124f59yj0w5linph4k38fil42jc6nvkzhx73312farkmn4p9r9zk"
+   "commit": "d12b4acd6e1d9b1bec7e253bc417bcc830ed9da1",
+   "sha256": "06i7a64yqlcwzpbk7fdsz16q99nxfizhl4944cc7mg7hh53fbqrs"
   },
   "stable": {
    "version": [
     3,
-    18,
-    3
+    19,
+    2
    ],
    "deps": [
     "htmlize",
     "org"
    ],
-   "commit": "592985019905447d5f1fd6e24d14bfa9f4adf2f3",
-   "sha256": "124f59yj0w5linph4k38fil42jc6nvkzhx73312farkmn4p9r9zk"
+   "commit": "d12b4acd6e1d9b1bec7e253bc417bcc830ed9da1",
+   "sha256": "06i7a64yqlcwzpbk7fdsz16q99nxfizhl4944cc7mg7hh53fbqrs"
   }
  },
  {
@@ -86358,8 +86748,8 @@
   "repo": "jkitchin/org-ref",
   "unstable": {
    "version": [
-    20230613,
-    1849
+    20230824,
+    1748
    ],
    "deps": [
     "avy",
@@ -86374,8 +86764,8 @@
     "parsebib",
     "s"
    ],
-   "commit": "26c06912c7833104c7b4c7b96b8f200e98067a68",
-   "sha256": "1mqpcp16jbyhl1jxrxr4k00k93mfvbp54y8hwf67zyv21a1g2sj2"
+   "commit": "a0d943e420f7441a42c32ce1f88475a309b5e288",
+   "sha256": "07c87z76dvqzvqv4dm11r1waf6iqfj3rjd4j3r8isx68ks6yjz7g"
   },
   "stable": {
    "version": [
@@ -86583,6 +86973,43 @@
    "sha256": "166n1q30xamms4lfqq9vp0yknq33gwlk54qaravxxwz01fdpgb25"
   }
  },
+ {
+  "ename": "org-roam-ql",
+  "commit": "2f0141e7ce7fdba9d6b66967524eeaba0e25a260",
+  "sha256": "04nk716r64ik4970i3lj1hir1pkawsvxmz2461bd9m9hmdvjij47",
+  "fetcher": "github",
+  "repo": "ahmed-shariff/org-roam-ql",
+  "unstable": {
+   "version": [
+    20230823,
+    2249
+   ],
+   "deps": [
+    "magit-section",
+    "org-roam",
+    "org-super-agenda",
+    "s",
+    "transient"
+   ],
+   "commit": "85d46926b15946c894fc19044dcf869116de94d6",
+   "sha256": "1wdn0plw6valrfkv8qfmgw46j13dics3j4xipal2b2gx75fdxkbh"
+  },
+  "stable": {
+   "version": [
+    0,
+    1
+   ],
+   "deps": [
+    "magit-section",
+    "org-roam",
+    "org-super-agenda",
+    "s",
+    "transient"
+   ],
+   "commit": "b45260649453779c87688f5dae4041a338c53744",
+   "sha256": "12bdadwwj69bbv676jb706ik9slp7rwb5mhrbsl0plmwq9mv6ii6"
+  }
+ },
  {
   "ename": "org-roam-timestamps",
   "commit": "817320c7a52e78f89746694b62fead6260175c3f",
@@ -87644,28 +88071,28 @@
   "repo": "unhammer/org-upcoming-modeline",
   "unstable": {
    "version": [
-    20230707,
-    847
+    20230809,
+    957
    ],
    "deps": [
     "org-ql",
     "ts"
    ],
-   "commit": "c3e4705ff2ade869e229f33090c92ac671362623",
-   "sha256": "1kib6c9426qkfrmhnhqw47r5y9z082xjw1qvbhqwrip69mi06yd7"
+   "commit": "1f39a71fa04d6ee2808bced6dcacfed0f98b2e7e",
+   "sha256": "02k2df8h9rvliw5xwp43xm75ibnr4f38h1b5val28qy01xn2vm44"
   },
   "stable": {
    "version": [
     0,
     1,
-    4
+    5
    ],
    "deps": [
     "org-ql",
     "ts"
    ],
-   "commit": "51a45167e826944a3f01d1142714de62a050daed",
-   "sha256": "0m40firrm377zblc2hsdn2m12y0hbv37cznd6xxrps20mqfcnpcn"
+   "commit": "1f39a71fa04d6ee2808bced6dcacfed0f98b2e7e",
+   "sha256": "02k2df8h9rvliw5xwp43xm75ibnr4f38h1b5val28qy01xn2vm44"
   }
  },
  {
@@ -88576,14 +89003,14 @@
   "repo": "minad/osm",
   "unstable": {
    "version": [
-    20230703,
-    1828
+    20230825,
+    919
    ],
    "deps": [
     "compat"
    ],
-   "commit": "75a7ede98a3df8d99e861ddd14765d3b3da1fdb9",
-   "sha256": "0a2xizwg9mhnyxsr6p799cxj896a6zf8cpxfxl3v3b9a5ry776nn"
+   "commit": "7961f5bf615a994a6ca756218c809bb998790946",
+   "sha256": "01cvaa6yk66wqi40ci0lr822f8yqwxsiyg0wh85cr4zp0h9lbbk2"
   },
   "stable": {
    "version": [
@@ -90017,26 +90444,26 @@
   "repo": "ox-tufte/ox-tufte",
   "unstable": {
    "version": [
-    20230802,
-    2339
+    20230811,
+    1348
    ],
    "deps": [
     "org"
    ],
-   "commit": "352d5ff5d5cd5edcb0d50ce50a5b2aaa8ae6862a",
-   "sha256": "12hwd2q8w75ha4cs587nmasfxhsnmaacpyznrjpwk8vmwz2ncr43"
+   "commit": "f1a25aa7cbb59f08962e9b9a8becb8c7729414db",
+   "sha256": "0axwlikac8adkcldv7byhh38607fff8m8b66npfbs21vp9z5rlm4"
   },
   "stable": {
    "version": [
     2,
     0,
-    0
+    4
    ],
    "deps": [
     "org"
    ],
-   "commit": "352d5ff5d5cd5edcb0d50ce50a5b2aaa8ae6862a",
-   "sha256": "12hwd2q8w75ha4cs587nmasfxhsnmaacpyznrjpwk8vmwz2ncr43"
+   "commit": "f1a25aa7cbb59f08962e9b9a8becb8c7729414db",
+   "sha256": "0axwlikac8adkcldv7byhh38607fff8m8b66npfbs21vp9z5rlm4"
   }
  },
  {
@@ -90285,11 +90712,11 @@
   "repo": "melpa/package-build",
   "unstable": {
    "version": [
-    20230717,
-    2320
+    20230820,
+    1650
    ],
-   "commit": "20ca024ebe18c47f23af135b5adac2627595e9bf",
-   "sha256": "1kbvdnfr9jwgi7vd2rz6dr0sndisz60yzlfz848b4a1kjqql5280"
+   "commit": "c399e2cf1f7de6e078efd68043db62740c771299",
+   "sha256": "03w6dzkmjy4v2j7q65iv9lwi2h9nf6l0hbgidfvsgichk8q5pkss"
   },
   "stable": {
    "version": [
@@ -90384,11 +90811,11 @@
   "repo": "tttuuu888/package-loading-notifier",
   "unstable": {
    "version": [
-    20220130,
-    318
+    20230809,
+    446
    ],
-   "commit": "bc06ba97a0537aa202f277e5597ac96ca39307ab",
-   "sha256": "0wp3jdbzcjpbx4720nd31fzs5app6phdrbcwisw89361wvmmnhkj"
+   "commit": "f64f994cb1a55f9d59444deaec884bff0ed2b26e",
+   "sha256": "0jwchlkij4fiw3c5xfn04frhpc35ax11ch64mv03rkx5dzqkblqc"
   }
  },
  {
@@ -91829,13 +92256,10 @@
   "stable": {
    "version": [
     1,
-    8
-   ],
-   "deps": [
-    "cl-lib"
+    9
    ],
-   "commit": "166a10472002010692dbc35f323ffb8110a294c5",
-   "sha256": "1dpfhrxbaqpgjzac3m9hclbzlnrxq9b8bx6za53aqvml72yzxc6i"
+   "commit": "b941ed8a96299868171fac625ecffec77de3e986",
+   "sha256": "0s6by4arny1w4i0hm4xghhjgjgb4iy7n189ddqdcsh4jrgwjyaxl"
   }
  },
  {
@@ -91964,15 +92388,15 @@
   "repo": "kimim/pdf-view-pagemark",
   "unstable": {
    "version": [
-    20230607,
-    144
+    20230825,
+    1247
    ],
    "deps": [
     "pdf-tools",
     "posframe"
    ],
-   "commit": "90a2908795bd4bf1015ff18ab338b50a785a1843",
-   "sha256": "16yg9ar6i7h1m5d9gizx7rh3hhj2d71ry03dc4lf8f1ri1i2lwfj"
+   "commit": "eadbc335aa57627c6075b23922cfcafb56ca59b0",
+   "sha256": "01jm1gn5yrzlifzxq39a1r11rv3sxyl35qzix5nfvdrxyh61k90c"
   }
  },
  {
@@ -92197,11 +92621,11 @@
   "repo": "kentaro/perlbrew.el",
   "unstable": {
    "version": [
-    20161109,
-    709
+    20230823,
+    1652
    ],
-   "commit": "3a3406c3307c92aa30f9400d430925c434a3b6f0",
-   "sha256": "0kxz8ljc7w69ywp0bb15010sgrr13i1p05hcvhfr9c35l0n62r6p"
+   "commit": "527b7f6a6a5edd2b779ae98029e60994391c0903",
+   "sha256": "04hvq3ii7x6xv54fvbrn6h0zdvv68wcc47zl3kyrgv0jlcmsgz1y"
   }
  },
  {
@@ -92547,14 +92971,14 @@
   "repo": "wyuenho/emacs-pet",
   "unstable": {
    "version": [
-    20230705,
-    2132
+    20230824,
+    1919
    ],
    "deps": [
     "f"
    ],
-   "commit": "4f5ca245531053f10ea234bc5e95fc7efcabe251",
-   "sha256": "1ypnqqdxxgm0kad37lqfi2q9a6263rx0li3v8dya5f7915sjsccj"
+   "commit": "eb0c01380f1930825844027d9af6f4a263238a89",
+   "sha256": "0yw3pp0b9p1c3cz0j3klhvkyff9388ki5vcm1jq0cgfg53lh0kgz"
   },
   "stable": {
    "version": [
@@ -92601,11 +93025,11 @@
   "repo": "emarsden/pg-el",
   "unstable": {
    "version": [
-    20230716,
-    1440
+    20230820,
+    1414
    ],
-   "commit": "44e7adf94ff19448592bf52595aec73c7278e900",
-   "sha256": "0chfqvf0260izy73xf8zy4ryq1gzlc1vapk9an2g5mp94ac0im7b"
+   "commit": "e6b71c4c2315e186c53796ffdbc6533d5bcd40c5",
+   "sha256": "0d7vx9j5ypnd2ar9n2dby2i9drs2lyddkrv67agsxfl2yb0fyyib"
   },
   "stable": {
    "version": [
@@ -92967,11 +93391,11 @@
   "repo": "emacs-php/php-mode",
   "unstable": {
    "version": [
-    20230730,
-    1735
+    20230815,
+    1051
    ],
-   "commit": "38fd6ec205a02ccad6b3006afef0988e380adfa6",
-   "sha256": "11i9mr2bmqqd5wryg24im86f287g94yva359rg0szm1fmxgrxw8z"
+   "commit": "c421658d7049a2b1dfe04e75c1e8a9e4a9e5e21e",
+   "sha256": "05gddb5bzvnpz8dwfjg2mmxqw97ajlf4lvs57rnrpqxrmi8bzjfd"
   },
   "stable": {
    "version": [
@@ -94207,11 +94631,11 @@
   "repo": "emacsmirror/po-mode",
   "unstable": {
    "version": [
-    20230309,
-    2313
+    20230617,
+    1058
    ],
-   "commit": "e70aab72a6331bd55f69893fa152be80c44d1bf6",
-   "sha256": "13kx0dc5nhc0rxcfnhlin7kj9ip3nbagdh7hlhxr29jrsh2766w2"
+   "commit": "d68aa1da2b95a17d7fe400afd414ce3ede09db86",
+   "sha256": "1px8bd3m4s20f5qzg1g3gvql1wipr6sxgppz1avjrxwvjd92l0ds"
   },
   "stable": {
    "version": [
@@ -95081,11 +95505,11 @@
   "repo": "auto-complete/popup-el",
   "unstable": {
    "version": [
-    20221231,
-    1634
+    20230819,
+    2306
    ],
-   "commit": "71cede0588c10526f88dd0375bce776ec2eed05e",
-   "sha256": "07rnncg8x1a2kk158pnqazj3hiqf1rf3bmwlhadajqbfb0vv96hv"
+   "commit": "769318d0391e6d9a718e227678234f27f7c13a47",
+   "sha256": "166v7h5ysark4d953yar0lvds14xjdr1199f6hi5xm16h5h5n56r"
   },
   "stable": {
    "version": [
@@ -96469,6 +96893,30 @@
    "sha256": "05in97rym6nc91nyshbdk4i1g013gsgzgs5r5nhsshpa9glwpv55"
   }
  },
+ {
+  "ename": "project-tasks",
+  "commit": "dff27ea4cff5348271e89a876338cbfda728b4e4",
+  "sha256": "0zy3mz2crfs727xqkbjxp7nc3y7zrcf46xn6dpgn58b0f2ss9151",
+  "fetcher": "github",
+  "repo": "TxGVNN/project-tasks",
+  "unstable": {
+   "version": [
+    20230808,
+    314
+   ],
+   "commit": "36b7b9e3acb3399aec6c8ef89bf389a12fc87600",
+   "sha256": "1fwwh709ff660ii43nd0prq2jcc8gmn1v8sg9jki00xn9yas8hsi"
+  },
+  "stable": {
+   "version": [
+    0,
+    4,
+    1
+   ],
+   "commit": "36b7b9e3acb3399aec6c8ef89bf389a12fc87600",
+   "sha256": "1fwwh709ff660ii43nd0prq2jcc8gmn1v8sg9jki00xn9yas8hsi"
+  }
+ },
  {
   "ename": "project-treemacs",
   "commit": "412d7597cfcdfeed7bd12313dc5e8a4890b1dcc3",
@@ -96760,15 +97208,15 @@
   "repo": "mohkale/projection",
   "unstable": {
    "version": [
-    20230624,
-    1315
+    20230822,
+    2132
    ],
    "deps": [
     "compat",
     "project"
    ],
-   "commit": "369ef38490065d6b951981c0fa4b69d49dbb4b95",
-   "sha256": "1sj9k2cx1qwvvaqhzz0sjj2ql099dr1x59qzhwwixdai6akjf3bk"
+   "commit": "d043418c707d5637d869c488e8abe2186e55b5fe",
+   "sha256": "1nypw1l6bzlnwzkg288ykbg2ll16ygyi7zs7g9myg9pf1vf0z29y"
   }
  },
  {
@@ -96779,15 +97227,15 @@
   "repo": "mohkale/projection",
   "unstable": {
    "version": [
-    20230624,
-    1315
+    20230822,
+    2132
    ],
    "deps": [
     "compile-multi",
     "projection"
    ],
-   "commit": "369ef38490065d6b951981c0fa4b69d49dbb4b95",
-   "sha256": "1sj9k2cx1qwvvaqhzz0sjj2ql099dr1x59qzhwwixdai6akjf3bk"
+   "commit": "d043418c707d5637d869c488e8abe2186e55b5fe",
+   "sha256": "1nypw1l6bzlnwzkg288ykbg2ll16ygyi7zs7g9myg9pf1vf0z29y"
   }
  },
  {
@@ -97066,11 +97514,11 @@
   },
   "stable": {
    "version": [
-    23,
-    4
+    24,
+    2
    ],
-   "commit": "2c5fa078d8e86e5f4bd34e6f4c9ea9e8d7d4d44a",
-   "sha256": "1n0mn082lxm2skqn62ksppgc6s7qi8gxrhi4fwnb2f20qspad3vq"
+   "commit": "54a2e5caa9d1a0a714fb2aa99753a1444414292a",
+   "sha256": "18ajp6q0sw78r1a50aaa65cydvg01cm953ip1d13vcvd4p7yqln9"
   }
  },
  {
@@ -97268,15 +97716,15 @@
   "repo": "emacs-php/psysh.el",
   "unstable": {
    "version": [
-    20220607,
-    1642
+    20230815,
+    730
    ],
    "deps": [
     "php-runtime",
     "s"
    ],
-   "commit": "796b26a5cd75df9d2ecb206718b310ff21787063",
-   "sha256": "01j8dfgck3wlayh5spklfwvkzzckd0zwa4d5mrhpii2xsjy28r8a"
+   "commit": "8bf82fa68ca90fc72528ea406f0e57718bcb1cbf",
+   "sha256": "0ssbzw7g24i60qghrlz57kma691k2lq16bz1c6wxc3y8zqjn5hvk"
   },
   "stable": {
    "version": [
@@ -97973,14 +98421,14 @@
   "repo": "pythonic-emacs/pyenv-mode",
   "unstable": {
    "version": [
-    20200518,
-    1521
+    20230821,
+    1645
    ],
    "deps": [
     "pythonic"
    ],
-   "commit": "d191037fe62ed8d4fee5888845da3e2c386d8e89",
-   "sha256": "0dipwjdkx4887g61gn22wga4pvvkwv6rx7izq73l8b6x1mc17c0h"
+   "commit": "6820aa6673e6a51ace88611a58b423b5b1effb19",
+   "sha256": "1d1br30f0287wa63ii7zxvch5yyc602v44960gmml6frrvi4n4pz"
   },
   "stable": {
    "version": [
@@ -98332,14 +98780,14 @@
   "repo": "ionrock/pytest-el",
   "unstable": {
    "version": [
-    20200330,
-    41
+    20230810,
+    1218
    ],
    "deps": [
     "s"
    ],
-   "commit": "6934047242db79b1c53e9fe3e0734cc9719ed1c4",
-   "sha256": "1gh5sqmhw7hl67m7nqgd4wwns7a10j0sfmabm97k1cmmbwdj0vca"
+   "commit": "8692f965bf4ddf3d755cf1fbf77a7a768e22460e",
+   "sha256": "13s3zqxjlas4rq70gxgl8nrhasrx8j8ml9xls7lgghk12ppiqil9"
   }
  },
  {
@@ -98554,14 +99002,14 @@
   "repo": "jdtsmith/python-mls",
   "unstable": {
    "version": [
-    20230522,
-    2131
+    20230811,
+    1519
    ],
    "deps": [
     "compat"
    ],
-   "commit": "449122636573217fc8e45753f829a96d8b170f66",
-   "sha256": "06yyk8dljgnwmv104f6r2nphp31x44q1xfiwcwfamyzymd3q24s5"
+   "commit": "2b7ef51d5dee57dfeb30bc8ebe10a7e4d12e7700",
+   "sha256": "0sl0ldsjf7zx1n4b3nfz5gw2k4w1svhrpmbh6zg8yasq80avib0w"
   },
   "stable": {
    "version": [
@@ -98725,15 +99173,15 @@
   "repo": "pythonic-emacs/pythonic",
   "unstable": {
    "version": [
-    20220723,
-    1741
+    20230821,
+    1733
    ],
    "deps": [
     "f",
     "s"
    ],
-   "commit": "c18a5bd8cb2ba59014b6b29b5bf1903bd2476a07",
-   "sha256": "11fps8ah3xmacfd9bglq8yaafzh37i1qpiyhfdphhsy0jqy990wz"
+   "commit": "f6e0bec552319341f260a5c4740288799c2b3a5b",
+   "sha256": "1xr37qabvjljdkcgdnark5fyf0d11502vy2nrhqg9z1yhbp65988"
   },
   "stable": {
    "version": [
@@ -100535,11 +100983,11 @@
   "repo": "ideasman42/emacs-recomplete",
   "unstable": {
    "version": [
-    20230601,
-    15
+    20230808,
+    1342
    ],
-   "commit": "296ed0ecce65066f513182bbde2045fca9c1e035",
-   "sha256": "0kna0r161pfpz3m9q7hmn7gfl6w2qhwkvg0zlwvqvlpdr987hjm3"
+   "commit": "0369b805d36462103eed6f87d9db870bdf0dbcd7",
+   "sha256": "0swz2m602k71k7mzgyg82r35z3mzx2s4s8m3by1hd6mwchfrah09"
   }
  },
  {
@@ -100709,8 +101157,8 @@
   "repo": "thanhvg/emacs-reddigg",
   "unstable": {
    "version": [
-    20220829,
-    1449
+    20230810,
+    2059
    ],
    "deps": [
     "ht",
@@ -100718,8 +101166,8 @@
     "promise",
     "request"
    ],
-   "commit": "7b5445d3101bd8c9fa4a456ad37a19bba840a2cb",
-   "sha256": "19k0bqsk1lhm7g405dyzb9qkfvm12dlg3h88vn98q2iydfxj43dk"
+   "commit": "37f048ec03d02acaf6f5c73802677f10b2dfe031",
+   "sha256": "11w1p3z4mr8wly96a0jianf7qfzb0la2jnv6iwhqdx4752h0zq2v"
   }
  },
  {
@@ -101384,11 +101832,11 @@
   "repo": "canatella/repo-el",
   "unstable": {
    "version": [
-    20220820,
-    1554
+    20230821,
+    1032
    ],
-   "commit": "e504aa831bfa38ddadce293face28b3c9d9ff9b7",
-   "sha256": "1clmh8khr7i95zw1m64pjch8zwnr8gd7vcrzz5rx0xlqrd3hd3d7"
+   "commit": "529623db7c38917709e84d89d518873231139c10",
+   "sha256": "19ms55dd5j2jm0ln5ba1w63q1g348xjwiykng82n5cblvnvpdidp"
   },
   "stable": {
    "version": [
@@ -102667,15 +103115,15 @@
   "repo": "pezra/rspec-mode",
   "unstable": {
    "version": [
-    20230616,
-    145
+    20230819,
+    154
    ],
    "deps": [
     "cl-lib",
     "ruby-mode"
    ],
-   "commit": "3f039ae3fda9e52433a8c31d4b6c78c89e559906",
-   "sha256": "0dw3v7ikggy11j7p5hdv7hj1dgkh0hsbci79xakxr7xr0802amcs"
+   "commit": "29df3d081c6a1cbdf840cd13d45ea1c100c5bbaa",
+   "sha256": "0fyqlsj91j1fks16bx8zy0ly3mc6nk4fk2vbf0yjc2fa14hda41m"
   },
   "stable": {
    "version": [
@@ -103182,16 +103630,16 @@
   "repo": "semenInRussia/emacs-run-command-recipes",
   "unstable": {
    "version": [
-    20230728,
-    1157
+    20230823,
+    1307
    ],
    "deps": [
     "dash",
     "f",
     "run-command"
    ],
-   "commit": "1141a0066b0f28cb6814fb0e42e98a3712857a8a",
-   "sha256": "0z37wl2r9zwlfnirm08ly53mvy8m4i51c01d30yw6yrmfq3fd758"
+   "commit": "ccc4022431ed82dbfcfe4e8b6aa1e9f2d0f76eab",
+   "sha256": "1f6jin8fxn9yixs3wdcgq4fwjbykgydzzadcynhbcnvrh7bqszvj"
   }
  },
  {
@@ -103283,6 +103731,15 @@
    ],
    "commit": "1d86134d04ecf2305969c7546ead7ad425cd7243",
    "sha256": "1d170cjlrpabivqy5xdlq9hykhr6gxmghvhacp1sj8288jv63jjs"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    0
+   ],
+   "commit": "1d86134d04ecf2305969c7546ead7ad425cd7243",
+   "sha256": "1d170cjlrpabivqy5xdlq9hykhr6gxmghvhacp1sj8288jv63jjs"
   }
  },
  {
@@ -104880,15 +105337,15 @@
   "repo": "wanderlust/semi",
   "unstable": {
    "version": [
-    20230104,
-    1321
+    20230810,
+    1523
    ],
    "deps": [
     "apel",
     "flim"
    ],
-   "commit": "7d8df0ef2f483e2dc063a72099295f467e6bc2c8",
-   "sha256": "01dn91xjcl7p5rnbgyh5l4kdlqx31s0gw5vh7hhcapbiq8rihmjd"
+   "commit": "9370961ddcee78e389e44b36d38c3d93f8351619",
+   "sha256": "13f267j0mrji9cvjhq129nslrj2gwvq7ibsz384a4qilxf5rhccc"
   }
  },
  {
@@ -105124,15 +105581,28 @@
   "repo": "MaximeWack/seriestracker",
   "unstable": {
    "version": [
-    20220731,
-    2330
+    20230821,
+    1858
+   ],
+   "deps": [
+    "dash",
+    "transient"
+   ],
+   "commit": "49b1e7a822c973c48007dc6461577ee68124ddc8",
+   "sha256": "0gfm7ss3bwj3m2y1mb4sdmsv85mjnpkgmzasa3yfj69zbq46glhn"
+  },
+  "stable": {
+   "version": [
+    1,
+    3,
+    1
    ],
    "deps": [
     "dash",
     "transient"
    ],
-   "commit": "1b4fe12d2fff15e3646a2d7cbe528ad1f95c4f19",
-   "sha256": "1ib5vxsm292b0ivp3bwm638qshcf6gr8gs24pywm7mimy8y1nplc"
+   "commit": "49b1e7a822c973c48007dc6461577ee68124ddc8",
+   "sha256": "0gfm7ss3bwj3m2y1mb4sdmsv85mjnpkgmzasa3yfj69zbq46glhn"
   }
  },
  {
@@ -105234,10 +105704,10 @@
  },
  {
   "ename": "session",
-  "commit": "5f2a50f62475639af011c99c6cc38928b74b3b0a",
-  "sha256": "0fghxbnf1d5iyrx1q8xd0lbw9nvkdgg2v2f89j6apnawisrsbhwx",
+  "commit": "861d01098815b7f26ce3dd58b224e505145e28d9",
+  "sha256": "0anbqjz0branqpidl6ld705djq227jjl7l46wxicdaqfqlk0wbhb",
   "fetcher": "github",
-  "repo": "emacsorphanage/session",
+  "repo": "emacsattic/session",
   "unstable": {
    "version": [
     20210422,
@@ -106220,8 +106690,8 @@
  },
  {
   "ename": "shroud",
-  "commit": "261a5b2c77288cf38bc309504215fb23c719f09b",
-  "sha256": "03226c2v76zdscxlbhq32wp5wgpg385phqnxcsibn1apk2rb4s4m",
+  "commit": "39d3ed2b86dd26c92dd0ecbe4b7d68ccc2b4deff",
+  "sha256": "0vv3fiy9cpa4i68h8bashkgd2pmc9i9wx5m8h739grdsl1r7y98b",
   "fetcher": "git",
   "url": "https://git.savannah.nongnu.org/git/emacs-shroud.git",
   "unstable": {
@@ -106346,14 +106816,14 @@
   "repo": "rnkn/side-hustle",
   "unstable": {
    "version": [
-    20210627,
-    701
+    20230814,
+    1047
    ],
    "deps": [
     "seq"
    ],
-   "commit": "1f4cd5e7cfbabb00c6d87e913770f21e3d16c957",
-   "sha256": "0qcaqfsnw90prch3x1flccanys4bh72x2pdmf27nh5b3i9jbrbv2"
+   "commit": "602557d74229b377ee0e7d43ec70a6f9f84c81e0",
+   "sha256": "0ilgyg8dzvk2xqvm22jkydhw2a463g85mhhfx5sin42jvl8pi122"
   },
   "stable": {
    "version": [
@@ -106376,11 +106846,11 @@
   "repo": "rnkn/side-notes",
   "unstable": {
    "version": [
-    20210709,
-    1403
+    20230814,
+    302
    ],
-   "commit": "41fe8544661a772f764a0924e04080f258053955",
-   "sha256": "14xm2a465mgdbp47hwb1dpxw4w5vl0rdlc4m5bxd5z1l4s06nc32"
+   "commit": "fbe409066df83a7e64a6a9ddf6d99ce7177fcdbb",
+   "sha256": "14jmki9lrcf78g362sxjvs1a55cz99p2pvnrvvr0hnn7lh6rfd4l"
   },
   "stable": {
    "version": [
@@ -106415,11 +106885,11 @@
   "repo": "emacs-sideline/sideline",
   "unstable": {
    "version": [
-    20230411,
-    1926
+    20230808,
+    2230
    ],
-   "commit": "77c363239e3edce287eb15d59e3c28b21d8ddb79",
-   "sha256": "1i02v8plyhjhqqn9y4f9llvpbhv3fvrb70vbqbyxqcqz0i1vgp53"
+   "commit": "e4e97c1ca9fecec104c24f707c3d910af53fb976",
+   "sha256": "0yxi9wj4yfmf4fqdpwyif4cvg5clwbz29jnj9madn4g0kjv8q9gx"
   },
   "stable": {
    "version": [
@@ -106699,14 +107169,14 @@
   "repo": "skeeto/emacs-web-server",
   "unstable": {
    "version": [
-    20230619,
-    642
+    20230821,
+    1458
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "6260232da8b53c4e214bc5e427ec00c3ebdd9869",
-   "sha256": "1lykq4pr6723k98mrnh3c2schpnsy0rjjrxzmb00pagcqhvvmc8c"
+   "commit": "347c30494d3bcfc79de35e54538f92f4e4a46ecd",
+   "sha256": "1dj2w5yx2dzv6gv4iwahr3mx46dhjfaimw5yycdhb0iljr97a4lp"
   },
   "stable": {
    "version": [
@@ -106789,14 +107259,14 @@
   "repo": "andreas-roehler/simple-paren",
   "unstable": {
    "version": [
-    20220713,
-    902
+    20230810,
+    729
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "feac5e500f49e3825e2e3017d94459e663ebd5ff",
-   "sha256": "0c2h7fnssmfwlg768g1pg8762nk1h9ywwn0l0qvnz7z6gw2l4mgl"
+   "commit": "206d8f3f82123f61e7133a14f66c83a9632bd99e",
+   "sha256": "1vgan91fkmncw9bfis354iccv8vm7wgb35wp1qdvq4977nrivkv9"
   }
  },
  {
@@ -107006,8 +107476,8 @@
   "repo": "magit/sisyphus",
   "unstable": {
    "version": [
-    20230415,
-    1850
+    20230813,
+    1454
    ],
    "deps": [
     "compat",
@@ -107015,8 +107485,8 @@
     "llama",
     "magit"
    ],
-   "commit": "c75298b35c40a2267e5b37689e4df7c8c970908b",
-   "sha256": "16b5sqf0ag387c2mbhjgdc0v7wvhzbhqy3r23gi0yvwlva860ppp"
+   "commit": "84d6d6fcd99fbe6630da0bcb1e61904954cb3a72",
+   "sha256": "0zbdqy1pchdnhbhc6s3xzryzgq6jr5h4mr1zybbsknakl54ipgfj"
   },
   "stable": {
    "version": [
@@ -107563,8 +108033,8 @@
  },
  {
   "ename": "sly",
-  "commit": "4a916e44049cf8c5616c7394389ef91e2a2b3e21",
-  "sha256": "1pylaiy016yiyvd27m38wymw1k3bq7sfsd2d23idrgybc8miqqp6",
+  "commit": "28d1f6bc44ef8ab731b37c3eb6bdc29b68465e50",
+  "sha256": "0rmglbkq3fhmaqm8gar3mn6f5r9cdb14anrnvr4n44x2d2qgrbn7",
   "fetcher": "github",
   "repo": "joaotavora/sly",
   "unstable": {
@@ -107574,6 +108044,15 @@
    ],
    "commit": "df62abae73bd511885c9c7ec0ea7ea1469a00923",
    "sha256": "1nxijv52bja6la2i3asq7kklpj5li25454n52sgsc6xnnfvakbsv"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    43
+   ],
+   "commit": "eb67be9698794ba66a09f46b7cfffab742863a91",
+   "sha256": "11yclc8i6gpy26m1yj6bid6da22639zpil1qzj87m5gfvxiv4zg6"
   }
  },
  {
@@ -107738,11 +108217,11 @@
   "repo": "zenitani/elisp",
   "unstable": {
    "version": [
-    20230507,
-    2309
+    20230822,
+    1208
    ],
-   "commit": "dfa6a49ced30720336be3d1fabbab4d6e0c787f0",
-   "sha256": "10fcr8v3cff9l1y9y0vw1hcnsar255nqdipw1da84x093rfm1j8r"
+   "commit": "8dcf2d1639f662c355c3fe2f533995042dce0ca8",
+   "sha256": "0acha536crf59mjpdir1yxh9hk9pnxdjpjggzaj51f7y9hncf43j"
   }
  },
  {
@@ -108344,10 +108823,10 @@
  },
  {
   "ename": "sml-modeline",
-  "commit": "4728fce21f03c95bcc2b562648e99c537fb09cd8",
-  "sha256": "00kz03ixkfnm4id8dd8aij2rhakzd4arzd790jdac1y3yyd5pp3y",
+  "commit": "7990ffafb1d4b3e431f095bc02673ac6ccfde56d",
+  "sha256": "1pcj4hv7fhnarirg393y4fqgxvcs9nl7gnxn2adyrm3727ri6gjh",
   "fetcher": "github",
-  "repo": "emacsorphanage/sml-modeline",
+  "repo": "emacsattic/sml-modeline",
   "unstable": {
    "version": [
     20170614,
@@ -108639,15 +109118,15 @@
   "repo": "SpringHan/sniem",
   "unstable": {
    "version": [
-    20220404,
-    307
+    20230822,
+    358
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "afe4286dec79ef45a42a343033f69d90dd308535",
-   "sha256": "1nq1w4vxcb1sv0gbdfrmjxjk07vailjrigk6yhjms65ansy7qfsq"
+   "commit": "cb5468ab6792654d18c50d80a2ec0f4b603e21b7",
+   "sha256": "1p42qsjyx1073588w34g2bdnjwc60r4la4g8cpwdc8v02yb2snyc"
   }
  },
  {
@@ -108883,20 +109362,20 @@
   "repo": "bbatsov/solarized-emacs",
   "unstable": {
    "version": [
-    20230805,
-    726
+    20230816,
+    1732
    ],
-   "commit": "100542418b19859f9828114eeaed2be1071367bb",
-   "sha256": "18r651hj05vrmwnyhgdy1v8sfq9izb7r4b6mvfnq0my7pwbxck73"
+   "commit": "07a681fff27ff22d268b726b05576ef93fc4e615",
+   "sha256": "0mip5da7glzylmagxkmi2f68i19phbbzn72vh3jd3w76labcvbzm"
   },
   "stable": {
    "version": [
     2,
     0,
-    2
+    3
    ],
-   "commit": "100542418b19859f9828114eeaed2be1071367bb",
-   "sha256": "18r651hj05vrmwnyhgdy1v8sfq9izb7r4b6mvfnq0my7pwbxck73"
+   "commit": "07a681fff27ff22d268b726b05576ef93fc4e615",
+   "sha256": "0mip5da7glzylmagxkmi2f68i19phbbzn72vh3jd3w76labcvbzm"
   }
  },
  {
@@ -109361,6 +109840,24 @@
    "sha256": "06bxsbjyrn4grp9i17p90cs4x50cmw62k6a2c6gapkw8f1xbv7xv"
   }
  },
+ {
+  "ename": "sozluk",
+  "commit": "be23b41a7f6e469bb5fa72ae6864898a0ce3c201",
+  "sha256": "13vajy9fimqjpc1nkcab5pz5vydpyfg102bah2vp5xc0qbimapvv",
+  "fetcher": "github",
+  "repo": "isamert/sozluk.el",
+  "unstable": {
+   "version": [
+    20230730,
+    1749
+   ],
+   "deps": [
+    "dash"
+   ],
+   "commit": "420ace999fa0d27fbc6aa6011313488c8664a925",
+   "sha256": "16q3bnicj10gkh0kh7sv8arf09vai5fy44g4a1ykhizi9l04pwy6"
+  }
+ },
  {
   "ename": "space-theming",
   "commit": "5529fcf16b877b01ee0aff710ebfb0ad5da8dba1",
@@ -109417,8 +109914,8 @@
   "repo": "TheBB/spaceline",
   "unstable": {
    "version": [
-    20230221,
-    2314
+    20230821,
+    1443
    ],
    "deps": [
     "cl-lib",
@@ -109426,8 +109923,8 @@
     "powerline",
     "s"
    ],
-   "commit": "e0f848cc116d9046a04a09f5728fabf892863b7e",
-   "sha256": "0pbx1s4g6hwwbf0wg8lb58h2iidrr9fpzvybjvd2yb5p9mz4l1nl"
+   "commit": "3b1ae4d429f12bac65b0f3764f84eace2903a417",
+   "sha256": "09v2i6i1r5456gpp8dw9bkxyz1ca9nbmim0nnbjaswzf2x8mixwr"
   },
   "stable": {
    "version": [
@@ -109630,11 +110127,11 @@
   "repo": "condy0919/spdx.el",
   "unstable": {
    "version": [
-    20230805,
-    107
+    20230826,
+    56
    ],
-   "commit": "9faa42c161f18e79cdab6d796eaa33bfebbf9418",
-   "sha256": "1ypgvw63yqxaz7ay99xkjhjbyymi8x0sq4lniyhbrr7aix0zn7dp"
+   "commit": "b0f6e16790c723a0d19e2eb9e4772192c85b3609",
+   "sha256": "0q3857bzw8vndryypxgi24wrmhfb4kj1sgj3m61yvds7z2v50chp"
   }
  },
  {
@@ -109666,8 +110163,8 @@
  },
  {
   "ename": "speechd-el",
-  "commit": "96669a664122c2fb69acd4cad2d7bf75d3e8272d",
-  "sha256": "0p8zih9s2x6l2xcfjbzriyhsicaiwxz54iq9h3c8szlzq708mayc",
+  "commit": "890ec47013f1638d3b12f2d08118bf64c104be2b",
+  "sha256": "08lammsi7p99d1nsd76ha2fg09wzbfd0drw69waq6v3zvh0yb8ik",
   "fetcher": "github",
   "repo": "brailcom/speechd-el",
   "unstable": {
@@ -109758,11 +110255,11 @@
   "repo": "ideasman42/emacs-spell-fu",
   "unstable": {
    "version": [
-    20230326,
-    736
+    20230808,
+    1342
    ],
-   "commit": "67a26b7a00449ee8ef3a80ab662c93a32adef679",
-   "sha256": "0gbfzd4zpqn0kbag3a6axc7y17r5qgwgpprsd1x5hnixji1vzhxr"
+   "commit": "540141a5764ceb403e78e22f6714e2dab3597bc7",
+   "sha256": "0m4ml9x4mc3h3ychjgnqcg4nwdxxr5qq6hrlwam7yb3ggndh19vq"
   }
  },
  {
@@ -110206,14 +110703,14 @@
   "repo": "purcell/sqlformat",
   "unstable": {
    "version": [
-    20230524,
-    843
+    20230808,
+    543
    ],
    "deps": [
     "reformatter"
    ],
-   "commit": "aa6dc933efe2e7df77fa1259ec82d62ac1b1e81a",
-   "sha256": "1227pv73q33ykzb87yw59y63kfmrrf1amglw0018bihf2r0d40rz"
+   "commit": "c28c5f85828b25f7f36320b585056ea4b7181a9f",
+   "sha256": "0shspminb6j5fjp34qqvglcn2i22fhs8if3f36sws3rzwhfml7jc"
   },
   "stable": {
    "version": [
@@ -110343,11 +110840,11 @@
   "repo": "srcery-colors/srcery-emacs",
   "unstable": {
    "version": [
-    20210601,
-    1247
+    20230825,
+    1133
    ],
-   "commit": "58dd21cd63e4a2eed15e0082c2547069363f107b",
-   "sha256": "128ri2g7jjgpacvaxhwwv4f2h3kdzf5vv3p01yqbs23m8mri8d9w"
+   "commit": "31f5ef9b85d39f720fcd874041ddbe3d8616caf4",
+   "sha256": "1vhbv7w0xb8kmxcybsyq6r934qbq2665l1cs79bj3nbpkgdcyhx9"
   }
  },
  {
@@ -110853,20 +111350,20 @@
   "repo": "stacked-git/stgit",
   "unstable": {
    "version": [
-    20230725,
-    1528
+    20230819,
+    2343
    ],
-   "commit": "cee9dfd7d12b86178bcbf1d48679f298f94113b3",
-   "sha256": "1dxzsdmwqlkgk1q3l803mpy50amda2kqfsgfjv9lc31cx6h36jma"
+   "commit": "505ddcd2f01b563187da5f901da1fc9825e797b3",
+   "sha256": "0q0c5wkbd4nlri5xq39qqh5spl2nnai3a52ilr57cm76ikkmf0xd"
   },
   "stable": {
    "version": [
     2,
     3,
-    1
+    2
    ],
-   "commit": "cee9dfd7d12b86178bcbf1d48679f298f94113b3",
-   "sha256": "1dxzsdmwqlkgk1q3l803mpy50amda2kqfsgfjv9lc31cx6h36jma"
+   "commit": "505ddcd2f01b563187da5f901da1fc9825e797b3",
+   "sha256": "0q0c5wkbd4nlri5xq39qqh5spl2nnai3a52ilr57cm76ikkmf0xd"
   }
  },
  {
@@ -111063,14 +111560,26 @@
   "repo": "magnars/string-edit.el",
   "unstable": {
    "version": [
-    20220913,
-    712
+    20230118,
+    1933
    ],
    "deps": [
     "dash"
    ],
-   "commit": "e285ada415b975a9eb70a7e065123923d9bf8798",
-   "sha256": "1ad7vc0ba09mnahhjr29gg8agjvdzminxsdblwldld726y4prr6f"
+   "commit": "87936d816ae24184dd83688136531b6b6f1943fe",
+   "sha256": "0ggn7l3bisjx1ab4jrhija3z3bh6zbafhzjl5cq92n7i2plz8qdm"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    0
+   ],
+   "deps": [
+    "dash"
+   ],
+   "commit": "87936d816ae24184dd83688136531b6b6f1943fe",
+   "sha256": "0ggn7l3bisjx1ab4jrhija3z3bh6zbafhzjl5cq92n7i2plz8qdm"
   }
  },
  {
@@ -111755,14 +112264,14 @@
   "repo": "rougier/svg-tag-mode",
   "unstable": {
    "version": [
-    20230803,
-    504
+    20230824,
+    943
    ],
    "deps": [
     "svg-lib"
    ],
-   "commit": "0e0ea48799d8911ed6c1ef60565a20fd5cf3dae4",
-   "sha256": "1imsj3hwjx6rlcf9a66r4n1jzgxckhaq7y03mf5lii7kdrgrj26i"
+   "commit": "c914980f09a9c7e2ba4faf64874ef17505bdc861",
+   "sha256": "06jvq2ry71zk63kcncibs8ajzq32p9jn9rw29wdgyqgkww43b5rd"
   }
  },
  {
@@ -111877,14 +112386,11 @@
   "repo": "thblt/sway.el",
   "unstable": {
    "version": [
-    20230731,
-    1819
-   ],
-   "deps": [
-    "dash"
+    20230812,
+    1306
    ],
-   "commit": "be38a30e41ea1d1ac670679c7e890cff6204f581",
-   "sha256": "05gav2vqymfybr613k1c42brk2n7sqnvfzfd1a3cs8hjsx07wr2c"
+   "commit": "fc1c09fe30cf33e8755c3b6c9749783923f2cb9b",
+   "sha256": "16clh6zd4k3575817gmzjfn13s14sf4prk8r6pyaz01jpjir1s3n"
   },
   "stable": {
    "version": [
@@ -112022,14 +112528,14 @@
   "repo": "swift-emacs/swift-mode",
   "unstable": {
    "version": [
-    20230724,
-    1335
+    20230819,
+    333
    ],
    "deps": [
     "seq"
    ],
-   "commit": "d900694d0194df4c8b0993d383e3b6bb0f71ef31",
-   "sha256": "0y372d97jgw2f3i44iyih8xxsaw935s4sfjydfmcdh2dsf8ljhc7"
+   "commit": "609471e9e242261de1d80231c58a469df7530be3",
+   "sha256": "0k2q70kjws6rlzwcc6bmi4nz1qxpizgj29gzzr3lxq1a9j8cjphi"
   },
   "stable": {
    "version": [
@@ -112379,6 +112885,21 @@
    "sha256": "0033qxn1zx90lws6a8ibg7xx5xxpiwzr08fj86k5w84nj6nvwras"
   }
  },
+ {
+  "ename": "symbols-outline",
+  "commit": "914b5060fa2b97789ecd0e0a80aac7e7e86d2bee",
+  "sha256": "16qv9pgn099bzzsl58zsywkw5z4q684sqchiaad6x92v5mgdq83s",
+  "fetcher": "github",
+  "repo": "liushihao456/symbols-outline.el",
+  "unstable": {
+   "version": [
+    20230824,
+    857
+   ],
+   "commit": "c5b077d79846bb7507ca5cb11795403a5eda71dd",
+   "sha256": "0zc5wgljhhxzad3mqlk3kg9q5ir95vn5gsqpw5vfflb84drzp7va"
+  }
+ },
  {
   "ename": "symbolword-mode",
   "commit": "be2018e0206c3f39c1b67e83000b030d70a72ceb",
@@ -113438,15 +113959,15 @@
   "repo": "zevlg/telega.el",
   "unstable": {
    "version": [
-    20230806,
-    1040
+    20230823,
+    1026
    ],
    "deps": [
     "rainbow-identifiers",
     "visual-fill-column"
    ],
-   "commit": "c9d51f23bf2d4cf00b3b8686394333ae3ede27b2",
-   "sha256": "0cnjm4awb7y6fjp2i0wxsks2vd8vvnscrym4rc97gmhc3dlpjn9b"
+   "commit": "cfc216ac8f8da5f313c1831c23b83cff2fa9301d",
+   "sha256": "05z3xrli9p3mkysixvsp60qig4dqqdz1sm0dgqf7l0235r0qcp8m"
   },
   "stable": {
    "version": [
@@ -113577,14 +114098,14 @@
   "repo": "minad/tempel",
   "unstable": {
    "version": [
-    20230801,
-    910
+    20230810,
+    2303
    ],
    "deps": [
     "compat"
    ],
-   "commit": "eece42f153487238a6745e0ce2e57a606669bc17",
-   "sha256": "1cc087a58x84jwr14ac8hn7hjhhb1bpp8xbwba553y91ldxbqww1"
+   "commit": "93deb89ac1b1b6d789779432cfae5c76d9939c44",
+   "sha256": "0ks0fnxs9giwp6ly410m5m1v3icgpgs5zj0axi7g37984nnqkq42"
   },
   "stable": {
    "version": [
@@ -113830,58 +114351,70 @@
  },
  {
   "ename": "term-manager",
-  "commit": "0b2f7d8c8fcbb535432f8e70729d69a572e49a1a",
-  "sha256": "0ab388ki7vr1wpz81bvbl2fskq9zz5bicdf5gqfg01qzv5l75iza",
+  "commit": "03596f65dd277c299a8f79d135771a7423eecec6",
+  "sha256": "1z5zch6k85p4yf246hz78vmavcdqrgcbvjkh8h1wq9rshsx5dcap",
   "fetcher": "github",
-  "repo": "IvanMalison/term-manager",
+  "repo": "colonelpanic8/term-manager",
   "unstable": {
    "version": [
-    20230724,
-    8
+    20230727,
+    2308
    ],
    "deps": [
     "dash"
    ],
-   "commit": "c6da6a36d30525cf054f4d78912957c2f1952197",
-   "sha256": "11hbm1c81py4mg1kh05ih5h5wxgqqbvdq5qcc1x9nsp807j0r17f"
+   "commit": "31a3d16ba5a4f9e6f4bc52275eaedf55a96154a8",
+   "sha256": "1c2fxsqfvyh0g77vsjc7qmpfc8d5vnwlxkb1gah57i6sri5c8hj0"
   },
   "stable": {
    "version": [
     0,
-    1,
-    1
+    2,
+    0
    ],
    "deps": [
     "dash"
    ],
-   "commit": "0bca2e7e3b6e906ec67696bc0be952988ca7f733",
-   "sha256": "0ybmszjb2lrgqp3zixpxy0lp2l9axw3mz2d4n2kmajh8ckbr576v"
+   "commit": "31a3d16ba5a4f9e6f4bc52275eaedf55a96154a8",
+   "sha256": "1c2fxsqfvyh0g77vsjc7qmpfc8d5vnwlxkb1gah57i6sri5c8hj0"
   }
  },
  {
   "ename": "term-project",
-  "commit": "20d9871d8f90c8de5431baf6765151e475af55d3",
-  "sha256": "07fax7xzf3imc3gi6kmaxyscykq0vd25p4mz28lzq0g0z2lkvqfg",
+  "commit": "1f364ddac0044d26283e414b4d34b1777517cb2b",
+  "sha256": "04zk3k3qdfndh5ykkwnsh2qznvzazj5fzsx6nxxn373jp8y26rm0",
   "fetcher": "github",
-  "repo": "IvanMalison/term-manager",
+  "repo": "colonelpanic8/term-manager",
   "unstable": {
    "version": [
-    20230724,
-    1651
+    20230727,
+    2308
+   ],
+   "deps": [
+    "term-manager"
+   ],
+   "commit": "31a3d16ba5a4f9e6f4bc52275eaedf55a96154a8",
+   "sha256": "1c2fxsqfvyh0g77vsjc7qmpfc8d5vnwlxkb1gah57i6sri5c8hj0"
+  },
+  "stable": {
+   "version": [
+    0,
+    2,
+    0
    ],
    "deps": [
     "term-manager"
    ],
-   "commit": "f6e55491aedac15b9bf1ef92aaebf35ba9c9dd94",
-   "sha256": "0ra4kjzh64kmv3f4lc31sh5r84ands5rvj3hhpmzr157dm9zsj4c"
+   "commit": "31a3d16ba5a4f9e6f4bc52275eaedf55a96154a8",
+   "sha256": "1c2fxsqfvyh0g77vsjc7qmpfc8d5vnwlxkb1gah57i6sri5c8hj0"
   }
  },
  {
   "ename": "term-projectile",
-  "commit": "5260876280148fae28a459f07932cebb059b560e",
-  "sha256": "1mzyzjxkdfvf1kq9m3c1f6y6xzj1qq53rixawmnzmil5cmznvwag",
+  "commit": "1f364ddac0044d26283e414b4d34b1777517cb2b",
+  "sha256": "0ncl3sciis680sqxl640fjkg7cpsq7cmpf8m0xmzyv48w3lk5wpf",
   "fetcher": "github",
-  "repo": "IvanMalison/term-manager",
+  "repo": "colonelpanic8/term-manager",
   "unstable": {
    "version": [
     20230727,
@@ -113897,15 +114430,15 @@
   "stable": {
    "version": [
     0,
-    1,
-    1
+    2,
+    0
    ],
    "deps": [
     "projectile",
     "term-manager"
    ],
-   "commit": "0bca2e7e3b6e906ec67696bc0be952988ca7f733",
-   "sha256": "0ybmszjb2lrgqp3zixpxy0lp2l9axw3mz2d4n2kmajh8ckbr576v"
+   "commit": "31a3d16ba5a4f9e6f4bc52275eaedf55a96154a8",
+   "sha256": "1c2fxsqfvyh0g77vsjc7qmpfc8d5vnwlxkb1gah57i6sri5c8hj0"
   }
  },
  {
@@ -114376,8 +114909,8 @@
  },
  {
   "ename": "textmate-to-yas",
-  "commit": "487c461bf658d50135428d72fbfbb2573a00eb7d",
-  "sha256": "04agz4a41h0givfdw88qjd3c7pd418qyigsij4la5f37j5rh338l",
+  "commit": "890ec47013f1638d3b12f2d08118bf64c104be2b",
+  "sha256": "0rkv4afc1yxvv7y0wr0g4ad881qcr7dsyiwg8r1025m2rg7501l3",
   "fetcher": "github",
   "repo": "mattfidler/textmate-to-yas.el",
   "unstable": {
@@ -114685,21 +115218,21 @@
   "repo": "facebook/fbthrift",
   "unstable": {
    "version": [
-    20230726,
-    1838
+    20230813,
+    1935
    ],
-   "commit": "c51cb5780198089ea5997e825f7bf72d249ec8ef",
-   "sha256": "0iba83a8hbgvdjvw9jp8daydg1d165m6zkjdmvhrpmnsp3fq6kiz"
+   "commit": "733edc209c7f7247a7ead46084346caa46c18867",
+   "sha256": "1rlqzb15an7x7cpjk1fqp5s5gxqiv4lyyqrm0kgigp8xd0a1w6za"
   },
   "stable": {
    "version": [
     2023,
-    7,
-    31,
+    8,
+    14,
     0
    ],
-   "commit": "c51cb5780198089ea5997e825f7bf72d249ec8ef",
-   "sha256": "0iba83a8hbgvdjvw9jp8daydg1d165m6zkjdmvhrpmnsp3fq6kiz"
+   "commit": "733edc209c7f7247a7ead46084346caa46c18867",
+   "sha256": "1rlqzb15an7x7cpjk1fqp5s5gxqiv4lyyqrm0kgigp8xd0a1w6za"
   }
  },
  {
@@ -114854,10 +115387,10 @@
  },
  {
   "ename": "tile",
-  "commit": "424cfd28378ef328721bb0dc3651808e64c01306",
-  "sha256": "1795048ilpg6y9pn0jj0js5446hwxhwm6qmk50hds0hpcb396vbv",
+  "commit": "bdb191b4cd65bd60a905ec2866471031abec7f23",
+  "sha256": "0adc35i2j1n8dkjv7bdq4i7kcl0bc0r894aq7d7abis7xdlw0wbq",
   "fetcher": "github",
-  "repo": "IvanMalison/tile",
+  "repo": "colonelpanic8/tile",
   "unstable": {
    "version": [
     20161225,
@@ -115317,11 +115850,11 @@
   "repo": "vifon/tmsu.el",
   "unstable": {
    "version": [
-    20230430,
-    1243
+    20230807,
+    2218
    ],
-   "commit": "c92497b9b5282864cde2a9e0f507fd8b78e0400e",
-   "sha256": "05vnjm7l6ajlrcjb0gz1iyvpgwra6cvsymlshd4k3bjks151xj27"
+   "commit": "8207b4140fd1b3eff2ec4b9818e67148139cb72f",
+   "sha256": "02ipyb19s961k05kmbika302rfipzcgpvm0g1q3pxn7arxs9s3kl"
   }
  },
  {
@@ -115503,11 +116036,11 @@
   "repo": "topikettunen/tok-theme",
   "unstable": {
    "version": [
-    20230730,
-    1922
+    20230816,
+    1246
    ],
-   "commit": "b926f4a5891be2428489601b0de7e475dd1b697d",
-   "sha256": "0cyy5jnm767c5vavsjhds4ar2zfs8h8gvf3kkjmg4ip64qlmygw2"
+   "commit": "dba88cf798b1483e3459de170fe8bbfd4fe57095",
+   "sha256": "0h9d2pgl8j01wcxznzd9nz8k9xllxli7id06xrzhnpsg0ps6dm7l"
   }
  },
  {
@@ -116017,26 +116550,26 @@
   "repo": "magit/transient",
   "unstable": {
    "version": [
-    20230723,
-    1411
+    20230825,
+    2019
    ],
    "deps": [
     "compat"
    ],
-   "commit": "323d6b6c84e6ae55e578efa1efb6bb4d42a69cac",
-   "sha256": "1l5pjq3iq6hmlc2zc30zhcvdf5l07778fvkg4b6qw8q0rl3a6mi5"
+   "commit": "8cf1238181d57504e68f42fa0d4ef66784b197a9",
+   "sha256": "03qs1bj7dxgdppzcnhzmldpdam1h8kzd0ps2bk82slypm7d63nay"
   },
   "stable": {
    "version": [
     0,
     4,
-    1
+    3
    ],
    "deps": [
     "compat"
    ],
-   "commit": "a1575e58331b1ff85ac97667df0130ae822ccf5f",
-   "sha256": "1aq4bb83pdkbkbqh6ba0r7sadaq45qqg2q5jlqyvsn8akcsq65iq"
+   "commit": "8cf1238181d57504e68f42fa0d4ef66784b197a9",
+   "sha256": "03qs1bj7dxgdppzcnhzmldpdam1h8kzd0ps2bk82slypm7d63nay"
   }
  },
  {
@@ -116252,20 +116785,20 @@
   "repo": "shingo256/trashed",
   "unstable": {
    "version": [
-    20220106,
-    1358
+    20230811,
+    157
    ],
-   "commit": "ddf5830730544435a068f2dc9ac75a81ea69df1d",
-   "sha256": "08v7g2zgrad0r0n4pla8j3i2aql46byq82jr712cvxhydd5gnzf9"
+   "commit": "52a52a363ce53855790e7a59aed6976eec18c9ea",
+   "sha256": "091c9b4glx7d5svwgr3jvqv1d8lw10mw4hvv4mq7kx1j54zmbnbf"
   },
   "stable": {
    "version": [
     2,
     1,
-    3
+    4
    ],
-   "commit": "ddf5830730544435a068f2dc9ac75a81ea69df1d",
-   "sha256": "08v7g2zgrad0r0n4pla8j3i2aql46byq82jr712cvxhydd5gnzf9"
+   "commit": "52a52a363ce53855790e7a59aed6976eec18c9ea",
+   "sha256": "091c9b4glx7d5svwgr3jvqv1d8lw10mw4hvv4mq7kx1j54zmbnbf"
   }
  },
  {
@@ -116491,26 +117024,26 @@
   "repo": "emacs-tree-sitter/tree-sitter-langs",
   "unstable": {
    "version": [
-    20230705,
-    525
+    20230824,
+    954
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "944a734b7c3a5922a7e9a2009a9165e2dc195b18",
-   "sha256": "1sn9rdmj4pndswqq19f0y9g5s2i8kbwvkg2azx0kmf9y269j6z2a"
+   "commit": "974e9034d6432f76efe634ea552b6ec0be6c0c2f",
+   "sha256": "1ya6mscwfil1gqg6wnzfzrw2fsvycnvcr9ldwiz1fzsxi03g5b4s"
   },
   "stable": {
    "version": [
     0,
     12,
-    22
+    26
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "944a734b7c3a5922a7e9a2009a9165e2dc195b18",
-   "sha256": "1sn9rdmj4pndswqq19f0y9g5s2i8kbwvkg2azx0kmf9y269j6z2a"
+   "commit": "974e9034d6432f76efe634ea552b6ec0be6c0c2f",
+   "sha256": "1ya6mscwfil1gqg6wnzfzrw2fsvycnvcr9ldwiz1fzsxi03g5b4s"
   }
  },
  {
@@ -116557,8 +117090,8 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20230719,
-    2015
+    20230822,
+    2039
    ],
    "deps": [
     "ace-window",
@@ -116570,8 +117103,8 @@
     "pfuture",
     "s"
    ],
-   "commit": "aa0944a29eee48302fd76b6c3a59c5aece114fa6",
-   "sha256": "09finy1y3jc72f5ar891bi2xsynd31g7pl8f27m2zbpc7r4la8mi"
+   "commit": "147594c4b84952a9897261420fea97b725bb6bac",
+   "sha256": "0kal2x7dzsx9cnwlwr84r61f9fxzx38fi0gn27j377dyyksr0wzz"
   },
   "stable": {
    "version": [
@@ -116631,15 +117164,15 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20230510,
-    1644
+    20230822,
+    2039
    ],
    "deps": [
     "evil",
     "treemacs"
    ],
-   "commit": "12193dfa41d73f26386eacaeafd9ffaeee6491bd",
-   "sha256": "1s9y9y5xjbqr7yk3qvrc664mqwmzwshlhbvjkvlma33zzaa655lq"
+   "commit": "76a20a456cbbf45a317e1e5f6f5b970f938a3bfe",
+   "sha256": "0qg0pp8qbvcpaspwl17biad5zmzc8418fcwlv7fzrxz6bc72hqfh"
   },
   "stable": {
    "version": [
@@ -117643,14 +118176,14 @@
   "repo": "Ziqi-Yang/typst-mode.el",
   "unstable": {
    "version": [
-    20230610,
-    1237
+    20230819,
+    928
    ],
    "deps": [
     "polymode"
    ],
-   "commit": "846317529628ef5881e39a47080cb91e971b43b8",
-   "sha256": "0izh7h3fgaiq9ff7g3rylhhaq3wzqzsfb1srq1m6yhqcnm31ksbb"
+   "commit": "bbc08e88b5454849debb1c4022af56ff3a7f916e",
+   "sha256": "1ss8wb9jg6l81jrm151d2yybcfbjxq97yhgcwk7dc1pypajldfzc"
   }
  },
  {
@@ -117993,11 +118526,11 @@
   "repo": "ideasman42/emacs-undo-fu",
   "unstable": {
    "version": [
-    20230109,
-    2256
+    20230808,
+    1340
    ],
-   "commit": "d59bba01de48a808a42d6e29e011ef641cdb6a77",
-   "sha256": "0bnwhcybvcb60wh3q71fy2jsprzy00g2ipcksnjdpqcwaqvjwdl8"
+   "commit": "0e74116fd5c7797811a91ba4eadef50d67523eb6",
+   "sha256": "0m5kj393jvg7r7mxjkg1riahxk20fc323agwdb86026z2cv2xl2x"
   }
  },
  {
@@ -118681,6 +119214,29 @@
    "sha256": "0xwr0v4f64d7hi5ldig4r5yjn8h3f8by49g5820187lsp7ng2nw4"
   }
  },
+ {
+  "ename": "ursa-ts-mode",
+  "commit": "5f0db5a7ba14fff9dbfa584374728df341beebac",
+  "sha256": "1q8vwzcsvkbwxd80svi89qw44fkp1fgsw1q81bisl3f0kbbnv7f7",
+  "fetcher": "github",
+  "repo": "ursalang/ursa-ts-mode",
+  "unstable": {
+   "version": [
+    20230814,
+    1337
+   ],
+   "commit": "a1141c424e607850b12059d95f7f9eebeb409b89",
+   "sha256": "035rqzw5jazn9nbzqw2vwd27pwk575axkmy1s7g023z15ldy9b44"
+  },
+  "stable": {
+   "version": [
+    1,
+    2
+   ],
+   "commit": "a1141c424e607850b12059d95f7f9eebeb409b89",
+   "sha256": "035rqzw5jazn9nbzqw2vwd27pwk575axkmy1s7g023z15ldy9b44"
+  }
+ },
  {
   "ename": "urscript-mode",
   "commit": "b4ae680b51a85749ed254215bbd4a35909961049",
@@ -119744,11 +120300,11 @@
   "repo": "federicotdn/verb",
   "unstable": {
    "version": [
-    20230711,
-    1636
+    20230825,
+    2151
    ],
-   "commit": "db122b8847b1c1896f3cf9512fd0ec9f79927715",
-   "sha256": "0srlbbih7flmbipmp1w21pc7440pca918n4n6ja1rwigsh3zz5cl"
+   "commit": "e1e551f6340d58e7782f2c1df7b397229a1c4fe3",
+   "sha256": "0d22h72mnngi55v1ksa22gwxbyw8flwi6x8wx1c5hfvl59ww8nsl"
   },
   "stable": {
    "version": [
@@ -119805,8 +120361,8 @@
   "repo": "gmlarumbe/verilog-ext",
   "unstable": {
    "version": [
-    20230627,
-    1748
+    20230824,
+    1614
    ],
    "deps": [
     "ag",
@@ -119820,15 +120376,16 @@
     "outshine",
     "ripgrep",
     "verilog-mode",
+    "verilog-ts-mode",
     "yasnippet"
    ],
-   "commit": "308c95d187e236972cad405d5251462c6a825809",
-   "sha256": "05pxf8bw6vs87rx891ndaajhysqmvvl55x27222h64h2cg9xhg0x"
+   "commit": "0be4886cf24ef372601fb2aaf2569a89adc85875",
+   "sha256": "1lxsmwrbnpv8l87iawqbj7nkm5vda2dsjmnrpb5zydrjszh4kv8a"
   },
   "stable": {
    "version": [
     0,
-    1,
+    2,
     0
    ],
    "deps": [
@@ -119845,8 +120402,35 @@
     "verilog-mode",
     "yasnippet"
    ],
-   "commit": "dfb4bc4265e7b06cddd4ecdc8b4a7fb9d5da135a",
-   "sha256": "088c0gag4l4iha6gdsap42g2kw219s00lsnkicbky0km3sxmm1ac"
+   "commit": "9a5abc9b1886c51cf3b3190bb77bd47be05749d8",
+   "sha256": "1ck5mfvb01cl8gf12wwxqh9x333c9ck3vc2fb7q02r3yam822mq9"
+  }
+ },
+ {
+  "ename": "verilog-ts-mode",
+  "commit": "1db97a1b9af5074ea9adf60fe1b922ab9aebb937",
+  "sha256": "099j1yyvx1fzyv8q04rqxfgpgabydyaaagkgj3md29pgp9a4gn7q",
+  "fetcher": "github",
+  "repo": "gmlarumbe/verilog-ext",
+  "unstable": {
+   "version": [
+    20230824,
+    1615
+   ],
+   "commit": "268121ce614f79cb228e69add59e6e653759c0e1",
+   "sha256": "1g6kz38qji6hggqgh6rjyr3nakqk4132p2rp2g193znqkb97ralg"
+  },
+  "stable": {
+   "version": [
+    0,
+    2,
+    0
+   ],
+   "deps": [
+    "async"
+   ],
+   "commit": "9a5abc9b1886c51cf3b3190bb77bd47be05749d8",
+   "sha256": "1ck5mfvb01cl8gf12wwxqh9x333c9ck3vc2fb7q02r3yam822mq9"
   }
  },
  {
@@ -120010,37 +120594,42 @@
   "repo": "gmlarumbe/vhdl-ext",
   "unstable": {
    "version": [
-    20230618,
-    1337
+    20230824,
+    1557
    ],
    "deps": [
     "ag",
+    "async",
     "company",
     "eglot",
     "flycheck",
     "hydra",
     "lsp-mode",
+    "outshine",
     "ripgrep"
    ],
-   "commit": "4e2702723111f4a8cfc300ce502e6a177929f117",
-   "sha256": "1vrvfzgnd72914gq2k4qcvx7vk2vqsn5ywm3i10vvq8in6fvrp4p"
+   "commit": "04ba439b6c429bf16d6cc86ea96eff44c8468dc4",
+   "sha256": "1caf4v8m0117bhffgdm88cbqhmfh8qf526hbh001qdl2zag6flw8"
   },
   "stable": {
    "version": [
     0,
-    1,
+    2,
     0
    ],
    "deps": [
     "ag",
+    "async",
+    "company",
     "eglot",
     "flycheck",
     "hydra",
     "lsp-mode",
+    "outshine",
     "ripgrep"
    ],
-   "commit": "7785be558c5128ec05bc4ebb6e81f27841aba237",
-   "sha256": "14s8ksrsjyqw8dqf3mcparn3lgsazswxcs4w23n0pyls4x9bxlfb"
+   "commit": "b571cce006ccaaa48949f1750c64bde4a187c0d8",
+   "sha256": "0y7xgd7zfn5j56034fh0gvpy0sxmm143z232yy5l33fxkgg70kzp"
   }
  },
  {
@@ -120864,14 +121453,14 @@
   "repo": "embed-me/vunit-mode",
   "unstable": {
    "version": [
-    20220316,
-    1812
+    20230813,
+    815
    ],
    "deps": [
     "hydra"
    ],
-   "commit": "5643460a7011d6bc13c2d4762f329d19f6c7d46b",
-   "sha256": "1zzlfscnzvck658ylsmqwk30jdf9qnrnmhvghd3xinlhglnmwrp7"
+   "commit": "24c43fbc1daddadeecea64276dbd9c6ba769e850",
+   "sha256": "11ki2fpgms8ipj3yhfkwwl3r1khdmlb28k6z0jl5lmdwj4q3ldjq"
   }
  },
  {
@@ -120937,17 +121526,17 @@
  },
  {
   "ename": "w3m",
-  "commit": "85c53c48caab0845101c487e4fee7e2cda15f706",
-  "sha256": "1fnib1y79g50jz9wll63j0xf2awgkrlk6hwx0w6nzg0xsbfbkdvk",
+  "commit": "890ec47013f1638d3b12f2d08118bf64c104be2b",
+  "sha256": "1157pn0syhhpkjkxyz05lcw49pac0xql04rsp91yxx1ykw0fck2l",
   "fetcher": "github",
   "repo": "emacs-w3m/emacs-w3m",
   "unstable": {
    "version": [
-    20230801,
-    18
+    20230818,
+    722
    ],
-   "commit": "1388eadc914bed79b0e06a6565388c5e8aff8014",
-   "sha256": "09l3mllq7p56r3srlfiyry4qgvpl5vijc63ccqpigdlzy758p8r1"
+   "commit": "e19e72815a3256d6de5347d8878ea6a00f01bc0b",
+   "sha256": "0kphl08wysq2q19c592h5c99sr2fpqasl512krv194vvvrfp6gcl"
   }
  },
  {
@@ -121734,14 +122323,14 @@
   "repo": "ahyatt/emacs-websocket",
   "unstable": {
    "version": [
-    20230730,
-    517
+    20230809,
+    305
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "a39ea953f27f6ae105ac5b1343852ddf13438048",
-   "sha256": "03g472k7nv0w10ap1z0vvjiwwfmxzkl8nfh6jpcsbvr2c0n8bb7h"
+   "commit": "40c208eaab99999d7c1e4bea883648da24c03be3",
+   "sha256": "0bq0y63rriwsw6v8mn72773iqic2q52vx1j7mfa8br27sm6y1pd4"
   },
   "stable": {
    "version": [
@@ -121873,11 +122462,11 @@
   "repo": "thierryvolpiatto/wfnames",
   "unstable": {
    "version": [
-    20230805,
-    1952
+    20230819,
+    1122
    ],
-   "commit": "7b50001525b477a66e74bb1f749195d59f800872",
-   "sha256": "08sv0vy0niknwwgz95fdf1k5cd4mr0cmf9j752w54imjh047mj8b"
+   "commit": "ea336972227a5ffe29fed0aaa1ccaadf90743db3",
+   "sha256": "15np6d09081a84y3ildgadmkqjpmbwmd7rrgaa2lxvcj8r1gb2pn"
   }
  },
  {
@@ -122462,19 +123051,19 @@
   "repo": "habamax/wildcharm-theme",
   "unstable": {
    "version": [
-    20230805,
-    1207
+    20230825,
+    610
    ],
-   "commit": "eb518d68956494396bfad5effb6b0b5ff24a4a70",
-   "sha256": "0n6cyi46cqnm6azqc2744sscf1cxhpa1qrxi6n1xq3lvmpnrgnkh"
+   "commit": "5a8f420493b68c7bc460bc1fdc41b26c3ad1a738",
+   "sha256": "0wdajxfgzbin0njgfbjhawgl3gfb0rlm90v62zxr1xsb59rl9wv1"
   },
   "stable": {
    "version": [
     0,
-    4
+    6
    ],
-   "commit": "00dee3a5e9d0db15bfa386a6e9ff74a62252adce",
-   "sha256": "0xrng2q9pc7ayrifsjcddjfh9vzzvgll6rm57as4hxgvj3qm52z0"
+   "commit": "297c72eef2b4ec48abc8cb99640c101e4e164c94",
+   "sha256": "08s4a7msg8vaf7mrarbxl8wdrjzx7aj7mzb3zgq810w0l5snl4mh"
   }
  },
  {
@@ -122485,19 +123074,19 @@
   "repo": "habamax/wildcharm-theme",
   "unstable": {
    "version": [
-    20230805,
-    1207
+    20230825,
+    610
    ],
-   "commit": "eb518d68956494396bfad5effb6b0b5ff24a4a70",
-   "sha256": "0n6cyi46cqnm6azqc2744sscf1cxhpa1qrxi6n1xq3lvmpnrgnkh"
+   "commit": "5a8f420493b68c7bc460bc1fdc41b26c3ad1a738",
+   "sha256": "0wdajxfgzbin0njgfbjhawgl3gfb0rlm90v62zxr1xsb59rl9wv1"
   },
   "stable": {
    "version": [
     0,
-    4
+    6
    ],
-   "commit": "00dee3a5e9d0db15bfa386a6e9ff74a62252adce",
-   "sha256": "0xrng2q9pc7ayrifsjcddjfh9vzzvgll6rm57as4hxgvj3qm52z0"
+   "commit": "297c72eef2b4ec48abc8cb99640c101e4e164c94",
+   "sha256": "08s4a7msg8vaf7mrarbxl8wdrjzx7aj7mzb3zgq810w0l5snl4mh"
   }
  },
  {
@@ -122918,26 +123507,26 @@
   "repo": "magit/with-editor",
   "unstable": {
    "version": [
-    20230711,
-    1217
+    20230825,
+    2028
    ],
    "deps": [
     "compat"
    ],
-   "commit": "a4853781835346aabf083d2d9cb87f656d01ccac",
-   "sha256": "19cw4swz2v9wyy54fffnh8vdyb8irzqmd3wzgzfbk3kiksapk7ns"
+   "commit": "2dc557b668203e718502e28573c45659cc8c0a78",
+   "sha256": "1g7m2vsg5asn9jqbgkymip46mkg2cm8bf38jzizzmrizirxnngq4"
   },
   "stable": {
    "version": [
     3,
     3,
-    0
+    1
    ],
    "deps": [
     "compat"
    ],
-   "commit": "bce8d1bf3faf5237332aada3bb0920bbbc037fe7",
-   "sha256": "1p0mrx4cixjpw34x8m8f8wna5f9rh8h3s4kpsycyvzmpmz3jicr9"
+   "commit": "2dc557b668203e718502e28573c45659cc8c0a78",
+   "sha256": "1g7m2vsg5asn9jqbgkymip46mkg2cm8bf38jzizzmrizirxnngq4"
   }
  },
  {
@@ -123175,11 +123764,11 @@
   "repo": "progfolio/wordel",
   "unstable": {
    "version": [
-    20230528,
-    1902
+    20230818,
+    1324
    ],
-   "commit": "dd87d7c1b66eaceb6ebedbbff6ab6d8523004de2",
-   "sha256": "1k4r7i6zachkifimhwimcwbrax0d4mxvr2n5kadxr4m11cjgrl90"
+   "commit": "70171a21cbe53e407b86440bf7ee93d39cb5ebde",
+   "sha256": "1irmabp8zdlp08mvf2xlamf8kg4qbvydm1h4a6ca0b8v53jpd95f"
   }
  },
  {
@@ -123689,11 +124278,14 @@
   "repo": "jobbflykt/x509-mode",
   "unstable": {
    "version": [
-    20230430,
-    1518
+    20230818,
+    634
+   ],
+   "deps": [
+    "compat"
    ],
-   "commit": "3830cbfdadab4cd68e6f0b6a3a7a4931be8328ea",
-   "sha256": "0ff6kpnh9bzhxx15p18fijjjsqv0mcqwsd5pidyx8v2yzq699k7x"
+   "commit": "fa9245fade7762c5550bac5608125dc64c93769e",
+   "sha256": "0395bngy92znr2vk4ki8fpi3fn6klwdlz1xx0w39agsp26vkqcp7"
   }
  },
  {
@@ -124030,19 +124622,19 @@
   "repo": "ndw/xmlunicode",
   "unstable": {
    "version": [
-    20210829,
-    1631
+    20230820,
+    814
    ],
-   "commit": "6e91a39114ae6ec98b26c9670db916a02c721b1f",
-   "sha256": "07qkp4igbsdxffcm1hlprf0jgvq1mc714q85pbpby5kfir9f2lbd"
+   "commit": "5f1c3e48b90588eb56cec67d3efc869a4e95b03a",
+   "sha256": "1clvq3hqipryk7x15z1k76wxs48fms6i5z196hq2ik1a3ka8027y"
   },
   "stable": {
    "version": [
     1,
-    25
+    26
    ],
-   "commit": "6e91a39114ae6ec98b26c9670db916a02c721b1f",
-   "sha256": "07qkp4igbsdxffcm1hlprf0jgvq1mc714q85pbpby5kfir9f2lbd"
+   "commit": "5f1c3e48b90588eb56cec67d3efc869a4e95b03a",
+   "sha256": "1clvq3hqipryk7x15z1k76wxs48fms6i5z196hq2ik1a3ka8027y"
   }
  },
  {
@@ -124811,6 +125403,24 @@
    "sha256": "0via9dzw8m5lzymg1h78xkwjssh39zr3g6ccyamlf1rjzjsyxknv"
   }
  },
+ {
+  "ename": "yasnippet-capf",
+  "commit": "ac25b9a1dfaaff1c683902670eb533bbe18e7db8",
+  "sha256": "03dilvxsp5qzi2jwzfc09mfxd90206gk2fz8mqklb2q4p4d8lxnq",
+  "fetcher": "github",
+  "repo": "elken/yasnippet-capf",
+  "unstable": {
+   "version": [
+    20230813,
+    1906
+   ],
+   "deps": [
+    "yasnippet"
+   ],
+   "commit": "40654214db7a44db3a99321447632b43a10fae57",
+   "sha256": "1kywl7jblrmixr0vwycpil5hyk4p5qlc3gxg9w25xga4jj91r663"
+  }
+ },
  {
   "ename": "yasnippet-lean",
   "commit": "e1cdcf88a7ff90570d8b09901de8b8b8a153c52e",
@@ -124837,14 +125447,14 @@
   "repo": "AndreaCrotti/yasnippet-snippets",
   "unstable": {
    "version": [
-    20230622,
-    1323
+    20230815,
+    820
    ],
    "deps": [
     "yasnippet"
    ],
-   "commit": "bec49fa129ae8c0104ba150f9b8352a39c54dbd6",
-   "sha256": "14pwcs4qc3xfsxbjbi0518hnzp531i4m2h4ia75v9kibjfrk48x0"
+   "commit": "063f54cea33f59defe9123549bf55ca342457a1c",
+   "sha256": "0xnfy6ppnraxgj1kpq7kwyiyznih12xz0xvim6wz7bx9sjw31lch"
   },
   "stable": {
    "version": [
@@ -125024,20 +125634,20 @@
   "repo": "thanosapollo/yeetube.el",
   "unstable": {
    "version": [
-    20230804,
-    1322
+    20230825,
+    2152
    ],
-   "commit": "2364a3e120b461fc6f5fbbf91cd0ab1ae805be15",
-   "sha256": "0vfap6sri6qnswrjsp6qvmrp98bvrfh58gwdqbjiakq1fzvcrm03"
+   "commit": "11c85c1daf0684ff074fd1decdf5eda3b7caf309",
+   "sha256": "1h2r8hp8i30x39585ngfbf4w2jvhznqj1a8q89pqhb9x16x42pz2"
   },
   "stable": {
    "version": [
-    1,
-    4,
-    2
+    2,
+    0,
+    0
    ],
-   "commit": "2364a3e120b461fc6f5fbbf91cd0ab1ae805be15",
-   "sha256": "0vfap6sri6qnswrjsp6qvmrp98bvrfh58gwdqbjiakq1fzvcrm03"
+   "commit": "eef53f8d1f382554654815ad089e1a38a4854959",
+   "sha256": "0a41r1gfs8zxizgpazwvighjwvv4xmf9p9x0cfglkahyqk89hn47"
   }
  },
  {
@@ -125833,14 +126443,14 @@
   "repo": "ziglang/zig-mode",
   "unstable": {
    "version": [
-    20230722,
-    2023
+    20230815,
+    2033
    ],
    "deps": [
     "reformatter"
    ],
-   "commit": "0ced3ffb6d76c906c62d7f8f97272aa577fb0c3a",
-   "sha256": "0sqh4a1yzvqfjs72blcshaqlqs2qxmk1yx25h9xl3iqaajns883z"
+   "commit": "079149a19fc869343130e69d7b944afd3a1813cc",
+   "sha256": "1r8mysp3q4zj9mm1hxj00vnycasi0hlmdgqqjl540jcyn86jqw9a"
   }
  },
  {
@@ -125891,19 +126501,19 @@
   "repo": "localauthor/zk",
   "unstable": {
    "version": [
-    20230712,
-    1103
+    20230821,
+    2127
    ],
-   "commit": "5be59ca972f3f624d444b7b7d7ca75a06bcd2ce5",
-   "sha256": "0hijdi10l44ky8j66qz6bxmg1vnfhikkd65iqfb3ycg1kwzd4r9p"
+   "commit": "05b253b60d86799e839239316b660efe69e0268f",
+   "sha256": "03b7ql8894l4i6s7rp15xfwfrbn23nlbskd6dz7wva2qs967nb4d"
   },
   "stable": {
    "version": [
     0,
-    4
+    6
    ],
-   "commit": "9a3ed5e743c38725e7d9a7e4eaecfe624654c68d",
-   "sha256": "1az7n1f0203kk7x50ljjz3dcirkbk0zxzc54b3xxv64sd806vfw6"
+   "commit": "5be59ca972f3f624d444b7b7d7ca75a06bcd2ce5",
+   "sha256": "0hijdi10l44ky8j66qz6bxmg1vnfhikkd65iqfb3ycg1kwzd4r9p"
   }
  },
  {
@@ -125914,15 +126524,27 @@
   "repo": "localauthor/zk",
   "unstable": {
    "version": [
-    20230609,
-    742
+    20230712,
+    1103
    ],
    "deps": [
     "zk",
     "zk-index"
    ],
-   "commit": "6ba90de2b33a8717fb1e263fe6df7b3831d3bd8e",
-   "sha256": "1hihanix3jklpcfxyfl2hs58q4z2hqsgavk7bf3zq0x4g3sd9k8m"
+   "commit": "5be59ca972f3f624d444b7b7d7ca75a06bcd2ce5",
+   "sha256": "0hijdi10l44ky8j66qz6bxmg1vnfhikkd65iqfb3ycg1kwzd4r9p"
+  },
+  "stable": {
+   "version": [
+    0,
+    6
+   ],
+   "deps": [
+    "zk",
+    "zk-index"
+   ],
+   "commit": "5be59ca972f3f624d444b7b7d7ca75a06bcd2ce5",
+   "sha256": "0hijdi10l44ky8j66qz6bxmg1vnfhikkd65iqfb3ycg1kwzd4r9p"
   }
  },
  {
@@ -125933,25 +126555,25 @@
   "repo": "localauthor/zk",
   "unstable": {
    "version": [
-    20230709,
-    1112
+    20230712,
+    1103
    ],
    "deps": [
     "zk"
    ],
-   "commit": "91f1d4a3ad29e06d97d9a5fa3a4d1e6705ca828c",
-   "sha256": "15q51bcprv3pgy0sapkvf90as0my8jck720nz1hm3lqa1ibb1xz0"
+   "commit": "5be59ca972f3f624d444b7b7d7ca75a06bcd2ce5",
+   "sha256": "0hijdi10l44ky8j66qz6bxmg1vnfhikkd65iqfb3ycg1kwzd4r9p"
   },
   "stable": {
    "version": [
     0,
-    4
+    6
    ],
    "deps": [
     "zk"
    ],
-   "commit": "9a3ed5e743c38725e7d9a7e4eaecfe624654c68d",
-   "sha256": "1az7n1f0203kk7x50ljjz3dcirkbk0zxzc54b3xxv64sd806vfw6"
+   "commit": "5be59ca972f3f624d444b7b7d7ca75a06bcd2ce5",
+   "sha256": "0hijdi10l44ky8j66qz6bxmg1vnfhikkd65iqfb3ycg1kwzd4r9p"
   }
  },
  {
@@ -126320,6 +126942,21 @@
    "sha256": "0gh04kbg109038xxcrzhjffqrfcxx7vbz0dz2idglcmbqpg7lzjq"
   }
  },
+ {
+  "ename": "zotra",
+  "commit": "fd1f123e65c55ebf7ffe917700b868adff06e101",
+  "sha256": "149fw1xr1d0d492rdb3i9173jxnwjbhkmf6943041pkbsc659jgh",
+  "fetcher": "github",
+  "repo": "mpedramfar/zotra",
+  "unstable": {
+   "version": [
+    20230819,
+    1747
+   ],
+   "commit": "9cd9eb36bbc65efcc38ca38fc96730dbbe882fd8",
+   "sha256": "0n3iw00ip4hrmg8c2j5m7v67ib3fjr19g8ijgnf8m3rrvhjriss2"
+  }
+ },
  {
   "ename": "zotxt",
   "commit": "b633453e77a719f6b6b6564e66c1c1260db38aa6",
