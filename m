From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] melpa-packages: updated 2023-03-04 (from overlay)
Date: Mon, 20 Feb 2023 14:06:42 +0000
Message-ID: <217317.patch.3baf0600483e@nixpkgs.nixlore.dev>
In-Reply-To: <217317@nixpkgs.nixlore.dev>
References: <217317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217317/commits/3baf0600483ec674ba822e06859f44d2511edfbc
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/recipes-archive-melpa.json | 1918 +++++++++--------
 1 file changed, 973 insertions(+), 945 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index 61557a95e1c7..04a04cec07da 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -204,11 +204,11 @@
   "repo": "ymarco/auto-activating-snippets",
   "unstable": {
    "version": [
-    20220930,
-    52
+    20230303,
+    2214
    ],
-   "commit": "e92b5cffa4e87c221c24f3e72ae33959e1ec2b68",
-   "sha256": "1nl7wm4l30hjcbqrvdci66aa6ax32ih46n58q3imc46z8c6rhqxh"
+   "commit": "ddc2b7a58a2234477006af348b30e970f73bc2c1",
+   "sha256": "03rqj11xdkspxcx2zjd71fnk7lpcjr0lws0i729qhsi1nr98jjn4"
   },
   "stable": {
    "version": [
@@ -1061,8 +1061,8 @@
   "repo": "xcwen/ac-php",
   "unstable": {
    "version": [
-    20220701,
-    253
+    20230224,
+    1507
    ],
    "deps": [
     "dash",
@@ -1072,8 +1072,8 @@
     "s",
     "xcscope"
    ],
-   "commit": "dc563f4b1efeac8ae75f217532f4c99b4ba417de",
-   "sha256": "188hisppjbpia3bmrpsxvkfi8xkirisarnrpvkk3ya4k8lv4z13p"
+   "commit": "35eeaa3aaf1a38b183783dc693012242c7dd2053",
+   "sha256": "0mvmib4yscpahj7zq1w88x6gdf80y482icwdv5pr7ai3ysvb70b9"
   },
   "stable": {
    "version": [
@@ -1917,14 +1917,14 @@
   "repo": "minad/affe",
   "unstable": {
    "version": [
-    20230215,
-    715
+    20230301,
+    337
    ],
    "deps": [
     "consult"
    ],
-   "commit": "69d9d05200dbf9058b3ae14e37f52944718374d7",
-   "sha256": "1p5hqlkhl1vi2m1wpjhzv38jbs5b1c4ji4nqsiyc37h3mp05nbbc"
+   "commit": "21a6c74157b02388f429e8d5f8c910d04aa16f08",
+   "sha256": "0yrmz7nlclizx7z90xx8c66bqlmi43iphx3sagqrmasik671a2rj"
   },
   "stable": {
    "version": [
@@ -2556,14 +2556,14 @@
   "repo": "iyefrat/all-the-icons-completion",
   "unstable": {
    "version": [
-    20221130,
-    2354
+    20230224,
+    1610
    ],
    "deps": [
     "all-the-icons"
    ],
-   "commit": "4da28584a1b36b222e0e78d46fd8d46bbd9116c7",
-   "sha256": "0b5m1djwhfbjakfda72ybqrw3rzmrq154yfpv4p8wgxknc5xjxfr"
+   "commit": "b08f053cee444546ab44a05fd541f59e8bc8983b",
+   "sha256": "1mfdhiv70ay7mlcvm6aibjx8fa9vdy75al4rmdkcms9wf9qv0g3l"
   }
  },
  {
@@ -3694,19 +3694,19 @@
   "repo": "radian-software/apheleia",
   "unstable": {
    "version": [
-    20230219,
-    100
+    20230225,
+    1931
    ],
-   "commit": "972b9906bf6d23f5a8e92129a4572a906bdfe45e",
-   "sha256": "1zjnhgkjhgg58c486k6a0p3kns9kap0lfk538059r65nrv4mkbzp"
+   "commit": "ffa8d5865118bb33299a429e9c25577a79410542",
+   "sha256": "0rcga3nq1ly5xg61zv3jxgqi0krxk86c24wcrij4vzidhn0s9ncn"
   },
   "stable": {
    "version": [
     3,
-    1
+    2
    ],
-   "commit": "5286b1c61c82755e9486cb210524ceed038b265f",
-   "sha256": "1145zh7nqadgz5r2llwjwgj2aciv08mn2cpp3zlf0rf3awg86yg7"
+   "commit": "ffa8d5865118bb33299a429e9c25577a79410542",
+   "sha256": "0rcga3nq1ly5xg61zv3jxgqi0krxk86c24wcrij4vzidhn0s9ncn"
   }
  },
  {
@@ -4510,15 +4510,15 @@
   "repo": "alpha22jp/atomic-chrome",
   "unstable": {
    "version": [
-    20220723,
-    113
+    20230304,
+    112
    ],
    "deps": [
     "let-alist",
     "websocket"
    ],
-   "commit": "061958ab96c31085b5daf449b1d826b052777b59",
-   "sha256": "0jfmw11d18v8qjcqcfkcmq66ccaa97jq7y5v7m67kf2hcawxk2a4"
+   "commit": "f1b077be7e414f457191d72dcf5eedb4371f9309",
+   "sha256": "01024ikcy23hkxjpy6qlsa8sj3cyf4p3igx5i31qkq21dm7b8xqv"
   },
   "stable": {
    "version": [
@@ -6031,11 +6031,11 @@
   "repo": "vutran1710/Ayu-Theme-Emacs",
   "unstable": {
    "version": [
-    20200521,
-    1157
+    20230225,
+    1600
    ],
-   "commit": "ed98a9f41d9f0e08458ee71cc1038f66c50e1979",
-   "sha256": "1qdw9pq1daydky0b94x248q27sjzaxpfw9d027xk6ygi9hksvcsk"
+   "commit": "16fc8d8085ca7763915fecd782ad11a596ca5773",
+   "sha256": "01ipwi06hqhz8zac4gc3gqjfcb3bsbx6armkf2zy31hjpz9b59kh"
   }
  },
  {
@@ -6263,10 +6263,10 @@
  },
  {
   "ename": "baidu-translate",
-  "commit": "ccfcd6624cfcfa242f18c3d81127e09b34c333a3",
-  "sha256": "1icsbbwar20qv0cpy3qssmbnwwjm07nqn126a0vb3yyv9amh76xl",
+  "commit": "ffd4c67ca8cf6b45427cefa42c642399bdc86295",
+  "sha256": "1zmibqy35k31hmq345ryhzhg2r114wa5gl52v0b68x10v7288j5a",
   "fetcher": "github",
-  "repo": "LiShiZhensPi/baidu-translate",
+  "repo": "suxiaogang223/baidu-translate",
   "unstable": {
    "version": [
     20211130,
@@ -6393,11 +6393,11 @@
   "repo": "szermatt/emacs-bash-completion",
   "unstable": {
    "version": [
-    20230208,
-    1903
+    20230302,
+    1959
    ],
-   "commit": "25611eed1e086c4e8cdd335dbd38b1d796be5b8d",
-   "sha256": "0hqqb7dprwbyhjmymknxcixwqk13fm6aninbjhlaxgwv93i2ghfb"
+   "commit": "91d51ede0d9424766a0c174890a331385390f7fa",
+   "sha256": "00v492mnz663mhw1dzimsvswpqz9aipyp1fachjqsmgld2vh5b19"
   },
   "stable": {
    "version": [
@@ -6915,20 +6915,20 @@
   "repo": "DamienCassou/beginend",
   "unstable": {
    "version": [
-    20220824,
-    1605
+    20230303,
+    754
    ],
-   "commit": "d0aec04c05911a0d47b34625959e1950ead4e4bd",
-   "sha256": "17m0dv2z8yf3cnc9fbvxcbg6mbk9vycws38rw6x5b05dg4vpi1pf"
+   "commit": "61f1eb22718fcd9796b47a98702d161ff323a532",
+   "sha256": "0a5nr3zwcb36nw4j7xzknvd14gxp52ilgs07hddcjjyxmhrrfmav"
   },
   "stable": {
    "version": [
     2,
-    3,
+    4,
     0
    ],
-   "commit": "62c75804ba7d74f4c01c0629722c061c11bed393",
-   "sha256": "17r8v1sjvgcmprywny9fdg54x4pssp8p7a9ivv5mrygkqjz1vykk"
+   "commit": "61f1eb22718fcd9796b47a98702d161ff323a532",
+   "sha256": "0a5nr3zwcb36nw4j7xzknvd14gxp52ilgs07hddcjjyxmhrrfmav"
   }
  },
  {
@@ -7757,11 +7757,11 @@
   "repo": "pythonic-emacs/blacken",
   "unstable": {
    "version": [
-    20220922,
-    2045
+    20230224,
+    1336
    ],
-   "commit": "456596e00f8277eafd9a08c62a71df06e8cad2c5",
-   "sha256": "0ii9gib5r18cbjgg1l54m0va1c176hvv07rfn4vzwyfksrbibl4i"
+   "commit": "1e80b970b130d5c33031f2539c89eb2f13da2572",
+   "sha256": "0v3ny3mrnx4b1aghg7nk62hgvv6qm7lbagh7p07hysf9m1241pcg"
   },
   "stable": {
    "version": [
@@ -7804,26 +7804,26 @@
   "repo": "Artawower/blamer.el",
   "unstable": {
    "version": [
-    20230113,
-    2009
+    20230304,
+    907
    ],
    "deps": [
     "posframe"
    ],
-   "commit": "d1d5f2dc4d9cd5a47c47b55abb1f3b38911cc2d0",
-   "sha256": "1djp0bdgbzlhxcajvw7znj68i64finilch24kzrxh96panaami3c"
+   "commit": "a8c4b8c3c8b3add17b10b7323c86228e322513c3",
+   "sha256": "1wn89161rrad6sc3fqimic2nrvj78i12hq5v0a2lykzb510xvmk6"
   },
   "stable": {
    "version": [
     0,
-    5,
+    6,
     1
    ],
    "deps": [
     "posframe"
    ],
-   "commit": "d1d5f2dc4d9cd5a47c47b55abb1f3b38911cc2d0",
-   "sha256": "1djp0bdgbzlhxcajvw7znj68i64finilch24kzrxh96panaami3c"
+   "commit": "85a7b2d203a8a505edd9977953fd7e902948c3ed",
+   "sha256": "0g7kslmlq97ys86w7zjdp5fzxmxjx5plp7h1f24rwgszmppki3v7"
   }
  },
  {
@@ -8314,16 +8314,16 @@
   "repo": "jyp/boon",
   "unstable": {
    "version": [
-    20230214,
-    2035
+    20230304,
+    1502
    ],
    "deps": [
     "dash",
     "expand-region",
     "multiple-cursors"
    ],
-   "commit": "786cf085a9af60083279297c599d5ea0f744efba",
-   "sha256": "142gj7mxr8kg412y6xkicwicsy9y7jc3pjsmmnx3x4c7msh3hkqi"
+   "commit": "1e85d6a11a756519dd4632b1bb2029a1e9c61f5a",
+   "sha256": "1dkhlmx567c1qys6c2bi18aqj0iqikhicb3phkjhwri340rkr40x"
   },
   "stable": {
    "version": [
@@ -8571,6 +8571,21 @@
    "sha256": "0n88kj3n8dqa7bi6y762apz88w8riqm56vnlqj0i7zcbjwxyddbd"
   }
  },
+ {
+  "ename": "brec-mode",
+  "commit": "344abaffa2bb5fab9c30a769e9ab91dd47f187db",
+  "sha256": "0yyayymrgv1naqfnf0yjp468np0234wclmjgk757i0kj9f734q6x",
+  "fetcher": "github",
+  "repo": "Michael-Allan/Breccia.Emacs",
+  "unstable": {
+   "version": [
+    20230227,
+    1146
+   ],
+   "commit": "8672af3d473985b4ccd1d06a41ab74bf0d745655",
+   "sha256": "0bp4jry9ys984wzm7bvyg305jnf252hdqr7j1rhddla37pjdaz5i"
+  }
+ },
  {
   "ename": "brf",
   "commit": "203e7d21e2387866107740ead4ec28787d82ebfb",
@@ -8647,16 +8662,16 @@
   "repo": "rmuslimov/browse-at-remote",
   "unstable": {
    "version": [
-    20230118,
-    407
+    20230223,
+    554
    ],
    "deps": [
     "cl-lib",
     "f",
     "s"
    ],
-   "commit": "c020975a891438e278ad1855213d4f3d62c9fccb",
-   "sha256": "0g78l8jkwxmnpiwjk3yjbd7528mywwh26i3zzgy9a3904fv37rcw"
+   "commit": "1c2a565bb7275bf78f23d471e32dd8c696523b8c",
+   "sha256": "1vyybg5yvhm0b1cz7sll6x314iqwvk2zk96pv18nb1bga2nk775q"
   },
   "stable": {
    "version": [
@@ -10062,16 +10077,17 @@
   "repo": "beacoder/call-graph",
   "unstable": {
    "version": [
-    20230220,
-    226
+    20230222,
+    525
    ],
    "deps": [
+    "beacon",
     "hierarchy",
     "ivy",
     "tree-mode"
    ],
-   "commit": "18a96dbabbedcd9e55817af7b6a0f303aea09faa",
-   "sha256": "1xdb2fiyavhxn7m5gg5b7vr8fydlzdriz0ckhsr95v19vjylkwg4"
+   "commit": "5fd5f3aad35e3561c253870e4d7fa34353b70b7b",
+   "sha256": "1x4s5h4qpw3cm2bqnpwz0fkpznbs2fyvdk2zssbikwn9wxvpfapi"
   },
   "stable": {
    "version": [
@@ -10097,11 +10113,11 @@
   "repo": "caldwell/calmer-forest-theme",
   "unstable": {
    "version": [
-    20130926,
-    510
+    20230302,
+    2149
    ],
-   "commit": "31a0bed8e5db1e314557175a719a10804ac089f4",
-   "sha256": "1rqd46ngnjln6vvcx7vsmwsjn4r3wfdpip6gqjqbsznav2g74bra"
+   "commit": "09fc50730ea386d3589863f8809e02e5bdd459cf",
+   "sha256": "02r4526p0cdxlza39xy982ajkza3pywm0p02zv8vszri584nxcc3"
   }
  },
  {
@@ -10577,11 +10593,11 @@
   "repo": "catppuccin/emacs",
   "unstable": {
    "version": [
-    20230221,
-    737
+    20230223,
+    808
    ],
-   "commit": "046358639b3b6948f0779a16bef51cec44c606c3",
-   "sha256": "01r3xpx55i4wwk2xzrl3y7ajckkwzpxlyx4ccpzn0l3rl8dbsw9c"
+   "commit": "cc450390d0b3a8fdbb032ee96deb0aeaa1984ce0",
+   "sha256": "0a182x3jzn4vkk5z2wlc7hahrvf1mdcp8mpn057w8v4gck6af5rl"
   },
   "stable": {
    "version": [
@@ -11702,16 +11718,16 @@
   "repo": "contrapunctus/chronometrist",
   "unstable": {
    "version": [
-    20230203,
-    557
+    20230302,
+    700
    ],
    "deps": [
     "dash",
     "seq",
     "ts"
    ],
-   "commit": "f131e996320715238e8403439a18dbc016b09520",
-   "sha256": "1p25way281k6ygkws1fmkz2z9imcj7p82n6zlrlfjz37192d8saq"
+   "commit": "015524bbeb4a112db7bb2af813408cc3c5c93240",
+   "sha256": "19gp6bcsinw8f52gasbg2c46v6sny3s0m5j5h37wrdj4khif1xz0"
   },
   "stable": {
    "version": [
@@ -11865,8 +11881,8 @@
   "repo": "clojure-emacs/cider",
   "unstable": {
    "version": [
-    20230218,
-    915
+    20230226,
+    1413
    ],
    "deps": [
     "clojure-mode",
@@ -11876,8 +11892,8 @@
     "sesman",
     "spinner"
    ],
-   "commit": "1ed5163433c991c00ea83fdd4447e8daf4aeccbe",
-   "sha256": "1r8arjpzl12fzd5j27xdgvqk33srs0cl0nrp9lm54zhqzxc7gbw2"
+   "commit": "2e213f92d7bd84da9bf3826a42edb43a4e2fe7b3",
+   "sha256": "1mzp1pvy481x5i35cvdhvn421fvfzyf2pjr78xbkj8bdavkcskc5"
   },
   "stable": {
    "version": [
@@ -12175,16 +12191,16 @@
   "repo": "emacs-citar/citar",
   "unstable": {
    "version": [
-    20230218,
-    2016
+    20230227,
+    2247
    ],
    "deps": [
     "citeproc",
     "org",
     "parsebib"
    ],
-   "commit": "5dac3d5bf287566f049b44465e415afb42f30ec3",
-   "sha256": "03ypp4kb6h0x2i3g22mq2vynybmd39qzfg0s31k9bx3dbxxf2j1b"
+   "commit": "5c4310321cd955b89951f8109a573c001d830bd3",
+   "sha256": "159cspnzfz0fk4pb90fil1pp844zvwp02k4wnhvspq4p82j5qd29"
   },
   "stable": {
    "version": [
@@ -12302,8 +12318,8 @@
   "repo": "andras-simonyi/citeproc-el",
   "unstable": {
    "version": [
-    20230125,
-    1818
+    20230228,
+    1414
    ],
    "deps": [
     "dash",
@@ -12314,8 +12330,8 @@
     "s",
     "string-inflection"
    ],
-   "commit": "2623043b2546ee09a4bd86641870ca86332c0bcf",
-   "sha256": "1f2bcshnccfbvbnkhnynkdpszrs4zb3z82hqrrdp9hf3ig3h5750"
+   "commit": "290320fc579f886255f00d7268600df7fa5cc7e8",
+   "sha256": "131b6jcyyry4qpv536n4llf8d5xc3a98qq49rvsp0sqwipqhx4qs"
   },
   "stable": {
    "version": [
@@ -13273,15 +13289,15 @@
   "repo": "magit/closql",
   "unstable": {
    "version": [
-    20230220,
-    1944
+    20230224,
+    1619
    ],
    "deps": [
     "compat",
     "emacsql"
    ],
-   "commit": "b670b88c6f2785ddfdff91439ceb332b1bf8a8ce",
-   "sha256": "0hffljz4353id5y7ps2saw9gsclyj1ishpvfa4vclpc9kg7mw58n"
+   "commit": "0a7226331ff1f96142199915c0ac7940bac4afdd",
+   "sha256": "1769a96nkfxlczx4sbzqab1xnn2540mwbwrcrcaxq72h3akrciq8"
   },
   "stable": {
    "version": [
@@ -13454,11 +13470,11 @@
   "url": "https://gitlab.kitware.com/cmake/cmake.git",
   "unstable": {
    "version": [
-    20230215,
-    1434
+    20230301,
+    1443
    ],
-   "commit": "037975ef69a0e889f9c17e5e6e6fb87111dfd9df",
-   "sha256": "18gwgqr71rn2klfw7b1bcbsisbrsk40pr3x832k84x9wyx6vb0ip"
+   "commit": "6c0b3d2b7e3cfdf62e895d6827f103e2b3fd8ef8",
+   "sha256": "0alnv9ffivjc0a7v96fv6h7xhh6mfpvp1dwcna823f6lfg7ncki5"
   },
   "stable": {
    "version": [
@@ -13466,10 +13482,10 @@
     26,
     0,
     -1,
-    3
+    5
    ],
-   "commit": "037975ef69a0e889f9c17e5e6e6fb87111dfd9df",
-   "sha256": "18gwgqr71rn2klfw7b1bcbsisbrsk40pr3x832k84x9wyx6vb0ip"
+   "commit": "6c0b3d2b7e3cfdf62e895d6827f103e2b3fd8ef8",
+   "sha256": "0alnv9ffivjc0a7v96fv6h7xhh6mfpvp1dwcna823f6lfg7ncki5"
   }
  },
  {
@@ -13537,20 +13553,20 @@
   "repo": "tumashu/cnfonts",
   "unstable": {
    "version": [
-    20230216,
-    803
+    20230228,
+    631
    ],
-   "commit": "4b1bbf854009992858e86a19de49b8dc91e924eb",
-   "sha256": "1sab7az9rqzylvay5ai8k2rg656hqd0ga4qwsy2plnmn0fx9iv24"
+   "commit": "ca8ea16ac3a6faec4ff4cd20514e7d2cffdd70a2",
+   "sha256": "1xxdwvphz2nk08k92g0xaxj0g77hj2b3myp13gw129np7czpdr3d"
   },
   "stable": {
    "version": [
     1,
-    0,
+    1,
     0
    ],
-   "commit": "102f808e500715e0cfb80905110d1f42aa7b6069",
-   "sha256": "1vim429ikgsh7zvh521af39xgmm6qb3fc3pwb51458fj010gf8pj"
+   "commit": "f42f417e84af020e6dfd51ebb4b1c605001b96b6",
+   "sha256": "156qj5dkipa5a3f3scldf1mcfvmp1g199ds2wyi6jk5gqfv73zsd"
   }
  },
  {
@@ -13893,14 +13909,14 @@
   "repo": "ankurdave/color-identifiers-mode",
   "unstable": {
    "version": [
-    20230210,
-    2047
+    20230302,
+    226
    ],
    "deps": [
     "dash"
    ],
-   "commit": "9fd09481bbcdb35712d974d5bc3667f5a5900ddb",
-   "sha256": "0rj860ypsr9w9i1bq8wf8ssj54yxb3kp0q5wp0b67nh27qycywx5"
+   "commit": "1bc474bdbb1086a73638effde51f37a9da748173",
+   "sha256": "113nnfi8jdxp7a8m7jjsn0ww2fqymk2ai4nzfdxzdfsk0q0bp49y"
   },
   "stable": {
    "version": [
@@ -14480,11 +14496,11 @@
   "repo": "company-mode/company-mode",
   "unstable": {
    "version": [
-    20230209,
-    134
+    20230303,
+    2331
    ],
-   "commit": "2ca3e29abf87392714bc2b26e50e1c0f4b9f4e2c",
-   "sha256": "1z73yn7jyjxm4lf3d3r65rb549w8npjdba6iaxqawf2a8hkwjgy2"
+   "commit": "83c408b187b957f5939ee814de68d46993247d4f",
+   "sha256": "1h2k8vq1sv75ga17i4lr1iiq9g3csjg65fbqqna4scv7vhkqkbw1"
   },
   "stable": {
    "version": [
@@ -16519,8 +16535,8 @@
   "repo": "necaris/conda.el",
   "unstable": {
    "version": [
-    20230221,
-    1603
+    20230228,
+    322
    ],
    "deps": [
     "dash",
@@ -16528,8 +16544,8 @@
     "pythonic",
     "s"
    ],
-   "commit": "28f51e49fd25abff14c1b46dea196a90a77ced64",
-   "sha256": "1wvlpsz68m4nq499nhyspg5xls2ib5sxcha3mf7vn13kyl994si6"
+   "commit": "f90598f54af78469e61497560ddad05344810a35",
+   "sha256": "0m3fgvj415nr5ziafbc3km3kqlzifgxkpjwjbdd9xld871d83v1y"
   },
   "stable": {
    "version": [
@@ -16683,14 +16699,14 @@
   "repo": "minad/consult",
   "unstable": {
    "version": [
-    20230218,
-    1212
+    20230228,
+    1346
    ],
    "deps": [
     "compat"
    ],
-   "commit": "ffaaf6da909dc9ff766e5a5f16eb265635aa6149",
-   "sha256": "16id9w0fiavr08g9lq5am0ary7ba7p900ilf4gnkizabgji0padi"
+   "commit": "5b2b9f572a9046d3235b4fae0e70ef129f735a26",
+   "sha256": "12aypq3d6xm115q94wrk5qkzkxgqisdwq56blf96zv5c2gkj64cf"
   },
   "stable": {
    "version": [
@@ -16712,26 +16728,26 @@
   "repo": "yadex205/consult-ag",
   "unstable": {
    "version": [
-    20220419,
-    1721
+    20230227,
+    406
    ],
    "deps": [
     "consult"
    ],
-   "commit": "2460ae6829e86c9f1186a852304d919526838cb8",
-   "sha256": "0f5m66xgmm306ifh794q65wm4wwyayfgvm9fn1kip7aj86n0snfh"
+   "commit": "9eb4df265aedf2628a714610c2ade6d2f21de053",
+   "sha256": "1gjyxahz0mi2yf1zxwlnlyai331dq7pbw7n12c6mpk4wxqk709sf"
   },
   "stable": {
    "version": [
     0,
-    1,
-    2
+    2,
+    0
    ],
    "deps": [
     "consult"
    ],
-   "commit": "2460ae6829e86c9f1186a852304d919526838cb8",
-   "sha256": "0f5m66xgmm306ifh794q65wm4wwyayfgvm9fn1kip7aj86n0snfh"
+   "commit": "25d7a2a8fafbaa956610023e4ca17389294773fd",
+   "sha256": "0im966lbr3jwq6kif8cdx0sbxxjkl046vnsj7yhi1847kqb749ji"
   }
  },
  {
@@ -17111,15 +17127,15 @@
   "repo": "jgru/consult-org-roam",
   "unstable": {
    "version": [
-    20230209,
-    833
+    20230301,
+    1555
    ],
    "deps": [
     "consult",
     "org-roam"
    ],
-   "commit": "8f9f122627a6b4e1613401b06d707e3efdb3c2d0",
-   "sha256": "1wni3lsjlkhs76wx27np74qhs3k8hwq98yn6vfnkb9h4dg7d8ll0"
+   "commit": "ede01c2710836f055351d2ef0d9fac70b885ac65",
+   "sha256": "05crx412wnffz2069l44py4acnp3qv04zg0279z427il24lincd4"
   }
  },
  {
@@ -17518,24 +17534,6 @@
    "sha256": "1rq0j6ds9snv21k2lzyja96qxxz8nrai5aj1k1si9zshld28mapx"
   }
  },
- {
-  "ename": "corfu-doc",
-  "commit": "78440eba5512b37243de24364afd5d7f46f8fcca",
-  "sha256": "0vi12khc9c9gcz8lagw75zkx377f7f6qdlgjr6rg37nd3ip4pkj0",
-  "fetcher": "github",
-  "repo": "galeo/corfu-doc",
-  "unstable": {
-   "version": [
-    20221128,
-    1533
-   ],
-   "deps": [
-    "corfu"
-   ],
-   "commit": "0e6125cd042506a048feb7b6446a5653eccfcff5",
-   "sha256": "1cpx9flv6m10h1rganjmbccc289c4hzss9kd9mw6krsxiik65xl7"
-  }
- },
  {
   "ename": "corfu-prescient",
   "commit": "72a84587636e291bee48d7e9ad5723791ad02d7e",
@@ -18801,11 +18799,11 @@
   "repo": "crystal-lang-tools/emacs-crystal-mode",
   "unstable": {
    "version": [
-    20221008,
-    1847
+    20230223,
+    2257
    ],
-   "commit": "9bfb9f0f566e937cc6a2f2913d1b56978b81dc99",
-   "sha256": "0d81b296ifn65h29cplvlznqjq8955a4kpsj9kyiwmg44v88afzv"
+   "commit": "ea2da3c7701542ca4cf703c7c29eb783269d18f6",
+   "sha256": "11dxr6152gpns08blxzmz1vnhnsjdyz1sgr8k6sq86phc1r0lplq"
   },
   "stable": {
    "version": [
@@ -19858,8 +19856,8 @@
   "repo": "emacs-lsp/dap-mode",
   "unstable": {
    "version": [
-    20230220,
-    1618
+    20230226,
+    1910
    ],
    "deps": [
     "bui",
@@ -19872,8 +19870,8 @@
     "posframe",
     "s"
    ],
-   "commit": "f5a8f240d85ec4cfe87314a5ac0c245b60a7dfe0",
-   "sha256": "08d815lfx89wd9dligy3q9j89jhjzkcy4fffmnq0xpjdfnvmjd5n"
+   "commit": "2cff309019de6b49e8508b2b07e1a6c043d3df5f",
+   "sha256": "08j4rlmi74v3g7plwja0cvd1jl9yi3rzc2lzqhl4fa7nb1z0iq0y"
   },
   "stable": {
    "version": [
@@ -20208,11 +20206,11 @@
   "repo": "emacs-dashboard/emacs-dashboard",
   "unstable": {
    "version": [
-    20230220,
-    1916
+    20230227,
+    1853
    ],
-   "commit": "221ee4b77db77199380c519c4ba52c06abc725e9",
-   "sha256": "19qkly4k0j326kd4979cn1z35jpjnnbbmycxdp4v2i5h7hp76954"
+   "commit": "243a5006d16f004d1a72b2e2e459e28ca0206fd3",
+   "sha256": "1vvyggwd1vakvcw9i9fsm53dwx338s2682qpssr8ikhqs1hx7abx"
   },
   "stable": {
    "version": [
@@ -20606,16 +20604,16 @@
   "repo": "Wilfred/deadgrep",
   "unstable": {
    "version": [
-    20230201,
-    2329
+    20230301,
+    636
    ],
    "deps": [
     "dash",
     "s",
     "spinner"
    ],
-   "commit": "0d3e0725a7fe605978692076ab1d8f1870d8a269",
-   "sha256": "07n6f4axckxvl59ccmfsbzcn1qkaxw145274bs4izscc9x27ss07"
+   "commit": "ce8a6fa1952213aa4b79a7f1fc972541ccb0ae75",
+   "sha256": "1irwr8pjl5261a3zcmfcywmj9rcfbc8gv58wq1mpwa3wy3dvry9v"
   },
   "stable": {
    "version": [
@@ -21359,14 +21357,14 @@
   "repo": "psibi/dhall-mode",
   "unstable": {
    "version": [
-    20220519,
-    1115
+    20230228,
+    1005
    ],
    "deps": [
     "reformatter"
    ],
-   "commit": "c77f1c1e75b6d2725019c5275fc102ae98d25628",
-   "sha256": "0b0pahi122rnfqpjk2svdcyywka2md6sch609d0x7vqlpylk66dx"
+   "commit": "87ab69fe765d87b3bb1604a306a8c44d6887681d",
+   "sha256": "1h55bcn0csy7xacl6lqhr3vfva208rszjn15gsfq0pbwhx4n6zhx"
   }
  },
  {
@@ -21683,11 +21681,11 @@
   "repo": "mgalgs/diffview-mode",
   "unstable": {
    "version": [
-    20220322,
-    2334
+    20230224,
+    1916
    ],
-   "commit": "bba07de698b519c143bffb57143a780b3dac299d",
-   "sha256": "1hq0rx397i5vqjk69m5d7lq9qk8acnd05abxmma86nzq89xi3ba2"
+   "commit": "8f07c0ff4a1acef990589df0d3e32288f19c9d71",
+   "sha256": "05jg0p5qrs77h59mq8mi6fxil8djcb53w3raj441avsywzziigvy"
   },
   "stable": {
    "version": [
@@ -22864,11 +22862,11 @@
   "repo": "purcell/diredfl",
   "unstable": {
    "version": [
-    20220508,
-    805
+    20230224,
+    1302
    ],
-   "commit": "62b559e1d6b69834a56a57eb1832ac6ad4d2e5d0",
-   "sha256": "18ggh4x7gqdnrdaknd4vkd34jgi8aw5s7r3a2xv54p8z22ipxrhh"
+   "commit": "17e805763d57370c4eff2c92ed257b72eeb9f94a",
+   "sha256": "0p9fznvblw6md37lgqjpyw8ifvgp513v2sgfyh6sqwpvzz0zl80g"
   },
   "stable": {
    "version": [
@@ -23275,9 +23273,9 @@
  },
  {
   "ename": "display-wttr",
-  "commit": "a60a6643b6d8a5691d48b47c31eb560e0f793d26",
-  "sha256": "1lhnv2cqff22z7d7n2sx7pqvskyg5fbiax2dhfznf2xjmqh22lzi",
-  "fetcher": "github",
+  "commit": "f09bbadd59823e05964c5608ee96ce3bdcee1dc1",
+  "sha256": "036d8339h71vikld4psyihsw8fwspp854ll3g20ka1k0625csn8x",
+  "fetcher": "sourcehut",
   "repo": "josegpt/display-wttr",
   "unstable": {
    "version": [
@@ -23770,8 +23768,8 @@
   "repo": "Silex/docker.el",
   "unstable": {
    "version": [
-    20221023,
-    1201
+    20230302,
+    2046
    ],
    "deps": [
     "aio",
@@ -23780,8 +23778,8 @@
     "tablist",
     "transient"
    ],
-   "commit": "cc0046e6a557dce0ccc4108dd22e04f21ba8b0dc",
-   "sha256": "11l8jpqj6m04ndhnfz41nhph1rqjvqbfd5vw334mph776aq1baln"
+   "commit": "4a308e6b2184a1b7745df5a8b8adafb29b3f7157",
+   "sha256": "0fa61yfr7bys4cmhhkkcpdbczn19x0b3gqyybhdfpn4cqsrfr83d"
   },
   "stable": {
    "version": [
@@ -24129,15 +24127,15 @@
   "repo": "seagle0128/doom-modeline",
   "unstable": {
    "version": [
-    20230219,
-    1605
+    20230303,
+    847
    ],
    "deps": [
     "compat",
     "shrink-path"
    ],
-   "commit": "6125309c2caa3c98591a4c802e9b4dd2f7ea83e9",
-   "sha256": "1klyfazdqxy2kdb72mbaxy0ravpfikw030q61rbbhl47sp41yxrv"
+   "commit": "c705089c8dd689e7d19edd3c148571cee2fb2864",
+   "sha256": "1wyvp58wzssk38ibmy0c2d3207nwpfv46lh6y07a7yh9hh6adwzc"
   },
   "stable": {
    "version": [
@@ -24708,19 +24706,19 @@
   "repo": "jscheid/dtrt-indent",
   "unstable": {
    "version": [
-    20220725,
-    849
+    20230302,
+    2151
    ],
-   "commit": "d4fd1b4977eb0d534844fddf01c3c51c70c57205",
-   "sha256": "16g4bv2py423l19n0kaz18a41wk5fsrpnqzifdss6amqh0dqyvmf"
+   "commit": "07364ae07301f6f0a1713a8dff520c813849ffb3",
+   "sha256": "0rpl48rdmgi7rsv6kgl048vfafnfcqwmvb46ibm9z3wjxsmfg131"
   },
   "stable": {
    "version": [
     1,
-    8
+    9
    ],
-   "commit": "d4fd1b4977eb0d534844fddf01c3c51c70c57205",
-   "sha256": "16g4bv2py423l19n0kaz18a41wk5fsrpnqzifdss6amqh0dqyvmf"
+   "commit": "07364ae07301f6f0a1713a8dff520c813849ffb3",
+   "sha256": "0rpl48rdmgi7rsv6kgl048vfafnfcqwmvb46ibm9z3wjxsmfg131"
   }
  },
  {
@@ -25399,11 +25397,11 @@
   "repo": "earthly/earthly-emacs",
   "unstable": {
    "version": [
-    20221018,
-    355
+    20230302,
+    1709
    ],
-   "commit": "0427c367768ab52c359c34941ed13dbf419d74d7",
-   "sha256": "01s1srcc1qp9x74gdjha1cmr1fjv1fbwjd2h4rk74alyrhhzhwn5"
+   "commit": "a242a4d68ebefce81879823c54155e0a04d3ea4a",
+   "sha256": "1wycm065l60jviqvy5a5qkkcq5xdfnb8bhjcgq15ip93ks6p4bgi"
   }
  },
  {
@@ -25624,14 +25622,14 @@
   "repo": "joostkremers/ebib",
   "unstable": {
    "version": [
-    20230211,
-    2228
+    20230221,
+    2204
    ],
    "deps": [
     "parsebib"
    ],
-   "commit": "abe6ed461b334673001b930f7e30752aa8aff526",
-   "sha256": "03vn16nrsap8sdy4bindjr3sr1xqy8w9vffy5a970ksygfdv2j14"
+   "commit": "5a03e4662dccbffe63605bb8e88bfb691ebe0afa",
+   "sha256": "0yakr2ai341nzhvibs3r7z06wjf0wnzwdavvagklwciq693w2hz7"
   },
   "stable": {
    "version": [
@@ -26161,14 +26159,14 @@
   "repo": "editorconfig/editorconfig-emacs",
   "unstable": {
    "version": [
-    20230212,
-    617
+    20230302,
+    831
    ],
    "deps": [
     "nadvice"
    ],
-   "commit": "2d13945c8d4c0ceee1c9310a2c1c4375f88a3b1e",
-   "sha256": "12v6jj6nlql00xn76x080y3cb3331zr7k83pk04v67l6wlh9l813"
+   "commit": "e1a391a618ec33d157822dbcc51d010559289f1a",
+   "sha256": "1w39abjjrig030330jhs12qg1gaphh4llmriii60smkwqw01aaf1"
   },
   "stable": {
    "version": [
@@ -26765,16 +26763,16 @@
   "repo": "kostafey/ejc-sql",
   "unstable": {
    "version": [
-    20230219,
-    605
+    20230228,
+    102
    ],
    "deps": [
     "clomacs",
     "dash",
     "spinner"
    ],
-   "commit": "c9a602efd4b3a1b607c630e55e3124d4a63048fb",
-   "sha256": "0pnkg8m4ba8nmxc77lcb316hnjhl205jsdfr29gls8qidlfhxwwn"
+   "commit": "29308faad38e9cabd98fb5a8450df15db1e4a4cb",
+   "sha256": "0n3fwhj760d4cvlarkmnmys303iahrk5643wypc7p0qaai181z3c"
   },
   "stable": {
    "version": [
@@ -26815,14 +26813,14 @@
   "repo": "ahyatt/ekg",
   "unstable": {
    "version": [
-    20230221,
-    602
+    20230304,
+    619
    ],
    "deps": [
     "triples"
    ],
-   "commit": "cb3dfbf8c6faa0aa95f603b855eb37260acdc89d",
-   "sha256": "1za8smby0sshl0icfjqwh6rlwvjzj0mflhf4pwnhynf5n7p3jdjg"
+   "commit": "f19f25279cab76d025f710ce3d373b92f9fad0ca",
+   "sha256": "1lmh6f0bnil197lr9pr7rka84b0ja5b42khnvqlzw30gd1b446n6"
   }
  },
  {
@@ -27012,11 +27010,11 @@
   "repo": "radian-software/el-patch",
   "unstable": {
    "version": [
-    20230219,
-    214
+    20230226,
+    2230
    ],
-   "commit": "ad8b18578d224cf8ebb1cce9a3b1b5a3d93a0e69",
-   "sha256": "0w97dqmn5imqpnwrsp442k23bssx07s5r29xspp00rwp4kjdggwa"
+   "commit": "c4a1b435181596fe71e18b2422e07e693b75203c",
+   "sha256": "0sspbrnkks4bl16jz5bqdwgb75qh0kjv8j09cwr54axbd51mf078"
   },
   "stable": {
    "version": [
@@ -27294,11 +27292,11 @@
   "repo": "Mstrodl/elcord",
   "unstable": {
    "version": [
-    20230203,
-    101
+    20230303,
+    457
    ],
-   "commit": "43ae6c375811754e640b0bae4678bf33e72988e9",
-   "sha256": "03ljcpy7bf08l0zdrq27h2h2mf92rwc8yv26w8bl4gam83ypkk1c"
+   "commit": "e97283f8cdc3ca16a0179a14c78f1ba6e93cef80",
+   "sha256": "1pknwkvf7bvcmy048bpybyrgf1mnw3575mphycjn6r8x9glj073y"
   }
  },
  {
@@ -27367,11 +27365,11 @@
   "repo": "casouri/eldoc-box",
   "unstable": {
    "version": [
-    20221205,
-    638
+    20230228,
+    237
    ],
-   "commit": "5c067f5c195198ffd16df2f455da95e46cc8ce02",
-   "sha256": "12vl8a5xqz1cbi9bg3i7h7rjb1kgwdbfin6pn7zvzajfmg0pi2qf"
+   "commit": "16fbf1f17f09a8308d5e5df3a3a97277baa5736a",
+   "sha256": "100dlzzwaf09i3vp0dj8maf1is0pnp3r21iix41ymxrfcafx6hi1"
   },
   "stable": {
    "version": [
@@ -28036,11 +28034,11 @@
   "repo": "ideasman42/emacs-elisp-autofmt",
   "unstable": {
    "version": [
-    20230221,
-    1124
+    20230223,
+    2328
    ],
-   "commit": "153785d7e7d392ae07fe0f91a8ba3af6dd6d7df6",
-   "sha256": "1q1xbgwbsd2ma7axlajhkq20z446wk5x9an60wynsxshnsjxrlfy"
+   "commit": "70f7070f4e79db4117892a2c5291d101b84c0710",
+   "sha256": "023c32anhia1j1ici7b4g92scps16mv160k03s1q7dgf430lw5ry"
   }
  },
  {
@@ -28827,8 +28825,8 @@
   "repo": "emacs-elsa/Elsa",
   "unstable": {
    "version": [
-    20230220,
-    2011
+    20230304,
+    1228
    ],
    "deps": [
     "cl-lib",
@@ -28837,8 +28835,8 @@
     "lsp-mode",
     "trinary"
    ],
-   "commit": "2776cd0c0617f99cac2da3da764d2f221f62ff2a",
-   "sha256": "12f7svl0nikgqja87xwqhm5xw47sqwmx86f9lx90yadacw8v71qw"
+   "commit": "2126a72f6d5d632741d9f5209997fb4f11133fd7",
+   "sha256": "0ldf83nddj7fixd5wplbhfh9vw3a684rzbxd24qbb23nsivhpqim"
   }
  },
  {
@@ -29142,17 +29140,17 @@
  },
  {
   "ename": "emacsql",
-  "commit": "4872ef038dbbf67008bfa7951574ee372d6ff68d",
-  "sha256": "0mip1v0mrp7b538i949q9jrqlk9sl3i0qxa4jmm99llrs82mmdj0",
+  "commit": "2e40e3364a5dec38672753093c28ae97d85de189",
+  "sha256": "0chvx5y58zabp690fvxxizmvc8px62vqb88xq0s1qmi4k7w08bad",
   "fetcher": "github",
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20230221,
-    1532
+    20230228,
+    1040
    ],
-   "commit": "f0249f655fd1a2c066c5a1b3daa93c80c5ed9865",
-   "sha256": "1hic3rq48l7yvn8sgri66risnlbnjvg86wwmfihhx3xdxh5hgyyg"
+   "commit": "415dbfd846f46d921a70a351695f0d0e8f75da35",
+   "sha256": "01px4ybaywc4yl3cgry6f6anl8j4wgzr72ii7bqzvhc8yv5ml4g6"
   },
   "stable": {
    "version": [
@@ -29172,14 +29170,14 @@
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20230221,
-    1532
+    20230225,
+    2205
    ],
    "deps": [
     "emacsql"
    ],
-   "commit": "f0249f655fd1a2c066c5a1b3daa93c80c5ed9865",
-   "sha256": "1hic3rq48l7yvn8sgri66risnlbnjvg86wwmfihhx3xdxh5hgyyg"
+   "commit": "b436adf09ebe058c28e0f473bed90ccd7084f6aa",
+   "sha256": "1wc3j33cjshsckwk2s7xnfill6l5j5hnn0w03hqw2k81dfqvb8hc"
   },
   "stable": {
    "version": [
@@ -29202,15 +29200,15 @@
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20230221,
-    1532
+    20230224,
+    1201
    ],
    "deps": [
     "emacsql",
     "pg"
    ],
-   "commit": "f0249f655fd1a2c066c5a1b3daa93c80c5ed9865",
-   "sha256": "1hic3rq48l7yvn8sgri66risnlbnjvg86wwmfihhx3xdxh5hgyyg"
+   "commit": "7c533fb6c27c3a10b6ab05bddf663e37c109e459",
+   "sha256": "1jmcxj8hx7900pfg7hlpdfln3higvfl7as931ry5zb2wla5wc76l"
   },
   "stable": {
    "version": [
@@ -29234,14 +29232,14 @@
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20230221,
-    1532
+    20230225,
+    2205
    ],
    "deps": [
     "emacsql"
    ],
-   "commit": "f0249f655fd1a2c066c5a1b3daa93c80c5ed9865",
-   "sha256": "1hic3rq48l7yvn8sgri66risnlbnjvg86wwmfihhx3xdxh5hgyyg"
+   "commit": "b436adf09ebe058c28e0f473bed90ccd7084f6aa",
+   "sha256": "1wc3j33cjshsckwk2s7xnfill6l5j5hnn0w03hqw2k81dfqvb8hc"
   },
   "stable": {
    "version": [
@@ -29264,14 +29262,14 @@
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20230221,
-    1532
+    20230225,
+    2205
    ],
    "deps": [
     "emacsql"
    ],
-   "commit": "f0249f655fd1a2c066c5a1b3daa93c80c5ed9865",
-   "sha256": "1hic3rq48l7yvn8sgri66risnlbnjvg86wwmfihhx3xdxh5hgyyg"
+   "commit": "b436adf09ebe058c28e0f473bed90ccd7084f6aa",
+   "sha256": "1wc3j33cjshsckwk2s7xnfill6l5j5hnn0w03hqw2k81dfqvb8hc"
   },
   "stable": {
    "version": [
@@ -29294,14 +29292,14 @@
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20230221,
-    1532
+    20230224,
+    1201
    ],
    "deps": [
     "emacsql"
    ],
-   "commit": "f0249f655fd1a2c066c5a1b3daa93c80c5ed9865",
-   "sha256": "1hic3rq48l7yvn8sgri66risnlbnjvg86wwmfihhx3xdxh5hgyyg"
+   "commit": "7c533fb6c27c3a10b6ab05bddf663e37c109e459",
+   "sha256": "1jmcxj8hx7900pfg7hlpdfln3higvfl7as931ry5zb2wla5wc76l"
   }
  },
  {
@@ -29312,45 +29310,15 @@
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20230221,
-    1532
+    20230224,
+    1201
    ],
    "deps": [
     "emacsql",
     "sqlite3"
    ],
-   "commit": "f0249f655fd1a2c066c5a1b3daa93c80c5ed9865",
-   "sha256": "1hic3rq48l7yvn8sgri66risnlbnjvg86wwmfihhx3xdxh5hgyyg"
-  }
- },
- {
-  "ename": "emacsql-sqlite3",
-  "commit": "402d5f088111264aaca5196da9ca3ffada3220c6",
-  "sha256": "0kb92kgbhxllyx72igxlky5kzp9z8175zw9m8irxjb8x523sf499",
-  "fetcher": "github",
-  "repo": "cireu/emacsql-sqlite3",
-  "unstable": {
-   "version": [
-    20220304,
-    1014
-   ],
-   "deps": [
-    "emacsql"
-   ],
-   "commit": "2113618732665f2112cb932a66c0e89c404d8777",
-   "sha256": "0r8svrd0d4cflx8a8gkynnhafcpv3ksn9rds8dhyx5yibximbzsw"
-  },
-  "stable": {
-   "version": [
-    1,
-    0,
-    2
-   ],
-   "deps": [
-    "emacsql"
-   ],
-   "commit": "50aa9bdd76b0d18bf80526cff13a69fe306ee29c",
-   "sha256": "1jzvvsvi8jm2ws3y49nmpmwd3zlvf8j83rl2vwizd1aplwwdnmd6"
+   "commit": "7c533fb6c27c3a10b6ab05bddf663e37c109e459",
+   "sha256": "1jmcxj8hx7900pfg7hlpdfln3higvfl7as931ry5zb2wla5wc76l"
   }
  },
  {
@@ -29457,14 +29425,14 @@
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20230219,
-    1700
+    20230301,
+    1415
    ],
    "deps": [
     "compat"
    ],
-   "commit": "8e7c53a8ec6969a8d54a22c7cb76f15e2e7fa3f9",
-   "sha256": "0dj0qds3mqc7bi4z945519q260mc0jrkmwjh6cz74dlw4csd0c1a"
+   "commit": "a6ea648cac9edc06b60b9b08f9b2b2c392163bd9",
+   "sha256": "0qn02yk9gk3knsq6kwbkkjpcr5zf0b1v24faj1fxbh1s009n8wbn"
   },
   "stable": {
    "version": [
@@ -30058,11 +30026,11 @@
   "repo": "isamert/empv.el",
   "unstable": {
    "version": [
-    20230203,
-    2159
+    20230226,
+    2322
    ],
-   "commit": "a45a2a01a7e629c9126b444d952fe71bcc9a262f",
-   "sha256": "04hndxiq5k3zgh0wq8xcn8dzf65fg9zjqb9gav9w53dq3l236h81"
+   "commit": "4e42b9b066ff0cd970328d769d736655be635e7e",
+   "sha256": "1yjsqp00d1r3b7ykrcysgii09nywm4mampzcnh7fk00bhbmcsdlw"
   },
   "stable": {
    "version": [
@@ -30468,8 +30436,8 @@
   "repo": "emacscollective/epkg",
   "unstable": {
    "version": [
-    20230220,
-    1945
+    20230222,
+    1304
    ],
    "deps": [
     "closql",
@@ -30477,8 +30445,8 @@
     "emacsql",
     "llama"
    ],
-   "commit": "576ba9fedc360d2f7dfb724f9f767cc4688e5b7f",
-   "sha256": "1ghx8y814wi09zi3fa19nmxw7b0v6fp4mb49ibf46608k0vndq0y"
+   "commit": "62f4763fdf6d372d0fa28ad18d5ae84112798c61",
+   "sha256": "0drx1svf0szqjlqb5x01kb8rgrjyjh27b3pvrvcbjx0yiaplmpw0"
   },
   "stable": {
    "version": [
@@ -32138,11 +32106,11 @@
   "repo": "emacs-ess/ESS",
   "unstable": {
    "version": [
-    20221204,
-    1348
+    20230302,
+    2111
    ],
-   "commit": "b6aefb9ca231c3cbb1a6532b8afa4022c2678f81",
-   "sha256": "0xjj842cxqg6lka9h4a0qamdjc0iifnhcddpdafarbssh2qaxiys"
+   "commit": "86d1bce8b53522a5939924960025799e66d9414e",
+   "sha256": "074drba1z8h0cidj7y657905lpkxp7ysds3iipl1nz24lfx6s28n"
   },
   "stable": {
    "version": [
@@ -32771,15 +32739,15 @@
   "repo": "emacs-evil/evil",
   "unstable": {
    "version": [
-    20230220,
-    1805
+    20230304,
+    949
    ],
    "deps": [
     "cl-lib",
     "goto-chg"
    ],
-   "commit": "22d76a4080e40381aae194c94f3bc16ba67a330a",
-   "sha256": "110gdl73jfy0r28vs34bipyq692h2v1wfinrgkpak1s09zwcmnd3"
+   "commit": "2b2ba3cbeabe1f239b6b0ebdaddcb68dd158bd1f",
+   "sha256": "018kdczyp7aq89xwwim6mr3mk60a4wdj27radkl0va5xqkgbdscd"
   },
   "stable": {
    "version": [
@@ -32972,15 +32940,15 @@
   "repo": "emacs-evil/evil-collection",
   "unstable": {
    "version": [
-    20230214,
-    1800
+    20230226,
+    2219
    ],
    "deps": [
     "annalist",
     "evil"
    ],
-   "commit": "aaf3e0038e9255659fe0455729239c08498c4c0b",
-   "sha256": "1791240px7n98k18cxsi2shdbjiayn80r20y86qdmb8j82rpdqcn"
+   "commit": "4d10a2d3305bbe28c1e11a059e3e9c8d2cdaad01",
+   "sha256": "0w014pa2qfd88zq4ihsz80lgshhfya61mncafnjxbf5rz2c5cxls"
   },
   "stable": {
    "version": [
@@ -35222,11 +35190,11 @@
   "url": "https://repo.or.cz/external-dict.el.git",
   "unstable": {
    "version": [
-    20221210,
-    407
+    20230228,
+    828
    ],
-   "commit": "a9ceb6c2e12df460ce1686d47cafd88f212d0291",
-   "sha256": "1sdnzdph6gck2ghmafad10xc99avj7i01ad2r9r6iixhpa5qbpb9"
+   "commit": "68ab3e5f78239774d1710874e8a68e3f8498cee3",
+   "sha256": "09nxvrpz26kszc57lba6acial7196vc68rh23x12jqr9mrri6vhi"
   }
  },
  {
@@ -35800,11 +35768,11 @@
   "repo": "ideasman42/emacs-fancy-compilation",
   "unstable": {
    "version": [
-    20230109,
-    536
+    20230223,
+    2309
    ],
-   "commit": "889e77c899cbf28673915b7b0161d45734bfdcb7",
-   "sha256": "1zxynjsa6h0nvlkrvbdrzvqkxq10sggsg62lpaf1gzx1wqshhfq4"
+   "commit": "d5d790dee6b07f866d203c5c174440ec8a2b2215",
+   "sha256": "0x2b5fp6f4klsnpwdgls99b1jdch1z0yqy69bgrpr51bd1axshkd"
   }
  },
  {
@@ -36796,8 +36764,8 @@
   "repo": "LaurenceWarne/finito.el",
   "unstable": {
    "version": [
-    20230116,
-    1124
+    20230225,
+    1326
    ],
    "deps": [
     "async",
@@ -36808,8 +36776,8 @@
     "s",
     "transient"
    ],
-   "commit": "286bea5b4f27d906aa7fe71baa35c8f2bf55c286",
-   "sha256": "0g8sg0d1d6p9lwxnb0agj3cjnhqwyxgddqpvpi271l2hvvdaq7y0"
+   "commit": "c8143ff6d32d13f809688800e761250b113d1b0f",
+   "sha256": "05gwxb8w1d2kwp9yd7pcr7pqzmbal0yhkiwxqqf28m9j2vrcyn3n"
   },
   "stable": {
    "version": [
@@ -37670,8 +37638,8 @@
   "repo": "flycheck/flycheck",
   "unstable": {
    "version": [
-    20230218,
-    2135
+    20230226,
+    6
    ],
    "deps": [
     "dash",
@@ -37679,8 +37647,8 @@
     "pkg-info",
     "seq"
    ],
-   "commit": "55614401a955e73f5c0f05c0e098d9e717e3116d",
-   "sha256": "1ywsdyzagwzrj0mjifn4yzyv5xxgaxrr865rxrp6dj474h054dnj"
+   "commit": "2f73050144e1ec0aca312cbe37aee3233ba45217",
+   "sha256": "1nhyq2n2j5k0p067cvh6qj93p8174zzq0mi11qan6df4ha231hg4"
   },
   "stable": {
    "version": [
@@ -38535,28 +38503,28 @@
   "repo": "falcosecurity/flycheck-falco-rules",
   "unstable": {
    "version": [
-    20230213,
-    1603
+    20230302,
+    2340
    ],
    "deps": [
     "flycheck",
     "let-alist"
    ],
-   "commit": "ba359f2d5968df47a100e78758f280fe0c965f07",
-   "sha256": "03w6alsvp7bcb2qpgva9w67c1xdbcgfgan6kfzmf6shrni93gldk"
+   "commit": "1ad301d497ade9556327053ca571ee51bf0c0633",
+   "sha256": "0z1p2np23gmd07ssaaf9mp4halazf79fldmirff09m1zckcan5p9"
   },
   "stable": {
    "version": [
+    1,
     0,
-    9,
-    1
+    0
    ],
    "deps": [
     "flycheck",
     "let-alist"
    ],
-   "commit": "ba359f2d5968df47a100e78758f280fe0c965f07",
-   "sha256": "03w6alsvp7bcb2qpgva9w67c1xdbcgfgan6kfzmf6shrni93gldk"
+   "commit": "1ad301d497ade9556327053ca571ee51bf0c0633",
+   "sha256": "0z1p2np23gmd07ssaaf9mp4halazf79fldmirff09m1zckcan5p9"
   }
  },
  {
@@ -40634,11 +40602,11 @@
   "repo": "orzechowskid/flymake-eslint",
   "unstable": {
    "version": [
-    20221002,
-    2307
+    20230301,
+    1441
    ],
-   "commit": "efbf9e1fcc6ba4959c4ad0435742c96099f4f96f",
-   "sha256": "0qmfwfi818l8v18srkbz7hsq59wdklgdlqx1q6824qjndbrb41nq"
+   "commit": "82b1345c699172b6092e13be2c4cc10551d88b90",
+   "sha256": "0clwrn05hkc45y46q76xv25bp2gdnrk9c96n43fzxadzhw8ivv7p"
   },
   "stable": {
    "version": [
@@ -41631,20 +41599,20 @@
   "repo": "shaohme/flymake-yamllint",
   "unstable": {
    "version": [
-    20220531,
-    913
+    20230226,
+    1024
    ],
-   "commit": "f269e6614993f3c56d545e7d7b225ca2ba1da342",
-   "sha256": "0pw2c22nvy4fkcqbhkrj94q66sx7ggcan26wvy9z6wp04qzaiva8"
+   "commit": "020d2a33568c8069801db9dd6992b8961a58de8d",
+   "sha256": "0ccq6j8x43arxm43rys1mcfppmq60zlfp5hbznxbzy208jck47rv"
   },
   "stable": {
    "version": [
     0,
     1,
-    4
+    5
    ],
-   "commit": "f269e6614993f3c56d545e7d7b225ca2ba1da342",
-   "sha256": "0pw2c22nvy4fkcqbhkrj94q66sx7ggcan26wvy9z6wp04qzaiva8"
+   "commit": "0134f9f864749f30f8ea3c6a86865b35d4352cea",
+   "sha256": "00ys5k6xx3wcccj37n326749ypifc43dafjp28kmqgf218lrfng4"
   }
  },
  {
@@ -42346,8 +42314,8 @@
   "repo": "magit/forge",
   "unstable": {
    "version": [
-    20230220,
-    1945
+    20230222,
+    1917
    ],
    "deps": [
     "closql",
@@ -42361,8 +42329,8 @@
     "transient",
     "yaml"
    ],
-   "commit": "3164739dc70ee5ecf05d87dba9dc803d62a89adf",
-   "sha256": "01mxlikyxjl9q4gc5bp0i5vy2jvg7fc9ramilajgx37yf7nf5gn2"
+   "commit": "ba35ffc9bafc6457cc95633904e53e34e544543f",
+   "sha256": "1s7mdprdl2rd9cwnig854gypxqgpyl4xy824vly3lp0rffw7n9v7"
   },
   "stable": {
    "version": [
@@ -42417,15 +42385,15 @@
   "repo": "lassik/emacs-format-all-the-code",
   "unstable": {
    "version": [
-    20221210,
-    1608
+    20230223,
+    2008
    ],
    "deps": [
     "inheritenv",
     "language-id"
    ],
-   "commit": "c156ffe5f3c979ab89fd941658e840801078d091",
-   "sha256": "0h6sv36psl9rp1xvg5xzz4w2c7xlrz5iykivf7cfnq5g48aqsihs"
+   "commit": "c6f33e6efb55b5e5112d3d1366fea910d3629de2",
+   "sha256": "07xrrkiz0mxkw4hn92j3f19ghpwljbxnkbmq77yi6mlah7lrgcqa"
   },
   "stable": {
    "version": [
@@ -43566,11 +43534,11 @@
   "repo": "bling/fzf.el",
   "unstable": {
    "version": [
-    20230114,
-    403
+    20230224,
+    1236
    ],
-   "commit": "1d80e76df0899e26196aea150c29fba95fc73ed6",
-   "sha256": "075v5ypn4clkgg9jb4jd9xrw3ldy7sz5f2vryf5kniwm8zhs85yi"
+   "commit": "f90ee73f9427ddce396fdca93a5be1ea04e56a1b",
+   "sha256": "1zyqwd81mpc0xy63s5rkbj8r33ljd0i8bz2iqd5j7a7y26ym9r5z"
   },
   "stable": {
    "version": [
@@ -43831,14 +43799,14 @@
   "repo": "emacs-geiser/geiser",
   "unstable": {
    "version": [
-    20230120,
-    1738
+    20230228,
+    345
    ],
    "deps": [
     "project"
    ],
-   "commit": "e54d5e6dc659c252d10c4280f4c4d78d38623df5",
-   "sha256": "13q78d6pgmv7nmv0c4nfggbf29l624q73sycz3gr6hqng6kdlsvb"
+   "commit": "bd12f2dc6c5949e260f094fb60737498cd0ae9a5",
+   "sha256": "16qi3vk1yps4f5v98ipdl5kq0jq5qlnlpx8c598csj9yk86p1hsw"
   },
   "stable": {
    "version": [
@@ -43861,25 +43829,25 @@
   "repo": "emacs-geiser/chez",
   "unstable": {
    "version": [
-    20221027,
-    137
+    20230228,
+    2253
    ],
    "deps": [
     "geiser"
    ],
-   "commit": "d64687c46dcd12aa3225a0fa38269f79a248dfb0",
-   "sha256": "0hjbml8jmix32wpzjlb9wh8kkbvzzr3lrj4nrm8srnp2zibyqw4q"
+   "commit": "04ab4387fed68659f21377dbe74513edac2fd134",
+   "sha256": "19yv5brhzf10hsazmm8s1b058d434hv60a52s08m3kxyrkwr5sca"
   },
   "stable": {
    "version": [
     0,
-    17
+    18
    ],
    "deps": [
     "geiser"
    ],
-   "commit": "48427d4aecc6fed751d266673f1ce2ad57ddbcfc",
-   "sha256": "03fc9ahb0pmznkcnxzgpni4clj1zgky6vaqkc94nf8b8swniwkm9"
+   "commit": "04ab4387fed68659f21377dbe74513edac2fd134",
+   "sha256": "19yv5brhzf10hsazmm8s1b058d434hv60a52s08m3kxyrkwr5sca"
   }
  },
  {
@@ -44626,16 +44594,16 @@
   "repo": "magit/ghub",
   "unstable": {
    "version": [
-    20230212,
-    2209
+    20230301,
+    1402
    ],
    "deps": [
     "compat",
     "let-alist",
     "treepy"
    ],
-   "commit": "47b7dc9bb299d50647cd24efebaf41dbc07d9e90",
-   "sha256": "0k9zx62cwcb3pribmj1s4f7v7d4rg3msnscv1y2pjf2x740a1vj9"
+   "commit": "6a5de97649ff3eca9aa20b79f3526b4b3ab86b13",
+   "sha256": "1xn95k8fd55q5z5kv3bzhvivvgk860gxsvsrav8s7d5clrvl5ilm"
   },
   "stable": {
    "version": [
@@ -46504,11 +46472,11 @@
   "repo": "emacs-gnuplot/gnuplot",
   "unstable": {
    "version": [
-    20230218,
-    1717
+    20230224,
+    926
    ],
-   "commit": "663a89d263d4f26b996796d01b6a3b783449e0f5",
-   "sha256": "0s0k18ibi4b2vn6l7rwdk79g6ck6xafxzzbja8a8y0r8ljfssfgb"
+   "commit": "9a31a12903cd3d9eb413948ef206023917c0d469",
+   "sha256": "1g3gnbb684rhclwprrx1jm81wsn0l65zkw6zcy8mpgk0ryx1nkhz"
   },
   "stable": {
    "version": [
@@ -47346,11 +47314,11 @@
   "repo": "lorniu/go-translate",
   "unstable": {
    "version": [
-    20230112,
-    1532
+    20230304,
+    644
    ],
-   "commit": "e8343e7d41af67f55c2da9231fb275a93382a4c8",
-   "sha256": "0f8d96pz676bl1b8rh2wxhdw1incaf691rkdlwzyzsar51c11dj9"
+   "commit": "cb8002277d44c6b548f7e924fa1715706b5f986a",
+   "sha256": "1ca7pcvfzl69qc1zsvx2ifz2za88hb79vvckaw924pxqzabrcix9"
   },
   "stable": {
    "version": [
@@ -48017,6 +47985,30 @@
    "sha256": "1vg4sc6j0i03riwzvj8pg333fihj4g2nwd3pgahjfkxps7fbmlqv"
   }
  },
+ {
+  "ename": "gptai",
+  "commit": "24a96bdf7802aacded56d84e8824d9394335a309",
+  "sha256": "15m3nxlgzw0was6c3f3wmq6zw98fx47ga7dlxsb5wl3pnpr8nxnc",
+  "fetcher": "github",
+  "repo": "antonhibl/gptai",
+  "unstable": {
+   "version": [
+    20230227,
+    1036
+   ],
+   "commit": "a8de3ae18fc0fcec220a236165a81dfdc042d79a",
+   "sha256": "0drg83jnsly60mms9l0jl50wlffv4nc810pgh6fggr1is6yq96nk"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    0
+   ],
+   "commit": "fde04c9905de2a7ded5a1590e8296fee801d313a",
+   "sha256": "1jb8v4fdx5kaf6jckzpfckpmkb6isl3jj8lcijh1wxcjwj7wdyjj"
+  }
+ },
  {
   "ename": "grab-mac-link",
   "commit": "e4cc8a72a9f161f024ed9415ad281dbea5f07a18",
@@ -48146,38 +48138,6 @@
    "sha256": "1jpfyqnqd8nj0g8xbiw4ar2qzxx3pvhwibr6hdzhyy9mmc4yzdgk"
   }
  },
- {
-  "ename": "grails-projectile-mode",
-  "commit": "35d49029c1f665ad40e543040d98d5a770bfea96",
-  "sha256": "0dy8v2mila7ccvb7j5jlfkhfjsjfk3bm3rcy84m0rgbqjai67amn",
-  "fetcher": "github",
-  "repo": "yveszoundi/grails-projectile-mode",
-  "unstable": {
-   "version": [
-    20160327,
-    1324
-   ],
-   "deps": [
-    "cl-lib",
-    "projectile"
-   ],
-   "commit": "8efca50ce92b556fe9d467b157d7aec635bcc017",
-   "sha256": "0xnj0wp0na53l0y8fiaah50ij4r80j8a29hbjbcicska21p5w1s1"
-  },
-  "stable": {
-   "version": [
-    1,
-    1,
-    2
-   ],
-   "deps": [
-    "cl-lib",
-    "projectile"
-   ],
-   "commit": "8efca50ce92b556fe9d467b157d7aec635bcc017",
-   "sha256": "0xnj0wp0na53l0y8fiaah50ij4r80j8a29hbjbcicska21p5w1s1"
-  }
- },
  {
   "ename": "grammarly",
   "commit": "6bfa47f73110bdf2ca1b223dbed16f73c08a12f2",
@@ -48388,11 +48348,11 @@
   "repo": "ppareit/graphviz-dot-mode",
   "unstable": {
    "version": [
-    20230213,
-    1945
+    20230227,
+    2008
    ],
-   "commit": "a3cbfa969051dd638a993e1962e2b965067896f6",
-   "sha256": "01f0p4gkbr2n57qkr4hxgwqm7rsflqp3y806ab4l66g42xn1lp5j"
+   "commit": "3199817b54ffd6644b9c1c3fdd2d9317bf95a152",
+   "sha256": "19jj3j6r1pjq8y7vi7aw99zcphbcicjcvhamxbb42s5ix2zafpb3"
   },
   "stable": {
    "version": [
@@ -49136,11 +49096,11 @@
   "repo": "Overdr0ne/gumshoe",
   "unstable": {
    "version": [
-    20230115,
-    2105
+    20230302,
+    457
    ],
-   "commit": "0ada8c575d4e94b4f3edb0092239cfa835b17726",
-   "sha256": "0jq43w12j6sf6qammahfyhmzcq78y2w00lmaxr2mjqdmq435vhah"
+   "commit": "3b65ee2496d6de3c7c47a821b38a5a19e0b64c2a",
+   "sha256": "1xs25f7di94fb32ahh6h5rkv37bn9vrdahkp0hp4c7s9jpvxf5im"
   }
  },
  {
@@ -49290,14 +49250,14 @@
   "repo": "hhvm/hack-mode",
   "unstable": {
    "version": [
-    20220825,
-    127
+    20230227,
+    1950
    ],
    "deps": [
     "s"
    ],
-   "commit": "26f06ffe82574f98e7da381e48202eceb8ef0793",
-   "sha256": "0sbrrwlr64dkb1dnfblx5l8ypwmcjxwbzf7ppqjnw0n2wx466751"
+   "commit": "278e4cc4032bff92060496cf1179643cfc6f9c0f",
+   "sha256": "0b7831sklgal1zky772qdmg6b2a1kdy4nwhz398rb8shx66fx4pm"
   },
   "stable": {
    "version": [
@@ -49788,11 +49748,11 @@
   "repo": "haskell/haskell-mode",
   "unstable": {
    "version": [
-    20221113,
-    1425
+    20230304,
+    921
    ],
-   "commit": "a34ccdc54be15043ff0d253c3c20087524255491",
-   "sha256": "1z2jcgdm5bc13zwl4y7fn5rxqqzs3i54qw32wb2hwpa42izwq159"
+   "commit": "20d4e2300302a9af673e82d0185d3f489bfb0f59",
+   "sha256": "1n6r2y26rrb4y6c849lwfkckz8426jpcx2d4dzv5jkycvhcpzw59"
   },
   "stable": {
    "version": [
@@ -50038,11 +49998,11 @@
   "repo": "purcell/emacs-hcl-mode",
   "unstable": {
    "version": [
-    20200315,
-    2129
+    20230302,
+    1029
    ],
-   "commit": "c3d1158ad1a64f06aa8986ab1cdea6b7fbdd4bf7",
-   "sha256": "0qza5pgpzcabik3592dk25glsv9zcg84pn1jzm43f9b1j9w5iv4i"
+   "commit": "35784854efd29fa8c9fe827654d747a2ace5cb19",
+   "sha256": "1glz8p89c6mfrh92wycinqr1ffk5b6skjjn9qpqw6n510ccpzhwg"
   },
   "stable": {
    "version": [
@@ -50115,15 +50075,15 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20230221,
-    819
+    20230224,
+    658
    ],
    "deps": [
     "helm-core",
     "popup"
    ],
-   "commit": "fb3df89c7b0a68c79d6725beb20d3dc6ccd348a1",
-   "sha256": "189d1ldhaw83ahvjpi1l5q6v1agglvbll9qimfyv8g2h4nj50730"
+   "commit": "4d42ea5d0797696e6301ee5e193707ea394631e2",
+   "sha256": "1yarkycw8ly7iamj5gb0alzq8izyfizcgzym9clz7mis73v87afp"
   },
   "stable": {
    "version": [
@@ -51021,14 +50981,14 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20230217,
-    602
+    20230227,
+    649
    ],
    "deps": [
     "async"
    ],
-   "commit": "dfd6403947c5cd9f32afcd6bc92a1756cc958c82",
-   "sha256": "03rw1j7cs7glwcnwxp69zl0csfj138csyzcg6g2yj1vsm31mx2mn"
+   "commit": "e8957d1b38abd554aecfb2bf87ffc88b8d3311a7",
+   "sha256": "1xnnslv3gdqniwakz5xlxzdbvyiq1kja4rfka6z9gav4jqbvck1a"
   },
   "stable": {
    "version": [
@@ -55847,24 +55807,6 @@
    "sha256": "1xqrd6z015ka42b1j1kakym3qvv1m5ip450fiffkv8gmfnxi7mkj"
   }
  },
- {
-  "ename": "hl-fill-column",
-  "commit": "68c40d7b6af664e01083b78c60b6a8e66b278a4e",
-  "sha256": "1kv77zfz1rd60cajjgljn8b04j6szqwwc3ialfxf6wdzh1w28jd3",
-  "fetcher": "github",
-  "repo": "laishulu/hl-fill-column",
-  "unstable": {
-   "version": [
-    20200607,
-    757
-   ],
-   "deps": [
-    "names"
-   ],
-   "commit": "5782a91ba0182c4e562fa0db6379ff9dd472856b",
-   "sha256": "0sfki2844yjlvnjlaia0n46af3c5y1bi74x91icwxccqwlkyg8jg"
-  }
- },
  {
   "ename": "hl-indent",
   "commit": "3aa6ce8f3d1349e28dd9dea8396c38257e3cea2f",
@@ -58817,14 +58759,14 @@
   "repo": "clojure-emacs/inf-clojure",
   "unstable": {
    "version": [
-    20221114,
-    616
+    20230226,
+    653
    ],
    "deps": [
     "clojure-mode"
    ],
-   "commit": "e5ce3839835b9b561fca5810f43f413c96c197d9",
-   "sha256": "04ggx767a795scidy0f58d577pm7ipgpxpi43rlqc2g9gcgzk9sd"
+   "commit": "fb9b5ea55f9ef02be32660cc29df15023968fb78",
+   "sha256": "0kf9hm3l95yq1mxm6has2s13jw0rhxzrv10x5ym4qvr390rc9dic"
   },
   "stable": {
    "version": [
@@ -58916,11 +58858,11 @@
   "repo": "nonsequitur/inf-ruby",
   "unstable": {
    "version": [
-    20230122,
-    246
+    20230304,
+    1512
    ],
-   "commit": "0ce7f4049edcae188b4643b3163e5301f9ef09cc",
-   "sha256": "0ygm4y0iwvh1mz883x9727jlw0pnf0xgl4b1xysbvsyg6gplf0xv"
+   "commit": "6f1df882ab319758af43877fa20465f6566efbf3",
+   "sha256": "11my63lfb3lcd2df0ych1hq3c3jcriws4ljvrmx1qqgxphli3dsm"
   },
   "stable": {
    "version": [
@@ -59385,10 +59327,10 @@
  },
  {
   "ename": "insecure-lock",
-  "commit": "1fe53161ec25badb9a4b1b415f42d2d520bb614c",
-  "sha256": "1j1xkwqyrcgprsnqihd7c9x85rrphskwcjnvc9firvyw8rs5k4sr",
+  "commit": "170ba8b01dbb8385260ef546ecb4e5239c6cc686",
+  "sha256": "0c256qyrbnanly930w1kj13mnysw0pvklnvqw51pdyjq9cs30y3x",
   "fetcher": "github",
-  "repo": "BlueFlo0d/insecure-lock",
+  "repo": "kchanqvq/insecure-lock",
   "unstable": {
    "version": [
     20221111,
@@ -59748,14 +59690,14 @@
   "repo": "emarsden/ipp-el",
   "unstable": {
    "version": [
-    20220830,
-    1336
+    20230303,
+    1138
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "21d3b3fd5d1e655126ee03dac9d6b46cad9deef6",
-   "sha256": "1w0mbpprzrf0b24s0cdm6h3g1m6ydp844n3wyd3nx0rf3w980wsy"
+   "commit": "8011ef4f550ebfbeefcacc1196a103580c730cfe",
+   "sha256": "05l1ryj54h5ylqia3zwncbsdqdklpj7pzvrmarnmfrs722r1s5fg"
   },
   "stable": {
    "version": [
@@ -60879,14 +60821,14 @@
   "repo": "Yevgnen/ivy-rich",
   "unstable": {
    "version": [
-    20210409,
-    931
+    20230228,
+    608
    ],
    "deps": [
     "ivy"
    ],
-   "commit": "600b8183ed0be8668dcc548cc2c8cb94b001363b",
-   "sha256": "1dv6vr7fv32v5m04zdy02sdajpvrnpc4i3pbh2dwfv73ff8d8yxm"
+   "commit": "4fdd4669d69c9e8248b361b6e069b27d10e809e4",
+   "sha256": "1marlsm5rcnsd3ddiwy82q8q05pchrjw867ngp7vrrlvi17x5hcg"
   },
   "stable": {
    "version": [
@@ -61854,11 +61796,11 @@
   "repo": "ianyepan/jetbrains-darcula-emacs-theme",
   "unstable": {
    "version": [
-    20210602,
-    1430
+    20230223,
+    1901
    ],
-   "commit": "f57c359044ff1fa90db62a60b6691ff8d65c82f3",
-   "sha256": "17wd6yzhjdw5j3bpn6bnga5nkwdnqgk8nprqiavsir4ghkzw2h46"
+   "commit": "46f153385e50998826ca13e18056c6a972768cfd",
+   "sha256": "1qpjipigq320ri48ah8mnl7lq4hf8drk5lnpqr4csa7cgi83md6l"
   },
   "stable": {
    "version": [
@@ -62869,11 +62811,14 @@
   "repo": "FelipeLema/julia-formatter.el",
   "unstable": {
    "version": [
-    20220106,
-    1414
+    20230301,
+    1807
+   ],
+   "deps": [
+    "session-async"
    ],
-   "commit": "a17490fbf8902fc11827651f567924edb22f81cb",
-   "sha256": "15ij7l80s847ykphdpmlcbj1jdhfx2ki6gkzqh90sbil3yby0qzs"
+   "commit": "6297a3e6b4b24ec0158b43b886be346043c2772f",
+   "sha256": "01r1mrnxn53fbz2p2cvzn967i35qq2gph7vp1r2sp8zv06k8ybaj"
   }
  },
  {
@@ -63201,20 +63146,20 @@
   "repo": "leon-barrett/just-mode.el",
   "unstable": {
    "version": [
-    20221107,
-    1633
+    20230303,
+    2255
    ],
-   "commit": "45a221063093f3461816913acdaba898e62b42ce",
-   "sha256": "08n2z3822g5gq2zdbj2nzmd5y4xwa8w4bpgcgdjffnc9casnjdwm"
+   "commit": "d7f52eab8fa3828106f80acb1e2176e5877b7191",
+   "sha256": "103jwkmg3dphmr885rpbxjp3x8xw45c0zbcvwarkv4bjhph8y4vh"
   },
   "stable": {
    "version": [
     0,
     1,
-    7
+    8
    ],
-   "commit": "45a221063093f3461816913acdaba898e62b42ce",
-   "sha256": "08n2z3822g5gq2zdbj2nzmd5y4xwa8w4bpgcgdjffnc9casnjdwm"
+   "commit": "d7f52eab8fa3828106f80acb1e2176e5877b7191",
+   "sha256": "103jwkmg3dphmr885rpbxjp3x8xw45c0zbcvwarkv4bjhph8y4vh"
   }
  },
  {
@@ -63678,6 +63623,25 @@
    "sha256": "114hjz7k8p8xmpfbv2img98qfkb46wn4mz5sdbl7278f973z2yqv"
   }
  },
+ {
+  "ename": "kconfig-ref",
+  "commit": "2edbef3c799e7832945898d2df91464d1c9b8008",
+  "sha256": "0npsv07jhzav22iv7jdr04k2gqavc7m5x41qgih4m0zwqq0y031v",
+  "fetcher": "github",
+  "repo": "seokbeomKim/kconfig-ref",
+  "unstable": {
+   "version": [
+    20230220,
+    1207
+   ],
+   "deps": [
+    "projectile",
+    "ripgrep"
+   ],
+   "commit": "dfb127fa5ac003a06f108d2e876c84a1931e5678",
+   "sha256": "1rzqj7if1qk59rhp9ddmw0hjf52niacdvyacpdcyc7v7m49bnwil"
+  }
+ },
  {
   "ename": "kdeconnect",
   "commit": "c363866d30fb86ae636d30def8c3847711ada762",
@@ -64302,14 +64266,14 @@
   "repo": "debanjum/khoj",
   "unstable": {
    "version": [
-    20230218,
-    231
+    20230301,
+    423
    ],
    "deps": [
     "transient"
    ],
-   "commit": "61b6ee2857b92721fc2c7e1329ae476a8d41f040",
-   "sha256": "16rcjgyaqkncfxy8zihn339rj1dxc55pcr4h1m1z1hpq7dnk895a"
+   "commit": "e77a5ffc835dd006e17d9903307413dd495db729",
+   "sha256": "1pnl222qv1z1ggfhjk20x1ngi360jwkzwf5zil0v4lgrlmp6xf6i"
   },
   "stable": {
    "version": [
@@ -64553,6 +64517,24 @@
    "sha256": "1ld3ccg8q7hmjrj60rxvmmfy4dpm2lvlshjqdf9ifgjzp221g4vb"
   }
  },
+ {
+  "ename": "kkp",
+  "commit": "dcae17bc6cc208122587fb2edaaedde2bc30a89c",
+  "sha256": "1izg1ga1djshr7vmkk0pxsywgyz64dcc7abnraianwb7005lsxgb",
+  "fetcher": "github",
+  "repo": "benjaminor/kkp",
+  "unstable": {
+   "version": [
+    20230301,
+    2147
+   ],
+   "deps": [
+    "compat"
+   ],
+   "commit": "38440c0b64c12299dcf789622d59d1c9b85fca9e",
+   "sha256": "1vn219njvxlbcqkp0bg9y1wdsh0l46xiqih40wc3zqmpajciwpq2"
+  }
+ },
  {
   "ename": "klere-theme",
   "commit": "962f7c87d0630399ea388f25ec5792fa2f2b4489",
@@ -64576,11 +64558,11 @@
   "repo": "vifon/kmacro-x.el",
   "unstable": {
    "version": [
-    20220323,
-    2215
+    20230303,
+    2339
    ],
-   "commit": "429abd82c97031948b7681197551bb77708bd174",
-   "sha256": "07yxqcq84hlj3h3b66cwlmmk4cfnwb7pfr5lqvgaxywvziv2hqng"
+   "commit": "913e08cfa377eb1537ed066e2a4f08b8d8d59a5e",
+   "sha256": "1dhpghbaqdjsmwkhf96qi7cakzbwm4gpw7wjr9l75dnw132fczn9"
   }
  },
  {
@@ -65109,16 +65091,15 @@
   "repo": "tecosaur/LaTeX-auto-activating-snippets",
   "unstable": {
    "version": [
-    20220509,
-    1234
+    20230302,
+    1345
    ],
    "deps": [
     "aas",
-    "auctex",
-    "yasnippet"
+    "auctex"
    ],
-   "commit": "44533de4968fee924d9cc81ce9a23c9d82847db3",
-   "sha256": "13rflldz3684qv6xvg44sj6r1dzaqclmjcg0rxfnksf6cb47l1yg"
+   "commit": "7f4044918c4e0a9b71128f36f65f1d86842203f9",
+   "sha256": "1n2w97rskbdjgiic6wjsxdjfh536v05mpx0f14bbjasj9y0cjh1m"
   },
   "stable": {
    "version": [
@@ -65302,11 +65283,11 @@
   "repo": "mhayashi1120/Emacs-langtool",
   "unstable": {
    "version": [
-    20230207,
-    950
+    20230222,
+    326
    ],
-   "commit": "fc6c046af1c5e4e55331414387865f65afb1bd3c",
-   "sha256": "0vzs3hkhmvdrbii1hmg87brddpjfmqfqykf7a2hnwmdbkihiwwk9"
+   "commit": "416abc7d1c1cbb31a9bddad458366215bad0089b",
+   "sha256": "1fw1xb7dbdv2frcnvvkplx30y20g0khp3xgb2s4p5ws97qpwqbf3"
   },
   "stable": {
    "version": [
@@ -65344,15 +65325,14 @@
   "repo": "mhayashi1120/Emacs-langtool",
   "unstable": {
    "version": [
-    20230207,
-    319
+    20230222,
+    401
    ],
    "deps": [
-    "langtool",
     "popup"
    ],
-   "commit": "25b23a2dc592cdfe498740af87d975f7ef23a854",
-   "sha256": "0hbvkynasz54scd1avsskxav9nlb3z571wrmz2z10kyx3z6rnr9a"
+   "commit": "d86101eafe9a994eb0425e08e7c1795e9cb0cd42",
+   "sha256": "0wbjmkxlj79iffd7v64d6qpv97jc0jwfcy3849dglm8xygx9x7cg"
   },
   "stable": {
    "version": [
@@ -66721,11 +66701,11 @@
   "repo": "ligolang/ligo",
   "unstable": {
    "version": [
-    20230130,
-    541
+    20230302,
+    1616
    ],
-   "commit": "fa63e64ff3de4de78f74c2d270c0c0f000abec8f",
-   "sha256": "1gxpdr7ssdzmax4g7fcn15l3rr4m4zm2gv695iywa5x48k4syzn8"
+   "commit": "d1073474efc9e0a020a4bcdf5e0c12a217265a3a",
+   "sha256": "0ipk7l2dhfc6qv3nqdyhxasswyl11xg9cklka6s3hv4sly0c2lma"
   },
   "stable": {
    "version": [
@@ -67505,13 +67485,13 @@
   "repo": "Atreyagaurav/litex-mode",
   "unstable": {
    "version": [
-    20221108,
-    300
+    20221107,
+    147
    ],
    "deps": [
     "units-mode"
    ],
-   "commit": "72e20233db66cb37306bdc066c68e6d7086ab3c4",
+   "commit": "45004b3a865771799b739d17ebb7849190fffa63",
    "sha256": "017lqavwks3f0q71aw0mw45k79d0ydjfdn2l9i66bmvdms5bjih5"
   },
   "stable": {
@@ -67591,11 +67571,11 @@
   "repo": "donkirkby/live-py-plugin",
   "unstable": {
    "version": [
-    20221203,
-    38
+    20230227,
+    18
    ],
-   "commit": "c02c7a5002d817d6e9cd4d7a1551c0ee412a65f1",
-   "sha256": "0m5v46s4n4wq730pdzhmf26r4lxj23sg24l7yzf40dhsa7pfgh4p"
+   "commit": "b0721520a55b34a86144ebee5dd3f2d8287bf34c",
+   "sha256": "14x1kl6bigpbfvppr1w3jxd5y0h9msxl6rc0qhcqhklbddvwj3hb"
   },
   "stable": {
    "version": [
@@ -67931,10 +67911,11 @@
   "stable": {
    "version": [
     1,
-    6
+    6,
+    1
    ],
-   "commit": "a878589fbbd291d0aa27f56c582ab900a03ca063",
-   "sha256": "04jw2zfbzw8qblkmxg5c4dm31i5kk8d9r3l1bqa1bld8s7pdxnp4"
+   "commit": "5c31af49bfbb2f387fa505ba4aeb2004b249af2c",
+   "sha256": "05y2qvagcc4r3q594gvlabd37ljw51482wdhw8d49ls624fdcwyl"
   }
  },
  {
@@ -68722,26 +68703,26 @@
   "repo": "ROCKTAKEY/lsp-latex",
   "unstable": {
    "version": [
-    20230121,
-    1846
+    20230228,
+    1711
    ],
    "deps": [
     "lsp-mode"
    ],
-   "commit": "de080d83f5759ead46dd7a26bb73b7c3a940ef40",
-   "sha256": "18k93vwq95zyhfp8jj6ppsks95rcqs39p3lhwshgwq9k2i33v1zi"
+   "commit": "9200ad19c416b3945d62683dd606917d8a1b3fee",
+   "sha256": "1wclmi12y13hd85y76wbyh3qvny1w3cyxhg57ip73i2v8paxhn1f"
   },
   "stable": {
    "version": [
     3,
-    1,
+    2,
     0
    ],
    "deps": [
     "lsp-mode"
    ],
-   "commit": "de080d83f5759ead46dd7a26bb73b7c3a940ef40",
-   "sha256": "18k93vwq95zyhfp8jj6ppsks95rcqs39p3lhwshgwq9k2i33v1zi"
+   "commit": "9200ad19c416b3945d62683dd606917d8a1b3fee",
+   "sha256": "1wclmi12y13hd85y76wbyh3qvny1w3cyxhg57ip73i2v8paxhn1f"
   }
  },
  {
@@ -68828,8 +68809,8 @@
   "repo": "emacs-lsp/lsp-mode",
   "unstable": {
    "version": [
-    20230221,
-    1558
+    20230304,
+    1615
    ],
    "deps": [
     "dash",
@@ -68840,8 +68821,8 @@
     "markdown-mode",
     "spinner"
    ],
-   "commit": "e6293251a65554fa23f87d0e883d121b4f0aed4e",
-   "sha256": "1gkn3zw9h2kgpcmmpsadnh9aazgyyp9lmxkl6i7wd7gx5mg6fp49"
+   "commit": "eb9c9c914b50bfa281453ab1df09243b2eb0bf3b",
+   "sha256": "17m21i56wxg0mnqnbv4yjd8c841ibj1xy2bdd6v39xw3c8fhjfsv"
   },
   "stable": {
    "version": [
@@ -68988,16 +68969,16 @@
   "repo": "emacs-lsp/lsp-pyright",
   "unstable": {
    "version": [
-    20221201,
-    1501
+    20230225,
+    1118
    ],
    "deps": [
     "dash",
     "ht",
     "lsp-mode"
    ],
-   "commit": "4cd2adbb32287278d9d9da59a3212a53ecdf8036",
-   "sha256": "0ys76xd1bg9r0hkgq1h3aq6wxsjxqplxmk7cfwazzh9nwmgp9s22"
+   "commit": "54a2acddfdd7c3d31cb804a042305a3c6e60cf81",
+   "sha256": "1256q00zsh4q4p3qx5jwih1j7j7nfgmwvv9m0bn6j588wj97aiy2"
   },
   "stable": {
    "version": [
@@ -69581,14 +69562,14 @@
   "repo": "amake/macports.el",
   "unstable": {
    "version": [
-    20230215,
-    142
+    20230224,
+    49
    ],
    "deps": [
     "transient"
    ],
-   "commit": "e7b16e8b78db6d7fcc17eb05fa3a2a4ed439f2f2",
-   "sha256": "1kzxq9qcsn63lqx22d21zd4c8wm80d4nhqfsvh5m3p88as9ff29q"
+   "commit": "b56f47a2ba386a4ff68d249ba9675b1a22135a45",
+   "sha256": "1d3j6savqgp4fgbh0lvmyspar6ic090w2js5fdrpn71vk3hmxsf4"
   }
  },
  {
@@ -69775,8 +69756,8 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20230221,
-    648
+    20230302,
+    2135
    ],
    "deps": [
     "compat",
@@ -69786,8 +69767,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "97a95f70079b6613bf98d2306279d3e03fe51234",
-   "sha256": "1mm13lpq2ank0pnnf6q4qfpaw4k6fw3zjd1qgdi73l4lw8rrbvrx"
+   "commit": "b926ab0e051e497e8ed43754cfd2012d23dbfc4c",
+   "sha256": "1k1hdhj9nwv0ylwkwg3mvkgv5mhnyzscdck8qdfn18s7x2p5952x"
   },
   "stable": {
    "version": [
@@ -70297,15 +70278,15 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20230213,
-    2018
+    20230302,
+    2130
    ],
    "deps": [
     "compat",
     "dash"
    ],
-   "commit": "deb10e984e16201182b0569f7df7d30ec3b8afa9",
-   "sha256": "0qh8170mb2bm2zmncpzd7zz11s7bvbw9pzpwf52cbai3qk90b544"
+   "commit": "410e4583e01b7fac31a4748e78f4c613859d3c41",
+   "sha256": "0g188jxvc7v8fhjwfd17i000fv1qf5mgi5bm7dvl9pjlawx2qgcn"
   },
   "stable": {
    "version": [
@@ -70320,6 +70301,21 @@
    "sha256": "0cxyvp2aav27znc7mf6c83q5pddpdniaqkrxn1r8dbgr540qmnpn"
   }
  },
+ {
+  "ename": "magit-stats",
+  "commit": "89f49701d5760a927fd3ddfeac035f1d27c81fe8",
+  "sha256": "06k6jj2i2ll9kq12i3rh7097grz9vv4vkjwkjsajky0l6qild3s4",
+  "fetcher": "github",
+  "repo": "LionyxML/magit-stats",
+  "unstable": {
+   "version": [
+    20230223,
+    1819
+   ],
+   "commit": "41b18e5fc664dba93981a7931f476632c5b54a7d",
+   "sha256": "0ggl29cqxskmwjzj4aqahdd3a9228wxwryj1kaa613vvfc96cgyq"
+  }
+ },
  {
   "ename": "magit-stgit",
   "commit": "8528698b6e61e62b35a95d9c297d5b868a81a3db",
@@ -70422,8 +70418,8 @@
   "repo": "alphapapa/magit-todos",
   "unstable": {
    "version": [
-    20220822,
-    2224
+    20230222,
+    132
    ],
    "deps": [
     "async",
@@ -70435,8 +70431,8 @@
     "s",
     "transient"
    ],
-   "commit": "c5030cc27c7c1a48db52b0134bf2648a59a43176",
-   "sha256": "0j32zslcbiaq2a6ppyzdq4x59payya5hzd2kpw3mdj0p479byz19"
+   "commit": "c6f3fd03aa5b750636c2647253f21cc03329566c",
+   "sha256": "1nmym73i90fik9949cwzh615bm7h8vj9k6fbn6i4ms97f6wy715p"
   },
   "stable": {
    "version": [
@@ -70733,16 +70729,16 @@
   "repo": "Olivia5k/makefile-executor.el",
   "unstable": {
    "version": [
-    20220928,
-    936
+    20230224,
+    1329
    ],
    "deps": [
     "dash",
     "f",
     "s"
    ],
-   "commit": "170d14d834a0d163cd618d642d4580ff75b014be",
-   "sha256": "1g9mzic9k27fhpzcfpvlirgks2ip13z4xn8bfqabmp0xgq41ga5j"
+   "commit": "d1d98eaf522a767561f6c7cbd8d2526be58b3ec5",
+   "sha256": "0wm0i2m124dglwq0szp6pdh2r0dln0xpgscw2immi9cchcmgcy4f"
   }
  },
  {
@@ -71107,14 +71103,14 @@
   "repo": "minad/marginalia",
   "unstable": {
    "version": [
-    20230217,
-    2050
+    20230302,
+    252
    ],
    "deps": [
     "compat"
    ],
-   "commit": "ccf573e2145d9deb9d734432351eefc87fc1bc16",
-   "sha256": "0zi3q7dd9dgrhbz6ww270i43kkqs0ddk0vzs89mfvwa5pzw32d2q"
+   "commit": "6aa48ab592d209449800e1dc04c083007b5a6fcf",
+   "sha256": "02ycfa6j2hg11r3b92yfzyn2abydmahzgwnakbl48dca6k84xz3m"
   },
   "stable": {
    "version": [
@@ -71233,11 +71229,11 @@
   "repo": "jrblevin/markdown-mode",
   "unstable": {
    "version": [
-    20230212,
-    1208
+    20230227,
+    342
    ],
-   "commit": "c765b73b370f0fcaaa3cee28b2be69652e2d2c39",
-   "sha256": "1i9qw8pyf44zvdfc8nh5gjpiihhafvjjqwgc6z7r6jl2gn4bmyri"
+   "commit": "f4567202bbe76a211e454525e6d093a86a1cef14",
+   "sha256": "0zbfrpqb3aa1imn746gnnr76q6gphir056aqgbin9lbzzzipw979"
   },
   "stable": {
    "version": [
@@ -71563,16 +71559,16 @@
   "repo": "martianh/mastodon.el",
   "unstable": {
    "version": [
-    20230219,
-    2053
+    20230301,
+    2133
    ],
    "deps": [
     "persist",
     "request",
     "ts"
    ],
-   "commit": "4f9a7be4926dbf3f33a717fcbed12de78c22b331",
-   "sha256": "0grgilbfzn1fhmzriq5wynxm119dlav8d975inhr2gi49sg8bx1d"
+   "commit": "6eb7c27bef937ec76f3dba0ae19b57de4561bf8f",
+   "sha256": "0rh0a1bpba5zmkpa4rnyz7czdb8ggj3gwzyxqld9jb00ahwlrdfp"
   },
   "stable": {
    "version": [
@@ -72252,11 +72248,11 @@
   "repo": "meow-edit/meow",
   "unstable": {
    "version": [
-    20230213,
-    200
+    20230226,
+    101
    ],
-   "commit": "1e69067c1647ea634c87c021c5acf4a81152f4b2",
-   "sha256": "125g3ya4n7whj88ja80gl8pfg3zwnkbmizkxyvs1hfwla1xr559p"
+   "commit": "8754857b800e0bf22c85bebad07488e85146e81d",
+   "sha256": "1pcg06m17nh202w0lry3mhjhy9g6m9xa87rb9fhk8dkavrff1p0m"
   },
   "stable": {
    "version": [
@@ -72285,13 +72281,12 @@
   "stable": {
    "version": [
     4,
-    7,
-    1,
+    8,
     -4,
     500
    ],
-   "commit": "f3643eab67b5d2a89c3310282b1b605eadeb1908",
-   "sha256": "05a87i2dkzv800nwb6y7b2j45avg8gs3gzb5a98wrj1i5zjqwh01"
+   "commit": "1fbb47f7559fd4145cee3661cb70e2fae711df53",
+   "sha256": "1qyzynvaz010zxmg7sq5dxlxclrr2fkirny2izan8i2j1s2vrzwr"
   }
  },
  {
@@ -72315,8 +72310,7 @@
   "stable": {
    "version": [
     4,
-    7,
-    1,
+    8,
     -4,
     500
    ],
@@ -72324,8 +72318,8 @@
     "auto-complete",
     "merlin"
    ],
-   "commit": "f3643eab67b5d2a89c3310282b1b605eadeb1908",
-   "sha256": "05a87i2dkzv800nwb6y7b2j45avg8gs3gzb5a98wrj1i5zjqwh01"
+   "commit": "1fbb47f7559fd4145cee3661cb70e2fae711df53",
+   "sha256": "1qyzynvaz010zxmg7sq5dxlxclrr2fkirny2izan8i2j1s2vrzwr"
   }
  },
  {
@@ -72349,8 +72343,7 @@
   "stable": {
    "version": [
     4,
-    7,
-    1,
+    8,
     -4,
     500
    ],
@@ -72358,8 +72351,8 @@
     "company",
     "merlin"
    ],
-   "commit": "f3643eab67b5d2a89c3310282b1b605eadeb1908",
-   "sha256": "05a87i2dkzv800nwb6y7b2j45avg8gs3gzb5a98wrj1i5zjqwh01"
+   "commit": "1fbb47f7559fd4145cee3661cb70e2fae711df53",
+   "sha256": "1qyzynvaz010zxmg7sq5dxlxclrr2fkirny2izan8i2j1s2vrzwr"
   }
  },
  {
@@ -72412,8 +72405,7 @@
   "stable": {
    "version": [
     4,
-    7,
-    1,
+    8,
     -4,
     500
    ],
@@ -72421,8 +72413,8 @@
     "iedit",
     "merlin"
    ],
-   "commit": "f3643eab67b5d2a89c3310282b1b605eadeb1908",
-   "sha256": "05a87i2dkzv800nwb6y7b2j45avg8gs3gzb5a98wrj1i5zjqwh01"
+   "commit": "1fbb47f7559fd4145cee3661cb70e2fae711df53",
+   "sha256": "1qyzynvaz010zxmg7sq5dxlxclrr2fkirny2izan8i2j1s2vrzwr"
   }
  },
  {
@@ -73213,14 +73205,14 @@
   "repo": "tarsius/minions",
   "unstable": {
    "version": [
-    20230212,
-    2213
+    20230228,
+    1944
    ],
    "deps": [
     "compat"
    ],
-   "commit": "c5e8b65620558409a79766e86e3e8263cef765df",
-   "sha256": "1prs6zr924smh1kiq1rljz0vim4rl2ngi5rj7lrq60k0hq1vyddl"
+   "commit": "199b6022f82dc54e7cd58ca302810e16dc506b53",
+   "sha256": "1j3jc2yryi8b32b8y9gp5qjpxd2qx0rs8s0kmfkq5xm8gf9cxrl2"
   },
   "stable": {
    "version": [
@@ -73928,20 +73920,20 @@
   "repo": "protesilaos/modus-themes",
   "unstable": {
    "version": [
-    20230220,
-    1859
+    20230228,
+    2011
    ],
-   "commit": "f4282839d880a88062acaafbd8acea2708d3932b",
-   "sha256": "0nn5mkm2pn59l1bchxaz59zsl9xhvjxmqc5vizrgl77y9mjkws96"
+   "commit": "d8e92a50f003908c72a2f588beb1856041dc9cda",
+   "sha256": "0p01ji9rnxc82pcvn80w6xs47khqyxqia4s9wm6ap8003pj2nzq6"
   },
   "stable": {
    "version": [
     4,
-    0,
-    2
+    1,
+    0
    ],
-   "commit": "ca4d92aa0dd2046a06821281b12201bcaa95bb1d",
-   "sha256": "05wl0310va5irc2f72d2mxq19xafxswmgc0a048mah0aam8lsv2f"
+   "commit": "829d06d9d3f6753dfcba3d811237cc138c5ffeb1",
+   "sha256": "1rfnn7c6qv3qmzpksdzy7623qijbldnmr7hl9ka2kwnhdarsigkk"
   }
  },
  {
@@ -74096,11 +74088,11 @@
   "repo": "ananthakumaran/monky",
   "unstable": {
    "version": [
-    20210417,
-    12
+    20230222,
+    2153
    ],
-   "commit": "72c7cd21b7b995c476e938fd0b92a494aa25c3a7",
-   "sha256": "03khwadd3x3s9wrggdfjj8cff0nr64fj6hzc9yqbn2baxfkgrn8l"
+   "commit": "7046eee5fc9ac625924382cb4a82b0d8efcd9ff0",
+   "sha256": "01k3qfhh0ly9x88azsh0skxsxsjv0b80s1ydg6m59cxis2jc7gxc"
   },
   "stable": {
    "version": [
@@ -74302,11 +74294,11 @@
   "repo": "takaxp/moom",
   "unstable": {
    "version": [
-    20220911,
-    2344
+    20230224,
+    1234
    ],
-   "commit": "9029cd76ba037ca31cc7b91453ff5f8510747cb6",
-   "sha256": "0p2xwsv77ygcqblc80xcdd92f37vag8zsldw4vvd9c7hr5n5m4s2"
+   "commit": "864bee4e121771a055fab2b9f3e53cb3b8a8e02a",
+   "sha256": "0j1v4l3kj522jcpc5xz2k1mjadgwa8jvjbk10yjpx6w5rwlh2ypz"
   },
   "stable": {
    "version": [
@@ -76064,11 +76056,11 @@
   "repo": "kenranunderscore/emacs-naga-theme",
   "unstable": {
    "version": [
-    20230215,
-    623
+    20230304,
+    551
    ],
-   "commit": "508bf3505e9bf60163b68056b89c084df97b48aa",
-   "sha256": "0x1n41c8bvi1ynsa9ka8wz7plk0a04c18ynyswcff3shrzayyr7d"
+   "commit": "3b5a6eb800a78df66a8e1c08c2465110ec36c10c",
+   "sha256": "0hzqzr1fdys4v0lad24ns9gj58ha69j2qlj5ir2l1gsa3c961dgc"
   }
  },
  {
@@ -76666,20 +76658,20 @@
   "repo": "babashka/neil",
   "unstable": {
    "version": [
-    20230217,
-    957
+    20230302,
+    1337
    ],
-   "commit": "abea182499897eda40088d24b647e66099ef94ed",
-   "sha256": "19gqiynl59n2ni748f3wz212q22hnsx7xvq122hhwha0srdq8nyr"
+   "commit": "350c7ce94060bb0a6e57b32d35c37d9b17d88970",
+   "sha256": "0fs209m3bn3jm6zwwhfx10w5f0xssddc1mpzwjdzk1q41f5wryjp"
   },
   "stable": {
    "version": [
     0,
     1,
-    56
+    57
    ],
-   "commit": "abea182499897eda40088d24b647e66099ef94ed",
-   "sha256": "19gqiynl59n2ni748f3wz212q22hnsx7xvq122hhwha0srdq8nyr"
+   "commit": "350c7ce94060bb0a6e57b32d35c37d9b17d88970",
+   "sha256": "0fs209m3bn3jm6zwwhfx10w5f0xssddc1mpzwjdzk1q41f5wryjp"
   }
  },
  {
@@ -77515,16 +77507,16 @@
   "repo": "dickmao/nnhackernews",
   "unstable": {
    "version": [
-    20220604,
-    2100
+    20230222,
+    1441
    ],
    "deps": [
     "anaphora",
     "dash",
     "request"
    ],
-   "commit": "ec99d579b9fa26fdb5f5e00dfd77e968ed8386f0",
-   "sha256": "0bnalbgf3bdvwnvmdjy1vq439n6vkfzmp9a5rgn0kdr32ar75kfw"
+   "commit": "bf0ff5d4a079004f937e7440ba282c156f24dced",
+   "sha256": "129kp12rbggq3hy6w14264svf4a2lf3l5j9mnlf47f35w9zvwxd6"
   }
  },
  {
@@ -77585,6 +77577,24 @@
    "sha256": "1zi73i1mhdfxrpp0vhnpzcalcqmkjv7ygx5kvam8r0j7265bn7nw"
   }
  },
+ {
+  "ename": "no-clown-fiesta-theme",
+  "commit": "3004633d97d78a997b4e904b36dc13f87df1503f",
+  "sha256": "0cvg8ldnn90sqdkrk64im42kbr6f3z3zk9skbda9v530l456m38l",
+  "fetcher": "github",
+  "repo": "ranmaru22/no-clown-fiesta-theme.el",
+  "unstable": {
+   "version": [
+    20230220,
+    1019
+   ],
+   "deps": [
+    "autothemer"
+   ],
+   "commit": "e143cdfa7cecac6383328eca88586105f308bca9",
+   "sha256": "1j986mbr49rlfxx3dsq5fjipif1gpkwjhx6f7sm9zppnf51r875h"
+  }
+ },
  {
   "ename": "no-emoji",
   "commit": "af6b04c1f95468254f2cf361964df9fd25d23586",
@@ -77653,16 +77663,16 @@
   "repo": "thomp/noaa",
   "unstable": {
    "version": [
-    20220812,
-    1535
+    20230228,
+    2331
    ],
    "deps": [
     "kv",
     "request",
     "s"
    ],
-   "commit": "c691e770da0f1ed5b83c656087dfbc2ff231bef7",
-   "sha256": "01whmrfikxmxz2dmg1hy7myp68cvnblvb9blvk872k30y8yv074n"
+   "commit": "4a4f2169a840902799348e589c6f0211073c9d96",
+   "sha256": "1x3s25ai1g93gql5hdwbdq9lkhx4dyg4skz0xzfas12xv398pqb9"
   }
  },
  {
@@ -78836,11 +78846,11 @@
   "repo": "nickanderson/ob-cfengine3",
   "unstable": {
    "version": [
-    20191011,
-    1721
+    20230226,
+    1954
    ],
-   "commit": "195ba4694a0ec18d3fb89342e8e0988b382a5b1a",
-   "sha256": "0a18fv141s35vh1mza2d6q5japrfjg5g6l7gp6qq4k4im3gmaf86"
+   "commit": "52aa32fdfa412860837e795d17d50dac237e56e4",
+   "sha256": "1gskkxm3ah8x5flhwzf6x4i7v75fzls20g20bg6r8xranyp7av8v"
   }
  },
  {
@@ -79668,14 +79678,14 @@
   "repo": "alf/ob-restclient.el",
   "unstable": {
    "version": [
-    20220819,
-    2228
+    20230301,
+    1951
    ],
    "deps": [
     "restclient"
    ],
-   "commit": "1b021ce1c67c97fa1aa4d2c0816edb7add129e48",
-   "sha256": "1bcjj01q5n9w2cch6brbz8pzwnwsmdlgaa4sf5s97b9frmqb2ffg"
+   "commit": "ded3b7eb7b0592328a7a08ecce6f25278cba4a1d",
+   "sha256": "0992xs7mkljgql7g4jrbvnm1dqkbzajfaj7jfrrxfrcd4b7i5ny6"
   }
  },
  {
@@ -80196,20 +80206,20 @@
   "repo": "ocaml-ppx/ocamlformat",
   "unstable": {
    "version": [
-    20220718,
-    1147
+    20230224,
+    907
    ],
-   "commit": "86938aa4435b251af1a3b081f7fbed90f982cf62",
-   "sha256": "0y1j5mwwrliy6a78cmpi6j8gw425shghqg9ylyl3qw5fx4b088pp"
+   "commit": "c94ead524c8294a8496b9efde7a6817a9a79f26b",
+   "sha256": "1h8pr68wql5qia3wqgfczz0m5m4ql44c39bbnhlnld039fsva42y"
   },
   "stable": {
    "version": [
     0,
-    24,
-    1
+    25,
+    0
    ],
-   "commit": "86938aa4435b251af1a3b081f7fbed90f982cf62",
-   "sha256": "0y1j5mwwrliy6a78cmpi6j8gw425shghqg9ylyl3qw5fx4b088pp"
+   "commit": "c94ead524c8294a8496b9efde7a6817a9a79f26b",
+   "sha256": "1h8pr68wql5qia3wqgfczz0m5m4ql44c39bbnhlnld039fsva42y"
   }
  },
  {
@@ -80393,14 +80403,14 @@
   "repo": "oer/oer-reveal",
   "unstable": {
    "version": [
-    20221229,
-    727
+    20230225,
+    556
    ],
    "deps": [
     "org-re-reveal"
    ],
-   "commit": "a2dde292e464bfb9b4d8ab470bb9a6a37b5cb6b9",
-   "sha256": "0nr63m4wka7q48hll0fhq8ijw7dw6g7m80r81xn62yfd7j7mfwk4"
+   "commit": "e124770d9d728155f53432f3adb47f5d2fbd17c7",
+   "sha256": "08q2z2d06kcg1z9mycwgwjqrfn6a8a90rzg7iqb77qlvpayf24n4"
   },
   "stable": {
    "version": [
@@ -81895,11 +81905,11 @@
   "repo": "inickey/org-clock-reminder",
   "unstable": {
    "version": [
-    20230217,
-    728
+    20230222,
+    1956
    ],
-   "commit": "fd3d2ca9d5ca1a804c0e70193f89f650c69a8dc1",
-   "sha256": "119ad38hnj4i1wbsp9hkl5sa3s8z17aqly2y5ml37dbfid05w0ps"
+   "commit": "d3bf97113fd519aa08198e2283ba9c236a6df168",
+   "sha256": "026isn6qa4ra69ivm1b12k63dbcz4dcbz34ks6c6fby95rcbmhis"
   }
  },
  {
@@ -81972,14 +81982,14 @@
   "url": "https://repo.or.cz/org-contacts.git",
   "unstable": {
    "version": [
-    20221221,
-    431
+    20230227,
+    1417
    ],
    "deps": [
     "org"
    ],
-   "commit": "bb4032eb12c20d34555a4e670f28696cf31a7b54",
-   "sha256": "149s34d4j68f8crp66xmscd22svwkar1a6zifznxlyhvszg0zl27"
+   "commit": "ae45b9413e24abdc431d12858dced54e0dee6e39",
+   "sha256": "0dgw33db262pbm58l8z04bkh3jk21ddzziiblkbxzm736g6ckivq"
   }
  },
  {
@@ -82905,15 +82915,16 @@
   "repo": "beacoder/org-ivy-search",
   "unstable": {
    "version": [
-    20230220,
-    812
+    20230222,
+    514
    ],
    "deps": [
+    "beacon",
     "ivy",
     "org"
    ],
-   "commit": "e7170ff613734f24edace3309d69e23ef73f4b0f",
-   "sha256": "0sp6qpzj69n1hir9widxdbhz3781ld5hg1h98s23v1lqqxa6ddk9"
+   "commit": "7f2afd8c196e3723ae6ac4dd229367ece9acd3bf",
+   "sha256": "1k3l2zhwmnbxbslxrp07zsvg5xrzawiklskw90bpfvwakrbnsh88"
   }
  },
  {
@@ -82924,16 +82935,16 @@
   "repo": "ahungry/org-jira",
   "unstable": {
    "version": [
-    20220725,
-    1808
+    20230228,
+    1619
    ],
    "deps": [
     "cl-lib",
     "dash",
     "request"
    ],
-   "commit": "9510f2010750c5c74b6c1be7e06939afd64aa39b",
-   "sha256": "1s91l4ibjvvc7rfvd8gldxqrcgjq00q83fdww217ck2ps5yrzyjl"
+   "commit": "13457755932565306f42074c69076759a428568a",
+   "sha256": "0syrrk7xf44hxdxa6iff31vzkvbp4lqlrmxj2rinf2rr4fp47h6q"
   },
   "stable": {
    "version": [
@@ -82958,14 +82969,14 @@
   "repo": "bastibe/org-journal",
   "unstable": {
    "version": [
-    20230109,
-    1217
+    20230224,
+    1529
    ],
    "deps": [
     "org"
    ],
-   "commit": "c84f1a771933d662695c20b73832a6415b7d3603",
-   "sha256": "0djypcb09iwx42mrnwq3nr381qmz0ssavwmsvzmq4rfpdj3gh5ly"
+   "commit": "64a1fbc504269f407b9270cc2c4c5e34a85508c0",
+   "sha256": "1lysha39rc11skgvv74axdxsw9p16988kyg7l4l9syn7dw8zffa4"
   },
   "stable": {
    "version": [
@@ -83111,14 +83122,14 @@
   "url": "https://repo.or.cz/org-link-beautify.git",
   "unstable": {
    "version": [
-    20230221,
-    1311
+    20230304,
+    1214
    ],
    "deps": [
     "all-the-icons"
    ],
-   "commit": "370535e4259888f686cb6cedcabb79c5b389e6bb",
-   "sha256": "113q1axrhl1y5lq5pf799nlh0i7vinrikphb90fwmx35y0gkpgj7"
+   "commit": "8e0e45bf5bb06996895e99a223ee038fa9da5bf9",
+   "sha256": "0biiky3c50cbnwfyy76vwjlhdk2s6nmjwbzsy4mg21pbqq43xbxa"
   }
  },
  {
@@ -83207,11 +83218,11 @@
   "repo": "aimebertrand/org-mac-link",
   "unstable": {
    "version": [
-    20220616,
-    2340
+    20230222,
+    2228
    ],
-   "commit": "0b18c1d070b9601cc65c40e902169e367e4348c9",
-   "sha256": "0ijlmfq6dbdmk3jpl87g4knk4l76yxf63nmk3n2nll3v3swbk22g"
+   "commit": "16734797b56b5bd1f49929b59f7cd8fcdcd268e0",
+   "sha256": "0cs6j6gkqkspf9g7ci37vm63bvsdl9914w4lx2y6b8mn4phd2wn2"
   },
   "stable": {
    "version": [
@@ -84155,28 +84166,28 @@
   "repo": "oer/org-re-reveal",
   "unstable": {
    "version": [
-    20230220,
-    848
+    20230228,
+    1655
    ],
    "deps": [
     "htmlize",
     "org"
    ],
-   "commit": "611d6bd1f66eedf5ee2590426990efd4ca990076",
-   "sha256": "1l8qjzijgbjzy4skhy9n0z05bczqlyh9lxwsd98f83mv956ghbkd"
+   "commit": "bf4e23e2ce9109d35957c9f42fafe9c9edb6bf4a",
+   "sha256": "0v9403zjxays4c66xq3zq2285h77pn2ha7afx70xffjyynmvnz6i"
   },
   "stable": {
    "version": [
     3,
-    17,
-    0
+    18,
+    2
    ],
    "deps": [
     "htmlize",
     "org"
    ],
-   "commit": "91cdd82c47b86990b5eb41fe34446a042194cc83",
-   "sha256": "1bp3kz2awy2mizs59qsa2yl7wfa0197fklnramzifz6z2zv5kbrx"
+   "commit": "bf4e23e2ce9109d35957c9f42fafe9c9edb6bf4a",
+   "sha256": "0v9403zjxays4c66xq3zq2285h77pn2ha7afx70xffjyynmvnz6i"
   }
  },
  {
@@ -84334,8 +84345,8 @@
   "repo": "jkitchin/org-ref",
   "unstable": {
    "version": [
-    20230131,
-    1743
+    20230301,
+    1259
    ],
    "deps": [
     "avy",
@@ -84350,8 +84361,8 @@
     "parsebib",
     "s"
    ],
-   "commit": "4c691f7b4cafbd9bf8c9608fe9d590f7c4894d67",
-   "sha256": "01yym610ffmf38vp3m3h9vc00y9gfx46pn83js6zwksq2rf6n96l"
+   "commit": "348cb860e5cfc2b32870e826218df16cf90e7d75",
+   "sha256": "02fmnhxag40182xcnpsiwf1r32fm13fs4j79xijgyvkdrljwrcsq"
   },
   "stable": {
    "version": [
@@ -84498,8 +84509,8 @@
   "repo": "org-roam/org-roam",
   "unstable": {
    "version": [
-    20221231,
-    2122
+    20230223,
+    645
    ],
    "deps": [
     "dash",
@@ -84508,8 +84519,8 @@
     "magit-section",
     "org"
    ],
-   "commit": "74422df546a515bc984c2f3d3a681c09d6f43916",
-   "sha256": "0vhl69y6yk2zzfixjdwr8vxl2k921h0syshk5123r1nm9jp3i1s9"
+   "commit": "e73807efe135c5797d7a94c0f205a7fbd4b2e781",
+   "sha256": "1d75paijz6dv1qqpj68j412wbcrpxqxdlqhpp3wg4d1gx414cniy"
   },
   "stable": {
    "version": [
@@ -85153,15 +85164,15 @@
   "url": "https://repo.or.cz/org-tag-beautify.git",
   "unstable": {
    "version": [
-    20221211,
-    941
+    20230228,
+    1622
    ],
    "deps": [
     "all-the-icons",
     "org-pretty-tags"
    ],
-   "commit": "5eb75d86c143c1801c71b54fe0da832affc3adc3",
-   "sha256": "17hq54v6f1b4cbjf9dsxq7f72ls5bal8lmhfjd27kkbhj2h5ky1w"
+   "commit": "1902d475b47b342d250c934ad26e2b35d6aafb4d",
+   "sha256": "0i4cr0yqry2m3grk11nqlpa9jaz8vwfa17qia5hpvnsxi9q5jzdi"
   }
  },
  {
@@ -85435,11 +85446,11 @@
   "repo": "takaxp/org-tree-slide",
   "unstable": {
    "version": [
-    20221016,
-    1623
+    20230304,
+    726
    ],
-   "commit": "d6529bc2df727d09014e0e56abf4f15a8e8fc20f",
-   "sha256": "1br32mpwarmrn158y2pkkmfl2ssv8q8spzknkg2avr16fil0j1pz"
+   "commit": "badeab8bed56b41979ce65894e8c267db3ae9663",
+   "sha256": "0z8pgx5l16h14hal7401vq8ng64m5vzi7b533pamxcnsv1czkhxa"
   },
   "stable": {
    "version": [
@@ -89028,11 +89039,11 @@
   "repo": "joostkremers/parsebib",
   "unstable": {
    "version": [
-    20221007,
-    1402
+    20230228,
+    1530
    ],
-   "commit": "1efca921cbb49380396df9d81308b32e55fc8b63",
-   "sha256": "054s29rbqjrsn50d8ckvg0b9581bpq5bp1yb4905p8p2sbhjgmsp"
+   "commit": "ace9df707108b17759c004c7387655277122d4c1",
+   "sha256": "02h5sbg2bqkmksj1ap4z7301hnsp5ga6951jrnwy89ds0xvrbg6l"
   },
   "stable": {
    "version": [
@@ -90040,20 +90051,20 @@
   "repo": "Fanael/persistent-scratch",
   "unstable": {
    "version": [
-    20230113,
-    318
+    20230225,
+    1439
    ],
-   "commit": "f9c1361ad69073af8133174f9e37b594df9be361",
-   "sha256": "1bgz6hdxwwi96pgxlxabzq6v7a63xznzd7ifmcdx9571vlbg48cc"
+   "commit": "5ff41262f158d3eb966826314516f23e0cb86c04",
+   "sha256": "187cyl005csmmmh292km1v3ffl8x49h5qyn87i4adz9l5sqnpdgj"
   },
   "stable": {
    "version": [
     0,
     3,
-    8
+    9
    ],
-   "commit": "f9c1361ad69073af8133174f9e37b594df9be361",
-   "sha256": "1bgz6hdxwwi96pgxlxabzq6v7a63xznzd7ifmcdx9571vlbg48cc"
+   "commit": "5ff41262f158d3eb966826314516f23e0cb86c04",
+   "sha256": "187cyl005csmmmh292km1v3ffl8x49h5qyn87i4adz9l5sqnpdgj"
   }
  },
  {
@@ -90337,14 +90348,14 @@
   "repo": "wyuenho/emacs-pet",
   "unstable": {
    "version": [
-    20220917,
-    2111
+    20230301,
+    111
    ],
    "deps": [
     "f"
    ],
-   "commit": "7620c18223f126c384dbf42b0b167a6066a81dd1",
-   "sha256": "0azkf569fm8z8igd7wwgmf8w6wl3gd7r24j5nsbji16k8jfvq03c"
+   "commit": "9d2d747b18c3f1d330bf9f09c9f64af9446c1268",
+   "sha256": "18srb4m56jrbz059b0yl4ryl319pn0qwwl8kmqm010kzsg5xbjiz"
   },
   "stable": {
    "version": [
@@ -91597,14 +91608,14 @@
   "repo": "mtekman/planemo-mode.el",
   "unstable": {
    "version": [
-    20201216,
-    1122
+    20230227,
+    1139
    ],
    "deps": [
     "dash"
    ],
-   "commit": "9a981f79a2727f87689ae5a07368c41d35902a67",
-   "sha256": "1hx1mdbb25hggg4kwga97m3wysm0yj11hnnycmbwa85c9rn96jzv"
+   "commit": "537ebe40688ca8f3786aa1e9842265e6f34584d2",
+   "sha256": "0q9k8djb4f8c2q1649cxmjml2w8zzdgwnj5n7vi01n03qp85mhzd"
   }
  },
  {
@@ -92190,15 +92201,15 @@
   "repo": "cybniv/poetry.el",
   "unstable": {
    "version": [
-    20220915,
-    801
+    20230304,
+    1540
    ],
    "deps": [
     "pyvenv",
     "transient"
    ],
-   "commit": "3da3990d3cea17f84c90257cc206540d4ea1b6c6",
-   "sha256": "0gz31v1c4v8yzl5wmzgh115083g17n9wndhgvw3wkx9xharkzhgr"
+   "commit": "5ca52b221e57bb9dce7c89f62e7b01da1346a273",
+   "sha256": "1622lb747ihk24saiz9kl7k55iwa1cp4bifgg2shchhcdn7mj8vg"
   },
   "stable": {
    "version": [
@@ -92294,16 +92305,16 @@
   "repo": "polymode/poly-R",
   "unstable": {
    "version": [
-    20210930,
-    1921
+    20230303,
+    1140
    ],
    "deps": [
     "poly-markdown",
     "poly-noweb",
     "polymode"
    ],
-   "commit": "e4a39caaf48e1c2e5afab3865644267b10610537",
-   "sha256": "19s99k0madr5yp9v523yj1990fmark09vixn31lzfmghi8nmdmck"
+   "commit": "f2e85391efe2d5a9516687422b4784d185af5241",
+   "sha256": "0i6wjmqanzngk3jh9lmm2i54hy0m9zg420ky2f8jqgqjykfpx6fs"
   },
   "stable": {
    "version": [
@@ -92846,11 +92857,11 @@
   "repo": "karthink/popper",
   "unstable": {
    "version": [
-    20230120,
-    751
+    20230302,
+    2055
    ],
-   "commit": "da70c8296a3b3b69626b11f2d202a38075f00c7b",
-   "sha256": "02lls6fh0fyxq3hwnwb5kih26q29fgl9g4isq1qk6j7bvv53gb04"
+   "commit": "76b1a1f1bce412296d564056c76dd174bcf8ec64",
+   "sha256": "1x842h2yps3l0llbd8akilgr3drsh9hal603l4is270c631b6c2c"
   },
   "stable": {
    "version": [
@@ -93111,20 +93122,20 @@
   "repo": "tumashu/posframe",
   "unstable": {
    "version": [
-    20230212,
-    808
+    20230222,
+    53
    ],
-   "commit": "06b939cfb06168782fc378043ff35bd7fec203b8",
-   "sha256": "0c04005k0g0np96prff461nqkmac4l0d4sda42v2jnjh25ylhy81"
+   "commit": "dace2dcf105e9685b4085836645b3392dc7e2211",
+   "sha256": "1hr0hcxkqsdzl8gnn8iap67p675rlxp76dbr3yygq97475klyrk1"
   },
   "stable": {
    "version": [
     1,
-    3,
-    3
+    4,
+    0
    ],
-   "commit": "06b939cfb06168782fc378043ff35bd7fec203b8",
-   "sha256": "0c04005k0g0np96prff461nqkmac4l0d4sda42v2jnjh25ylhy81"
+   "commit": "dace2dcf105e9685b4085836645b3392dc7e2211",
+   "sha256": "1hr0hcxkqsdzl8gnn8iap67p675rlxp76dbr3yygq97475klyrk1"
   }
  },
  {
@@ -93293,15 +93304,15 @@
   "repo": "SavchenkoValeriy/emacs-powerthesaurus",
   "unstable": {
    "version": [
-    20220414,
-    1453
+    20230304,
+    1454
    ],
    "deps": [
     "request",
     "s"
    ],
-   "commit": "88bc5229cba1604c8f74db0a1456d99259d538cc",
-   "sha256": "19fvibfv3skvs77k3bsd0q5cg3shn9wrdjfyrcybgc9sjfcngv7n"
+   "commit": "0765581ee2b2b16f4f762193335630064c229477",
+   "sha256": "0sj0khimvzmiiwfj5dy19adwypcinjg8y0rqm9dbq7ii55cbiv26"
   }
  },
  {
@@ -94237,11 +94248,11 @@
   "repo": "bbatsov/projectile",
   "unstable": {
    "version": [
-    20230219,
-    647
+    20230228,
+    706
    ],
-   "commit": "fd257811c46f89f53143dd0ccbc134fc9459d6bb",
-   "sha256": "0rawixwdya1cva40r0ppq8c22ifdlprgyz6nw1a99w3bgny284zn"
+   "commit": "5143d32abd92ed111dc0cb69bf21946de7c6eadc",
+   "sha256": "0f8fr177s8khrd01bw6b6rqyi2g3x6a1gvsryz23xms6w0d636hl"
   },
   "stable": {
    "version": [
@@ -94823,11 +94834,11 @@
   "url": "https://repo.or.cz/proxy-mode.git",
   "unstable": {
    "version": [
-    20220210,
-    1410
+    20230303,
+    706
    ],
-   "commit": "620e48c6afaf760d0ee9f5bdf583fd91cd9d0ec6",
-   "sha256": "0xlla1ymqgpb15bycxl4xijlgcwir01krcvsyhxl4anmrpj2c0hm"
+   "commit": "eca6f0b8a17fcf9eb961ed0426f57a5b7ca4e1f6",
+   "sha256": "0mmlkci81m116gvak6z7pi8yskbl62209y3h7h3lfjb30jx77zww"
   }
  },
  {
@@ -95604,16 +95615,16 @@
   "repo": "andcarnivorous/pyconf",
   "unstable": {
    "version": [
-    20230127,
-    2046
+    20230225,
+    1741
    ],
    "deps": [
     "pyenv-mode",
     "pyvenv",
     "transient"
    ],
-   "commit": "f78e7f269210c7d7e06001752d87c8fbfd8b9084",
-   "sha256": "019c1hcdfr9cnpcag2qyg2lkf1scg1m6aw0nllwn31cwa8mvyyga"
+   "commit": "25adcbdc007011f2b6f4b5b0a6748298ab229fc2",
+   "sha256": "18sg6cgfs43mwcz7b845v3nj48q2qm7z8wgj4l6rrykz5716ihn1"
   }
  },
  {
@@ -96095,11 +96106,11 @@
   "repo": "thisch/python-cell.el",
   "unstable": {
    "version": [
-    20220105,
-    2315
+    20230224,
+    1925
    ],
-   "commit": "9a111dcee0cbb5922662bfecb37b6983b740950a",
-   "sha256": "17izy7sd7v2144yhshv0nymqx6bkrc1grb60imz5ipqhm6b6yf92"
+   "commit": "cb8e6381b1fab16bcf475d115bb22fef503bea32",
+   "sha256": "11drjn5a9k25wsw3z870yvy911772v1giq7j2j0d72483kimlq0d"
   }
  },
  {
@@ -98628,11 +98639,11 @@
   "repo": "alvarogonzalezsotillo/region-occurrences-highlighter",
   "unstable": {
    "version": [
-    20200815,
-    1555
+    20230221,
+    1803
    ],
-   "commit": "51e4c51e6078ebf0681e65f7dea4f328f0c91cfe",
-   "sha256": "04x0vi92bd7zz026zhk40bxh82559wzrv144rnh0yq92l6dscfm9"
+   "commit": "9c2a3193ccf32f8fa48578a6b8826b2959dac120",
+   "sha256": "0qj9vnl5zqw288aw84nrwy21fqzi40b2yiv0g4km8y5pq7w13rw2"
   }
  },
  {
@@ -98741,11 +98752,11 @@
   "repo": "DamienCassou/related-files",
   "unstable": {
    "version": [
-    20221125,
-    1824
+    20230225,
+    1900
    ],
-   "commit": "0c2e38d0bb0db45a50a082d3e8362c07fc60a1f2",
-   "sha256": "0n87x3ilnn7kc607pa5zffrkpbnkv4xa9hlzyx8ga8xj756zk558"
+   "commit": "5f0888e6427c49b9ca62e5e21f135db0966a2194",
+   "sha256": "0jz5gf9alp8qbywi1y509w9h7fjp1bwjsgkvwfym72hmx34v7lbw"
   },
   "stable": {
    "version": [
@@ -99511,11 +99522,11 @@
   "repo": "galdor/rfc-mode",
   "unstable": {
    "version": [
-    20221123,
-    1643
+    20230302,
+    1422
    ],
-   "commit": "53ec006aa6aa4fae9c6c64004692aa3d01b38275",
-   "sha256": "0qfl774796wpplzsv8ns31472615sb6hh6r7z2mvqhm3i0a5d35z"
+   "commit": "01b37d63e498eab3ac6ad2588777438cfd4d7f60",
+   "sha256": "1k6zlj419zcvm84df50icy112p43ahw3g4lzr4a9k0jnnfkvyr6z"
   },
   "stable": {
    "version": [
@@ -99535,15 +99546,15 @@
   "repo": "dajva/rg.el",
   "unstable": {
    "version": [
-    20230201,
-    1819
+    20230223,
+    1846
    ],
    "deps": [
     "transient",
     "wgrep"
    ],
-   "commit": "e7afc1573922dd6ec8e8ccd178e054ff8c99e5bf",
-   "sha256": "0cng9kra880gma19jl9c8wwrsz94qcha7ymjrw279zq3244750j1"
+   "commit": "f09de8b43ebc88e3ddce686dc717dfb79159ee90",
+   "sha256": "045jswyndsviagmqk0ffybhg53207g07f4p2zrzvfxh9d1ix3kr2"
   },
   "stable": {
    "version": [
@@ -100182,11 +100193,11 @@
   "repo": "DerBeutlin/ros.el",
   "unstable": {
    "version": [
-    20221212,
-    1047
+    20230226,
+    826
    ],
-   "commit": "b437e46bee8f64eec1b8e61f86476977dab6cdb4",
-   "sha256": "0vbadwr5gmr7px40mhphm4v11ix302bj9f4m8mw7h5mwm8y84skb"
+   "commit": "a0d33da83424deeea484565a13c6930bda9b176a",
+   "sha256": "0y7zx4m3h3zm0slmmmsmrwrsv57hwc1nwfd1jn8cjl7hrrkj3z03"
   }
  },
  {
@@ -102839,14 +102850,14 @@
   "repo": "FelipeLema/session-async.el",
   "unstable": {
    "version": [
-    20220302,
-    2008
+    20230223,
+    313
    ],
    "deps": [
     "jsonrpc"
    ],
-   "commit": "427238bdfde880106dd39cf5845b559975e52f4f",
-   "sha256": "0zrcfycfgy87bpfm3jcfzp72ky5marbd5w4xf4rqvnw9spml6sya"
+   "commit": "e06835ea181b3a15099280527c9a4590d2fa61d1",
+   "sha256": "10yh94bvvnq2aszg64xvbkn8zbr4bmhj3x7q44i71qqpblb5jwj5"
   }
  },
  {
@@ -103397,20 +103408,20 @@
   "repo": "redguardtoo/shenshou",
   "unstable": {
    "version": [
-    20230116,
-    805
+    20230226,
+    320
    ],
-   "commit": "763f28b2d132ed94bb57ca08ef12ff1454b7f7d3",
-   "sha256": "083csvlx87jj96zkg5nni0rzw831xyaghl9vy76iggk9jyixd60z"
+   "commit": "0a00b9f5a86a54324f88c7d27b603f136ee2fb0b",
+   "sha256": "0yr6pw3yglav07xg6l0dx1xc0dggcgv1xyfpds7y865iizvmc4i9"
   },
   "stable": {
    "version": [
     0,
     1,
-    1
+    2
    ],
-   "commit": "763f28b2d132ed94bb57ca08ef12ff1454b7f7d3",
-   "sha256": "083csvlx87jj96zkg5nni0rzw831xyaghl9vy76iggk9jyixd60z"
+   "commit": "0a00b9f5a86a54324f88c7d27b603f136ee2fb0b",
+   "sha256": "0yr6pw3yglav07xg6l0dx1xc0dggcgv1xyfpds7y865iizvmc4i9"
   }
  },
  {
@@ -104533,14 +104544,14 @@
   "repo": "laishulu/emacs-smart-input-source",
   "unstable": {
    "version": [
-    20220721,
-    1600
+    20230302,
+    1219
    ],
    "deps": [
     "terminal-focus-reporting"
    ],
-   "commit": "d7a415b00bb1ddcf940d82afdd01e8b793d5466b",
-   "sha256": "1vj1yr6likmsapr6nrkbr3sf2bk9w16jxa8hra0328b3q8afh21f"
+   "commit": "24360d83e25fc040792a7888ec4a032b8949e09c",
+   "sha256": "1g7s2qvfpxagsqylw0n0gymsc508jwfnm838fp4xpa1s2cap1pj8"
   }
  },
  {
@@ -104875,15 +104886,15 @@
   "repo": "slime/slime",
   "unstable": {
    "version": [
-    20230215,
-    2125
+    20230222,
+    1526
    ],
    "deps": [
     "cl-lib",
     "macrostep"
    ],
-   "commit": "5e8fc7cad5ae7dc19b434c559ebaee3185d80b98",
-   "sha256": "1jllc6zk1vmh7g2zq9y1a5kihclawjf9zkizqz8kzs4hsyp6racs"
+   "commit": "e193bc5f3431a2f71f1d7a0e3f28e6dc4dd5de2d",
+   "sha256": "1ykbi3rzmh454j22gchl3z0as9ffbs0jgk9i2ry9jbgilrs8ydcl"
   },
   "stable": {
    "version": [
@@ -105114,11 +105125,11 @@
   "repo": "joaotavora/sly",
   "unstable": {
    "version": [
-    20230216,
-    1140
+    20230224,
+    911
    ],
-   "commit": "fa70fc8ab1bc1f1c21661d672834e41b1d0abd39",
-   "sha256": "1bfigrb4nnx4sv50jsx15jsyh2yfbb72g5nhjbhcpmv8apkq4818"
+   "commit": "f34c22289a2b3ab10e607f9f8822d62bb5c98cf5",
+   "sha256": "1i64iid9drc4iqmmgvgsfzm28v8128rbq29ccj2a0rn0465jk3wc"
   }
  },
  {
@@ -105614,15 +105625,15 @@
   "repo": "Fuco1/smartparens",
   "unstable": {
    "version": [
-    20230219,
-    1728
+    20230225,
+    1026
    ],
    "deps": [
     "cl-lib",
     "dash"
    ],
-   "commit": "f0c863268d296e38d4b5374f4c165cf9a823cd8c",
-   "sha256": "0f65wwjz4nxk2v49qmqck14xlyv1hfqnzjsf8ny1dv82l0v1by4s"
+   "commit": "1d5cd5e8d46e182b935f8cd3cf29c8c4410aab0a",
+   "sha256": "16hfqyq7rb214v8cwixnx0jjcyhi98arzzzz2l6sg9bmqv9d1nig"
   },
   "stable": {
    "version": [
@@ -106646,20 +106657,20 @@
   "repo": "mssola/soria",
   "unstable": {
    "version": [
-    20230102,
-    1459
+    20230227,
+    1454
    ],
-   "commit": "7669770034f773bd96a71bb5e0cde93a8f0495e9",
-   "sha256": "05n2fjvs94s8023xmnbcrdbpqa25mh5j8l7naw4xhlggzynjfvan"
+   "commit": "c5275d02fcc9f6af2cfebd69bcf69f8cdccbe3ab",
+   "sha256": "0zrz1n8b9hd6srwk1bjmb43y3cm9rvrkllv5030q43q0azjrhr81"
   },
   "stable": {
    "version": [
     0,
     4,
-    1
+    2
    ],
-   "commit": "0b30ee125571a715d069846b4dafc5de8923cedd",
-   "sha256": "1vqhnajljx104yw11q6r1ywdxhdwsz5cf314wmq718zc58w68xrg"
+   "commit": "c5275d02fcc9f6af2cfebd69bcf69f8cdccbe3ab",
+   "sha256": "0zrz1n8b9hd6srwk1bjmb43y3cm9rvrkllv5030q43q0azjrhr81"
   }
  },
  {
@@ -106939,8 +106950,8 @@
   "repo": "TheBB/spaceline",
   "unstable": {
    "version": [
-    20211120,
-    1636
+    20230221,
+    2314
    ],
    "deps": [
     "cl-lib",
@@ -106948,8 +106959,8 @@
     "powerline",
     "s"
    ],
-   "commit": "9a81afa52738544ad5e8b71308a37422ca7e25ba",
-   "sha256": "0m4542wba9zi18qv8lzhgz8f9dbf01l3dca7vv7i0wmnjsg9bsj9"
+   "commit": "e0f848cc116d9046a04a09f5728fabf892863b7e",
+   "sha256": "0pbx1s4g6hwwbf0wg8lb58h2iidrr9fpzvybjvd2yb5p9mz4l1nl"
   },
   "stable": {
    "version": [
@@ -107137,11 +107148,11 @@
   "repo": "condy0919/spdx.el",
   "unstable": {
    "version": [
-    20230220,
-    118
+    20230224,
+    116
    ],
-   "commit": "7ae6710a95a02c90b0f13486e8f20be3a746bee2",
-   "sha256": "159hxs3pa9pmjbhm9i3c2271zllvajw68g8sdcggx6lf3mp5w402"
+   "commit": "66afaeda787edbb509b24fd3999763493822d3f5",
+   "sha256": "17h6qqglxrj11m9ck2r1cija916bsrpdlyy2iwg7xarmk9dxwpc8"
   }
  },
  {
@@ -107765,11 +107776,11 @@
   "repo": "pekingduck/emacs-sqlite3-api",
   "unstable": {
    "version": [
-    20221110,
-    1050
+    20230228,
+    2310
    ],
-   "commit": "108521be0242bedf232775a28728588da9699336",
-   "sha256": "0xcybd9470lvlw3nwlnpz0s8nx1h2r1qfwcd1sqk65p8p3gi60q9"
+   "commit": "50b814063bef617028e4ace4e2315e5d29ed62b9",
+   "sha256": "0xb01xvb74bflb7mklza17rkh22c7sn8hlqzzf866qqim9mlz1kj"
   },
   "stable": {
    "version": [
@@ -107804,6 +107815,21 @@
    "sha256": "14s66xrabj269z7f94iynsla96bka7zac011psrbcfyy4m8mlamz"
   }
  },
+ {
+  "ename": "squirrel-mode",
+  "commit": "f4179f87b96fa1aaad9320c53d0e844d68e68a20",
+  "sha256": "07pgwadlzlz1bljcjl0fk5airakiha290p9057559qjmyf3qc2ki",
+  "fetcher": "github",
+  "repo": "thechampagne/squirrel-mode",
+  "unstable": {
+   "version": [
+    20221227,
+    232
+   ],
+   "commit": "1af79dfe70c4c8e6f0f144bfd2eb65c077aca785",
+   "sha256": "0pmk410i5ik8rbkn7zk4i1iq0ax7hkvdv0y7ikyi3m159rjbfnaa"
+  }
+ },
  {
   "ename": "sr-speedbar",
   "commit": "ae489be43b1aee93614e40f492ebdf0b98a3fbc1",
@@ -107873,11 +107899,11 @@
   "repo": "srfi-explorations/emacs-srfi",
   "unstable": {
    "version": [
-    20230205,
-    2247
+    20230228,
+    2212
    ],
-   "commit": "7e92ae3b4c4a7f3386bf1d7d620e5cd29e6e3b37",
-   "sha256": "0apccq1hj4sydkd7sa5iziavpi6swzaj6w7gckp5n8pjzibnqlx8"
+   "commit": "5599488e07c538d893e296da1f55fa24ac9f194a",
+   "sha256": "0yd4p45m5wrsxysgcsmwyzg0jpjq8nc5arilpj4l6s90sra5c6lm"
   },
   "stable": {
    "version": [
@@ -108150,11 +108176,11 @@
   "repo": "SFTtech/starlit-emacs",
   "unstable": {
    "version": [
-    20230209,
-    21
+    20230221,
+    1620
    ],
-   "commit": "f910112a76f0ec62f7150a3a2d4f1337a1809ff7",
-   "sha256": "1zcdbg69aicwsr53h6sbsms7cwq3l6zdhlb0fm8jy6r1rn9clwv8"
+   "commit": "5ef623020e6a2d43ac82a2a9b71c434d4e8a0585",
+   "sha256": "0v10v89h0vhhvlkpvc3j3yfmmsmjggwq08lyyxm4r05zk1pk2wr0"
   }
  },
  {
@@ -108309,20 +108335,20 @@
   "repo": "stacked-git/stgit",
   "unstable": {
    "version": [
-    20221212,
-    1619
+    20230224,
+    2315
    ],
-   "commit": "35a9822ba130613b7ae88d241df48556aaff01b3",
-   "sha256": "0h82dq2r0bxsv5il15nb9j2v3pikc5g7aaiwvrlkkfjc7ld563a9"
+   "commit": "327d1dbed318a21b96d8234b6ee11e58efe442cc",
+   "sha256": "1zzvj1wwd4dvcd1ydyanxrhf35bs9zjsc2pg2yf5jyhkigxim3sv"
   },
   "stable": {
    "version": [
     2,
-    1,
+    2,
     0
    ],
-   "commit": "35a9822ba130613b7ae88d241df48556aaff01b3",
-   "sha256": "0h82dq2r0bxsv5il15nb9j2v3pikc5g7aaiwvrlkkfjc7ld563a9"
+   "commit": "327d1dbed318a21b96d8234b6ee11e58efe442cc",
+   "sha256": "1zzvj1wwd4dvcd1ydyanxrhf35bs9zjsc2pg2yf5jyhkigxim3sv"
   }
  },
  {
@@ -108378,11 +108404,11 @@
   "repo": "motform/stimmung-themes",
   "unstable": {
    "version": [
-    20230209,
-    1359
+    20230227,
+    852
    ],
-   "commit": "518b7ad3b6b8234d5a34dca1301f218f786e0a1c",
-   "sha256": "0066ddnw8ijxbh3snqkkysalf84qj0r5rk4d5zpvzbsals6dhcr3"
+   "commit": "85bee715164c186114d986332b7d694a0c9c068c",
+   "sha256": "0yq6gy0k0bk1zna2scbrikg81jsyqqnirgjbmjnmf15zfbdzmqvx"
   }
  },
  {
@@ -109990,14 +110016,14 @@
   "repo": "emacs-berlin/syntactic-close",
   "unstable": {
    "version": [
-    20230221,
-    937
+    20230225,
+    1508
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "830fc4d4fb5d31a018d32319c6e0d2dc29e3de34",
-   "sha256": "01i3vc0a7jngfwa16yp4knlyiwnak3srxp4lxjnw5fdq2hvgwhz1"
+   "commit": "290d18e12b4c485292c4e3feb3e2e4848706aa57",
+   "sha256": "0pw9wbhbk51r5ja93bhv78rgfv3bza7rfjwrh6xdr0n7yd0fbpr4"
   }
  },
  {
@@ -110587,11 +110613,11 @@
   "repo": "11111000000/tao-theme-emacs",
   "unstable": {
    "version": [
-    20230111,
-    1606
+    20230225,
+    1245
    ],
-   "commit": "5525e49357d066c0dca4ccc12ca69804e46577f2",
-   "sha256": "0vcvhksiwc2gpz90gl5911nmds4rqgdhk1v3gbpj7cbhi1imrfx5"
+   "commit": "4b58447097c2e0a3e5c364b1308b56b37cc3ab7f",
+   "sha256": "14nbx12jvkxq6zxhrp3gyc0v9jyn5zn0dnnyp57kzah5i73sgssz"
   },
   "stable": {
    "version": [
@@ -110802,15 +110828,15 @@
   "repo": "zevlg/telega.el",
   "unstable": {
    "version": [
-    20230212,
-    1547
+    20230304,
+    1158
    ],
    "deps": [
     "rainbow-identifiers",
     "visual-fill-column"
    ],
-   "commit": "37e7eb805bc247ecc644308f1f2a4ed9a6d30624",
-   "sha256": "0bc0v7ix59cq269raxl6pdq12qd4rnq7012mix55rmy6llb17jb4"
+   "commit": "2af8f15c6b7ef1a338a11e479d375a97b647fb45",
+   "sha256": "009x87dywz5l5n4hqribx5mvzfpqmzshkpff6c6jjzh234fyh093"
   },
   "stable": {
    "version": [
@@ -110952,14 +110978,14 @@
   "repo": "Crandel/tempel-collection",
   "unstable": {
    "version": [
-    20230103,
-    2244
+    20230303,
+    942
    ],
    "deps": [
     "tempel"
    ],
-   "commit": "7ef22ea7aaf699632a1d02d47a9a505ae8bc52c3",
-   "sha256": "0gvvxkgmj84ivnav0v98m6nhas6mbkhxqqj1ba5gj334h7gxyl4n"
+   "commit": "4d0ae7b9355b45aa24dfa5e072ff50baf63f752a",
+   "sha256": "0ba182nbnyc7hx4vwddxrb6n9wf6acqjzc29sw8aa8wsq4m568hy"
   }
  },
  {
@@ -111469,26 +111495,28 @@
   "repo": "emacsorphanage/terraform-mode",
   "unstable": {
    "version": [
-    20230130,
-    2153
+    20230301,
+    1502
    ],
    "deps": [
     "dash",
     "hcl-mode"
    ],
-   "commit": "39d2fd5bfc86c6bf1c7bc38e6f0016d714f2d79d",
-   "sha256": "1ancpn3v176lzxd95xshbsna307y55idirbqjsfhpivhvcq6y9g7"
+   "commit": "7b1e482530c76dcf856ec4a20aee6586eb2e8ccf",
+   "sha256": "0npmj39b74h1lmqbvnnwcy3jqnaifgawi9p4sb242fcngiy2ppxf"
   },
   "stable": {
    "version": [
+    1,
     0,
-    6
+    0
    ],
    "deps": [
+    "dash",
     "hcl-mode"
    ],
-   "commit": "6286aa42132a7fcad49271d63be33deeeb8d4efc",
-   "sha256": "05hn8kskx9lcgn7bzgam99c629zlryir2pickwrqndacjrqpdykx"
+   "commit": "7b1e482530c76dcf856ec4a20aee6586eb2e8ccf",
+   "sha256": "0npmj39b74h1lmqbvnnwcy3jqnaifgawi9p4sb242fcngiy2ppxf"
   }
  },
  {
@@ -112005,21 +112033,21 @@
   "repo": "facebook/fbthrift",
   "unstable": {
    "version": [
-    20230220,
-    336
+    20230222,
+    2028
    ],
-   "commit": "1d01d76ff25b7d5c5d36a08f111834082277f8e7",
-   "sha256": "0f1cq9psqqnrxca1sh97dg4kjcqdpdjib9kwx80gg4mr5wjpcw9j"
+   "commit": "cbc3de581fdf36ba474b0c135b9e785e504f1c1e",
+   "sha256": "189rqa9vbl7469gga6rybk75rarzbmz00m3w2i6piq3ggw350pbh"
   },
   "stable": {
    "version": [
     2023,
     2,
-    20,
+    27,
     0
    ],
-   "commit": "1d01d76ff25b7d5c5d36a08f111834082277f8e7",
-   "sha256": "0f1cq9psqqnrxca1sh97dg4kjcqdpdjib9kwx80gg4mr5wjpcw9j"
+   "commit": "cbc3de581fdf36ba474b0c135b9e785e504f1c1e",
+   "sha256": "189rqa9vbl7469gga6rybk75rarzbmz00m3w2i6piq3ggw350pbh"
   }
  },
  {
@@ -112563,11 +112591,11 @@
   "repo": "kuanyui/tldr.el",
   "unstable": {
    "version": [
-    20221109,
-    1501
+    20230301,
+    136
    ],
-   "commit": "2b5d53571bd30b75d4f5a642aa129055803a6bfb",
-   "sha256": "0i58abjzxi6qkfclwhphp7ljdc4sx80cj7izcq76glkpkif6sysn"
+   "commit": "1b09d2032491d3904bd7ee9bf5ba7c7503db6593",
+   "sha256": "0qdv5yhvs4mnb4lszglhli80pv1436mknbap9qrm9riixfg6zlvv"
   }
  },
  {
@@ -112593,11 +112621,11 @@
   "repo": "vifon/tmsu.el",
   "unstable": {
    "version": [
-    20230207,
-    1438
+    20230304,
+    59
    ],
-   "commit": "26fb81d2667c88bef4f571c87bd9842d1be21234",
-   "sha256": "0lkvsqgp5cwi39n37b32dfjrdsk21j6r3q5lx4px84w2sqhm5gg1"
+   "commit": "3baca29f5d8a60abac52cdd1ce2966c5cdebfbd8",
+   "sha256": "1xvklkl8rg1arx5zdxcwpw9ahskhkhj2j78m0wk8z7rmj97l7i5a"
   }
  },
  {
@@ -112779,11 +112807,11 @@
   "repo": "topikettunen/tok-theme",
   "unstable": {
    "version": [
-    20230220,
-    1320
+    20230303,
+    1924
    ],
-   "commit": "4dd1efcab11576c0989c52f67c89759a43e07f0b",
-   "sha256": "0s4bamim86y42ahg529hj2sf7654lab1p0fb06srn1gqj8zapndj"
+   "commit": "5ceaecbaf359745d7bc6d407535895b7e84217c1",
+   "sha256": "1dxmy8wps01kwp5w72m66kvmgp618wvq77mk9ndh0xsv486a50yx"
   }
  },
  {
@@ -113293,14 +113321,14 @@
   "repo": "magit/transient",
   "unstable": {
    "version": [
-    20230220,
-    1425
+    20230304,
+    1149
    ],
    "deps": [
     "compat"
    ],
-   "commit": "0204a2432862aa187745995f1c378e6d875b35cb",
-   "sha256": "06qbc8ad3s4z5vihbpvyl8xdlppxkhvprnhxq0kxsasy7psfqdns"
+   "commit": "75a5076def1e6f5265eb2346a951ba9d97502fc9",
+   "sha256": "1j5kkg3nj1zqq1g4rchxafm0k5c5cqayay5wh07insi8mrw60nal"
   },
   "stable": {
    "version": [
@@ -114159,20 +114187,20 @@
   "repo": "emacs-elsa/trinary-logic",
   "unstable": {
    "version": [
-    20230213,
-    1217
+    20230301,
+    2044
    ],
-   "commit": "4268556d89831889a722302241c0de680de3731b",
-   "sha256": "17a9asi08vi6baagmhlm8qmsh8sbb52gphyg9jdydn1hji0qlk40"
+   "commit": "d4869d260f22d13a9a71327a6d40edc6980d022e",
+   "sha256": "17982dsjrm1xcw1fmq64shp4qlydj6v4c4yna24l45q90fhxd6mm"
   },
   "stable": {
    "version": [
     1,
-    0,
-    0
+    2,
+    1
    ],
-   "commit": "dc10294af106ff3b110c372841eef0a8ec4c29c7",
-   "sha256": "0a1437hkcx2ba3jvvrn7f0x0gca36wagnhbq4ll2mlkmvdkac6is"
+   "commit": "d4869d260f22d13a9a71327a6d40edc6980d022e",
+   "sha256": "17982dsjrm1xcw1fmq64shp4qlydj6v4c4yna24l45q90fhxd6mm"
   }
  },
  {
@@ -115254,11 +115282,11 @@
   "repo": "purcell/unfill",
   "unstable": {
    "version": [
-    20210106,
-    222
+    20230227,
+    1349
    ],
-   "commit": "8375d87ec184fbe964189e2f9b7263cdb1396694",
-   "sha256": "0pg64nza2mp4xyr69pjq51jsq1aaym0g38g4jzaxr0hh3w0ris1n"
+   "commit": "075052ce0b4451d7d3ede013ce5a77e6a7a92360",
+   "sha256": "06wa1f3j0l2bqsqm05zfix6sl74mw3kx7vgd1d23yddz37vkcvr8"
   },
   "stable": {
    "version": [
@@ -116920,11 +116948,11 @@
   "repo": "federicotdn/verb",
   "unstable": {
    "version": [
-    20221113,
-    2327
+    20230301,
+    2117
    ],
-   "commit": "b8ff1a0bbf84920fe26c56b9658bd289f43ad100",
-   "sha256": "0vmrmjfkky17sj8qrvibbnv621dnfksm21wn2h7kn40qi5h5kxb4"
+   "commit": "0fa5259eb7e9404a5d665fb3fdf3f2c19d043189",
+   "sha256": "030yxnlyky89v8n4j48dh1q1zcqdmlx2xm0lm2fq93y9hpr8s7b6"
   },
   "stable": {
    "version": [
@@ -117682,11 +117710,11 @@
   "repo": "k-talo/volatile-highlights.el",
   "unstable": {
    "version": [
-    20230220,
-    1415
+    20230301,
+    1402
    ],
-   "commit": "513c8b73cd3bc06cb9936a100468c227f649851c",
-   "sha256": "0a2r492plzxcl5sl2n75xqywk6yjkgj07xzbkcabvibj33bf1mz7"
+   "commit": "fcf6e2778454ce514c189a7d1fe70e03ad81c325",
+   "sha256": "13ag9p2k7snzrc8qllr7hb3mlfqfhwzprlwhykk110nglba1hjrd"
   },
   "stable": {
    "version": [
@@ -120276,14 +120304,14 @@
   "repo": "martianh/wordreference.el",
   "unstable": {
    "version": [
-    20230214,
-    1735
+    20230304,
+    1307
    ],
    "deps": [
     "s"
    ],
-   "commit": "8ccda3422fc30fba23602327cc8e7de9f53bfa1d",
-   "sha256": "12lhaqhri3yh2l010a2kajzys5jvvad1yg0rcwiyn6hlr6wsg60a"
+   "commit": "ea741be7ff0979552f7dfb591596075add0293b7",
+   "sha256": "0yxpj8r6cb4si298cj4i0kmnw0dl3za6w65bfs43h4jza49isrn9"
   }
  },
  {
@@ -121866,14 +121894,14 @@
   "repo": "AndreaCrotti/yasnippet-snippets",
   "unstable": {
    "version": [
-    20230220,
-    1659
+    20230227,
+    1504
    ],
    "deps": [
     "yasnippet"
    ],
-   "commit": "9580874944cce78b3bb2296ae10de1443b0a57e8",
-   "sha256": "0ig8ywpw1ql49fp1nlxrgaiadd6zxf2npxnpiv09vj6vij0pank4"
+   "commit": "ffdabd7990013718f6b765bfd5e3f1899430d2cc",
+   "sha256": "1jp90khhkzhyk52lkpxrvz0319d0hkgl69hb3a4n47yiayikjzf0"
   },
   "stable": {
    "version": [
@@ -122165,11 +122193,11 @@
   "repo": "ryuslash/yoshi-theme",
   "unstable": {
    "version": [
-    20221024,
-    20
+    20230225,
+    740
    ],
-   "commit": "59cf53110ed73344c7f96da8136b88b039b69602",
-   "sha256": "0sgyq59hpib2q0yrih4l33pdcvg6hk17cwfv27khhayf4hf92cnn"
+   "commit": "ba9427329ac49fa2e060da2c16507feed62ad890",
+   "sha256": "0f57qz8fxn4bncmd8ak9n0s8h4b0kba7nfmkb475djlhn2n2xxl9"
   },
   "stable": {
    "version": [
