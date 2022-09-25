From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] melpa-packages: updated 2022-09-25 (from overlay)
Date: Sun, 25 Sep 2022 05:34:38 +0000
Message-ID: <192853.patch.6a6e746bbfba@nixpkgs.nixlore.dev>
In-Reply-To: <192853@nixpkgs.nixlore.dev>
References: <192853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192853/commits/6a6e746bbfbaccbf605c89286b539b894f8306a7
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/recipes-archive-melpa.json | 1206 +++++++++--------
 1 file changed, 638 insertions(+), 568 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index 07e07e34affd..2faff33b5d07 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -1840,14 +1840,14 @@
   "repo": "bbatsov/adoc-mode",
   "unstable": {
    "version": [
-    20220917,
-    1446
+    20220919,
+    659
    ],
    "deps": [
     "markup-faces"
    ],
-   "commit": "2c4847d843b882f263fe409022c9684fc5801d8d",
-   "sha256": "08nd1kcv6v5hhylqj9z7l518c92k5kjjnq886ifa63jiqxvpr70q"
+   "commit": "6dc82593f05377a78083ee3f050a159f25a600b1",
+   "sha256": "1x4i3c2dirm32zhlgvvvsaszn2lqqwdb9b8iqhz1ngb1s21qbiih"
   },
   "stable": {
    "version": [
@@ -2071,10 +2071,10 @@
  },
  {
   "ename": "ahk-mode",
-  "commit": "e608f40d00a3b2a80a6997da00e7d04f76d8ef0d",
-  "sha256": "0jx5vhlfw5r6l4125bjjbf7dl1589ac6j419swx26k3p8p58d93r",
+  "commit": "73f07984e41c718dfe90bdb89141dcb1274a5118",
+  "sha256": "1l6ac4f20mcqkclbddm1crbkbnilav3cqa2vcamb2n4mjdg2sqyx",
   "fetcher": "github",
-  "repo": "ralesi/ahk-mode",
+  "repo": "punassuming/ahk-mode",
   "unstable": {
    "version": [
     20200412,
@@ -2197,15 +2197,15 @@
   "repo": "alan-platform/AlanForEmacs",
   "unstable": {
    "version": [
-    20220106,
-    727
+    20220923,
+    1554
    ],
    "deps": [
     "flycheck",
     "s"
    ],
-   "commit": "e96b06115f53ef81097f585f627855d97b35b89f",
-   "sha256": "08b3m6233yzkx7ff0pch4k9lzysk6dkwc9vhn0dhip7s775laa63"
+   "commit": "01466bf6451104e9e996d157f1258fe0e19e049f",
+   "sha256": "1phpj6jbj8jbk90k3vi8y9m1faz3cxs3wkj2n17n5d2pmyjy77nb"
   },
   "stable": {
    "version": [
@@ -2228,26 +2228,20 @@
   "repo": "wlemuel/alarm-clock",
   "unstable": {
    "version": [
-    20220819,
-    1538
-   ],
-   "deps": [
-    "f"
+    20220924,
+    840
    ],
-   "commit": "ec41b150ef5ecdd23e732ff41c14c4d6158bacf9",
-   "sha256": "11afq6lnlqdzbll015fx3031bslwfaz5362qgk2ipgqlk872559h"
+   "commit": "1d8cb396f4e63e9e16d82ab64b1ce599f98f09ce",
+   "sha256": "0hag6bd7lc9230pn81jg55w6qirgm0rdbzib6kyh4hdhcknm4fmh"
   },
   "stable": {
    "version": [
     1,
     0,
-    1
-   ],
-   "deps": [
-    "f"
+    2
    ],
-   "commit": "ec41b150ef5ecdd23e732ff41c14c4d6158bacf9",
-   "sha256": "11afq6lnlqdzbll015fx3031bslwfaz5362qgk2ipgqlk872559h"
+   "commit": "1d8cb396f4e63e9e16d82ab64b1ce599f98f09ce",
+   "sha256": "0hag6bd7lc9230pn81jg55w6qirgm0rdbzib6kyh4hdhcknm4fmh"
   }
  },
  {
@@ -2909,8 +2903,8 @@
   "repo": "pythonic-emacs/anaconda-mode",
   "unstable": {
    "version": [
-    20220717,
-    1956
+    20220922,
+    741
    ],
    "deps": [
     "dash",
@@ -2918,8 +2912,8 @@
     "pythonic",
     "s"
    ],
-   "commit": "160e4e7185881233d96da6722332bd6d038187a9",
-   "sha256": "0rk540wrpgkibrjzjr0dbaw6l0gaiq5szqld2xj9y8q020ixrgr4"
+   "commit": "ca8edbaa7662d97e4a4416ec9a8d743863303911",
+   "sha256": "1vlqrpxsy0xydm29vl39blwp7y82x9cr4mmaj8mji3hgjyfwph9m"
   },
   "stable": {
    "version": [
@@ -3727,11 +3721,11 @@
   "repo": "alexmurray/apparmor-mode",
   "unstable": {
    "version": [
-    20220411,
-    648
+    20220920,
+    1225
    ],
-   "commit": "abc2a6adf563b89daee9f8fa07a71d78957defdb",
-   "sha256": "1gyvz9659r3563hn68644v4lahnsa0ax9np31p7y4p8j6mhsc0y8"
+   "commit": "fdd520249a882eaf7b52dfaba49887149697741b",
+   "sha256": "0v179is71xpz3jn049wqib8dgjncv6pq0i9kx37rkg9djy06z0m8"
   }
  },
  {
@@ -4168,14 +4162,14 @@
   "repo": "zkry/asm-blox",
   "unstable": {
    "version": [
-    20220808,
-    128
+    20220921,
+    28
    ],
    "deps": [
     "yaml"
    ],
-   "commit": "d511ec0e24a081f1aa691c19cd38c8e0a90cb87e",
-   "sha256": "1yydjlc4x86fl1n9g9z4a4w9kqqgpvzfd2n7n4qqk07kwcf7nxmc"
+   "commit": "b9008a3b2df97501d9a5aedcc5666bd292fbc5d6",
+   "sha256": "0vld3d1pbri0xz8c4cyf21z7dfy8g37y05fzhph594xnjmrzf8wx"
   },
   "stable": {
    "version": [
@@ -4278,11 +4272,11 @@
   "repo": "jwiegley/emacs-async",
   "unstable": {
    "version": [
-    20220820,
-    530
+    20220922,
+    1622
    ],
-   "commit": "73f825fd739875e4b8e10d47d497df402bbb61e7",
-   "sha256": "0rha8s43hx1angz37a80d38m9hlwwl900hy8cljfy2a4cx16h67r"
+   "commit": "dbac40131f6644bf80fd27581b62361e743fb4a8",
+   "sha256": "04vx7a7rs8klfadafdik5x917zkz5hjbj9ckks6afq2d73pcj8lm"
   },
   "stable": {
    "version": [
@@ -5189,14 +5183,14 @@
   "repo": "elp-revive/auto-highlight-symbol",
   "unstable": {
    "version": [
-    20220505,
-    505
+    20220919,
+    548
    ],
    "deps": [
     "ht"
    ],
-   "commit": "3d60d2c64278f9f933ee78299f6decde2254af7e",
-   "sha256": "1r5a9a1s0gb1f7dr36bjkf8zch0q7krk0mjikhs4kd2rfga3ba4a"
+   "commit": "e10e4952fd23025f3f46edfde66e3ac2d7bdf069",
+   "sha256": "0yx8yx6vjqknrxrn24pggr4pzvb9k5is1iy2aisc7wrr5bndb8ly"
   },
   "stable": {
    "version": [
@@ -6438,13 +6432,13 @@
    "version": [
     0,
     4,
-    5
+    6
    ],
    "deps": [
     "seq"
    ],
-   "commit": "fae4bc22d075765d9c945c4d53532c9a885829b6",
-   "sha256": "1fya7ah57ni7jwqbs6vmk3b20w20pxrs8k80a5lk6r5nnlc5n46z"
+   "commit": "a3c305577c2e8d53b78f0255161f3568e9d0bb89",
+   "sha256": "0nwzqj3m0nx403kx4qmc7slg9n5x0xyld43rxr95hwv204gwvh6y"
   }
  },
  {
@@ -7654,11 +7648,11 @@
   "repo": "pythonic-emacs/blacken",
   "unstable": {
    "version": [
-    20220529,
-    1541
+    20220922,
+    2045
    ],
-   "commit": "764912ada13c3bf57e770fcd978c81a1ce26666a",
-   "sha256": "1s2wml00wdgzxf8zp3gl0zxgmsfjflf90j04zqnp5jzsp6cmifsq"
+   "commit": "456596e00f8277eafd9a08c62a71df06e8cad2c5",
+   "sha256": "0ii9gib5r18cbjgg1l54m0va1c176hvv07rfn4vzwyfksrbibl4i"
   },
   "stable": {
    "version": [
@@ -8104,8 +8098,8 @@
   "repo": "boogie-org/boogie-friends",
   "unstable": {
    "version": [
-    20220815,
-    1808
+    20220922,
+    1942
    ],
    "deps": [
     "cl-lib",
@@ -8114,8 +8108,8 @@
     "flycheck",
     "yasnippet"
    ],
-   "commit": "986458f66a4f306e4697b71806c9a797940cf92c",
-   "sha256": "0pzrf6by8nkm4gy1vlramanxiwpxa4jhh6hfxdbmipmjwci1vkq9"
+   "commit": "8d1bafab5dffc3c63324b5306503943e67497ddc",
+   "sha256": "1w7j63066c5mv6l1ngahcbif9ws431k9vy53p1fw2jzaa1sd0cv8"
   }
  },
  {
@@ -8188,16 +8182,16 @@
   "repo": "jyp/boon",
   "unstable": {
    "version": [
-    20220910,
-    1333
+    20220918,
+    1946
    ],
    "deps": [
     "dash",
     "expand-region",
     "multiple-cursors"
    ],
-   "commit": "41ad3363c2810cdda5ed08b2d83381843780a15f",
-   "sha256": "08b24wlb6bick0fvzw2s5dq2dgq8mc3w2h0chr4rz61m9cdqaph6"
+   "commit": "ee3d12fa3a811f13806b005bb3b1395e5f41dba9",
+   "sha256": "09ajsnp4hj2a467py832p80cm5mdafj1x47vh2cvm4gh5zqdmnwa"
   },
   "stable": {
    "version": [
@@ -8283,25 +8277,25 @@
   "repo": "davep/boxquote.el",
   "unstable": {
    "version": [
-    20220105,
-    1515
+    20220919,
+    714
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "f09bcfc9b97d0cd64a6da1f6de7ec8251ca33b0a",
-   "sha256": "0yzygsfm8ff1g9l9rlbwvfnxqk5k55djf71mlxrxqasyy63ilgr5"
+   "commit": "fe676396fa7e4372e01bf2c3d9a62e8d53615d46",
+   "sha256": "0d7m9kcwhbgv4pikaa2dzlg9zkmwdhyx2ksn68di6xzbh838892q"
   },
   "stable": {
    "version": [
     2,
-    2
+    3
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "bdc6c84b9274b228dbc383a14abf9694157e869c",
-   "sha256": "0wwjawgylaaifdsszqxcfsyhfzgxbjkzqhzrnxnr9b16wghb7xf7"
+   "commit": "fe676396fa7e4372e01bf2c3d9a62e8d53615d46",
+   "sha256": "0d7m9kcwhbgv4pikaa2dzlg9zkmwdhyx2ksn68di6xzbh838892q"
   }
  },
  {
@@ -10700,27 +10694,27 @@
   "repo": "ema2159/centaur-tabs",
   "unstable": {
    "version": [
-    20220917,
-    1520
+    20220920,
+    510
    ],
    "deps": [
     "cl-lib",
     "powerline"
    ],
-   "commit": "0e8bd654dd505ae8a90adf9d1e554361d4f3c3c6",
-   "sha256": "1r7n1j8nckg34gmcg5s53fdlz39cjyvjisljyfw2742icvbzyr94"
+   "commit": "eac6522bb9c19c525770822d9f14b4d0ff07324c",
+   "sha256": "1z7b3s29xb0n25bfbbm1wrcap9dvig5zi5fcnvlyrl9si9565948"
   },
   "stable": {
    "version": [
     3,
-    1
+    2
    ],
    "deps": [
     "cl-lib",
     "powerline"
    ],
-   "commit": "af50f87d40697a4e5d6097e2042111fc4a930b40",
-   "sha256": "1c3szcv87gjlm2bndasrx9q46x699cxapmhfs2zs08yk6gc1yfji"
+   "commit": "eac6522bb9c19c525770822d9f14b4d0ff07324c",
+   "sha256": "1z7b3s29xb0n25bfbbm1wrcap9dvig5zi5fcnvlyrl9si9565948"
   }
  },
  {
@@ -11341,11 +11335,11 @@
   "repo": "sergiruiztrepat/chemtable",
   "unstable": {
    "version": [
-    20210713,
-    1551
+    20220921,
+    1721
    ],
-   "commit": "05fc1449db497e715b33b8e08359fa17c3148c7b",
-   "sha256": "16sdhias8ws93lhfhbf5hm05gff1r3imphk7gdziy51xfgyml619"
+   "commit": "ba9c3e2ebddf348da462d808fcbce88f37473fd9",
+   "sha256": "0bk6mvdhf9iw10xs8d01s1bgnr9plih6lq7nv6qp0m8pfwxr50pc"
   }
  },
  {
@@ -11717,8 +11711,8 @@
   "repo": "clojure-emacs/cider",
   "unstable": {
    "version": [
-    20220830,
-    500
+    20220919,
+    1610
    ],
    "deps": [
     "clojure-mode",
@@ -11728,8 +11722,8 @@
     "sesman",
     "spinner"
    ],
-   "commit": "20debc82696bdd5ce807618d02665b92a4274492",
-   "sha256": "1ykl1xlvkg0s9mam62wpiwy14k7jwdwa1z31qhxn3ns4z8z91rrj"
+   "commit": "101671c06df301833b3dcf6a5ed83a028efc334f",
+   "sha256": "16y01kwm5zyhczw7lpmxcql6jaka2bcdswbn0xnwkld7m4dnjamd"
   },
   "stable": {
    "version": [
@@ -12122,8 +12116,8 @@
   "repo": "andras-simonyi/citeproc-el",
   "unstable": {
    "version": [
-    20220816,
-    1732
+    20220921,
+    1924
    ],
    "deps": [
     "dash",
@@ -12134,8 +12128,8 @@
     "s",
     "string-inflection"
    ],
-   "commit": "36c4ecdc485a2f264297bb60f82c0afe1a1d64d3",
-   "sha256": "1wcwm6cwmy7zxf9s841q6y3nz11a55ymvbgmp8cd8j24aydn3qpn"
+   "commit": "678db833e0128fe399ad4c99794186b46f33a68a",
+   "sha256": "1sig8rfbx815nnd7mc7lk17fb82ng3gqiahmzwcr9rj0i7a8wk45"
   },
   "stable": {
    "version": [
@@ -16817,15 +16811,15 @@
   "repo": "jgru/consult-org-roam",
   "unstable": {
    "version": [
-    20220917,
-    1431
+    20220921,
+    507
    ],
    "deps": [
     "consult",
     "org-roam"
    ],
-   "commit": "2e2b707d4ae08ac1f2d8b85a5d6db143a32e6dbd",
-   "sha256": "1x90865ng3n7s81px8q5930d35psb2rwpvwk6jwh9wp9kb110kn5"
+   "commit": "3eae47a4667a583e30703c1c5344e26225b5f676",
+   "sha256": "1p78nb940kyrlb3qpd2ll6zbvi1swdajc661ly9aq6kzmrvcia9r"
   }
  },
  {
@@ -16885,14 +16879,14 @@
   "repo": "jao/consult-recoll",
   "unstable": {
    "version": [
-    20220912,
-    1959
+    20220922,
+    1758
    ],
    "deps": [
     "consult"
    ],
-   "commit": "999c50fb3e4e982034c45ceaae5db51b189e1a54",
-   "sha256": "18jgsn1aakzva2p3njkls6xa2lav4l03nghsc3caa6gk91kgp69b"
+   "commit": "308171055786f99d6cdab22a397d31afa3eea2c2",
+   "sha256": "0cz21661z4i2fh86ic5xqws64h9yasvm9lzw5hxxm7r5li0nrkwb"
   },
   "stable": {
    "version": [
@@ -17320,15 +17314,15 @@
   "repo": "abo-abo/swiper",
   "unstable": {
    "version": [
-    20220911,
-    1209
+    20220923,
+    1051
    ],
    "deps": [
     "ivy",
     "swiper"
    ],
-   "commit": "e9c0fb953db9f6a23018a52441f3cd775710472c",
-   "sha256": "1jx31x707vsp0ra5p5f5swmvrmvrzjdgp5n3rjrl626nzif74fyw"
+   "commit": "0ca0c096f1ed6a920f3b398f743525adddb1ad61",
+   "sha256": "0g6xhbsbn8rchj3hg85hy0hms1x451ffq13sjnmh4hi61n9nr48q"
   },
   "stable": {
    "version": [
@@ -18476,11 +18470,11 @@
   "repo": "crystal-lang-tools/emacs-crystal-mode",
   "unstable": {
    "version": [
-    20220104,
-    2146
+    20220918,
+    1616
    ],
-   "commit": "96a8058205b24b513d0b9307db32f05e30f9570b",
-   "sha256": "02i1wwr2h9r5ssdysnvp5lh2i7ghh0fv3flqf57a1s388mk4giia"
+   "commit": "e5b50952fc1d10b715231588cc1655eeef4a2458",
+   "sha256": "1z0zwi4alcw591ma5xx5ygcm7ckzgag0hxbq2i16x18ha83nimpp"
   },
   "stable": {
    "version": [
@@ -18557,8 +18551,8 @@
   "repo": "hlolli/csound-mode",
   "unstable": {
    "version": [
-    20211215,
-    1925
+    20220919,
+    1033
    ],
    "deps": [
     "dash",
@@ -18566,8 +18560,8 @@
     "multi",
     "shut-up"
    ],
-   "commit": "44c49e5a9262ede4b4477bafb13b42b1ba047b9c",
-   "sha256": "0kfhca1n0iv1400jf4ggjbarg7ry8ccd5bs7cf2brjdiqp74cvwb"
+   "commit": "eae7a91c42d28a7a2a88fbd3cc02a0fc7b4a62af",
+   "sha256": "0v6mhdyfyi3v6plyx6k329mnvcdc9pldhibgnxjna3kpb5h2wb03"
   },
   "stable": {
    "version": [
@@ -19509,8 +19503,8 @@
   "repo": "emacs-lsp/dap-mode",
   "unstable": {
    "version": [
-    20220915,
-    1323
+    20220921,
+    941
    ],
    "deps": [
     "bui",
@@ -19523,8 +19517,8 @@
     "posframe",
     "s"
    ],
-   "commit": "5d5043f962de030cadf761613199e0251c602d1e",
-   "sha256": "005k2kf1jz1i4npyyiy592qvd42lw4hyyfn9pl0h72lifn53cyma"
+   "commit": "442aef50dbc3cfb853bee6d919e98d2941973136",
+   "sha256": "1mzfj50zfc99p5pxyy779yzz5r6pvlnr8q217f2rihp676vajv8b"
   },
   "stable": {
    "version": [
@@ -19681,26 +19675,26 @@
   "repo": "emacsfodder/emacs-theme-darktooth",
   "unstable": {
    "version": [
-    20220819,
-    754
+    20220923,
+    347
    ],
    "deps": [
     "autothemer"
    ],
-   "commit": "d6f3876d686b9af5a5eb80bc55ae3d17f8ec42b8",
-   "sha256": "1gkkrnz8q6jdp6f46b3dpfxnj7f63xa0icva2m8gy2jiz2v67h4z"
+   "commit": "c64c1dd0e2364197ca9ac6410392eade27a55909",
+   "sha256": "1bx757mhv2vpjdxc4hna6vfvazddbj8al7p1i47kz64qvgfvnab5"
   },
   "stable": {
    "version": [
     1,
     0,
-    0
+    1
    ],
    "deps": [
     "autothemer"
    ],
-   "commit": "980071d47c8577613e8777d9290919d0a09700dc",
-   "sha256": "0y9mcgsxbsbil9z8ai89pq1l0r30clxpvnyz5q5681kjmkbg7qn5"
+   "commit": "c64c1dd0e2364197ca9ac6410392eade27a55909",
+   "sha256": "1bx757mhv2vpjdxc4hna6vfvazddbj8al7p1i47kz64qvgfvnab5"
   }
  },
  {
@@ -19874,11 +19868,11 @@
   "repo": "emacs-dashboard/emacs-dashboard",
   "unstable": {
    "version": [
-    20220916,
-    306
+    20220922,
+    509
    ],
-   "commit": "5514796ed9cf3ea527d8ddcdeed69d52b6627bf1",
-   "sha256": "0b58g86fk6lvdvwl9zbgzl2jvs41q93pd04vbgzim3xvr2b8xa4m"
+   "commit": "554dc6fac1362dd6b66318c8250eea8bd63aa92f",
+   "sha256": "00jbjryi6m6ah7ylf1w965n4zndm5l54jkfkhjd2y3vxyr706hr8"
   },
   "stable": {
    "version": [
@@ -20911,20 +20905,20 @@
   "repo": "niklaseklund/detached.el",
   "unstable": {
    "version": [
-    20220916,
-    1331
+    20220923,
+    1411
    ],
-   "commit": "21a8cb01bb6714dcab99c49fc6a92c31540358fa",
-   "sha256": "1cgmxz7n3x2hfvz7a3ss47yz4b8f5fjfpkxvf2n49sanrc4gjm1a"
+   "commit": "4d63d7d6aa4668fb7bd141c9701075f2dc7d67a5",
+   "sha256": "064xr2gjl29zx8g6sb7fj2h2v2rpqpzrr6pd4nj4r5pah1hi7xcv"
   },
   "stable": {
    "version": [
     0,
     9,
-    0
+    1
    ],
-   "commit": "21a8cb01bb6714dcab99c49fc6a92c31540358fa",
-   "sha256": "1cgmxz7n3x2hfvz7a3ss47yz4b8f5fjfpkxvf2n49sanrc4gjm1a"
+   "commit": "b7d4375e25a47fd4b2da4835f306262d9766e3e5",
+   "sha256": "0v7g23jmxh2z1v484pzmcavcsxkd5qydfj6075a8abx3kv7n6nj4"
   }
  },
  {
@@ -21197,14 +21191,14 @@
   "repo": "dgutov/diff-hl",
   "unstable": {
    "version": [
-    20220829,
-    15
+    20220919,
+    1045
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "37b00f3bad841e131d69442a89cbebc3041d996b",
-   "sha256": "0s3fcwk6c99n2q25bf0a33lphr9mcrxmvr5wz8qsj86jfbyi1is1"
+   "commit": "5d90cca340cb72a821dd20635e4f5a924dd20ccf",
+   "sha256": "18ik214pgwpf9x30a30a1d0yi5s43nvw6y67gd72c0qmcnqyka6n"
   },
   "stable": {
    "version": [
@@ -22618,14 +22612,14 @@
   "repo": "alexluigit/dirvish",
   "unstable": {
    "version": [
-    20220917,
-    1536
+    20220923,
+    1034
    ],
    "deps": [
     "transient"
    ],
-   "commit": "180c1fad467b5844580ae986e2a90ba3c7a08cc1",
-   "sha256": "1nhsrcn0i35zkk8g4qpwis9ck85zr462g19nlnv8nq44jasih7mk"
+   "commit": "36c8cb289fa57e6eb6b90080548deadeb4fc7838",
+   "sha256": "09ikiijvqvji3rn9vb7cr32d9ap7r1b73rmm3kmlv18120fp29kb"
   },
   "stable": {
    "version": [
@@ -23716,15 +23710,15 @@
   "repo": "seagle0128/doom-modeline",
   "unstable": {
    "version": [
-    20220911,
-    631
+    20220924,
+    1354
    ],
    "deps": [
     "compat",
     "shrink-path"
    ],
-   "commit": "73cccaba36aca706e8d819ce01f74d8d24533167",
-   "sha256": "0ac9178nkhjnlp0z2y02a6b9jz3k1nxi9kivrg7khvp29vflylfg"
+   "commit": "3e022a7a12a1a2e2fad0133b215266d73467ff31",
+   "sha256": "1b68c1bal7z56zg76i1lzmk2kylc75g49kq6i1f9gk5y71w888y1"
   },
   "stable": {
    "version": [
@@ -25211,14 +25205,14 @@
   "repo": "joostkremers/ebib",
   "unstable": {
    "version": [
-    20220910,
-    1240
+    20220920,
+    2227
    ],
    "deps": [
     "parsebib"
    ],
-   "commit": "0cbfb3c2d6bdd785296d498a2a28bba1ea83af71",
-   "sha256": "14l2g03d89ik2mc62r83zi2xq7kfm4ki9n93391hwr5mc9n0ic9j"
+   "commit": "740d1c3bbb7b5a92073be8428f52932412b7eb8c",
+   "sha256": "1ypaj0cg4dc2qnhwcqkv498s1hrwg3w85dqiww146ps67n4296wd"
   },
   "stable": {
    "version": [
@@ -26119,8 +26113,8 @@
   "repo": "joaotavora/eglot",
   "unstable": {
    "version": [
-    20220917,
-    2340
+    20220924,
+    854
    ],
    "deps": [
     "eldoc",
@@ -26130,8 +26124,8 @@
     "seq",
     "xref"
    ],
-   "commit": "5b24d46fa2c5711ddbdb9cc050ef04ea2516b830",
-   "sha256": "022np8w0ryhnn54gma944n558ac31nmy39fqm7wkhlysif2v4zsh"
+   "commit": "83052a5e61267a2e1c091c1bd4301ea81f1bc6d7",
+   "sha256": "0irxjlfplmixshywsxpq7yknfy9g2m3dpky1mk6psxbk7h7swyyp"
   },
   "stable": {
    "version": [
@@ -28263,8 +28257,8 @@
   "repo": "jorgenschaefer/elpy",
   "unstable": {
    "version": [
-    20220627,
-    1416
+    20220922,
+    2253
    ],
    "deps": [
     "company",
@@ -28273,8 +28267,8 @@
     "s",
     "yasnippet"
    ],
-   "commit": "de31d30003c515c25ff7bfd3a361c70c298f78bb",
-   "sha256": "0l28480q1mb5hm4w2135hzppnnw1bh5a864w9p5als2pxn5lsrq9"
+   "commit": "ae7919d94659eb26d4146d4c3422c5f4c3610837",
+   "sha256": "0hr0wyxh4phlj7fv8qvpmnrcrip4krc0lvb9z392rzg0rajbkp7j"
   },
   "stable": {
    "version": [
@@ -28669,11 +28663,11 @@
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20220917,
-    1646
+    20220918,
+    1902
    ],
-   "commit": "9e48d12e4295abcda3f5baff5219f116b2224e5d",
-   "sha256": "17fgx0y1y0v162rllb7x0ivlbfwvjffc964f8q354wj9bg1ksvwz"
+   "commit": "18b40213fdc4cab2f836f5dc3f42b12f3c27af66",
+   "sha256": "1hcbigbiahcs9b0sb3grzff88bm6rsb3cs16c4c8lsqlfqkv1ghj"
   },
   "stable": {
    "version": [
@@ -28693,14 +28687,14 @@
   "repo": "skeeto/emacsql",
   "unstable": {
    "version": [
-    20220917,
-    1551
+    20220918,
+    1902
    ],
    "deps": [
     "emacsql"
    ],
-   "commit": "6d999ba39dfa1df002169b5ef2c886b1bd7afd8e",
-   "sha256": "1b82fxp79hnaj578nclccl5hpxda8s4q9lld90kz35bs9yglhsrr"
+   "commit": "18b40213fdc4cab2f836f5dc3f42b12f3c27af66",
+   "sha256": "1hcbigbiahcs9b0sb3grzff88bm6rsb3cs16c4c8lsqlfqkv1ghj"
   },
   "stable": {
    "version": [
@@ -28723,14 +28717,14 @@
   "repo": "skeeto/emacsql",
   "unstable": {
    "version": [
-    20220917,
-    1551
+    20220918,
+    1902
    ],
    "deps": [
     "emacsql"
    ],
-   "commit": "6d999ba39dfa1df002169b5ef2c886b1bd7afd8e",
-   "sha256": "1b82fxp79hnaj578nclccl5hpxda8s4q9lld90kz35bs9yglhsrr"
+   "commit": "18b40213fdc4cab2f836f5dc3f42b12f3c27af66",
+   "sha256": "1hcbigbiahcs9b0sb3grzff88bm6rsb3cs16c4c8lsqlfqkv1ghj"
   },
   "stable": {
    "version": [
@@ -28753,14 +28747,14 @@
   "repo": "skeeto/emacsql",
   "unstable": {
    "version": [
-    20220917,
-    1551
+    20220918,
+    1902
    ],
    "deps": [
     "emacsql"
    ],
-   "commit": "6d999ba39dfa1df002169b5ef2c886b1bd7afd8e",
-   "sha256": "1b82fxp79hnaj578nclccl5hpxda8s4q9lld90kz35bs9yglhsrr"
+   "commit": "18b40213fdc4cab2f836f5dc3f42b12f3c27af66",
+   "sha256": "1hcbigbiahcs9b0sb3grzff88bm6rsb3cs16c4c8lsqlfqkv1ghj"
   },
   "stable": {
    "version": [
@@ -28948,11 +28942,11 @@
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20220916,
-    1357
+    20220920,
+    1647
    ],
-   "commit": "a50b86c87f7f1b15c959ba8f2fff5a0eb79ecd1d",
-   "sha256": "0x989rallsbq0mav8rqmh3y4b1mzxphyc3izxr1llmv47jq2pp2c"
+   "commit": "2422d4e86f24b2b4204f2441f953e8407d011a2e",
+   "sha256": "1k053s6mcsn3czq01c0xzah4sr25v01cymar8j8gags4np2dky8c"
   },
   "stable": {
    "version": [
@@ -28971,15 +28965,15 @@
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20220704,
-    37
+    20220918,
+    100
    ],
    "deps": [
     "consult",
     "embark"
    ],
-   "commit": "5d0459d27aa7cf738b5af36cf862723a62bef955",
-   "sha256": "15zk4y43yf58hsh24slszajx40ab0qhha4pwm8fya0wl34cphkzd"
+   "commit": "fc9f13863c168a2c25b22a10c8f6f8a87b662ea7",
+   "sha256": "1127siihv7j5ym926llc2965g2wwvj31r4igz3gh6jzdiw6frpdv"
   },
   "stable": {
    "version": [
@@ -29147,16 +29141,16 @@
   "url": "https://git.savannah.gnu.org/git/emms.git",
   "unstable": {
    "version": [
-    20220908,
-    1226
+    20220923,
+    2202
    ],
    "deps": [
     "cl-lib",
     "nadvice",
     "seq"
    ],
-   "commit": "7d56cdf822c4d88baddb570e1228d901d6ca0ed4",
-   "sha256": "0wk965rhbgj8brd9hhd4nj7xxsfiizqscj9gni0svkas7ac3qls0"
+   "commit": "e2d64ee4acb8cf25daa88dfaf16a8a12c03abf3a",
+   "sha256": "1nacmp8p28w40mzkh66vxk2qikrw3lpqkq43r8p1bv0wjjicf3ww"
   },
   "stable": {
    "version": [
@@ -29784,15 +29778,15 @@
   "repo": "purcell/envrc",
   "unstable": {
    "version": [
-    20220809,
-    1320
+    20220924,
+    833
    ],
    "deps": [
     "inheritenv",
     "seq"
    ],
-   "commit": "2a6257b5fdf51e77e41038c934fe81015c85fbde",
-   "sha256": "1s71pzj1lqvdxv00j3k6yvmk9hf7qb72p4y63fj8nnw2d4kpb6j1"
+   "commit": "27d2886cc36039527e4e86fc654eaef3804dc4a0",
+   "sha256": "0iwx0pijcvdsbrsywiykm964haq7bsbkwhyd8a44k0swkyzw0fxa"
   },
   "stable": {
    "version": [
@@ -30614,11 +30608,10 @@
   "stable": {
    "version": [
     25,
-    0,
-    4
+    1
    ],
-   "commit": "c028b855ee3f12c835ff3538a90ac5dbc155631b",
-   "sha256": "0bkl08hp80zcsp6sjm8nh9f40nbwi8vp010b77zs2xi38fn7fbvc"
+   "commit": "6efb5e31df6bc512ed6c466584ef15b846dcecab",
+   "sha256": "1wrdcc576ad4fibm95c3mfni8sg1h536b4affdj05qg5cyjjwwis"
   }
  },
  {
@@ -31731,15 +31724,15 @@
   "repo": "ShuguangSun/ess-view-data",
   "unstable": {
    "version": [
-    20220610,
-    1406
+    20220920,
+    1548
    ],
    "deps": [
     "csv-mode",
     "ess"
    ],
-   "commit": "aab369f84cadebbbca7c3825741d643ebeb6b722",
-   "sha256": "12f7vinplb9j5yks52cgdjgi242vq6a0404ddlmmj6d131bj3gny"
+   "commit": "8f00579c79d12f359ce6aff828a7462c421c962d",
+   "sha256": "0ww9b8gzih3klaq490k8hyizx867drcsds6kn8hjfqlj8fl0vh9q"
   },
   "stable": {
    "version": [
@@ -35833,11 +35826,11 @@
   "repo": "davidshepherd7/fill-function-arguments",
   "unstable": {
    "version": [
-    20201223,
-    819
+    20210617,
+    1538
    ],
-   "commit": "124cde3c17e31f6e3992d38f86f13f6d18711943",
-   "sha256": "1c4vwbak2m47gw68pl9hppjrni53p5d90ljpkyvj3rdxvgnmkx9j"
+   "commit": "60a5a3c3004cffa111202b42217d604f63d72e70",
+   "sha256": "0z2a1h3lrkywlgccd66gi076bj1l52szp2bl337hrvdrla2hb3lx"
   },
   "stable": {
    "version": [
@@ -39069,14 +39062,14 @@
   "repo": "msherry/flycheck-pycheckers",
   "unstable": {
    "version": [
-    20211122,
-    235
+    20220923,
+    2250
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "56965c0ef5d45bcef90093360718c6967ce4ef39",
-   "sha256": "0dfsqgvmnikza9g3wjq1sclflr640wkh37b3lm9g7r74wrrk8waz"
+   "commit": "897fba15787df94c1ce6a48551f1b149940ffc25",
+   "sha256": "1sdiixvc3rx4ig7p0gag58imc6gjsqr75zvkygnag2y0mfl3vzic"
   },
   "stable": {
    "version": [
@@ -39687,15 +39680,15 @@
   "repo": "mohkale/flymake-collection",
   "unstable": {
    "version": [
-    20220612,
-    1340
+    20220918,
+    1326
    ],
    "deps": [
     "flymake",
     "let-alist"
    ],
-   "commit": "cd2574574bda1f3d94007cdc3b7e0f8007d69716",
-   "sha256": "0js7y1ph6r1xgaziggbx7v8jimxyz29fvlzgaq5rbd6ni332jrn5"
+   "commit": "023472345980c251429046d6a20e85c76f9e928e",
+   "sha256": "1zfysavx2w5mvy2mgi3v32205f1b7zfcrabi17rzi0v88h8j46a8"
   }
  },
  {
@@ -40225,14 +40218,14 @@
   "repo": "emacs-languagetool/flymake-languagetool",
   "unstable": {
    "version": [
-    20220814,
-    550
+    20220922,
+    1914
    ],
    "deps": [
     "s"
    ],
-   "commit": "b954dde15be113e5b917aebd0f006be1b54a2ee3",
-   "sha256": "08zaanidbrnhg1bgd78337zxv9c11y422dqwc8f4k0sii8pls680"
+   "commit": "f30d3ddb5b27bd700d3965709125940df32217af",
+   "sha256": "1xq4lsqvfwdhszgs7dzvm8rcdp0xpahk0ppjmx46xng3lqq885rv"
   },
   "stable": {
    "version": [
@@ -41414,19 +41407,19 @@
   "repo": "usaoc/elisp-for",
   "unstable": {
    "version": [
-    20220917,
-    923
+    20220923,
+    1018
    ],
-   "commit": "d30f38f8880a17201efb58892cda9e44965cb359",
-   "sha256": "02k2dg2a1inln88z0fyx5r8dg11721mgfx74i0a3fzlffhbaspns"
+   "commit": "5df8659ef315882b90f84da2eb9adf95443b571c",
+   "sha256": "0xm4l2kiy5j1pjjrja7791msb37fi26nabfhnacxaiagxksxlda5"
   },
   "stable": {
    "version": [
     1,
-    1
+    2
    ],
-   "commit": "a6cbb22589801e03182f2c2c704f91592e52347e",
-   "sha256": "1nxnlaxykdh811zlskmswvnh1h3ni0pmy0g4k064sp5gfm9ma4rc"
+   "commit": "5df8659ef315882b90f84da2eb9adf95443b571c",
+   "sha256": "0xm4l2kiy5j1pjjrja7791msb37fi26nabfhnacxaiagxksxlda5"
   }
  },
  {
@@ -43175,14 +43168,14 @@
   "repo": "emacs-geiser/guile",
   "unstable": {
    "version": [
-    20220905,
-    2345
+    20220922,
+    52
    ],
    "deps": [
     "geiser"
    ],
-   "commit": "e540e14db538ed0d116a188569413f5aadd79180",
-   "sha256": "06939mv9i7zzqvq71d0ixk3y9135132f3pk9jgjdwvacl1d31h8k"
+   "commit": "8f0ffecb430fffc8e32bb49bdc33becfa6846647",
+   "sha256": "0s62ldzsm8zljdfi5aiwzs015hx313pij4mmj5ids08nsa341ddc"
   },
   "stable": {
    "version": [
@@ -43795,16 +43788,16 @@
   "repo": "magit/ghub",
   "unstable": {
    "version": [
-    20220810,
-    1157
+    20220918,
+    2022
    ],
    "deps": [
     "compat",
     "let-alist",
     "treepy"
    ],
-   "commit": "41c5e501e75b6bc02bd581669256fbd6be8746fa",
-   "sha256": "0gdkg4dd9yv8qq5a7jpw2i8g5g3v62rs6c4zpl2qxfwimzwwwj72"
+   "commit": "f07790b36beb563d5b87be896efbd3b8533f2acf",
+   "sha256": "132b5b1jdk0r68rklmf05avnmgm39rawl2ak4cinwis5p5m0hw2n"
   },
   "stable": {
    "version": [
@@ -44162,16 +44155,16 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20220803,
-    2341
+    20220918,
+    2032
    ],
    "deps": [
     "compat",
     "transient",
     "with-editor"
    ],
-   "commit": "ac7fae6a9893b55ad01942d9ea5a571d44426665",
-   "sha256": "0pjf0rln1l61idin92fql9dg509lhxh7j1bnbywi40c1iggi43b3"
+   "commit": "ec17d4138c8efd6d9c98c66629ff73411320243c",
+   "sha256": "03krj28c9hywwyqhdljwbjd8vmd239a605wlg602wbdffzb728z1"
   },
   "stable": {
    "version": [
@@ -44265,11 +44258,11 @@
   "repo": "emacsorphanage/git-gutter",
   "unstable": {
    "version": [
-    20220423,
-    1704
+    20220922,
+    256
    ],
-   "commit": "a50672b62a678922b8c0cab95225d520f493439b",
-   "sha256": "0xywglck2z06vgwf7m7a87plcrxca06pgd4y0iq8asbl046akj0g"
+   "commit": "ec28e85d237065cb3c28db4b66d129da6d309f9c",
+   "sha256": "1fx3jp65ibcsv8akd8g4k701cs8yq0sg1bd2qszzfh6lvc4pblmi"
   },
   "stable": {
    "version": [
@@ -44431,11 +44424,11 @@
   "repo": "pidu/git-lens",
   "unstable": {
    "version": [
-    20220623,
-    722
+    20220922,
+    710
    ],
-   "commit": "8beec55b2c43bdf64172fb2539de97f1dd39a6d0",
-   "sha256": "09qjan39g91igynzjj5pivdbcvaz5vc3bcr5xch0kyzjhnlh9smf"
+   "commit": "347832fbdb75a0930aa3eef628ec0069a335f3b7",
+   "sha256": "0w71dm08hzr37jmjcwdv0yfm0lrakaa9rys79d8m5sllm567q8yx"
   },
   "stable": {
    "version": [
@@ -44590,14 +44583,14 @@
   "repo": "pidu/git-timemachine",
   "unstable": {
    "version": [
-    20220324,
-    1057
+    20220920,
+    828
    ],
    "deps": [
     "transient"
    ],
-   "commit": "ca09684e94767cc0b2339b77b778b4de4f9d104f",
-   "sha256": "13zs30sr8fkxar883va9xbfcl27m7jf02g63rq09gccjfw670r7z"
+   "commit": "77a3e7239fd8c194eee4b35f66f63bffdcd66ce6",
+   "sha256": "1k1rsfdj0kvacii2lkhrb8vdhvbagsgrn4xxvzrcp5zwrcj6rs2d"
   },
   "stable": {
    "version": [
@@ -45170,14 +45163,14 @@
   "repo": "TxGVNN/gitlab-pipeline",
   "unstable": {
    "version": [
-    20220619,
-    1215
+    20220921,
+    1044
    ],
    "deps": [
     "ghub"
    ],
-   "commit": "595e699aeab6c28582f309a047c42a0498873a8e",
-   "sha256": "118njld8c7d0szq2z36drbkm03f27kjiwcw67595ndnnpa7h59mi"
+   "commit": "8cc070c156d6e45583074ef4eb110b8d1511b0c4",
+   "sha256": "19j6x3hz5fgpgslhiiks5nwv9swj88sf2g290s0254mxyk5ffcn8"
   },
   "stable": {
    "version": [
@@ -45304,15 +45297,15 @@
   "repo": "Kinneyzhang/gkroam",
   "unstable": {
    "version": [
-    20220326,
-    521
+    20220923,
+    1018
    ],
    "deps": [
     "company",
     "db"
    ],
-   "commit": "38f517ac2894b16e6cf983b93ee96762fffa152a",
-   "sha256": "1ag1cpyljid237ki91zq68chyaalskibadz7af3abaa00d4lvf9v"
+   "commit": "7a6f2899e676ce4720b102cd9eb4410e05613958",
+   "sha256": "0r26lmi0r847klx246i35banb55m1ll8ng0dk0j7q92yikb7v3jf"
   },
   "stable": {
    "version": [
@@ -46818,14 +46811,14 @@
   "repo": "atykhonov/google-translate",
   "unstable": {
    "version": [
-    20220912,
-    16
+    20220920,
+    35
    ],
    "deps": [
     "popup"
    ],
-   "commit": "f2b4534d4554c2103ed8084353c94c9cdc5cb24c",
-   "sha256": "0dmbqid8fklqgzsqrj7a1b1h8yslxvpbmll6j2mi5xp2rc2ncnmy"
+   "commit": "f893b680311fedb1dd735bf5b3be7af1ed1583be",
+   "sha256": "12c6yj7bjradzgl0xjvv7xg8xii9imppb6d9ij0v4q2cfw7v8ihn"
   },
   "stable": {
    "version": [
@@ -49182,15 +49175,15 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20220917,
-    1817
+    20220924,
+    1201
    ],
    "deps": [
     "helm-core",
     "popup"
    ],
-   "commit": "d1a4c6eee7b963f42e3473ac5ffe7d18af856d1e",
-   "sha256": "0968bf23w8d1n0w4dn4z2js2nmq4rjblwb5dgnfhcc6bsd20c7bd"
+   "commit": "3c64aa842a7d382460cacc9d6fbe0e39d012b4f5",
+   "sha256": "0j0sfm8an38d9lfgaijrg8abjwz63qrmh4zq8vhrb572gam9kxn8"
   },
   "stable": {
    "version": [
@@ -50088,14 +50081,14 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20220915,
-    934
+    20220920,
+    1150
    ],
    "deps": [
     "async"
    ],
-   "commit": "587be477fe739e9317de5f17bc644a777c35406e",
-   "sha256": "12cqm2p4smis83dwq59swlbljm55pgcr6jwj0dlggq0196p5wcdn"
+   "commit": "0c12230b4f90118990a3449cbc220b3e13417387",
+   "sha256": "1hrwab6k4sa8f6x6wssl25lpbp214arb1k210xa788gshm40wqjv"
   },
   "stable": {
    "version": [
@@ -51988,14 +51981,14 @@
   "repo": "emacs-helm/helm-mu",
   "unstable": {
    "version": [
-    20220825,
-    1025
+    20220920,
+    1200
    ],
    "deps": [
     "helm"
    ],
-   "commit": "85714ac9a9db6619035c40f5b5a2cae948561b01",
-   "sha256": "1rvq7jbc2a0r2ab6ffxp9rbd907hjppyj4j29mjvm9f5frb2w7f7"
+   "commit": "b9865a3a8ba8af572fcf12d975ea04dc9437c1a2",
+   "sha256": "1x9z790chc4ia5ipb30fza5bjybp6xp1194z5wbb1fn7hnyxa5z4"
   }
  },
  {
@@ -52604,10 +52597,10 @@
  },
  {
   "ename": "helm-pt",
-  "commit": "e608f40d00a3b2a80a6997da00e7d04f76d8ef0d",
-  "sha256": "1pvipzjw9h668jkbwwkmphvp806fs9q4mb2v2bjxpb0f3kn2qk3n",
+  "commit": "91d196ef71e66508c827a9201b07ba7218a9bdf5",
+  "sha256": "1j6nh53yd46ghz30c9afn1fny103h1y72ayza4jc8h08hras3r4q",
   "fetcher": "github",
-  "repo": "ralesi/helm-pt",
+  "repo": "punassuming/helm-pt",
   "unstable": {
    "version": [
     20160214,
@@ -52818,14 +52811,14 @@
   "repo": "emacs-helm/helm-recoll",
   "unstable": {
    "version": [
-    20200805,
-    1235
+    20220920,
+    1206
    ],
    "deps": [
     "helm"
    ],
-   "commit": "c021a3b5e8c010bdad062cceb80fb49788f89e9f",
-   "sha256": "09aj1hsj81vx761v5ai48hvl17i2i60gx3szk8qcmmpcn00m3ps7"
+   "commit": "c054047ecca360c3e02281d8d0c021f654e63f37",
+   "sha256": "0w501j1bm73ryxygkw68xd6d7xyyr2wgd2xh0mzvd5y8djyf70hr"
   },
   "stable": {
    "version": [
@@ -53954,8 +53947,8 @@
   "repo": "Wilfred/helpful",
   "unstable": {
    "version": [
-    20220830,
-    456
+    20220919,
+    540
    ],
    "deps": [
     "dash",
@@ -53963,8 +53956,8 @@
     "f",
     "s"
    ],
-   "commit": "6633d82c6e3c921c486ec284cb6542f33278b605",
-   "sha256": "0dc4w3459nnirg1km43k0bkxn1qwz5lfx5k9fqii29a5b3yb38c3"
+   "commit": "db1e15b3783c83d9781a546f37b900ad53576659",
+   "sha256": "0cxpm6b36bwd42gmah9ic7i74m25j232wag5s0v3m1bsqrk66ra4"
   },
   "stable": {
    "version": [
@@ -55911,11 +55904,11 @@
   "repo": "Riyyi/emacs-hybrid-reverse",
   "unstable": {
    "version": [
-    20220913,
-    1954
+    20220921,
+    1345
    ],
-   "commit": "7315c279a63872b5da370eba11d1846961b08cb0",
-   "sha256": "0n1b8yd0y5pn9fmhdfmlyn6wbh7967xawzrzhcxb75shjn37z7cc"
+   "commit": "5c60e7428d3c135c5f027d09f4474ed776f80d8d",
+   "sha256": "1ac2fwfny4fnp3d9027zhfcv6ykrsxh8agqa76894fzsn6ns2cjn"
   }
  },
  {
@@ -61476,14 +61469,14 @@
   "repo": "taku0/json-par",
   "unstable": {
    "version": [
-    20220815,
-    1101
+    20220919,
+    652
    ],
    "deps": [
     "json-mode"
    ],
-   "commit": "4f1fffd2595be3e3af0b5fb1e0c499ecee698273",
-   "sha256": "06wz6kd7y7yiawffkz348q8fw7lqdgh3y6j7waq0fnb6bg4drg9q"
+   "commit": "2dd58826eef67a656efd9897f65d306b5c3eb8b0",
+   "sha256": "0hyjy92n2zngh3hi24w7avp0gybi19rcxnz2nl5n60ky5z3qwkhx"
   },
   "stable": {
    "version": [
@@ -62589,11 +62582,11 @@
   "repo": "conao3/keg.el",
   "unstable": {
    "version": [
-    20220913,
-    1034
+    20220923,
+    958
    ],
-   "commit": "56a9c191da6adb293bb8a1abcc04414ae5f0748a",
-   "sha256": "0yisqjwp25zjk1dqs2jafl64hd5aqhlk1kzmnpnqax9im8cc85zj"
+   "commit": "7fbfd987d35e29eaab2ebad4f0ed6ee2e2adfe28",
+   "sha256": "1d5clcjqp48m5282my3akp47h996xn9jxr8kxs7pkz18wixy48aw"
   }
  },
  {
@@ -63763,14 +63756,14 @@
   "repo": "emacsfodder/kurecolor",
   "unstable": {
    "version": [
-    20220909,
-    1442
+    20220919,
+    313
    ],
    "deps": [
     "s"
    ],
-   "commit": "8af900180c888b3b6c2137d4e9457991e62bd6ae",
-   "sha256": "0x2n2vaagvlajb5y1x0dc9gvdqfir1gn439973zbh98vxgsnlwnr"
+   "commit": "190756dc0046358e172cff7e9f94db23634a4485",
+   "sha256": "0d1qfdmmp7f8gfqazg9mr0hixq204xh418bznvrrwnk8lfrdpnaz"
   },
   "stable": {
    "version": [
@@ -64135,11 +64128,11 @@
   "repo": "lassik/emacs-language-id",
   "unstable": {
    "version": [
-    20220810,
-    1351
+    20220919,
+    759
    ],
-   "commit": "ba65c244ac931dbf9e8569f080dedffed88fb029",
-   "sha256": "1lyx8ywra09fw0pmlkzx3hbb7wqhxl2dmzdkj90f7wz2da1q1568"
+   "commit": "f3dff989e44153abf6a9745904be09bad417ec0a",
+   "sha256": "1f0cyx9hya0bvwq4j782qfds536zzzbapwg2sbylp0a8fcvq55km"
   },
   "stable": {
    "version": [
@@ -64528,14 +64521,14 @@
   "repo": "AnselmC/le-thesaurus.el",
   "unstable": {
    "version": [
-    20220917,
-    657
+    20220920,
+    1924
    ],
    "deps": [
     "request"
    ],
-   "commit": "601cf49dddc90f94864a1d291b7e2a88dc78a69b",
-   "sha256": "14az00ckjx88z294738zkvw459lac3a8rq6p6pxfnw566si96wfi"
+   "commit": "4dbe929aeaef7d38e75d52844cf9022244fc94ae",
+   "sha256": "1wbbp4ypph2kvgslwmcnigs6aag0sz3d9wx7dzkn5avj19ym78ci"
   }
  },
  {
@@ -65043,11 +65036,11 @@
   "repo": "fniessen/emacs-leuven-theme",
   "unstable": {
    "version": [
-    20220203,
-    947
+    20220922,
+    1545
    ],
-   "commit": "d7dd9188a65e2ab7cf73c2e575a830baae38cb0c",
-   "sha256": "0wvx4wcn845v1fh5jlljlh7l28nwycpivaay7flqb52zz47xj116"
+   "commit": "1dbd4bda6045080d5a293d56e686af5b4f7fdd9d",
+   "sha256": "112vd01kd8gr2ybw9x83qcaf283z05cdazz3b7k20jlck633qxi8"
   },
   "stable": {
    "version": [
@@ -65360,14 +65353,14 @@
   "repo": "jcs-elpa/license-templates",
   "unstable": {
    "version": [
-    20220704,
-    654
+    20220918,
+    813
    ],
    "deps": [
     "request"
    ],
-   "commit": "de70c234f6183f6c0c15c1297d03f5f4f44bd8b0",
-   "sha256": "13g93zkgxfkj91kpzkdlwwnaf5n2x37qcqzm311429w5i2bhjxfw"
+   "commit": "cebb88350916e0c808668c06c40d55eb1c9d0b2e",
+   "sha256": "0624h9ph6h48irak4pwmy6v4ap557xg5s93rljs6an86p3fgay1x"
   },
   "stable": {
    "version": [
@@ -65424,7 +65417,7 @@
     1957
    ],
    "commit": "70575ac1c92f0a29096f6f2a1f01c59cefdc4b3e",
-   "sha256": "0l3gmqph8y7b3qpis4s91hdznfgshvh1qn5c2n60a8y6knbja1yj"
+   "sha256": "0qdb9x8k83qh9863qsbbc3d6xxww217ahachyxvplyhd8d7fhg45"
   },
   "stable": {
    "version": [
@@ -66204,11 +66197,14 @@
   "repo": "Atreyagaurav/litex-mode",
   "unstable": {
    "version": [
-    20220909,
-    146
+    20220918,
+    2348
+   ],
+   "deps": [
+    "units-mode"
    ],
-   "commit": "ad98a61e71e76ab3caf2a2eb36886716d28e8c23",
-   "sha256": "1hjl7nxk85dixvw5zqmz11ak08r7wibvxm6cr2gx4jfj9snl2wlk"
+   "commit": "966aa25af6b4268d20d35f1338753bfa93df01d4",
+   "sha256": "0wmiahqqrw3frf6qx74h11vk7y2pbr99wixnwp4w8lmwxhb2pxm8"
   },
   "stable": {
    "version": [
@@ -67078,8 +67074,8 @@
   "repo": "emacs-lsp/lsp-dart",
   "unstable": {
    "version": [
-    20220910,
-    1443
+    20220918,
+    1430
    ],
    "deps": [
     "dap-mode",
@@ -67089,8 +67085,8 @@
     "lsp-mode",
     "lsp-treemacs"
    ],
-   "commit": "0f163756ad65d0400fa91a22b422ae771b513160",
-   "sha256": "0v3k3am05h0flbv91k9k9sx2qr3l8ijvj0fn3qy5z2wnlrlvn3yk"
+   "commit": "f64c08cdef162bfcf479655685247ef1c9a1bbc1",
+   "sha256": "1izx8p1q5dmlbwx7j8mv3ms101bn5sf8pj9r96sirj5z2rnj8h4b"
   },
   "stable": {
    "version": [
@@ -67510,8 +67506,8 @@
   "repo": "emacs-lsp/lsp-mode",
   "unstable": {
    "version": [
-    20220916,
-    806
+    20220922,
+    1911
    ],
    "deps": [
     "dash",
@@ -67521,8 +67517,8 @@
     "markdown-mode",
     "spinner"
    ],
-   "commit": "68bdac0f806789c064856a47d0e413b65a260e1e",
-   "sha256": "1icv6cjyaks32mglwisdmjvwg9qzygbbi5akdkp91r4mx56bx7y6"
+   "commit": "447032e53c8bfb56dbd00f2b51355544e87ed180",
+   "sha256": "0r26ibqbr4xyfcckkzpwlc42xyhfcdw9clgl45l889pjzdv1rmdx"
   },
   "stable": {
    "version": [
@@ -67866,8 +67862,8 @@
   "repo": "emacs-lsp/lsp-treemacs",
   "unstable": {
    "version": [
-    20220502,
-    459
+    20220918,
+    742
    ],
    "deps": [
     "dash",
@@ -67876,8 +67872,8 @@
     "lsp-mode",
     "treemacs"
    ],
-   "commit": "9859326df6b8e8c954a3c227e53b6878e54aaae8",
-   "sha256": "0g1azw6638hig4bwy00wyr8pdj13dwf3v5lsjbgxsgckz831wl79"
+   "commit": "f7ae97560cfbc88e781a2d5b9253dace7175b918",
+   "sha256": "09zcv0zjzikf1f5l6bkjafwb6icx4vpd625as01d4b2cywnzsyhl"
   },
   "stable": {
    "version": [
@@ -67903,16 +67899,16 @@
   "repo": "emacs-lsp/lsp-ui",
   "unstable": {
    "version": [
-    20220823,
-    1626
+    20220924,
+    850
    ],
    "deps": [
     "dash",
     "lsp-mode",
     "markdown-mode"
    ],
-   "commit": "d8cce7dc154aa3216c080dd5c6fb827bdba9a312",
-   "sha256": "0b7gfyrrzxr3x6vr7mcl3ha60ssmhk77fc250impxqg62ckr2nbx"
+   "commit": "3cd7cc61273341023b863dcf45906ac9142fd1aa",
+   "sha256": "10x4wf046b12kiayd1bhh95kvynpl2wynyrza6zp4c1qnn7mn5gb"
   },
   "stable": {
    "version": [
@@ -68417,11 +68413,11 @@
   "repo": "roadrunner1776/magik",
   "unstable": {
    "version": [
-    20220702,
-    1158
+    20220920,
+    1237
    ],
-   "commit": "a7c5553d2780640630d31b469d522ecffdf052f5",
-   "sha256": "1ba68m3liacpc3x3391h92sz4q6v4lqq3kcxpn2p3h16rpdikkd7"
+   "commit": "2f86d2f456029c3ed9d8e5cd0ed2f3dd8cb3b862",
+   "sha256": "0zg8y62zi59v0p6hi9zq9ajc90q7qz439l7aaqr9rjwbmj91m5bk"
   },
   "stable": {
    "version": [
@@ -68441,8 +68437,8 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20220916,
-    1716
+    20220919,
+    1308
    ],
    "deps": [
     "compat",
@@ -68452,8 +68448,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "c92dee94e916db0dfc7cc37b745ef3989017a838",
-   "sha256": "1y3y2i1zrs2v8g3s5x0z3m23z3nhvv9046ddzv67myin6jdf4qd3"
+   "commit": "4ee691cd90a4975b31ba4f3f6fc3ae69a0b0eb62",
+   "sha256": "0384yy53nfs91sqnhvb9gb9j265dszzz4c0g414f5cf0pj0jar5f"
   },
   "stable": {
    "version": [
@@ -69399,16 +69395,16 @@
   "repo": "thiderman/makefile-executor.el",
   "unstable": {
    "version": [
-    20220914,
-    1024
+    20220919,
+    802
    ],
    "deps": [
     "dash",
     "f",
     "s"
    ],
-   "commit": "b2dd81e4218ed1c19ae48da815be01a55c435417",
-   "sha256": "1hw6q4b11bjzqhkphk9sarkdmpx3hpv932l9szpgxkmp7n3rjp94"
+   "commit": "b304f4b5cc5d33eedf76ff0fdae839d1a00ed2a5",
+   "sha256": "1axamja9a3h7x2bwsiqgxdf7rrv5n0jhi8cirblag9ipg1ba7j75"
   }
  },
  {
@@ -69773,11 +69769,11 @@
   "repo": "minad/marginalia",
   "unstable": {
    "version": [
-    20220917,
-    807
+    20220922,
+    1059
    ],
-   "commit": "7f5bf7818b8c5a88cc3e7011d561655b287570e3",
-   "sha256": "155fdr5y52rm355r4nwfqqbvkg1lmmvvp0gbs0ji9i2bjcd6bi04"
+   "commit": "ddba3a384916d83b68527379bbdf01161201853e",
+   "sha256": "1df0bq51sfr5gqnsjzdvlqmylq1q8ns4msgws8bvzhjsaxmffsm7"
   },
   "stable": {
    "version": [
@@ -70223,14 +70219,15 @@
   "repo": "martianh/mastodon.el",
   "unstable": {
    "version": [
-    20220912,
-    2042
+    20220922,
+    940
    ],
    "deps": [
+    "persist",
     "request"
    ],
-   "commit": "cf504419334bf964e5211ab238783efb15325648",
-   "sha256": "0q4cfjzl411dhk7lhrrh89nzpdbflaig8pwdr759vbhqbjv5j26b"
+   "commit": "6b88c28779bd64aaf56c9d1e0c5fced77a506c0a",
+   "sha256": "1vr0bj52p7mkg354rpcz6zqpb0fjyai1q2cqpsrp005qr6j177si"
   },
   "stable": {
    "version": [
@@ -70349,15 +70346,15 @@
   "repo": "enricoflor/math-tex-convert",
   "unstable": {
    "version": [
-    20220912,
-    313
+    20220918,
+    1850
    ],
    "deps": [
     "auctex",
     "math-symbol-lists"
    ],
-   "commit": "93daa5c64ac6bbf2f634e1dd19678a9dd70c3444",
-   "sha256": "0aj5jmch490pa67lxfhdy0vgka1c2xvvkbgxj86k4289q9gig9mh"
+   "commit": "91a9588f0d2d145f1695a531cc8bba8ec0adee3b",
+   "sha256": "1n6pizx5rnjrmr3xm98mwsq95xa50xagpg8k01k7vqwi472g7f3h"
   }
  },
  {
@@ -70483,20 +70480,20 @@
   "repo": "dochang/mb-url",
   "unstable": {
    "version": [
-    20211205,
-    1100
+    20220921,
+    1904
    ],
-   "commit": "ca0a3878763180fe2d775feae88b87d21dd8dcb8",
-   "sha256": "101fynqcw8hnhrgkxb3wdh9a2iqp35q1rh7hijnzz5xpxds2sj96"
+   "commit": "74fd873981b0fdc35518e4cfdd52527b6f95cdf5",
+   "sha256": "1ha890bvbcc2b4nvx35idsi3q244d30jg8vkzvwcw26ic5sjr03r"
   },
   "stable": {
    "version": [
     0,
-    9,
+    10,
     0
    ],
-   "commit": "ca0a3878763180fe2d775feae88b87d21dd8dcb8",
-   "sha256": "101fynqcw8hnhrgkxb3wdh9a2iqp35q1rh7hijnzz5xpxds2sj96"
+   "commit": "74fd873981b0fdc35518e4cfdd52527b6f95cdf5",
+   "sha256": "1ha890bvbcc2b4nvx35idsi3q244d30jg8vkzvwcw26ic5sjr03r"
   }
  },
  {
@@ -70684,11 +70681,11 @@
   "repo": "hexmode/mediawiki-el",
   "unstable": {
    "version": [
-    20200718,
-    1529
+    20220923,
+    1336
    ],
-   "commit": "932497604fd417964e4f04614e28d96f4eee028e",
-   "sha256": "1446vihy9cpg0hbvqjrp82ya1k889gpvgbsmw9bk7kyd983jhfar"
+   "commit": "c28cf78d4fe4969df3af8dcc2adaf71c4212e5ad",
+   "sha256": "0l08k4g6nx2n8pb1iwdhxsbr0szb6xinq94084z8f9jnridlhbwh"
   },
   "stable": {
    "version": [
@@ -70862,31 +70859,29 @@
   "repo": "skangas/mentor",
   "unstable": {
    "version": [
-    20220729,
-    1756
+    20220922,
+    1342
    ],
    "deps": [
     "async",
     "seq",
     "xml-rpc"
    ],
-   "commit": "a820c8492392d2e3480845af4f6573c942996de8",
-   "sha256": "1b3mskakbgb65pf576fxryc92h4ycc85ck371kzm2my9vj6pdh21"
+   "commit": "969459eeee86c995f73f9f2026255b3b734c4665",
+   "sha256": "0rq6ff046h48x590yd33fl5bf5mwwajiq0d4ishmq0say7kkns35"
   },
   "stable": {
    "version": [
     0,
-    3,
-    5
+    4
    ],
    "deps": [
     "async",
-    "cl-lib",
     "seq",
     "xml-rpc"
    ],
-   "commit": "ebc43db934fab4345ef63c1c0f7113b9293d0646",
-   "sha256": "1aa5z0gbk09m8ccfcylick5biakyid7sw0ghakgnmq6bak0akj0h"
+   "commit": "4ce024e17bf8ae079b2cd67af475b3e636c82be1",
+   "sha256": "0bs5zlf8f5pil0z5bcq1p5vxrhlnlki1khfsmif56msxhsf0m6wc"
   }
  },
  {
@@ -70897,11 +70892,11 @@
   "repo": "meow-edit/meow",
   "unstable": {
    "version": [
-    20220917,
-    1649
+    20220920,
+    45
    ],
-   "commit": "5905f64b70169a7462d8c172802caf8812c7107f",
-   "sha256": "0z77hs5jxdlf8zv86aifpb06fwyi9k2xlj5kp4nhpc25imarlrgq"
+   "commit": "c3f291ad289769fc9a3b2745a5e9969af6322d0c",
+   "sha256": "0059jwhdxl4pi90c8rsxidy4ya5ixcxly1iblbbbk58rwfy28ck4"
   },
   "stable": {
    "version": [
@@ -71282,20 +71277,20 @@
   "repo": "org2blog/org2blog",
   "unstable": {
    "version": [
-    20220907,
-    504
+    20220919,
+    2119
    ],
-   "commit": "bd6289d66d4453bc776a85b17a11edb5a49adeb6",
-   "sha256": "0srgwk06xdnz24ha5a19cyd8d4z1cwykgjj7px13n3xfjkjnr0x6"
+   "commit": "a87e5d665838478dc03416f078e7d6f2100604ea",
+   "sha256": "1zfkny44mvwdlgh0dx0kb7wrlcazfhasbm19yp604adn0nvi9vvm"
   },
   "stable": {
    "version": [
     1,
     1,
-    14
+    15
    ],
-   "commit": "6903f56d658792bf81ae817ec10b6e9806d8fcf2",
-   "sha256": "0rw52jh2rf5wb9q5cy55zgzmgsg99bn7v8kd1nk8lqjbr7g8lx1q"
+   "commit": "a87e5d665838478dc03416f078e7d6f2100604ea",
+   "sha256": "1zfkny44mvwdlgh0dx0kb7wrlcazfhasbm19yp604adn0nvi9vvm"
   }
  },
  {
@@ -72496,11 +72491,11 @@
   "repo": "protesilaos/modus-themes",
   "unstable": {
    "version": [
-    20220911,
-    226
+    20220921,
+    1323
    ],
-   "commit": "e4ee971f53d5c687de7bfbcf9fd1522bb42be902",
-   "sha256": "1dvd6n7x6bn6k67xa1hggqg8pk9h2xjr6m3h9n4x8vv8dwji67ih"
+   "commit": "ee35a9af344d2b2920589ec4d66e9cb513bdfb80",
+   "sha256": "0k7syi00vk2gds2gj6q9c4dh5msnn21bqgqn5vz3sxffpaw4say0"
   },
   "stable": {
    "version": [
@@ -72544,11 +72539,11 @@
   "repo": "sergiruiztrepat/molar-mass",
   "unstable": {
    "version": [
-    20210519,
-    1342
+    20220922,
+    1752
    ],
-   "commit": "838db1486a2dc5a3774eb195d62fbcdef71a63f7",
-   "sha256": "1n9wv5k7l80wr5pcphr694x414sbwpil3kxyia5ifqz4l7b9ildk"
+   "commit": "c3b686c4b621b45fa4b17857b4934eb4487d74f5",
+   "sha256": "1zl09hv64gb0d8zgy8nrj191avf5lkyvk3l1m0jmcxqn3p3smhs6"
   }
  },
  {
@@ -74374,11 +74369,20 @@
   "repo": "easimonenko/mybuild-mode",
   "unstable": {
    "version": [
-    20220910,
-    2015
+    20220919,
+    2032
+   ],
+   "commit": "0fc84a09a065903338d9364e980b692051f229b0",
+   "sha256": "0iyyxz665qnndcj1scyyxllzbnpzc2239m1kx6w187dfg5gnzk1g"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    0
    ],
-   "commit": "879117b965a593b47432208e388e852223adcc88",
-   "sha256": "000zkams2vxlrnygf5vryxym2ph9i1kzrl5w4ypfhcblbgpkb9wv"
+   "commit": "0fc84a09a065903338d9364e980b692051f229b0",
+   "sha256": "0iyyxz665qnndcj1scyyxllzbnpzc2239m1kx6w187dfg5gnzk1g"
   }
  },
  {
@@ -75636,11 +75640,11 @@
   "repo": "m-cat/nimbus-theme",
   "unstable": {
    "version": [
-    20220610,
-    207
+    20220921,
+    2351
    ],
-   "commit": "5beeda54ece58c8eb91ffcf2b365c832c9b454aa",
-   "sha256": "1wqzfflmk9sw2pwl5jvxv05a0jx2f68ndsy2373xrrfm8kbm2imi"
+   "commit": "08a4e4b76b70a297415abf0ff882dec02b81ffcd",
+   "sha256": "151zm0zlzpx0f94vqybxsiv6vkb6i14l42n4g18shhb3p3wajyzh"
   },
   "stable": {
    "version": [
@@ -76402,11 +76406,11 @@
   "url": "https://git.notmuchmail.org/git/notmuch",
   "unstable": {
    "version": [
-    20220903,
-    1112
+    20220923,
+    2323
    ],
-   "commit": "a3b46fa8bbfaf6651f5055bb27aa52a0ef0d3ba2",
-   "sha256": "15la1a1jxydj3mqbg3ricbf8p2v9nnqhzdz42nwxdwr22y5k34fq"
+   "commit": "3db892f43b4ac333a09dd05c8f230bf3f8d2b9e9",
+   "sha256": "04vrddkxpbp9p82hhx7wpcwq4pvfvr20nyak939z9zbf3399q8ip"
   },
   "stable": {
    "version": [
@@ -79534,11 +79538,11 @@
   "repo": "oantolin/orderless",
   "unstable": {
    "version": [
-    20220527,
-    2228
+    20220918,
+    48
    ],
-   "commit": "8b9af2796fa0eb87eea4140bc08d16880a493803",
-   "sha256": "0vbxg9k4w6yc770l330ir2h0fz108msmxhjq7p8alcql45vmhwn8"
+   "commit": "6b86527b30ef96e047d97e314ac640a410891d1f",
+   "sha256": "0iy6zkbsf5q6vv8qdlpdhdlchbyq30cxjmv4rgl2a85nqay0zic1"
   },
   "stable": {
    "version": [
@@ -80243,11 +80247,11 @@
   "repo": "mallt/org-clock-today-mode",
   "unstable": {
    "version": [
-    20191204,
-    1558
+    20220918,
+    514
    ],
-   "commit": "e326a45b60e0fd4ca057f1d1dc3e99a516a5aa2f",
-   "sha256": "08x1907kh6gxnji34gc3r6vya4idd7b79xqxyn8ibn9zswicyy2p"
+   "commit": "b73cca120eb64538ab0666892a8b97b6d65b4d6b",
+   "sha256": "147q7x6q9fi0damvyxlmh6f0asv0gkra9a86138m25133syv3w2g"
   }
  },
  {
@@ -81185,14 +81189,14 @@
   "repo": "bastibe/org-journal",
   "unstable": {
    "version": [
-    20220408,
-    629
+    20220920,
+    1514
    ],
    "deps": [
     "org"
    ],
-   "commit": "839a2e19865a03bec30ef32431f981f33880a754",
-   "sha256": "0ggg9p1i016pkwa2322chpwisbllzp1vd4p3qbkzyd5mdp59gwph"
+   "commit": "1ea9e3b672ed384922ede6af96598446f3691873",
+   "sha256": "0qkdy6vf9pallr21hz9blj1ac08i5q832rz9fr0gajizadf4g3b1"
   },
   "stable": {
    "version": [
@@ -83989,8 +83993,8 @@
   "repo": "org2blog/org2blog",
   "unstable": {
    "version": [
-    20220909,
-    302
+    20220919,
+    2119
    ],
    "deps": [
     "htmlize",
@@ -83999,14 +84003,14 @@
     "writegood-mode",
     "xml-rpc"
    ],
-   "commit": "4df3158bfd78c4e601b9bd78bc15b1c7243be9fc",
-   "sha256": "131phjryi7rmc51a8igf80ycprsj3fmr6hgg1dvddff92dlq8f9m"
+   "commit": "a87e5d665838478dc03416f078e7d6f2100604ea",
+   "sha256": "1zfkny44mvwdlgh0dx0kb7wrlcazfhasbm19yp604adn0nvi9vvm"
   },
   "stable": {
    "version": [
     1,
     1,
-    14
+    15
    ],
    "deps": [
     "htmlize",
@@ -84015,8 +84019,8 @@
     "writegood-mode",
     "xml-rpc"
    ],
-   "commit": "6903f56d658792bf81ae817ec10b6e9806d8fcf2",
-   "sha256": "0rw52jh2rf5wb9q5cy55zgzmgsg99bn7v8kd1nk8lqjbr7g8lx1q"
+   "commit": "a87e5d665838478dc03416f078e7d6f2100604ea",
+   "sha256": "1zfkny44mvwdlgh0dx0kb7wrlcazfhasbm19yp604adn0nvi9vvm"
   }
  },
  {
@@ -88312,25 +88316,25 @@
   "repo": "nex3/perspective-el",
   "unstable": {
    "version": [
-    20220908,
-    1514
+    20220921,
+    346
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "4cb9be75a41b66ec91d95464f1eed34cb1ea3b0a",
-   "sha256": "1mrx0dk2p18wizx39x4x9vv0i7dgm5lgcj4ic11m2mv27imjb851"
+   "commit": "8a69512639ae915c32c5055d1308ebf4b278266c",
+   "sha256": "1r026cw6p2ss5wg8mxgzf6iv1lb9pdnqyf6yrqb914aibkrvp9b6"
   },
   "stable": {
    "version": [
     2,
-    17
+    18
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "53348cea0f46655c4c072da5984f6a652726df4f",
-   "sha256": "1nmz39pcaa969g1966ykblzrz6lr3ddb0ip465y5in1fj498as6y"
+   "commit": "8a69512639ae915c32c5055d1308ebf4b278266c",
+   "sha256": "1r026cw6p2ss5wg8mxgzf6iv1lb9pdnqyf6yrqb914aibkrvp9b6"
   }
  },
  {
@@ -89495,6 +89499,24 @@
    "sha256": "0mlyvaarsrns6pc4c7s42j2wl4gcr00rrqpxkfkgywkvmdqabmr3"
   }
  },
+ {
+  "ename": "pixelblaze",
+  "commit": "ea6da85819194c791bbdf6fd0367d41f76442541",
+  "sha256": "1hd9x3ycz4qpkk5cw1w52v3d6f25w8imhhj45md3kn5b3893anqk",
+  "fetcher": "github",
+  "repo": "mgsb/emacs-pixelblaze",
+  "unstable": {
+   "version": [
+    20220918,
+    1925
+   ],
+   "deps": [
+    "websocket"
+   ],
+   "commit": "564a093f700a3292cbffb3887dd3a8d789f54e6d",
+   "sha256": "0f8rcs6gi0azl8wh8jhfjjx0092x146dzqdds302gl8f63lvsi9c"
+  }
+ },
  {
   "ename": "pixie-mode",
   "commit": "a57300bfdae57c9996db0411d56a5fc7b35778c3",
@@ -93137,6 +93159,36 @@
    "sha256": "1f884r3fs9nybf5y9dwp8f9m8azssxjy55z7bd0nl9pjll9rhsz2"
   }
  },
+ {
+  "ename": "pueue",
+  "commit": "6e4ee777af744d43a8ab3116e2dced0e48d6d8d6",
+  "sha256": "156nkdn5nv98mm8jsjai1dpbjih876b1h5063nhydxxir5s6ikyp",
+  "fetcher": "github",
+  "repo": "xFA25E/pueue",
+  "unstable": {
+   "version": [
+    20220915,
+    1249
+   ],
+   "deps": [
+    "with-editor"
+   ],
+   "commit": "169ffd565462cb72eaff0b376d1f37c81a4b5fbb",
+   "sha256": "1xq02cy2h7idpbwv00893zkzql6ph2na5cgwrpj5qa19by41xdj5"
+  },
+  "stable": {
+   "version": [
+    2,
+    0,
+    0
+   ],
+   "deps": [
+    "with-editor"
+   ],
+   "commit": "e00246371283f8ed68b912582cabfb368cc58609",
+   "sha256": "0331djqk9989rd8f8gna8b1a3x86ir3i7563ivcnzk5a4zm8jzv2"
+  }
+ },
  {
   "ename": "pug-mode",
   "commit": "b3710aac9f3df3a23238af1f969c462b3692f260",
@@ -93514,6 +93566,24 @@
    "sha256": "09pmkp24s7nwh6p4pzsjp1z65ksi9n3n2xv7d3igpa86l8qgcm2d"
   }
  },
+ {
+  "ename": "py-snippets",
+  "commit": "64f97cf070d571e9db81a40fd4972063d983593a",
+  "sha256": "1qj9nk68ym7rz22ipv6i74i5h9j99ibl1vrgl2a5vwamnr6s9qy6",
+  "fetcher": "github",
+  "repo": "Xaldew/py-snippets",
+  "unstable": {
+   "version": [
+    20220918,
+    952
+   ],
+   "deps": [
+    "yasnippet"
+   ],
+   "commit": "1a85c41ea33f33e5b4a5a12a64fd9c4591fc0bcb",
+   "sha256": "15iqsf4vbgfknkm6p0s680xz5wfwxzkgpilgb3a1ybzl93hv1hil"
+  }
+ },
  {
   "ename": "py-test",
   "commit": "84690ba6b033027772c20bf20432427b32d3231a",
@@ -93718,15 +93788,15 @@
   "repo": "tumashu/pyim",
   "unstable": {
    "version": [
-    20220913,
-    14
+    20220919,
+    421
    ],
    "deps": [
     "async",
     "xr"
    ],
-   "commit": "3263ac79fa5a6521b692256458a98f8ffc95dc06",
-   "sha256": "13w3rbwdqw9gvcgfkqcfqkdpwq7ih7yc5awp5xsbqakp1q0q72il"
+   "commit": "d1b28087e261814de5b3200629b023c403cb93d4",
+   "sha256": "1izcw1gqh8j497qjm7zxijk7arlakicl8g5jadjbamxybcha1mlp"
   },
   "stable": {
    "version": [
@@ -93911,10 +93981,10 @@
    "version": [
     2,
     15,
-    2
+    3
    ],
-   "commit": "5716ad10104a9553ef9d64404b044c04947889b2",
-   "sha256": "1yjslpq5znawpsfa1r4d0xcxq2gbgf59myyy5vagr2bjxhfr90b8"
+   "commit": "403dac602ee01e317a22800e0d63bdeb0c2faa7e",
+   "sha256": "179mijqrrla2sfflmk9v7bl3xc21wpnflksvhn3qj8l2yr5p3xwc"
   }
  },
  {
@@ -94252,11 +94322,11 @@
   "repo": "python-mode-devs/python-mode",
   "unstable": {
    "version": [
-    20220907,
-    1017
+    20220922,
+    1149
    ],
-   "commit": "b19009fd9bb411882f8c733125d0232b3e228d93",
-   "sha256": "0fvvrdlypw4wdx420vrdxf3yxhl867c30q7csg9r2bpsdbzf71wa"
+   "commit": "7cf62b573db2b698413cdfe3f78c3e5ad7d62738",
+   "sha256": "0src4xn05c8k1sjcz5g79gz8as82ldj33r6qpzfp0i58sgnyhlf7"
   },
   "stable": {
    "version": [
@@ -94934,11 +95004,11 @@
   "repo": "greghendershott/racket-mode",
   "unstable": {
    "version": [
-    20220912,
-    1749
+    20220921,
+    1525
    ],
-   "commit": "caa9259ad08f3aa7b9fb4441933ca3ac7254fad2",
-   "sha256": "01bdnxkhvdk077s36d2793z8h2fyyk7f9xhfd8c4jq3jpjm1vk9l"
+   "commit": "0071a3c630a24eca95d115da81fd0091259ccc50",
+   "sha256": "00jl4ybzjwkz687cyzdf7l967bpi26bgp5kqbwlrv7awpwjdbyri"
   }
  },
  {
@@ -95236,10 +95306,10 @@
  },
  {
   "ename": "ranger",
-  "commit": "0207e754f424823fb48e9c065c3ed9112a0c445b",
-  "sha256": "14g4r4iaz0nzfsklslrswsik670pvfd0605xfjghvpngn2a8ych4",
+  "commit": "e889ce4d6a805be0255205cd7d2884d6dd36ef94",
+  "sha256": "0af41pv5xzr2picrs37r322iwfy5c6jycxjmkwp4ga34wp6s7w8g",
   "fetcher": "github",
-  "repo": "ralesi/ranger.el",
+  "repo": "punassuming/ranger.el",
   "unstable": {
    "version": [
     20210125,
@@ -96823,26 +96893,26 @@
   "repo": "tomterl/repl-toggle",
   "unstable": {
    "version": [
-    20220912,
-    847
+    20220920,
+    752
    ],
    "deps": [
     "fullframe"
    ],
-   "commit": "bb1f3b0f579f70c4ddf452a557e92391f3ad2225",
-   "sha256": "0djfby1n6b6qn60yz8l7fv5sngwsykv477mr0l1sp4qfhy670nlp"
+   "commit": "e05996b4a2b988f93ccce67f933cfad00064360f",
+   "sha256": "0g0gqvzrnn8m5bshdy8rji3myd2dcl7c0xvbi1r135cky47mzs9i"
   },
   "stable": {
    "version": [
     0,
     7,
-    1
+    2
    ],
    "deps": [
     "fullframe"
    ],
-   "commit": "7028ae65f136215f8e07a43afc33a6b99fe82857",
-   "sha256": "0nycm8a4wwkkaif958z4m89slayp17k20lp2h7lvddjx8prn6yfp"
+   "commit": "68ffba6888bf626e5175fae3b035d98d73ab4151",
+   "sha256": "18dpy7a7yrn7m7qifrjk5zcr6zbd3kwp9pb55la9052vwipxxvfk"
   }
  },
  {
@@ -97350,14 +97420,14 @@
   "repo": "a13/reverse-im.el",
   "unstable": {
    "version": [
-    20220309,
-    1919
+    20220922,
+    1650
    ],
    "deps": [
     "seq"
    ],
-   "commit": "65e64ffa9f5358ebbe88cc84e8486987eda70c2d",
-   "sha256": "0ihcgwdwz0gvc4i42hw8gam5jfns5sh2096pp2qcw5l07l8q8278"
+   "commit": "40e841b9d5b72ac0872de4e3f08406cb80236706",
+   "sha256": "07msas5vwhvdccxr7scnvvlbr5478d1s6h9c6xkhl8ylml61gv44"
   },
   "stable": {
    "version": [
@@ -98785,11 +98855,11 @@
   "repo": "rust-lang/rust-mode",
   "unstable": {
    "version": [
-    20220916,
-    1225
+    20220919,
+    1051
    ],
-   "commit": "fd8fe789abffb202f43a9edfbd691a0a5df51b58",
-   "sha256": "11lpbscbh8c0wya9rn5xwgck2mvc4mnsk4k7k2s3x4q7vj4ij1ij"
+   "commit": "1d24ca2e6c18cd036f00e930cca64f44db04fb67",
+   "sha256": "0wmsrmrbqkd8wfysqkxxks613v9ar31vqkk5zsjdjyc7a6j1xw3s"
   },
   "stable": {
    "version": [
@@ -98832,8 +98902,8 @@
   "repo": "brotzeit/rustic",
   "unstable": {
    "version": [
-    20220915,
-    1525
+    20220923,
+    1411
    ],
    "deps": [
     "dash",
@@ -98847,13 +98917,13 @@
     "spinner",
     "xterm-color"
    ],
-   "commit": "a391fa6052239fca9e07afafb3227feb4b7d8429",
-   "sha256": "19q65m7v8c5gc0m0c7k8iz3lhxwd6z1mj0rfqnwivhdj2sscivk1"
+   "commit": "17d49c734276fe112bf051492555c3c2ae4f2fea",
+   "sha256": "0n0hjj2inyl0kh0xkrmwrj5zfx85awba2aamrwz19irw17k1xyzz"
   },
   "stable": {
    "version": [
     3,
-    3
+    4
    ],
    "deps": [
     "dash",
@@ -98867,8 +98937,8 @@
     "spinner",
     "xterm-color"
    ],
-   "commit": "868757f5675e602d924a15ca7f716fdfd4a873f2",
-   "sha256": "088g6arlbq7czxyg5f31zmcm0gla7qh4vapaaskf6866yyqhizvb"
+   "commit": "53cacf5039f1d88cdd5cad98d1e9e0ad92da2615",
+   "sha256": "16vsv4fhj8zq9g4zrsmipdb1nydxgw3dhh5s3wawpvx2rcg6gx2l"
   }
  },
  {
@@ -100442,15 +100512,15 @@
   "repo": "twlz0ne/separedit.el",
   "unstable": {
    "version": [
-    20220715,
-    2343
+    20220924,
+    225
    ],
    "deps": [
     "dash",
     "edit-indirect"
    ],
-   "commit": "74b7e1d5fe917dfa8fbf7e7867454b454d0d3f0d",
-   "sha256": "1j1076w7xh1kr9sr42nl9sjxwmqjkj8mc1dx6d46mqmgr9w7pfs7"
+   "commit": "328d792401f8f099472c4c35a2c085fbe18fd00d",
+   "sha256": "1w68083gwbahi85jpac0hv3p2xzn7gfn0gh2xpss2q2b8hc6cbig"
   },
   "stable": {
    "version": [
@@ -101424,11 +101494,11 @@
   "repo": "jcs-elpa/show-eol",
   "unstable": {
    "version": [
-    20220704,
-    659
+    20220919,
+    631
    ],
-   "commit": "1af58bd6358e934c05830c4689a3eb576b9d6daf",
-   "sha256": "16ph5xdiw9hgrlj6p38vdl8mj1xgg3pdzfl5993c8kimk1nk3cvr"
+   "commit": "ad3aa8f4fa0d1b20f8526536f0ac35386f521372",
+   "sha256": "18rlqd4wssvx1497c599a9j54cb8zqjkwb60z10dff4z0xjlri8b"
   },
   "stable": {
    "version": [
@@ -101801,11 +101871,11 @@
   "repo": "ideasman42/emacs-sidecar-locals",
   "unstable": {
    "version": [
-    20220917,
-    417
+    20220921,
+    501
    ],
-   "commit": "ce8c9340916d768dd2ceedf85beccefba2d3c6b9",
-   "sha256": "101wc83cw0774xbr7d5n8yl2qsfyk56gas4qk16s9jmk17x6bfwm"
+   "commit": "4175fe207de8530474c4ec368d4507ddf97dc412",
+   "sha256": "04abaql2l8y8na0rcl8hhpc7bjyiv2bylvvikcpzazdj75zgjcni"
   }
  },
  {
@@ -101816,11 +101886,11 @@
   "repo": "emacs-sideline/sideline",
   "unstable": {
    "version": [
-    20220911,
-    1609
+    20220922,
+    508
    ],
-   "commit": "48714f3503d16469dac325dbc909a4a9a3e4a804",
-   "sha256": "0577rn5zj811ky3n33n831ws7cpcqzimf8h8l51y6rq7q8xa6j53"
+   "commit": "0bfdb6274cda0c19424c78804086ed93df96b4bb",
+   "sha256": "0qmva8bhanlrm3s46kmamx4zcais1hxm26gjq4d3q2z598bq46a5"
   },
   "stable": {
    "version": [
@@ -104358,26 +104428,26 @@
   "repo": "emacsfodder/emacs-soothe-theme",
   "unstable": {
    "version": [
-    20220913,
-    33
+    20220922,
+    349
    ],
    "deps": [
     "autothemer"
    ],
-   "commit": "b3452a86befe2754f282f75efb60adb4bc5d364e",
-   "sha256": "1y43fh7zwbr743nmnisqqwzbhi1mj5vcc0qrjg7zr1glm344vcd4"
+   "commit": "d8aee0fca549d535ebb7b5fd1a8017f12925d16b",
+   "sha256": "1bcwm07j0w8876vlzfpyh789n00w5dafx42zdbl612dpf6awika4"
   },
   "stable": {
    "version": [
     2,
     1,
-    6
+    8
    ],
    "deps": [
     "autothemer"
    ],
-   "commit": "a9e6e47cb90182f75a748fffab87c974f76489fc",
-   "sha256": "121z0n96kvb013d4p47av69kzxwszsam4fc0dlsy5sf2gahnkd4g"
+   "commit": "d8aee0fca549d535ebb7b5fd1a8017f12925d16b",
+   "sha256": "1bcwm07j0w8876vlzfpyh789n00w5dafx42zdbl612dpf6awika4"
   }
  },
  {
@@ -104897,11 +104967,11 @@
   "repo": "condy0919/spdx.el",
   "unstable": {
    "version": [
-    20220913,
-    204
+    20220923,
+    205
    ],
-   "commit": "77a896d367f7cf08bc7411d22090109d367d5c91",
-   "sha256": "1hbc2545ghz6mvi4jwkdgjca4hilawd808m2wisa1frivjcfs5dx"
+   "commit": "cb733ffbb621c0c3eb3a7ab349c33df41dbcce72",
+   "sha256": "03xfszsgqf3wvbnavnnkfj6j931dfzlj1skljmjvg5831c06ifl9"
   }
  },
  {
@@ -105630,11 +105700,11 @@
   "repo": "srfi-explorations/emacs-srfi",
   "unstable": {
    "version": [
-    20220812,
-    2051
+    20220922,
+    1947
    ],
-   "commit": "a17dabd0c45c4481de48e00ce390f5968d95111d",
-   "sha256": "0031xdisf7s57mpqv44f6lwnqmhb51xg25hy2r30x801mz0v8caw"
+   "commit": "72bd263bc3171c5a2123441a4ed89ef9dbbfca02",
+   "sha256": "0v2v9fvwqgpxy9dnb2ymfga28rvxsxd5miby953qyjcbgrg7md47"
   },
   "stable": {
    "version": [
@@ -107181,14 +107251,14 @@
   "repo": "swift-emacs/swift-mode",
   "unstable": {
    "version": [
-    20220709,
-    602
+    20220924,
+    648
    ],
    "deps": [
     "seq"
    ],
-   "commit": "cdd194cbadcee724a9813da386f0a612082b1ab1",
-   "sha256": "16c5xfc29gi8mv0liy8n689zy8fp8jbymljik3qpcazrhyav7rf7"
+   "commit": "f4529efa453f2f3051e2c8f772cd9da80147b93d",
+   "sha256": "01dw8azlwfs6x9arl4kd28s03pqvza79g7dhw54v2rg42g3hpdx5"
   },
   "stable": {
    "version": [
@@ -108291,11 +108361,11 @@
   "repo": "trevdev/tangonov-theme",
   "unstable": {
    "version": [
-    20220825,
-    1535
+    20220923,
+    1513
    ],
-   "commit": "3c0000e3eb0ad5ec56e4415ed10c80f0eaba498b",
-   "sha256": "08v3a0g7zfz07pgmqxykvrp5bfgyqj2rk0d6qs12mxbm3v58hljf"
+   "commit": "084e3a7fe3c3af0aef75f2290b939185baa1f4a4",
+   "sha256": "175ly9d5ccz196bl3gvaa1xgrivl68vjdic5nx1171lrnv8pbx45"
   }
  },
  {
@@ -108345,11 +108415,11 @@
   "repo": "saf-dmitry/taskpaper-mode",
   "unstable": {
    "version": [
-    20220917,
-    1841
+    20220924,
+    1232
    ],
-   "commit": "57ee92578f69b8fddd06f185ca657939f35f1bda",
-   "sha256": "0833yi7dqynxklc7f010y6q9pwwgqa28n5fdgas8vhd4rskc7h28"
+   "commit": "566dd054ff70d9bfe26d6db448fcf4cc9c0623f1",
+   "sha256": "14qnyb8vjxlw0qz8bkbpylbjw29pjwkj9k50qi6lmggmlw8x448f"
   },
   "stable": {
    "version": [
@@ -108591,16 +108661,16 @@
   "repo": "dbordak/telephone-line",
   "unstable": {
    "version": [
-    20220424,
-    400
+    20220919,
+    1412
    ],
    "deps": [
     "cl-generic",
     "cl-lib",
     "seq"
    ],
-   "commit": "6f3455a365912e8f0c45a2240ea79507dee45ade",
-   "sha256": "1hnd6wnc52sc0ckriqnhaz64pyjk027y0dpcmh2zhpd27i8d4hmq"
+   "commit": "ab518000fdcd9a6600bcbf97f3ff028314465ddf",
+   "sha256": "14qgjix39r8agw87yv7j3fpqv24xdys6kycab83g99xy20k4cjm3"
   },
   "stable": {
    "version": [
@@ -109707,11 +109777,11 @@
    "version": [
     2022,
     9,
-    12,
+    19,
     0
    ],
-   "commit": "15bd082035f822ef7532d6021b4633d1b4b3568c",
-   "sha256": "0l5qr8j2pfxnxwi2xab7999l7wn3b85g9y57ac1p7wy3wdl9b8b7"
+   "commit": "2f0283d9c28cb792e846cbb7718bfa073943869d",
+   "sha256": "1dv6c23656mfb9advmipy0dlh1z6qql9iv2y3m7k8fkchigc9pmw"
   }
  },
  {
@@ -110057,11 +110127,11 @@
   "repo": "aimebertrand/timu-spacegrey-theme",
   "unstable": {
    "version": [
-    20220828,
-    1639
+    20220922,
+    1439
    ],
-   "commit": "0fe44da805fa52267bb637b60b87d712b1378940",
-   "sha256": "0gfcwwp75md17w29ksi1hwbqxg2m5cgg9dif192alka34wfz0m17"
+   "commit": "80d227124e4bb6f8fbf613187fda77b7a16be9df",
+   "sha256": "0zc7imlrl367zhdr2hfygk8fj2zfj7p46i9593jqbhjq7w5hpha5"
   },
   "stable": {
    "version": [
@@ -110419,11 +110489,11 @@
   "repo": "tok/tok-theme",
   "unstable": {
    "version": [
-    20220917,
-    1658
+    20220924,
+    1242
    ],
-   "commit": "e18455146bc8bb73beac5d5fa060c6a2ef656bec",
-   "sha256": "1dm5a5yyk3xrv83n5dxxqrc261i1d4nzx5bwyj8g8ki0rpz8ykdi"
+   "commit": "99b3cbd44470c2c345f3516a9d58a4d1c847a12a",
+   "sha256": "1d12qf6gv3i6wjmqr4vpcq08b112jnwikll4ra5w86l9dbfk12wi"
   }
  },
  {
@@ -110933,14 +111003,14 @@
   "repo": "magit/transient",
   "unstable": {
    "version": [
-    20220915,
-    1511
+    20220918,
+    2101
    ],
    "deps": [
     "compat"
    ],
-   "commit": "555792f71e0ad41a08ab50cce26e229d5769aeea",
-   "sha256": "0zdgn80g19rj4985876vh57spwwdsngbi0my8gjrmdbp128vi03g"
+   "commit": "097f5be6e0c228790a6e78ffee5f0c599cb58b20",
+   "sha256": "12x23xkm6h63lqa3bxhjjf943pf918gh49fbxgfh2y4vb358xgyj"
   },
   "stable": {
    "version": [
@@ -111090,20 +111160,20 @@
   "repo": "jcs-elpa/transwin",
   "unstable": {
    "version": [
-    20220704,
-    640
+    20220921,
+    827
    ],
-   "commit": "209b410f406ab4db5bb357d8f5b305982d3dea4b",
-   "sha256": "053x782qwrr0f00l3335sjc2hk2475lxps4lbnafzk3gavgcp4x6"
+   "commit": "e4a1fe564224bce61fbf72ad6f12805078cbf8db",
+   "sha256": "0yiwm91i6mqgz56pl38nlg862djahl21bm54j3ldgz43xyzmw8x4"
   },
   "stable": {
    "version": [
     0,
     1,
-    3
+    4
    ],
-   "commit": "20694aae145edd6ad496a395ef1a53ab37a59521",
-   "sha256": "01afsgkzn5y4ld5m1gmvai8pgdy73kmllivmz18a2q9fdrgaa6xb"
+   "commit": "ed0156a98b6fce94da9045bdffe369f390b70c0c",
+   "sha256": "13q9mm76pp2h3jhp5kyc3gynzzzzaiczhkc1lvwq1zmrca9bavr2"
   }
  },
  {
@@ -111703,11 +111773,11 @@
   "repo": "volrath/treepy.el",
   "unstable": {
    "version": [
-    20191108,
-    2217
+    20220919,
+    759
    ],
-   "commit": "306f7031d26e4ebfc9ff36614acdc6993f3e23c3",
-   "sha256": "09k95b846mzak62acyzrmqvc7kwkni14w8d74079kr7lnar9g6zq"
+   "commit": "de1a2ddc3fd7152d0bfbd9e14312ff8a4864ab2b",
+   "sha256": "15dm6ccwr4k8dir384417hn7cg3alczrpx7xqf1sfady7q85xcv4"
   },
   "stable": {
    "version": [
@@ -114919,11 +114989,11 @@
   "repo": "thanhvg/emacs-virtual-comment",
   "unstable": {
    "version": [
-    20220916,
-    2155
+    20220921,
+    221
    ],
-   "commit": "d6b9f469fb7b98c68b05e55e0dd573328238472f",
-   "sha256": "14hwq8pzkd0zzjmgav34lbhzvrsxahdjib3g7721h1fcrm618lqc"
+   "commit": "b0c2ac4a9d625b5f4f329bbab879ad86cd7056bd",
+   "sha256": "052djdwlg2bx0smy4xbcniqb48q0nwfbigf98s2330ngpjk7112a"
   }
  },
  {
@@ -115239,11 +115309,11 @@
   "repo": "emacs-vs/vs-dark-theme",
   "unstable": {
    "version": [
-    20220817,
-    733
+    20220923,
+    1634
    ],
-   "commit": "2b318c25268c9e5d9cf4788ba8655154032240d3",
-   "sha256": "1jfmywkygzm1nbcbz5prqw5vyilxzssnwp6ny1vq3jl2zmmjhalq"
+   "commit": "d03f8d4eb43e89f64985eb661be9a6265588585d",
+   "sha256": "1fx7fh367fl2q0s8j3nbgrb8hg82bllibds73nyvdh0v4ffhcl9k"
   },
   "stable": {
    "version": [
@@ -115262,11 +115332,11 @@
   "repo": "emacs-vs/vs-light-theme",
   "unstable": {
    "version": [
-    20220817,
-    737
+    20220923,
+    1634
    ],
-   "commit": "b64f84fe4948254e93a3582d92414922437b0476",
-   "sha256": "1mxdmw0569va6ic7dx3y64qw2sdxx6vn1zgz739rjkcsmyd0807n"
+   "commit": "0d324e0c536e990dd6592d88b2f41c34e4c18af1",
+   "sha256": "15l43fb22vybpcbb4a5m0m5sxc8lhgfdznwpd58ck6xdhqzvyjfz"
   },
   "stable": {
    "version": [
@@ -119045,26 +119115,26 @@
   "repo": "zkry/yaml-pro",
   "unstable": {
    "version": [
-    20220901,
-    311
+    20220919,
+    1312
    ],
    "deps": [
     "yaml"
    ],
-   "commit": "22121b234b484bbf9735c6122ce00663b80608ca",
-   "sha256": "1w2fpl3cidx4cy34wf8nx9ybwq6f69v4vc90zq7h70qmc9jm0phy"
+   "commit": "36d340b27a008478466e0158c8ef4098230bfe49",
+   "sha256": "1m8vkhr4yqwkgmd0inlmmc6bv9x065q9anv0gy2vl15lss1cyljk"
   },
   "stable": {
    "version": [
     0,
-    1,
-    5
+    2,
+    2
    ],
    "deps": [
     "yaml"
    ],
-   "commit": "22121b234b484bbf9735c6122ce00663b80608ca",
-   "sha256": "1w2fpl3cidx4cy34wf8nx9ybwq6f69v4vc90zq7h70qmc9jm0phy"
+   "commit": "36d340b27a008478466e0158c8ef4098230bfe49",
+   "sha256": "1m8vkhr4yqwkgmd0inlmmc6bv9x065q9anv0gy2vl15lss1cyljk"
   }
  },
  {
@@ -119370,11 +119440,11 @@
   "url": "https://www.yatex.org/hgrepos/yatex",
   "unstable": {
    "version": [
-    20211203,
-    2212
+    20220924,
+    325
    ],
-   "commit": "907de32064c99c25fb49072438be7c1034892af3",
-   "sha256": "1anb8cwh2ph0nxxmsbi0kjkljxdsprdp4q2akqgb1xjpnlyf5g5j"
+   "commit": "86ceef677ca2804f00cb966b538a27928a28fe77",
+   "sha256": "1n6y4gyxshmrx5600wmh19v500birj2xnaz609c3x14nlxwnfb33"
   },
   "stable": {
    "version": [
@@ -120004,15 +120074,15 @@
   "repo": "EFLS/zetteldeft",
   "unstable": {
    "version": [
-    20220914,
-    1351
+    20220921,
+    1949
    ],
    "deps": [
     "ace-window",
     "deft"
    ],
-   "commit": "045f34532d3d96f08ccca2ab2b34354ff6078c63",
-   "sha256": "14w83b3k5vyf96kni8hm82cs54xwlaidcsi5cnw3jrsisv5nf8qn"
+   "commit": "29fa4c9708046f40199106eceaa14ceb58648be9",
+   "sha256": "1z19x12rq7kwacfkzqqviqnxa2ija60pk587ic6vyd0xls4v025a"
   },
   "stable": {
    "version": [
