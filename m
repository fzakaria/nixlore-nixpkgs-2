From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] melpa-generated: updated at 2022-02-27
Date: Sun, 27 Feb 2022 23:44:29 +0000
Message-ID: <162130.patch.f0f954ab65a7@nixpkgs.nixlore.dev>
In-Reply-To: <162130@nixpkgs.nixlore.dev>
References: <162130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162130/commits/f0f954ab65a76c76668dfd1fa754edd2b2591b92
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/recipes-archive-melpa.json | 583 +++++++++++-------
 1 file changed, 348 insertions(+), 235 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index 0d5f267f5a10..0afde2c5c33b 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -1893,8 +1893,8 @@
    "deps": [
     "consult"
    ],
-   "commit": "425e46cbc44d532b5bcacd90ad55b784834e536b",
-   "sha256": "0r51mf9s2cbh3qq4y04rc4b5x6b4qfqd5n5ix8xsq5x154ivmfcj"
+   "commit": "4d65f37a22425cf41c02862522a76e5688998591",
+   "sha256": "051k54mrq03574lni5nqabmhpbcgpjlm0vjn0yi7h4g0wl299ab6"
   },
   "stable": {
    "version": [
@@ -3189,11 +3189,11 @@
   "repo": "bastibe/annotate.el",
   "unstable": {
    "version": [
-    20220128,
-    1118
+    20220225,
+    1955
    ],
-   "commit": "0cfad246ee4c1297efa399e3d2c6ebb8bb46288b",
-   "sha256": "1g4gyf087h98njzzjj23n114zhrlg2z1ab7d3v4438wph6c7my14"
+   "commit": "5bf59f80389d03f11bc0daa7b9cb24a0bc29f6c5",
+   "sha256": "0xkv0b8d8zywv86160bxhb5z7v401lzgqssagk08rzvb3vrrjf31"
   },
   "stable": {
    "version": [
@@ -3231,8 +3231,8 @@
     20200914,
     644
    ],
-   "commit": "90c30a8e8d37b606decfabf7b52d37022ea5b3a6",
-   "sha256": "1vxx4h33dx14hrpgch7xk7y83cdxj6vamma2hanzjgwjq7wvdck3"
+   "commit": "6b13364d36eeb60d8ec15eaf8effe23c73401900",
+   "sha256": "1mjsxi18rv83wggp53iyh0dzp8y6jy3azqklkr9rmh6xjqb68a30"
   },
   "stable": {
    "version": [
@@ -5655,8 +5655,8 @@
     "avy",
     "embark"
    ],
-   "commit": "f741dab05b09beb18e0a7e87f5b80ea462ca44a2",
-   "sha256": "1mw3qf1bn0033yajll05f8k3wvvqld1j6qzhbzppnk95kp9vgknm"
+   "commit": "8cb3f7655a7868cebe756c1f6c9f2d07ca4da5d4",
+   "sha256": "1w1swb8qqqzp0b665bd8pbjykgy0523n1wjxwwd0jbma58c4j5xs"
   },
   "stable": {
    "version": [
@@ -7577,26 +7577,26 @@
   "repo": "Artawower/blamer.el",
   "unstable": {
    "version": [
-    20220224,
-    1940
+    20220227,
+    1237
    ],
    "deps": [
     "a"
    ],
-   "commit": "45d04ac3935ade2b1e856115c69a32f11e3e7585",
-   "sha256": "0f2b3i22xl0j8j6b3i5vbfqfn1irylslwk4xvm3w0sk2pghi93y2"
+   "commit": "44cca9a637c967b8b0b6385f29572bd3b2999a53",
+   "sha256": "12ccpncf3l5pl5hmn9vaixwm34jy8rpf8iyyn3srj3v8mak3xsa0"
   },
   "stable": {
    "version": [
     0,
     4,
-    2
+    3
    ],
    "deps": [
     "a"
    ],
-   "commit": "45d04ac3935ade2b1e856115c69a32f11e3e7585",
-   "sha256": "0f2b3i22xl0j8j6b3i5vbfqfn1irylslwk4xvm3w0sk2pghi93y2"
+   "commit": "44cca9a637c967b8b0b6385f29572bd3b2999a53",
+   "sha256": "12ccpncf3l5pl5hmn9vaixwm34jy8rpf8iyyn3srj3v8mak3xsa0"
   }
  },
  {
@@ -9875,11 +9875,11 @@
   "repo": "minad/cape",
   "unstable": {
    "version": [
-    20220225,
-    1627
+    20220227,
+    316
    ],
-   "commit": "2ad8edf9d992034b6e1e46315d72801b9e3aa1e5",
-   "sha256": "01kshih48hvwdn5gyif5z2vqyhx8h12zs6ygkmqyif5lzm4sqmdc"
+   "commit": "fc7a20be524d0faa848ba2a16a80767a445a1391",
+   "sha256": "1dwbvixk2zr2k061zrljr933l2gpkx672d1d67gbz5znz4sbjsgh"
   },
   "stable": {
    "version": [
@@ -10271,8 +10271,8 @@
     20210501,
     820
    ],
-   "commit": "eede626d70953715d2405b325dcb151b7cb597e7",
-   "sha256": "16hqnq6nssf7igv7v0izlcx5hyax5gkjscsxnc6ninp78qardfh3"
+   "commit": "ac0777ace98b6e8a8a10aa2302d51efeaa6f7893",
+   "sha256": "0r4ichirlmw6hsgq74kwnw235a85lkn528322rvd1zl1iir0ffsc"
   }
  },
  {
@@ -10320,8 +10320,8 @@
     20200904,
     1431
    ],
-   "commit": "eede626d70953715d2405b325dcb151b7cb597e7",
-   "sha256": "16hqnq6nssf7igv7v0izlcx5hyax5gkjscsxnc6ninp78qardfh3"
+   "commit": "ac0777ace98b6e8a8a10aa2302d51efeaa6f7893",
+   "sha256": "0r4ichirlmw6hsgq74kwnw235a85lkn528322rvd1zl1iir0ffsc"
   }
  },
  {
@@ -12798,8 +12798,8 @@
     20210104,
     1831
    ],
-   "commit": "0883ab385a8d15075cab99a265a20131a37b506d",
-   "sha256": "08rhvnhs8ijcsnlvbh40s64zxksjmwjlskv0rxpv1n70jky46fxi"
+   "commit": "a2513bb55e05bb503f6c0a0122eed17a33aa1354",
+   "sha256": "0jgjn78y3kmfmzyhvp3j0lclaxfpa8im7d8gvvzr5qv1j83dprdr"
   },
   "stable": {
    "version": [
@@ -16004,11 +16004,11 @@
   "repo": "minad/consult",
   "unstable": {
    "version": [
-    20220224,
-    1532
+    20220227,
+    1400
    ],
-   "commit": "95d1851567637325425c0956adbf711c801dd45c",
-   "sha256": "13mf0qrpyq8p1py4csqp49za18r6v61ibpcgiyprr6wiv3vmkg7p"
+   "commit": "782a90da29568a79259464c1c11854a3e16ea36e",
+   "sha256": "01f16chhk4s53xmrl6c3a4nac8qmx6cdwlmxkhnc7a032njgd9bi"
   },
   "stable": {
    "version": [
@@ -16228,6 +16228,25 @@
    "sha256": "07qbm5p4cfrrwyp8a5sw0wkdhnqbappz4xjlnjil2krhj9g39q78"
   }
  },
+ {
+  "ename": "consult-project-extra",
+  "commit": "c7df62c7b77134617aa018025736a37760fad471",
+  "sha256": "0s77hk2iq0q77cdw1j805a5w74hrcj6fvpwk1y9yy0bp0w4gcr4m",
+  "fetcher": "github",
+  "repo": "Qkessler/consult-project-extra",
+  "unstable": {
+   "version": [
+    20220222,
+    1825
+   ],
+   "deps": [
+    "consult",
+    "project"
+   ],
+   "commit": "b2a7062251b101aa9d1ba6c1f3f65c69ebdfd784",
+   "sha256": "14ji1vjj265j0chn3fk9ncm4l66j6jq0g2nq5qz94qnpk1fadf8s"
+  }
+ },
  {
   "ename": "consult-projectile",
   "commit": "ba7bac7fc95ba11094d3ad64d658be0ec7a16817",
@@ -16255,14 +16274,14 @@
   "url": "https://codeberg.org/jao/consult-recoll.git",
   "unstable": {
    "version": [
-    20211113,
-    1958
+    20220227,
+    2050
    ],
    "deps": [
     "consult"
    ],
-   "commit": "42dea1d40fedf7894e2515b4566a783b7b85486a",
-   "sha256": "0nzch4x58vgvmcjr6p622lkzms2gvjfdgpvi6bbj5qdzkln5q23a"
+   "commit": "228306eeda8c57db45609ca068f60ee433367c17",
+   "sha256": "0rxfxws0d65sdjph91g77a2sy1k90y9hgyps4da0a6kvbm3zprgg"
   },
   "stable": {
    "version": [
@@ -18584,8 +18603,8 @@
     20211111,
     1407
    ],
-   "commit": "b7ff8224f56af256245d691af589ab10126126d3",
-   "sha256": "1irhh1320zr19z8i6vphhmga3zymqi6xmnzl4a8ciqwyw2p3hc57"
+   "commit": "11a9e73a4e67b162b10d3db70b513b4d14bb7a43",
+   "sha256": "0dh67z7aq7jq8bjdi1k7j1c3sb2b9xm8p147qv4rlllfgfqxnmig"
   },
   "stable": {
    "version": [
@@ -18792,8 +18811,8 @@
   "repo": "emacs-lsp/dap-mode",
   "unstable": {
    "version": [
-    20220219,
-    1917
+    20220226,
+    1848
    ],
    "deps": [
     "bui",
@@ -18805,8 +18824,8 @@
     "posframe",
     "s"
    ],
-   "commit": "1880ac680cd7389d2169886dff09f79017e1d28e",
-   "sha256": "069l0dkngj1sbcx3g31r8kgm7i75xbbbd8d5m4qf3mqqx4fx5sdj"
+   "commit": "6933fca0b53ea5d2d65a0545e5a4ae6424d32e9b",
+   "sha256": "1m99z72qmq4ghaiv5s9bqzx4aj1wj4r1d233h6a92hw7kdd9hj0l"
   },
   "stable": {
    "version": [
@@ -19489,15 +19508,15 @@
   "repo": "skk-dev/ddskk",
   "unstable": {
    "version": [
-    20220210,
-    2155
+    20220227,
+    1955
    ],
    "deps": [
     "ccc",
     "cdb"
    ],
-   "commit": "eede626d70953715d2405b325dcb151b7cb597e7",
-   "sha256": "16hqnq6nssf7igv7v0izlcx5hyax5gkjscsxnc6ninp78qardfh3"
+   "commit": "ac0777ace98b6e8a8a10aa2302d51efeaa6f7893",
+   "sha256": "0r4ichirlmw6hsgq74kwnw235a85lkn528322rvd1zl1iir0ffsc"
   }
  },
  {
@@ -20181,11 +20200,11 @@
   "repo": "astoff/devdocs.el",
   "unstable": {
    "version": [
-    20220224,
-    1712
+    20220226,
+    925
    ],
-   "commit": "4f64975c609e5b052a7dee8f96bc3a025a4a581b",
-   "sha256": "0zd2nxg3rhgni4drb3sd3llnm4wzd0ijxagvpp4irph30qvhm78d"
+   "commit": "cdc1a7cc3f05235883ffb098fe1c5a8963ed06e2",
+   "sha256": "1r84yimb8dc1i6ybc2vngvv38ypfnjwrbp93n13h9ij2p9dmxl8p"
   }
  },
  {
@@ -22737,11 +22756,11 @@
   "repo": "progfolio/doct",
   "unstable": {
    "version": [
-    20220220,
-    456
+    20220227,
+    205
    ],
-   "commit": "1e3c1962558d6545e453583793e1d48417d4ef14",
-   "sha256": "0zkixr30wxgym9440hkr8996b0d1i8jj04alwd7cmnh8vkwijxfx"
+   "commit": "4033a8fd8681d3989550f7a2532d6b4e3c45bfe8",
+   "sha256": "1vfwxjn86rprfz3cfc6w6hw5lqnbh093kydv0lapgz508f5yjazg"
   }
  },
  {
@@ -23479,19 +23498,19 @@
   "repo": "jscheid/dtrt-indent",
   "unstable": {
    "version": [
-    20220111,
-    1234
+    20220226,
+    1354
    ],
-   "commit": "926fc4260c3f71f5aac2e0becb9ee435a4124d5d",
-   "sha256": "1jq59zac8jwdkp5lc01ygi7f5wlx4bnzkmrsa4j57w0xn70lbkjv"
+   "commit": "66fc30af02901db023e464a24d2b5fb3ff472794",
+   "sha256": "0ihwmkxgbd0mgfvzisjiwvyypa9z21ckyxdnkf9y5lxywjyr39zh"
   },
   "stable": {
    "version": [
     1,
-    6
+    7
    ],
-   "commit": "226581d667f11d69474aa4df3ce90f7ec69fe439",
-   "sha256": "1kad2inc9k2z65if26vfiw098yklzxdx9fw8a6yicb87jgc1cz36"
+   "commit": "66fc30af02901db023e464a24d2b5fb3ff472794",
+   "sha256": "0ihwmkxgbd0mgfvzisjiwvyypa9z21ckyxdnkf9y5lxywjyr39zh"
   }
  },
  {
@@ -24430,6 +24449,21 @@
    "sha256": "0nx1blkvnzrxd2l7ckdihm9fvq5vkcghf6qccagkjzk4zbdalz30"
   }
  },
+ {
+  "ename": "echo-bar",
+  "commit": "86a702ef21febcfc227c1f2b64a7e795403a81c6",
+  "sha256": "1zi6qnqmbscl36iafblhshz5hrm5z1phzzb6swz1ryw23808skyr",
+  "fetcher": "github",
+  "repo": "qaiviq/echo-bar.el",
+  "unstable": {
+   "version": [
+    20220222,
+    214
+   ],
+   "commit": "06cc8ef88f3b054f676b76815879bd6c71107591",
+   "sha256": "00cipip1zlfag1mrqi887qq2a3zf4n39a0z5h3vsv38zslq1rz7x"
+  }
+ },
  {
   "ename": "eclim",
   "commit": "1e9d3075587fbd9ca188535fd945a7dc451c6d7e",
@@ -25033,11 +25067,11 @@
   "repo": "sinic/ednc",
   "unstable": {
    "version": [
-    20201122,
-    25
+    20220226,
+    1619
    ],
-   "commit": "537e2e165984b53b45cf760ea9e4b86794b8a09d",
-   "sha256": "07cnp40rbl2p4mn40cib6mvby1svxqd8kb3dxb3a8idb736nzqrp"
+   "commit": "bf588399e241742962613ce2a96f0cffc86417f6",
+   "sha256": "0y0rxiqa1vxz4ylhagr9mnh1x4lghg1md3k1pqzciq9gnqgl3fpn"
   }
  },
  {
@@ -26923,8 +26957,8 @@
   "repo": "jcollard/elm-mode",
   "unstable": {
    "version": [
-    20220220,
-    1657
+    20220227,
+    931
    ],
    "deps": [
     "f",
@@ -26932,8 +26966,8 @@
     "s",
     "seq"
    ],
-   "commit": "70734a1eed6f008135c197e115ca5f197e47ee0b",
-   "sha256": "1dgk8r1mbc6lmji4by0111sx61zmwlnbi1jd2k1bydhdmbpdi04w"
+   "commit": "d4e434fa1857ba2f58d27c7520ebeac0515cd140",
+   "sha256": "0vqqi7g2xwsldmgffi1ygfv87qar6xyqk9r2j23hpyqjh9pzcvx5"
   },
   "stable": {
    "version": [
@@ -27945,11 +27979,11 @@
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20220223,
-    2258
+    20220225,
+    2232
    ],
-   "commit": "f741dab05b09beb18e0a7e87f5b80ea462ca44a2",
-   "sha256": "1mw3qf1bn0033yajll05f8k3wvvqld1j6qzhbzppnk95kp9vgknm"
+   "commit": "8cb3f7655a7868cebe756c1f6c9f2d07ca4da5d4",
+   "sha256": "1w1swb8qqqzp0b665bd8pbjykgy0523n1wjxwwd0jbma58c4j5xs"
   },
   "stable": {
    "version": [
@@ -27975,8 +28009,8 @@
     "consult",
     "embark"
    ],
-   "commit": "f741dab05b09beb18e0a7e87f5b80ea462ca44a2",
-   "sha256": "1mw3qf1bn0033yajll05f8k3wvvqld1j6qzhbzppnk95kp9vgknm"
+   "commit": "8cb3f7655a7868cebe756c1f6c9f2d07ca4da5d4",
+   "sha256": "1w1swb8qqqzp0b665bd8pbjykgy0523n1wjxwwd0jbma58c4j5xs"
   },
   "stable": {
    "version": [
@@ -29541,8 +29575,8 @@
     20200914,
     644
    ],
-   "commit": "90c30a8e8d37b606decfabf7b52d37022ea5b3a6",
-   "sha256": "1vxx4h33dx14hrpgch7xk7y83cdxj6vamma2hanzjgwjq7wvdck3"
+   "commit": "6b13364d36eeb60d8ec15eaf8effe23c73401900",
+   "sha256": "1mjsxi18rv83wggp53iyh0dzp8y6jy3azqklkr9rmh6xjqb68a30"
   },
   "stable": {
    "version": [
@@ -29566,8 +29600,8 @@
     20220215,
     1844
    ],
-   "commit": "b5f0062fc16549b5836f58105e88c7a458e78470",
-   "sha256": "1r7sb4m2whfs7fnfihf7i10484vzd26ljvfx2j6wll0zmd842avs"
+   "commit": "d469db4ddf72479a42b60f5337504fb53b65079e",
+   "sha256": "1mp8c7hfrdbxp6h51fkqi3ri3fqxwapgp9qbggw1jfpqlsjga8lm"
   },
   "stable": {
    "version": [
@@ -32072,14 +32106,14 @@
   "repo": "Somelauw/evil-org-mode",
   "unstable": {
    "version": [
-    20211117,
-    2046
+    20220227,
+    1024
    ],
    "deps": [
     "evil"
    ],
-   "commit": "26ad08b5f629370f57690315102140878891ef61",
-   "sha256": "0i36pc7kb5ysk8hm1ll6dq5y6xpl19nm3ap64gzi3b3p94wn6jl0"
+   "commit": "0d10ff7bb9a3a93d25cd91018b17f0a052b335f3",
+   "sha256": "15g47xgpswzc8lz7qdbbzfcq1n9m4474qa2jkg43l8d5ali8qa7z"
   },
   "stable": {
    "version": [
@@ -42862,8 +42896,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "44c58868c997f0b86d66faeed2f0b29064f8d0b9",
-   "sha256": "0yd5h61ykl1kmcla1z71kwi0yikax817da77fxz29l6mv85dlsfm"
+   "commit": "0f96d398346293b4d1f60dd878a490c25917cd8a",
+   "sha256": "1q948ihwfr55spa81vpg3lih6bc0vappl0xlgdagh7m55mg561bm"
   },
   "stable": {
    "version": [
@@ -47793,15 +47827,15 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20220225,
-    727
+    20220226,
+    2016
    ],
    "deps": [
     "helm-core",
     "popup"
    ],
-   "commit": "fbe5eb03255c18466162253c60db7b6ca50f32b4",
-   "sha256": "11n5rwcw4ky96na3gbfxcdwcp0x4dnrqadpgzkcz2pv8s5ih8g1y"
+   "commit": "f030e584b7f2c8679297ce960cedbdf0f7e7e86e",
+   "sha256": "0y1d8kh0swpgplqji5cmpd2xpaywd3zr3qc4msdw9lvylnrkrdgn"
   },
   "stable": {
    "version": [
@@ -48706,8 +48740,8 @@
    "deps": [
     "async"
    ],
-   "commit": "fbe5eb03255c18466162253c60db7b6ca50f32b4",
-   "sha256": "11n5rwcw4ky96na3gbfxcdwcp0x4dnrqadpgzkcz2pv8s5ih8g1y"
+   "commit": "f030e584b7f2c8679297ce960cedbdf0f7e7e86e",
+   "sha256": "0y1d8kh0swpgplqji5cmpd2xpaywd3zr3qc4msdw9lvylnrkrdgn"
   },
   "stable": {
    "version": [
@@ -54590,14 +54624,14 @@
   "repo": "maxking/hyperkitty.el",
   "unstable": {
    "version": [
-    20200927,
-    106
+    20220226,
+    1951
    ],
    "deps": [
     "request"
    ],
-   "commit": "ad65766fee2675bf123491544707b056b89b52ce",
-   "sha256": "1h819sxbzpcnr6mkl6aw9qxhyhkydppwwwqsgyw9qfil9sk8hyff"
+   "commit": "2c1d22ff017d096c359aa151e6a29f7214a58118",
+   "sha256": "1ymrzy0l6r6kvrf6p6xwb8dlg4gj8h14xam56d94fbh6mhr53z50"
   },
   "stable": {
    "version": [
@@ -56183,11 +56217,11 @@
   "repo": "jcs-elpa/indent-control",
   "unstable": {
    "version": [
-    20210508,
-    309
+    20220227,
+    653
    ],
-   "commit": "2bc911df2055ec42a0cda12a0a14bfffaf997f86",
-   "sha256": "0vbr0s6bsba7f5pbrdaz693pmyzd89vsky5bsblq0qbd4na6wy8m"
+   "commit": "73682aac9aff60937a5f0187b1896c8f78f1b9cc",
+   "sha256": "195mpasf89jwr35q3gbcq286hx2siv9asyki4bz5wx175yp3yjjk"
   },
   "stable": {
    "version": [
@@ -60579,8 +60613,8 @@
   "repo": "psibi/justl.el",
   "unstable": {
    "version": [
-    20220220,
-    1315
+    20220226,
+    1619
    ],
    "deps": [
     "f",
@@ -60588,13 +60622,13 @@
     "transient",
     "xterm-color"
    ],
-   "commit": "df699c9f110e17a104b20391963e84f261283c9a",
-   "sha256": "13c2wa7izvksj9m2c2ar4x8bamayrrc7kvxyqj5i50ddf66z79yy"
+   "commit": "73cb3a8f519dd555f73b981ac9c803b7489ce25b",
+   "sha256": "0d68zhzclvnhyxvb0l6a841mvbfawvzryrpck36x06wy3899jn5l"
   },
   "stable": {
    "version": [
     0,
-    5
+    6
    ],
    "deps": [
     "f",
@@ -60602,8 +60636,8 @@
     "transient",
     "xterm-color"
    ],
-   "commit": "b0c1fa0ea5317220e573ed29a2607e5f583111ee",
-   "sha256": "1ki0vbyylgg041vc70l3j7w28sri612mrgn425d5jyz1gdrg4d3s"
+   "commit": "73cb3a8f519dd555f73b981ac9c803b7489ce25b",
+   "sha256": "0d68zhzclvnhyxvb0l6a841mvbfawvzryrpck36x06wy3899jn5l"
   }
  },
  {
@@ -61765,8 +61799,8 @@
     20210318,
     2106
    ],
-   "commit": "2effe2ed03cebfd11746b1131eef3dd59205cfaf",
-   "sha256": "1m2bmblvwmlsprhwi92r9ihaddrbwas7fkhxi1cy87w9x4dvwjmq"
+   "commit": "71aca81024898c9c6ef88962bddc5462a93ffa0c",
+   "sha256": "05w51blhz9527idrky4c9j24vqlk7dnygws4ynsp78icn3lmixx6"
   },
   "stable": {
    "version": [
@@ -63846,17 +63880,17 @@
     20220209,
     755
    ],
-   "commit": "bc2ec448077a1aadf11ad5ca3b29aa86e1b29527",
-   "sha256": "0si95v1rswilp0myarvkfd8d47864jplqfrzmy64zbicichkl81j"
+   "commit": "35d666b3e14c69eeb968f16ca8635a57b908d8ff",
+   "sha256": "0bywj3y3cz2wd0xzdl3plghpzh2an8wkl07brrkkhpfy9mcrfv0p"
   },
   "stable": {
    "version": [
+    1,
     0,
-    36,
-    0
+    2
    ],
-   "commit": "a66064050e228d7d3e322817f841187a8f38b089",
-   "sha256": "1lgzps5qjgb99hybc2mmkjn5axnpz6p58f87dvasj99i008izcl9"
+   "commit": "7032d39df69b5d727215c1f31e5bbc29970a30a1",
+   "sha256": "0bywj3y3cz2wd0xzdl3plghpzh2an8wkl07brrkkhpfy9mcrfv0p"
   }
  },
  {
@@ -64626,26 +64660,26 @@
   "repo": "Atreyagaurav/litex-mode",
   "unstable": {
    "version": [
-    20220221,
-    2240
+    20220225,
+    2010
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "bad847232a9453db76a9a1de024bdcf4ed1e97e2",
-   "sha256": "07sic5ihf4680kcyw34gm1hyli7p63778awn697555bnmbd7y5as"
+   "commit": "533a0c0777e25134d2782917648b6e8d8274a3ac",
+   "sha256": "0pspw0w0w8jzi97hhsrgniwjymf7ri59kqkjv9lrxycxddaccc5q"
   },
   "stable": {
    "version": [
     0,
-    2,
-    1
+    3,
+    0
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "68ef7fc42aec9122fb6723f5592200dc2136efb2",
-   "sha256": "0bsr9i6rrcr4y549b9vmd4zz38amxn2f5fxvwhijw2mnnl34w65i"
+   "commit": "bad847232a9453db76a9a1de024bdcf4ed1e97e2",
+   "sha256": "07sic5ihf4680kcyw34gm1hyli7p63778awn697555bnmbd7y5as"
   }
  },
  {
@@ -64715,8 +64749,8 @@
     20220208,
     308
    ],
-   "commit": "df88bbde1d63abd59275301fc072d2bc9a360ad8",
-   "sha256": "177cmqn5xhzm1w6bahy9kqzaiasbzbr53fjr12zh3aby19892fr0"
+   "commit": "0070f01c244bd103b935052356f16b9c5d1d7387",
+   "sha256": "0l0w9p6vk6cjm07cmblrsk7f6vnz9b3i39yg6bzklzzqiwaskj7g"
   },
   "stable": {
    "version": [
@@ -65322,11 +65356,11 @@
   "repo": "0x60df/loophole",
   "unstable": {
    "version": [
-    20220219,
-    1614
+    20220227,
+    1436
    ],
-   "commit": "6971dd1d2e88aa8ecd61cc79a639a28b93ff8895",
-   "sha256": "1qyzgmn9jn2wmgl0byz15vk81w8pf861rr7kzxl8i9i4s3l7094p"
+   "commit": "ac0e295080f08797b6a161ff1df550ff78e9c759",
+   "sha256": "11ngiihl3daynk03z9ndl3ivkgxbx0k4pg4qynw1n1j6pxasb0b1"
   },
   "stable": {
    "version": [
@@ -65598,15 +65632,14 @@
   "repo": "emacs-lsp/lsp-haskell",
   "unstable": {
    "version": [
-    20211214,
-    1110
+    20220226,
+    1437
    ],
    "deps": [
-    "haskell-mode",
     "lsp-mode"
    ],
-   "commit": "001032265f8770fc6a88c1dcd8838cd2707f0b30",
-   "sha256": "1axjafwfacsy5rcxavd6jf28gxrks94mnf4jcdvy5b78nz9imkpq"
+   "commit": "69ddd5d32d6d7d658ec3f89c8ec6280e912e6be8",
+   "sha256": "080k3ghhrnlnlq8dzqki6jwnxg3dvg2kzcsx8214k7sfp47qfkwn"
   }
  },
  {
@@ -65899,8 +65932,8 @@
   "repo": "emacs-lsp/lsp-mode",
   "unstable": {
    "version": [
-    20220223,
-    639
+    20220227,
+    2032
    ],
    "deps": [
     "dash",
@@ -65910,8 +65943,8 @@
     "markdown-mode",
     "spinner"
    ],
-   "commit": "cf87368054f32f9ecd3960f79f0815fbf97d798b",
-   "sha256": "06cw9syavm0hm68w7l41zy9hvy5x6rbc1wla2siy54qwwhsk4jfa"
+   "commit": "2d640a146ad164f87c7796826791d7bcb85a8e7a",
+   "sha256": "0j7c5m7n7g7d16ldcqicw1f12dwcbak9gx5606qm8q8nlhk76mnm"
   },
   "stable": {
    "version": [
@@ -66765,8 +66798,8 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20220225,
-    943
+    20220227,
+    1341
    ],
    "deps": [
     "dash",
@@ -66775,8 +66808,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "44c58868c997f0b86d66faeed2f0b29064f8d0b9",
-   "sha256": "0yd5h61ykl1kmcla1z71kwi0yikax817da77fxz29l6mv85dlsfm"
+   "commit": "0f96d398346293b4d1f60dd878a490c25917cd8a",
+   "sha256": "1q948ihwfr55spa81vpg3lih6bc0vappl0xlgdagh7m55mg561bm"
   },
   "stable": {
    "version": [
@@ -67141,8 +67174,8 @@
     "libgit",
     "magit"
    ],
-   "commit": "44c58868c997f0b86d66faeed2f0b29064f8d0b9",
-   "sha256": "0yd5h61ykl1kmcla1z71kwi0yikax817da77fxz29l6mv85dlsfm"
+   "commit": "0f96d398346293b4d1f60dd878a490c25917cd8a",
+   "sha256": "1q948ihwfr55spa81vpg3lih6bc0vappl0xlgdagh7m55mg561bm"
   },
   "stable": {
    "version": [
@@ -67296,8 +67329,8 @@
    "deps": [
     "dash"
    ],
-   "commit": "44c58868c997f0b86d66faeed2f0b29064f8d0b9",
-   "sha256": "0yd5h61ykl1kmcla1z71kwi0yikax817da77fxz29l6mv85dlsfm"
+   "commit": "0f96d398346293b4d1f60dd878a490c25917cd8a",
+   "sha256": "1q948ihwfr55spa81vpg3lih6bc0vappl0xlgdagh7m55mg561bm"
   },
   "stable": {
    "version": [
@@ -68075,11 +68108,11 @@
   "repo": "minad/marginalia",
   "unstable": {
    "version": [
-    20220217,
-    21
+    20220226,
+    1237
    ],
-   "commit": "097bd81743026c9b4889b860efd0283b26e64ccf",
-   "sha256": "1zkm3axkg676jcr0rv3na4v212cq4m2lpk0zac5a2s1y0fgvvx2q"
+   "commit": "5767b6ff49e26ecd6aa26f552397d5d2b8213d25",
+   "sha256": "143d57fy5i5ziwfxxix595k0f98ay5l57x5z69g8lkp6nb7b1rq7"
   },
   "stable": {
    "version": [
@@ -70678,11 +70711,11 @@
   "repo": "protesilaos/modus-themes",
   "unstable": {
    "version": [
-    20220225,
-    1429
+    20220227,
+    1815
    ],
-   "commit": "b8b26b1e3c63e9cccd3b5fa68e5895ed2662f042",
-   "sha256": "0dppwx7rn4c7b30j34763qsx8wwgfcig6j1l6vq5m3ms239qlv9q"
+   "commit": "425d428a014125022315c2de69c17700a884d3ea",
+   "sha256": "0map0cy1p887bgjwswnzjq9qmvgw7r8g82515gvqb8x6xw2pfyj3"
   },
   "stable": {
    "version": [
@@ -71123,6 +71156,21 @@
    "sha256": "04xv4v2n03axjlpm9pg3j4zjapqjb7is3anx6laa90zbw3z2iv9z"
   }
  },
+ {
+  "ename": "morgentau-theme",
+  "commit": "4eaf2cdd0089bb115e68d82c1c91284d9a7c1c48",
+  "sha256": "1fa7rak2yyz1aqhgxli3idq99vp6rqds7va5n92lzg447jxp84mi",
+  "fetcher": "github",
+  "repo": "Melchizedek6809/morgentau-theme",
+  "unstable": {
+   "version": [
+    20220223,
+    1047
+   ],
+   "commit": "63792c50a1fdfdf85c6ba6d7a8eb9fc3ec0a434a",
+   "sha256": "0p448x7kl4y9zapkf808x4yxg86ifih95af2rhgzaxxm6ndvkyjl"
+  }
+ },
  {
   "ename": "morlock",
   "commit": "b6ef53bbc80edda12a90a8a9705fe14415972833",
@@ -71313,8 +71361,8 @@
     20210306,
     1053
    ],
-   "commit": "063c41f1d7c1a877f44c1f8caad6be1897350336",
-   "sha256": "0wqkprcg7p5c92lm614sb4l3viy9m526fxr28mshvws2wyn6072l"
+   "commit": "f4ed28f37281ae0f2318e5f52f46ba49d58c8ebc",
+   "sha256": "1k1aclfizzypa007x4zrpabjc8s8gpid7phwi1bycd418nhbx5z8"
   },
   "stable": {
    "version": [
@@ -72912,6 +72960,21 @@
    "sha256": "0ydxj6dc10knambma2hpimqrhfz216nbj96w1dcwgjixs4cd4nax"
   }
  },
+ {
+  "ename": "narumi",
+  "commit": "961a81f77cebaf9361699dec65b733bf33bc92b4",
+  "sha256": "1d81z6zxxlv2sih28ar6s93ic49z9qy4q03r115k0559bqy47gjh",
+  "fetcher": "github",
+  "repo": "nryotaro/narumi",
+  "unstable": {
+   "version": [
+    20220221,
+    313
+   ],
+   "commit": "7a3b3c3a314612d16f89120b13ebeb8a4149d829",
+   "sha256": "0j47yah1prq9kvgx4nvbyvmvgivzalg6m1zjldsa63w76d8sfpqk"
+  }
+ },
  {
   "ename": "nash-mode",
   "commit": "04f78275b18383eb9594eb57e48b5b5c4639cbd8",
@@ -74102,14 +74165,14 @@
   "repo": "emacscollective/no-littering",
   "unstable": {
    "version": [
-    20220210,
-    1734
+    20220227,
+    1208
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "f01872a2972450f8d12d84f58f3c5b812c716299",
-   "sha256": "0rf05lfmr77yq7xqz1nd4bji6d2cipb3hd5ap9lrk6jiv7f72dr2"
+   "commit": "e0f8daa7c374cd91d9c4e89cbdda6e0e7fe24317",
+   "sha256": "1098wm46gi15pzh065fpxfjf8lr7jf2sg48yy9yzdi0dwdyz6l4c"
   },
   "stable": {
    "version": [
@@ -74422,11 +74485,11 @@
   "url": "https://git.notmuchmail.org/git/notmuch",
   "unstable": {
    "version": [
-    20220225,
-    1239
+    20220226,
+    1200
    ],
-   "commit": "d298af9e9d75f076d767044738b4811a82f9b2ca",
-   "sha256": "1yximnzcv4j4fxjiw4mk7qpqmn8ix49kfyh2jfx858c1nbvbhkrl"
+   "commit": "7167b7556cccbb16ec83144a2f2a095b91a6ba02",
+   "sha256": "1i6cmaa530s45sawmfsabr8vvqlnk64bifill070jfzpgilxj7bp"
   },
   "stable": {
    "version": [
@@ -76394,17 +76457,17 @@
     20210923,
     1348
    ],
-   "commit": "1ce35b98ff6d76947c648b96ff41ff3b8a9f1234",
-   "sha256": "19xjj762l6yirqxvjn4gcvxrarbrjrdp88r6x576qzsqppsm5dsk"
+   "commit": "63e478f1186a03c7e4dfeeb39b3d8fe2ef1cb429",
+   "sha256": "10vy102a0isd8cg94y61pm4qfgy74d6003dw0qn0bdmbd19r5071"
   },
   "stable": {
    "version": [
     0,
-    20,
-    1
+    21,
+    0
    ],
-   "commit": "74668925ca977e252acb084bd139b3077cf95b58",
-   "sha256": "1q78gxsz763d6vbi1lyfmn7733l10qhq80bchdli9zw7sggs7nq1"
+   "commit": "63e478f1186a03c7e4dfeeb39b3d8fe2ef1cb429",
+   "sha256": "10vy102a0isd8cg94y61pm4qfgy74d6003dw0qn0bdmbd19r5071"
   }
  },
  {
@@ -79273,6 +79336,21 @@
    "sha256": "0qdgs965ppihsz2ihyykdinr4n7nbb89d384z7kn985b17263lvn"
   }
  },
+ {
+  "ename": "org-modern",
+  "commit": "2e87a00dc3f61007db361015f4d3131cb265530c",
+  "sha256": "0ppc6ww3alzsc13jbqzjyrcci36f4r1kby0y4s8k1d3d1brqq0py",
+  "fetcher": "github",
+  "repo": "minad/org-modern",
+  "unstable": {
+   "version": [
+    20220226,
+    26
+   ],
+   "commit": "fdb7b59682b656a998bf8821d112283e1a3edbd8",
+   "sha256": "1ihzv6n4zwxq51gba6w3bgzb4ws18h79z8k1iw24gpbz6pw0pwww"
+  }
+ },
  {
   "ename": "org-movies",
   "commit": "ea06dc48003ba3c4f8e70fef4738cdb306362198",
@@ -80346,8 +80424,8 @@
   "repo": "org-roam/org-roam",
   "unstable": {
    "version": [
-    20220224,
-    1711
+    20220227,
+    2050
    ],
    "deps": [
     "dash",
@@ -80356,8 +80434,8 @@
     "magit-section",
     "org"
    ],
-   "commit": "c8a360afdd96a99c14de1bd22f5f9cd16f2580a6",
-   "sha256": "1cj3xwny146f3likhcpxwkvyxflyq6z750m6ig5jjrgyq89gqrfy"
+   "commit": "65ea325071777030978a85cac73ba6741a3c00a8",
+   "sha256": "0knk77scs08w2gwkxw8an0d743mz1mip6v8dcg44wh8xwwf2hvg1"
   },
   "stable": {
    "version": [
@@ -80435,16 +80513,16 @@
   "repo": "org-roam/org-roam-ui",
   "unstable": {
    "version": [
-    20220131,
-    1539
+    20220225,
+    2151
    ],
    "deps": [
     "org-roam",
     "simple-httpd",
     "websocket"
    ],
-   "commit": "309fe3c58c7081de4e2c9c64f7b40ea291926048",
-   "sha256": "14qgr3jwn42a8wy07g03j55j5shnvv52ma2wq1zf34dag7d4fghw"
+   "commit": "df1f9522c5a9cdb248208427fa9df4f2a7666e2a",
+   "sha256": "03kyg95f012ql0gpzy58kzxgdfksig5zlbr1p9m9ycgqmmxyq4jp"
   }
  },
  {
@@ -81412,20 +81490,20 @@
   "repo": "nullman/emacs-org-visibility",
   "unstable": {
    "version": [
-    20220109,
-    2003
+    20220227,
+    1536
    ],
-   "commit": "1c6f4b0e1b83affd95130f2598f16ebc529aa250",
-   "sha256": "18ys6blh7zc8l015zcv9sl58pb85yf1k3dmsvvm0hcpf4p3frp95"
+   "commit": "604cee9fa5c16ddb2bf3ce163077e718465bbc1b",
+   "sha256": "035hx2kkwdar9cw12dj32lq8scvkwafswjhq3aiiw3q7v4icicbf"
   },
   "stable": {
    "version": [
     1,
     1,
-    2
+    3
    ],
-   "commit": "1c6f4b0e1b83affd95130f2598f16ebc529aa250",
-   "sha256": "18ys6blh7zc8l015zcv9sl58pb85yf1k3dmsvvm0hcpf4p3frp95"
+   "commit": "604cee9fa5c16ddb2bf3ce163077e718465bbc1b",
+   "sha256": "035hx2kkwdar9cw12dj32lq8scvkwafswjhq3aiiw3q7v4icicbf"
   }
  },
  {
@@ -85826,14 +85904,14 @@
   "repo": "nex3/perspective-el",
   "unstable": {
    "version": [
-    20211213,
-    435
+    20220225,
+    2254
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "d8211a80fbc2cc0d9e163ef6a3e1d0a693b4e00e",
-   "sha256": "1p7il5s5r582w7if3v3cwkvdb6myszkf2fr2f3sw0x70x644bq2z"
+   "commit": "7297dabf6de83642e8242052fe95c79d4233eac7",
+   "sha256": "0rf28lq8nz3mx7hkcny10wwiaj27ph8hwpvqjji86x89w9w67pqr"
   },
   "stable": {
    "version": [
@@ -88910,6 +88988,25 @@
    "sha256": "1agghimrmh4kh71y51l6lzampjl15ac6jxrrhdviw95c3rxfll4x"
   }
  },
+ {
+  "ename": "prefab",
+  "commit": "15837c8aca3dcdf55cebdbf1bc1d69d840056742",
+  "sha256": "198scgrwhiwyi6cbr3agh8q23m92aybvmvrf3fah4dqz35iay6yg",
+  "fetcher": "github",
+  "repo": "LaurenceWarne/prefab.el",
+  "unstable": {
+   "version": [
+    20220210,
+    1658
+   ],
+   "deps": [
+    "f",
+    "transient"
+   ],
+   "commit": "70c20db8423e39e9889222531ba52715c6d5ce87",
+   "sha256": "1f4qikrs9zdnnr6f1a5vwb0f9kqn1b7fb5n5n9r14h1wc6pn6y48"
+  }
+ },
  {
   "ename": "preproc-font-lock",
   "commit": "582692267795c91bb7f2ec3bffc2b9c2be9f2a32",
@@ -89626,11 +89723,11 @@
   "repo": "bbatsov/projectile",
   "unstable": {
    "version": [
-    20220211,
-    932
+    20220227,
+    551
    ],
-   "commit": "0243ad7dc96072126fc6c23e48184a0419bab028",
-   "sha256": "0ryvhffvf8dv0x6g1ianisw7ff8zxvcdz5x043fld33mykfp716h"
+   "commit": "2c948f3a8ed378ae5fd800d2c66aece06ba058b8",
+   "sha256": "1nmdyd8bldgs0zcsdqdjj4c5kq3742019qlxprx2cqs640fi5y2s"
   },
   "stable": {
    "version": [
@@ -90131,8 +90228,8 @@
     20211013,
     1726
    ],
-   "commit": "6a77c9bab4bd3c8e10096694469b203bc211246f",
-   "sha256": "1zi75h0a22yzjb8d408lgika9s9h10z899nxc45dr77xqpfcfww1"
+   "commit": "cbc9826db7a7927956e4c5094427580291f55f47",
+   "sha256": "0zvlq5lqy5c6bc02v6442ljw8gp377pqnkfv3h4x60xqv0lqpfjm"
   },
   "stable": {
    "version": [
@@ -91222,8 +91319,8 @@
     20210411,
     1931
    ],
-   "commit": "b4264112ec10186d5465f7d6af9b2ab91a236216",
-   "sha256": "0pgzcx8bp6yilsh16zzz51fdykxh1197vcjb9d0sz2bd6267r7qy"
+   "commit": "90dafaef06809eab8fb1dda8bc0955b959fe1e23",
+   "sha256": "19rxhzbgj5fp0awgij7i7p26ippd5qf4a2c4yzm8vjyjvvmmd5vs"
   },
   "stable": {
    "version": [
@@ -95958,8 +96055,8 @@
     20220217,
     2009
    ],
-   "commit": "4902f06b1bb2ab5076b4ceaba085c702b9f8c138",
-   "sha256": "1ps4h8zvbaxmm3ifjizxbvd3y84925l5c7mrcmcfaf98l9v03hca"
+   "commit": "c8ae5dedb3deddaf35f6345da894ae26d156bf27",
+   "sha256": "01r727n9gp5c7pmgnka53igcaaphfjy7lqb9w8bjjp7db9ccnacd"
   },
   "stable": {
    "version": [
@@ -96002,8 +96099,8 @@
   "repo": "brotzeit/rustic",
   "unstable": {
    "version": [
-    20220220,
-    1431
+    20220227,
+    1323
    ],
    "deps": [
     "dash",
@@ -96017,8 +96114,8 @@
     "spinner",
     "xterm-color"
    ],
-   "commit": "eb5ca14809f28a8774c7212081984c8fbb41a95d",
-   "sha256": "0mrw7myijfvx3b8yjvq0p5a1nxxm8yqz614449ycwv9h7mh0ysxj"
+   "commit": "4140ce28ed7beda6b7a1cc6e6cbf242856f1dbb7",
+   "sha256": "0sd1n4wxw68hj2x87r5vhii3c36p64i36d4mx6ml8f91gxh4nrc6"
   },
   "stable": {
    "version": [
@@ -96527,8 +96624,8 @@
     20200830,
     301
    ],
-   "commit": "fb10c5dbf43e51e03c7dfb582522640e0e3bff5a",
-   "sha256": "1absjrxh6zlsr9dzf6k18byal9vlf088df6kl1h5839p6w8640by"
+   "commit": "fef5275f9df821b169bcf5973646c10c9179e876",
+   "sha256": "1xrwbf4hvm3l33j35q0xii6yrzpqx9v0rvma8p7j41afhhv9fcp0"
   }
  },
  {
@@ -97532,15 +97629,15 @@
   "repo": "twlz0ne/separedit.el",
   "unstable": {
    "version": [
-    20220202,
-    1359
+    20220226,
+    1344
    ],
    "deps": [
     "dash",
     "edit-indirect"
    ],
-   "commit": "a2cea75f7b66a02e28334291fc6fb371cd5741b1",
-   "sha256": "133r9s2zbc1k2jd9ajxbxss0iy9xsjphxzwfhfvvay8jqy0r71gi"
+   "commit": "a33a04479fc1d4fa0ee618833965ce9914b9c1f4",
+   "sha256": "1llvhm9kwv67rng7zd91j5cfx34aklx64drs3hrm5nlxpjass7sm"
   },
   "stable": {
    "version": [
@@ -99564,15 +99661,15 @@
   "repo": "slime/slime",
   "unstable": {
    "version": [
-    20220224,
-    2352
+    20220227,
+    1043
    ],
    "deps": [
     "cl-lib",
     "macrostep"
    ],
-   "commit": "180dea856b1026fff1546eedf992a0ec0f103613",
-   "sha256": "1ngmnx2hms9d5mjcv9rha9y48h0dayj7j9x38wqv4njcj4vmc7b4"
+   "commit": "8bdcc23f9b9738dd400b98b4503bb359b7bb43e4",
+   "sha256": "191rqs073cis7cswjmgxmjp9fw30d8n3kqbw9x8kzqqypw0s577l"
   },
   "stable": {
    "version": [
@@ -106406,8 +106503,8 @@
     20200212,
     1903
    ],
-   "commit": "d0234924365d8edafc7a4f4d3c1ef2c88e1da375",
-   "sha256": "01xbpxlqws56mhcd1gaxq5w36kavjpwxradjd6vj4ay1cfi6c500"
+   "commit": "6781ecec4ba66950d04180cc0c2adac4f9a1e39f",
+   "sha256": "0c6ag1yv08xfwh8cmv3jp9i7kr9ppha9sp518vy9pq8cz151xcyw"
   },
   "stable": {
    "version": [
@@ -107189,11 +107286,11 @@
   "repo": "trevorpogue/topspace",
   "unstable": {
    "version": [
-    20220223,
-    557
+    20220225,
+    1808
    ],
-   "commit": "effbc9191a4cf562dbc71fe4460d093753be5c5d",
-   "sha256": "0idjhsagvsx5v590m78929jbi3bn9z2qiwcj0gjz3sg2rsxypwk7"
+   "commit": "42ee2417302b57ea9e81c1c455841b1578934cbc",
+   "sha256": "167bs3c2vbvjiafgnkyic8pb538cmv9k2df3phh5ly8bk0jzx17x"
   },
   "stable": {
    "version": [
@@ -107569,11 +107666,11 @@
   "repo": "magit/transient",
   "unstable": {
    "version": [
-    20220216,
-    2303
+    20220227,
+    1751
    ],
-   "commit": "72b8c013936b8e8d891105144107781a43516735",
-   "sha256": "098j2yflc84xy0bfbxzdf5f413j6gy77ncvpn3j8xy9qi5frnn0i"
+   "commit": "7c771c94c8fc31d859c1e083bf32fbce403f4766",
+   "sha256": "1x4bk5m9s5zag8din004n3paiy8l560p2cwcyfc9y2zjn7h5p42v"
   },
   "stable": {
    "version": [
@@ -108242,6 +108339,14 @@
    "sha256": "01qrprxfwmdzak77k2qa9fc2kb4hxddbvj30avqglj9sjaid9wmq"
   }
  },
+ {
+  "ename": "treemacs-tab-bar",
+  "commit": "fd08b4b2dc7476e39c210207313431e554de9bb9",
+  "sha256": "1j5ch9jki388dhjnc7lsi6drvrsajjrdhxhqr55hq8ns1dhm8gl9",
+  "error": "Not in archive",
+  "fetcher": "github",
+  "repo": "Alexander-Miller/treemacs"
+ },
  {
   "ename": "treepy",
   "commit": "63c94a703841f8c11948200d86d98145bc62162c",
@@ -112505,11 +112610,11 @@
   "repo": "fxbois/web-mode",
   "unstable": {
    "version": [
-    20220119,
-    1026
+    20220227,
+    1557
    ],
-   "commit": "d95e0db1bd042d1a8c9bb6bf744eb07ecbf62d73",
-   "sha256": "0mw2ws23fvxc5lnpic8kbqii0rvjamdvff5xa7rywd9yiwv3yfm8"
+   "commit": "f70277774a725e177774cc81ecbd228792cd6656",
+   "sha256": "1kqjq0b0yfhnqxhmzsz7cw01da95nmakc1qjr8jk1m7hwljl3p4b"
   },
   "stable": {
    "version": [
@@ -113245,6 +113350,14 @@
    "sha256": "09jy46qxq5whk8l6znkvghjyc55cmi6z734aagmhiw33wmiyadm4"
   }
  },
+ {
+  "ename": "why-this",
+  "commit": "f45e4eabb023673be2dd3c6c46e752085587c0e2",
+  "sha256": "1pb73qc67w73p664kfd0na1qmzbz00dmjz468smrpjjscqmazmp3",
+  "error": "Not in archive",
+  "fetcher": "git",
+  "url": "https://codeberg.org/akib/emacs-why-this.git"
+ },
  {
   "ename": "wide-column",
   "commit": "8d29def44ae42dc4b60c1d254a57572bd09faf51",
@@ -114025,11 +114138,11 @@
   "repo": "progfolio/wordel",
   "unstable": {
    "version": [
-    20220213,
-    243
+    20220225,
+    1907
    ],
-   "commit": "cb0321c79abbcf31a61d9be02690b434ece55d4d",
-   "sha256": "09wamwxplj02xi603jkp246n0qynjaj83gvg7d3jn5z0fhgr6blp"
+   "commit": "19be797818be2d9ac5a0a8acf30b43ad38e2f4ed",
+   "sha256": "13yj1pl9v0345dnxwdpy50b74syrbqhlrf8ldfnxpiww090n7zmq"
   }
  },
  {
@@ -116418,11 +116531,11 @@
   "repo": "localauthor/zk",
   "unstable": {
    "version": [
-    20220222,
-    2250
+    20220227,
+    1351
    ],
-   "commit": "08f996693213ec1ff960aab0895151683e846ef1",
-   "sha256": "0p8l39rawlpd27j6mza4ag5gkmj73xvnwqv8zhxvhhvipb82w43j"
+   "commit": "a8785b1e012fa178674d5c9fab014b60ca1ba269",
+   "sha256": "1fy6mz0f1pgx5m9q76a7803rl9pzg1v5pvxslpsw93qi6xw1wjqv"
   }
  },
  {
@@ -116439,8 +116552,8 @@
    "deps": [
     "zk"
    ],
-   "commit": "08f996693213ec1ff960aab0895151683e846ef1",
-   "sha256": "0p8l39rawlpd27j6mza4ag5gkmj73xvnwqv8zhxvhhvipb82w43j"
+   "commit": "a8785b1e012fa178674d5c9fab014b60ca1ba269",
+   "sha256": "1fy6mz0f1pgx5m9q76a7803rl9pzg1v5pvxslpsw93qi6xw1wjqv"
   }
  },
  {
