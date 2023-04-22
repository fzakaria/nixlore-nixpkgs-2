From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] melpa-packages: updated 2023-04-21 (from overlay)
Date: Sat, 22 Apr 2023 01:37:39 +0000
Message-ID: <227531.patch.e119d908396a@nixpkgs.nixlore.dev>
In-Reply-To: <227531@nixpkgs.nixlore.dev>
References: <227531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227531/commits/e119d908396a2e00d71ec89d93ca6e20bffc5d50
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/recipes-archive-melpa.json | 3017 +++++++++--------
 1 file changed, 1568 insertions(+), 1449 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index b96aeb086127..48849984ca62 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -302,14 +302,14 @@
  },
  {
   "ename": "abs-mode",
-  "commit": "aabccc4061e7764069796e12ee9688b67651cf70",
-  "sha256": "148y99iaxcnjaacw017chwq0sq05ywgy5jx1lhp9ly7innrl9i1k",
+  "commit": "96e62d39a15aa739712f178da2889a2cc96bfaf7",
+  "sha256": "0q8alfwpd9pn0kml4r5czynms1md0mhpapvxwg9jhqqkjrjvpdbr",
   "fetcher": "github",
   "repo": "abstools/abs-mode",
   "unstable": {
    "version": [
-    20230330,
-    1616
+    20230419,
+    1429
    ],
    "deps": [
     "erlang",
@@ -317,21 +317,22 @@
     "maude-mode",
     "yasnippet"
    ],
-   "commit": "42f37e1628ee00b8603a6d20f8d1dddcec0d1ba3",
-   "sha256": "151j65zamkbczlw9aa6w255s2aanzxacd2rgzwnxdraxdcchwkd7"
+   "commit": "ce3bab5a6b2ec22810a20a6bd8aa2c014a5938a1",
+   "sha256": "1rihlgl3w4rc0riqm03p279ysyq2yp7dg2v1zi2gmhb5w2vac2a0"
   },
   "stable": {
    "version": [
     1,
-    5
+    6
    ],
    "deps": [
     "erlang",
     "flymake",
-    "maude-mode"
+    "maude-mode",
+    "yasnippet"
    ],
-   "commit": "a9a512992f681669dc59fe9ca86f12b9688b5454",
-   "sha256": "0v6d7cxnj4mil7c7y4m1csiznl6rmzxg9snwhhv6wdqfw112kn8j"
+   "commit": "e6edb867b5cc68b5c9c112a51f51f7c1d22554dc",
+   "sha256": "1h355815bk4bs7wmmjkchb3c5v2fd5sfw7cqcxf4dgll3jpnphkv"
   }
  },
  {
@@ -1841,11 +1842,11 @@
   "repo": "bbatsov/adoc-mode",
   "unstable": {
    "version": [
-    20230315,
-    1147
+    20230413,
+    800
    ],
-   "commit": "9e7af55e7eb8c1b19ac46139ce0f79110d1452d4",
-   "sha256": "1a02sqg4h09nhy3g2hjh06qh2l9bm1dyg95dgk5hf1hn7wjiiy44"
+   "commit": "a7691c8b9a738fd724007a2a283ed2c20684a7e5",
+   "sha256": "0zhdxhpak23pq2r0dcf27a22kclhl4pn4abm5c6y8pi78g5ncjh3"
   },
   "stable": {
    "version": [
@@ -1912,14 +1913,14 @@
   "repo": "minad/affe",
   "unstable": {
    "version": [
-    20230314,
-    1552
+    20230411,
+    441
    ],
    "deps": [
     "consult"
    ],
-   "commit": "4f9763413beab8d8866e6f0d9c02599f3ba0c852",
-   "sha256": "0h81d476iw6697fkyn1sj3w0vphbdgb8m5548zjlxjc7fa8rhmg3"
+   "commit": "ae3169ac4bbd64520d165b4ce4806b7a34b972dc",
+   "sha256": "12h3ydjg294iqb255za703inix182qbjhf8vrky02fpry66ba000"
   },
   "stable": {
    "version": [
@@ -2332,11 +2333,11 @@
   "repo": "jgkamat/alda-mode",
   "unstable": {
    "version": [
-    20210705,
-    654
+    20230406,
+    1927
    ],
-   "commit": "ae08444d16bd1859a06c8ed6a3e7ae2e9ad397ed",
-   "sha256": "1x4apig2hrvvy6pjciklmz5afpq5l4rmfjahc2wvyzs79abh0icx"
+   "commit": "580f6e94c93aead91406d00a42ccf9040a898cb8",
+   "sha256": "1zqlq63kdzq8swiwdzpn7419bz0h7a2d2fnx32w2ack7z0yqkxri"
   },
   "stable": {
    "version": [
@@ -2617,14 +2618,14 @@
   "repo": "seagle0128/all-the-icons-ibuffer",
   "unstable": {
    "version": [
-    20220424,
-    1027
+    20230412,
+    1516
    ],
    "deps": [
     "all-the-icons"
    ],
-   "commit": "0c7221366ceddbf122073ecd07dd86e1baf032ff",
-   "sha256": "1zb8ginhgjdyf571laysqqhnh1cf7n4h06diqkjdz5gmdq3yyzv6"
+   "commit": "12cf4c0852dd299974508451b99fdb0660629cb6",
+   "sha256": "0p3sx50n47b74px2y6271xgqwbp42sack2nvxj2219ivv6wyrw1v"
   },
   "stable": {
    "version": [
@@ -2679,15 +2680,15 @@
   "repo": "seagle0128/all-the-icons-ivy-rich",
   "unstable": {
    "version": [
-    20230314,
-    1559
+    20230420,
+    1234
    ],
    "deps": [
     "all-the-icons",
     "ivy-rich"
    ],
-   "commit": "1bae2c95e5bf865af55d219d50baf4ee9ce5e7c6",
-   "sha256": "0xf6ra63ja2mz2aaf9qpn3fxbvk1s8k258amk1imc6y0ps6nhc2x"
+   "commit": "c098cc85123a401b0ab8f2afd3a25853e61d7d28",
+   "sha256": "0vplr6zxx7xqjh7641fmnnmdhs2rll8l375a9kw0dn87gyhyjdh2"
   },
   "stable": {
    "version": [
@@ -2884,15 +2885,16 @@
   "url": "https://repo.or.cz/amread-mode.git",
   "unstable": {
    "version": [
-    20230401,
-    320
+    20230409,
+    1018
    ],
    "deps": [
     "cl-lib",
+    "hydra",
     "pyim"
    ],
-   "commit": "36e1c893e9e4fb7bad13e7cbcd07b11a649fbc0d",
-   "sha256": "0k248vw9pk8fngy3jfrr43xhsxvbhzwiplx6sk85pgzpyvwsxvji"
+   "commit": "b8622ae7b05f27d6f84c4e5d724bc79163ba9ce3",
+   "sha256": "1xjm3bqv517v95lcjjncw2yb6vamjc4la6xdw6afc6dwyq0cy19l"
   }
  },
  {
@@ -2918,14 +2920,14 @@
   "repo": "DarwinAwardWinner/amx",
   "unstable": {
    "version": [
-    20210305,
-    118
+    20230413,
+    1210
    ],
    "deps": [
     "s"
    ],
-   "commit": "37f9c7ae55eb0331b27200fb745206fc58ceffc0",
-   "sha256": "0h1cxqqf0hixh25j679r57bq9dv0b20icf268wbnsim5xp88ngf8"
+   "commit": "1c2428d21e9d2ee8bee944b572a39ca8c91ca13b",
+   "sha256": "11fkcn8w8z8ck5zdhw0y682p9b45rz1p1xd32xyi13q6r5g9c3ia"
   },
   "stable": {
    "version": [
@@ -3689,11 +3691,11 @@
   "repo": "radian-software/apheleia",
   "unstable": {
    "version": [
-    20230329,
-    2135
+    20230420,
+    1333
    ],
-   "commit": "23c8b7d1ca3d855b38b8fe8bee760fa1234b6143",
-   "sha256": "0675pqlq674143l77qysw6ks0y1y6nh54fzr2ycfbfbm0shm4z29"
+   "commit": "49890c3762cd9591f572b6d48c53b03f3caf1725",
+   "sha256": "12slpv91qxwss60rka25vpxivvpca83a294c2dq0mgxy6av0a3b8"
   },
   "stable": {
    "version": [
@@ -3849,11 +3851,11 @@
   "repo": "waymondo/apropospriate-theme",
   "unstable": {
    "version": [
-    20230310,
-    2249
+    20230410,
+    2107
    ],
-   "commit": "99e492804de96a0bb98fa058c4c86908132b4cf7",
-   "sha256": "1fmg5b5jdan4mfmli452rf385icl603mpsrs76zd3rml45bil2r8"
+   "commit": "1ac38ed16dc7a8d8a9d1617aeaecb8e988750348",
+   "sha256": "0zxr1lm5f74w0ga7rwb61j82zd247xm3w0m55icmqnha0174i6vp"
   },
   "stable": {
    "version": [
@@ -5673,26 +5675,26 @@
   "repo": "jasonm23/autothemer",
   "unstable": {
    "version": [
-    20220905,
-    1550
+    20230414,
+    1419
    ],
    "deps": [
     "dash"
    ],
-   "commit": "87a21019ed4f41a487a8af34467e0ebff19f365e",
-   "sha256": "0jxlfwcfqdjr3da2xzjnigmckarhjbn6b1i1x4pdzb5djjcz00qc"
+   "commit": "8f72afc6dba5ad7cc3a201a084fd20571f945d2e",
+   "sha256": "15f7i39937riswpwjpc1ryg2v0rqj944pwf7rp2ry56rbx4vgl97"
   },
   "stable": {
    "version": [
     0,
     2,
-    14
+    17
    ],
    "deps": [
     "dash"
    ],
-   "commit": "87a21019ed4f41a487a8af34467e0ebff19f365e",
-   "sha256": "0jxlfwcfqdjr3da2xzjnigmckarhjbn6b1i1x4pdzb5djjcz00qc"
+   "commit": "d4bd4427f541b7a0803a9ef849cc935c0f86df17",
+   "sha256": "13lj0igrsdycsr8ldv2hilj2x79c888g4lx2ixqn7w29lw6cb44g"
   }
  },
  {
@@ -6466,14 +6468,14 @@
   "stable": {
    "version": [
     1,
-    0,
-    4
+    1,
+    0
    ],
    "deps": [
     "seq"
    ],
-   "commit": "5773a2639471db7ce0ecea7bb2b6f797c7fcad9a",
-   "sha256": "1pkaw96y9j6zmyzizhzccix4sdx98q4fjwrvfl68ss82x1swi6k5"
+   "commit": "2971591510f08ab1645ed8a238b6ad086750f994",
+   "sha256": "0x7jar59xj7n678x13k2v2z5rnyi9hrpy4vzh23g1pnfsi1v4knf"
   }
  },
  {
@@ -6568,11 +6570,11 @@
   "repo": "bazelbuild/emacs-bazel-mode",
   "unstable": {
    "version": [
-    20221105,
-    2049
+    20230417,
+    1342
    ],
-   "commit": "68d58547dd1df92adc91715f97c3dcd125b00810",
-   "sha256": "1khb0mrhfajr5dv93867mlr7k0csc8f4w12wp5f2rfdxfr9fgi61"
+   "commit": "4f084ed7988a6d178e0659e16ae0ce60ba3c7ea7",
+   "sha256": "14fzxvqz61qmpm0w9gpvd7wp59p28kp3zy26ggb6nl179z1hak3y"
   }
  },
  {
@@ -8140,14 +8142,14 @@
   "repo": "kyleam/bog",
   "unstable": {
    "version": [
-    20201030,
-    357
+    20230411,
+    644
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "af929c164c4ffaee0c33ba97c06733f0ce9431d4",
-   "sha256": "0qq3a48650brpif3j8kwg9lm2bk5izv1bm9ff1mk7x0anjkcv1hy"
+   "commit": "006fe4d345b70a896213322871ccf08073b14c85",
+   "sha256": "0i5rsg1m2jvzjjmbjvm2wapd0i7c0s4j7c8p6sdqa8035jzi17sv"
   },
   "stable": {
    "version": [
@@ -8313,16 +8315,16 @@
   "repo": "jyp/boon",
   "unstable": {
    "version": [
-    20230304,
-    1502
+    20230410,
+    1115
    ],
    "deps": [
     "dash",
     "expand-region",
     "multiple-cursors"
    ],
-   "commit": "1e85d6a11a756519dd4632b1bb2029a1e9c61f5a",
-   "sha256": "1dkhlmx567c1qys6c2bi18aqj0iqikhicb3phkjhwri340rkr40x"
+   "commit": "9b4260fbab2d3cc6f58a5c1360a235a03de4f0e1",
+   "sha256": "11k9ij15v58pf0as3qn2lg1hyblawj0gapvmp1vnk5w37x8958k5"
   },
   "stable": {
    "version": [
@@ -8506,11 +8508,22 @@
   "repo": "museoa/bqn-mode",
   "unstable": {
    "version": [
-    20230326,
-    2100
+    20230421,
+    1553
    ],
-   "commit": "eb39528fd8023fbe541918baf4ac64320d39b97a",
-   "sha256": "0p2c8ylfaknbjzdxm6brqicasxbcv5za6vxpri7z7n2dg9plim3z"
+   "commit": "54fa67ac172f220d61773b2d2257fadf098454d7",
+   "sha256": "1n14wdhb4pbrm7b9nw7mcyfqizm0p1iab7s7bx0bz4cfs3agvpq0"
+  },
+  "stable": {
+   "version": [
+    2023,
+    -4,
+    4,
+    -4,
+    21
+   ],
+   "commit": "5ce39f697a4ea8c3c2b00003c477f3d2fa2739ea",
+   "sha256": "0hqs096x28jiax99ns5d9gkplqmhv0zi2829fmix36bjgl9005h8"
   }
  },
  {
@@ -8578,11 +8591,11 @@
   "repo": "Michael-Allan/Breccia.Emacs",
   "unstable": {
    "version": [
-    20230322,
-    1406
+    20230406,
+    1547
    ],
-   "commit": "41a83edda400c34857aca5e91b651f2dfb0b8009",
-   "sha256": "0i7zr352sdzwcmm1kw045iy7lwid9yrzadabq6n2s5xjkhx47906"
+   "commit": "a1d519bd592d34c05f3fbaa2c209249969823fb6",
+   "sha256": "0rphi8dai5hdjbkdi0a0rhnlm6a2rw03mqvs8s3m50hssisl9mmm"
   }
  },
  {
@@ -9518,19 +9531,19 @@
   "repo": "jorgenschaefer/emacs-buttercup",
   "unstable": {
    "version": [
-    20230309,
-    2206
+    20230418,
+    819
    ],
-   "commit": "c6693d3667a71e88f459002fecf61df74d9e18ac",
-   "sha256": "1zr1jlfwr8yp9168yvkrhif1mr1r40fr1j1v1iv11ryn2zjcm9yn"
+   "commit": "30c703d215b075aaede936a2c424f65b5f7b6391",
+   "sha256": "1rvc9r6swb74lhzd877jidkkf2cxl5v4zz302j2imqhsbk844qzh"
   },
   "stable": {
    "version": [
     1,
-    30
+    31
    ],
-   "commit": "c6693d3667a71e88f459002fecf61df74d9e18ac",
-   "sha256": "1zr1jlfwr8yp9168yvkrhif1mr1r40fr1j1v1iv11ryn2zjcm9yn"
+   "commit": "30c703d215b075aaede936a2c424f65b5f7b6391",
+   "sha256": "1rvc9r6swb74lhzd877jidkkf2cxl5v4zz302j2imqhsbk844qzh"
   }
  },
  {
@@ -10215,25 +10228,25 @@
   "repo": "minad/cape",
   "unstable": {
    "version": [
-    20230326,
-    1643
+    20230417,
+    1825
    ],
    "deps": [
     "compat"
    ],
-   "commit": "f953ea80f1a7ee628064a8478d94383f2763c262",
-   "sha256": "0m98yd8pwaqdwjjhqh207iz9wbybny5pk1n5hksfrdw7jpclrn3v"
+   "commit": "db3059af52718c7f55485ef183bdad3e40f58df9",
+   "sha256": "1aivq3v00l17lmq7fmdzhc6lczi9ky2wl0ayab13vkdcidl5j1kd"
   },
   "stable": {
    "version": [
     0,
-    13
+    15
    ],
    "deps": [
     "compat"
    ],
-   "commit": "3e796a862d42743d33cd56fca041b6f2194db095",
-   "sha256": "0nvmqfp9rv2mrisyvwfr285yww22c6wb5by3s25c83ay2ivpi8ya"
+   "commit": "db3059af52718c7f55485ef183bdad3e40f58df9",
+   "sha256": "1aivq3v00l17lmq7fmdzhc6lczi9ky2wl0ayab13vkdcidl5j1kd"
   }
  },
  {
@@ -10254,10 +10267,10 @@
    "version": [
     0,
     10,
-    3
+    4
    ],
-   "commit": "a16468f296a9584f4068072efecdee8a9eb9c2ed",
-   "sha256": "0nj0s1n7a98kn1597lskv32piba6cy5ifgw102y52mphl0h55c22"
+   "commit": "a91ec65323c2577732224d0cf6f5bf1e79d3a724",
+   "sha256": "0zz1w35fbldwd9b6sgr9759jh4v8cyfia6vvicyqqq5jbjfk36z3"
   }
  },
  {
@@ -10392,11 +10405,11 @@
   "repo": "peterstuart/cargo-transient",
   "unstable": {
    "version": [
-    20230120,
-    1431
+    20230421,
+    1252
    ],
-   "commit": "f0295aee41404ffb2e8532948becf78d405e4ee9",
-   "sha256": "1x1nkcsc41niljpm9mf84r1lyiavy3nybpgzglhw8f7xwvr7b6x5"
+   "commit": "30ed1c8abcfd949cf2620c73061ef741ee0ada3d",
+   "sha256": "14910mcs7vy90fmkqxq3m8biqas6npbrilig4575q3hfx3s6ciif"
   }
  },
  {
@@ -10592,11 +10605,11 @@
   "repo": "catppuccin/emacs",
   "unstable": {
    "version": [
-    20230401,
-    622
+    20230418,
+    948
    ],
-   "commit": "fa9e421b5e041217d4841bea27384faa194deff6",
-   "sha256": "026h50xh18ypgd3ixmm9v1z0p3hsbs5z5wpiqawszd5f4vmxhjxd"
+   "commit": "0327e59a8b027cd326ee881f56e9c2f8d93d3437",
+   "sha256": "1p8b731mbqd499vdq4096mdvcfjc504y49y72wsqjg7vhrqshwm3"
   },
   "stable": {
    "version": [
@@ -10609,6 +10622,21 @@
    "sha256": "1dzfashhjig06m9zs4w2ns64h3hzck93p4ddfwnr9zaxz0gmkp4s"
   }
  },
+ {
+  "ename": "cats",
+  "commit": "0b4c6aba65bc533303c6f4d820bde38fbad85de6",
+  "sha256": "0ikpagxdmmsl9g5mr2gl8y8pv7vh9kvbj5jr61hpi3l7za94j8gl",
+  "fetcher": "github",
+  "repo": "Fuco1/emacs-cats",
+  "unstable": {
+   "version": [
+    20230407,
+    1316
+   ],
+   "commit": "7fc70db0eeb2c33ffba5c13c4cdc0f31c7b95537",
+   "sha256": "1h23nkl6mjdisw8grb635j0wq0imqd3gw5rpnf6r6ayw59b9gz6a"
+  }
+ },
  {
   "ename": "cbm",
   "commit": "f28dbc97dc23cdb0b4c74f8805775c787635871e",
@@ -10740,11 +10768,11 @@
   "repo": "cdominik/cdlatex",
   "unstable": {
    "version": [
-    20220829,
-    1533
+    20230411,
+    748
    ],
-   "commit": "ac024ce29318cab812a743ad132a531c855c27a5",
-   "sha256": "12ccd724fl5p2kbflkkcd0xa2241ay4hjmgnbwm893d2psl8wgws"
+   "commit": "692142603c6229e5aa5c8285eb797e401cef9ac3",
+   "sha256": "1avdm5pgsbhp796mq0nxm175r26gxxfrpmqhrzbnnd10zjbgrrpz"
   },
   "stable": {
    "version": [
@@ -10972,20 +11000,20 @@
   "repo": "nbarrientos/cern-ldap.el",
   "unstable": {
    "version": [
-    20230325,
-    843
+    20230418,
+    1249
    ],
-   "commit": "ebb546221eed36616669ea4e42d35aa8b167202c",
-   "sha256": "1mkms3ykkp2lzmm2j8ain6db93yha62vk6vs2ngl1a6xdcr9xvdl"
+   "commit": "7a2dfa4c5ec9d05ec0c4e90caedae8508a96196c",
+   "sha256": "1n6v8mii8j625fp4kp7iwvlgvlnw0f9mvicrqfh3smg5008mq49a"
   },
   "stable": {
    "version": [
     0,
     0,
-    3
+    4
    ],
-   "commit": "4add5e1b9a713bba351922780cad84ff64fef6a5",
-   "sha256": "1lyaz1psq6gq9zbsck25khsymmzmrj3asqz268fjxdjxqgkchqsh"
+   "commit": "ebb546221eed36616669ea4e42d35aa8b167202c",
+   "sha256": "1mkms3ykkp2lzmm2j8ain6db93yha62vk6vs2ngl1a6xdcr9xvdl"
   }
  },
  {
@@ -11717,11 +11745,11 @@
   "repo": "galdor/chroma",
   "unstable": {
    "version": [
-    20230327,
-    1634
+    20230417,
+    1705
    ],
-   "commit": "ace854e577a126f830443de89f617e5ff4b4cfce",
-   "sha256": "0k68jmk9sqs0dywmp3sn8kgxsvbqnqhgxqrs21apy2yps7dpr0i7"
+   "commit": "6d5fb9f28cb171e083a3a529e26a3c1426accc74",
+   "sha256": "1s2hd2zfc1f5zpvg26w5yhdk7x95v3cj9llhpiliq4g2hfg0wwxi"
   },
   "stable": {
    "version": [
@@ -11919,8 +11947,8 @@
   "repo": "clojure-emacs/cider",
   "unstable": {
    "version": [
-    20230323,
-    709
+    20230413,
+    743
    ],
    "deps": [
     "clojure-mode",
@@ -11930,8 +11958,8 @@
     "sesman",
     "spinner"
    ],
-   "commit": "f39e0b52014913f5acc1dc28ad94c68385c0834e",
-   "sha256": "0jqjgygdvny1vhjbx7k0l492fhamwndsjcbb2mccwp9j47k4qar9"
+   "commit": "969a66a14df4c6356be91b01cff1a7e585a967c5",
+   "sha256": "0shxd5d3piw9gnzvabbrx59h9lslzjrymb3fhw56sb7bjvbdpr85"
   },
   "stable": {
    "version": [
@@ -12263,16 +12291,16 @@
   "repo": "pprevos/citar-denote",
   "unstable": {
    "version": [
-    20230322,
-    844
+    20230403,
+    1038
    ],
    "deps": [
     "citar",
     "dash",
     "denote"
    ],
-   "commit": "8b741f7b29d95cc98dcbec5afdcb88fd14a537fd",
-   "sha256": "1b697ki2jgm15c72p4w7hyzwvrk48x3l9w7mwn6071jnxniq0mk4"
+   "commit": "327c7f386e8660c63b48568d23315cbebf95d151",
+   "sha256": "19ifw6vp0jwlwblps0240hzghniqqvnnha562y35mybmibwnv87i"
   },
   "stable": {
    "version": [
@@ -12328,28 +12356,28 @@
   "repo": "emacs-citar/citar-org-roam",
   "unstable": {
    "version": [
-    20230330,
-    1401
+    20230404,
+    1225
    ],
    "deps": [
     "citar",
     "org-roam"
    ],
-   "commit": "509239241036043957cb673d780bde3542285e65",
-   "sha256": "0iv0yf91lid2wi6gl2yjcg0inad0kp0zfh4xipmprsiy8wjm537a"
+   "commit": "761eed66782fdbb6d65749098caa42ba43e8441d",
+   "sha256": "0iwhwfllbcd938qkvh5m5cn6s8pn01xb02yjbv1hl4jpiayianqa"
   },
   "stable": {
    "version": [
     0,
     5,
-    0
+    1
    ],
    "deps": [
     "citar",
     "org-roam"
    ],
-   "commit": "451f004a96058f37608bfbe97496293bb19ef845",
-   "sha256": "0h1lrx5fg51qpyxh3lrb7x392a5rr8q5a7dihscfzhr38ba1pfh6"
+   "commit": "761eed66782fdbb6d65749098caa42ba43e8441d",
+   "sha256": "0iwhwfllbcd938qkvh5m5cn6s8pn01xb02yjbv1hl4jpiayianqa"
   }
  },
  {
@@ -12562,6 +12590,24 @@
    "sha256": "0y97f86qnpcscwj41icb4i6j40qhvpkyhg529hwibpf6f53j7ckl"
   }
  },
+ {
+  "ename": "clause",
+  "commit": "668db1dd1695ce8a864a4fc5f5e9daca2770da0f",
+  "sha256": "0ag09asq10ln2m0qznn5vnx5y7nv48lh7bwgwd30yjwp8ldw7v84",
+  "fetcher": "codeberg",
+  "repo": "martianh/clause.el",
+  "unstable": {
+   "version": [
+    20230405,
+    1235
+   ],
+   "deps": [
+    "mark-thing-at"
+   ],
+   "commit": "0ea166fa218618c1b80b60c995f927310c25b02a",
+   "sha256": "0v5xf51f1imricf9rn9f3iwz37cljk3iwq50dad1wzm1pamggzw1"
+  }
+ },
  {
   "ename": "clean-aindent-mode",
   "commit": "ee9dac7c10e652f026643620418dfea9237a0d23",
@@ -12833,14 +12879,14 @@
   "repo": "jpe90/emacs-clj-deps-new",
   "unstable": {
    "version": [
-    20221007,
-    1014
+    20230413,
+    1833
    ],
    "deps": [
     "transient"
    ],
-   "commit": "e1cf65eb040f5a2e9a3eca970044ba71cc53fb27",
-   "sha256": "03db3l5klc20wgdaj44scgjfi2mha85bip07ls6pwbi039ls7rvx"
+   "commit": "72f25d86bbd9cd6cb4aa431e70bda38f35b19262",
+   "sha256": "0sakkm3wqfwvn0d6d25szsa078smr751wvc90n0px0pghcl07ka8"
   }
  },
  {
@@ -13331,15 +13377,15 @@
   "repo": "magit/closql",
   "unstable": {
    "version": [
-    20230224,
-    1619
+    20230407,
+    2158
    ],
    "deps": [
     "compat",
     "emacsql"
    ],
-   "commit": "0a7226331ff1f96142199915c0ac7940bac4afdd",
-   "sha256": "1769a96nkfxlczx4sbzqab1xnn2540mwbwrcrcaxq72h3akrciq8"
+   "commit": "c3b34a6ec438d2e73309eed7bda26768b9a50335",
+   "sha256": "14ljfx8zibxd634xbqavpydwwb7nr44lmghyfyiq43f80j5v0rx1"
   },
   "stable": {
    "version": [
@@ -13524,20 +13570,20 @@
   "url": "https://gitlab.kitware.com/cmake/cmake.git",
   "unstable": {
    "version": [
-    20230329,
-    1819
+    20230404,
+    1329
    ],
-   "commit": "bef6a27531dc7ce2da8c89a2182cf6ac54c7886a",
-   "sha256": "1is3vlycpxlyc0f3hj1g5cpfq960m10vc824mvqpnkqp2kipvsbq"
+   "commit": "9831bb160ac94a92ce3f3a4ebea0948971f62f98",
+   "sha256": "1ydarkcip148jxpfvabfxncka758qflrgib0ipshxmjynjgl9nm7"
   },
   "stable": {
    "version": [
     3,
     26,
-    2
+    3
    ],
-   "commit": "bef6a27531dc7ce2da8c89a2182cf6ac54c7886a",
-   "sha256": "1is3vlycpxlyc0f3hj1g5cpfq960m10vc824mvqpnkqp2kipvsbq"
+   "commit": "624461526f4707a2406ebbd40245a605b6bd41fa",
+   "sha256": "0l1x2skvrsbn32hw5m7ziby6xbhc31ppp90maclsv5b5jbz2jl5n"
   }
  },
  {
@@ -13605,20 +13651,20 @@
   "repo": "tumashu/cnfonts",
   "unstable": {
    "version": [
-    20230228,
-    631
+    20230412,
+    132
    ],
-   "commit": "ca8ea16ac3a6faec4ff4cd20514e7d2cffdd70a2",
-   "sha256": "1xxdwvphz2nk08k92g0xaxj0g77hj2b3myp13gw129np7czpdr3d"
+   "commit": "5115f53366bd6118dce3673ddec5ff428534ce67",
+   "sha256": "0k0mh653sjwhli6hxdyzvcqdmpxdsx1s0fwzsw69dfr6nxr7f1dv"
   },
   "stable": {
    "version": [
     1,
     1,
-    0
+    1
    ],
-   "commit": "f42f417e84af020e6dfd51ebb4b1c605001b96b6",
-   "sha256": "156qj5dkipa5a3f3scldf1mcfvmp1g199ds2wyi6jk5gqfv73zsd"
+   "commit": "5115f53366bd6118dce3673ddec5ff428534ce67",
+   "sha256": "0k0mh653sjwhli6hxdyzvcqdmpxdsx1s0fwzsw69dfr6nxr7f1dv"
   }
  },
  {
@@ -13696,6 +13742,27 @@
    "sha256": "072d5vldjfg9mj4a86bw8xmxl3hmywsnx4f2k6nayqy4whry5fmq"
   }
  },
+ {
+  "ename": "code-compass",
+  "commit": "8c7b3fb6e3a312d582e15eb8203cb7e90dc8a39c",
+  "sha256": "1pm4fmbyxc9qaadz93iapixciaxzwyrrmrxnnb67xjvfp5psvl7h",
+  "fetcher": "github",
+  "repo": "ag91/code-compass",
+  "unstable": {
+   "version": [
+    20230411,
+    1032
+   ],
+   "deps": [
+    "async",
+    "dash",
+    "s",
+    "simple-httpd"
+   ],
+   "commit": "ffd26ff116d18c4459eb491824553668ba1227b3",
+   "sha256": "1gkvl1dd8ahspyjn50hh2klgy8b9vcv55m7fsrsmknqfdjs0559g"
+  }
+ },
  {
   "ename": "code-library",
   "commit": "197bdc508c4fd9712125553a108ca6c9fedcaefc",
@@ -13961,14 +14028,14 @@
   "repo": "ankurdave/color-identifiers-mode",
   "unstable": {
    "version": [
-    20230302,
-    226
+    20230405,
+    527
    ],
    "deps": [
     "dash"
    ],
-   "commit": "1bc474bdbb1086a73638effde51f37a9da748173",
-   "sha256": "113nnfi8jdxp7a8m7jjsn0ww2fqymk2ai4nzfdxzdfsk0q0bp49y"
+   "commit": "c4060d1bca6fa2acfe449e086171d4efee62863f",
+   "sha256": "1b5zn42gl08v39xcym09ihwfi7zfgzgjsv1ndvfqv0av1kb9xwrj"
   },
   "stable": {
    "version": [
@@ -14548,11 +14615,11 @@
   "repo": "company-mode/company-mode",
   "unstable": {
    "version": [
-    20230303,
-    2331
+    20230416,
+    2034
    ],
-   "commit": "83c408b187b957f5939ee814de68d46993247d4f",
-   "sha256": "1h2k8vq1sv75ga17i4lr1iiq9g3csjg65fbqqna4scv7vhkqkbw1"
+   "commit": "8a78f320019574bc35b5727f95b052b27918da20",
+   "sha256": "1rmxcv5nfvp6j26zcv5fb563mzwf205s5417yqmfyc44v8j905i7"
   },
   "stable": {
    "version": [
@@ -15102,17 +15169,16 @@
   "repo": "jcs-elpa/company-fuzzy",
   "unstable": {
    "version": [
-    20221231,
-    1708
+    20230416,
+    2129
    ],
    "deps": [
     "company",
     "ht",
-    "list-utils",
     "s"
    ],
-   "commit": "eff3b5429d7e8d0eb2d62fb352ae843fe1a99ac2",
-   "sha256": "05f2lfn5ivg3pp1avllfy8z5j6q7i9mb143p5299kqwlfk83fcq2"
+   "commit": "049ba8ff49a86f3657522801d8d142dda1626b19",
+   "sha256": "0q2am6d0bb00bb3ywql1mfnnkszkzdhyr5ia0yssvs6xzszf16h8"
   },
   "stable": {
    "version": [
@@ -16766,25 +16832,25 @@
   "repo": "minad/consult",
   "unstable": {
    "version": [
-    20230330,
-    1104
+    20230421,
+    837
    ],
    "deps": [
     "compat"
    ],
-   "commit": "16ec34dd12a734b231bcc0fa03a1ab40a86def93",
-   "sha256": "0cg8r7ynf44qcinax5hrchmphi5s6ghp6dnvmmfif0xlfgn93pxi"
+   "commit": "ada407fa9a815b1bfd45cba31c62bca5f45db1fc",
+   "sha256": "0kcb5rwn0drfncan6jhapr3plg0ncsawaf6p0pykkg2mjw0jgjkp"
   },
   "stable": {
    "version": [
     0,
-    33
+    34
    ],
    "deps": [
     "compat"
    ],
-   "commit": "fd00979d2fbfad66960c621e9fc140eb8c6a06f3",
-   "sha256": "116b1fi5wp48wbh0srfl999f08bcz10nxgrb7sliy9r4igqqmvd6"
+   "commit": "38af775c837ab09d9d2a77059386eb09c4254a4e",
+   "sha256": "1ggbvc5ylsw430w05fjl4vk1hmim45mwah7cyr94g03rwjhng1sc"
   }
  },
  {
@@ -16854,15 +16920,15 @@
   "repo": "mohkale/consult-company",
   "unstable": {
    "version": [
-    20220830,
-    1834
+    20230403,
+    1911
    ],
    "deps": [
     "company",
     "consult"
    ],
-   "commit": "5d8275bff131ce2aaa678dd46aac345eb4fc8b27",
-   "sha256": "0rg5n4yilkm5c137xv5pnk0f24rci00yxgs8xa08vispmzrx3lyd"
+   "commit": "24559103a77210c0178b95a842ad13b555be3d43",
+   "sha256": "0dnfpavfmx96zkjfi1qc87cd3vy52n3wi2jhdgm8nmfbsakjdih4"
   }
  },
  {
@@ -16957,15 +17023,15 @@
   "repo": "minad/consult-flycheck",
   "unstable": {
    "version": [
-    20230212,
-    26
+    20230411,
+    445
    ],
    "deps": [
     "consult",
     "flycheck"
    ],
-   "commit": "c371996c571b7139ef4d9a8db142bf37a7ee826b",
-   "sha256": "0i8ihvj64vdgf4lrna09nys65srpg87fg3y45qpg89g6962m0wr8"
+   "commit": "fda630411ad9219f45136310f671b44eaefafcab",
+   "sha256": "0wq8qsdiq6m83pfa0jzxxb0rp81y867w0yjh6nxyjlhs56qv4206"
   },
   "stable": {
    "version": [
@@ -17139,16 +17205,16 @@
   "repo": "mclear-tools/consult-notes",
   "unstable": {
    "version": [
-    20230401,
-    1922
+    20230419,
+    357
    ],
    "deps": [
     "consult",
     "dash",
     "s"
    ],
-   "commit": "941325a3484782017c27e3ffe5ddb3b9151b8740",
-   "sha256": "100v7bvj2hwln0jfvwfmi6rlx69x1m06k0f2yxg7w3s79jjlspy7"
+   "commit": "4fce058f668945a0a532c49d585be763fa29deda",
+   "sha256": "12v8sj72krjff8cdqv98h1p4d27vng05h314wvmcxf8sgdxr334r"
   }
  },
  {
@@ -17490,30 +17556,26 @@
   "repo": "emacs-php/emacs-auto-deployment",
   "unstable": {
    "version": [
-    20200616,
-    518
+    20230402,
+    1829
    ],
    "deps": [
-    "cl-lib",
-    "f",
-    "s"
+    "compat"
    ],
-   "commit": "811c8fe638c5616b6471525421e61a4470be3b52",
-   "sha256": "0j205ky9djlzhgrgjw4562lz2gnpi48las66w7ll8z20zkk4ylnm"
+   "commit": "370b1586feb2690d3c72185bd4f17c31ce03673a",
+   "sha256": "0zidyfvjzi5ymbi4cfkqkvrhnf4c7nmxfy9qwqs0bz36l4adla5x"
   },
   "stable": {
    "version": [
     0,
-    0,
-    5
+    1,
+    0
    ],
    "deps": [
-    "cl-lib",
-    "f",
-    "s"
+    "compat"
    ],
-   "commit": "5af6d5fcc35ddf9050eada96fd5f334bf0661b62",
-   "sha256": "1q9liby1dmwwmg2jz13gx2ld47bpcqb9c7vx4qgky75wb5c2q1xz"
+   "commit": "370b1586feb2690d3c72185bd4f17c31ce03673a",
+   "sha256": "0zidyfvjzi5ymbi4cfkqkvrhnf4c7nmxfy9qwqs0bz36l4adla5x"
   }
  },
  {
@@ -17707,28 +17769,28 @@
   "repo": "abo-abo/swiper",
   "unstable": {
    "version": [
-    20230327,
-    1216
+    20230410,
+    1815
    ],
    "deps": [
     "ivy",
     "swiper"
    ],
-   "commit": "8df9516ae6d2e86ec6104b6783ad380fa3945dec",
-   "sha256": "0s0cx5lsaz6c9qz2dpgb7fflh6ziv729mv9njcrfp5fp5f4fwpk2"
+   "commit": "d28225e86f8dfb3825809ad287f759f95ee9e479",
+   "sha256": "16j5k96wllfjgcb1bn0rfm7x67yhr3kh5601b8rydlk768zjpq5v"
   },
   "stable": {
    "version": [
     0,
-    13,
-    4
+    14,
+    0
    ],
    "deps": [
     "ivy",
     "swiper"
    ],
-   "commit": "8cf3f1821cbd1c266296bbd5e59582ae6b8b90a6",
-   "sha256": "1k8ja0cjdb13xi5b05rab3r0z53qkhjwjagxzw3fpzlyd7rxzi14"
+   "commit": "d28225e86f8dfb3825809ad287f759f95ee9e479",
+   "sha256": "16j5k96wllfjgcb1bn0rfm7x67yhr3kh5601b8rydlk768zjpq5v"
   }
  },
  {
@@ -17911,16 +17973,16 @@
   "repo": "tyler-dodge/counsel-edit-mode",
   "unstable": {
    "version": [
-    20210824,
-    1504
+    20230411,
+    1740
    ],
    "deps": [
     "counsel",
     "ht",
     "s"
    ],
-   "commit": "00ee3fd5cb88021fc4a58b038407e21398607c3c",
-   "sha256": "0bcln83whxh1ykxqj351diwhzxsfp838ny10ibl8bs7vmj83s687"
+   "commit": "8ff508a864d0fe4cac32c6868420df2ad77f041b",
+   "sha256": "17g2hpcp8aybmxk04gsp32jqhwp2mab5bwp0xlqdq76v2qp1c4x4"
   },
   "stable": {
    "version": [
@@ -19085,15 +19147,15 @@
   "repo": "neeasade/ct.el",
   "unstable": {
    "version": [
-    20220610,
-    1146
+    20230410,
+    233
    ],
    "deps": [
     "dash",
     "hsluv"
    ],
-   "commit": "dd883e2315aba099e32fba9f1039437551b96ef3",
-   "sha256": "0qky9zjp0hy1335brkr16sifcjgy2w7nmffiqf5i501kkjy3z53c"
+   "commit": "86fe88af88b4accef559e8ae6e2bf2400e68a5ee",
+   "sha256": "1skw61ifs1w5xrrlw7bsxffhlgzlmmviw530vc7j8a29njhj41gy"
   }
  },
  {
@@ -20041,9 +20103,9 @@
  },
  {
   "ename": "darkman",
-  "commit": "4f44720c122daf7e5dafb74effeb690b00b8167f",
-  "sha256": "0vg7bg06y7hxrxmcf3qkzglpbl4pddczmw9n90gv7pzd21wj3mh4",
-  "fetcher": "github",
+  "commit": "1f7eb81678da7452682ce060754fc18bfdf58f03",
+  "sha256": "11f2sc4qr5ww8lxiwjk1rxx9y8iq4fzx25vjvlj8q97h0fnp5m9l",
+  "fetcher": "sourcehut",
   "repo": "grtcdr/darkman.el",
   "unstable": {
    "version": [
@@ -20191,11 +20253,11 @@
   "repo": "magnars/dash.el",
   "unstable": {
    "version": [
-    20230304,
-    2223
+    20230415,
+    2324
    ],
-   "commit": "bdf4a5d868618532d34c7b5bae6ac382c3b58f67",
-   "sha256": "1sdl55xwbbzmrc4c1ql4d7zihhrrlfpkwhlc2pc0gyc9ni4fsc3q"
+   "commit": "b6eef1a24dfbe57ba72d5eb1613fc05ff92e8e92",
+   "sha256": "0nszzq37iqycyf3x81bg13pw4pvar81ga328q90f32x43k9bhkla"
   },
   "stable": {
    "version": [
@@ -20692,16 +20754,16 @@
   "repo": "Wilfred/deadgrep",
   "unstable": {
    "version": [
-    20230310,
-    1634
+    20230412,
+    1859
    ],
    "deps": [
     "dash",
     "s",
     "spinner"
    ],
-   "commit": "aed448bf4c8bdf94564b775aac2429be6ed028b9",
-   "sha256": "0bg30xnf4h8wm7fnzhr25qb8dcndax55a6jc0nyz07gj6956mvsm"
+   "commit": "f65a20d5c3d42aa649314f13976bc18020a9fc2a",
+   "sha256": "134nc1h029w8b9h5bnqlq5hv8d3cgpz9j75jd9bwx52s5x6y1li3"
   },
   "stable": {
    "version": [
@@ -21290,11 +21352,11 @@
   "repo": "DamienCassou/desktop-environment",
   "unstable": {
    "version": [
-    20230118,
-    820
+    20230403,
+    1823
    ],
-   "commit": "3b1fe3816ffaef16d210939dc74bd19e0024ff64",
-   "sha256": "06zkgm638gy3cpp5b40cjvws09lkyqdsqxjpj2yscdrmw45r623h"
+   "commit": "530035e567a95830f1a8b265e026b76d163c7367",
+   "sha256": "07bxbyfizglfrmx05jpdsp2625qpjqp7nfyrjdsn5f8kr3ajwd6h"
   },
   "stable": {
    "version": [
@@ -21646,14 +21708,14 @@
   "repo": "dgutov/diff-hl",
   "unstable": {
    "version": [
-    20230218,
-    2323
+    20230416,
+    140
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "d20f16bf5eadd66e775f215e800f25caddae8cb5",
-   "sha256": "0nh3rrvjjddyng5j7wjrk4ls7l6cjx3fpf8ksg4kjq7wzw4abf1s"
+   "commit": "ee1c899351f175a8d774c4aeeb1c834682a98037",
+   "sha256": "1dr1czcxpvnkx6s9bx2f9b0f88a76f0z3xhq4pjy3n0yplp524zd"
   },
   "stable": {
    "version": [
@@ -22378,6 +22440,30 @@
    "sha256": "04jlaxrqfx5k9pra6iv6fb1zw6jrdck9nn25imxj5643z7dl248r"
   }
  },
+ {
+  "ename": "dired-gitignore",
+  "commit": "568355d42b9ad3c8aaf142b0d9b9aa77d3c9d54b",
+  "sha256": "0ka3vl9n3spxnjk06xhvlbzcrkpvr8ahb7bw084v0ccqhsv0al1b",
+  "fetcher": "github",
+  "repo": "johannes-mueller/dired-gitignore.el",
+  "unstable": {
+   "version": [
+    20230419,
+    1730
+   ],
+   "commit": "3069757356f1b18a4cdf0ea03cc8578731dd61c0",
+   "sha256": "1gdm7cfxhy4k20rpyag50y9l3s86pnncgm46736iavwxqjmszr9x"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    0
+   ],
+   "commit": "b72b65cba49d29586a67a620e533ea6572c667db",
+   "sha256": "11xzmgd42sry9hj22fhr8zwvx91j2an3dga5zyi4vmq8a3dxawdg"
+  }
+ },
  {
   "ename": "dired-hacks-utils",
   "commit": "568e524b7bdf91b31655bdbb30fe9481d7a0ffbf",
@@ -24234,28 +24320,28 @@
   "repo": "seagle0128/doom-modeline",
   "unstable": {
    "version": [
-    20230306,
-    250
+    20230418,
+    1545
    ],
    "deps": [
     "compat",
     "shrink-path"
    ],
-   "commit": "236fa330c631228e9a513dea2f4598a29b7e8444",
-   "sha256": "0ng90jbgvf19npkslz2jah4dvy387wfczm2xyv2ja1v9bqbaw78k"
+   "commit": "63eb9d3548c7d4be1774b50cdc2169262dd43100",
+   "sha256": "1z5cqn33v7sjihs05ycz1yzi5wcg90yn3cy09qj9g5g8pjs8qdki"
   },
   "stable": {
    "version": [
     3,
-    3,
-    2
+    4,
+    0
    ],
    "deps": [
     "compat",
     "shrink-path"
    ],
-   "commit": "aa0e2ddbaa5703d85a8ffea85979aa9a2db9eeb5",
-   "sha256": "1v24hiqs4zbq613vanixgng9cx697di63jpafpmjlsripjfvk1qp"
+   "commit": "63eb9d3548c7d4be1774b50cdc2169262dd43100",
+   "sha256": "1z5cqn33v7sjihs05ycz1yzi5wcg90yn3cy09qj9g5g8pjs8qdki"
   }
  },
  {
@@ -24535,11 +24621,11 @@
   "repo": "dracula/emacs",
   "unstable": {
    "version": [
-    20230118,
-    1201
+    20230405,
+    1844
    ],
-   "commit": "be1dd97ef3968bef25b9de89e7dc1251f5aaee10",
-   "sha256": "0y8qr8rcsqmlr48z3qn50im1vr6qnpqxa6yxdc349gq552mja2l0"
+   "commit": "54c26402555ab5b8b7cfd8ee2488c57b2fa5d32a",
+   "sha256": "0ksn7z43zvw95na7abg32s8fm6p30z1brrzaxns09hkxkqiwvgly"
   },
   "stable": {
    "version": [
@@ -24777,8 +24863,8 @@
   "repo": "dtk01/dtk",
   "unstable": {
    "version": [
-    20230402,
-    411
+    20230406,
+    1321
    ],
    "deps": [
     "cl-lib",
@@ -24786,8 +24872,8 @@
     "s",
     "seq"
    ],
-   "commit": "7a476a22be3fb5a7b61b2e7a123b3d3afc159400",
-   "sha256": "189qwnbavy02ra02pwhs7lzk1h797vq4mh7a612p8y6127bfh1g1"
+   "commit": "3fc8f3bb8f39840cc5030aca3e3f5c74346d77f2",
+   "sha256": "078cpwn9815a6b3lm4plzz7qfwlyb41sgs0vi0mjd0g6a67jgcg7"
   }
  },
  {
@@ -24944,20 +25030,22 @@
   "repo": "ocaml/dune",
   "unstable": {
    "version": [
-    20230217,
-    1444
+    20230402,
+    1815
    ],
-   "commit": "d3d628f2eda2278bd2df6e37452d8693f367fcfd",
-   "sha256": "07gs70d46fg8dxm2fqwpgl1zi91smj0d9wxa3y3yax0vih5csyb8"
+   "commit": "e53368337be3c353fd654bdbead322605fc875c5",
+   "sha256": "1x3z9wr1zfncd39ya3bqlfbq54hsv6a1kik8x1snsr6qbsy1an79"
   },
   "stable": {
    "version": [
     3,
-    7,
-    0
+    8,
+    0,
+    -3,
+    1
    ],
-   "commit": "d3d628f2eda2278bd2df6e37452d8693f367fcfd",
-   "sha256": "07gs70d46fg8dxm2fqwpgl1zi91smj0d9wxa3y3yax0vih5csyb8"
+   "commit": "187886f250818a39839f3dffeade7d341d5a4ca9",
+   "sha256": "1s8v9haa4g06yf7x19csa8hnjfb23gglkv2pznd1bll94kkljnmc"
   }
  },
  {
@@ -25051,11 +25139,11 @@
   "repo": "xenodium/dwim-shell-command",
   "unstable": {
    "version": [
-    20230209,
-    2234
+    20230419,
+    1621
    ],
-   "commit": "078fb50b15cd024a9ce252ef69b58794df392be0",
-   "sha256": "1f49lhpmlz00pia4cs5i0hsijckc5ya39ibqnxlgmw9warcz1j9i"
+   "commit": "681d259ac4b731d6d4992e47fef4f7cea8e3fb78",
+   "sha256": "07px2s072v0l9zhhsjs18lkhprgwc59y1953s7k0pyinsqhfy1hl"
   }
  },
  {
@@ -26266,14 +26354,14 @@
   "repo": "editorconfig/editorconfig-emacs",
   "unstable": {
    "version": [
-    20230329,
-    118
+    20230415,
+    2312
    ],
    "deps": [
     "nadvice"
    ],
-   "commit": "cd5799a6b728cfb9995605cdceffb5bf7c97622d",
-   "sha256": "0zjpwfhsi9hdcipl7yqlp0yihxafqhg9j5v0w3kfl81nwbzvhp8q"
+   "commit": "541ae8f957a28507f43715a385cfc5e22f9a29f9",
+   "sha256": "0jcs3znj9flp76krdvl2amfb8cxhjhbpiymnkw02q22fs19bvw0v"
   },
   "stable": {
    "version": [
@@ -26881,14 +26969,14 @@
   "repo": "ahyatt/ekg",
   "unstable": {
    "version": [
-    20230304,
-    619
+    20230413,
+    32
    ],
    "deps": [
     "triples"
    ],
-   "commit": "f19f25279cab76d025f710ce3d373b92f9fad0ca",
-   "sha256": "1lmh6f0bnil197lr9pr7rka84b0ja5b42khnvqlzw30gd1b446n6"
+   "commit": "4d86dac060439f5197dbfcaebd18a227bdce5e1d",
+   "sha256": "0l1zvv68q4waqxpqcsadm6wm8sxy51ir4ri21gz228nxnbn13286"
   },
   "stable": {
    "version": [
@@ -27090,11 +27178,11 @@
   "repo": "radian-software/el-patch",
   "unstable": {
    "version": [
-    20230312,
-    851
+    20230409,
+    2156
    ],
-   "commit": "c2be85bc1ffdf680a9c796dacb177e4b0cabef6f",
-   "sha256": "0iba47aypdpy7wriqx01kk78840662nip5mz81b29h7v4xcl7yly"
+   "commit": "7dfbd374f9de256de03516d777146e7f8aba1cef",
+   "sha256": "06zzl4m4mszyxv7xcyvlv6h5iyz7yg041m324faxyyml10jyfbj4"
   },
   "stable": {
    "version": [
@@ -27445,20 +27533,20 @@
   "repo": "casouri/eldoc-box",
   "unstable": {
    "version": [
-    20230331,
-    1901
+    20230417,
+    2019
    ],
-   "commit": "11535ac497344ae79476e8a7e8096d4cbb71319c",
-   "sha256": "1l2d9xak2ab3pbxr43fnpswdfzspri9j9m4ghrzhwggqlcv2wvq8"
+   "commit": "6a0b1bd0ade038c5926ea97f966609cba9c852aa",
+   "sha256": "19bkrbk33bzm47sbnp96ncrc472jz3jdrhac35djzqvwlx6ashiv"
   },
   "stable": {
    "version": [
     1,
-    9,
+    10,
     1
    ],
-   "commit": "8aa2b6d35a557864ff64762774fd5b4960cbeff0",
-   "sha256": "08h42a3mrhcn4qi77fz2s8yz5sbsfcm8vxyc707lhj8cvl8qp9c2"
+   "commit": "143d7c5eff5ded45d1e1b9462c93f2a4e603089e",
+   "sha256": "076bbn2nnrx02zk2hs4b39q0w3s7afbgfdxnwk2y2s8lkq1l6l87"
   }
  },
  {
@@ -27507,15 +27595,15 @@
   "url": "https://repo.or.cz/eldoc-overlay.git",
   "unstable": {
    "version": [
-    20221007,
-    212
+    20230406,
+    959
    ],
    "deps": [
     "inline-docs",
     "quick-peek"
    ],
-   "commit": "5ae9e062295ea2a2855569826b770f3469f73e2f",
-   "sha256": "1awxac30162p4vk17jnazf4qz48zz7asfgpcj8ivw8x3njr8crsh"
+   "commit": "14a9e141918c2e18a107920e8631e622c580b3ef",
+   "sha256": "1x5ydhq94cf3amc0fykhq3qdhv81wpj8zf3rcn8ckncj3bhjvcd1"
   }
  },
  {
@@ -27890,15 +27978,15 @@
   "repo": "fasheng/elfeed-protocol",
   "unstable": {
    "version": [
-    20220524,
-    336
+    20230413,
+    443
    ],
    "deps": [
     "cl-lib",
     "elfeed"
    ],
-   "commit": "b813574faefc1ac4825da19b40f620339b6badff",
-   "sha256": "0k9rkghp9rg7aidmx7q0n4wpb9z5cwr7j8z167yzaqgf9s3y4jj2"
+   "commit": "557841e122fe0dd50ec0bdd3ba4b657e16edb779",
+   "sha256": "0qqp8sjm0r418sbi867az5p3f9v21avz7ggfjqs0j89q02ndhzwd"
   },
   "stable": {
    "version": [
@@ -27922,26 +28010,26 @@
   "repo": "sp1ff/elfeed-score",
   "unstable": {
    "version": [
-    20220702,
-    1548
+    20230419,
+    1416
    ],
    "deps": [
     "elfeed"
    ],
-   "commit": "ac938fdc617d489eb25f1d8c0bd800bb7693c588",
-   "sha256": "0d1yh4wv81n5mnrzdi88z0vbs94m7j3q20r5fc1wk35r4hrl3xqw"
+   "commit": "93c3b467859b57a353e84f0abd2607b64373eaa3",
+   "sha256": "0slbmmcsf5pqbiq3nmna7wx9jvfgdgjp272qdqvmrv99jdj92cq6"
   },
   "stable": {
    "version": [
     1,
     2,
-    4
+    5
    ],
    "deps": [
     "elfeed"
    ],
-   "commit": "ac938fdc617d489eb25f1d8c0bd800bb7693c588",
-   "sha256": "0d1yh4wv81n5mnrzdi88z0vbs94m7j3q20r5fc1wk35r4hrl3xqw"
+   "commit": "93c3b467859b57a353e84f0abd2607b64373eaa3",
+   "sha256": "0slbmmcsf5pqbiq3nmna7wx9jvfgdgjp272qdqvmrv99jdj92cq6"
   }
  },
  {
@@ -28305,15 +28393,15 @@
   "repo": "Wilfred/elisp-refs",
   "unstable": {
    "version": [
-    20230309,
-    1638
+    20230419,
+    405
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "6973912994ade71a3e13a24425f1cc648d8b94bb",
-   "sha256": "0c2vm9dhnp9m5wc26b5hy7gb0xablig0yrjr9avqab9fhg5b0hny"
+   "commit": "bf3cca8f74065b1b31036f461e3a093b162311bd",
+   "sha256": "1wrfxbd45dxjfqf0fx0ij7hlrhxc5wmg7820vxvsvrphdkqxfkpc"
   },
   "stable": {
    "version": [
@@ -28407,14 +28495,14 @@
   "repo": "wkirschbaum/elixir-ts-mode",
   "unstable": {
    "version": [
-    20230321,
-    1458
+    20230403,
+    823
    ],
    "deps": [
     "heex-ts-mode"
    ],
-   "commit": "0d4ef4794655a2a3c5324e07eef46dc4766ad65d",
-   "sha256": "114nc0fa5bl73kd0xlj2gh7xxjv6haj85p15bbw0xgjsxzz3f7jn"
+   "commit": "6671c0ffe0e59d82b99948b08d200bd744cc9d26",
+   "sha256": "01cmapzx87z0vnk8jkbwcw2s3nrichi5rg1dsax1jgswsr38wlv6"
   }
  },
  {
@@ -28843,8 +28931,8 @@
   "repo": "jorgenschaefer/elpy",
   "unstable": {
    "version": [
-    20220922,
-    2253
+    20230402,
+    1946
    ],
    "deps": [
     "company",
@@ -28853,8 +28941,8 @@
     "s",
     "yasnippet"
    ],
-   "commit": "ae7919d94659eb26d4146d4c3422c5f4c3610837",
-   "sha256": "0hr0wyxh4phlj7fv8qvpmnrcrip4krc0lvb9z392rzg0rajbkp7j"
+   "commit": "840713f23af99b83d04034c3703f7e73c3baa7dc",
+   "sha256": "1crkqy3dyvmqbyzyzl4sknhv34jckvw5lrgr9ryyxicbbhxm20nz"
   },
   "stable": {
    "version": [
@@ -29250,11 +29338,11 @@
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20230228,
-    1040
+    20230417,
+    1448
    ],
-   "commit": "415dbfd846f46d921a70a351695f0d0e8f75da35",
-   "sha256": "01px4ybaywc4yl3cgry6f6anl8j4wgzr72ii7bqzvhc8yv5ml4g6"
+   "commit": "64012261f65fcdd7ea137d1973ef051af1dced42",
+   "sha256": "1x9r0pg2dv6n8dn1lwrvs9xfkxskr5pgw0sigspfqj3ycbpyz1ks"
   },
   "stable": {
    "version": [
@@ -29396,14 +29484,14 @@
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20230224,
-    1201
+    20230409,
+    1847
    ],
    "deps": [
     "emacsql"
    ],
-   "commit": "7c533fb6c27c3a10b6ab05bddf663e37c109e459",
-   "sha256": "1jmcxj8hx7900pfg7hlpdfln3higvfl7as931ry5zb2wla5wc76l"
+   "commit": "f25de357fee74aae7a538e8eae3d9be5eb55c20e",
+   "sha256": "1ff2qmgaxg3pfnb7avbbnqsmy3bl7spvx0g4dcdbmnlxvc2f0d5n"
   }
  },
  {
@@ -29414,15 +29502,15 @@
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20230224,
-    1201
+    20230409,
+    1847
    ],
    "deps": [
     "emacsql",
     "sqlite3"
    ],
-   "commit": "7c533fb6c27c3a10b6ab05bddf663e37c109e459",
-   "sha256": "1jmcxj8hx7900pfg7hlpdfln3higvfl7as931ry5zb2wla5wc76l"
+   "commit": "f25de357fee74aae7a538e8eae3d9be5eb55c20e",
+   "sha256": "1ff2qmgaxg3pfnb7avbbnqsmy3bl7spvx0g4dcdbmnlxvc2f0d5n"
   }
  },
  {
@@ -29529,14 +29617,14 @@
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20230328,
-    1813
+    20230420,
+    1929
    ],
    "deps": [
     "compat"
    ],
-   "commit": "846b3fd311d06dd0f9aa20f133907ae10855c9ae",
-   "sha256": "18kyh2pfzyvy3nx60wln255x1qqbncr4hlnjq7fd82aklghcdjc6"
+   "commit": "c914efe881df2bc6a2bd35cc7ee975d3e9d4a418",
+   "sha256": "1l288w27wav0r71hprqi74r77042d1fx3p1zmi05vl6z6230h48b"
   },
   "stable": {
    "version": [
@@ -29734,28 +29822,28 @@
   "url": "https://git.savannah.gnu.org/git/emms.git",
   "unstable": {
    "version": [
-    20230329,
-    2020
+    20230421,
+    1501
    ],
    "deps": [
     "cl-lib",
     "nadvice",
     "seq"
    ],
-   "commit": "0f4bd0c551b6ec1debfa834464f28030ce9c287b",
-   "sha256": "1mlvpfm3phmcfna1jnmpjw3q0dxa6ah1dwbarjmgqq15rrjs1841"
+   "commit": "ff7221a367d326d023db523c2602969206d6027a",
+   "sha256": "1bjgh035yq3g6hnm2mh45k4x170a4bmz6lc635chigckbfncqh67"
   },
   "stable": {
    "version": [
-    14
+    15
    ],
    "deps": [
     "cl-lib",
     "nadvice",
     "seq"
    ],
-   "commit": "ecd49294fdec8c7741a342acaf89cd408f0abf13",
-   "sha256": "08wlrylv486pr8jyc3837qhlxck2hrjrywmlacmhshgha4w8sdxc"
+   "commit": "0f4bd0c551b6ec1debfa834464f28030ce9c287b",
+   "sha256": "1mlvpfm3phmcfna1jnmpjw3q0dxa6ah1dwbarjmgqq15rrjs1841"
   }
  },
  {
@@ -30130,14 +30218,14 @@
   "repo": "isamert/empv.el",
   "unstable": {
    "version": [
-    20230330,
-    1856
+    20230409,
+    2130
    ],
    "deps": [
     "s"
    ],
-   "commit": "530a37cc0eafe13053c7ba02c3b0c3fb6b3b5a1b",
-   "sha256": "1k5siakgglpsfqdismm0hida32h91f14kgxs17g2jq9bvnqgg8wj"
+   "commit": "af7def9dbb0156b2ec4e75c71ca29792b112768f",
+   "sha256": "1k1bsy2wjwrmcs60gbx0aprl5fr2v4sibm5djpfw2mjn1b4k5fpv"
   },
   "stable": {
    "version": [
@@ -30390,6 +30478,40 @@
    "sha256": "1in4wbwkxn8qfcsfjbczzk73z74w4ixlml61wk666dw0kpscgbs5"
   }
  },
+ {
+  "ename": "environ",
+  "commit": "c12d6b141d8fba94d5e28f2947feb11b811d63b6",
+  "sha256": "0cndqj1blcrvc8dsv384mzsz459dqsqhc1li6vxgwqcbwlh4jcsv",
+  "fetcher": "github",
+  "repo": "cfclrk/environ",
+  "unstable": {
+   "version": [
+    20230409,
+    2033
+   ],
+   "deps": [
+    "dash",
+    "f",
+    "s"
+   ],
+   "commit": "8d48e206f72471c376bc874e1583661f651bccaa",
+   "sha256": "1hwl14p1x6s1dhf8wc512qq8kw8mh597sr6y8kniiykd7pifiqg2"
+  },
+  "stable": {
+   "version": [
+    0,
+    0,
+    1
+   ],
+   "deps": [
+    "dash",
+    "f",
+    "s"
+   ],
+   "commit": "03e367b8887713be2662ede872bb9bb300bd7bbb",
+   "sha256": "0yc52a4agdmdifpn9xz5zcqy1cixxzp3akz2xh77n06dn5wx9b2c"
+  }
+ },
  {
   "ename": "envrc",
   "commit": "f66883b0d6a49decde7d438d9d4bdfa107a3554e",
@@ -30411,14 +30533,14 @@
   "stable": {
    "version": [
     0,
-    4
+    5
    ],
    "deps": [
     "inheritenv",
     "seq"
    ],
-   "commit": "8a9a142cf9d35e62a70d9d100a946f78fe0b066a",
-   "sha256": "0nqqx4qlw75lmbn0v927sg3xyjkk86ihw1q3rdbbn59va41grds4"
+   "commit": "1954e8c0b5c8440ea9852eeb7c046a677fa544f6",
+   "sha256": "0vjk8k5k9xsngk50nf611c4j0bikqn9l1y3m35s8y3knwqw22ii0"
   }
  },
  {
@@ -30543,8 +30665,8 @@
   "repo": "emacscollective/epkg",
   "unstable": {
    "version": [
-    20230312,
-    1644
+    20230410,
+    1928
    ],
    "deps": [
     "closql",
@@ -30552,8 +30674,8 @@
     "emacsql",
     "llama"
    ],
-   "commit": "e2021f6cff73902bec79b19c492ea2c5930cdc50",
-   "sha256": "0g1bfi9gr9zxj75bbdm82bzbfax1xv7za67qp9pbwsdgad2pkhpq"
+   "commit": "c5a29ca7cb816f94153efe3d9c48ab2b566f7506",
+   "sha256": "0qkqjn64b6p6r2famj17r1zqdya4dm46lcvkphjqhipla6cmrl67"
   },
   "stable": {
    "version": [
@@ -31254,21 +31376,21 @@
   "repo": "erlang/otp",
   "unstable": {
    "version": [
-    20230322,
-    848
+    20230412,
+    849
    ],
-   "commit": "dac89a6acc1a93a615930ca18f1dbf4e9323b038",
-   "sha256": "1xqzdqniv6af7cajd3agnqdi12n4fy644p8z07k7r24cp1lz7y03"
+   "commit": "1f897adc9df5e0de5d5a85633a8629a7e45ddeab",
+   "sha256": "00f11psvhvlrhx5p160dzix5kq5af8yqrixq2npc4dsgmv7wwlmi"
   },
   "stable": {
    "version": [
     26,
     0,
     -1,
-    2
+    3
    ],
-   "commit": "dac89a6acc1a93a615930ca18f1dbf4e9323b038",
-   "sha256": "1xqzdqniv6af7cajd3agnqdi12n4fy644p8z07k7r24cp1lz7y03"
+   "commit": "1f897adc9df5e0de5d5a85633a8629a7e45ddeab",
+   "sha256": "00f11psvhvlrhx5p160dzix5kq5af8yqrixq2npc4dsgmv7wwlmi"
   }
  },
  {
@@ -31870,19 +31992,19 @@
   "repo": "akreisher/eshell-syntax-highlighting",
   "unstable": {
    "version": [
-    20220816,
-    2017
+    20230409,
+    655
    ],
-   "commit": "1ba39a9ffb2298cd716a4314cf3f369028c7bafe",
-   "sha256": "0w2f5a9cxa365hcc92c24b3kq5dwry3prig57jgnicwmjn5nkqlz"
+   "commit": "f38768bb3b557e884fdcc624daa3bce151279e0b",
+   "sha256": "147zas23irsx3d9f8cw6kqp3baavc73ab43phx1f46cykdg91qij"
   },
   "stable": {
    "version": [
     0,
-    3
+    4
    ],
-   "commit": "6dc15347a88e019e283fd98ec9e3ddd34d210b5c",
-   "sha256": "1fb9aa85a3hx1rcmv71j6sc3y278452p1y4dabpwy07avb6apd0p"
+   "commit": "0ac5259d497a9794e147d2b9dc23edf5bc844e3c",
+   "sha256": "1ib46fs70grx7rmw45i817v1dyvcj0b8xdmndvaz7papiimf6vrj"
   }
  },
  {
@@ -32213,11 +32335,11 @@
   "repo": "emacs-ess/ESS",
   "unstable": {
    "version": [
-    20230402,
-    42
+    20230419,
+    1527
    ],
-   "commit": "5857bb020a208c1f4c244a51a1a85bf0ed5c0c31",
-   "sha256": "0ir1abyn5nri26s3i1gqp6i8wyz0qhk6bzzhmy29sl6v63ajna51"
+   "commit": "5c4ae91cefa5c56fd13b204a9a996825af836a67",
+   "sha256": "0riv971cblala39kh5zz69833nh4ngpqdiz5ci7hjgyq8qcimgp3"
   },
   "stable": {
    "version": [
@@ -32846,15 +32968,15 @@
   "repo": "emacs-evil/evil",
   "unstable": {
    "version": [
-    20230322,
-    1818
+    20230421,
+    1417
    ],
    "deps": [
     "cl-lib",
     "goto-chg"
    ],
-   "commit": "c61bc34b40f1f0605a999e874e837d1e8bda85af",
-   "sha256": "0bj3q800dxvqhqqvc8srwlq9gk2lwg3a8wkxk6gcibdf506ybk3l"
+   "commit": "23a20e364cb151d73373d886355508cb8a0d4539",
+   "sha256": "1ac3a0s9s0dbbs2hkabzrzi34r7sdkiwnc80gw41sllp65cccivs"
   },
   "stable": {
    "version": [
@@ -33047,15 +33169,15 @@
   "repo": "emacs-evil/evil-collection",
   "unstable": {
    "version": [
-    20230312,
-    2309
+    20230420,
+    1435
    ],
    "deps": [
     "annalist",
     "evil"
    ],
-   "commit": "d9a70ef21942c208094acf1e5c65d7f8f0016aca",
-   "sha256": "04zhli26w1czi1imjhcnarvl1czi84pk5fv5pxhi3sa8mp4qacxw"
+   "commit": "5092f5e04cfd0a31b1c5c46cb6b792a9e917c728",
+   "sha256": "05zn8al50vixkbvrq1sr4hmx74d7rbsdljfx3s0jydqnq168kwha"
   },
   "stable": {
    "version": [
@@ -34585,8 +34707,8 @@
   "repo": "ethan-leba/tree-edit",
   "unstable": {
    "version": [
-    20220425,
-    2355
+    20230419,
+    1753
    ],
    "deps": [
     "avy",
@@ -34595,8 +34717,8 @@
     "tree-edit",
     "tree-sitter"
    ],
-   "commit": "eafee31ca4f532a9dbee326d3ec3bdd1e997223b",
-   "sha256": "1p8ghpj83smh1bh38ydhlpyaxfdx0f83wp4sdgzv3zxdfydmb4n9"
+   "commit": "96631e26d96645172934011abb2a53ab1e5861d4",
+   "sha256": "12cihsgqwim2r7hyl5l3b5n3malnkmh26scf6d7bydpvd66d4ml2"
   }
  },
  {
@@ -35166,15 +35288,15 @@
   "repo": "md-arif-shaikh/expenses",
   "unstable": {
    "version": [
-    20220318,
-    842
+    20230421,
+    1053
    ],
    "deps": [
     "dash",
     "ht"
    ],
-   "commit": "e668666770858e92de83d8217c7e384de3ba1e34",
-   "sha256": "0hlm8c1sif4z8fl6k9k9akc26nzxby792ca6wkrqxcjsc65a65zv"
+   "commit": "00ba02d567b060688160df5d16ff055332c0d106",
+   "sha256": "1c8gmbbhpmv7wifjn3mmc3z1v4njp834vwp3hyp3gx4czan87r98"
   },
   "stable": {
    "version": [
@@ -36342,11 +36464,11 @@
   "repo": "technomancy/fennel-mode",
   "unstable": {
    "version": [
-    20230215,
-    1641
+    20230417,
+    1408
    ],
-   "commit": "52da9715b0d046597cb322d3a98cb27ae6e5719e",
-   "sha256": "1vkzgmxmghbsb7mk0dc3cl07f7isvbgc36vw7v16rmfr1av3z1lz"
+   "commit": "f351462ff9515abf9fbe08276c33006f8774cd29",
+   "sha256": "0hj9fx8lmsrvpnmb6zagkqic9l8w89l4faa7d2lgnicz10pa7h5r"
   },
   "stable": {
    "version": [
@@ -37186,8 +37308,8 @@
   "repo": "rolandwalker/fixmee",
   "unstable": {
    "version": [
-    20150223,
-    1355
+    20230415,
+    2027
    ],
    "deps": [
     "back-button",
@@ -37197,8 +37319,8 @@
     "string-utils",
     "tabulated-list"
    ],
-   "commit": "1b8b3460f1e3c3c1784b2a63fb9f4fb3bb4dc084",
-   "sha256": "1x4k8890pzdcizzl0p6v96ylrx5xid9ykgrmggx0b3y0gx0vhwic"
+   "commit": "54500aaa8ae019034dc170af33f43465f5f03123",
+   "sha256": "1cm5y6cjs561w3yq0bawnn2f524kk9w485dad9ap3088rrgv89qm"
   },
   "stable": {
    "version": [
@@ -37393,11 +37515,11 @@
   "repo": "nylar/fleetish-emacs-theme",
   "unstable": {
    "version": [
-    20230325,
-    1938
+    20230407,
+    1438
    ],
-   "commit": "4e6747500af3e8b1ae4bc4986a86ff57d82c9103",
-   "sha256": "10i7q7v0772a7d6y61x7c273qb7r30k9vsg7dc3yrw7wmpkz4s1d"
+   "commit": "482513562b6691c7f3440b62a31033d22378ed96",
+   "sha256": "1svfj3z9kiyw6743p18h4116wzzv23lwjaksrfbdlcy856akigbm"
   }
  },
  {
@@ -37864,14 +37986,14 @@
   "repo": "leotaku/flycheck-aspell",
   "unstable": {
    "version": [
-    20220411,
-    826
+    20230408,
+    957
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "5ec0f9b28b1d86eec192b23bc24d9a33dfe51882",
-   "sha256": "02qv8gxlnasak87gggfg1643m5281fzjh4snpq1gjwyv6biqlldz"
+   "commit": "45cd22c52b676abbdf405d9fe16b7073b954ed77",
+   "sha256": "0b4758l06sy9lp9knvcgz9gy283rsf0g2m3qgpg3aya8bnja14dr"
   }
  },
  {
@@ -38881,15 +39003,15 @@
   "repo": "flatwhatson/flycheck-guile",
   "unstable": {
    "version": [
-    20230322,
-    1348
+    20230405,
+    1154
    ],
    "deps": [
     "flycheck",
     "geiser"
    ],
-   "commit": "16c869ec2212dfaeb98f31710667199e4d702515",
-   "sha256": "18rkkc7zdcdqp8zlpz6n4zhqky0svacf03arqw0b1whb62p44j9r"
+   "commit": "dd7bbdc48fd21cf8d270c913c56cd580f8ec3d03",
+   "sha256": "1klmd62hqfh7ajjm95vnib4hihgc1i79nsqmpwvg3l4i2cnrwx7x"
   },
   "stable": {
    "version": [
@@ -39653,28 +39775,28 @@
   "repo": "emacs-php/phpstan.el",
   "unstable": {
    "version": [
-    20230330,
-    115
+    20230417,
+    1142
    ],
    "deps": [
     "flycheck",
     "phpstan"
    ],
-   "commit": "864e8faefc9cc351ec566b2b332438e54c1568a1",
-   "sha256": "0qgnrdk32zkfssd9wv6y6z034i47jdw0xmn7s2kyja1m622dckzv"
+   "commit": "2dc25cb2f3d83484ea0eb063c9ffca8148828a2b",
+   "sha256": "0drsp230nxs336zzfy8gjr7r3p7m8w9rp4ih1zjwarzl1svpp7yp"
   },
   "stable": {
    "version": [
     0,
-    6,
-    0
+    7,
+    2
    ],
    "deps": [
     "flycheck",
     "phpstan"
    ],
-   "commit": "0869b152f82a76138daa53e953285936b9d558bd",
-   "sha256": "1xm5i658pf1lb4bfpy6zy5msanhia8r9j7v7rx72amkksja3hwnj"
+   "commit": "2dc25cb2f3d83484ea0eb063c9ffca8148828a2b",
+   "sha256": "0drsp230nxs336zzfy8gjr7r3p7m8w9rp4ih1zjwarzl1svpp7yp"
   }
  },
  {
@@ -40492,11 +40614,11 @@
   "repo": "leotaku/flycheck-aspell",
   "unstable": {
    "version": [
-    20230107,
-    748
+    20230408,
+    957
    ],
-   "commit": "1c7fb66f6cb325ee1123094263a8def9bc071768",
-   "sha256": "0wh2n3bb4l13qqbrdihrwrwlcil80kv0nkpripj1jw89gnvgrnfz"
+   "commit": "45cd22c52b676abbdf405d9fe16b7073b954ed77",
+   "sha256": "0b4758l06sy9lp9knvcgz9gy283rsf0g2m3qgpg3aya8bnja14dr"
   }
  },
  {
@@ -40536,15 +40658,15 @@
   "repo": "mohkale/flymake-collection",
   "unstable": {
    "version": [
-    20230311,
-    1746
+    20230420,
+    849
    ],
    "deps": [
     "flymake",
     "let-alist"
    ],
-   "commit": "0dc266c443bb9553f529a848c20a2b4c00cec649",
-   "sha256": "03dw79yza3q8jhn9zl3l3ryqkqcbli23zxjq0dp1flbv959b4fna"
+   "commit": "16a41c45ea1837b96425dcb906b9209611e21280",
+   "sha256": "1n00ma1vz7nmg795mn0hfbds24csc2m0a5ymj7ysbpd6y4pmicgy"
   },
   "stable": {
    "version": [
@@ -41358,26 +41480,26 @@
   "repo": "emacs-php/phpstan.el",
   "unstable": {
    "version": [
-    20210714,
-    1805
+    20230417,
+    1142
    ],
    "deps": [
     "phpstan"
    ],
-   "commit": "0869b152f82a76138daa53e953285936b9d558bd",
-   "sha256": "1xm5i658pf1lb4bfpy6zy5msanhia8r9j7v7rx72amkksja3hwnj"
+   "commit": "2dc25cb2f3d83484ea0eb063c9ffca8148828a2b",
+   "sha256": "0drsp230nxs336zzfy8gjr7r3p7m8w9rp4ih1zjwarzl1svpp7yp"
   },
   "stable": {
    "version": [
     0,
-    6,
-    0
+    7,
+    2
    ],
    "deps": [
     "phpstan"
    ],
-   "commit": "0869b152f82a76138daa53e953285936b9d558bd",
-   "sha256": "1xm5i658pf1lb4bfpy6zy5msanhia8r9j7v7rx72amkksja3hwnj"
+   "commit": "2dc25cb2f3d83484ea0eb063c9ffca8148828a2b",
+   "sha256": "0drsp230nxs336zzfy8gjr7r3p7m8w9rp4ih1zjwarzl1svpp7yp"
   }
  },
  {
@@ -42446,8 +42568,8 @@
   "repo": "magit/forge",
   "unstable": {
    "version": [
-    20230326,
-    2058
+    20230410,
+    1927
    ],
    "deps": [
     "closql",
@@ -42461,8 +42583,8 @@
     "transient",
     "yaml"
    ],
-   "commit": "422881e552afd9df15e591dbf52aa36e2d481758",
-   "sha256": "1zcg8rxndr684l23cm913py3a07s7v6jmbprzfg1pyifkr559njg"
+   "commit": "4dfbc3a0ca80101c7a3763df518485bd8106805f",
+   "sha256": "1vs8q0rcgw88frxhcj7p1s53ccrpqk8n8k58zizbicpc31x0rr2y"
   },
   "stable": {
    "version": [
@@ -42662,14 +42784,14 @@
   "repo": "rnkn/fountain-mode",
   "unstable": {
    "version": [
-    20221225,
-    1016
+    20230421,
+    909
    ],
    "deps": [
     "seq"
    ],
-   "commit": "bfbd41a126f12abb4c0f279b087816d7dd483ff9",
-   "sha256": "1i9x3jd0phrm4a1jgngpvnmjs5j3y4sfy5yzjv5wwbcp9b8hmidl"
+   "commit": "9b132767e209a558eed57206297c8a11e5eb1e98",
+   "sha256": "0rkbr0f1lj9vqbcmwbppax0592wlb97s9pqhkk1a3nz67gcr1wak"
   },
   "stable": {
    "version": [
@@ -43108,11 +43230,11 @@
   "repo": "pdo/frimacs",
   "unstable": {
    "version": [
-    20221127,
-    910
+    20230409,
+    1041
    ],
-   "commit": "2aa343d743e70fa90ae06927fa2c7dabeca04fa2",
-   "sha256": "1rvhxyzljpdv4h1mwi767jyz4ql61806vq6q9681ixvm9jzxs8p4"
+   "commit": "dfba4a1ca94b5f1d29659c3f786647dcdc315672",
+   "sha256": "1gfr8mrgsyqi010fldg30lwb6wkpr1x8ashbqmshdp1m5fyza2jr"
   }
  },
  {
@@ -43666,11 +43788,11 @@
   "repo": "bling/fzf.el",
   "unstable": {
    "version": [
-    20230224,
-    1236
+    20230403,
+    1304
    ],
-   "commit": "f90ee73f9427ddce396fdca93a5be1ea04e56a1b",
-   "sha256": "1zyqwd81mpc0xy63s5rkbj8r33ljd0i8bz2iqd5j7a7y26ym9r5z"
+   "commit": "3a55b983921c620fb5a2cc811f42aa4daaad8266",
+   "sha256": "1apf2w783gadbl93il6hwidwadnkw5wlkyby29gz3x1rg6v42x8h"
   },
   "stable": {
    "version": [
@@ -43723,11 +43845,11 @@
   "repo": "ShiroTakeda/gams-mode",
   "unstable": {
    "version": [
-    20230214,
-    1359
+    20230413,
+    1331
    ],
-   "commit": "a50a290e5559e9f099e2bbbcecacac9e484ef4d9",
-   "sha256": "0k1icyhyqa71d651vdb8mb9vg37nx50l3xs13whv3mq1kcbp0hxp"
+   "commit": "246c0bea5764e5d9d5607a1f76b4602109e66ba9",
+   "sha256": "0lmvblx5lwxlsxp6nnp7b64wsdlzf83pv49dx8316wakaid1f5yl"
   },
   "stable": {
    "version": [
@@ -43830,11 +43952,11 @@
   "repo": "godotengine/emacs-gdscript-mode",
   "unstable": {
    "version": [
-    20220721,
-    547
+    20230421,
+    620
    ],
-   "commit": "d392e8aa7e7c6dd79ce52fb55d78f7acfa443194",
-   "sha256": "1zwhcqh3zvblmqz7ipm8r4n4qs4rv1myv3xbg5fm4axba46hpa5y"
+   "commit": "30c4d48f81d5e52e8667cc10780e4af743e27f96",
+   "sha256": "1h7wjif5d9xg4w7s3b5kxa6ldirjl5ybg6n9qwq2ywahgl0pw5ql"
   },
   "stable": {
    "version": [
@@ -45386,11 +45508,11 @@
   "repo": "sshaw/git-link",
   "unstable": {
    "version": [
-    20230216,
-    300
+    20230420,
+    48
    ],
-   "commit": "d3ba912079e0ca5fd727b1f617791c6ae1e0da82",
-   "sha256": "14czzi9gi1zms1nnpjabn4b7cyahjj0xz8y4jxr6pn6gp20zzp0n"
+   "commit": "1727e9b7ec41a234a2cc14151b9ffd9c1c4f4b14",
+   "sha256": "075r2y8kip0kilhnszs1mfrn9rhrbcnffqlpy1h72qr9mxhyql65"
   },
   "stable": {
    "version": [
@@ -45524,14 +45646,14 @@
   "repo": "pidu/git-timemachine",
   "unstable": {
    "version": [
-    20221109,
-    2051
+    20230413,
+    620
    ],
    "deps": [
     "transient"
    ],
-   "commit": "d8ffd0d7cc4ab3dd7de494c9ea36dfd99e2744fa",
-   "sha256": "1vg29wwzpkd5qf3z2xsl34cfmyh1gq7pf2nz335ln5nfkzz4jnbc"
+   "commit": "13769fb603ae88c64566529eae4525ce88026e86",
+   "sha256": "0d1aj9xhcyksg115xl2yw0rd62hp53ig06y54jvii1l8vavb94jy"
   },
   "stable": {
    "version": [
@@ -47449,7 +47571,7 @@
     20230304,
     644
    ],
-   "commit": "cb8002277d44c6b548f7e924fa1715706b5f986a",
+   "commit": "dd3b2cecd861aa49d0053d79a7109db8baddc6bb",
    "sha256": "1ca7pcvfzl69qc1zsvx2ifz2za88hb79vvckaw924pxqzabrcix9"
   },
   "stable": {
@@ -47457,7 +47579,7 @@
     0,
     4
    ],
-   "commit": "923d117ab399a0598a496d3fab84188c6f460dae",
+   "commit": "c12fe8552259e8c8d4e41fd83ce444a94e17f5da",
    "sha256": "1bhfd41x3i2gabvf50pdpmnvcdqg69ygslyjcg7jvf486b44gvfk"
   }
  },
@@ -47532,11 +47654,11 @@
   "repo": "minad/goggles",
   "unstable": {
    "version": [
-    20230218,
-    1710
+    20230410,
+    1751
    ],
-   "commit": "b715ff51e4b80c3c5487e7be6deadb1bb1497af6",
-   "sha256": "0crll7r1qzpipimrahbfgk31f6rys58gzsbiwi65l0gqw49699sx"
+   "commit": "1bb04b55286dd6cb066d9609f228fc62817dbf56",
+   "sha256": "0wwpnya280wajzlxnxk2rpiaf3knjzagnvjkm5dd437qy8ccwm6l"
   },
   "stable": {
    "version": [
@@ -47996,11 +48118,11 @@
   "repo": "gitmux/goto-last-point",
   "unstable": {
    "version": [
-    20230324,
-    155
+    20230406,
+    1822
    ],
-   "commit": "0b52576832c2393b161fe4ecb6d6871cd5d71667",
-   "sha256": "1rqcfj57qfrwp0959ga0k83a92bh8fh7iz3dpgzn0rnq25y35sn6"
+   "commit": "2ad8ff095bc34b433803c824ec4f500ff51cd1b2",
+   "sha256": "177iymqn2qka15f66fv6na1cmk0lgwjsgwsfdraw2b23x4zxhg2k"
   }
  },
  {
@@ -48149,26 +48271,26 @@
   "repo": "karthink/gptel",
   "unstable": {
    "version": [
-    20230401,
-    237
+    20230413,
+    602
    ],
    "deps": [
     "transient"
    ],
-   "commit": "f7ba368c38e0a8d9a67f7cf158741b41288a2cb9",
-   "sha256": "19kym1g9qfvvrxb3b7k66g0rww81y7855jmr7cf1lwpgsccllbg6"
+   "commit": "a5be53d5e3733ed48023e4862b59ac12fa98be07",
+   "sha256": "1ymqx9m6ypxdqcc9y3d90ibs3d2n6lb9dg7fn7q30lz6qa5nsc94"
   },
   "stable": {
    "version": [
     0,
-    2,
+    3,
     5
    ],
    "deps": [
     "transient"
    ],
-   "commit": "1c07a94e18a914ae69ea0061f81fda4bba29afd5",
-   "sha256": "190nrxf6nqmfrsza3vyc51f02hw10wzydi45phkswydjkgsllkmp"
+   "commit": "a5be53d5e3733ed48023e4862b59ac12fa98be07",
+   "sha256": "1ymqx9m6ypxdqcc9y3d90ibs3d2n6lb9dg7fn7q30lz6qa5nsc94"
   }
  },
  {
@@ -48495,11 +48617,11 @@
   "repo": "davazp/graphql-mode",
   "unstable": {
    "version": [
-    20220716,
-    827
+    20230411,
+    1943
    ],
-   "commit": "92136cf9b5a4dcd8c202c8dba9064b497776d2f7",
-   "sha256": "0df2lsvmxzkpma3crw3y421divkmx8kr2lpx3066ihqwblphr6mi"
+   "commit": "0ad4ae0160cabad46109dfbb394297a185eb2525",
+   "sha256": "1cqyhdchnbkj2pdyw22g9vzp19wpgkmai1c8waazy506v8i1aakp"
   }
  },
  {
@@ -48711,11 +48833,11 @@
   "repo": "gugod/grey-paper-theme",
   "unstable": {
    "version": [
-    20220811,
-    2301
+    20230415,
+    1115
    ],
-   "commit": "760e8d26f5b2aeaa56b91bf435e42b1e5d6f69d7",
-   "sha256": "0wlf35yxd04xfjyyq2xp7bw6bqqz9l8b5cgq897rknjglwk867py"
+   "commit": "4e5b8a31f586e2aa5c5d9bd939f0f518d919522e",
+   "sha256": "13vnl4gm1id1r30wdn91czj24m12zq3nkzs2a4i7p5g8r2pvygdl"
   }
  },
  {
@@ -49465,11 +49587,11 @@
   "repo": "clarete/hackernews.el",
   "unstable": {
    "version": [
-    20210226,
-    1226
+    20230127,
+    1918
    ],
-   "commit": "cea521750eddb3a70ccd38789d12b09bbdc7e906",
-   "sha256": "0mc9v8az97kap11f8np55xkbrl4mbiy6jfg76jaagkdsfizqpx5a"
+   "commit": "dcb312194b60e9841a63455ba893d60856099c79",
+   "sha256": "1ga427kv77m5wr5pyjzag1mjqcyk2qh9avzn7qfmpdmfjrlrqhyb"
   },
   "stable": {
    "version": [
@@ -50237,15 +50359,15 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20230401,
-    441
+    20230419,
+    650
    ],
    "deps": [
     "helm-core",
     "popup"
    ],
-   "commit": "88ae058c9763d66f820f3613e522aebbaa1d7a05",
-   "sha256": "1k9y0vsmnfk48nal2z1s8jspgsq5rghhsqfkiwpf84pq37zq4jhn"
+   "commit": "b2d0738bab027748e97a54a8cb465ed73f180631",
+   "sha256": "1i8vs6g72garqmla1p9dhybxlad3ld1xxjk9cycw51q3rahv9mrc"
   },
   "stable": {
    "version": [
@@ -50359,24 +50481,6 @@
    "sha256": "0ml9yp3qaiwn7iixyxvsj3fxn7gw913qxisr47df57q4ka912law"
   }
  },
- {
-  "ename": "helm-ag-r",
-  "commit": "ad320d60e2c95881f31628c19ad3b9ece7e3d165",
-  "sha256": "00z4xg144axzha993iv3ci3wpsh4rbdbff9ywapfa19j4q76fb72",
-  "fetcher": "github",
-  "repo": "yuutayamada/helm-ag-r",
-  "unstable": {
-   "version": [
-    20131123,
-    1531
-   ],
-   "deps": [
-    "helm"
-   ],
-   "commit": "67de4ebafe9b088db950eefa5ef590a6d78b4ac8",
-   "sha256": "1rifdkhzvf7xd2npban0i8v3rjcji69063dw9rs1d32w4n7fzlfa"
-  }
- },
  {
   "ename": "helm-apt",
   "commit": "5d3fec3e22c66091f0f71c2c9916755006b290f4",
@@ -51019,21 +51123,6 @@
    "sha256": "015b8zxh91ljhqvn6z43gy08di54xcw9skw0i7frj3d7gk984qhl"
   }
  },
- {
-  "ename": "helm-cmd-t",
-  "commit": "7fabdb05de9b8ec18a3a566f99688b50443b6b44",
-  "sha256": "1w870ldq029wgicgv4cqm31zw2i8vkap3m9hsr9d0i3gv2virnc6",
-  "fetcher": "github",
-  "repo": "emacs-helm/helm-cmd-t",
-  "unstable": {
-   "version": [
-    20170125,
-    1459
-   ],
-   "commit": "7fa3d4a9f7271512e54c5de999079b27c9eec6bf",
-   "sha256": "06jdvkgnmwrgsdh9y2bwzdng7hy4331v3lh11jvdy4704w4khmak"
-  }
- },
  {
   "ename": "helm-codesearch",
   "commit": "0a992824e46a4170e2f0915f7a507fcb8a9ef0a6",
@@ -51415,27 +51504,6 @@
    "sha256": "14sifdrfg8ydvi9mj8qm2bfphbffglxrkb5ky4q5b3j96bn8v110"
   }
  },
- {
-  "ename": "helm-dirset",
-  "commit": "855ea20024b606314f8590129259747cac0bcc97",
-  "sha256": "1bwgv1pm047xafidq23mdqj3sdc5bvqlw74s80dj88ybp3vrpvlk",
-  "fetcher": "github",
-  "repo": "k1LoW/helm-dirset",
-  "unstable": {
-   "version": [
-    20151209,
-    12
-   ],
-   "deps": [
-    "cl-lib",
-    "f",
-    "helm",
-    "s"
-   ],
-   "commit": "eb30810cd26e1ee73d84a863e6b2667700e9aead",
-   "sha256": "183vj5yi575aqkak19hl8k4mw38r0ki9p1fnpa8nny2srjyy34yb"
-  }
- },
  {
   "ename": "helm-dogears",
   "commit": "2a551c7b122dbaca845a0bc0a86137b37521c59e",
@@ -52070,24 +52138,6 @@
    "sha256": "1z5q47sly41amjiq5wcvdxf8slhl8wd24crgzpbn6m3lw2jk420r"
   }
  },
- {
-  "ename": "helm-git-files",
-  "commit": "23bfa0b94f242f9da06366b4aefdf6ece72561e7",
-  "sha256": "02109r956nc1dmqh4v082vkr9wdixh03xhl7icwkzl7ipr5453s6",
-  "fetcher": "github",
-  "repo": "kenbeese/helm-git-files",
-  "unstable": {
-   "version": [
-    20141212,
-    1317
-   ],
-   "deps": [
-    "helm"
-   ],
-   "commit": "43193960774069369ac6964bbf7c026900206fa8",
-   "sha256": "157b525h0kiaknn12fsw67fg26lzb20apx8sssmvlcicqcd51iaw"
-  }
- },
  {
   "ename": "helm-git-grep",
   "commit": "338d28c3fe201a7b2f15793be6d540f44819f4d8",
@@ -52461,16 +52511,16 @@
   "repo": "yyoncho/helm-icons",
   "unstable": {
    "version": [
-    20210330,
-    1216
+    20230412,
+    1425
    ],
    "deps": [
     "dash",
     "f",
     "treemacs"
    ],
-   "commit": "8d2f5e705c8b78a390677cf242024739c932fc95",
-   "sha256": "0q220a0knzmm2xk7hjcz6wkdk39ni2qndvnnsrc2vg04r5k12lm7"
+   "commit": "9c816279b1a4206b42a71f41de080a0a306b5cc2",
+   "sha256": "1zhhmcjsqq9i3r0zwj7azwkrdwj1h1rs2bh2xdwrym27y3af8l95"
   }
  },
  {
@@ -52773,14 +52823,14 @@
   "repo": "emacs-helm/helm-ls-git",
   "unstable": {
    "version": [
-    20221118,
-    503
+    20230408,
+    1726
    ],
    "deps": [
     "helm"
    ],
-   "commit": "c5893f0cd92b20dcdcd5dc89d9ba6200a95c3f80",
-   "sha256": "0lh7xm295z6fahymxa16jb49pnb8d4fklilbvza8ckbnh422ga31"
+   "commit": "3d11ec67b00f0e37c982ce6c2f3847b1b0959ce8",
+   "sha256": "1n3l51anrn2bqx1chk5zas48ddgxywfiyqg0l0vsjva6kbbv0lqd"
   },
   "stable": {
    "version": [
@@ -53043,14 +53093,14 @@
   "repo": "emacs-helm/helm-mu",
   "unstable": {
    "version": [
-    20230102,
-    1148
+    20230408,
+    2126
    ],
    "deps": [
     "helm"
    ],
-   "commit": "2422f57ed40d998ac6f085f93b24223c91cefaf7",
-   "sha256": "1j6avadq1jn5bib1nr8sj08qn4f67psb39jdcn314n6r84xf4gam"
+   "commit": "d3c23b63281ae7d1be7bd6ac0ea66dd0739deed3",
+   "sha256": "08d5i50nm651ak0kng420s8abl7gx7l0dgzr2a3hakyds06c5vgv"
   }
  },
  {
@@ -53815,25 +53865,6 @@
    "sha256": "1gpy6jc932p4yiyglnwylriw3jk2f4bs7rrxbwc0z9xzjzzn4qnz"
   }
  },
- {
-  "ename": "helm-rb",
-  "commit": "7ba8e94755f5a96881bbf4c4ffbff67bec9b804a",
-  "sha256": "14pkrj1rpi2ihpb7c1hx6xwzvc1x7l41lwr9znp5vn7z93i034fr",
-  "fetcher": "github",
-  "repo": "yuutayamada/helm-rb",
-  "unstable": {
-   "version": [
-    20131123,
-    1639
-   ],
-   "deps": [
-    "helm",
-    "helm-ag-r"
-   ],
-   "commit": "4949d646420a9849af234dacdd8eb34a77c662fd",
-   "sha256": "1b74jsr28ldz80mrqz3d1bmykpcprdbhf3fzhc0awd5i5xdnfaid"
-  }
- },
  {
   "ename": "helm-rdefs",
   "commit": "e1c7a20847513dc1153d54a3a700bc120f71dc6b",
@@ -55008,8 +55039,8 @@
   "repo": "Wilfred/helpful",
   "unstable": {
    "version": [
-    20230323,
-    414
+    20230419,
+    406
    ],
    "deps": [
     "dash",
@@ -55017,8 +55048,8 @@
     "f",
     "s"
    ],
-   "commit": "e9ec6fc2ae10db2b9b59ed656021845d11881a0a",
-   "sha256": "1ysx4lwfiji998799ain0zfrcwbqqvaj1pi4dy0mzghwl636pn1l"
+   "commit": "8893e4ba49e4447b41ee08d93e58c23e07bc7514",
+   "sha256": "1ip8586rgwy12xr5yw3gjmdqs2hccz3bwp0smd40b82islq53jrl"
   },
   "stable": {
    "version": [
@@ -55461,11 +55492,11 @@
   "repo": "alphapapa/highlight-function-calls",
   "unstable": {
    "version": [
-    20170908,
-    500
+    20230416,
+    445
    ],
-   "commit": "f7a1eaf95fc64cc0db4d0567f9ff79ec4ae04787",
-   "sha256": "1gbj1awjp69352a5p49ldimvij5mj8cngjp2sh45qw1cm5dpq653"
+   "commit": "e2ed2da188aea5879b59ffffefdc5eca10e7ba83",
+   "sha256": "11i7ni7m6r08ziq9mk6r9wr5l1ky1yw30hpid6yk31sviik06jkz"
   }
  },
  {
@@ -56280,14 +56311,11 @@
   "repo": "emacs-pe/honcho.el",
   "unstable": {
    "version": [
-    20190623,
-    2120
-   ],
-   "deps": [
-    "sudo-edit"
+    20230224,
+    420
    ],
-   "commit": "d5e6206dd23ff9305d976c52845c750a064aca4b",
-   "sha256": "0nh8n9rbd640rjpb3qz1mq3mgwj4dw5m98v4xypxpd954pr90afc"
+   "commit": "95846309c6a4ce45f29f215d43847beb510b6aca",
+   "sha256": "1ixwhf6an3jpdpg8my2i5g9yhbkpx1d2hnhp0ca46ys431zc1nyy"
   }
  },
  {
@@ -57064,8 +57092,8 @@
   "repo": "ushin/hyperdrive.el",
   "unstable": {
    "version": [
-    20230330,
-    606
+    20230420,
+    2324
    ],
    "deps": [
     "compat",
@@ -57073,8 +57101,8 @@
     "persist",
     "plz"
    ],
-   "commit": "de2c62d48cf2eff4fb78c0549caf2c3fe70c17cf",
-   "sha256": "0q999d97lky19yl5x5ri9jgvm97s06qfh8v3sprz4kwn1ladywdd"
+   "commit": "1eaa44253f70ad81c2d8936a61d649d4855e1725",
+   "sha256": "0hp02kbz7xhfdby4anrk98whhkwb0rcgx3m8zvdqg01xwab8ahpz"
   }
  },
  {
@@ -58941,14 +58969,14 @@
   "repo": "clojure-emacs/inf-clojure",
   "unstable": {
    "version": [
-    20230326,
-    1946
+    20230408,
+    952
    ],
    "deps": [
     "clojure-mode"
    ],
-   "commit": "8ad2242b75ea1a06fad391deb8f858a392408a94",
-   "sha256": "14vdbl17phmg642csxm3plncm38k09arqbrvm08pl8r1hw9rwhz6"
+   "commit": "b153e5126419910c38691088aab569b7c281068c",
+   "sha256": "1v63lcrbqrpa9nnz5f5cq71cay0b2j71m6swrkzvn6q3fv7a0sb5"
   },
   "stable": {
    "version": [
@@ -59446,11 +59474,11 @@
   "repo": "ideasman42/emacs-theme-inkpot",
   "unstable": {
    "version": [
-    20230306,
-    3
+    20230418,
+    127
    ],
-   "commit": "f30a84f3d98e5682ef123136394e5859752c5168",
-   "sha256": "02752q789br4gk05k1b8mdb031cdplcqznkfja5s11vx92sxl628"
+   "commit": "8f0c4c85f69aeab53901c235b9c588689dea8f6c",
+   "sha256": "0n2fh7hn0m1bg341nfnj33pby5xiq2krcs8dnvflhm5764i036cx"
   }
  },
  {
@@ -59485,11 +59513,11 @@
   "url": "https://repo.or.cz/inline-docs.git",
   "unstable": {
    "version": [
-    20220210,
-    1402
+    20230406,
+    1002
    ],
-   "commit": "cda596d9ff4c2aa5035692a97c430f6589eafbb1",
-   "sha256": "0kc73qv3986n7fv8qrxr81zyg5lk14266v4rpwrib4nv5qwhzjza"
+   "commit": "8eb1c43b53a7f51cf74cb85529d108b5ce5efff5",
+   "sha256": "1pk7snxn5wdghslwlk09ycszv7kyv9ilfb60pwg08pfq6sd2w64n"
   }
  },
  {
@@ -60356,20 +60384,20 @@
   "repo": "abo-abo/swiper",
   "unstable": {
    "version": [
-    20230326,
-    1253
+    20230410,
+    1815
    ],
-   "commit": "24a8262767b7917a91ed7ffc11298f28569e3087",
-   "sha256": "1i185hbzax2p6vikyy13raczfp9bcz5lf1jzqkfwyszwr40gx2a7"
+   "commit": "d28225e86f8dfb3825809ad287f759f95ee9e479",
+   "sha256": "16j5k96wllfjgcb1bn0rfm7x67yhr3kh5601b8rydlk768zjpq5v"
   },
   "stable": {
    "version": [
     0,
-    13,
-    4
+    14,
+    0
    ],
-   "commit": "8cf3f1821cbd1c266296bbd5e59582ae6b8b90a6",
-   "sha256": "1k8ja0cjdb13xi5b05rab3r0z53qkhjwjagxzw3fpzlyd7rxzi14"
+   "commit": "d28225e86f8dfb3825809ad287f759f95ee9e479",
+   "sha256": "16j5k96wllfjgcb1bn0rfm7x67yhr3kh5601b8rydlk768zjpq5v"
   }
  },
  {
@@ -60380,28 +60408,28 @@
   "repo": "abo-abo/swiper",
   "unstable": {
    "version": [
-    20211021,
-    1602
+    20230410,
+    1815
    ],
    "deps": [
     "avy",
     "ivy"
    ],
-   "commit": "bb77cf058d9fbc0a64e73491179e88c32e0b0b47",
-   "sha256": "10adm2ivma09kd8pss1fpphvdw3pir9iw3w869bmisz2hqfrcnhm"
+   "commit": "d28225e86f8dfb3825809ad287f759f95ee9e479",
+   "sha256": "16j5k96wllfjgcb1bn0rfm7x67yhr3kh5601b8rydlk768zjpq5v"
   },
   "stable": {
    "version": [
     0,
-    13,
-    4
+    14,
+    0
    ],
    "deps": [
     "avy",
     "ivy"
    ],
-   "commit": "8cf3f1821cbd1c266296bbd5e59582ae6b8b90a6",
-   "sha256": "1k8ja0cjdb13xi5b05rab3r0z53qkhjwjagxzw3fpzlyd7rxzi14"
+   "commit": "d28225e86f8dfb3825809ad287f759f95ee9e479",
+   "sha256": "16j5k96wllfjgcb1bn0rfm7x67yhr3kh5601b8rydlk768zjpq5v"
   }
  },
  {
@@ -60748,28 +60776,28 @@
   "repo": "abo-abo/swiper",
   "unstable": {
    "version": [
-    20220402,
-    1348
+    20230410,
+    1815
    ],
    "deps": [
     "hydra",
     "ivy"
    ],
-   "commit": "40e017dc1bc4655f7c3cf4bbbe3a827ce2fff213",
-   "sha256": "0znpz1dmhgdjs2k68lz46j0br1a0714z9crl6ff8vghpcw19fnn3"
+   "commit": "d28225e86f8dfb3825809ad287f759f95ee9e479",
+   "sha256": "16j5k96wllfjgcb1bn0rfm7x67yhr3kh5601b8rydlk768zjpq5v"
   },
   "stable": {
    "version": [
     0,
-    13,
-    4
+    14,
+    0
    ],
    "deps": [
     "hydra",
     "ivy"
    ],
-   "commit": "8cf3f1821cbd1c266296bbd5e59582ae6b8b90a6",
-   "sha256": "1k8ja0cjdb13xi5b05rab3r0z53qkhjwjagxzw3fpzlyd7rxzi14"
+   "commit": "d28225e86f8dfb3825809ad287f759f95ee9e479",
+   "sha256": "16j5k96wllfjgcb1bn0rfm7x67yhr3kh5601b8rydlk768zjpq5v"
   }
  },
  {
@@ -62059,25 +62087,25 @@
   "repo": "minad/jinx",
   "unstable": {
    "version": [
-    20230331,
-    1134
+    20230421,
+    813
    ],
    "deps": [
     "compat"
    ],
-   "commit": "6a8a282ba88dbb7167918fe7b66bccdfee7704ad",
-   "sha256": "0ng3k4r3idg7jfhxjbws9dqcnh01iginybdj7w25lx72da9czkch"
+   "commit": "25a39dfc57b5819d9e5317ac61ecbdcd112234f7",
+   "sha256": "04srj9cn6jqlhj4qfhbm9874cn9wmx9kasmqi9kilpl22wf5nx4h"
   },
   "stable": {
    "version": [
     0,
-    4
+    7
    ],
    "deps": [
     "compat"
    ],
-   "commit": "68b579d715c4be5a255852130b9009151fb0c41e",
-   "sha256": "0pqkz2h6yaizf8jihzkdlxhg883yg6h7v13q3kfvrsklx8ivnx5y"
+   "commit": "25a39dfc57b5819d9e5317ac61ecbdcd112234f7",
+   "sha256": "04srj9cn6jqlhj4qfhbm9874cn9wmx9kasmqi9kilpl22wf5nx4h"
   }
  },
  {
@@ -62544,24 +62572,24 @@
   "repo": "mooz/js2-mode",
   "unstable": {
    "version": [
-    20221028,
-    1819
+    20230408,
+    115
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "a297ec2c2d9aa50ddc6c06959bb5a054e17b692a",
-   "sha256": "0h83xh7rwv42q8f81ywd45y6z2snrq65ygimqqyv04c6i0b76k9a"
+   "commit": "7d928272bc311b1dd6f38d3f6365c18153e28636",
+   "sha256": "1vwykla43315wlky52807pn2nm508dx6593alk7hnrl2qkl7852s"
   },
   "stable": {
    "version": [
-    20220710
+    20230408
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "841cfec9570ae06a67a131997e2aff32340e81d7",
-   "sha256": "0whvhmgpv6yxqiljd1l4a880i0dhp0z0jxqaad7jjvwij07vvla4"
+   "commit": "7d928272bc311b1dd6f38d3f6365c18153e28636",
+   "sha256": "1vwykla43315wlky52807pn2nm508dx6593alk7hnrl2qkl7852s"
   }
  },
  {
@@ -62941,10 +62969,10 @@
   "repo": "iwahbe/jsonian",
   "unstable": {
    "version": [
-    20230305,
-    1915
+    20230414,
+    1851
    ],
-   "commit": "8827918900f6c3e77846be0b4ad6fb42f670a84f",
+   "commit": "e6a6a8452fc84f77bf5644851306c8b8d63a3bc5",
    "sha256": "1ay8ccpgifxlk41ik04b4870vvfyq42cib348wm06rpazwjv07vp"
   }
  },
@@ -63521,23 +63549,26 @@
   "repo": "mhayashi1120/Emacs-kaesar",
   "unstable": {
    "version": [
-    20230212,
-    743
+    20230221,
+    108
+   ],
+   "deps": [
+    "kaesar-pbkdf2"
    ],
-   "commit": "d62b18e888d69d27b0b74cf47224a1ac204dfb0b",
-   "sha256": "060zskrrr0m9bfccskl06knlly3zwy1s9dzyzn9l4n8rr487fqqq"
+   "commit": "75655238e0dcdb77a74d685cc4f3368fcd284020",
+   "sha256": "0bxmzh2my94jph2ydfx4p777xihzisvkgk9vwsnrdmfng5hfs8vv"
   },
   "stable": {
    "version": [
     0,
     9,
-    0
+    5
    ],
    "deps": [
-    "cl-lib"
+    "kaesar-pbkdf2"
    ],
-   "commit": "4fa74851cd928f30e9f2ee1aa27ee6074ad253ea",
-   "sha256": "03l9w238a5kyfin3v1fy1q2pl0gvmb87j0v89g6nk114s7m4y3r8"
+   "commit": "75655238e0dcdb77a74d685cc4f3368fcd284020",
+   "sha256": "0bxmzh2my94jph2ydfx4p777xihzisvkgk9vwsnrdmfng5hfs8vv"
   }
  },
  {
@@ -63548,26 +63579,26 @@
   "repo": "mhayashi1120/Emacs-kaesar",
   "unstable": {
    "version": [
-    20230212,
-    743
+    20230221,
+    108
    ],
    "deps": [
     "kaesar"
    ],
-   "commit": "d62b18e888d69d27b0b74cf47224a1ac204dfb0b",
-   "sha256": "060zskrrr0m9bfccskl06knlly3zwy1s9dzyzn9l4n8rr487fqqq"
+   "commit": "75655238e0dcdb77a74d685cc4f3368fcd284020",
+   "sha256": "0bxmzh2my94jph2ydfx4p777xihzisvkgk9vwsnrdmfng5hfs8vv"
   },
   "stable": {
    "version": [
     0,
     9,
-    0
+    5
    ],
    "deps": [
     "kaesar"
    ],
-   "commit": "4fa74851cd928f30e9f2ee1aa27ee6074ad253ea",
-   "sha256": "03l9w238a5kyfin3v1fy1q2pl0gvmb87j0v89g6nk114s7m4y3r8"
+   "commit": "75655238e0dcdb77a74d685cc4f3368fcd284020",
+   "sha256": "0bxmzh2my94jph2ydfx4p777xihzisvkgk9vwsnrdmfng5hfs8vv"
   }
  },
  {
@@ -63578,27 +63609,26 @@
   "repo": "mhayashi1120/Emacs-kaesar",
   "unstable": {
    "version": [
-    20230212,
-    755
+    20230221,
+    108
    ],
    "deps": [
     "kaesar"
    ],
-   "commit": "48b7160a817cb1e430726e1d2243d921c3f0508f",
-   "sha256": "0kxd9pl5d4nlbwpvyv0mnp2hd14z65b1mfksr24s1gih5df8ii2l"
+   "commit": "75655238e0dcdb77a74d685cc4f3368fcd284020",
+   "sha256": "0bxmzh2my94jph2ydfx4p777xihzisvkgk9vwsnrdmfng5hfs8vv"
   },
   "stable": {
    "version": [
     0,
     9,
-    0
+    5
    ],
    "deps": [
-    "cl-lib",
     "kaesar"
    ],
-   "commit": "4fa74851cd928f30e9f2ee1aa27ee6074ad253ea",
-   "sha256": "03l9w238a5kyfin3v1fy1q2pl0gvmb87j0v89g6nk114s7m4y3r8"
+   "commit": "75655238e0dcdb77a74d685cc4f3368fcd284020",
+   "sha256": "0bxmzh2my94jph2ydfx4p777xihzisvkgk9vwsnrdmfng5hfs8vv"
   }
  },
  {
@@ -63778,28 +63808,28 @@
   "repo": "ogdenwebb/emacs-kaolin-themes",
   "unstable": {
    "version": [
-    20230330,
-    2135
+    20230402,
+    1851
    ],
    "deps": [
     "autothemer",
     "cl-lib"
    ],
-   "commit": "5756c94cf33ffad21057654981e7822f8babef4a",
-   "sha256": "1q03q3jgqd2rnjnrqhs4n85z1yajp0acp42m3xx4scb5d4gwd2v2"
+   "commit": "facb2a08d3179103d4c3a9905b37c87831fe1665",
+   "sha256": "0r8lc175iswvwwqf2yqdc8sx07m8b8l0mylw0p1gxri45qd69hcq"
   },
   "stable": {
    "version": [
     1,
     6,
-    7
+    8
    ],
    "deps": [
     "autothemer",
     "cl-lib"
    ],
-   "commit": "ff7f31b100421328b6b8c57a5b640a26b9d914c2",
-   "sha256": "066iqbyvapc7i41xlci2jlnvdkdhkv7c8rj4ambz8rbj6i2sjb5s"
+   "commit": "facb2a08d3179103d4c3a9905b37c87831fe1665",
+   "sha256": "0r8lc175iswvwwqf2yqdc8sx07m8b8l0mylw0p1gxri45qd69hcq"
   }
  },
  {
@@ -64524,28 +64554,28 @@
   "repo": "debanjum/khoj",
   "unstable": {
    "version": [
-    20230331,
-    1113
+    20230417,
+    1631
    ],
    "deps": [
     "dash",
     "transient"
    ],
-   "commit": "35aa06067fb2b35ac79344f1af407fcc6b34083d",
-   "sha256": "1af2knabavkvhh24zn39g76pjl71xz1q6w12qb7yy9ygrps61ib9"
+   "commit": "62e6e09521e1ae74e34e036b1b28b2f274de634f",
+   "sha256": "0c71106gg2pjzkb8ks97rk9av7lkm976b4qmqcq06llg6l80nh36"
   },
   "stable": {
    "version": [
     0,
     6,
-    0
+    1
    ],
    "deps": [
     "dash",
     "transient"
    ],
-   "commit": "35aa06067fb2b35ac79344f1af407fcc6b34083d",
-   "sha256": "1af2knabavkvhh24zn39g76pjl71xz1q6w12qb7yy9ygrps61ib9"
+   "commit": "62e6e09521e1ae74e34e036b1b28b2f274de634f",
+   "sha256": "0c71106gg2pjzkb8ks97rk9av7lkm976b4qmqcq06llg6l80nh36"
   }
  },
  {
@@ -64785,14 +64815,14 @@
   "repo": "benjaminor/kkp",
   "unstable": {
    "version": [
-    20230327,
-    1546
+    20230403,
+    2156
    ],
    "deps": [
     "compat"
    ],
-   "commit": "584e2856a071523366f664147c4f06c8e7488efb",
-   "sha256": "0zrmz3g0la93rzbnbv46pr5wnirq355p268k90hr7iqqbhsbsdd0"
+   "commit": "5652ba0bfa7a4c03daffc301c9ca4a9899c4f440",
+   "sha256": "0qm0pxzarn2hgim551gzjdh9r6a6i83hi96fslf6h2w85wp0zh6c"
   }
  },
  {
@@ -65855,28 +65885,28 @@
   "repo": "enricoflor/latex-table-wizard",
   "unstable": {
    "version": [
-    20230103,
-    2241
+    20230413,
+    1611
    ],
    "deps": [
     "auctex",
     "transient"
    ],
-   "commit": "61fb455a1e6a28b93512e63c609ca7ad7dd5bec5",
-   "sha256": "07fvyjm0invlw190iiy6v1zj772vr7y6lkqmhyng175xvhy3i62p"
+   "commit": "841bed109ef1acd757a815a51d65bc50ce312589",
+   "sha256": "04kay3hq26b3brv147320qbrcgbr1da3i4d6gzccz6nmy7kmjqzf"
   },
   "stable": {
    "version": [
     1,
-    2,
-    1
+    3,
+    0
    ],
    "deps": [
     "auctex",
     "transient"
    ],
-   "commit": "61fb455a1e6a28b93512e63c609ca7ad7dd5bec5",
-   "sha256": "07fvyjm0invlw190iiy6v1zj772vr7y6lkqmhyng175xvhy3i62p"
+   "commit": "d5494445cfa449340d20b0793ea6f5244ca972ed",
+   "sha256": "1bwlmjwbznajak2x0b8s54wdcvy22a4pr9gzyspa50ymky7xvqcv"
   }
  },
  {
@@ -66361,11 +66391,11 @@
   "repo": "ledger/ledger-mode",
   "unstable": {
    "version": [
-    20230323,
-    1050
+    20230404,
+    855
    ],
-   "commit": "accaa8c4fff8cfc0a960e3e2cd6dca50f3a6ba4f",
-   "sha256": "13k31kckcnzw77l32935z7ibvxmcfl9sx1xjhv0xxb2wvkqc2rs3"
+   "commit": "e74fe9e84f278cedc3b9fc661c243ab5e1bbf434",
+   "sha256": "12qiavxki128smzpyd040ldsb1h3b3ap0kz49is75wvvxm3j0344"
   },
   "stable": {
    "version": [
@@ -66596,11 +66626,11 @@
   "repo": "fniessen/emacs-leuven-theme",
   "unstable": {
    "version": [
-    20221228,
-    2143
+    20230413,
+    2003
    ],
-   "commit": "2bbffb0555f49fd67a92a48415caca894109cbb6",
-   "sha256": "086q97268s2j9cc98v0i44vl08iskqkav7hywz26girf5ca9dfsr"
+   "commit": "0c80179b7eda6724cd4dd4946176b5dc745f0a63",
+   "sha256": "1y73v7934jjwys04q05lwbg06mnn2pjp68w67vsxchybr63xr6x8"
   },
   "stable": {
    "version": [
@@ -66708,11 +66738,11 @@
   "repo": "Fuco1/emacs-lgr",
   "unstable": {
    "version": [
-    20230313,
-    2155
+    20230407,
+    1317
    ],
-   "commit": "a46f7e6c58e0c343c81e464f4233acfaa0434b4f",
-   "sha256": "08smxf427k9f3irpsa89jqxp8xds493fr0bdy8zh7mnkr18wf2k2"
+   "commit": "4ab6c22bcbc533acace3c854876f40fa9d2f7819",
+   "sha256": "17r1arvxbnllp5c0d67xf0m5d6qn2kmnfmrnc63v66n3d982v8pr"
   }
  },
  {
@@ -67031,8 +67061,8 @@
   "repo": "emacs-vs/line-reminder",
   "unstable": {
    "version": [
-    20230305,
-    2230
+    20230420,
+    142
    ],
    "deps": [
     "fringe-helper",
@@ -67040,8 +67070,8 @@
     "indicators",
     "ov"
    ],
-   "commit": "ea916b5c040cbc7e39b46c1137b4d0bf5c19a241",
-   "sha256": "1nwb775knpmg68432hb5y63vrajqk7kxy48rrgm26m0zmbvld83f"
+   "commit": "583bff387b361e1fe442f57e9ad1f6f8e87dedf4",
+   "sha256": "16shzyvvqwr83qdpwzwnyxabmgk4kz6jc4gk4yjs0mnakrgx6c0c"
   },
   "stable": {
    "version": [
@@ -67189,14 +67219,14 @@
   "repo": "noctuid/link-hint.el",
   "unstable": {
    "version": [
-    20221008,
-    1445
+    20230405,
+    1801
    ],
    "deps": [
     "avy"
    ],
-   "commit": "1f9bb60289d87f31f92b86ed22d1f2c0a7af0222",
-   "sha256": "1v2bj3arixy08fcyhszir7b1sm1fll3k2zfp5as510fh8j5302ba"
+   "commit": "36ce929331f2838213bcaa1145ece4b73ce84afe",
+   "sha256": "0154dls98zxpdjy8kzcrk9zp5i0aa180rsfr3hsmgq4ayq6v19yv"
   }
  },
  {
@@ -67640,15 +67670,15 @@
   "repo": "zzkt/litanizer",
   "unstable": {
    "version": [
-    20200211,
-    621
+    20230419,
+    917
    ],
    "deps": [
     "enlive",
     "s"
    ],
-   "commit": "ba73259e35b4649884ba56542d3a55f43bd3b80b",
-   "sha256": "0147dqzhphnhxrcjxnbjk258j7g7y0rpbw6q3xrd340j9fk1q60k"
+   "commit": "a45902fa29c16ef9606229cb01a5441ea754f11b",
+   "sha256": "15911blwpsmxm6lr7ww8dz0z0ill1869k3rrw43321zr3nilk0hp"
   },
   "stable": {
    "version": [
@@ -67877,20 +67907,20 @@
   "repo": "donkirkby/live-py-plugin",
   "unstable": {
    "version": [
-    20230330,
-    58
+    20230408,
+    1602
    ],
-   "commit": "4ea88695df456108adf37a547884cb37ea55438c",
-   "sha256": "17akghld229pb0siv2vdhp5ddhzbwd7a611qc328p1gvvb49wmyn"
+   "commit": "0b5531b33ed7d89c363e5a130002c6b48ba32bc5",
+   "sha256": "0lm23p2m9pvp2229jh053dyi5phrb53v2hgsrcdfx08mvn6g28k4"
   },
   "stable": {
    "version": [
     4,
-    9,
-    1
+    10,
+    0
    ],
-   "commit": "c02c7a5002d817d6e9cd4d7a1551c0ee412a65f1",
-   "sha256": "0m5v46s4n4wq730pdzhmf26r4lxj23sg24l7yzf40dhsa7pfgh4p"
+   "commit": "0b5531b33ed7d89c363e5a130002c6b48ba32bc5",
+   "sha256": "0lm23p2m9pvp2229jh053dyi5phrb53v2hgsrcdfx08mvn6g28k4"
   }
  },
  {
@@ -68976,28 +69006,28 @@
   "repo": "gdkrmr/lsp-julia",
   "unstable": {
    "version": [
-    20211229,
-    1534
+    20230414,
+    2107
    ],
    "deps": [
     "julia-mode",
     "lsp-mode"
    ],
-   "commit": "e6ff5c09eb73c9b376bfbbd94f47c0366a01cf44",
-   "sha256": "169f1h27qcnhph68793abz1bvdzsipphsn3c7vnyqi5313wgkrkx"
+   "commit": "c584f79c7fee6176bbb6120f4cb0f1001bcf8113",
+   "sha256": "0p32qjj9r7p423vpm7zyy4zrxbsical22yw4m2sv9lmbny5r4pzf"
   },
   "stable": {
    "version": [
     0,
     7,
-    1
+    2
    ],
    "deps": [
     "julia-mode",
     "lsp-mode"
    ],
-   "commit": "e6ff5c09eb73c9b376bfbbd94f47c0366a01cf44",
-   "sha256": "169f1h27qcnhph68793abz1bvdzsipphsn3c7vnyqi5313wgkrkx"
+   "commit": "c584f79c7fee6176bbb6120f4cb0f1001bcf8113",
+   "sha256": "0p32qjj9r7p423vpm7zyy4zrxbsical22yw4m2sv9lmbny5r4pzf"
   }
  },
  {
@@ -69038,14 +69068,14 @@
   "repo": "emacs-languagetool/lsp-ltex",
   "unstable": {
    "version": [
-    20221231,
-    1658
+    20230416,
+    1826
    ],
    "deps": [
     "lsp-mode"
    ],
-   "commit": "d1a599c8ec3748c2b81899d5831b6e7158255479",
-   "sha256": "1y6l7wi216s6vpahp3wsmjrfafny2gsf043hx9rwiijwq324ilq3"
+   "commit": "c2faddc1197a360548aee7927b6512365e8c0d3a",
+   "sha256": "1mc5gsgw5m2sysi73jvrnnyyhpqdvwmhw843rwfh2djmiy6smwl9"
   },
   "stable": {
    "version": [
@@ -69070,8 +69100,8 @@
   "repo": "emacs-lsp/lsp-metals",
   "unstable": {
    "version": [
-    20230401,
-    1406
+    20230406,
+    755
    ],
    "deps": [
     "dap-mode",
@@ -69080,11 +69110,12 @@
     "ht",
     "lsp-mode",
     "lsp-treemacs",
+    "posframe",
     "scala-mode",
     "treemacs"
    ],
-   "commit": "6affc64252605f355d2bd16408a7e8436473a9f6",
-   "sha256": "1v68n8ay823zgn9k6ixz2ya2dhhibk9gbvbnc2z5pw393ia3vn39"
+   "commit": "a11099b79f032aa2fc92a727d2c1e40987727d65",
+   "sha256": "147w698q6i393pcynwv0g0p7wwfsh6zcq7r8p3h9fk155gl7pwqc"
   },
   "stable": {
    "version": [
@@ -69114,8 +69145,8 @@
   "repo": "emacs-lsp/lsp-mode",
   "unstable": {
    "version": [
-    20230401,
-    434
+    20230420,
+    1720
    ],
    "deps": [
     "dash",
@@ -69126,8 +69157,8 @@
     "markdown-mode",
     "spinner"
    ],
-   "commit": "955b2805b4e3488189da9230382de27f74d20290",
-   "sha256": "15g99f705wbpll9kipr805dy7pnhgd73hz2h59wbxiv0q39x2bqb"
+   "commit": "5c3ce8b795ca8a218b2301903395a629ae3523de",
+   "sha256": "0izmj3j8m4hdmr67q08qqqyxzp0dgk3ylajsldm9n6xrq3vj61nj"
   },
   "stable": {
    "version": [
@@ -69441,15 +69472,15 @@
   "repo": "merrickluo/lsp-tailwindcss",
   "unstable": {
    "version": [
-    20230309,
-    1037
+    20230407,
+    951
    ],
    "deps": [
     "f",
     "lsp-mode"
    ],
-   "commit": "f03b8f6030be14d7876006ff67a01263c22ef082",
-   "sha256": "17nd3ypr6cpkvn8da5bs4laqfnw7hsix8058x2q8s9fjhpr5hd1n"
+   "commit": "6ade9cacd1db89da0e9c0941a86408a42091d479",
+   "sha256": "0mlr3f3j5vhzmaqd4g3nxvh9slh78bcgml8372cszn0h4f9xvm4v"
   },
   "stable": {
    "version": [
@@ -70056,14 +70087,14 @@
  },
  {
   "ename": "magit",
-  "commit": "570bde6b4b89eb74eaf47dda64004cd575f9d953",
-  "sha256": "0k40mk3q5a08ay4sqhh0lmfpjx6zn9van08yjhaw24ayi6l6a78w",
+  "commit": "40dc61c315a69179487aa14e93acd48aa24d0008",
+  "sha256": "0c3gkp4l3y10gj6231w3x6zg5ybkfal4dp7hvjynaspgq5qkfsx5",
   "fetcher": "github",
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20230401,
-    1245
+    20230416,
+    1739
    ],
    "deps": [
     "compat",
@@ -70073,8 +70104,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "dd2e870b134bd292e470c830a42ce59a4396cdb7",
-   "sha256": "14rwava30c1mg0d2mifb34k52qdblc59nznb7vdhqdy6fbl3f2dl"
+   "commit": "f59df798194d4213b5a2b2f43a2ee25b71cbbb90",
+   "sha256": "1cfnm27091csyrqrrq9ghlf27vagdyxcd2zxvi2m95j6ym55dpsb"
   },
   "stable": {
    "version": [
@@ -70101,15 +70132,15 @@
   "repo": "magit/magit-annex",
   "unstable": {
    "version": [
-    20230319,
-    2103
+    20230407,
+    1200
    ],
    "deps": [
     "cl-lib",
     "magit"
    ],
-   "commit": "f1bf48d79e51805a017e9c1501f4fb3698c3f310",
-   "sha256": "0ajggvig6vrazfa5zyrzi7fws4fp6lgiz6qa4m8h0c411dr6hlxl"
+   "commit": "255e443e19a32e716ff414e09ad5e00f6f8bc8fb",
+   "sha256": "1l4fwvlgw8pfrvdws29b8pghk58yb70wfywh0rfvaw30ymv4v2n2"
   },
   "stable": {
    "version": [
@@ -70133,14 +70164,14 @@
   "repo": "ideasman42/emacs-magit-commit-mark",
   "unstable": {
    "version": [
-    20230214,
-    1821
+    20230420,
+    304
    ],
    "deps": [
     "magit"
    ],
-   "commit": "6ed61986ae28c01d0f8c4f2bcff8ab70707488df",
-   "sha256": "1fhz29rsyggfqjb140v96i52p7vmxqs0wcxiqjhpjmim4ks3kq31"
+   "commit": "8c0ea6c2e25ae0d47f15ae9067874a0605c00704",
+   "sha256": "09dh1jk54rpqyf10jxh9vcj4si18f3nsq7x32zsgm7lwngsgx6sy"
   }
  },
  {
@@ -70771,21 +70802,21 @@
  },
  {
   "ename": "magit-vcsh",
-  "commit": "9ee290ad797511ccc4ee2e1d3d773672796da3f9",
-  "sha256": "025ggdb40js7nmg0fqw3ncki4krswwyvl4q1m8250k09g5r57zij",
-  "fetcher": "gitlab",
-  "repo": "stepnem/magit-vcsh-el",
+  "commit": "6f503b0d55c1c833b503d68f2169ddda63dfa371",
+  "sha256": "005g4c1lwwfnqb8pnzj01z9ll151m9b2jbb3knp95xfbn8avkqs3",
+  "fetcher": "git",
+  "url": "https://git.smrk.net/magit-vcsh.el",
   "unstable": {
    "version": [
-    20190817,
-    2014
+    20230402,
+    1219
    ],
    "deps": [
     "magit",
     "vcsh"
    ],
-   "commit": "fcff128cdbe3ef547dc64f2496cb6405b8ee21ca",
-   "sha256": "0x0dwl163qpws5d6h628if8iyzzxig9f7j1n7q6fxkbymx0js0vj"
+   "commit": "fd6c86c066b14bbf78644d38eca9711d6d9544a1",
+   "sha256": "0mq437z9ng2i2amkv26bw9ak7ddw40h2q4wmpf517bv2s7qxfgi1"
   },
   "stable": {
    "version": [
@@ -71389,25 +71420,25 @@
   "repo": "minad/marginalia",
   "unstable": {
    "version": [
-    20230317,
-    926
+    20230421,
+    841
    ],
    "deps": [
     "compat"
    ],
-   "commit": "2633b2dee22261531f960e49106771e679102a98",
-   "sha256": "17wsqdilaql1s8mffa245d7wqp15bm3cxacjwshm5cqr2x1scbbj"
+   "commit": "c21a8ea5da034e9f323b68f9d062d9374cd4ee7e",
+   "sha256": "0vr6kkgjr5iwcg9vzaxwcv5sxx8zj7khbk29y182iwrg0akhhl2y"
   },
   "stable": {
    "version": [
     1,
-    1
+    2
    ],
    "deps": [
     "compat"
    ],
-   "commit": "ccf573e2145d9deb9d734432351eefc87fc1bc16",
-   "sha256": "0zi3q7dd9dgrhbz6ww270i43kkqs0ddk0vzs89mfvwa5pzw32d2q"
+   "commit": "4c7b852b183e10dc437c7e41a7ef37cf3ccd8db1",
+   "sha256": "0zf88pvjs3v231rpk4km03n19xyfx6hn0fny08y4pv42dz3xkcwg"
   }
  },
  {
@@ -71515,11 +71546,11 @@
   "repo": "jrblevin/markdown-mode",
   "unstable": {
    "version": [
-    20230331,
-    913
+    20230412,
+    126
    ],
-   "commit": "ad3a816f7be97deb83fc0a7fa41305c79009bac5",
-   "sha256": "1w22vbf8f5j0fx8yhh1d6k9x5gybv33cfj25fh8hdv8mc8l6iqm1"
+   "commit": "5d98592fe516748034d8baf92d7c0ba045e1f87a",
+   "sha256": "1ij2xj9c410wl5pgjz85cv6qz7458hbdbfj6920p6qf18fwz62wb"
   },
   "stable": {
    "version": [
@@ -71845,16 +71876,16 @@
   "repo": "martianh/mastodon.el",
   "unstable": {
    "version": [
-    20230401,
-    2008
+    20230418,
+    1659
    ],
    "deps": [
     "persist",
     "request",
     "ts"
    ],
-   "commit": "e4ccc526baf011ad60ef978aef83de2ee2e9f506",
-   "sha256": "13msakm7lpmpkpkm78v8ba11sjbhqxpjd9k6krdvx9wfd8z4kigl"
+   "commit": "e27a5d2c621be81e33a32b27d1f7cc79f82d8eb1",
+   "sha256": "0p2j5hr5wad04040rmm331c2fid3f4dr2an8yjv2y6q1pzrmg4xx"
   },
   "stable": {
    "version": [
@@ -72005,11 +72036,11 @@
   "url": "https://git.code.sf.net/p/matlab-emacs/src",
   "unstable": {
    "version": [
-    20230120,
-    1938
+    20230408,
+    1210
    ],
-   "commit": "4cf540990f1f568c513162a0103b2b00c3d1ae43",
-   "sha256": "0ypm3kl67025wr7wfvgl9l9ig00kz0kpr9544g4dw92yq4wp5504"
+   "commit": "bda900fd75ee2e507f56e411f54dc1512675559f",
+   "sha256": "15m8r5n2dslcpghxyc0pryirg4gx0si8mwhbnj8lr7kw2zrv7p03"
   }
  },
  {
@@ -72534,11 +72565,11 @@
   "repo": "meow-edit/meow",
   "unstable": {
    "version": [
-    20230327,
-    524
+    20230421,
+    1304
    ],
-   "commit": "d80c2ff2f94333492dd7714c4210440162985b20",
-   "sha256": "19cz5rfl4j656w9w3nzw1442vb17128lp0ipgjdd6ggc3w7sa9lp"
+   "commit": "5b51f87a8898cc225e2fb0f35d194d4a3f684dbc",
+   "sha256": "00ail3qs45ksniisynr3iv2w8c0n2q0pgzn09z20z2h2lf0vklsq"
   },
   "stable": {
    "version": [
@@ -72970,25 +73001,25 @@
  },
  {
   "ename": "mew",
-  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
-  "sha256": "0yh1z3y58mrl053biy3awrawy4k94vz3gp0bl5h4mbxwkdvpjz65",
+  "commit": "40d2c8827d3c88cfaee8aa68888cc81368622534",
+  "sha256": "0li30xfxbxhhxyjvzlqbwxn640n9gpfsr16n9xnx9zbhvi2divj4",
   "fetcher": "github",
   "repo": "kazu-yamamoto/Mew",
   "unstable": {
    "version": [
-    20230209,
-    1231
+    20230415,
+    633
    ],
-   "commit": "2f9143f5865cdbd31701be58093961b41def0edc",
-   "sha256": "0535p05iggc20p168lniy42c5zlvj5j7gpny4yfm75b8b8h6zk11"
+   "commit": "47886a3b6bc64e5822546318e5a3dd0ff5eeb967",
+   "sha256": "0avzxdlj027pyfs3is8kj4kwgyrl2b6r2n7a0pcbag09f71f8nhi"
   },
   "stable": {
    "version": [
     6,
-    8
+    9
    ],
-   "commit": "6a5d6bb11e5e1a239ee7db114a0e76b40e5a247e",
-   "sha256": "03sin2l8g8npz3j6019xv5r71j9gzmczb16cyvd5304kibwrwa0w"
+   "commit": "69a395ec481c66fece53ec07e6a02d82f9e403ee",
+   "sha256": "1y7l5d2c07dhq2rfq5rdpfd2zvpb1gv971sdwdc3m06iy6qrq9fs"
   }
  },
  {
@@ -74187,11 +74218,11 @@
   "repo": "protesilaos/modus-themes",
   "unstable": {
    "version": [
-    20230331,
-    1210
+    20230421,
+    1024
    ],
-   "commit": "081093922d36b920b4e8a0ba0d5e70d1cefbf643",
-   "sha256": "1hfinmjbwzk1pvwlc9adriwl7k29cpg4jf24q737s0s73lhwl6ds"
+   "commit": "b3f39e8d10cd18beb33190629821c2980703aa82",
+   "sha256": "1l5iq8sq4azb11fr95fhpvv11a1vn7d35msjsfhnhl9i0ji8h788"
   },
   "stable": {
    "version": [
@@ -74378,11 +74409,11 @@
   "repo": "ideasman42/emacs-mono-complete",
   "unstable": {
    "version": [
-    20230401,
-    258
+    20230405,
+    529
    ],
-   "commit": "37036a643372960937b08b92675b2983809aea40",
-   "sha256": "051wmv9xl4q997jk51b9hb0fv1nmfjybr9izym7aqlbc14yk3gyz"
+   "commit": "29436788b9ebe8a147b1deece6e86151528880f5",
+   "sha256": "1x423ga1p8svfwizaj3bd84q2f3qnvlq880zrni7r2fh3jizxwqf"
   }
  },
  {
@@ -75522,16 +75553,16 @@
   "repo": "lordpretzel/mu4e-views",
   "unstable": {
    "version": [
-    20220214,
-    358
+    20230105,
+    1443
    ],
    "deps": [
     "esxml",
     "ht",
     "xwidgets-reuse"
    ],
-   "commit": "84a17bb3d725cb8b37cd700a6b88fbf98f5ca094",
-   "sha256": "05ygjbr6vbkji5jh1vyyyxh8inc8qis95xwp9zdjwc57dzjb2kah"
+   "commit": "ba223d69fa9edf7b039bd728f4630c64b08c39ff",
+   "sha256": "0ss7ipp80wflrhxa1x974bb9gvc8fnrrcdzf8gzxzlabgw1qsjwl"
   },
   "stable": {
    "version": [
@@ -76353,11 +76384,11 @@
   "repo": "kenranunderscore/emacs-naga-theme",
   "unstable": {
    "version": [
-    20230304,
-    551
+    20230418,
+    1210
    ],
-   "commit": "3b5a6eb800a78df66a8e1c08c2465110ec36c10c",
-   "sha256": "0hzqzr1fdys4v0lad24ns9gj58ha69j2qlj5ir2l1gsa3c961dgc"
+   "commit": "5cf1ecaa052d3bdaee93ad5e98bb4f5346404b3f",
+   "sha256": "1vp5i7rvpjxmdz87yxajp426k0mlpg1pd90m8p2x7ifh50zjqdyq"
   }
  },
  {
@@ -77048,6 +77079,39 @@
    "sha256": "0hx72fq10772bbyqrj7mhhp02k26cccjxdadiqm1ykainhfmn1x0"
   }
  },
+ {
+  "ename": "nerd-icons",
+  "commit": "9f085398787d6175e4992d70bd6bd796b445865c",
+  "sha256": "19hazsj5qw702nq2si6ar11d6i0n28l0qwjm67rpbf4rjj5ksdji",
+  "fetcher": "github",
+  "repo": "rainstormstudio/nerd-icons.el",
+  "unstable": {
+   "version": [
+    20230416,
+    1842
+   ],
+   "commit": "2ff304882c1c809713fc2b904b0309bfdb507b7b",
+   "sha256": "0vh13pbpb3d56ayxm7sp5z2dzb2k2g2y17c3zqr75crf676xjjck"
+  }
+ },
+ {
+  "ename": "nerd-icons-ibuffer",
+  "commit": "af87c310b6efce1ec86ce05538f593bdf0c4fe18",
+  "sha256": "100m10m9ksj03xsg50aiqm1pp48gar5jy4b883wxafx5r64akz2h",
+  "fetcher": "github",
+  "repo": "seagle0128/nerd-icons-ibuffer",
+  "unstable": {
+   "version": [
+    20230413,
+    1926
+   ],
+   "deps": [
+    "nerd-icons"
+   ],
+   "commit": "a38ed22c1d69647705588467a0f42c3c50b9585b",
+   "sha256": "1278n7gbgck15p381dkk5cb4mxdij64bxhfmq3qnsn7xz0zv2c89"
+  }
+ },
  {
   "ename": "nerdtab",
   "commit": "59bc273db1d34997ea5d51cc6adc33ec785bc7f3",
@@ -77349,11 +77413,11 @@
   "repo": "nickel-lang/nickel-mode",
   "unstable": {
    "version": [
-    20230330,
-    1206
+    20230406,
+    910
    ],
-   "commit": "b909b815949516f806a56d59a14ee5e43be02952",
-   "sha256": "06s9i21i2v729gclsx5jx1k2078kqb97f6kfam1f3n7lixdb3kwj"
+   "commit": "fea2152d591e46e19e4be6a7aca7fb0b1de15dd0",
+   "sha256": "055vcf2b03s0mvyar9bp3hfkwqk831bm5yihgx3sxcm95a19jyyn"
   }
  },
  {
@@ -77485,11 +77549,11 @@
   "repo": "mrcnski/nimbus-theme",
   "unstable": {
    "version": [
-    20230219,
-    1337
+    20230421,
+    1419
    ],
-   "commit": "b28256c3a3d3d316d09e63a1fdd0817db110c3ce",
-   "sha256": "11cxg4n95kw1824mcaifgz2w6akhq37cy00xmrz2b94fwpnf3dml"
+   "commit": "e19ba253a277e164d3a579067c94a71ec65209ac",
+   "sha256": "1fzf0yg0brl98awhljianwahlj8hs0pa86i2cqa92cwnk4rrp0ki"
   },
   "stable": {
    "version": [
@@ -77930,26 +77994,26 @@
   "repo": "emacscollective/no-littering",
   "unstable": {
    "version": [
-    20230220,
-    1519
+    20230420,
+    2222
    ],
    "deps": [
     "compat"
    ],
-   "commit": "b1ba75ab9296ada356219ff8ae26333a79871c61",
-   "sha256": "0v1p6zwxkjfbk52l927wnlflnj0r25z7jyf2pjc1c39p9yg6gwl5"
+   "commit": "6db8c576bd5fe0516a5b91066a0f44cddce51eae",
+   "sha256": "1vkypj2mm428kmawxnyaqg3v5xpcs5hkbmyvjkib8ib02psshxd7"
   },
   "stable": {
    "version": [
     1,
-    2,
-    7
+    3,
+    0
    ],
    "deps": [
-    "cl-lib"
+    "compat"
    ],
-   "commit": "13414b7a294fa6f35bbeb535cdcab6b256e39da7",
-   "sha256": "1grc5fk7ng4d6i8fwfpm3cb2b19s9sbdjbdn8ybchk7cj45kkl24"
+   "commit": "6db8c576bd5fe0516a5b91066a0f44cddce51eae",
+   "sha256": "1vkypj2mm428kmawxnyaqg3v5xpcs5hkbmyvjkib8ib02psshxd7"
   }
  },
  {
@@ -78156,8 +78220,8 @@
     20230311,
     1131
    ],
-   "commit": "f9c6ee5928250bc87834bb85e7fabd47b882ca84",
-   "sha256": "0l6mpg7gcfg1474m7skfyglcfpaw6bghm442m6jfm8d2bz7ac1g9"
+   "commit": "5335a7e782fd4ea5b33cd630feae37d902709024",
+   "sha256": "144mxg8dialcn1q9skryrmqp5ipfnd1npm0jb5fzl5zw4pfnf3im"
   },
   "stable": {
    "version": [
@@ -78169,6 +78233,30 @@
    "sha256": "096f8cik4jz89bvkifwp3gm9iraqrd75ljy2q9js724v7yj88711"
   }
  },
+ {
+  "ename": "nordic-night-theme",
+  "commit": "11254a9e0d387eb6a50a0a9cc09dccc7f667115d",
+  "sha256": "0wbpw6344ncpv2d578g7wqr1fvn057ryl3sp3mg9wpah36fi5g0v",
+  "fetcher": "git",
+  "url": "https://git.sr.ht/~ashton314/nordic-night",
+  "unstable": {
+   "version": [
+    20230417,
+    1414
+   ],
+   "commit": "689b124e60b56de7d3ad88d2b474c871bbadc6be",
+   "sha256": "1rjwylzb97fksxzl2v00cqd6szyck53wykvfvp0cp73y0nj3gc70"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    0
+   ],
+   "commit": "689b124e60b56de7d3ad88d2b474c871bbadc6be",
+   "sha256": "1rjwylzb97fksxzl2v00cqd6szyck53wykvfvp0cp73y0nj3gc70"
+  }
+ },
  {
   "ename": "nordless-theme",
   "commit": "a3645b08cb46e3d91081da7baa982b5283918447",
@@ -78448,14 +78536,14 @@
   "url": "https://depp.brause.cc/nov.el.git",
   "unstable": {
    "version": [
-    20230327,
-    1739
+    20230421,
+    1548
    ],
    "deps": [
     "esxml"
    ],
-   "commit": "6c992c2c5c4ad03a0f432a74fe4d0cde3b6da4bd",
-   "sha256": "1lhb78hkpa7l0psqlcfdv114zvw8cqg52b64im18i307k4z2m8bw"
+   "commit": "58c35e677e11f5c04a702b42ac753c80c8955089",
+   "sha256": "1vzgbhfd2pz4khamgifhbfz7094kp9nf00d1v1d0smzdw4wgzawj"
   },
   "stable": {
    "version": [
@@ -80263,15 +80351,15 @@
   "repo": "xenodium/ob-swiftui",
   "unstable": {
    "version": [
-    20221231,
-    1941
+    20230421,
+    1542
    ],
    "deps": [
     "org",
     "swift-mode"
    ],
-   "commit": "0b453efeb8310311d7f722a0f2dce41c14d4090e",
-   "sha256": "0y6yafam7zdhc89c4q76ipb8jmlw9rhvps4zp6l0wppdkyb520yf"
+   "commit": "da6bd8d13da6bf6b949c4c9b1d4754fecb0345c7",
+   "sha256": "0f8nshmllp8pp8za23kv5cyaim466v659rzwvykda75d08cv4pa8"
   }
  },
  {
@@ -80477,11 +80565,11 @@
   "repo": "ideasman42/emacs-theme-oblivion",
   "unstable": {
    "version": [
-    20230306,
-    1
+    20230415,
+    551
    ],
-   "commit": "b1181a024a1c2295a42915c0110ac9816844aff6",
-   "sha256": "1mivad94fkwgrydgpby3xzql5v4vrh2lf9a525ca5f4xvdqbx4sv"
+   "commit": "f0b180eeb5ed19bacbce9d6a39e3123f4751f54b",
+   "sha256": "03xr38xdsjxlcfbw2637wwiwadymhb60pc9ik0zzk69d2ks097k2"
   }
  },
  {
@@ -80492,8 +80580,8 @@
   "repo": "licht1stein/obsidian.el",
   "unstable": {
    "version": [
-    20221228,
-    1142
+    20230420,
+    1111
    ],
    "deps": [
     "dash",
@@ -80502,14 +80590,14 @@
     "s",
     "yaml"
    ],
-   "commit": "d9fdc5e2b7ee6602ac99511d670a382c5586f14c",
-   "sha256": "0h3503m4qygjshzmhijs9agpfgf1xyp412bp77sgpijyspln9mpn"
+   "commit": "1214758b99037884c4c062e6d298b417200444cd",
+   "sha256": "0idxgfk2hcgnbjg31lvn1s2glfj1xy0calb8s3k32znnsyjz4kyb"
   },
   "stable": {
    "version": [
     1,
     1,
-    10
+    11
    ],
    "deps": [
     "dash",
@@ -80518,8 +80606,8 @@
     "s",
     "yaml"
    ],
-   "commit": "d9fdc5e2b7ee6602ac99511d670a382c5586f14c",
-   "sha256": "0h3503m4qygjshzmhijs9agpfgf1xyp412bp77sgpijyspln9mpn"
+   "commit": "1214758b99037884c4c062e6d298b417200444cd",
+   "sha256": "0idxgfk2hcgnbjg31lvn1s2glfj1xy0calb8s3k32znnsyjz4kyb"
   }
  },
  {
@@ -80545,11 +80633,11 @@
   "repo": "ocaml-ppx/ocamlformat",
   "unstable": {
    "version": [
-    20230306,
-    1907
+    20230420,
+    1458
    ],
-   "commit": "651f767b48e14ba6b24db9421306942d9e51adcc",
-   "sha256": "00jfipp5ibz6yp5ismwnhq0gqlgwnsb2i4k2i64h9drq30pdcdzz"
+   "commit": "ee9cdd7e19298dc025d77212cab11b3d97b9972f",
+   "sha256": "1wzb6p3kjzjv1dszvsyw7xhdc4g8pzj16yvxah2aiwwdwqqiywnk"
   },
   "stable": {
    "version": [
@@ -80742,26 +80830,26 @@
   "repo": "oer/oer-reveal",
   "unstable": {
    "version": [
-    20230313,
-    911
+    20230403,
+    1322
    ],
    "deps": [
     "org-re-reveal"
    ],
-   "commit": "d281566d476229fabaab6bc127b6b5f6c26834b6",
-   "sha256": "1sg15a4hb60jj3j5i8nr0b2w4gjd20n3msn5l667zmcsv8mwhl1v"
+   "commit": "f7b0d952c9ab0969dbb9c003df4f298ec9d3ee79",
+   "sha256": "0q1jsgfm7x4fwismbnjqss11bc4lvbniqfx6w5nvg403dz7g04aj"
   },
   "stable": {
    "version": [
     4,
     10,
-    3
+    5
    ],
    "deps": [
     "org-re-reveal"
    ],
-   "commit": "d281566d476229fabaab6bc127b6b5f6c26834b6",
-   "sha256": "1sg15a4hb60jj3j5i8nr0b2w4gjd20n3msn5l667zmcsv8mwhl1v"
+   "commit": "f7b0d952c9ab0969dbb9c003df4f298ec9d3ee79",
+   "sha256": "0q1jsgfm7x4fwismbnjqss11bc4lvbniqfx6w5nvg403dz7g04aj"
   }
  },
  {
@@ -81658,20 +81746,20 @@
   "repo": "rksm/org-ai",
   "unstable": {
    "version": [
-    20230330,
-    2333
+    20230418,
+    100
    ],
-   "commit": "15b904dd58914d36a54df53c8ac1e1961a361fb4",
-   "sha256": "0z9l9hm1bshy4aphnbawlbbj2xwrr59ndl2yh7x7pj96xj6gldza"
+   "commit": "a3daf1be29839752979fa983d3673e3321c197e1",
+   "sha256": "11pm51axwrsizcw4nmcqjx7f5d0clgj67v1004pmzf2pvvbimqij"
   },
   "stable": {
    "version": [
     0,
-    2,
+    3,
     2
    ],
-   "commit": "0ea3dc9fec82de6bad1a4d880502783a06511e3d",
-   "sha256": "1gxipqa7rr984pqm3qcr3gialkg12xn3wmqj29in1h3g2pkyb08k"
+   "commit": "a3daf1be29839752979fa983d3673e3321c197e1",
+   "sha256": "11pm51axwrsizcw4nmcqjx7f5d0clgj67v1004pmzf2pvvbimqij"
   }
  },
  {
@@ -81966,11 +82054,11 @@
   "repo": "charlesroelli/org-board",
   "unstable": {
    "version": [
-    20200619,
-    1016
+    20230408,
+    1041
    ],
-   "commit": "1393bd46d11a81328ed4fb8471831415a3efe224",
-   "sha256": "1kryrg988c3sbxyp1sdgc6xdv2iz6kiflpzn2rw4z3l4grzab53b"
+   "commit": "500fe02bc114e5b535a2eb2ab73954d79428168f",
+   "sha256": "1mcghw9mmlyqsgxk97hd57495sfx8dp6ig7qgs5xn2b2k0ygv4vf"
   },
   "stable": {
    "version": [
@@ -82108,14 +82196,14 @@
   "repo": "dengste/org-caldav",
   "unstable": {
    "version": [
-    20230331,
-    11
+    20230421,
+    1620
    ],
    "deps": [
     "org"
    ],
-   "commit": "618bf4cdc9be140ca1993901d017b7f18297f1b8",
-   "sha256": "0prvf2qcb48a2c557bm79npihpgc46w7afr4sircg52v6qzdhbc6"
+   "commit": "1efb8affe65e70cb2a5437014df3bc8a29922e9f",
+   "sha256": "1mwcpqiw1myd7lv5fxww2a1lz8s88z4aywa6m1drqr8rhbbyxydl"
   }
  },
  {
@@ -82993,8 +83081,8 @@
   "repo": "Trevoke/org-gtd.el",
   "unstable": {
    "version": [
-    20230308,
-    1416
+    20230420,
+    1244
    ],
    "deps": [
     "f",
@@ -83003,8 +83091,8 @@
     "org-edna",
     "transient"
    ],
-   "commit": "fdc13dc8a5336d933a8a3e8c1c3c4ac6f7838dc2",
-   "sha256": "0d31b0yl8frswspghnd3k2iaan54cn4r6gyjdcp8kibjxc7zsynx"
+   "commit": "a6aca52a7dea498be515ec9fd9285a0dabe01ee5",
+   "sha256": "0cld61dihqsx0m0fc84acz9ch288pfgszih51plidsf5khclb6yc"
   },
   "stable": {
    "version": [
@@ -83031,11 +83119,11 @@
   "repo": "ml729/org-habit-stats",
   "unstable": {
    "version": [
-    20230210,
-    1859
+    20230412,
+    515
    ],
-   "commit": "0e28b1c1ba330d7d07064a7272104f7e793be4ce",
-   "sha256": "0mybc4vghyicvn1gmnhw9ljny56cbhmyk21mia5q478pin6krscl"
+   "commit": "9cb389f1c409d1f7aaea28378b4d7c7e975aefd4",
+   "sha256": "182xj29gsdl726rj1npgwyi7jycd2vzllm16nl111h0h8zkdcq26"
   }
  },
  {
@@ -83200,14 +83288,14 @@
   "repo": "shg/org-inline-anim.el",
   "unstable": {
    "version": [
-    20211101,
-    413
+    20230331,
+    1048
    ],
    "deps": [
     "org"
    ],
-   "commit": "1808574ff04ed66b7382247f3f13815fae2a4929",
-   "sha256": "1h1ha5njzv2ibp11dbka8lqx6d3q4hqjz11vzi4yi4x4ksiczqrc"
+   "commit": "9316fe78319fa18c7282993bd547cd33fda1b8ee",
+   "sha256": "1513rdzbdl6f1gdf5xf65514361ni2jjcbmygsk4l16hnbdbzdhl"
   },
   "stable": {
    "version": [
@@ -83298,16 +83386,16 @@
   "repo": "ahungry/org-jira",
   "unstable": {
    "version": [
-    20230329,
-    1527
+    20230413,
+    441
    ],
    "deps": [
     "cl-lib",
     "dash",
     "request"
    ],
-   "commit": "2ca5df517ca6f47703408b056fde14ac0340cc9e",
-   "sha256": "0haznsyyx9y3k43kjcdb11jn9izmyq7hkv3zq5z66qb9wxr2rd8b"
+   "commit": "63a74d4458f512f0825e9f55491baad3ee4e9c4b",
+   "sha256": "0hk1w0bsf100qc3wvfa2a90qi98g0fz9hw1lpp34m71cig1wz5lj"
   },
   "stable": {
    "version": [
@@ -83485,14 +83573,14 @@
   "url": "https://repo.or.cz/org-link-beautify.git",
   "unstable": {
    "version": [
-    20230311,
-    1220
+    20230415,
+    158
    ],
    "deps": [
     "all-the-icons"
    ],
-   "commit": "5e596819a82198212dfb461a8a3b61ebbee97835",
-   "sha256": "14l23v5dgksbxk1bi8121l662kgvpkv33297mjx5lg3wyibcf8pa"
+   "commit": "162ef0c4be39ef7cfbdd599b6b502b9f2dd95f67",
+   "sha256": "155s7771kr2pndas99kimw4ddk02g1pcyxg6f3wdq44jx6mn8vxb"
   }
  },
  {
@@ -83680,30 +83768,30 @@
   "repo": "ndwarshuis/org-ml",
   "unstable": {
    "version": [
-    20230401,
-    230
+    20230410,
+    30
    ],
    "deps": [
     "dash",
     "org",
     "s"
    ],
-   "commit": "d1a942df35c0b37413ac335f89651cf46688df79",
-   "sha256": "0yj50kppphjf6mga90qzqfrhkcnix61azz0zinnajkk7px63yhs8"
+   "commit": "f57336a9126a168ad32ccce017c072474555395a",
+   "sha256": "16j03fdikha5hwg8ifj0shsn4prbgf7dsggy3ksidpl63w3g05h4"
   },
   "stable": {
    "version": [
     5,
     8,
-    7
+    8
    ],
    "deps": [
     "dash",
     "org",
     "s"
    ],
-   "commit": "ca6a395f4a285893222c15296e6a8c2d1087d899",
-   "sha256": "0yj50kppphjf6mga90qzqfrhkcnix61azz0zinnajkk7px63yhs8"
+   "commit": "7a7b1e918e8440f3f6ddb37db9bd1471d0dad37d",
+   "sha256": "16j03fdikha5hwg8ifj0shsn4prbgf7dsggy3ksidpl63w3g05h4"
   }
  },
  {
@@ -83732,14 +83820,14 @@
   "repo": "minad/org-modern",
   "unstable": {
    "version": [
-    20230312,
-    852
+    20230410,
+    1751
    ],
    "deps": [
     "compat"
    ],
-   "commit": "b614ad31d72c49f9eb29d3836995fd7fb0d1fd4a",
-   "sha256": "16c74vff882rx8yp4ybaydlg5774xz68iasajhidbn0fb4fhz8ph"
+   "commit": "04ee69abdf928df18f50a48bf465d140c8876d85",
+   "sha256": "1x64429hj909cvck2yc1n1n2aqzpi561z2vhknrf0nwabjdkvjng"
   },
   "stable": {
    "version": [
@@ -83792,14 +83880,14 @@
   "repo": "bpanthi977/org-mpv-notes",
   "unstable": {
    "version": [
-    20221202,
-    1657
+    20230414,
+    500
    ],
    "deps": [
     "mpv"
    ],
-   "commit": "8c123996044cfb87101da6c5f16634188f019cca",
-   "sha256": "1nr4n74c5l2azgyv3w828g6n8p3bjfrs8s6b37j87v9vscc24mic"
+   "commit": "215bd0fdbb8593e555231309dd11a96af7e98a33",
+   "sha256": "16dgs8nzh234fds8b15fba9f2bdgwyv986fgp5f6fhqzibpr3536"
   }
  },
  {
@@ -83926,15 +84014,15 @@
   "repo": "org-noter/org-noter",
   "unstable": {
    "version": [
-    20230330,
-    2301
+    20230404,
+    307
    ],
    "deps": [
     "cl-lib",
     "org"
    ],
-   "commit": "870109330a337751e44042d1b407d90d42ca9130",
-   "sha256": "1gydq8ajswmyb6xkmwqrqsnhh91m97p6bh0yw7pqfn74cx16a1kz"
+   "commit": "a24ba82f5c9ad2f2a93bd71ab60b78547a94463d",
+   "sha256": "0g33541xwxqcg6zal6pd8b3v4lrkw08jcf4h35mpzi90hvyk4rav"
   },
   "stable": {
    "version": [
@@ -84692,10 +84780,10 @@
  },
  {
   "ename": "org-redmine",
-  "commit": "017a9dd8029d083ca0c1307f2b83be187c7615e5",
-  "sha256": "0y2pm18nnyzm9wjc0j15v46nf3xi7a0wvspfzi360qv08i54skqv",
+  "commit": "189b7c9684c2c737407cc61006f7488963a257af",
+  "sha256": "0cl0awvsm9vsbmaf44fqxwhzlwfnsjrs4qq88q9s07lc87i9b0x7",
   "fetcher": "github",
-  "repo": "gongo/org-redmine",
+  "repo": "emacsorphanage/org-redmine",
   "unstable": {
    "version": [
     20160711,
@@ -84713,8 +84801,8 @@
   "repo": "jkitchin/org-ref",
   "unstable": {
    "version": [
-    20230312,
-    1711
+    20230421,
+    1507
    ],
    "deps": [
     "avy",
@@ -84729,8 +84817,8 @@
     "parsebib",
     "s"
    ],
-   "commit": "1af17e6df1a8ad967352edff0223cd8d3cf55836",
-   "sha256": "0j5pkyq1hkcz13fb13ygl7n9fzg3p0wp87f9vyi0y677f0d89irs"
+   "commit": "67c015c778380712acef6fda64ca2daee06b8214",
+   "sha256": "0mzmjcsia1x5njx6pixbgzdlkxiz1q53ypb9xjbnlqbd4mvqldhw"
   },
   "stable": {
    "version": [
@@ -84853,20 +84941,20 @@
   "repo": "unhammer/org-rich-yank",
   "unstable": {
    "version": [
-    20220227,
-    2154
+    20230421,
+    1106
    ],
-   "commit": "4bcd030f0d736d77c647955739b61fae541417e9",
-   "sha256": "11j7ywvhsi4a4ayapxqccvag8sraw168pwwq4s3a0f98yzknd9h9"
+   "commit": "0a74fb742fcdf9560d954b40e2f49551476dee4f",
+   "sha256": "0cajgkfcwqgqdqyqf01hxji28n27jmj9nf0w3rbyw6l5dffgch0n"
   },
   "stable": {
    "version": [
     0,
     2,
-    1
+    2
    ],
-   "commit": "d2f350c5296cf05d6c84b02762ba44f09a02b4e3",
-   "sha256": "0gxb0fnh5gxjmld0hnk5hli0cvdd8gjd27m30bk2b80kwldxlq1z"
+   "commit": "0a74fb742fcdf9560d954b40e2f49551476dee4f",
+   "sha256": "0cajgkfcwqgqdqyqf01hxji28n27jmj9nf0w3rbyw6l5dffgch0n"
   }
  },
  {
@@ -85017,8 +85105,8 @@
   "repo": "tyler-dodge/org-runbook",
   "unstable": {
    "version": [
-    20230330,
-    325
+    20230411,
+    1806
    ],
    "deps": [
     "dash",
@@ -85029,8 +85117,8 @@
     "s",
     "seq"
    ],
-   "commit": "3de6e4e31cd240a2ba128287a3d1bc550c253144",
-   "sha256": "0cvyilxds02mqp8vrp07kbpfzphz3wdsp0v7nv35vw6sx3n4l6nm"
+   "commit": "f9dcc1c9262752a2ecb561578fa01d58f8ad32aa",
+   "sha256": "0975z2rvjpcfxbnd5i08y49y4rhh29k4hk4g5wfpy7cnj4kh6p7a"
   },
   "stable": {
    "version": [
@@ -85540,15 +85628,15 @@
   "url": "https://repo.or.cz/org-tag-beautify.git",
   "unstable": {
    "version": [
-    20230331,
-    240
+    20230402,
+    554
    ],
    "deps": [
     "all-the-icons",
     "org-pretty-tags"
    ],
-   "commit": "d6a9bb1431e848bcf8cb8f07c9290d29d039814d",
-   "sha256": "0zmqyq1i21238j60x7p1dihhfx6r7m0c3vizb9x2qvfnga0v19mc"
+   "commit": "a9ec18a5b8132178b1c9f5a9e00680f4af295ba3",
+   "sha256": "03s266mlpgq1fy9gmmjfxx0m4hvh1qvvr0ysk3sm0qngvrb104p2"
   }
  },
  {
@@ -85662,6 +85750,24 @@
    "sha256": "12fksqi9flf84h1lbmbcjnqxa7dairp50wvlwfhbp1hbb8l9z63a"
   }
  },
+ {
+  "ename": "org-tidy",
+  "commit": "47c3731d47cd408457a677230d525e7ba6baf7c0",
+  "sha256": "0k8hm6vlmwzvqjfs0yh8jxgizlmfrd7crc4p29lizp4dfp17b1fj",
+  "fetcher": "github",
+  "repo": "jxq0/org-tidy",
+  "unstable": {
+   "version": [
+    20230404,
+    1119
+   ],
+   "deps": [
+    "dash"
+   ],
+   "commit": "2acf3f9b132bed43ae1c869140bdcc4d2fb7e0eb",
+   "sha256": "1x6pkhr4isyw3b0gzpdjya09m2wizrllyzzk5ki7zgjlqkzcpb94"
+  }
+ },
  {
   "ename": "org-time-budgets",
   "commit": "776b58b433ab7dde5870300d288c3e6734fc32c0",
@@ -86647,20 +86753,20 @@
   "repo": "tgbugs/orgstrap",
   "unstable": {
    "version": [
-    20230327,
-    650
+    20230408,
+    2232
    ],
-   "commit": "045600b52dc5277b4fe4ec11fe140b1e7240f1f9",
-   "sha256": "0w9qylxy97ha2wmp3hz6ipiydff4hkpa54cwz52dv1lzl9xcbz84"
+   "commit": "f35bccde556b0f82515e79ee69f4379469276356",
+   "sha256": "1z0zwx2ccyzd5rk93xffz3h9c8b8riadkx5n9k38p2agnsq07h52"
   },
   "stable": {
    "version": [
     1,
     5,
-    3
+    5
    ],
-   "commit": "3cf0fec936fc0dc72bd7bd970fa91d445e763af4",
-   "sha256": "1kljqbwjz102igpygijxnrs0cmiwn1xnyxn7fxqblfb1l7s29dkw"
+   "commit": "f35bccde556b0f82515e79ee69f4379469276356",
+   "sha256": "1z0zwx2ccyzd5rk93xffz3h9c8b8riadkx5n9k38p2agnsq07h52"
   }
  },
  {
@@ -86879,25 +86985,25 @@
   "repo": "minad/osm",
   "unstable": {
    "version": [
-    20230314,
-    155
+    20230417,
+    1827
    ],
    "deps": [
     "compat"
    ],
-   "commit": "8246774ad883c097dd63e95f114bbc825ac04cff",
-   "sha256": "0dih2nsyfybbnksr89ljma9sm8yny2dw943wdwfd3ygnhjd2sblp"
+   "commit": "ce8512d793cbe99f2406551bc84ad534a7a37893",
+   "sha256": "1g4scrk7cgdlfyfaycq0576p5kiycy2jsq3iigppz7iky3xiqa9c"
   },
   "stable": {
    "version": [
     0,
-    10
+    11
    ],
    "deps": [
     "compat"
    ],
-   "commit": "c3fbc813f2e76c71056bf6e28ae3a997f33718d1",
-   "sha256": "07caffh30sgmcbhxqk3wfpml3310ldvwkqbh19czq7nx4llynixc"
+   "commit": "ce8512d793cbe99f2406551bc84ad534a7a37893",
+   "sha256": "1g4scrk7cgdlfyfaycq0576p5kiycy2jsq3iigppz7iky3xiqa9c"
   }
  },
  {
@@ -87184,14 +87290,14 @@
   "repo": "tarsius/outline-minor-faces",
   "unstable": {
    "version": [
-    20230312,
-    1635
+    20230407,
+    1051
    ],
    "deps": [
     "compat"
    ],
-   "commit": "02170814fe6feb14b31cf00af7c8c2df5918fd12",
-   "sha256": "0v43b1zww673fv1ydh1cb1lwsz59jkd0aspi2ndnnyy2qd3vfnnp"
+   "commit": "0e7cd26d4ebe9a1c842645bd3535fc835d16fdf4",
+   "sha256": "07wkhs546j3xnlwpvndf17bk5h4ah2xm51gbqvgzklm1ah91dp14"
   },
   "stable": {
    "version": [
@@ -87871,16 +87977,16 @@
   "repo": "zzamboni/ox-leanpub",
   "unstable": {
    "version": [
-    20201129,
-    2027
+    20230415,
+    2139
    ],
    "deps": [
     "org",
     "ox-gfm",
     "s"
    ],
-   "commit": "8a00843a2a58e0c43cb53080d1005c619e4a9c88",
-   "sha256": "0yxzhgjkipy632jhw83l8cz5s7727m87sj6ldpzdh57w1abklidq"
+   "commit": "e8cd440632fd46812d7311360f565828a12380b7",
+   "sha256": "0v2lrmak1lhaccwm2a68z4w554ng38wpk0sbw2qaj8qn03gv9dn4"
   }
  },
  {
@@ -87891,11 +87997,11 @@
   "repo": "DamienCassou/ox-linuxmag-fr",
   "unstable": {
    "version": [
-    20230215,
-    2020
+    20230417,
+    1134
    ],
-   "commit": "2c06d5441e9e67c3ce419bc84b1d4612f64ff40b",
-   "sha256": "0azg5c7q3dl8v8162x9nmanh55f9drfkclmrhawmnjbk0m2sj8la"
+   "commit": "4eeebd75349853e3131d5358cd653a145322ea02",
+   "sha256": "1v40g6nvslyajnzfjfyzr55gvy320kmddkbq6qfdxnnw9ms6mq5k"
   },
   "stable": {
    "version": [
@@ -88151,14 +88257,14 @@
   "repo": "BenedictHW/ox-rss",
   "unstable": {
    "version": [
-    20230324,
-    157
+    20230408,
+    231
    ],
    "deps": [
     "org"
    ],
-   "commit": "aceff7c50e9d8ace97cefc09ca265a11e75e4d68",
-   "sha256": "1xj0dp2v1f6fswx9vi681wh80c6njczbz7n3h8llyakj454ik3vv"
+   "commit": "ee7347fca8f10a4b53075a8d1e3cac3aff6e6dac",
+   "sha256": "19fz5vvad8j3p1sm39spmby1h3h9djw5hlvwsdssk6bdpmvlcjp0"
   }
  },
  {
@@ -88212,7 +88318,7 @@
    "deps": [
     "org"
    ],
-   "commit": "85c617200587eb3f7954c278b6cde44f8d43fd87",
+   "commit": "c2d34f170f470461aeec983b778e9d165bdb4d1f",
    "sha256": "02z8fdc7lcj10xh3ix58ddk96wqkrxxgsfsc1061c62fq1b6l5bs"
   }
  },
@@ -88579,11 +88685,11 @@
   "repo": "melpa/package-build",
   "unstable": {
    "version": [
-    20230329,
-    1735
+    20230409,
+    1829
    ],
-   "commit": "70ad610a996f6289cc24586af6ca885f784688fc",
-   "sha256": "0b43ayzpqj1349lyd411n948mql96a8jhiwbg13mxdn5xcskf7bn"
+   "commit": "53e9c5c7ecf47e55d1e725df3d546f58574db0d7",
+   "sha256": "0ax7g9d6k2dgnvdcfncqxwyzjwfc4v59rmxkih6diccymhqn0k0c"
   },
   "stable": {
    "version": [
@@ -89057,15 +89163,15 @@
   "repo": "joostkremers/pandoc-mode",
   "unstable": {
    "version": [
-    20221128,
-    2034
+    20230416,
+    952
    ],
    "deps": [
     "dash",
     "hydra"
    ],
-   "commit": "8f955abec9c1d75acd9b03389b90a276ec4e2137",
-   "sha256": "0jpjd3vhwc85vrp050qr7gmxm661m248pv3mndjq5w6z4862annm"
+   "commit": "da3f0f5238a8b1e5f09f2ec97e683dc488d25be0",
+   "sha256": "0azplwy3r29pczgdh4jvwxwr7qvbpsja2748qy4k8i0nj7h26i1v"
   },
   "stable": {
    "version": [
@@ -90226,15 +90332,15 @@
   "repo": "vedang/pdf-tools",
   "unstable": {
    "version": [
-    20230322,
-    1541
+    20230404,
+    327
    ],
    "deps": [
     "let-alist",
     "tablist"
    ],
-   "commit": "dea468796d7a20c7b28bc4360d0663cb1dc010fd",
-   "sha256": "1y01nkj4q5y6w9qylc8xhi0wlkq6nk9i8548na1jn0nnynwab85q"
+   "commit": "7ff6293a25baaae65651b3e1c54b61208279a7ef",
+   "sha256": "0cc80k7xfy4j636afzfl8bljqzdwspy328q6ds2qvsfz82paca2p"
   },
   "stable": {
    "version": [
@@ -91219,11 +91325,11 @@
   "repo": "emacs-php/php-mode",
   "unstable": {
    "version": [
-    20230318,
-    2134
+    20230410,
+    1821
    ],
-   "commit": "47e0813079cea6243139da2b6efedd36940367c8",
-   "sha256": "135hgrccpmn7z2228w98hwv9khdmfja89gmkg9im4s6daph4y5lc"
+   "commit": "a8194bc884535eb7e8df9bed18658a5101724b3c",
+   "sha256": "114x9cwgj62nqan8bd149axz6m0sw5k4r5714g7m0qag5l4rplxj"
   },
   "stable": {
    "version": [
@@ -91282,28 +91388,26 @@
   "repo": "emacs-php/php-runtime.el",
   "unstable": {
    "version": [
-    20221009,
-    1955
+    20230404,
+    1713
    ],
    "deps": [
-    "s"
+    "compat"
    ],
-   "commit": "36e6ae862cb02104b5782a563f0a5846c00e0082",
-   "sha256": "1nv67f9ydpfjbaj0wxx4w98d37jrs51drjpkmih15b3ymfqcjh22"
+   "commit": "ba64f30e716f89f9cf2c3bd44c5d00da69736868",
+   "sha256": "0642n7cf3vn90gm7a2bvy264mjq5ar20aw5lh79ls55i4mryvqnr"
   },
   "stable": {
    "version": [
     0,
-    2,
-    0
+    3,
+    1
    ],
    "deps": [
-    "cl-lib",
-    "f",
-    "s"
+    "compat"
    ],
-   "commit": "017e0e70f07d6b25e37d5c5f4d271a914b677631",
-   "sha256": "1c74xd6p3hfanpd4920agvnar9rjbyvz33kwrzw9vywzrs68ncvh"
+   "commit": "ba64f30e716f89f9cf2c3bd44c5d00da69736868",
+   "sha256": "0642n7cf3vn90gm7a2bvy264mjq5ar20aw5lh79ls55i4mryvqnr"
   }
  },
  {
@@ -91367,28 +91471,30 @@
   "repo": "emacs-php/phpstan.el",
   "unstable": {
    "version": [
-    20230331,
-    1230
+    20230417,
+    1142
    ],
    "deps": [
     "compat",
     "php-mode",
     "php-runtime"
    ],
-   "commit": "a4193de889c68d195a109fc239857f70728bce4e",
-   "sha256": "1269l0andph861mh8qp00i2qh59k0vz0nxk1xnmaj24kaways79g"
+   "commit": "2dc25cb2f3d83484ea0eb063c9ffca8148828a2b",
+   "sha256": "0drsp230nxs336zzfy8gjr7r3p7m8w9rp4ih1zjwarzl1svpp7yp"
   },
   "stable": {
    "version": [
     0,
-    6,
-    0
+    7,
+    2
    ],
    "deps": [
-    "php-mode"
+    "compat",
+    "php-mode",
+    "php-runtime"
    ],
-   "commit": "0869b152f82a76138daa53e953285936b9d558bd",
-   "sha256": "1xm5i658pf1lb4bfpy6zy5msanhia8r9j7v7rx72amkksja3hwnj"
+   "commit": "2dc25cb2f3d83484ea0eb063c9ffca8148828a2b",
+   "sha256": "0drsp230nxs336zzfy8gjr7r3p7m8w9rp4ih1zjwarzl1svpp7yp"
   }
  },
  {
@@ -92758,16 +92864,16 @@
   "repo": "polymode/poly-R",
   "unstable": {
    "version": [
-    20230303,
-    1140
+    20230416,
+    1454
    ],
    "deps": [
     "poly-markdown",
     "poly-noweb",
     "polymode"
    ],
-   "commit": "f2e85391efe2d5a9516687422b4784d185af5241",
-   "sha256": "0i6wjmqanzngk3jh9lmm2i54hy0m9zg420ky2f8jqgqjykfpx6fs"
+   "commit": "8024e852cfca642dea2045a41b2033baa2f1f9a5",
+   "sha256": "1r4cbvvg1fjyq18ap1mj7gpvgllpc6hf6g7nf697vgwmahlb7jgf"
   },
   "stable": {
    "version": [
@@ -93575,11 +93681,11 @@
   "repo": "tumashu/posframe",
   "unstable": {
    "version": [
-    20230321,
-    211
+    20230420,
+    643
    ],
-   "commit": "b00f1386ca4e251a5c3d8985d313217e56e42a7e",
-   "sha256": "0v6sl155dhxa7vmbpaihdsqpq1a50c3jfa3qi6gz6wpx5myakrgn"
+   "commit": "424fa9bfc990da7a8d0e4edc5f69169dfe7db45c",
+   "sha256": "1ny5wr9f613zarg4hfwjk4b3cvzjfabn4w22k8ynqxs4lg3f17gw"
   },
   "stable": {
    "version": [
@@ -93757,15 +93863,15 @@
   "repo": "SavchenkoValeriy/emacs-powerthesaurus",
   "unstable": {
    "version": [
-    20230401,
-    1906
+    20230402,
+    1904
    ],
    "deps": [
     "jeison",
     "s"
    ],
-   "commit": "30ad1e81c95942edd52f650c4af5e9d9162715b1",
-   "sha256": "1dbym2ls8srrxgd7r8nd4ms6lak89l1iarrkl3cdk822sakdibv0"
+   "commit": "782df1d92f95acc100bc33d4b5f17fe6bad88682",
+   "sha256": "1wc1rlbx05q7pckj5gbp972qa3x8x74dp2s84fsj34qlfg8994ib"
   },
   "stable": {
    "version": [
@@ -94254,14 +94360,14 @@
   "repo": "alphapapa/prism.el",
   "unstable": {
    "version": [
-    20220716,
-    40
+    20230416,
+    626
    ],
    "deps": [
     "dash"
    ],
-   "commit": "9cf6b5e3bcb6044567f3911a4adb796e0c61f207",
-   "sha256": "1j2ifn1nc94b07ypifimmb6v13askcd93063pppjqjsh1qzm8s6n"
+   "commit": "2dc7c283455c8846dbf3c725fd7aacdec6c0ebcb",
+   "sha256": "1nm0ryk8bwcph8kzgbbhcwgng425j6nv9r95ka82sqb83nd1y99i"
   },
   "stable": {
    "version": [
@@ -95120,11 +95226,11 @@
   "repo": "ProofGeneral/PG",
   "unstable": {
    "version": [
-    20230326,
-    2334
+    20230414,
+    931
    ],
-   "commit": "78a555a12dd40348fb098331a20aa6fd663c152d",
-   "sha256": "024p430a3k7knfvqp2c9m9l08841zxggwlvy9ziqn5fcf8ipaqxr"
+   "commit": "dac9b5d32ec1404d35e3dd83070591806f8977b0",
+   "sha256": "0nr80w94i7v17hbgxr751v4hl2yxr960ydci25aj7xk74589bcgf"
   },
   "stable": {
    "version": [
@@ -95224,19 +95330,19 @@
   "repo": "protocolbuffers/protobuf",
   "unstable": {
    "version": [
-    20230310,
-    1557
+    20230412,
+    2243
    ],
-   "commit": "81f89d509d6771dcccb619cbe26ac86cec472582",
-   "sha256": "0c2z0kz5rjy7rixn28xs2ma5r24v3m9rcbk43z6dirdh77m064rj"
+   "commit": "482156c0f96dd670b9f1ba4f946e66edeb04535f",
+   "sha256": "1bi1i8mm80z1lbzpxqkx9p4f87cc48fljnpm61f0ibg35vr4lz5q"
   },
   "stable": {
    "version": [
     22,
-    2
+    3
    ],
-   "commit": "81f89d509d6771dcccb619cbe26ac86cec472582",
-   "sha256": "0c2z0kz5rjy7rixn28xs2ma5r24v3m9rcbk43z6dirdh77m064rj"
+   "commit": "482156c0f96dd670b9f1ba4f946e66edeb04535f",
+   "sha256": "1bi1i8mm80z1lbzpxqkx9p4f87cc48fljnpm61f0ibg35vr4lz5q"
   }
  },
  {
@@ -95247,20 +95353,20 @@
   "url": "https://git.ookami.one/cgit/protobuf-ts-mode",
   "unstable": {
    "version": [
-    20230207,
-    341
+    20230410,
+    855
    ],
-   "commit": "3076f25bd5ce05f4a4a5840506c3a5a2c0e839d9",
-   "sha256": "04zqi7anmwzrsgg5clbvilbmi7hg0m29gyr4cym871q73xgi2vmr"
+   "commit": "cde61510b711d90bf2978ca4cbd3f36fce8b4c3e",
+   "sha256": "1rzsvzwlpgghfg8brrhzqpiskb8v7ig2jwsr43f423d64a2i7azq"
   },
   "stable": {
    "version": [
     1,
     0,
-    1
+    2
    ],
-   "commit": "3076f25bd5ce05f4a4a5840506c3a5a2c0e839d9",
-   "sha256": "04zqi7anmwzrsgg5clbvilbmi7hg0m29gyr4cym871q73xgi2vmr"
+   "commit": "cde61510b711d90bf2978ca4cbd3f36fce8b4c3e",
+   "sha256": "1rzsvzwlpgghfg8brrhzqpiskb8v7ig2jwsr43f423d64a2i7azq"
   }
  },
  {
@@ -96225,28 +96331,28 @@
   "repo": "tumashu/pyim",
   "unstable": {
    "version": [
-    20230316,
-    716
+    20230412,
+    134
    ],
    "deps": [
     "async",
     "xr"
    ],
-   "commit": "6cc5b76a947938b3b9e842423497a1875b7ca1a0",
-   "sha256": "0qxf88y2w1bbv5z98pnq0g4949p2iv5s70nb431aw7hnl0kvgyia"
+   "commit": "4c953701a368e1433bf91fd19766d76c9b496825",
+   "sha256": "08im5a335n3nkfsbcl417lvad7j8apqm2dk61jqlw16djql1h0mf"
   },
   "stable": {
    "version": [
     5,
     3,
-    1
+    2
    ],
    "deps": [
     "async",
     "xr"
    ],
-   "commit": "6cc5b76a947938b3b9e842423497a1875b7ca1a0",
-   "sha256": "0qxf88y2w1bbv5z98pnq0g4949p2iv5s70nb431aw7hnl0kvgyia"
+   "commit": "4c953701a368e1433bf91fd19766d76c9b496825",
+   "sha256": "08im5a335n3nkfsbcl417lvad7j8apqm2dk61jqlw16djql1h0mf"
   }
  },
  {
@@ -96735,11 +96841,14 @@
   "repo": "jdtsmith/python-mls",
   "unstable": {
    "version": [
-    20230218,
-    2131
+    20230407,
+    2139
+   ],
+   "deps": [
+    "compat"
    ],
-   "commit": "7d0167ecd71b8a2b9cedc08a490107c36b9ada43",
-   "sha256": "1z4kgzw3al8mldzm0h697r2dig0fia5kicd5r1fv7j32wmp5qxcf"
+   "commit": "0dd0bb1eb8e580093bc35ee5610f894d4464d386",
+   "sha256": "1b7m1y8bwrwv7j79gvr441yjyfa95nih18fd3jyy3k6iaazwwagv"
   },
   "stable": {
    "version": [
@@ -96954,11 +97063,11 @@
   "repo": "psaris/q-mode",
   "unstable": {
    "version": [
-    20221224,
-    2024
+    20230412,
+    53
    ],
-   "commit": "e18a7b40e876a5502d9d2d6d16a356295c555fab",
-   "sha256": "0p5m2hxmf7r9hr00kjhjgpvl2ddk4hwaw9s0m6rlpg9x24bmnzqs"
+   "commit": "d89b359d5a26234336487ab4e42eb5878ad3c5a5",
+   "sha256": "0632mh9yhs4cs8xzq7d86gyklvzvvlja729d6vlzam3nw6s89c4d"
   }
  },
  {
@@ -98487,11 +98596,11 @@
   "repo": "reasonml-editor/reason-mode",
   "unstable": {
    "version": [
-    20200929,
-    1606
+    20230405,
+    517
    ],
-   "commit": "5690544a7091630e0ea0023bbbd57a733cea8bde",
-   "sha256": "1iha4jgdyhmia591aqkzdnv3333pj2x14g814qkil71na4z23y8j"
+   "commit": "d657ff75572a8ea7eda6fe22ada3a2ebf5bc6119",
+   "sha256": "07qz5509yw76x0jbbiz80lvp0qmg00bzappcl8n3mkfwwnhwmg0w"
   },
   "stable": {
    "version": [
@@ -98768,14 +98877,14 @@
   "repo": "minad/recursion-indicator",
   "unstable": {
    "version": [
-    20230215,
-    720
+    20230410,
+    1753
    ],
    "deps": [
     "compat"
    ],
-   "commit": "31b67c17467fd8808efdc9875c9e8115f7b4b534",
-   "sha256": "1j3q99hlzr6is7w0062mfryqkw3nld3md0qwqgbklzhxngy3vpfi"
+   "commit": "95eb885d8719e5e31a42fc99a6a76812fd38df8d",
+   "sha256": "0jrp79glc93zr18m8jr8a7yvgy0pd0k4mxbr1hdcg3bfjx8vlqgk"
   },
   "stable": {
    "version": [
@@ -99105,11 +99214,11 @@
   "repo": "alvarogonzalezsotillo/region-occurrences-highlighter",
   "unstable": {
    "version": [
-    20230221,
-    1803
+    20230408,
+    1404
    ],
-   "commit": "9c2a3193ccf32f8fa48578a6b8826b2959dac120",
-   "sha256": "0qj9vnl5zqw288aw84nrwy21fqzi40b2yiv0g4km8y5pq7w13rw2"
+   "commit": "3fbac20154035d75238facbc3b881ab3b47ab711",
+   "sha256": "13l2kjkxmmsq8ad07pkdrfwzfr0wp2cx4vz6j4ac0z3nfhng11b1"
   }
  },
  {
@@ -101252,16 +101361,16 @@
   "repo": "semenInRussia/emacs-run-command-recipes",
   "unstable": {
    "version": [
-    20230202,
-    1326
+    20230406,
+    1757
    ],
    "deps": [
     "dash",
     "f",
     "run-command"
    ],
-   "commit": "60e6fdbe6e8bea3871674a0e5779324ed5dbd318",
-   "sha256": "0ngdxnjz3mvxyzmg00rs9mxy6b2zg86nsplhn0vmbxln133p73jr"
+   "commit": "adbde3fddd67f1f40b3374c1696af03ac9b72e5e",
+   "sha256": "0k111i5y3sr9pzxv1s7g7sbz700ycz4sz0y7p51c1hgbn0b05x2k"
   }
  },
  {
@@ -102090,16 +102199,17 @@
   "repo": "teeann/scholar-import",
   "unstable": {
    "version": [
-    20220730,
-    431
+    20230412,
+    1413
    ],
    "deps": [
     "org",
+    "parsebib",
     "request",
     "s"
    ],
-   "commit": "7cb04af45f1ed1db30d6e7788803e578c641b3b6",
-   "sha256": "00v9zl25vs71qsjxq54rcyj10b6m8nxvzfy8x6anxmis0r5g4f8k"
+   "commit": "2456367578caa7fd768e30238ce080687faa0a25",
+   "sha256": "1jgandx2zs6m921jxhb476g7ldh7paa7qlwjy9lzzn3cfgb18r8w"
   }
  },
  {
@@ -102685,21 +102795,6 @@
    "sha256": "1h1b48s2iirswdlvfz41jbflm4x09ksc2lycrc1awzlwd6r8hdhg"
   }
  },
- {
-  "ename": "seen-mode",
-  "commit": "a3645b08cb46e3d91081da7baa982b5283918447",
-  "sha256": "0q8hz7m7yx3hlmjxg2fzpa5yy6wv97az3m3bn9c0bgbcidip147k",
-  "fetcher": "sourcehut",
-  "repo": "shiorid/seen.el",
-  "unstable": {
-   "version": [
-    20210311,
-    1935
-   ],
-   "commit": "57c960d76ad3dc551ac5a57ebe8682ef9fdc6d31",
-   "sha256": "1bn6jrvnz4bh7jm0a4g9z29zld5lm6jc77gh0i5m9ia38wzr00jx"
-  }
- },
  {
   "ename": "seethru",
   "commit": "7945732d9789143b386603dd7c96ef14ba68ddaf",
@@ -103040,6 +103135,21 @@
    "sha256": "1wpr37gwkly0jl0m8kh7f1pkp9dwg5i1r3bpx3sd1z8c57sfn8da"
   }
  },
+ {
+  "ename": "sentex",
+  "commit": "5a98fa15b4c70676cb1e2f3afecc0e52916b80f2",
+  "sha256": "1n1fw66n293dhha9ajxgfvafxh3sdlwn95i748fi8hd8mr129ylg",
+  "fetcher": "codeberg",
+  "repo": "martianh/sentex",
+  "unstable": {
+   "version": [
+    20230411,
+    1650
+   ],
+   "commit": "ab96ee0e9856222aaad6b085cf4ca0c5dda73789",
+   "sha256": "02phy6nivjamr3fjffx8ir740dwjpm6xqh7jhsf3kd77bgcqdcx5"
+  }
+ },
  {
   "ename": "seoul256-theme",
   "commit": "855ea20024b606314f8590129259747cac0bcc97",
@@ -103063,15 +103173,15 @@
   "repo": "twlz0ne/separedit.el",
   "unstable": {
    "version": [
-    20230401,
-    1144
+    20230403,
+    1242
    ],
    "deps": [
     "dash",
     "edit-indirect"
    ],
-   "commit": "5a954c50654d39c3a9233fe17aa5fcbb45524c32",
-   "sha256": "0xnkaf054n395jqqs56f03dyk9mpgv5r1psc4aqsghac9k7x15dh"
+   "commit": "8344e7338a0ab7968cab807e0073934a8444559d",
+   "sha256": "1w590fgsgm5vxqj5951fks79s1xwkdss3v1k9xbqh7jq0zzmiq10"
   },
   "stable": {
    "version": [
@@ -103195,42 +103305,6 @@
    "sha256": "15lx6qvmq3vp84ys8dzbx1nzxcnzlq41whawc2yhrnd1dbq4mv2d"
   }
  },
- {
-  "ename": "serverspec",
-  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
-  "sha256": "0avyii5xif5dxipmrgf1slp09g8j73565bkc1a1j07p08vrap9c5",
-  "fetcher": "github",
-  "repo": "k1LoW/emacs-serverspec",
-  "unstable": {
-   "version": [
-    20150623,
-    1155
-   ],
-   "deps": [
-    "dash",
-    "f",
-    "helm",
-    "s"
-   ],
-   "commit": "b6dfe82af9869438de5e5d860ced196641f372c0",
-   "sha256": "1h58q41wixjlapia1ggf83jxcllq7492k55mc0fq7hbx3hw1q1y2"
-  },
-  "stable": {
-   "version": [
-    0,
-    0,
-    7
-   ],
-   "deps": [
-    "dash",
-    "f",
-    "helm",
-    "s"
-   ],
-   "commit": "b6dfe82af9869438de5e5d860ced196641f372c0",
-   "sha256": "1h58q41wixjlapia1ggf83jxcllq7492k55mc0fq7hbx3hw1q1y2"
-  }
- },
  {
   "ename": "services",
   "commit": "beb91b4397f6e35a1d5c73a127d8cd7fc9201935",
@@ -104437,11 +104511,11 @@
   "repo": "emacs-sideline/sideline",
   "unstable": {
    "version": [
-    20230216,
-    843
+    20230411,
+    1926
    ],
-   "commit": "0441f2c308eb9316f01d721a949ba73b6df8c4c7",
-   "sha256": "0jgkq8x0p291j8rig2hp1hcxiyf8ln9nh8jdbnhiijk229v3wka2"
+   "commit": "77c363239e3edce287eb15d59e3c28b21d8ddb79",
+   "sha256": "1i02v8plyhjhqqn9y4f9llvpbhv3fvrb70vbqbyxqcqz0i1vgp53"
   },
   "stable": {
    "version": [
@@ -104461,15 +104535,15 @@
   "repo": "emacs-sideline/sideline-blame",
   "unstable": {
    "version": [
-    20221231,
-    1636
+    20230406,
+    2312
    ],
    "deps": [
     "sideline",
     "vc-msg"
    ],
-   "commit": "1a1d80a71bdabe77fe2a33cd681b7188f193acfc",
-   "sha256": "1w05825diivgbbbggval1drhnipi4iib1hv5ccr74rpwyixvm4hr"
+   "commit": "4d3343795bc95662adb65c85bcbb41947862699f",
+   "sha256": "171ax9zm6r754gk2bf5vd0k4l4jxcz2v6y9gnwkslz9bl4g3pcal"
   },
   "stable": {
    "version": [
@@ -104493,16 +104567,16 @@
   "repo": "emacs-sideline/sideline-flycheck",
   "unstable": {
    "version": [
-    20230216,
-    859
+    20230402,
+    1816
    ],
    "deps": [
     "flycheck",
     "ht",
     "sideline"
    ],
-   "commit": "1f2f82d4383718a8dd2aff40cffafce4a8d0aca1",
-   "sha256": "0ksjjd2j377c8hrf378z6x5v8mn2s0q6fifx58l0zz3sw7y649l7"
+   "commit": "3d74a008835eff71899b9455cd00f989378fe70e",
+   "sha256": "0y2cn8b7nh5fjcra78pmrjrsb06if1jrrq5wng2n08h39x6fjwi4"
   },
   "stable": {
    "version": [
@@ -104526,14 +104600,14 @@
   "repo": "emacs-sideline/sideline-flymake",
   "unstable": {
    "version": [
-    20230216,
-    914
+    20230402,
+    1816
    ],
    "deps": [
     "sideline"
    ],
-   "commit": "e92fa5ca861ff5a54273aecde319974fe4aa9dda",
-   "sha256": "13h4bzqqcvygza2c8x7aalc1cpy3mv0g2rbh2r1991qksddyqvcx"
+   "commit": "316325cb050d13f33e83e7d7823e3730a70ecf4e",
+   "sha256": "1fkvj2azswczxc8s8vkw9kp7r2sv3369hc0wrwsrmv96hn3lcc4w"
   },
   "stable": {
    "version": [
@@ -105028,8 +105102,8 @@
   "repo": "magit/sisyphus",
   "unstable": {
    "version": [
-    20230213,
-    1152
+    20230415,
+    1850
    ],
    "deps": [
     "compat",
@@ -105037,8 +105111,8 @@
     "llama",
     "magit"
    ],
-   "commit": "1e6fd5ae0fb5384063e8b59d053bc5df7630cf5c",
-   "sha256": "0r0mvkd7i9n7d92lv4cjd69nprzva6zhn509i4zjdn4dapcqw6z9"
+   "commit": "c75298b35c40a2267e5b37689e4df7c8c970908b",
+   "sha256": "16b5sqf0ag387c2mbhjgdc0v7wvhzbhqy3r23gi0yvwlva860ppp"
   },
   "stable": {
    "version": [
@@ -105062,11 +105136,11 @@
   "repo": "mastro35/sixcolors-mode",
   "unstable": {
    "version": [
-    20221127,
-    1208
+    20230406,
+    1031
    ],
-   "commit": "fbcf57749ebc74d7b77d148da6c021b1a8e0f650",
-   "sha256": "072jcm4da8b9vjss4jyb3bs18qdrjdd6mlgp4xwy097ypfdyijm3"
+   "commit": "4124a8cf664b04a4bf4c39f7c3b7da3e480b99c8",
+   "sha256": "1gk5h51k3lk5d0q1k63xpq3q3gs07jgi3qg24f5g2m1q738l4rlr"
   }
  },
  {
@@ -105591,11 +105665,11 @@
   "repo": "joaotavora/sly",
   "unstable": {
    "version": [
-    20230327,
-    1434
+    20230411,
+    1523
    ],
-   "commit": "82b20a9a83209b4dbfbfb62a1536896aed5f85f7",
-   "sha256": "0dvr36qvb490gml0znay0slw63czp7azvajnv7srh8s0j8pqpcaj"
+   "commit": "149d7ef7844b3824b1df148295cedf6ff85c2b99",
+   "sha256": "08ix2l52c59q1v8ajjxs8vsclz14ggx6dgv7v9vh2cv0qhy8ylxm"
   }
  },
  {
@@ -106541,14 +106615,14 @@
   "repo": "kyleam/snakemake-mode",
   "unstable": {
    "version": [
-    20220223,
-    218
+    20230418,
+    147
    ],
    "deps": [
     "transient"
    ],
-   "commit": "78abd82f34a71b3fff7aa869de1b07a082f1f351",
-   "sha256": "1621pvbwq5b0kgk735w4dnpar30x3ckbhx18bdwv03rc7ngdnj8r"
+   "commit": "0c4c5b6a25735ac025ce124ace9f0259eb5198e9",
+   "sha256": "003sw5qxk0y4qn88fhd963gvlb6i7pa8g12hapv6g1l7xycx9lrz"
   },
   "stable": {
    "version": [
@@ -106764,26 +106838,26 @@
   "repo": "md-arif-shaikh/soccer",
   "unstable": {
    "version": [
-    20230401,
-    1442
+    20230410,
+    626
    ],
    "deps": [
     "dash"
    ],
-   "commit": "edf7aac57008d7b33ab44f3da317b3563f6e0b19",
-   "sha256": "00dd4cg2zpkz6zb3l3lvi9xnxhdvl48f49lz4n1r5ydhpls25b3x"
+   "commit": "c99a20c3af1011aa14bf2012d3b84cfa4282d0c2",
+   "sha256": "096pzffg3sz26dswfy83dvg8fvfn45kjp0xqbg61ilqda80592q8"
   },
   "stable": {
    "version": [
     1,
-    4,
+    5,
     0
    ],
    "deps": [
     "dash"
    ],
-   "commit": "aa7421aac10e528a904b29701be1bf26efae9d32",
-   "sha256": "14qr4wfckfzxa3f9n6hbpmxz91qdq8sp1jw0xrd2d4gfa09nf47s"
+   "commit": "4515eaa5e12613185f4569c79772db886dcfa2f7",
+   "sha256": "1l6cjn7dfg2kp9rqb69661q0c2v1jmxfr7by8r9pig5m6k98jvzc"
   }
  },
  {
@@ -106905,11 +106979,11 @@
   "repo": "bbatsov/solarized-emacs",
   "unstable": {
    "version": [
-    20220619,
-    1203
+    20230414,
+    1130
    ],
-   "commit": "94e7c342da1b04326028708e5503973d554bd828",
-   "sha256": "1a5s9j32v04sc5adly98y1zlx3q9i4m3b0zggrbgy56qk10yqdx4"
+   "commit": "3fc985e8b31a975ef9b983c53f691cf48e1e0899",
+   "sha256": "07bn1mqqkj3y6g8cd8mqry92arizzj8b518lfz81r1zmx5mq9p70"
   },
   "stable": {
    "version": [
@@ -107486,11 +107560,11 @@
   "repo": "nashamri/spacemacs-theme",
   "unstable": {
    "version": [
-    20230321,
-    2210
+    20230418,
+    2106
    ],
-   "commit": "05fe9bc750203960179d456ae4079d582561659c",
-   "sha256": "1vg77sbpx6p2a0mripifr23gmicf6y6xb7lg6nym9d2iarlw3nab"
+   "commit": "c98c156d1ffa73426ec6d6f87a5aaf5f44c9fea5",
+   "sha256": "12nrvpjmaq3037fq92nr1rq8s8d1zlh33v4wmi9dh3xnwx9hvpmh"
   },
   "stable": {
    "version": [
@@ -107524,11 +107598,11 @@
   "repo": "alvinfrancis/spark",
   "unstable": {
    "version": [
-    20211021,
-    1832
+    20230406,
+    2307
    ],
-   "commit": "c9af24a169b1f1aeba175f1f8d51abda113639af",
-   "sha256": "0ap9xq77i7a3cbrz6xiydkzj5k0866jinfnpfa2551r93x06rdh1"
+   "commit": "0e58e5122cbb46fb6d850e3b72487431a3696861",
+   "sha256": "1z3hf4rl4ycz82dh2aaw7n41yx60cz80rzczq1l8hrpp02fgrigm"
   }
  },
  {
@@ -107614,11 +107688,11 @@
   "repo": "condy0919/spdx.el",
   "unstable": {
    "version": [
-    20230324,
+    20230419,
     110
    ],
-   "commit": "bb787bfd385076a0a914dd656c6f776c36714e27",
-   "sha256": "003p2khdcyxyw1q6f5lb6iwzj1bjlv0myhm766xygkdrdzbl56jg"
+   "commit": "f8ec8996ff5e0f34f98aecd7363dc44c3a4e5a6f",
+   "sha256": "0as7b26cc033xp2r2498r0hpq8f7j78ybbv2gni3qmd0pvvrh7ab"
   }
  },
  {
@@ -108870,11 +108944,11 @@
   "repo": "motform/stimmung-themes",
   "unstable": {
    "version": [
-    20230328,
-    1245
+    20230420,
+    832
    ],
-   "commit": "edd330a418e39ca06c35993fa6ee6f6f4efea9ee",
-   "sha256": "0828hn49fwmqcvyw0czpjkfx8xw0gln3xxkxzmq85c94hsd53piv"
+   "commit": "968af8491f619a71334875b760fb6ddab63aefae",
+   "sha256": "0gll4hg432mvlmqcykx868jrriybaz9k9bs9pm96bd9mch7ppzbq"
   }
  },
  {
@@ -109107,17 +109181,17 @@
  },
  {
   "ename": "stripes",
-  "commit": "f4c7beb05435a70293806b729b6f35c2fc2e8ca4",
-  "sha256": "0pwkqqyhg6gkpj8qh84ylsvq6wjykkkmmil4igw7mn80gy15zd09",
-  "fetcher": "gitlab",
-  "repo": "stepnem/stripes-el",
+  "commit": "6f503b0d55c1c833b503d68f2169ddda63dfa371",
+  "sha256": "1ipwccpmblrcqnnbgvn1krmyqfsdj4mz81qd0n0dydn9c900k1wp",
+  "fetcher": "git",
+  "url": "https://git.smrk.net/stripes.el",
   "unstable": {
    "version": [
-    20220310,
-    2237
+    20230402,
+    1228
    ],
-   "commit": "618e40e0a9cf80decea32c8daecb1c9f6eae2991",
-   "sha256": "0yb8mnix056n6ll17w13afr9rap53bb542xqy5ywcg9ajc1gd4jz"
+   "commit": "4683c9020da14bb1c1f74b90d27a4d9fdc7a9147",
+   "sha256": "08gk3z185jhvl8azkn8rccgv72imp14rqw44mlszhrvqjafdd3z0"
   },
   "stable": {
    "version": [
@@ -110009,26 +110083,26 @@
   "repo": "abo-abo/swiper",
   "unstable": {
    "version": [
-    20230326,
-    1911
+    20230410,
+    1815
    ],
    "deps": [
     "ivy"
    ],
-   "commit": "e3164aae1e98ab7e3721e983463b6500c30e043f",
-   "sha256": "11s7w94mpns6ff9k8d73m39n9w76lkaygkxpdl04918j9xndjq4w"
+   "commit": "d28225e86f8dfb3825809ad287f759f95ee9e479",
+   "sha256": "16j5k96wllfjgcb1bn0rfm7x67yhr3kh5601b8rydlk768zjpq5v"
   },
   "stable": {
    "version": [
     0,
-    13,
-    4
+    14,
+    0
    ],
    "deps": [
     "ivy"
    ],
-   "commit": "8cf3f1821cbd1c266296bbd5e59582ae6b8b90a6",
-   "sha256": "1k8ja0cjdb13xi5b05rab3r0z53qkhjwjagxzw3fpzlyd7rxzi14"
+   "commit": "d28225e86f8dfb3825809ad287f759f95ee9e479",
+   "sha256": "16j5k96wllfjgcb1bn0rfm7x67yhr3kh5601b8rydlk768zjpq5v"
   }
  },
  {
@@ -110514,14 +110588,14 @@
   "repo": "emacs-berlin/syntactic-close",
   "unstable": {
    "version": [
-    20230326,
-    1211
+    20230416,
+    1201
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "5d97262a0210c5fb393a257e4a9f90e0f29bc8fd",
-   "sha256": "0gvfzxgimabgrvb1psvhs7259yx8ypg9cwgrnzvp6z2m1zvyqbrj"
+   "commit": "298376470548f211ed27caf753f550b064072bba",
+   "sha256": "1hrfk6r7hd3a6sn2if6skmyb8xr9ng1lmzwpb5g1svbm0x4gliqj"
   }
  },
  {
@@ -110913,6 +110987,21 @@
    "sha256": "1xd67s92gyr49v73j7r7cbhsc40bkw8aqh21whgbypdgzpyc7azc"
   }
  },
+ {
+  "ename": "tabgo",
+  "commit": "80bdcded3f79c12968f4884fabf89cc7380c3bf1",
+  "sha256": "0mdlxvim1pgps3mbflmjyp4zxbnlcrh5d7f7p75lrwnjqf44byna",
+  "fetcher": "github",
+  "repo": "isamert/tabgo.el",
+  "unstable": {
+   "version": [
+    20230411,
+    1708
+   ],
+   "commit": "d96bceb35a54ef43676ac6718fee9353fc86771d",
+   "sha256": "1dyi9fi6cilhzqqaj4q5shfdxcjmsxsldvd0a8pj0pyy0ng1dpqa"
+  }
+ },
  {
   "ename": "tablist",
   "commit": "6205f77bbb6c3a44146110f2a0e293cdf4280228",
@@ -111341,15 +111430,15 @@
   "repo": "zevlg/telega.el",
   "unstable": {
    "version": [
-    20230401,
-    1152
+    20230420,
+    958
    ],
    "deps": [
     "rainbow-identifiers",
     "visual-fill-column"
    ],
-   "commit": "2cf74907e4b6a109ac01bb52494845176833268c",
-   "sha256": "1kj53980bak2brgh73lllqi77q7p48wrcphz0bxlgblf0xybpaky"
+   "commit": "879a8c7afc8967942613b6b898d9ea8c1f3641bf",
+   "sha256": "1ic14hzzgjxpky1r3mz4v72si9hw8cw72420a9lnpdaiw99l8q7h"
   },
   "stable": {
    "version": [
@@ -111462,14 +111551,14 @@
   "repo": "minad/tempel",
   "unstable": {
    "version": [
-    20230305,
-    739
+    20230410,
+    1742
    ],
    "deps": [
     "compat"
    ],
-   "commit": "4ab5f3af92aab2a1aea1ec66d9086812fe310044",
-   "sha256": "0ph0vrylk3nf8si3zd7na6llnrv2453vb9skadf7p4ghnv97b5z1"
+   "commit": "94afb9b916a711c56f23183da93a103338e9f84e",
+   "sha256": "0nxpc7gjjpkvczry7gs3wh9m2kn12hjany38jlvdanpngrd86mjz"
   },
   "stable": {
    "version": [
@@ -111491,14 +111580,14 @@
   "repo": "Crandel/tempel-collection",
   "unstable": {
    "version": [
-    20230324,
-    941
+    20230419,
+    1521
    ],
    "deps": [
     "tempel"
    ],
-   "commit": "096eff3618f6cd600fdf61859f9e5dd1bae08182",
-   "sha256": "0lkh3agnddsc1v9zd6j27rzpbyr68bk65lpa1g4b56yx1w66abg6"
+   "commit": "8ae3c3e8a1122600965749545b478e6db55bf37e",
+   "sha256": "19y30pynvsxasxnirgqaqcbziajvnkj7mql0jr56g8pfzn8ag7dm"
   }
  },
  {
@@ -111657,16 +111746,16 @@
   "repo": "calliecameron/term-alert",
   "unstable": {
    "version": [
-    20210414,
-    1638
+    20230407,
+    1715
    ],
    "deps": [
     "alert",
     "f",
     "term-cmd"
    ],
-   "commit": "ca1b48ad911bc972b049f48fe0531e702dbc553c",
-   "sha256": "0jnv1011y521pc4rrjyrv1la6r1q2sb120lxf1nbns17wv86d0cd"
+   "commit": "8e7e744773e41355bcd9f5c911001be08bc79bec",
+   "sha256": "1lwsp5wpmss07hmpysvk3yifgzm5bk1rr7d1qmij46yn0r2q3wyk"
   },
   "stable": {
    "version": [
@@ -111690,15 +111779,15 @@
   "repo": "calliecameron/term-cmd",
   "unstable": {
    "version": [
-    20210417,
-    1447
+    20230407,
+    1704
    ],
    "deps": [
     "dash",
     "f"
    ],
-   "commit": "281b9a6d864ca85dc1451dc46baca98f48dc3f60",
-   "sha256": "1knijk9l8ipb882h8awwx18lh3q1yy13dyjp5gm36nw06212qxx2"
+   "commit": "26c5a8cb6b55ac0d6c6bc08f6ea1b1e53f6e2654",
+   "sha256": "04q7i9dbcbxylfy6qsxp6x1rg89ix9qdhpr6z2dc1w925bqv71m8"
   },
   "stable": {
    "version": [
@@ -112152,11 +112241,11 @@
   "repo": "emacsmirror/tex-smart-umlauts",
   "unstable": {
    "version": [
-    20190316,
-    2215
+    20230416,
+    2051
    ],
-   "commit": "f15ed781b1fb38bf3e46c481dd602c3999920b99",
-   "sha256": "11ky141a33vm961jpj1spz9wxb4mfgw8drqxg2a6yk2rinkf0wcl"
+   "commit": "b28bac71990e0442616157fdb64494179df5575e",
+   "sha256": "0dy7q4r9ac1ka3ikx2whgp2l5vhxfqwn0r4ys086s1fs36a1l7mx"
   }
  },
  {
@@ -112352,11 +112441,11 @@
   "repo": "monkeyjunglejuice/matrix-emacs-theme",
   "unstable": {
    "version": [
-    20230317,
-    338
+    20230402,
+    1218
    ],
-   "commit": "6e53d899c132d8f083c45aff034e041d5eb4d220",
-   "sha256": "1yiprl5m99s7ibsya3y53zkzd5ps7cwyss7ykbjfkxz0k6g1dkcl"
+   "commit": "b339285651e088bc51fa2fb51aa319fb70cab9a4",
+   "sha256": "1rnb3h8bhdrawfhlkp32y2r0rai2pxj71qsvpj62drjk582bkfjm"
   }
  },
  {
@@ -112382,20 +112471,26 @@
   "repo": "hadronzoo/theme-changer",
   "unstable": {
    "version": [
-    20201226,
-    2256
+    20230417,
+    1502
    ],
-   "commit": "57b8c579f134374a45bec9043feff6b29bb4f108",
-   "sha256": "01c3n5ngbyw2p8h82hi00pjjfkaqm5lz8mnj2c0v504v23zvs3kk"
+   "deps": [
+    "cl-lib"
+   ],
+   "commit": "2ff40a1750323a3547ca7a71c319971c8e1147ca",
+   "sha256": "08q7cmysajicxhryvcnsxajgd3b1fqr3wywxwkkha896wkjmhfnf"
   },
   "stable": {
    "version": [
     2,
-    1,
+    3,
     0
    ],
-   "commit": "d3d9c9f62a138958262ac5dd61837df427268611",
-   "sha256": "09vf3qs949n4iqzd14iq2kgvypwdwdv8ii8l5jcqfppgspd8m8yd"
+   "deps": [
+    "cl-lib"
+   ],
+   "commit": "2312851b08de2e810c0f51a405b413c039cc8d2f",
+   "sha256": "1lfhbxvm20lznw8hgnls9hz0vq2b40i8cn736h90r4r3cmqhrxfi"
   }
  },
  {
@@ -112546,21 +112641,21 @@
   "repo": "facebook/fbthrift",
   "unstable": {
    "version": [
-    20230327,
-    401
+    20230417,
+    336
    ],
-   "commit": "48771f2cb12529fdfb1f8765f4376b5a589bf4cc",
-   "sha256": "0i16dj0ldiysgcvlbygxvpzxd5j3612hssykbvpld2xb1jvc4jmg"
+   "commit": "775d2a2b5902991ea9c117dee6b91833c2ac03f8",
+   "sha256": "0y9gijcbqxj8yb0khyd6v94g7ba81vsp820ipnaavn28g0z58mwl"
   },
   "stable": {
    "version": [
     2023,
-    3,
-    27,
+    4,
+    17,
     0
    ],
-   "commit": "48771f2cb12529fdfb1f8765f4376b5a589bf4cc",
-   "sha256": "0i16dj0ldiysgcvlbygxvpzxd5j3612hssykbvpld2xb1jvc4jmg"
+   "commit": "775d2a2b5902991ea9c117dee6b91833c2ac03f8",
+   "sha256": "0y9gijcbqxj8yb0khyd6v94g7ba81vsp820ipnaavn28g0z58mwl"
   }
  },
  {
@@ -112712,14 +112807,14 @@
   "repo": "swflint/time-block-command",
   "unstable": {
    "version": [
-    20230326,
-    1904
+    20230410,
+    2110
    ],
    "deps": [
     "ts"
    ],
-   "commit": "90831463528a232414895b4905f67fa001550b9b",
-   "sha256": "1li58yyxpg3a79xwn1zcqa2y154qivmxf9nm9hj49djb2nh0v74l"
+   "commit": "02a7988f2a3d6124b48716fa341677f93da6eb30",
+   "sha256": "19im12bs1arjjllmvvjsfr84p4wrigglxjqkbqd2ikbz3kxidcj6"
   },
   "stable": {
    "version": [
@@ -113149,11 +113244,11 @@
   "repo": "vifon/tmsu.el",
   "unstable": {
    "version": [
-    20230322,
-    2344
+    20230419,
+    103
    ],
-   "commit": "567ba42958592e632bf611f004d24c09eb2eeac1",
-   "sha256": "1mzqw4ak32mahdylh934wxbcdcic1r4mxk4a28wfrb59ivv3gyna"
+   "commit": "024534c8795945bb6d9403747c51c0941f6b57ae",
+   "sha256": "05ybswza68lkmrpj86qdpwl48lz7jbnd8qpcajmyfg5hfffywbf4"
   }
  },
  {
@@ -113394,11 +113489,11 @@
   "repo": "gongo/emacs-toml",
   "unstable": {
    "version": [
-    20130903,
-    1255
+    20230411,
+    1449
    ],
-   "commit": "9633a6872928e737a2335aae1065768b23d8c3b3",
-   "sha256": "1b3bkla6i5nvanifxchph6ab6ldrskdf240hy4d27dkmmnr3pban"
+   "commit": "ee4a12bfc8c890c5e8b4bfa35837ce672a882967",
+   "sha256": "0dql85xzzgyqjfqzmmdsmc1dly8z952rz81pnj8r7gjkah1slbvd"
   },
   "stable": {
    "version": [
@@ -113493,11 +113588,11 @@
   "repo": "alphapapa/topsy.el",
   "unstable": {
    "version": [
-    20210831,
-    133
+    20230414,
+    1738
    ],
-   "commit": "8ae0976dfdbe4461c33ed44cf1dedc2c903b0bb0",
-   "sha256": "032i1prl2v5w4l37zjlqam7063s56nk61nj5l3ypmxp98yz9nrq8"
+   "commit": "149ee929dad667fd7668728d9b59dedb0183dfe5",
+   "sha256": "122xzikqcd5ycqb8gl19xy0l6pp6xm29viksmc0xl5kzxjvbcdyx"
   }
  },
  {
@@ -113927,14 +114022,14 @@
   "repo": "haji-ali/transient-extras",
   "unstable": {
    "version": [
-    20230317,
-    1118
+    20230418,
+    1112
    ],
    "deps": [
     "transient-extras"
    ],
-   "commit": "a9edac72cc0e29a8cae4340bcb63a5eae3eac130",
-   "sha256": "1fyiaiayyh58j61la9n0n2nm7jzisqg0ympr4fhvnw070b6p2v3b"
+   "commit": "00a4b22882399c0355a2026b1a1c98974e669e62",
+   "sha256": "1f04b7b735rwf0w8rl0i5q2kakyicwpcabqg3c3af7hgwwpd0c3d"
   }
  },
  {
@@ -114172,19 +114267,16 @@
   "repo": "ethan-leba/tree-edit",
   "unstable": {
    "version": [
-    20220407,
-    1629
+    20230419,
+    1753
    ],
    "deps": [
     "dash",
     "reazon",
-    "s",
-    "tree-sitter",
-    "tree-sitter-langs",
-    "tsc"
+    "s"
    ],
-   "commit": "774a1e9598617f334fcd31aa606c5e738012fb60",
-   "sha256": "1bc51pmrr37yf116vmw436y2gidr5410ya2vlylrh3scssyd6zgw"
+   "commit": "e15b61e7e4ff98c44e6684fd2007bd1cbb31570e",
+   "sha256": "03mrmp3hpf2r7d6y78rfx2frzh98wkzg8qkcdv5azdg36gb21wc2"
   }
  },
  {
@@ -114388,8 +114480,8 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20230323,
-    629
+    20230412,
+    1624
    ],
    "deps": [
     "ace-window",
@@ -114401,13 +114493,13 @@
     "pfuture",
     "s"
    ],
-   "commit": "a20d49ed62fa64a4164a9a3f25c102ec0a338367",
-   "sha256": "1spf9bnbvms4vgfd0cih5ran47qfxric3lvbnshgzkj34ib6gjll"
+   "commit": "26c16e997d2fa9c088042061c652ab0f6e839e2c",
+   "sha256": "1c9w083f1pqf63bqmm8ym4y2jwzn9wx3f4jydxff3dlx2crv08m8"
   },
   "stable": {
    "version": [
     3,
-    0
+    1
    ],
    "deps": [
     "ace-window",
@@ -114419,8 +114511,8 @@
     "pfuture",
     "s"
    ],
-   "commit": "861418d9d11b205930bd4555a40b430b9dde9dd4",
-   "sha256": "0l6pbfrkl0v1iyc43vyhchbcfy7cjhinn8pw07aq4ssh6lxil7kp"
+   "commit": "127485317a19254ca20ba1910d10edf7dbaa2d97",
+   "sha256": "1rs0l0k9fd8xav627944jfm518yillcmjbdrkzjw3xq1wx80pn95"
   }
  },
  {
@@ -114431,27 +114523,27 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20220911,
-    1427
+    20230408,
+    1109
    ],
    "deps": [
     "all-the-icons",
     "treemacs"
    ],
-   "commit": "861418d9d11b205930bd4555a40b430b9dde9dd4",
-   "sha256": "0l6pbfrkl0v1iyc43vyhchbcfy7cjhinn8pw07aq4ssh6lxil7kp"
+   "commit": "127485317a19254ca20ba1910d10edf7dbaa2d97",
+   "sha256": "1rs0l0k9fd8xav627944jfm518yillcmjbdrkzjw3xq1wx80pn95"
   },
   "stable": {
    "version": [
     3,
-    0
+    1
    ],
    "deps": [
     "all-the-icons",
     "treemacs"
    ],
-   "commit": "861418d9d11b205930bd4555a40b430b9dde9dd4",
-   "sha256": "0l6pbfrkl0v1iyc43vyhchbcfy7cjhinn8pw07aq4ssh6lxil7kp"
+   "commit": "127485317a19254ca20ba1910d10edf7dbaa2d97",
+   "sha256": "1rs0l0k9fd8xav627944jfm518yillcmjbdrkzjw3xq1wx80pn95"
   }
  },
  {
@@ -114462,27 +114554,27 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20220911,
-    1427
+    20230408,
+    1109
    ],
    "deps": [
     "evil",
     "treemacs"
    ],
-   "commit": "861418d9d11b205930bd4555a40b430b9dde9dd4",
-   "sha256": "0l6pbfrkl0v1iyc43vyhchbcfy7cjhinn8pw07aq4ssh6lxil7kp"
+   "commit": "127485317a19254ca20ba1910d10edf7dbaa2d97",
+   "sha256": "1rs0l0k9fd8xav627944jfm518yillcmjbdrkzjw3xq1wx80pn95"
   },
   "stable": {
    "version": [
     3,
-    0
+    1
    ],
    "deps": [
     "evil",
     "treemacs"
    ],
-   "commit": "861418d9d11b205930bd4555a40b430b9dde9dd4",
-   "sha256": "0l6pbfrkl0v1iyc43vyhchbcfy7cjhinn8pw07aq4ssh6lxil7kp"
+   "commit": "127485317a19254ca20ba1910d10edf7dbaa2d97",
+   "sha256": "1rs0l0k9fd8xav627944jfm518yillcmjbdrkzjw3xq1wx80pn95"
   }
  },
  {
@@ -114493,25 +114585,25 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20220915,
-    1626
+    20230408,
+    1109
    ],
    "deps": [
     "treemacs"
    ],
-   "commit": "1961981c81122b22ea70962f45c01feeb54c3800",
-   "sha256": "15nqx0m93dq05j29gn4ip937icizdrgwjiam4mlzpj014pd1bg66"
+   "commit": "127485317a19254ca20ba1910d10edf7dbaa2d97",
+   "sha256": "1rs0l0k9fd8xav627944jfm518yillcmjbdrkzjw3xq1wx80pn95"
   },
   "stable": {
    "version": [
     3,
-    0
+    1
    ],
    "deps": [
     "treemacs"
    ],
-   "commit": "861418d9d11b205930bd4555a40b430b9dde9dd4",
-   "sha256": "0l6pbfrkl0v1iyc43vyhchbcfy7cjhinn8pw07aq4ssh6lxil7kp"
+   "commit": "127485317a19254ca20ba1910d10edf7dbaa2d97",
+   "sha256": "1rs0l0k9fd8xav627944jfm518yillcmjbdrkzjw3xq1wx80pn95"
   }
  },
  {
@@ -114522,29 +114614,29 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20220917,
-    1026
+    20230408,
+    1109
    ],
    "deps": [
     "magit",
     "pfuture",
     "treemacs"
    ],
-   "commit": "13a8a060b784021f3d6bd7c27f2a0bcf6ea0d087",
-   "sha256": "0dv0jkw79nwb5j3lf22izdmsr8z3z2dcq9m7v9r7hbrqkslcj3hc"
+   "commit": "127485317a19254ca20ba1910d10edf7dbaa2d97",
+   "sha256": "1rs0l0k9fd8xav627944jfm518yillcmjbdrkzjw3xq1wx80pn95"
   },
   "stable": {
    "version": [
     3,
-    0
+    1
    ],
    "deps": [
     "magit",
     "pfuture",
     "treemacs"
    ],
-   "commit": "861418d9d11b205930bd4555a40b430b9dde9dd4",
-   "sha256": "0l6pbfrkl0v1iyc43vyhchbcfy7cjhinn8pw07aq4ssh6lxil7kp"
+   "commit": "127485317a19254ca20ba1910d10edf7dbaa2d97",
+   "sha256": "1rs0l0k9fd8xav627944jfm518yillcmjbdrkzjw3xq1wx80pn95"
   }
  },
  {
@@ -114555,29 +114647,29 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20220911,
-    1427
+    20230408,
+    1109
    ],
    "deps": [
     "dash",
     "persp-mode",
     "treemacs"
    ],
-   "commit": "861418d9d11b205930bd4555a40b430b9dde9dd4",
-   "sha256": "0l6pbfrkl0v1iyc43vyhchbcfy7cjhinn8pw07aq4ssh6lxil7kp"
+   "commit": "127485317a19254ca20ba1910d10edf7dbaa2d97",
+   "sha256": "1rs0l0k9fd8xav627944jfm518yillcmjbdrkzjw3xq1wx80pn95"
   },
   "stable": {
    "version": [
     3,
-    0
+    1
    ],
    "deps": [
     "dash",
     "persp-mode",
     "treemacs"
    ],
-   "commit": "861418d9d11b205930bd4555a40b430b9dde9dd4",
-   "sha256": "0l6pbfrkl0v1iyc43vyhchbcfy7cjhinn8pw07aq4ssh6lxil7kp"
+   "commit": "127485317a19254ca20ba1910d10edf7dbaa2d97",
+   "sha256": "1rs0l0k9fd8xav627944jfm518yillcmjbdrkzjw3xq1wx80pn95"
   }
  },
  {
@@ -114588,29 +114680,29 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20220911,
-    1427
+    20230408,
+    1109
    ],
    "deps": [
     "dash",
     "perspective",
     "treemacs"
    ],
-   "commit": "861418d9d11b205930bd4555a40b430b9dde9dd4",
-   "sha256": "0l6pbfrkl0v1iyc43vyhchbcfy7cjhinn8pw07aq4ssh6lxil7kp"
+   "commit": "127485317a19254ca20ba1910d10edf7dbaa2d97",
+   "sha256": "1rs0l0k9fd8xav627944jfm518yillcmjbdrkzjw3xq1wx80pn95"
   },
   "stable": {
    "version": [
     3,
-    0
+    1
    ],
    "deps": [
     "dash",
     "perspective",
     "treemacs"
    ],
-   "commit": "861418d9d11b205930bd4555a40b430b9dde9dd4",
-   "sha256": "0l6pbfrkl0v1iyc43vyhchbcfy7cjhinn8pw07aq4ssh6lxil7kp"
+   "commit": "127485317a19254ca20ba1910d10edf7dbaa2d97",
+   "sha256": "1rs0l0k9fd8xav627944jfm518yillcmjbdrkzjw3xq1wx80pn95"
   }
  },
  {
@@ -114621,27 +114713,27 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20220911,
-    1427
+    20230408,
+    1109
    ],
    "deps": [
     "projectile",
     "treemacs"
    ],
-   "commit": "861418d9d11b205930bd4555a40b430b9dde9dd4",
-   "sha256": "0l6pbfrkl0v1iyc43vyhchbcfy7cjhinn8pw07aq4ssh6lxil7kp"
+   "commit": "127485317a19254ca20ba1910d10edf7dbaa2d97",
+   "sha256": "1rs0l0k9fd8xav627944jfm518yillcmjbdrkzjw3xq1wx80pn95"
   },
   "stable": {
    "version": [
     3,
-    0
+    1
    ],
    "deps": [
     "projectile",
     "treemacs"
    ],
-   "commit": "861418d9d11b205930bd4555a40b430b9dde9dd4",
-   "sha256": "0l6pbfrkl0v1iyc43vyhchbcfy7cjhinn8pw07aq4ssh6lxil7kp"
+   "commit": "127485317a19254ca20ba1910d10edf7dbaa2d97",
+   "sha256": "1rs0l0k9fd8xav627944jfm518yillcmjbdrkzjw3xq1wx80pn95"
   }
  },
  {
@@ -114652,27 +114744,27 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20220911,
-    1427
+    20230408,
+    1109
    ],
    "deps": [
     "dash",
     "treemacs"
    ],
-   "commit": "861418d9d11b205930bd4555a40b430b9dde9dd4",
-   "sha256": "0l6pbfrkl0v1iyc43vyhchbcfy7cjhinn8pw07aq4ssh6lxil7kp"
+   "commit": "127485317a19254ca20ba1910d10edf7dbaa2d97",
+   "sha256": "1rs0l0k9fd8xav627944jfm518yillcmjbdrkzjw3xq1wx80pn95"
   },
   "stable": {
    "version": [
     3,
-    0
+    1
    ],
    "deps": [
     "dash",
     "treemacs"
    ],
-   "commit": "861418d9d11b205930bd4555a40b430b9dde9dd4",
-   "sha256": "0l6pbfrkl0v1iyc43vyhchbcfy7cjhinn8pw07aq4ssh6lxil7kp"
+   "commit": "127485317a19254ca20ba1910d10edf7dbaa2d97",
+   "sha256": "1rs0l0k9fd8xav627944jfm518yillcmjbdrkzjw3xq1wx80pn95"
   }
  },
  {
@@ -115801,11 +115893,11 @@
   "repo": "ideasman42/emacs-undo-fu-session",
   "unstable": {
    "version": [
-    20230205,
-    310
+    20230405,
+    221
    ],
-   "commit": "7b3fd0647dd1fbd02101eec61440e6d44953bcd9",
-   "sha256": "1vjpr2d9fdpc3slk8gav7vlld9v5nvz6wfs5fhig6m2icklvwhyq"
+   "commit": "6a306462ee1fa3a7c6303561f9ddf510e448b731",
+   "sha256": "1d64ydnn4f24wsydm3lyxns30v16alqp6g6vqa0p8jszvbam9cgg"
   }
  },
  {
@@ -116746,26 +116838,26 @@
   "repo": "diml/utop",
   "unstable": {
    "version": [
-    20230105,
-    1430
+    20230421,
+    1019
    ],
    "deps": [
     "tuareg"
    ],
-   "commit": "595002e6f07e6a3c6abc6e94a1b2448006115f1b",
-   "sha256": "0a3imki76pz68s6s495wdw0ig5j8hiwrgbm2lj3ddsm5w2cxxi12"
+   "commit": "ba0e2c7fffab33cf78e2f6e4c346f65e7c0949ae",
+   "sha256": "12i5icvykgr6lsw00kdpdd65655p93fdi5pvcc2pnbi0s7l2savs"
   },
   "stable": {
    "version": [
     2,
-    11,
-    0
+    12,
+    1
    ],
    "deps": [
     "tuareg"
    ],
-   "commit": "595002e6f07e6a3c6abc6e94a1b2448006115f1b",
-   "sha256": "0a3imki76pz68s6s495wdw0ig5j8hiwrgbm2lj3ddsm5w2cxxi12"
+   "commit": "ba0e2c7fffab33cf78e2f6e4c346f65e7c0949ae",
+   "sha256": "12i5icvykgr6lsw00kdpdd65655p93fdi5pvcc2pnbi0s7l2savs"
   }
  },
  {
@@ -117202,11 +117294,11 @@
   "repo": "tarsius/vcomp",
   "unstable": {
    "version": [
-    20190128,
-    20
+    20230407,
+    1426
    ],
-   "commit": "f839b3b3257a564b19d7f9557dc8bcbbe0b95842",
-   "sha256": "1xd42bdi6x89gc9xjrwvzzdaanv9vwlbbjwp25bs1nsd53k5nvak"
+   "commit": "fdd010e9081d62aa6aaa1b25a2df925efd662d0c",
+   "sha256": "1kpafj5sxcd0qkxfnqqh9pl2wpjdy4vs04jjy1w33cdrz411k60v"
   },
   "stable": {
    "version": [
@@ -117220,17 +117312,17 @@
  },
  {
   "ename": "vcsh",
-  "commit": "a5f56f914d7cc11f45be0474897998accb0fec2e",
-  "sha256": "0cclih5yfgal3bi3n2na4sc4xw1rqalml3nknhgypxrlx4j784pb",
-  "fetcher": "gitlab",
-  "repo": "stepnem/vcsh-el",
+  "commit": "6f503b0d55c1c833b503d68f2169ddda63dfa371",
+  "sha256": "1gdjb7700z18a5pfbx9388sv5fyc83j4zvv2lxf3xdlmr2knxkgq",
+  "fetcher": "git",
+  "url": "https://git.smrk.net/vcsh.el",
   "unstable": {
    "version": [
-    20200226,
-    1339
+    20230402,
+    1229
    ],
-   "commit": "7e376436b8f450a5571e19246136ccf77bbdd4f1",
-   "sha256": "183pffdiqb7qqmjq31wxl3fpv8qswqgg99gb716rddiyk15ysri7"
+   "commit": "b9c0109a8c77446980de668785e6af1e46bdcdcd",
+   "sha256": "1jqgfk49295g8b0371s2dargncf05mcb5sv04j5xyfblrl5nm4pw"
   },
   "stable": {
    "version": [
@@ -118328,11 +118420,11 @@
   "repo": "emacs-vs/vs-dark-theme",
   "unstable": {
    "version": [
-    20230310,
-    914
+    20230415,
+    435
    ],
-   "commit": "1bbf3d580856610a5fe600da9c28ed17e8b4691d",
-   "sha256": "106lnjlhxi4dszpqy8hncgafnl0wd5p0if2r2yhs9rcdm18adkqq"
+   "commit": "8906a2a593888eafc61c5c202260edaddd3e6c75",
+   "sha256": "1vdv01r6pjk372d1fbp0x1rz4wrq2a7c8lp5jk1sw513bskj4irh"
   },
   "stable": {
    "version": [
@@ -118351,11 +118443,11 @@
   "repo": "emacs-vs/vs-light-theme",
   "unstable": {
    "version": [
-    20230310,
-    913
+    20230415,
+    434
    ],
-   "commit": "5accd5c1e4581005a0859cf7d85b0191b6b7a30b",
-   "sha256": "1sr28py5nqd1irr6kmd439i9s2w8ax17jgnwxq155k57j486sjrz"
+   "commit": "dc633afc975b1cfaa1b7435f7425f5548ff1c35a",
+   "sha256": "0skl0lph05adf07d4rcqf99fx7cwlzab1mql1vfalan2gv5b1zbd"
   },
   "stable": {
    "version": [
@@ -118428,11 +118520,11 @@
   "repo": "akermu/emacs-libvterm",
   "unstable": {
    "version": [
-    20230217,
-    228
+    20230417,
+    424
    ],
-   "commit": "3e5a9b754b8e61850bb7d1b63b090b9fbf6687f3",
-   "sha256": "1px5nnwlnpiqry7s99ykvjf2hqryixnl6qvv9wj3808qkls6wykk"
+   "commit": "94e2b0b2b4a750e7907dacd5b4c0584900846dd1",
+   "sha256": "0p55wg6j2x5p4g13v20fhwrrw9dv3n2srk34vnxx9md5vhz1pq6p"
   }
  },
  {
@@ -119649,8 +119741,8 @@
  },
  {
   "ename": "wgrep-ack",
-  "commit": "9648e3df896fcd97b3757a727108bc78261973cc",
-  "sha256": "03l1a681cwnn06m77xg0a547892gy8mh415v9rg3h6lkxwcld8wh",
+  "commit": "3ec834a0c37dd816fb49eb5b86fa2594efd4ccfd",
+  "sha256": "1lgh3zgggsssr1nsf3bk4l72m78gy59zmf4bv0wni1c9kr1x6bhl",
   "fetcher": "github",
   "repo": "mhayashi1120/Emacs-wgrep",
   "unstable": {
@@ -119666,33 +119758,33 @@
   },
   "stable": {
    "version": [
-    3,
+    1,
     0,
     0
    ],
    "deps": [
     "wgrep"
    ],
-   "commit": "b4d69280d8a6a5ded1597e02afbaa811a160383b",
-   "sha256": "16qg5dpg7hms5dmh92ksnjahf6010pw97ggi7sb0mfafd6iwps0a"
+   "commit": "ff3cf631b6842432daa59bf604049ca916cce73b",
+   "sha256": "0q89qhvsy9pcnx3x2sxh17wzcdwwmr8h89r43czyqgpw6g84ib85"
   }
  },
  {
   "ename": "wgrep-ag",
-  "commit": "2c50b704343c4cac5e2a62a67e284ba6d8e15f8a",
-  "sha256": "1b2mj06kws29ha7g16l5d1s3p3nwyw8rprbpaiijdk9nxqcm0a8a",
+  "commit": "3ec834a0c37dd816fb49eb5b86fa2594efd4ccfd",
+  "sha256": "01jdi7i1v4vnw3imh72nx74y0yz6rbq1p5abchpsfm84sx8nj7v5",
   "fetcher": "github",
   "repo": "mhayashi1120/Emacs-wgrep",
   "unstable": {
    "version": [
-    20230203,
-    1214
+    20230202,
+    315
    ],
    "deps": [
     "wgrep"
    ],
-   "commit": "b4d69280d8a6a5ded1597e02afbaa811a160383b",
-   "sha256": "16qg5dpg7hms5dmh92ksnjahf6010pw97ggi7sb0mfafd6iwps0a"
+   "commit": "ff3cf631b6842432daa59bf604049ca916cce73b",
+   "sha256": "0q89qhvsy9pcnx3x2sxh17wzcdwwmr8h89r43czyqgpw6g84ib85"
   },
   "stable": {
    "version": [
@@ -119703,26 +119795,56 @@
    "deps": [
     "wgrep"
    ],
-   "commit": "b4d69280d8a6a5ded1597e02afbaa811a160383b",
-   "sha256": "16qg5dpg7hms5dmh92ksnjahf6010pw97ggi7sb0mfafd6iwps0a"
+   "commit": "ff3cf631b6842432daa59bf604049ca916cce73b",
+   "sha256": "0q89qhvsy9pcnx3x2sxh17wzcdwwmr8h89r43czyqgpw6g84ib85"
+  }
+ },
+ {
+  "ename": "wgrep-deadgrep",
+  "commit": "3ec834a0c37dd816fb49eb5b86fa2594efd4ccfd",
+  "sha256": "1xlmldjzps61ag9kcgnmxl1s2b6z5mk9p5vmh9mvjjfraic14952",
+  "fetcher": "github",
+  "repo": "mhayashi1120/Emacs-wgrep",
+  "unstable": {
+   "version": [
+    20230405,
+    936
+   ],
+   "deps": [
+    "wgrep"
+   ],
+   "commit": "3584e9ba43287d712e0c17df5328211c174e9c60",
+   "sha256": "0mfc3j07lyj9dvq5nv77qmqbfmlvmqsx4ib8x7bryc1ljrhgd0cw"
+  },
+  "stable": {
+   "version": [
+    2,
+    3,
+    0
+   ],
+   "deps": [
+    "wgrep"
+   ],
+   "commit": "3584e9ba43287d712e0c17df5328211c174e9c60",
+   "sha256": "0mfc3j07lyj9dvq5nv77qmqbfmlvmqsx4ib8x7bryc1ljrhgd0cw"
   }
  },
  {
   "ename": "wgrep-helm",
-  "commit": "9648e3df896fcd97b3757a727108bc78261973cc",
-  "sha256": "1hh7isc9xifkrdfw88jw0z0xmfazrbcis6d355bcaxlnjy6fzm8b",
+  "commit": "3ec834a0c37dd816fb49eb5b86fa2594efd4ccfd",
+  "sha256": "02629drcz5vw08wria8qy68y5mrp8jcilag106gf1bv8ipl9rv8n",
   "fetcher": "github",
   "repo": "mhayashi1120/Emacs-wgrep",
   "unstable": {
    "version": [
-    20230203,
-    1214
+    20230202,
+    315
    ],
    "deps": [
     "wgrep"
    ],
-   "commit": "b4d69280d8a6a5ded1597e02afbaa811a160383b",
-   "sha256": "16qg5dpg7hms5dmh92ksnjahf6010pw97ggi7sb0mfafd6iwps0a"
+   "commit": "ff3cf631b6842432daa59bf604049ca916cce73b",
+   "sha256": "0q89qhvsy9pcnx3x2sxh17wzcdwwmr8h89r43czyqgpw6g84ib85"
   },
   "stable": {
    "version": [
@@ -119733,14 +119855,14 @@
    "deps": [
     "wgrep"
    ],
-   "commit": "b4d69280d8a6a5ded1597e02afbaa811a160383b",
-   "sha256": "16qg5dpg7hms5dmh92ksnjahf6010pw97ggi7sb0mfafd6iwps0a"
+   "commit": "ff3cf631b6842432daa59bf604049ca916cce73b",
+   "sha256": "0q89qhvsy9pcnx3x2sxh17wzcdwwmr8h89r43czyqgpw6g84ib85"
   }
  },
  {
   "ename": "wgrep-pt",
-  "commit": "c39faef3b9c2e1867cd48341d9878b714dbed4eb",
-  "sha256": "1gphdf85spsywj3s3ypb7dwrqh0zd70n2vrbgjqkbnfbwqjp9qbg",
+  "commit": "3ec834a0c37dd816fb49eb5b86fa2594efd4ccfd",
+  "sha256": "1cqal3sa8x52av4hg8pi5vm00pjr5xgvidiwy47v6p2bznzj7wks",
   "fetcher": "github",
   "repo": "mhayashi1120/Emacs-wgrep",
   "unstable": {
@@ -119756,15 +119878,15 @@
   },
   "stable": {
    "version": [
-    3,
+    1,
     0,
     0
    ],
    "deps": [
     "wgrep"
    ],
-   "commit": "b4d69280d8a6a5ded1597e02afbaa811a160383b",
-   "sha256": "16qg5dpg7hms5dmh92ksnjahf6010pw97ggi7sb0mfafd6iwps0a"
+   "commit": "ff3cf631b6842432daa59bf604049ca916cce73b",
+   "sha256": "0q89qhvsy9pcnx3x2sxh17wzcdwwmr8h89r43czyqgpw6g84ib85"
   }
  },
  {
@@ -120899,14 +121021,11 @@
   "repo": "martianh/wordreference.el",
   "unstable": {
    "version": [
-    20230304,
-    1307
-   ],
-   "deps": [
-    "s"
+    20230405,
+    1353
    ],
-   "commit": "ea741be7ff0979552f7dfb591596075add0293b7",
-   "sha256": "0yxpj8r6cb4si298cj4i0kmnw0dl3za6w65bfs43h4jza49isrn9"
+   "commit": "fcc791173a0e9f89d05b651a09f7d64a21aff584",
+   "sha256": "0b8h2bv6wzp48c71qw76x4shai3hhs1ylcnx9wa381sp24xgaw4a"
   }
  },
  {
@@ -122891,16 +123010,16 @@
   "repo": "tuedachu/ytdl",
   "unstable": {
    "version": [
-    20210506,
-    914
+    20230331,
+    1804
    ],
    "deps": [
     "async",
     "dash",
     "transient"
    ],
-   "commit": "23da64f5c38b8cb83dbbadf704171b86cc0fa937",
-   "sha256": "010arhvibyw50lqhsr8bm0vj3pzry1h1vgcvxnmyryirk3dv40jl"
+   "commit": "2ea3daf2f6aa9d18b71fe3e15f05c30a56fca228",
+   "sha256": "0y62lkgsg19j05dpd6sp6zify8vq8xvpc8caqiy4rwi7p4ahacsf"
   },
   "stable": {
    "version": [
@@ -123316,16 +123435,16 @@
   "repo": "Vidianos-Giannitsis/zetteldesk.el",
   "unstable": {
    "version": [
-    20221121,
-    1811
+    20230410,
+    1048
    ],
    "deps": [
     "hydra",
     "major-mode-hydra",
     "zetteldesk"
    ],
-   "commit": "b3e1479286932c59d951c68682675137acd834f9",
-   "sha256": "1plph3ha1prq7p5cf75d9nm6l1sv0mhd5hl3b6v15jk54mfxj7hw"
+   "commit": "1266b7ed67b6236087c5591b28823ddc34058d2f",
+   "sha256": "0hkaxf20qxiadj4hjbgl3fkb4llzzjvv9xrq581i541gp2ink94p"
   },
   "stable": {
    "version": [
@@ -123350,15 +123469,15 @@
   "repo": "Vidianos-Giannitsis/zetteldesk.el",
   "unstable": {
    "version": [
-    20220702,
-    1527
+    20230410,
+    1048
    ],
    "deps": [
     "bibtex-completion",
     "zetteldesk"
    ],
-   "commit": "99c5434a809da0b783f31b10872c8cb2a2176e2d",
-   "sha256": "1bw4d98k8fk9xbm4fcx03p1mc7yq3l5vmdyhwdsj92h3zarcdggk"
+   "commit": "1266b7ed67b6236087c5591b28823ddc34058d2f",
+   "sha256": "0hkaxf20qxiadj4hjbgl3fkb4llzzjvv9xrq581i541gp2ink94p"
   },
   "stable": {
    "version": [
@@ -123534,11 +123653,11 @@
   "repo": "localauthor/zk",
   "unstable": {
    "version": [
-    20221121,
-    1252
+    20230421,
+    632
    ],
-   "commit": "afddac4018c8cf8d8088b4ca128adb01a872e741",
-   "sha256": "0xmxfkrkijh0n73g0gpynb9rmrxf4mhmk0pwmf2q53wmvpvyn6bm"
+   "commit": "c5a8339109de67799f10de9b3ad6ff9f8087c3b1",
+   "sha256": "1fac6vskrbxpqxnw5klff2rnrqkf9q6865wsgw36bblgscibrcqd"
   },
   "stable": {
    "version": [
