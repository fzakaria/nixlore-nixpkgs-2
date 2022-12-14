From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] melpa-packages: updated 2022-12-13 (from overlay)
Date: Wed, 14 Dec 2022 00:13:07 +0000
Message-ID: <205985.patch.b15165c73ed4@nixpkgs.nixlore.dev>
In-Reply-To: <205985@nixpkgs.nixlore.dev>
References: <205985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205985/commits/b15165c73ed471858be4cb2d04561f4542aa3b2e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/recipes-archive-melpa.json | 4212 +++++++++--------
 1 file changed, 2290 insertions(+), 1922 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index b7f0666e2005..8892e9864b78 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -474,8 +474,8 @@
  },
  {
   "ename": "ac-clang",
-  "commit": "ffe0485048b85825f5e8ba95917d8c9dc64fe5de",
-  "sha256": "070s06xhkzaqfc3j8c4i44rks6gn8z66lwd54j17p8d91x3qjpr4",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "08yaaiva6j98rqn9d4wfc0yrjh1nifbnj2rz342q863n76fybbxv",
   "fetcher": "github",
   "repo": "yaruopooner/ac-clang",
   "unstable": {
@@ -1055,8 +1055,8 @@
  },
  {
   "ename": "ac-php-core",
-  "commit": "ac283f1b65c3ba6278e9d3236e5a19734e42b123",
-  "sha256": "0vk3jsxb7dgk5a6pap3bdqkqwpszil0rck1c3y0wyxrlj2y1jcvn",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1589493bf371gwdljnk01q57qffn8y6xb55i7dl05jgdrl2vz54l",
   "fetcher": "github",
   "repo": "xcwen/ac-php",
   "unstable": {
@@ -2330,8 +2330,8 @@
  },
  {
   "ename": "alectryon",
-  "commit": "4f7b6099b9167840602515f10ab02e70defbee1e",
-  "sha256": "0q1dsnrjak49dlmwkns79n996ip6zsdsv4k2ifgd9r8fd9yxki22",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0x0n8g6dx622drp591z8dp0dkbhdbdq0039zb4x1lni316gg81il",
   "fetcher": "github",
   "repo": "cpitclaudel/alectryon",
   "unstable": {
@@ -2508,14 +2508,14 @@
   "repo": "iyefrat/all-the-icons-completion",
   "unstable": {
    "version": [
-    20221026,
-    616
+    20221130,
+    2354
    ],
    "deps": [
     "all-the-icons"
    ],
-   "commit": "4d8ae544ecf5414c7ddefcf15ca6c3de4f627ef5",
-   "sha256": "1cp5i01ln4j71gng38d03p2mdrvjgfcm29k4qjn5gzq6g4713wic"
+   "commit": "4da28584a1b36b222e0e78d46fd8d46bbd9116c7",
+   "sha256": "0b5m1djwhfbjakfda72ybqrw3rzmrq154yfpv4p8wgxknc5xjxfr"
   }
  },
  {
@@ -2636,15 +2636,15 @@
   "repo": "seagle0128/all-the-icons-ivy-rich",
   "unstable": {
    "version": [
-    20220914,
-    934
+    20221202,
+    1336
    ],
    "deps": [
     "all-the-icons",
     "ivy-rich"
    ],
-   "commit": "f5d27ebd729837daec1311e353dcfc850202a945",
-   "sha256": "144jjv75f82r4rnmpc93k0inv48qh184b1knn30k80czanak8bjk"
+   "commit": "c5839098664104ade4dfcefa0ba716215c4f7812",
+   "sha256": "08hvpa1sw6id43wv33wd6m7dzxg9ah7s7dby3r2fd752ddlda4qg"
   },
   "stable": {
    "version": [
@@ -3071,8 +3071,8 @@
  },
  {
   "ename": "angular-snippets",
-  "commit": "96a0ad5fdbc52f803846e580856fb9c58181c020",
-  "sha256": "057phgizn1c6njvdfigb23ljs31knq247gr0rcpqfrdaxsnnzm5c",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0wpy5vf0l3mnsxv8521cdhx269853z83pms8hhri256p5b54lxk5",
   "fetcher": "github",
   "repo": "magnars/angular-snippets.el",
   "unstable": {
@@ -3228,11 +3228,11 @@
   "repo": "bastibe/annotate.el",
   "unstable": {
    "version": [
-    20221024,
-    1829
+    20221210,
+    1513
    ],
-   "commit": "479aa90fd6a4db69361339c0058190423fe839e7",
-   "sha256": "1rsb6chgcn3qyzdrajvmidax1gx13v5ngkp24fl1avrsf4kgbmjw"
+   "commit": "7c39ccf838b87ba1ef7e7f775ad4e4423e323ce5",
+   "sha256": "01nw7cywz7hpw7r9sc4rzf40d6ylh0kz5fnz2cl4c664vz9aq782"
   },
   "stable": {
    "version": [
@@ -3279,10 +3279,10 @@
     6,
     2,
     2,
-    20221106
+    20221128
    ],
-   "commit": "b00db9d927d8951c44ef2e80fd4941180e9f40e7",
-   "sha256": "17f1w71r4pbmssg40xx3nx2chk28f0nc8adhr4vnq3ijkw69v1c7"
+   "commit": "b9be3265956d9a6939fa96ab63194927712ecda0",
+   "sha256": "1md1viyankqq0qvmlxx4g5ym4bgwg4qlcw5zjxmpbvl4rjvvblfz"
   }
  },
  {
@@ -3345,8 +3345,8 @@
  },
  {
   "ename": "ansible",
-  "commit": "8e45bf58b980ff542a5e887707a6361eb5ac0492",
-  "sha256": "1xdc05fdglqfbizra6s1zl6knnvaq526dkxqnw9g7w269j8f4z8g",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "17pfdyfv5z7bw0xhh8apqww8wsmvb5p5y0xs8048gh427mgw5yrf",
   "fetcher": "github",
   "repo": "k1LoW/emacs-ansible",
   "unstable": {
@@ -3564,8 +3564,8 @@
  },
  {
   "ename": "aozora-view",
-  "commit": "c6c13f8a0dd90c1c1f39711a5de69c1e0b785601",
-  "sha256": "0pd2574a6dkhrfr0jf5gvv34ganp6ddylyb6cfpg2d4znwbc2r2w",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0y1gag2r10q1l8nznl78al9wwsw0r01wwzlxmpypa3n5ad9pab3n",
   "fetcher": "github",
   "repo": "kawabata/aozora-view",
   "unstable": {
@@ -3648,11 +3648,11 @@
   "repo": "radian-software/apheleia",
   "unstable": {
    "version": [
-    20221112,
-    350
+    20221210,
+    207
    ],
-   "commit": "33d4542b58476d50f01464576664de1acea1f62f",
-   "sha256": "1gcsw3sfm4ixasfcmq2gjd878ap94sigkhis41l62y6kwzp9z63b"
+   "commit": "deab8fb972f0cbc03c6a5409564435121b5db9c2",
+   "sha256": "0vpg5m5cg4y0gw11azdzfzimsdvk7mka77w1y3c4q83qsxq3jidz"
   },
   "stable": {
    "version": [
@@ -3732,8 +3732,8 @@
  },
  {
   "ename": "apples-mode",
-  "commit": "5ca765a6a2f312f585624ec8b82dc9eb6b9bbc0c",
-  "sha256": "05ssnxs9ybc26jhr69xl9jpb41bz1688minmlc9msq2nvyfnj97s",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0b3kiz3k9bdx2am1s5jb9dpwy8fxrh238yigwq7w44yswlb15mfk",
   "fetcher": "github",
   "repo": "tequilasunset/apples-mode",
   "unstable": {
@@ -4499,16 +4499,16 @@
   "repo": "jyp/attrap",
   "unstable": {
    "version": [
-    20221107,
-    1434
+    20221204,
+    803
    ],
    "deps": [
     "dash",
     "f",
     "s"
    ],
-   "commit": "7cf39d3227d2e99bb2d627bb47fdd90c10a7675a",
-   "sha256": "0b8pi351k8i7grwpj1h94ym49gq2kgi2bc50cji1f7cimwci3qim"
+   "commit": "c00f4cc9409dc2fa8c0924f425b2840534b09221",
+   "sha256": "041f1gdh972y514zdcrlprnpq26kvip81q94768d3ydwlidymky5"
   },
   "stable": {
    "version": [
@@ -4814,33 +4814,33 @@
   "repo": "emacscollective/auto-compile",
   "unstable": {
    "version": [
-    20220517,
-    1501
+    20221207,
+    1301
    ],
    "deps": [
-    "compat",
-    "packed"
+    "compat"
    ],
-   "commit": "b204e2f85aaa4d41af4eb1819633c9613f5172bf",
-   "sha256": "0wqiypznwg7pcqb1qvf4ba2kx4f8x01ms8zxbxy134j9idm4g39f"
+   "commit": "a80a8742bc322c67c32f32f9e7833817d1a126d2",
+   "sha256": "00949fxd9r6x8vk9m9060zkaa6npprnwacs78c7p8fiprx0gzypi"
   },
   "stable": {
    "version": [
     1,
     7,
-    1
+    2
    ],
    "deps": [
+    "compat",
     "packed"
    ],
-   "commit": "3b4d94b020a2557e439233dbaa9d83fdea68f05a",
-   "sha256": "1zymk8kzw1mvkasf0dryy2sbwxdr8ppr0a4j5r69y108dmvplqwn"
+   "commit": "b31a175002e8a7f242c5ad4e971b6046f6217814",
+   "sha256": "1njnyilv6lxnbvi6yrgzg6qjhf6vgh4fpag4hav1j45718y6kd31"
   }
  },
  {
   "ename": "auto-complete",
-  "commit": "083fb071191bccd6feb3fb84569373a597440fb1",
-  "sha256": "1c4ij5bnclg94jdzhkqvq2vxwv6wvs051mbki1ibjm5f2hlacvh3",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "043igws6i97p9sc7rlrhvn7pqgz5daf6a6h3z76qmfhsxmqc7dyf",
   "fetcher": "github",
   "repo": "auto-complete/auto-complete",
   "unstable": {
@@ -5080,8 +5080,8 @@
  },
  {
   "ename": "auto-complete-rst",
-  "commit": "4c948dc47f67aa47a1607cbdacdc95241d1a658f",
-  "sha256": "0dazkpnzzr0imb2a01qq8l60jxhhlknzjx7wccnbm7d2rk3338m6",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0fp3ma17dinb1jxrdslx803bqsx5pwvf26gqsb582dkn44flmla4",
   "fetcher": "github",
   "repo": "tkf/auto-complete-rst",
   "unstable": {
@@ -5136,11 +5136,11 @@
   "repo": "LionyxML/auto-dark-emacs",
   "unstable": {
    "version": [
-    20221114,
-    343
+    20221121,
+    1215
    ],
-   "commit": "10a42b015e35e8c6a99a3fb5ceeb1db0f5893cee",
-   "sha256": "0gdmjmdzb1p21mrrsl6kv3fvzwmvmbkx9yydn7rylv19zfgj4iwh"
+   "commit": "29808f3fd73cb795e68703ebc56108c377554aaf",
+   "sha256": "0xvw7d4jzyj15jlv68fqs0lmcjigxk7326211ccw7nrih23b72mn"
   }
  },
  {
@@ -6692,8 +6692,8 @@
  },
  {
   "ename": "bbdb2erc",
-  "commit": "04867a574773e8794335a2664d4f5e8b243f3ec9",
-  "sha256": "0k1f6mq9xd3568vg01dqqvcdbdshbdsi4ivkjyxis6dqfnqhlfdd",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "012vz1wq06yrrzzbyrk19jlscgb72q035nswkwjwdn42kphb22am",
   "fetcher": "github",
   "repo": "unhammer/bbdb2erc",
   "unstable": {
@@ -6768,10 +6768,10 @@
  },
  {
   "ename": "beans",
-  "commit": "c458bd38ec9ec1de6717ea634b2d53f9083e3b23",
-  "sha256": "1sp43p1ajjh8zwrwkl09rhkkmxf01cw3i74ibqxn6m3hbdb3ry56",
+  "commit": "3d6b6320e55f2c38056e1d851eaeaa4d3e558bc7",
+  "sha256": "1zxb5rffdz8g0737rvc47fh6wikhppg591q066hm596kpk6lqzm4",
   "fetcher": "github",
-  "repo": "TheBlackBeans/emacs-beans",
+  "repo": "jthulhu/emacs-beans",
   "unstable": {
    "version": [
     20221114,
@@ -6789,11 +6789,11 @@
   "repo": "Titan-C/cardano.el",
   "unstable": {
    "version": [
-    20220810,
-    1529
+    20221210,
+    1154
    ],
-   "commit": "2a0b54afd9e8fe586d64f7c4977c36d22d3fa6e2",
-   "sha256": "0da4rf5d1snh2ni1pjp67qyl456wy9jv1sc4mi8850m08hnb33xh"
+   "commit": "badbf267fa488df1cb87809ed234ebd67786f2f8",
+   "sha256": "0l4vzzzx50sq4hvv76ng3mywz0715rdqdfv2ivr92zzb1kjdp5a6"
   }
  },
  {
@@ -6967,11 +6967,11 @@
   "repo": "technomancy/better-defaults",
   "unstable": {
    "version": [
-    20220116,
-    2220
+    20221125,
+    1725
    ],
-   "commit": "db2d945c44e26f32a658e9e743dd4b7a0d84b2fd",
-   "sha256": "0mlga8kk09ir66lqs5xx0bkr51vcc89hxq3ax2vaq1zsvlddl5h2"
+   "commit": "a45aecec0cf223984bc8649cd1dc81a5004932b4",
+   "sha256": "04b1k057j3ydfsla4jj15j600xyf4p3ha3n3vpf9fj313ryx8b1p"
   }
  },
  {
@@ -7410,11 +7410,11 @@
   "repo": "jwiegley/use-package",
   "unstable": {
    "version": [
-    20221117,
-    1610
+    20221209,
+    2013
    ],
-   "commit": "9090080b15486c3e337be254226efe7e5fde4c99",
-   "sha256": "03mqkv63ink2ysy86slac8ac7a5g22bi0pwvxyncfasm43q9d0sx"
+   "commit": "bcf0984cf55b70fe6896c6a15f61df92b24f8ffd",
+   "sha256": "0pmz5x7ghwsjyr4lhaqa53c7190bjqxaczljpsr62s60bn55fdsi"
   },
   "stable": {
    "version": [
@@ -7701,14 +7701,14 @@
   "repo": "Artawower/blamer.el",
   "unstable": {
    "version": [
-    20220531,
-    1900
+    20221129,
+    1644
    ],
    "deps": [
     "posframe"
    ],
-   "commit": "330c0ac2e3bbc242c2e769655bb6b68555aada70",
-   "sha256": "1wmz3kp5k7n5xj2yx4rz7f7a5khvhll1jvda40b3c8x6mx9n416f"
+   "commit": "4e0eb1a835c92ee40edac0fdd4c39a53729004d9",
+   "sha256": "0zznnydqh8nc42i5njcb6x54nhrfrhfs8146w3nyjhqbld8byp15"
   },
   "stable": {
    "version": [
@@ -7985,26 +7985,26 @@
   "repo": "sergeyklay/bnf-mode",
   "unstable": {
    "version": [
-    20200323,
-    1348
+    20221205,
+    1451
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "d88eef69ae66ea1ffa21a65317afe84c9ddb0814",
-   "sha256": "13178vnd8jscjqhdjvr06xxq00ymbjkaxpg2vvxb44gsyg75jg9n"
+   "commit": "dcdb422e219b29d53a9385e19083441c57f0beb3",
+   "sha256": "18fmka9hvdrz402kvjzz25437x3y36007d3vd439i1r6rj3axmg4"
   },
   "stable": {
    "version": [
     0,
     4,
-    4
+    5
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "4a7aff6a3a691826ea4add9f519c854b9611d780",
-   "sha256": "1hnkvwl0as2s4aayqahclqclsriigqv51h8yafx0za1xfh4snfzv"
+   "commit": "a4fe013fc945d8396930bc6d0dcc1cf9d7102f41",
+   "sha256": "04n8aganyz44i1lhnlqraa4yk7i5dxjmskq8pp009ay33mjanj5l"
   }
  },
  {
@@ -8077,8 +8077,8 @@
  },
  {
   "ename": "bongo",
-  "commit": "692428769cd792dc0644641682c2793103dd00c6",
-  "sha256": "07i9gw067r2igp6s2g2iakm1ybvw04q6zznna2cfdf08nax64ghv",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0bswl59wmbvpkar6nk9qgjchv0gblwx732gxbrfpmq06fj0ia8pn",
   "fetcher": "github",
   "repo": "dbrock/bongo",
   "unstable": {
@@ -8149,11 +8149,11 @@
   "repo": "ideasman42/emacs-bookmark-in-project",
   "unstable": {
    "version": [
-    20220708,
-    211
+    20221212,
+    1123
    ],
-   "commit": "ccffde03b57d9b16fff59188d8e4090bf64d46d6",
-   "sha256": "1d4kbzgjdfkpjadbg070slir2v6sqlfw4jqlmpdg7pwc1c4j32rj"
+   "commit": "f4f127dc565e3183603cb52aa693459f015cefc6",
+   "sha256": "1kpmqvpg17jwm969xgrsw9zx59a7rj1cwcrhkgrj52b8y170mmnl"
   }
  },
  {
@@ -8244,15 +8244,15 @@
   "repo": "emacscollective/borg",
   "unstable": {
    "version": [
-    20221106,
-    2238
+    20221208,
+    2129
    ],
    "deps": [
     "epkg",
     "magit"
    ],
-   "commit": "032ddf33799dd0a2c89d1a3e9e04dc3cdc13320c",
-   "sha256": "19y7sc7d9qb926b5jv2l2jwhsgl3wm6php30w2r9jh5gspmh0ck7"
+   "commit": "adda3c1e4cb22a7754b46428ad0e7197ee60db1f",
+   "sha256": "0xmfafgj9hjaj2nxx504bd3ph4jjhig970hx2xxfknc6c1ckqkm2"
   },
   "stable": {
    "version": [
@@ -8298,6 +8298,30 @@
    "sha256": "1kdf71af1s67vshgwkdgi7swxx942i605awhmhrhdjbkra29v4yn"
   }
  },
+ {
+  "ename": "boxes",
+  "commit": "525c1c64ccaeda21f8e30d8d7edcde318ba80ffa",
+  "sha256": "0sp9mpn0x7cljiaipvfh14sdk7jpmzi9pvvsxci7hz6mb2lskw0a",
+  "fetcher": "github",
+  "repo": "ascii-boxes/boxes",
+  "unstable": {
+   "version": [
+    20221208,
+    1313
+   ],
+   "commit": "d62637e6fa0e0b3450aa9c68a1d76d44ea9d6d8f",
+   "sha256": "00qnzvpx6kivrxnaglrbcnacmgbhp5lblnsrs7cyl1jgi41lf3yc"
+  },
+  "stable": {
+   "version": [
+    2,
+    2,
+    0
+   ],
+   "commit": "7113961cbd139bd0c2122a92cc41331dbabf45a8",
+   "sha256": "0vv2gaav1m4z2xdk0k3ragmv4kcnzv7p3v97lkjl1wbfmk5nhz07"
+  }
+ },
  {
   "ename": "boxquote",
   "commit": "d2148f8f17b16154bfc337df69a5ad31e25a9b05",
@@ -9290,8 +9314,8 @@
  },
  {
   "ename": "buster-snippets",
-  "commit": "67dabf33096113e68fe282309246094711751e1f",
-  "sha256": "0k36c2k7wwix10rgmjxipc77fkn9jahjyvl191af6w41wla47x4x",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "17b9752lxmscrnvjdirm0ws33c0a9rkgj369bx44i6w0cbqds8lg",
   "fetcher": "github",
   "repo": "magnars/buster-snippets.el",
   "unstable": {
@@ -9361,19 +9385,19 @@
   "repo": "jorgenschaefer/emacs-buttercup",
   "unstable": {
    "version": [
-    20221026,
-    2006
+    20221204,
+    2303
    ],
-   "commit": "eaa4b3ccd115a2bb25be98dc637950645d3adbae",
-   "sha256": "1dc8m5w26gi698d31xvh1q8mwf4a3wa1xrnyhqqxrmfr8b71clpk"
+   "commit": "6a1a678ca76a525e6f9f34c5f2c8d9a1e11308b3",
+   "sha256": "135ibqcf6hr77g7mkrxcdb16pmsgb8415p2i8h954s8b9d2nsa1k"
   },
   "stable": {
    "version": [
     1,
-    28
+    29
    ],
-   "commit": "eaa4b3ccd115a2bb25be98dc637950645d3adbae",
-   "sha256": "1dc8m5w26gi698d31xvh1q8mwf4a3wa1xrnyhqqxrmfr8b71clpk"
+   "commit": "b3ea11826e2ca5d648d677c4ae27974ce8e7c7e3",
+   "sha256": "0a5wvm7nh4748wzvp2b9jll74ifqz22bicxkl5fwp4di4vrqpd47"
   }
  },
  {
@@ -9450,8 +9474,8 @@
  },
  {
   "ename": "c-c-combo",
-  "commit": "da105eab0e7a5a3a1fc562973d99cbbbe9019b5f",
-  "sha256": "09rvh6n2hqls7qki5dc34s2hmcmlvdsbgzcxgglhcmrhwx5w4vxn",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0z7qix1ir02rhpqsgz48wixncpyf375xf5767f971sxm8n46mdig",
   "fetcher": "github",
   "repo": "CestDiego/c-c-combo.el",
   "unstable": {
@@ -9919,16 +9943,16 @@
   "repo": "beacoder/call-graph",
   "unstable": {
    "version": [
-    20221103,
-    240
+    20221212,
+    932
    ],
    "deps": [
     "hierarchy",
     "ivy",
     "tree-mode"
    ],
-   "commit": "4a8206e0b8b8ffa073d35d132e0654068a3d425f",
-   "sha256": "0gb4m3jz7sm3iy2ipa1ijvkxbp1hwd3ka6p5i7jrhbs29hf1zamv"
+   "commit": "fe765d16e3795cb2960dc1770f7e51ce0956927a",
+   "sha256": "0kya47z2yvy0qj1z0bd3fsq0g905wimif05fxyz3dijm4gvnric9"
   },
   "stable": {
    "version": [
@@ -10057,19 +10081,19 @@
   "repo": "minad/cape",
   "unstable": {
    "version": [
-    20221109,
-    839
+    20221206,
+    2139
    ],
-   "commit": "4b32036a6c667b445dcc001fd70a01eee8baa924",
-   "sha256": "0kcnyzksj8yglk67g1130wxzscgipm7cz2hs8mvdqpcbz4i38jny"
+   "commit": "351d7a65fc8ac76d7d5c737354ed7b2d7750b261",
+   "sha256": "1xc3rjn1fd99188vjbzf229lp3rn6sbmxkrif52xj2cwx485wsm1"
   },
   "stable": {
    "version": [
     0,
-    10
+    11
    ],
-   "commit": "4b32036a6c667b445dcc001fd70a01eee8baa924",
-   "sha256": "0kcnyzksj8yglk67g1130wxzscgipm7cz2hs8mvdqpcbz4i38jny"
+   "commit": "8962e15381682544b268afd032661101692a3cd2",
+   "sha256": "0z6ixw7gsx1g7x2xpj5ilslrjrlp6x2ynzh731hs3yf3n281715b"
   }
  },
  {
@@ -10090,16 +10114,16 @@
    "version": [
     0,
     10,
-    2
+    3
    ],
-   "commit": "2e88221d3dde22266bfccf40eaee6ff9b40d113d",
-   "sha256": "0dq23gghvsp71j75xiypbcafsf1if68fr96ihpzxx9fg0w47h6mw"
+   "commit": "a16468f296a9584f4068072efecdee8a9eb9c2ed",
+   "sha256": "0nj0s1n7a98kn1597lskv32piba6cy5ifgw102y52mphl0h55c22"
   }
  },
  {
   "ename": "capture",
-  "commit": "bdfe43be6c5f77845e82745534a1b1a9eb190466",
-  "sha256": "1hxrvyq8my5886q7wj5w3mhyja7d6cf19gyclap492ci7kmrkdk2",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1zp9zcrj8jabvc3699azixfziqnvcj3skv1zp1787d41wzc1g5bv",
   "fetcher": "github",
   "repo": "pashinin/capture.el",
   "unstable": {
@@ -10134,8 +10158,8 @@
   "repo": "Titan-C/cardano.el",
   "unstable": {
    "version": [
-    20221002,
-    1553
+    20221210,
+    1155
    ],
    "deps": [
     "bech32",
@@ -10149,8 +10173,8 @@
     "yaml-mode",
     "yasnippet"
    ],
-   "commit": "5654cd04cf0ab482a7f92a206abf43762ef653f3",
-   "sha256": "1pw73csxkfr71piq5mjy54njd1s3vk5j9a1bfwvna33kqwcqjcic"
+   "commit": "362989453e94def0f8863b7d3193fe87499a3cad",
+   "sha256": "06glajw2y0xdi36v2d4x84gg00fl0ys4m0hl0fyrpiyc19fnpvnw"
   }
  },
  {
@@ -10161,8 +10185,8 @@
   "repo": "Titan-C/cardano.el",
   "unstable": {
    "version": [
-    20220718,
-    1434
+    20221210,
+    1131
    ],
    "deps": [
     "cardano-tx",
@@ -10171,8 +10195,8 @@
     "yaml",
     "yaml-mode"
    ],
-   "commit": "4250104458df65c69a8c4287be29840975addbf2",
-   "sha256": "1mb5a8jkww579y0nhyn2089g1hbws1q69iq4dyrsqmhgflc2bg01"
+   "commit": "34dd1d5659e104eba56b3ef2d5e32e49f83cce7b",
+   "sha256": "18c08g08apmpb3pvpblg66nkcvlwhrkpba977fan90xgdnm6d6d2"
   }
  },
  {
@@ -10428,11 +10452,11 @@
   "repo": "catppuccin/emacs",
   "unstable": {
    "version": [
-    20221023,
-    2331
+    20221207,
+    1745
    ],
-   "commit": "b4be30de73aa295ab56a20c21dff07fba3dec05e",
-   "sha256": "15wdl02r6yjkqmzh5xg60hgcdvwr32vv6sw2mzjyh6g1wi6x134q"
+   "commit": "1ebbed4621b882ae27f1a53d4f1e17d742d6a35e",
+   "sha256": "1as9kyqbmsvhyyxcvdcfc2cy8jbdpnrxkq0cfcwkvmrfj6x78fir"
   }
  },
  {
@@ -10472,14 +10496,14 @@
   "repo": "Titan-C/cardano.el",
   "unstable": {
    "version": [
-    20220810,
-    1600
+    20221210,
+    1131
    ],
    "deps": [
     "dash"
    ],
-   "commit": "5282753b9f4509468d391357147e13129859ccbe",
-   "sha256": "12qmbrkr16hh81hqjn3h4v4ypj08ii3yg9zibky9hpld5jidqx26"
+   "commit": "34dd1d5659e104eba56b3ef2d5e32e49f83cce7b",
+   "sha256": "18c08g08apmpb3pvpblg66nkcvlwhrkpba977fan90xgdnm6d6d2"
   }
  },
  {
@@ -10520,15 +10544,15 @@
   "repo": "emacs-lsp/emacs-ccls",
   "unstable": {
    "version": [
-    20200820,
-    308
+    20221202,
+    1520
    ],
    "deps": [
     "dash",
     "lsp-mode"
    ],
-   "commit": "675a5704c14a27931e835a431beea3631d92e8e6",
-   "sha256": "0l4bhyr9d8ljz1f0cfg1s2cjcmh6fiwbk5mdlvc7rrwz5hxc21is"
+   "commit": "69f53d3697455e7f143febde17e2db142637f7dd",
+   "sha256": "1fbphvis0b7s9msvs9lmk21py82b8akarz1lvqignc6sg18f929c"
   }
  },
  {
@@ -11245,8 +11269,8 @@
  },
  {
   "ename": "chee",
-  "commit": "25b445a1dea5e8f1042bed6b5372471c25129fd8",
-  "sha256": "1sw84qaca2cwgrw332wfqjp3kg3axgi9n6wx5a6h2n3liq5yr1wj",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0dk30kadpagz1in8jnj7550865hxa7wmyl15pb8ivz1llm3v85bf",
   "fetcher": "github",
   "repo": "eikek/chee",
   "unstable": {
@@ -11694,11 +11718,11 @@
   "repo": "chyla/ChylaThemeForEmacs",
   "unstable": {
    "version": [
-    20180302,
-    1658
+    20221213,
+    1012
    ],
-   "commit": "ae5e7ecace2ab474151eb0ac5ef07fba2dc32f8a",
-   "sha256": "1gqzwwr3fnhd9iqn7zmqpxgxvmrhq7g849ndjwizksk0bfj3b596"
+   "commit": "b24d0379516857ccf75caff9ae1d00b820c9a6f6",
+   "sha256": "1rr33vxl3rihcygmd76ga4cg22kwfdld50firg0j5fgyg3kscj4f"
   }
  },
  {
@@ -11709,8 +11733,8 @@
   "repo": "clojure-emacs/cider",
   "unstable": {
    "version": [
-    20221109,
-    2212
+    20221208,
+    1801
    ],
    "deps": [
     "clojure-mode",
@@ -11720,8 +11744,8 @@
     "sesman",
     "spinner"
    ],
-   "commit": "5064287ba71c4c8ede169b0f561d707f4a365c55",
-   "sha256": "01r53aclh5wf70l6kpzmnx64jm6ixx6x9c390hbdvjbif6mp8xbv"
+   "commit": "3491cb9093fb3838ea45a74974d50f31c2b972e6",
+   "sha256": "12i80cmr366fsfygbcib70i4fwwj7z73cij5zrrh785zpia5bs5j"
   },
   "stable": {
    "version": [
@@ -11941,14 +11965,14 @@
   "repo": "emacs-circe/circe",
   "unstable": {
    "version": [
-    20221022,
-    2222
+    20221126,
+    1508
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "d0bd8113c23affe4f7bd9e19c498cee99e436f0a",
-   "sha256": "11hy7izabnngmbly279lhylznrjw1fmpkxrxbrr6lx53ybck0knr"
+   "commit": "57fe189d7c0b98b9b1b5a59767cea1c7e2c22b13",
+   "sha256": "1hnfbzf4inx541mw1gnb5hxv6igdcwnlhpm8qs6z630appf3yxnc"
   },
   "stable": {
    "version": [
@@ -12019,16 +12043,16 @@
   "repo": "emacs-citar/citar",
   "unstable": {
    "version": [
-    20221030,
-    1200
+    20221124,
+    1514
    ],
    "deps": [
     "citeproc",
     "org",
     "parsebib"
    ],
-   "commit": "c37a4827d019eac76a297ebd2d6af04ffce42afb",
-   "sha256": "1zlw1na4i4gq9b1zdh4pzyvwrn2dzrjzx1a0541211i5c1h79xd9"
+   "commit": "8a5c05548e97177fd1acf9181e9bdedc2f1d5d93",
+   "sha256": "0bsh307iirb2mngn734cjjlji47g9099s3mv5l3c5siarbm0n312"
   },
   "stable": {
    "version": [
@@ -12114,8 +12138,8 @@
   "repo": "andras-simonyi/citeproc-el",
   "unstable": {
    "version": [
-    20221105,
-    1054
+    20221211,
+    855
    ],
    "deps": [
     "dash",
@@ -12126,14 +12150,14 @@
     "s",
     "string-inflection"
    ],
-   "commit": "69536c8776dea383951538fd197333bee766d7c7",
-   "sha256": "1x95hr3w8ck3dhhnpj4yfrqfrh3mmfld8lqaqpijwmgjgf2gfivh"
+   "commit": "20aec822983ff87524eff30edcb9a706f4338511",
+   "sha256": "0p9gch5iijia5pm9rzlv50xcad2g9mis9mc90nvh31in9xjcccpz"
   },
   "stable": {
    "version": [
     0,
     9,
-    1
+    2
    ],
    "deps": [
     "dash",
@@ -12144,8 +12168,8 @@
     "s",
     "string-inflection"
    ],
-   "commit": "406bd9964f1ce531fc45beddcf9ccc44d3456129",
-   "sha256": "0rkwqn9pcimfcyq19wlrcij0kcjyhbwisla7vwbhjj8ang0bq9rm"
+   "commit": "20aec822983ff87524eff30edcb9a706f4338511",
+   "sha256": "0p9gch5iijia5pm9rzlv50xcad2g9mis9mc90nvh31in9xjcccpz"
   }
  },
  {
@@ -12194,11 +12218,11 @@
   "repo": "universal-ctags/citre",
   "unstable": {
    "version": [
-    20221111,
-    1230
+    20221205,
+    938
    ],
-   "commit": "244501472ddf31c91cc374231849a05c86dfb1fb",
-   "sha256": "1051lqy1wbcmzdwmyqx0320mqrq64wrafk70dymyki2q9y291782"
+   "commit": "86c346b357a4486d38d15a41fa31d86f7dd0bc57",
+   "sha256": "02lssgq6spj8gk6q70mq2amlxh774wqssq76wmch0prcc11i7wb4"
   },
   "stable": {
    "version": [
@@ -12919,11 +12943,11 @@
   "repo": "clojure-emacs/clojure-mode",
   "unstable": {
    "version": [
-    20220928,
-    557
+    20221203,
+    2256
    ],
-   "commit": "414157c3e523e80cc44dca8f86f1853122ee5f6b",
-   "sha256": "1ldzbc7zrkqnkf3gm69q94ys4my984zps1gymw5sdx6gn9qc96iv"
+   "commit": "3717e449dded7c8d9f50369bd34a19c077c2c538",
+   "sha256": "12fcw0a0jlmwybh55dqyywg5yq50lg7vxlyrjl7z8nbyq0ygnhjm"
   },
   "stable": {
    "version": [
@@ -12999,8 +13023,8 @@
  },
  {
   "ename": "clojure-snippets",
-  "commit": "4898fc6746b30b0d0453b3b56d02479bfb0f70b9",
-  "sha256": "15622mdd6b3fpwp22d32p78yap08pyscs2vc83sv1xz4338i0lij",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "13v1xhagyzqdmvi2j1rqdwn13sa5w4bx58b1l00p0g5clprn4fi6",
   "fetcher": "github",
   "repo": "mpenet/clojure-snippets",
   "unstable": {
@@ -13029,8 +13053,8 @@
  },
  {
   "ename": "clomacs",
-  "commit": "345f9797e87e3f5f957c167a5e3d33d1e31b50a3",
-  "sha256": "1vfjzrzp58ap75i0dh5bwnlkb8qbpfmrd3fg9n6aaibvvd2m3hyh",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1gl3zxhi0nm4y5ykr1qjs6k9hyij8q565pckj5h9x3jn3wgya9f8",
   "fetcher": "github",
   "repo": "clojure-emacs/clomacs",
   "unstable": {
@@ -13261,10 +13285,10 @@
    "version": [
     3,
     25,
-    0
+    1
    ],
-   "commit": "13e46189c7f3b39a26e9ca689bc029b7061d26a7",
-   "sha256": "0h6fvq4xbb717p0n67afhiwih1zgjphl0wcl3y1wg8bg2cv8zvll"
+   "commit": "5676593be9bd3a26995f35b9db8fe5b9af8ea32e",
+   "sha256": "066fr50gjdh2aa6c0lbh69g7dydnvyr8mggsqhhmjr99jl5d051y"
   }
  },
  {
@@ -13332,11 +13356,11 @@
   "repo": "tumashu/cnfonts",
   "unstable": {
    "version": [
-    20221019,
-    159
+    20221209,
+    1227
    ],
-   "commit": "102f808e500715e0cfb80905110d1f42aa7b6069",
-   "sha256": "1vim429ikgsh7zvh521af39xgmm6qb3fc3pwb51458fj010gf8pj"
+   "commit": "68340c63360105b763e293595ccd70681559c05e",
+   "sha256": "0bw8dgnjv3fj2xhxh7n41xkib209w2m0wyamrh7i4ncfdz58fm6a"
   },
   "stable": {
    "version": [
@@ -13449,8 +13473,8 @@
   "repo": "wandersoncferreira/code-review",
   "unstable": {
    "version": [
-    20221111,
-    1212
+    20221206,
+    113
    ],
    "deps": [
     "a",
@@ -13464,8 +13488,8 @@
     "transient",
     "uuidgen"
    ],
-   "commit": "182c1cc6ebced5c161aa37d01142dfab7eb8e7b3",
-   "sha256": "0yi6i1ayfax5c1qmxx9xx318wg2ajp98k6r2rb8fwr8183flc993"
+   "commit": "a8bb63b53f2a1fd31302c110e668ad7b5c871b34",
+   "sha256": "1ks1s3vq8rwc14863dk929r42x52p9dqcd3qyjbkc9km2nkc1z5n"
   },
   "stable": {
    "version": [
@@ -14269,17 +14293,17 @@
  },
  {
   "ename": "company",
-  "commit": "7eadfd36ae9b7bd241c38d09a7203873538983fb",
-  "sha256": "1wxadzsf7vrnxj7zhnwrz0vva9zgr99s0lb677dllrj1zdryixwx",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0imik54s3y0xwr4l207rrwc4v77m0hmfvmvk0qx98mpn65g4l1v4",
   "fetcher": "github",
   "repo": "company-mode/company-mode",
   "unstable": {
    "version": [
-    20221007,
-    2145
+    20221206,
+    2122
    ],
-   "commit": "48fea7a905b3bcc6d97609316beced666da89b1f",
-   "sha256": "17w9irn5aaxadsm5smz5cm1dxy0xb1hh0dnhwqclq3y5llrb21lx"
+   "commit": "6884e3ad717419b4a64a5fab08c8cb9bd20a0b27",
+   "sha256": "1g3l6l1dzgq8v12fz9wczaz7izqd414fmdag481qi0ifcldyhi57"
   },
   "stable": {
    "version": [
@@ -14519,8 +14543,8 @@
   "repo": "cpitclaudel/company-coq",
   "unstable": {
    "version": [
-    20220314,
-    526
+    20221130,
+    536
    ],
    "deps": [
     "cl-lib",
@@ -14529,8 +14553,8 @@
     "dash",
     "yasnippet"
    ],
-   "commit": "a6e349e0131f676a885bd14c908fd26054b2df42",
-   "sha256": "1qws0a0ia039d6bv2sbjsdl1ry28y9jrv98qnp5jcm7jfb2jmvsp"
+   "commit": "5affe7a96a25df9101f9e44bac8a828d8292c2fa",
+   "sha256": "1i18w7byz0x9l7cka6cs7bk0d3wcy7r0gw34zz45np4r84arwsjd"
   },
   "stable": {
    "version": [
@@ -14693,28 +14717,28 @@
   "repo": "dunn/company-emoji",
   "unstable": {
    "version": [
-    20210427,
-    2151
+    20221208,
+    2344
    ],
    "deps": [
     "cl-lib",
     "company"
    ],
-   "commit": "90594eb58b20fb937cfd4e946efcc446ee630e6f",
-   "sha256": "08dx812vg92bkwp0ham40rv3x9648x7y5bmbvphcc71s9knfgxcz"
+   "commit": "9e2816ce9b5795bd0066f92d4f80d15ccf94ef36",
+   "sha256": "1prcjdqm4djp5nr93m2axddhhdmn1s0y157px9zsk7g5yi36dn6q"
   },
   "stable": {
    "version": [
     2,
-    6,
-    1
+    7,
+    0
    ],
    "deps": [
     "cl-lib",
     "company"
    ],
-   "commit": "4ba7dc60ba67f736e698a5fa0b754b866f36a646",
-   "sha256": "1rhf2hr345953mkn52i58aiq8j16ps2ckapd5f7jxmhkcpzxxfhk"
+   "commit": "9e2816ce9b5795bd0066f92d4f80d15ccf94ef36",
+   "sha256": "1prcjdqm4djp5nr93m2axddhhdmn1s0y157px9zsk7g5yi36dn6q"
   }
  },
  {
@@ -14829,16 +14853,16 @@
   "repo": "jcs-elpa/company-fuzzy",
   "unstable": {
    "version": [
-    20221025,
-    1115
+    20221129,
+    1534
    ],
    "deps": [
     "company",
     "ht",
     "s"
    ],
-   "commit": "3c8c960b4e5341f6806cf43aa794c0798051222d",
-   "sha256": "04gfcsj9fr989xgm2gagb61iiq9jgx5l8xxixs4ps524a7igl21v"
+   "commit": "a238ef9ee0f96940faeb467dce672f27f7f8899c",
+   "sha256": "043vrgp1hx93ihfbk40n5x05qqx9nmp52hv27rh2jp6ii2cv9gvc"
   },
   "stable": {
    "version": [
@@ -15151,27 +15175,27 @@
   "repo": "vspinu/company-math",
   "unstable": {
    "version": [
-    20210731,
-    2019
+    20221206,
+    2137
    ],
    "deps": [
     "company",
     "math-symbol-lists"
    ],
-   "commit": "45778f5731c97a21a83e3b965cbde42018709afd",
-   "sha256": "0s3jnslsd2licgav26s0nawwhhs4yrmz9chl0ghkngplichnp9mk"
+   "commit": "3e1bd33f5a5a3fe4afc834919a4ad36c34f5ce98",
+   "sha256": "010p3rhb7win6ndx3ilz2lcg69d2qyxfvpi0hcid2srzxffpwn3i"
   },
   "stable": {
    "version": [
     1,
-    4
+    5
    ],
    "deps": [
     "company",
     "math-symbol-lists"
    ],
-   "commit": "a796053590012e6a15c8b527b521ffc15d137bd0",
-   "sha256": "1y1fw926insgdl7ib9ynxjrxf3p6wfjkfxvf5vgdca7267cvcll1"
+   "commit": "3e1bd33f5a5a3fe4afc834919a4ad36c34f5ce98",
+   "sha256": "010p3rhb7win6ndx3ilz2lcg69d2qyxfvpi0hcid2srzxffpwn3i"
   }
  },
  {
@@ -15583,15 +15607,15 @@
   "repo": "company-mode/company-quickhelp",
   "unstable": {
    "version": [
-    20220825,
-    1037
+    20221212,
+    534
    ],
    "deps": [
     "company",
     "pos-tip"
    ],
-   "commit": "6660a1b380b9599af9ef1cc617168db83f24b9b7",
-   "sha256": "175zw6jnkr6cf3nl9gvyjj69pzv4w1p19gjid9dkhqy38wyslkr9"
+   "commit": "9505fb09d064581da142d75c139d48b5cf695bd5",
+   "sha256": "14sm431636k72pc9iz2kmxxrk0q0ijbwy4gnl0qxqh41p9pqm148"
   },
   "stable": {
    "version": [
@@ -15609,10 +15633,10 @@
  },
  {
   "ename": "company-quickhelp-terminal",
-  "commit": "f5fa4121cd4e2a49adfd23929c73f385cf7d1264",
-  "sha256": "13pig4bkfhwvpak78v85dzmrv7hwqd3pz4s5y8cb7xa033i1v78s",
+  "commit": "ad9811a64dbb3196b5357be8ac31ca0fd165e5e8",
+  "sha256": "0hxdf6vwswq2ac3w43v801wp21rqd57bgqcj3jrqgkj330a5yxaj",
   "fetcher": "github",
-  "repo": "jcs-elpa/company-quickhelp-terminal",
+  "repo": "jcs-legacy/company-quickhelp-terminal",
   "unstable": {
    "version": [
     20220704,
@@ -16230,17 +16254,15 @@
   "repo": "emacs-php/composer.el",
   "unstable": {
    "version": [
-    20221111,
-    1808
+    20221120,
+    202
    ],
    "deps": [
-    "f",
     "php-runtime",
-    "s",
     "seq"
    ],
-   "commit": "6a6e3eb46b4ae380f9f56362d6525d6725fc1b0a",
-   "sha256": "0qf73cgy7jmchk8hvabg7v07wq0scfdm06vsbf1m2ds5zq8lcbnb"
+   "commit": "2299cd731205906350d615021f99a66d7a8905c2",
+   "sha256": "1s1wmvav83djcg6jgf5cjvwjm045y5fbwf0sqwgkfk8m4ka4473a"
   },
   "stable": {
    "version": [
@@ -16478,25 +16500,25 @@
   "repo": "minad/consult",
   "unstable": {
    "version": [
-    20221117,
-    807
+    20221211,
+    1019
    ],
    "deps": [
     "compat"
    ],
-   "commit": "35b57c1996b0887d4940960f1cd7deb7a5f4a2d9",
-   "sha256": "13i6r3910w9i6zaawhxwmkrnck43qxl8j6acrqn6qjd9cyh2j8n5"
+   "commit": "b404039f567ce296823425b641b2348482a1750e",
+   "sha256": "15k9ag2qf19bnxid2f0hk8w2fqa11zy4k7s6mh7nbibwm5d4vjk9"
   },
   "stable": {
    "version": [
     0,
-    20
+    29
    ],
    "deps": [
     "compat"
    ],
-   "commit": "d5b328637255ad6e7da4190ca15f3da040bbb606",
-   "sha256": "1rm53sqfl8hnb1l1fr0s8kxgp03prc2ggywqs5ssiqx87vhyn70w"
+   "commit": "c3608b1f634aebf8770ecb1d933a1ae9c34ecdf8",
+   "sha256": "11wk1511hj8m9rmccgq4fb8x7vlr9pi00a9h285lxwj1bdmy9dlz"
   }
  },
  {
@@ -16713,6 +16735,56 @@
    "sha256": "1zrxigf7bnx6l9lv2xvnn3ba6c9dndijw1vlnli56cv215i0r4f6"
   }
  },
+ {
+  "ename": "consult-git-log-grep",
+  "commit": "331c40402b02dd11d84f76b041728c6a7556aa8a",
+  "sha256": "1q8sy39a5jh3abbzxp1h9q59zhbfyffff3mcw9wi491gkacx4p8m",
+  "fetcher": "github",
+  "repo": "ghosty141/consult-git-log-grep",
+  "unstable": {
+   "version": [
+    20221117,
+    1938
+   ],
+   "deps": [
+    "consult"
+   ],
+   "commit": "1d58fd3d6b1d7baeacbb0d1a09cee440397f5552",
+   "sha256": "10ppf1lzqbgcvncy4hjd9k0kbpl35xg7vykiyqrvii8j2hld0znd"
+  }
+ },
+ {
+  "ename": "consult-hatena-bookmark",
+  "commit": "7a14748b58bba3d89324fd3e3ed7e50963fffa52",
+  "sha256": "1km2wqy8jard8017a5qahrr5ghxgl0xshbycggfxdd2z6n6pxbyg",
+  "fetcher": "github",
+  "repo": "Nyoho/consult-hatena-bookmark",
+  "unstable": {
+   "version": [
+    20221125,
+    109
+   ],
+   "deps": [
+    "async-await",
+    "consult"
+   ],
+   "commit": "b85484b11705ebd896878d3ac7fdb12bc8c9637a",
+   "sha256": "1xvi28wvagcabk1q6ckw4f97knm59rl86jd3pndz2ljv842rzbix"
+  },
+  "stable": {
+   "version": [
+    0,
+    3,
+    1
+   ],
+   "deps": [
+    "async-await",
+    "consult"
+   ],
+   "commit": "b85484b11705ebd896878d3ac7fdb12bc8c9637a",
+   "sha256": "1xvi28wvagcabk1q6ckw4f97knm59rl86jd3pndz2ljv842rzbix"
+  }
+ },
  {
   "ename": "consult-ls-git",
   "commit": "af90413953b4b6a4d6c1b9919835703035b565d7",
@@ -16772,16 +16844,16 @@
   "repo": "mclear-tools/consult-notes",
   "unstable": {
    "version": [
-    20221108,
-    1835
+    20221208,
+    1448
    ],
    "deps": [
     "consult",
     "dash",
     "s"
    ],
-   "commit": "92f54a5fe345d390a11acf9008661fe73ae28539",
-   "sha256": "0rc5cj6x4basnlvrndnwph0bk6drk07mh8chhrrh4pqlw9nv089f"
+   "commit": "da0cd4105fcba365375cba45aa80d293969231fa",
+   "sha256": "0cql9vj72p4pvvwdhkj9dnbis4m01kwza02q88zvwlzg800s5mwp"
   }
  },
  {
@@ -16823,15 +16895,15 @@
   "repo": "jgru/consult-org-roam",
   "unstable": {
    "version": [
-    20221119,
-    811
+    20221120,
+    718
    ],
    "deps": [
     "consult",
     "org-roam"
    ],
-   "commit": "4f5e77d36fb8256818df9042ee699954566d81d5",
-   "sha256": "06xd014f03z8mzg2a7gln2bhv260rgq4zpcwxmkwn6kg5kcn5x0l"
+   "commit": "96c95e5a14378cc6fc9c22981f5bfd9e18c419f6",
+   "sha256": "1mjz73sv2hkirlsr3hmjfivknwydb4yjf90kk5a4zwmhcs3vlh8q"
   }
  },
  {
@@ -17238,14 +17310,14 @@
   "repo": "galeo/corfu-doc",
   "unstable": {
    "version": [
-    20220621,
-    1554
+    20221128,
+    1533
    ],
    "deps": [
     "corfu"
    ],
-   "commit": "da931367802d01e87e1e496ba5b51aa9126a705d",
-   "sha256": "08ql4fi06w1v4f2xx24ajym513pi8pzxhd7y5zwrnk0kq2p8dr4p"
+   "commit": "0e6125cd042506a048feb7b6446a5653eccfcff5",
+   "sha256": "1cpx9flv6m10h1rganjmbccc289c4hzss9kd9mw6krsxiik65xl7"
   }
  },
  {
@@ -17396,14 +17468,14 @@
   "repo": "ideasman42/emacs-counsel-at-point",
   "unstable": {
    "version": [
-    20220731,
-    2354
+    20221212,
+    1123
    ],
    "deps": [
     "counsel"
    ],
-   "commit": "65a7244ad6342ac79c612fbc6e5ca54759ebaf03",
-   "sha256": "1vwn977gjjvk1jhcyzncv2ycr6dbyh64if0f2f87bwl1yf7hsf41"
+   "commit": "014e3e77a06868d0cea73214eec5d5c9a7da7223",
+   "sha256": "1lcihmc31ljdmjsw7x42wvvcm27c17vb31c8fn3sx6gcmpqn1lkx"
   }
  },
  {
@@ -17583,14 +17655,14 @@
   "repo": "redguardtoo/counsel-etags",
   "unstable": {
    "version": [
-    20220825,
-    259
+    20221213,
+    209
    ],
    "deps": [
     "counsel"
    ],
-   "commit": "e38b12771183fd43fb94c9fa562b20b5efeefc1b",
-   "sha256": "0r4mq4kxbj2kfg3nwni0canp1nvzl7j9jvpi523bj0apfrab1p9v"
+   "commit": "a65c03d2a82bae2571993b77b980f2f27c138ecb",
+   "sha256": "05wwy9rphwm753xxiab25dl3v9f4h59g9zydzpnrh7wpi3yldi68"
   },
   "stable": {
    "version": [
@@ -18447,14 +18519,14 @@
   "repo": "bbatsov/crux",
   "unstable": {
    "version": [
-    20210811,
-    436
+    20221121,
+    859
    ],
    "deps": [
     "seq"
    ],
-   "commit": "6bfd212a7f7ae32e455802fde1f9e3f4fba932a0",
-   "sha256": "01727k1fxiq1v2q6slp23gc98yqhflp6dcy3yr0yn9ibqx3pi93q"
+   "commit": "f8789f67a9d2e1eb31a0e4531aec9bb6d6ec1282",
+   "sha256": "0bsyrp0xmsi1vdpgpx6n3vfrmh75bpp8ncync8srzx6clbl71ch4"
   },
   "stable": {
    "version": [
@@ -18558,20 +18630,20 @@
   "repo": "emacs-csharp/csharp-mode",
   "unstable": {
    "version": [
-    20220819,
-    1351
+    20221126,
+    2005
    ],
-   "commit": "6e9d1f6b9900d3b8aa4106abf84a89311dfed85f",
-   "sha256": "1shyv3lkilbglqlg0mzaz9aslx3xg9gjp63phdvhsgafvwzpi254"
+   "commit": "d8b058c9e9d0429ea7e81d121ce19b064bd7e0f5",
+   "sha256": "1d0pf236xi4c7fazv67a53yrac24lilnkzp9pb55xm88gig7rfmz"
   },
   "stable": {
    "version": [
-    1,
-    1,
-    1
+    2,
+    0,
+    0
    ],
-   "commit": "9917e1b97d6a374c8043124817142ea3419a649b",
-   "sha256": "0wfd4jdjsq8qp6pavf25y87dxvlnsqapfi4c4m3xj24baalr2dpq"
+   "commit": "d8b058c9e9d0429ea7e81d121ce19b064bd7e0f5",
+   "sha256": "1d0pf236xi4c7fazv67a53yrac24lilnkzp9pb55xm88gig7rfmz"
   }
  },
  {
@@ -19233,14 +19305,14 @@
   "repo": "ideasman42/emacs-cycle-at-point",
   "unstable": {
    "version": [
-    20221017,
-    149
+    20221212,
+    1123
    ],
    "deps": [
     "recomplete"
    ],
-   "commit": "ef2c2dbbf6c7682d9a80eebc2ae721d5d93b1698",
-   "sha256": "0j6gphh61snmg8vhbs8rynw08llh67s91hzy1bcyqccn8wcwbqrx"
+   "commit": "b6536069bbf683e22700af968909fa99d68c749a",
+   "sha256": "0kp7bkkjk3islkhp5zw7536syxbi1gwqnnzlc9fr0zgwdyk1slm2"
   }
  },
  {
@@ -19317,17 +19389,17 @@
  },
  {
   "ename": "cython-mode",
-  "commit": "be9bfabe3f79153cb859efc7c3051db244a63879",
-  "sha256": "0asai1f1pncrfxx296fn6ky09hj1qam5j0dpxxkzhy0a34xz0k2i",
+  "commit": "85c1dbaebf1f21d2ac66633b73112e96cd0b2128",
+  "sha256": "00yi8crjvx71j5zcdd23g73rnf13qna0nk5zbwzga3lfhqrmlfn2",
   "fetcher": "github",
-  "repo": "cython/cython",
+  "repo": "cython/emacs-cython-mode",
   "unstable": {
    "version": [
-    20211111,
-    1407
+    20221130,
+    1257
    ],
-   "commit": "b75af38ce5c309cd84c1835220932e53e9a9adb6",
-   "sha256": "1ry8axsxd8n55vvq015s6285fhjq03rd927m3yg74850xaa8grq7"
+   "commit": "3e4790559d3168fe992cf2aa62f01423038cedb5",
+   "sha256": "03kilbl9mp1hs7mpqb6vs6sbmhplpm4qg93sn1vhn34q710iccb0"
   },
   "stable": {
    "version": [
@@ -19378,6 +19450,30 @@
    "sha256": "0mwd412d2kha8avkyhvvkh8r7an859xk18f7phgx7kj989pr3xkr"
   }
  },
+ {
+  "ename": "d2-mode",
+  "commit": "79abbec271b1a148ab2c4a45e8a44eb776c60e35",
+  "sha256": "09gvyszpycar32j4pyq8nwkwmx0x225pvy8my12vym3jlw2rl19b",
+  "fetcher": "github",
+  "repo": "andorsk/d2-mode",
+  "unstable": {
+   "version": [
+    20221213,
+    1252
+   ],
+   "commit": "d57d5405645192ae3291dad9c64197c5b72ee852",
+   "sha256": "0qdia2kfhm0ysmzf7lzf39l390cwiqz13mhk6sl1y4c4vhd41vjp"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    1
+   ],
+   "commit": "ec3faea2deff52c2265e41a8a0674bffe2b7ab46",
+   "sha256": "0b551lji4mky1jgczg7mq8g12yy1d1r400p7m5nz4z8kwq7g0mhb"
+  }
+ },
  {
   "ename": "dactyl-mode",
   "commit": "72d503380511d2d6580b9522b6e0bd2d800bdebe",
@@ -19478,11 +19574,11 @@
   "repo": "rails-to-cosmos/danneskjold-theme",
   "unstable": {
    "version": [
-    20220316,
-    1101
+    20221121,
+    634
    ],
-   "commit": "054c0b9bc9cefb53a4065096e66707d20885c461",
-   "sha256": "1bw9ng01d0y6ri67w42z8ql37kxxra59v4cnra94s00abc212lja"
+   "commit": "39ff00f8a40bcab96afd9450195124b57becd625",
+   "sha256": "0iqljbvl4rliaj2lkmwl7ls94kx5ig6gi9c8gddk8l61b7chrqyl"
   }
  },
  {
@@ -19534,8 +19630,8 @@
   "repo": "emacs-lsp/dap-mode",
   "unstable": {
    "version": [
-    20221118,
-    1707
+    20221210,
+    1958
    ],
    "deps": [
     "bui",
@@ -19548,8 +19644,8 @@
     "posframe",
     "s"
    ],
-   "commit": "461f15f920c37ed06a53c1082287c5801a317b52",
-   "sha256": "1ny1agamc5iyh340gwrf59qyl9sp58nn62p6y8z6jsrxl08z4ipy"
+   "commit": "4444bbd96908c2b381f7b9946133827680c9fa2f",
+   "sha256": "0irqqxwmylaqllf484lnq47cswsild5pz5k45s6f76h27zdhchxv"
   },
   "stable": {
    "version": [
@@ -19884,11 +19980,11 @@
   "repo": "emacs-dashboard/emacs-dashboard",
   "unstable": {
    "version": [
-    20221118,
-    1318
+    20221206,
+    1228
    ],
-   "commit": "92106c5a39e703bf18efa67a9c7dc92260845788",
-   "sha256": "0vfkm1x8x0azifyafnj7pg6lalvhrhhsizwm9vjb500fkjjhkazr"
+   "commit": "f4efda4d169cc2eb43c409a3669df5d78dd17ec6",
+   "sha256": "1qq4p6pm3jslkk180jaf3yglrmd6xrghqfq7bmiyn3jqs2lnvhbz"
   },
   "stable": {
    "version": [
@@ -19930,14 +20026,14 @@
   "repo": "emacs-dashboard/dashboard-ls",
   "unstable": {
    "version": [
-    20220704,
-    633
+    20221209,
+    1940
    ],
    "deps": [
     "dashboard"
    ],
-   "commit": "5ff42002b501cfb9b76b975d37c7a899f013292c",
-   "sha256": "0v3vcdg45dq1nwspyr8r1xdh30pzb2lqy24x7jhn4v2j5apxywnk"
+   "commit": "dfae29a77ad4e8eaabc0b41a0138d1c084f91cf4",
+   "sha256": "1i1ylh7qlipdcmqsfdw02pccca7mi0pjsxx9bl1h84j4zibxlpf1"
   },
   "stable": {
    "version": [
@@ -20058,8 +20154,8 @@
  },
  {
   "ename": "datetime",
-  "commit": "91ef4352603cc69930ab3d63f0a90eee63f5f328",
-  "sha256": "0c000fnqg936dhjw5qij4lydzllw1x1jgnyy960zh6r61pk062xj",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1qqfs13ja60hnppwcfv5h58zd9idd3dl91ycycnx0igy7xlfizid",
   "fetcher": "github",
   "repo": "doublep/datetime",
   "unstable": {
@@ -20103,8 +20199,8 @@
  },
  {
   "ename": "datomic-snippets",
-  "commit": "4da8ec133ec5e1204966c1b12c9bc0ca1b50d643",
-  "sha256": "0lax0pj4k9c9n0gmrvil240pc9p25535q3n5m8nb2ar4sli8dn8r",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0wwh3hgz2iilcs7460knwmspn3k8pwlfplbavhs4rx0shg7xvf20",
   "fetcher": "github",
   "repo": "magnars/datomic-snippets",
   "unstable": {
@@ -20123,8 +20219,8 @@
  },
  {
   "ename": "dayone",
-  "commit": "a7c34ae046b75994cf04d16642bf28d4645d1821",
-  "sha256": "0hi09dj00h6g5r84jxglwkgbijhfxknx4mq5gcl5jzjis5affk8l",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1zkdn9j88ankb4cdaql9vip93illwn1mhpj2b9zlvmdpfqi048p0",
   "fetcher": "github",
   "repo": "mori-dev/emacs-dayone",
   "unstable": {
@@ -20226,8 +20322,8 @@
  },
  {
   "ename": "ddskk",
-  "commit": "570bde6b4b89eb74eaf47dda64004cd575f9d953",
-  "sha256": "1bgjpr7dikl360famf7fnd610z8wgj00pg3s5z632wra0yg331yy",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0gw3k5hw2ndhjjvf86cpz8p2ww1pq3dg6xk2g4prnq5csv2dzhgh",
   "fetcher": "github",
   "repo": "skk-dev/ddskk",
   "unstable": {
@@ -20489,11 +20585,11 @@
   "repo": "ideasman42/emacs-default-font-presets",
   "unstable": {
    "version": [
-    20220731,
-    2219
+    20221212,
+    1123
    ],
-   "commit": "80380aa053c78b7126275e269e80d8988ba3f1e3",
-   "sha256": "07bvlb7n8gryjc205bfpx7k0liibx4cakv9aisc5nfifxqygmv1n"
+   "commit": "08f8b9d19f082bfb74fb48640d0347ff86188ddb",
+   "sha256": "0x1ba7gm82r358cdpmh5pgg8lwyjfg29png3qavfxkn4a6mpzqc6"
   }
  },
  {
@@ -20936,20 +21032,20 @@
   "repo": "niklaseklund/detached.el",
   "unstable": {
    "version": [
-    20221118,
-    1226
+    20221129,
+    1430
    ],
-   "commit": "8c7a2e1129b254946d86a7b7ae1c8378afab7b69",
-   "sha256": "0fcvx4x9yzzl3qac8gh565jzb52w9j2xdbiw60xyqdxihljpqv6m"
+   "commit": "6b64d4d8064cee781e071e825857b442ea96c3d9",
+   "sha256": "1mlkpzxp58imwjmn50aslybj6clljjm7pji0ql4dj52kwv2zcvvh"
   },
   "stable": {
    "version": [
     0,
-    9,
-    2
+    10,
+    1
    ],
-   "commit": "6415d90f8260b6c5f1da00e0028acf4be5b4053e",
-   "sha256": "0bcrqqim6is75d4zadswxp162m9gd34xmb2wxsx9rhvkwq0ln35k"
+   "commit": "fedb0df5b0fbba13c662107855fb07a922793096",
+   "sha256": "0dvvyqc0nw9has54vps10f5iv831cb29vqvbvx0m2djv9pacqp17"
   }
  },
  {
@@ -21192,11 +21288,11 @@
   "repo": "ideasman42/emacs-diff-ansi",
   "unstable": {
    "version": [
-    20220731,
-    2329
+    20221213,
+    432
    ],
-   "commit": "c4f350da4302cd7d33343d83d5faaeae6795768f",
-   "sha256": "06k3ppgwng3b0234qpvpq7cvfcdc3fkwm813qpmddcwbg9b8m7fn"
+   "commit": "814d76cd1129a5624a60e2e7f760a5e340c51658",
+   "sha256": "0c50lzy7sydjbz6xmp9pm69j5cxdl8gwihxrqf6b2nafvlgfhmyn"
   }
  },
  {
@@ -21207,11 +21303,11 @@
   "repo": "ideasman42/emacs-diff-at-point",
   "unstable": {
    "version": [
-    20220708,
-    211
+    20221212,
+    1123
    ],
-   "commit": "b32a741d5967b38749039ceafec85062a45e6bcd",
-   "sha256": "17mivblmnnm2yy1154fvy5lf36rxn0vmcl2c94pn5rnrbndxpdrd"
+   "commit": "d4ed2308a04b05870bdf74407064d9b597504cdb",
+   "sha256": "14byxl04a23pyk3c6dh8ihsl5djm76g5wi4lzyjjl2h894al01x2"
   }
  },
  {
@@ -21368,20 +21464,20 @@
   "repo": "retroj/digistar-mode",
   "unstable": {
    "version": [
-    20210129,
-    1719
+    20221201,
+    2332
    ],
-   "commit": "e12b128023b7696a23545f812877e8c6531d261c",
-   "sha256": "17ja51xcwmiy66000k08z8c7za4rivsi1w8w650s8byd4v9nkc75"
+   "commit": "06795403c30f3b3c7b72d7cb5ca33c32d0aaee49",
+   "sha256": "13zri0mf1gn97nn8h79j82i7975dnzyvpbvw5kj69wn4mw2jf1y8"
   },
   "stable": {
    "version": [
     0,
     9,
-    2
+    4
    ],
-   "commit": "e12b128023b7696a23545f812877e8c6531d261c",
-   "sha256": "17ja51xcwmiy66000k08z8c7za4rivsi1w8w650s8byd4v9nkc75"
+   "commit": "06795403c30f3b3c7b72d7cb5ca33c32d0aaee49",
+   "sha256": "13zri0mf1gn97nn8h79j82i7975dnzyvpbvw5kj69wn4mw2jf1y8"
   }
  },
  {
@@ -21744,15 +21840,15 @@
   "repo": "Fuco1/dired-hacks",
   "unstable": {
    "version": [
-    20161012,
-    1104
+    20221127,
+    1247
    ],
    "deps": [
     "dash",
     "dired-hacks-utils"
    ],
-   "commit": "bef0c7eb03474defa02bbba5c15401a766c8ff7c",
-   "sha256": "1l7kay58ix9gmn06nws04f642svy0s1zplh86m7ihq4b6jb04hxj"
+   "commit": "41d3eb42195d9f0894c20d18cc8e722b099aa1c1",
+   "sha256": "0r08nxx5gw0sz9xhby77nw6rxd19wzvi9zkjkqwgixpxhbz6akvv"
   }
  },
  {
@@ -21763,16 +21859,16 @@
   "repo": "Fuco1/dired-hacks",
   "unstable": {
    "version": [
-    20210403,
-    1230
+    20221127,
+    1247
    ],
    "deps": [
     "dash",
     "dired-hacks-utils",
     "f"
    ],
-   "commit": "7c0ef09d57a80068a11edc74c3568e5ead5cc15a",
-   "sha256": "0qqj16r7p6pidlyj7fi0s3xhi13065642j20hlnply8nrq782vpj"
+   "commit": "41d3eb42195d9f0894c20d18cc8e722b099aa1c1",
+   "sha256": "0r08nxx5gw0sz9xhby77nw6rxd19wzvi9zkjkqwgixpxhbz6akvv"
   }
  },
  {
@@ -21905,8 +22001,8 @@
   "repo": "Fuco1/dired-hacks",
   "unstable": {
    "version": [
-    20191105,
-    1404
+    20221127,
+    1247
    ],
    "deps": [
     "cl-lib",
@@ -21914,8 +22010,8 @@
     "dired-hacks-utils",
     "f"
    ],
-   "commit": "f49a8bbf95f70671a74a24f7f4de453b2686be46",
-   "sha256": "0b5mk501sy3b2ak46yyy8qcl5f5fsc9py750n962qfh2zs1amrbs"
+   "commit": "41d3eb42195d9f0894c20d18cc8e722b099aa1c1",
+   "sha256": "0r08nxx5gw0sz9xhby77nw6rxd19wzvi9zkjkqwgixpxhbz6akvv"
   }
  },
  {
@@ -21947,14 +22043,14 @@
   "repo": "Fuco1/dired-hacks",
   "unstable": {
    "version": [
-    20201005,
-    2318
+    20221127,
+    1247
    ],
    "deps": [
     "dash"
    ],
-   "commit": "d6d4d1930969bbc22fd0551d5195887bf92cab3e",
-   "sha256": "0nhd2f6ybdcb4nb6klallvjfdfkfn1vp2j29zi1d7spi7ksv6l4f"
+   "commit": "41d3eb42195d9f0894c20d18cc8e722b099aa1c1",
+   "sha256": "0r08nxx5gw0sz9xhby77nw6rxd19wzvi9zkjkqwgixpxhbz6akvv"
   }
  },
  {
@@ -22097,15 +22193,15 @@
   "repo": "Fuco1/dired-hacks",
   "unstable": {
    "version": [
-    20181114,
-    1723
+    20221127,
+    1247
    ],
    "deps": [
     "dash",
     "dired-hacks-utils"
    ],
-   "commit": "c7184dc8f6ed3f2330db8d8f21f01c4b08056dd3",
-   "sha256": "1i5a6srd3fpqdvvhyv0swybznimx9ilpm3sd76ha3shispyij1x5"
+   "commit": "41d3eb42195d9f0894c20d18cc8e722b099aa1c1",
+   "sha256": "0r08nxx5gw0sz9xhby77nw6rxd19wzvi9zkjkqwgixpxhbz6akvv"
   }
  },
  {
@@ -22116,15 +22212,15 @@
   "repo": "Fuco1/dired-hacks",
   "unstable": {
    "version": [
-    20180922,
-    1113
+    20221127,
+    1247
    ],
    "deps": [
     "dash",
     "dired-hacks-utils"
    ],
-   "commit": "a45737d3a5aaac6928ebd7af041e5603dffaca64",
-   "sha256": "1bhz0x7sa4a56f5ha8h9w36y5pirvzhkhczyfwf4z74j4z5z44sm"
+   "commit": "41d3eb42195d9f0894c20d18cc8e722b099aa1c1",
+   "sha256": "0r08nxx5gw0sz9xhby77nw6rxd19wzvi9zkjkqwgixpxhbz6akvv"
   }
  },
  {
@@ -22194,15 +22290,15 @@
   "repo": "Fuco1/dired-hacks",
   "unstable": {
    "version": [
-    20190722,
-    1109
+    20221127,
+    1247
    ],
    "deps": [
     "dash",
     "dired-hacks-utils"
    ],
-   "commit": "886befe113fae397407c804f72c45613d1d43535",
-   "sha256": "1cvibg90ggyrivpjmcfprpi2fx7dpa68f8kzg08s88gw5ib75djl"
+   "commit": "41d3eb42195d9f0894c20d18cc8e722b099aa1c1",
+   "sha256": "0r08nxx5gw0sz9xhby77nw6rxd19wzvi9zkjkqwgixpxhbz6akvv"
   }
  },
  {
@@ -22213,15 +22309,15 @@
   "repo": "Fuco1/dired-hacks",
   "unstable": {
    "version": [
-    20180401,
-    2206
+    20221127,
+    1247
    ],
    "deps": [
     "dash",
     "dired-hacks-utils"
    ],
-   "commit": "89af4f12ce4a0692c9c9824eacf56875ca86cb36",
-   "sha256": "0nyc17b029ksa6aai5890g6ainncixgig9cnjjp7khcifmrrpw9s"
+   "commit": "41d3eb42195d9f0894c20d18cc8e722b099aa1c1",
+   "sha256": "0r08nxx5gw0sz9xhby77nw6rxd19wzvi9zkjkqwgixpxhbz6akvv"
   }
  },
  {
@@ -22285,15 +22381,15 @@
   "repo": "stsquad/dired-rsync",
   "unstable": {
    "version": [
-    20220729,
-    1031
+    20221206,
+    246
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "7bdc1dd7c9e1217a20a4e1f26c3d1a3ed35f4a14",
-   "sha256": "1qwdc92rzqdzv96rz4q9davzs0myirmf1cyr0cly2wqxg4zmms18"
+   "commit": "0933362b518c436469263ec2ec7f6bdecf6cb81b",
+   "sha256": "17y0c36wfsg6vkw7b9v00jpd4zn1ahkpqjrc8sqpjn0aq89zdblk"
   },
   "stable": {
    "version": [
@@ -22370,15 +22466,15 @@
   "repo": "Fuco1/dired-hacks",
   "unstable": {
    "version": [
-    20210105,
-    1127
+    20221127,
+    1247
    ],
    "deps": [
     "dash",
     "dired-hacks-utils"
    ],
-   "commit": "1f19e249bdc66163b10028271943fc7b87e936ae",
-   "sha256": "1hwscganzprihp7820j1dw758pv0nili1gzqdin5p64fcgm54av0"
+   "commit": "41d3eb42195d9f0894c20d18cc8e722b099aa1c1",
+   "sha256": "0r08nxx5gw0sz9xhby77nw6rxd19wzvi9zkjkqwgixpxhbz6akvv"
   }
  },
  {
@@ -23223,8 +23319,8 @@
  },
  {
   "ename": "dkdo",
-  "commit": "2d4f75f6f6349b81ddbaaf35fb5d7ddeb4cde622",
-  "sha256": "0p7ybgldjs046jrkkbpli1iicfmblpxfz9lql8m8sz7lpjn7h300",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "18szxqhn2jzy3y2x5f89nczvwq8m7z3sbr4xjywwvzi4x1p552sy",
   "fetcher": "github",
   "repo": "davidkeegan/dkdo",
   "unstable": {
@@ -23347,11 +23443,11 @@
   "repo": "ideasman42/emacs-doc-show-inline",
   "unstable": {
    "version": [
-    20220731,
-    2330
+    20221213,
+    419
    ],
-   "commit": "02f2187d815b480e316238e2b8568bccc5e38fdd",
-   "sha256": "1i4lzq60d5i3yiibgf8nx97xfr477gkp4pyd5r2q1sykv9hjlr51"
+   "commit": "885d171da0076554fc0f147de7cf82480da451bc",
+   "sha256": "1rgfcllvjcxpqgpkn912966ppgdfy49xbqzyasx7bn7ggkmsi7vh"
   }
  },
  {
@@ -23600,8 +23696,8 @@
  },
  {
   "ename": "docstr",
-  "commit": "97d68e8842fdfcda9c8865ccc53b1d0d7c42a7e7",
-  "sha256": "0zq6pm84l6cqa57198hn5pk596wlkcnk46g01q1072650i8bp58x",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1jyhs8gdy82jiz9p38wgarm7s7c24r1lgcdz2mdxwfvfnb72pwxl",
   "fetcher": "github",
   "repo": "emacs-vs/docstr",
   "unstable": {
@@ -23758,15 +23854,15 @@
   "repo": "seagle0128/doom-modeline",
   "unstable": {
    "version": [
-    20221111,
-    711
+    20221130,
+    311
    ],
    "deps": [
     "compat",
     "shrink-path"
    ],
-   "commit": "440fd160b4dff530465938bed40094a0d413fc11",
-   "sha256": "0ablv6fyqb6mzzk7iyx24nj5xmmmhw7kqmi2xldjv0a7aplmxbqr"
+   "commit": "9f6ca7d61d89feb9b5a928f0eed899009740f7e9",
+   "sha256": "1a81nlis2k5n9fs14m5iki6v54jdvsvglxvwna6dwnmwykpmnm39"
   },
   "stable": {
    "version": [
@@ -24241,8 +24337,8 @@
  },
  {
   "ename": "drupal-spell",
-  "commit": "bb859d9755bde3fd852bc7d08f2fab2429ba31b3",
-  "sha256": "117rr2bfnc99g3qsr127grxwaqp54cxjaj3nl2nr6z78nja0fij3",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0fj741608g9d98x3dg0hmx9z34qr2q8s4ypyrhyqzqcz5qzn938y",
   "fetcher": "github",
   "repo": "arnested/drupal-spell",
   "unstable": {
@@ -24369,8 +24465,8 @@
  },
  {
   "ename": "ducpel",
-  "commit": "2d64adac965e1dac0f29dab9a587cd6ce9c3bb3a",
-  "sha256": "1cqrkgg7n9bhjswnpl7yc6w6yjs4gfbliaqsimmf9z43wk2ml4pc",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1jppm79d6b961ikm0w1hs4yj27dbqxd12581524pq2571hs2wcmw",
   "fetcher": "github",
   "repo": "alezost/ducpel",
   "unstable": {
@@ -24478,10 +24574,10 @@
    "version": [
     3,
     6,
-    0
+    1
    ],
-   "commit": "c3b75bdfd3763b39aaac8baa5104312ac701d501",
-   "sha256": "0kgg5a2y1zxc6av2vmlh4vy46lsgnq2xvxjpv3m5i8pzgv0angsg"
+   "commit": "7d2788fc94a071bca897aefc95f1464911870a4c",
+   "sha256": "0gv851wxbv5ln20429nj7p92spzxgw8vngg9z94q39aawn6q8lx6"
   }
  },
  {
@@ -24575,11 +24671,11 @@
   "repo": "xenodium/dwim-shell-command",
   "unstable": {
    "version": [
-    20221115,
-    2354
+    20221203,
+    1801
    ],
-   "commit": "c6a84a93c687b6ada6ea297135125cff232520d9",
-   "sha256": "1krm1pn73wk1s3gvif4vk7q281nx0syh5dfai3lmkd6jwphwhzxj"
+   "commit": "da71ed398c143105dedba794a3996c181d44ae54",
+   "sha256": "1svzdwk562jqzdldi308vligci7rh8129ysw34sy2g3pd5ih1rmc"
   }
  },
  {
@@ -24590,14 +24686,14 @@
   "repo": "harsman/dyalog-mode",
   "unstable": {
    "version": [
-    20221102,
-    913
+    20221205,
+    814
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "1fe61fa2e0145af434f3fa1c5077b973389d8651",
-   "sha256": "1swvwnbzp848ih41xmgvrvzii2s9qdxd7lfkcik4pm5br0njmx2m"
+   "commit": "245985f334f697f86e6791ab1b8bbe27b3653bd7",
+   "sha256": "1zhzdq0sr3k8lkpdckkw6axqj3f2arp3mk77cldkarcqn4myknjy"
   }
  },
  {
@@ -25253,14 +25349,14 @@
   "repo": "joostkremers/ebib",
   "unstable": {
    "version": [
-    20221113,
-    1408
+    20221209,
+    1456
    ],
    "deps": [
     "parsebib"
    ],
-   "commit": "374400c99f600cfda703da4fb8d16898be48cb74",
-   "sha256": "1azgsjf5j8k6llq74brykidcb2mnq6fghk8jyq7qad5afh7n0mrc"
+   "commit": "56c2d15d9eb796108b3105e17904c0e730f6247b",
+   "sha256": "1m5xia678z2sdazvk45m8j2rf6h582m28ldjnqj88whagqyr7h68"
   },
   "stable": {
    "version": [
@@ -25298,17 +25394,17 @@
   "repo": "flexibeast/ebuku",
   "unstable": {
    "version": [
-    20220725,
-    832
+    20221122,
+    427
    ],
-   "commit": "5b8bf34b8ea5d05f0b8dfc12bfea825f9cffbeda",
-   "sha256": "04733lqa6z3kmdjcgdi58q3wrqan2qib43rvjw51qc739fwmwb5y"
+   "commit": "0c6cf404a49bd68800221446df186fffa0139325",
+   "sha256": "09fkzmcvzdbdjaa167wiybj0kir7y12pcq2varjywshvq2l7niz4"
   }
  },
  {
   "ename": "ecb",
-  "commit": "4db5183f35bedbc459843ad9f442f9cb6608c5fc",
-  "sha256": "0z61p9zgv7gcx04m4jv16a3mn9kjvnw0rdd65kpvbmzkgls0nk8d",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1vb66hangxa8p7khjxsk6if2n8hagl0zk6k20lr4qm41r8bl7iqf",
   "fetcher": "github",
   "repo": "ecb-home/ecb",
   "unstable": {
@@ -25391,8 +25487,8 @@
  },
  {
   "ename": "ecukes",
-  "commit": "14cf66e6929db2a0f377612e786aaed9eb12b799",
-  "sha256": "0ava8hrc7r1mzv6xgbrb84qak5xrf6fj8g9qr4i4g0cr7843nrw0",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "15z6ibcrgk5jaipg9xj5vyfkdyhh570mwn805nglyjj3rnvncqqr",
   "fetcher": "github",
   "repo": "ecukes/ecukes",
   "unstable": {
@@ -25431,8 +25527,8 @@
  },
  {
   "ename": "edbi",
-  "commit": "238a11afa52d2c01d69eb16ffd7d07ccd6dff403",
-  "sha256": "0qq0j16n8lyvkqqlcsrq1m7r7f0in6b92d74mpx5c6siv6z2vxlr",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0m325rcwm6n2pi1gki780hbwlnfiqwffy8jxp9fs1dj0n3wzjp6q",
   "fetcher": "github",
   "repo": "kiwanami/emacs-edbi",
   "unstable": {
@@ -25658,8 +25754,8 @@
  },
  {
   "ename": "edit-color-stamp",
-  "commit": "2ad2ea105b895cb958ce0ab2bf2fad2b40d41b2f",
-  "sha256": "1f8v8w3w7vb8jv29w06mplah8yfcs5qfjz2w4irv0rg7dwzy3zk8",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1a7bjp0x024xd9h4lhdn7kzrga9n5g8msmfw97qfp8idgd1xhr11",
   "fetcher": "github",
   "repo": "sabof/edit-color-stamp",
   "unstable": {
@@ -25938,17 +26034,17 @@
   "repo": "sinic/ednc",
   "unstable": {
    "version": [
-    20220404,
-    2105
+    20221201,
+    1624
    ],
-   "commit": "d1a3c37235dd87e0bce6ffc75f5568218d6d83b4",
-   "sha256": "19k9mi6phdny1ihxf5apkxfv67cvyihl0za7al29dvim6172km4y"
+   "commit": "bf17d22fa9bd1711709d84bb75ad49f746bfc9b7",
+   "sha256": "1gwffd5c25vh1h7fjj79gpmqvlb3b664zh8pwp530hprk9sb89hr"
   }
  },
  {
   "ename": "edts",
-  "commit": "2932e874ab3adbb022fa4793ea18376c34c9405e",
-  "sha256": "1gas7y5f94y1b5z9dgl8wpv1q8sf5341hlynmvpskmg0g1y1yy4s",
+  "commit": "949da8f16687bad96f53714ccbde895587d439ff",
+  "sha256": "0nabh5xfpskxjm2fvhg5blvh8xlnalfvq0qs57lraqc42699f8pk",
   "fetcher": "github",
   "repo": "sebastiw/edts",
   "unstable": {
@@ -25971,17 +26067,17 @@
  },
  {
   "ename": "edwina",
-  "commit": "050188e81b045bdadf722db552a42864121d9b81",
-  "sha256": "1581cwgfnrlcmbmrnfj57w9hb9jx9sinz6zw6zy2yk7g1r9vgbzl",
-  "fetcher": "github",
+  "commit": "cb6cf7e2af2800ad0e295db6116a63009ba8eea0",
+  "sha256": "0aqbf4xw5v5c32f9wmhvzfxrcvxpj0fwkwxlvf0s7qj29dp01lh1",
+  "fetcher": "gitlab",
   "repo": "ajgrf/edwina",
   "unstable": {
    "version": [
-    20200113,
-    1714
+    20221206,
+    1610
    ],
-   "commit": "c5368716a504c93407fd8cb4ef925a8d8eb62698",
-   "sha256": "0rsi1v9rr76crbgb7f13g31rfq5bjk0hchqr356h97xlqr39168y"
+   "commit": "f95c31b1de95df7e83338a5d4daf3363df325862",
+   "sha256": "196lsw2kygxb5bli9f87mc5hghv45kcqlv6y686lq9ryvnb5ksbr"
   },
   "stable": {
    "version": [
@@ -26252,21 +26348,21 @@
   "repo": "non-Jedi/eglot-jl",
   "unstable": {
    "version": [
-    20211208,
-    359
+    20221128,
+    1655
    ],
    "deps": [
     "eglot",
     "julia-mode"
    ],
-   "commit": "2e35cf9768d97a0429a72deddbe30d6d7722d454",
-   "sha256": "15d4pym6dv08jp6iki00xpf1i4vc92yd2rcjv21k64h6fc862gps"
+   "commit": "07edf37eab5302c4ecca4edd1368855e9b5d0f73",
+   "sha256": "037aphw5cqzg6d5zaqjb6pi8dwa7glbn60nrm5pkn6c8xzfq9b9g"
   },
   "stable": {
    "version": [
     2,
     1,
-    2
+    3
    ],
    "deps": [
     "eglot",
@@ -26300,17 +26396,17 @@
  },
  {
   "ename": "eide",
-  "commit": "aaf337a7843c79b463b66b1e96a3a044c8cea4f6",
-  "sha256": "0ir02p1qrkxsh6b2v2aagkxzzzbd8hysxhr5zpbp11gv6sw4harj",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1fpi389bylw9f5v1b0qn71gnnjv4yvhwzz8j7dk5xix9yxiksnjl",
   "fetcher": "git",
   "url": "https://forge.tedomum.net/hjuvi/eide.git",
   "unstable": {
    "version": [
-    20221101,
-    2045
+    20221204,
+    2104
    ],
-   "commit": "e0a5deb627da9cf70f02229601a1ebe6d78cabc8",
-   "sha256": "03yj94kw9n32bsjb7mxsq7acb8x915cgw5c11112mb56qjsz6203"
+   "commit": "ccddbb7b893c9b2439c19832aeb2c4d7dd8f5d90",
+   "sha256": "1wgdjrzz53y8gchp9vayb177y42w1ih8abq2rk1l9injhj8y0q4j"
   },
   "stable": {
    "version": [
@@ -26393,17 +26489,16 @@
   "repo": "kostafey/ejc-sql",
   "unstable": {
    "version": [
-    20221101,
-    922
+    20221208,
+    2116
    ],
    "deps": [
     "clomacs",
     "dash",
-    "direx",
     "spinner"
    ],
-   "commit": "83f39df28f9812773bf89d7af1caf5e7950fb84e",
-   "sha256": "1yfb0lv1p5l8c3idr8ya1c26zbl781f61358k9y301mn8hf8j090"
+   "commit": "c236f79b48c0f4691500723841a9d356203a4b13",
+   "sha256": "083qiywyms1ji1rgjz281gaicrwjr5qni1dyh928zlppd5w95mgg"
   },
   "stable": {
    "version": [
@@ -26461,26 +26556,26 @@
  },
  {
   "ename": "el-fetch",
-  "commit": "97761f51eec22d45a64f6fcc9765b7ac924e56ef",
-  "sha256": "0mk9zyrx1bs9mii748vjvsj1h4frhqac7hda7jp6xyxlr6n4ys88",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0dkynd8wp687vddjdggsafqfxmpm51gwhr92v9n6w9zqgvhcn2k7",
   "fetcher": "gitlab",
   "repo": "xgqt/emacs-el-fetch",
   "unstable": {
    "version": [
-    20220622,
-    2008
+    20221204,
+    1846
    ],
-   "commit": "15f6af6035ad1f159ac931268ec3431ce4cdf2ec",
-   "sha256": "0d8w9m8rm6b2m86m6mq2sz5nfh9m3dizxcryn5qwwlv8hrlpir14"
+   "commit": "1969852ffd44c0f089c939e0f598d931a4d38928",
+   "sha256": "0am0j1gnlz8xzn4dhi5akw48nj89i9x657d54js8ydgdg10azls2"
   },
   "stable": {
    "version": [
     3,
-    1,
+    2,
     0
    ],
-   "commit": "7dea7aeffa68ede2cb34678ac2734502309ccbe5",
-   "sha256": "0fk48py9vx1mamwix2p3b20s3l7bfn9n4adqxrzli3810q3xd1mv"
+   "commit": "1969852ffd44c0f089c939e0f598d931a4d38928",
+   "sha256": "0am0j1gnlz8xzn4dhi5akw48nj89i9x657d54js8ydgdg10azls2"
   }
  },
  {
@@ -26500,8 +26595,8 @@
  },
  {
   "ename": "el-get",
-  "commit": "1c61197a2b616d6d3c6b652248cb166196846b44",
-  "sha256": "1438v2sw5n67q404c93y2py226v469nagqwp4w9l6yyy40h4myhz",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0vfimgla3bfxy3hc08a1ia711wz81d5cpgwipdj4i7gvqbpjxima",
   "fetcher": "github",
   "repo": "dimitri/el-get",
   "unstable": {
@@ -26948,26 +27043,25 @@
  },
  {
   "ename": "eldev",
-  "commit": "570bde6b4b89eb74eaf47dda64004cd575f9d953",
-  "sha256": "1rhaldvfjz6ai3574yigidnlnbjy5xmv35kwaf87dbcwv8bpydz6",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1grpz4nf77bhxbzfl7b14wj1kxj759y0qbs6kwqpjgyzadfgar88",
   "fetcher": "github",
   "repo": "doublep/eldev",
   "unstable": {
    "version": [
-    20221117,
-    2048
+    20221122,
+    2207
    ],
-   "commit": "2ddf8cbe9bb4f973ecfa6012870af23b030ad6f6",
-   "sha256": "1f649vm59kkwiwc3pwzvw6phnc9id8vm6jfyg05j716k2pa4q0n4"
+   "commit": "621273bb7cc986bd929f97bde89428f55372567a",
+   "sha256": "0m6k35n7frgbik2chl31658jpwbm425zk0c8bdbfa9d1dqrn6y4g"
   },
   "stable": {
    "version": [
     1,
-    2,
-    2
+    3
    ],
-   "commit": "659f4d9c97a44cf29ded5594b3f5de8da99ec973",
-   "sha256": "0d6wbfim0q81sm5m45fjc6n0v6nk32qrgas5nzrs0vslym4bfxna"
+   "commit": "97376503578124b840fbfd4242064e7566ddcb81",
+   "sha256": "112jv9rz6brglffwsablnhafhhnfnq89k9vh8xzbbi6i4xz2l1ak"
   }
  },
  {
@@ -26978,11 +27072,11 @@
   "repo": "casouri/eldoc-box",
   "unstable": {
    "version": [
-    20221117,
-    2216
+    20221205,
+    638
    ],
-   "commit": "3021dcd85764b6a918e1689bf649c16918c339da",
-   "sha256": "14blf7as7j6k7g8ry8a45c5zpgjca79axwr4b3yk3hcp9q9rvzfk"
+   "commit": "5c067f5c195198ffd16df2f455da95e46cc8ce02",
+   "sha256": "12vl8a5xqz1cbi9bg3i7h7rjb1kgwdbfin6pn7zvzajfmg0pi2qf"
   },
   "stable": {
    "version": [
@@ -27461,15 +27555,15 @@
   "repo": "SqrtMinusOne/elfeed-summary",
   "unstable": {
    "version": [
-    20221117,
-    841
+    20221210,
+    1349
    ],
    "deps": [
     "elfeed",
     "magit-section"
    ],
-   "commit": "125e0f059d9f186efa2a04e317b59245963d6f11",
-   "sha256": "1lrzrf759qqa329yi7hx81b12lli530ih10p2jghxbhqgzqndssz"
+   "commit": "ccbaf85d9ea442203027e784a42b21686f3a87d8",
+   "sha256": "124cadn3b0l5lyc0vv3wz581nhad0pa0fn82wcnjvihx5p7fg7j1"
   },
   "stable": {
    "version": [
@@ -28126,14 +28220,14 @@
   "repo": "lujun9972/elog",
   "unstable": {
    "version": [
-    20160724,
-    2255
+    20221207,
+    643
    ],
    "deps": [
     "eieio"
    ],
-   "commit": "a67237d9813c7591614d95e2ef31cc5e5ed3f31b",
-   "sha256": "0alg5nbmq56zsc032pvah92h5fw155fbfjc275k9vbh915hs6y0w"
+   "commit": "e171d0ff0a21011124204d77111e5992b50b7007",
+   "sha256": "0ikaf8cak6m9rm78hnfd4bh3hx6vrm1307dggxxsz3862kcwj5aw"
   }
  },
  {
@@ -28201,20 +28295,20 @@
   "repo": "dochang/elpa-clone",
   "unstable": {
    "version": [
-    20211205,
-    1237
+    20221201,
+    1227
    ],
-   "commit": "03d8e2af55dfb34ab9da1f9385079a995383b2ea",
-   "sha256": "19rlqr4w9hkxxwwyfz02vvs96dx92c1gxy5cn1m1v2a5sdfdz1yq"
+   "commit": "1d130c251690f24c23b77a4e4570157fca881d8f",
+   "sha256": "0swcpvlh08mrw27yv7a5wbsvlxv72yr5gbzzap9x2bjd839d3ndf"
   },
   "stable": {
    "version": [
     0,
-    2,
+    3,
     0
    ],
-   "commit": "03d8e2af55dfb34ab9da1f9385079a995383b2ea",
-   "sha256": "19rlqr4w9hkxxwwyfz02vvs96dx92c1gxy5cn1m1v2a5sdfdz1yq"
+   "commit": "1d130c251690f24c23b77a4e4570157fca881d8f",
+   "sha256": "0swcpvlh08mrw27yv7a5wbsvlxv72yr5gbzzap9x2bjd839d3ndf"
   }
  },
  {
@@ -28631,14 +28725,15 @@
   "repo": "emacscollective/elx",
   "unstable": {
    "version": [
-    20221013,
-    1037
+    20221208,
+    2336
    ],
    "deps": [
-    "compat"
+    "compat",
+    "llama"
    ],
-   "commit": "6f8894a7c7dde11679d38526f8d5717d009a1bd3",
-   "sha256": "1nk4f0161zzgg4v278x9p3hgyzggmzda1f0s9qs2r0vj5964yvvp"
+   "commit": "27846ebfec114552b6737dd4be37898e594c0f4c",
+   "sha256": "0fwx60l67jiq025dz5lmw4y3kk760y6jrxapi3m66avjna2ax2mj"
   },
   "stable": {
    "version": [
@@ -28712,11 +28807,11 @@
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20221024,
-    1455
+    20221127,
+    2146
    ],
-   "commit": "e318a6c8f65371e2ab667d811205a0d9a98dacbb",
-   "sha256": "1p8ianzpkr6yra7va4pb9c4l9j8dm1l769wzsap5cdqgg7k45inw"
+   "commit": "6b2e65bdf785364cf7c34c31fea5812e1e58c657",
+   "sha256": "0b8iiyrgqp8lhy5y62mbwh57a0jhif1vfs3n8vw7dyl6zg0k4km8"
   },
   "stable": {
    "version": [
@@ -28736,14 +28831,14 @@
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20221013,
-    1512
+    20221127,
+    2146
    ],
    "deps": [
     "emacsql"
    ],
-   "commit": "ec4f3d091b8e2c60ee305a63a6f45f0ea5996ed6",
-   "sha256": "0wl3zs33lk61dnk2km7qyp5vzl973iq1zlriqy7qf40pxykmzbbv"
+   "commit": "6b2e65bdf785364cf7c34c31fea5812e1e58c657",
+   "sha256": "0b8iiyrgqp8lhy5y62mbwh57a0jhif1vfs3n8vw7dyl6zg0k4km8"
   },
   "stable": {
    "version": [
@@ -28766,15 +28861,15 @@
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20221013,
-    1512
+    20221127,
+    2146
    ],
    "deps": [
     "emacsql",
     "pg"
    ],
-   "commit": "ec4f3d091b8e2c60ee305a63a6f45f0ea5996ed6",
-   "sha256": "0wl3zs33lk61dnk2km7qyp5vzl973iq1zlriqy7qf40pxykmzbbv"
+   "commit": "6b2e65bdf785364cf7c34c31fea5812e1e58c657",
+   "sha256": "0b8iiyrgqp8lhy5y62mbwh57a0jhif1vfs3n8vw7dyl6zg0k4km8"
   },
   "stable": {
    "version": [
@@ -28798,14 +28893,14 @@
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20221013,
-    1512
+    20221127,
+    2146
    ],
    "deps": [
     "emacsql"
    ],
-   "commit": "ec4f3d091b8e2c60ee305a63a6f45f0ea5996ed6",
-   "sha256": "0wl3zs33lk61dnk2km7qyp5vzl973iq1zlriqy7qf40pxykmzbbv"
+   "commit": "6b2e65bdf785364cf7c34c31fea5812e1e58c657",
+   "sha256": "0b8iiyrgqp8lhy5y62mbwh57a0jhif1vfs3n8vw7dyl6zg0k4km8"
   },
   "stable": {
    "version": [
@@ -28828,14 +28923,14 @@
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20221024,
-    1455
+    20221127,
+    2146
    ],
    "deps": [
     "emacsql"
    ],
-   "commit": "e318a6c8f65371e2ab667d811205a0d9a98dacbb",
-   "sha256": "1p8ianzpkr6yra7va4pb9c4l9j8dm1l769wzsap5cdqgg7k45inw"
+   "commit": "6b2e65bdf785364cf7c34c31fea5812e1e58c657",
+   "sha256": "0b8iiyrgqp8lhy5y62mbwh57a0jhif1vfs3n8vw7dyl6zg0k4km8"
   },
   "stable": {
    "version": [
@@ -28858,14 +28953,14 @@
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20221024,
-    1455
+    20221127,
+    2146
    ],
    "deps": [
     "emacsql"
    ],
-   "commit": "e318a6c8f65371e2ab667d811205a0d9a98dacbb",
-   "sha256": "1p8ianzpkr6yra7va4pb9c4l9j8dm1l769wzsap5cdqgg7k45inw"
+   "commit": "6b2e65bdf785364cf7c34c31fea5812e1e58c657",
+   "sha256": "0b8iiyrgqp8lhy5y62mbwh57a0jhif1vfs3n8vw7dyl6zg0k4km8"
   }
  },
  {
@@ -28876,15 +28971,15 @@
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20221024,
-    1455
+    20221127,
+    2146
    ],
    "deps": [
     "emacsql",
     "sqlite3"
    ],
-   "commit": "e318a6c8f65371e2ab667d811205a0d9a98dacbb",
-   "sha256": "1p8ianzpkr6yra7va4pb9c4l9j8dm1l769wzsap5cdqgg7k45inw"
+   "commit": "6b2e65bdf785364cf7c34c31fea5812e1e58c657",
+   "sha256": "0b8iiyrgqp8lhy5y62mbwh57a0jhif1vfs3n8vw7dyl6zg0k4km8"
   }
  },
  {
@@ -29015,17 +29110,17 @@
  },
  {
   "ename": "embark",
-  "commit": "a33cbf1d5cb58d2bb7dc535391bb1e1b0e718261",
-  "sha256": "1pwcgxgmf1pzq76gi4nhb3pq93v0bv48qnn0djdsxkk1snh3v5ni",
+  "commit": "9468051dcf3ef5b5eb7370168a84b3b9141233f0",
+  "sha256": "0ylnrfbyy66cx5vny21xxjpkd832pxinb5zh3qfqjm0nr121sw3b",
   "fetcher": "github",
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20221111,
-    143
+    20221208,
+    1524
    ],
-   "commit": "2aba953bf11f01b8ac9b2f44d151335eaf09802f",
-   "sha256": "0fd3x4f5dbm4bhqq3g2z03w6fb2zrrlvw6zxl39ldmq5gmparfbn"
+   "commit": "f12955c7ac8bebe762cee30f89c64be20b672ce2",
+   "sha256": "1iszl93wx225bdbdds0hn85nahi204is214bvfzpr7s7whxscbs2"
   },
   "stable": {
    "version": [
@@ -29044,15 +29139,15 @@
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20221023,
-    1636
+    20221202,
+    1342
    ],
    "deps": [
     "consult",
     "embark"
    ],
-   "commit": "f2a83a6db4fbbf171692ca751ff7175daec62cff",
-   "sha256": "0gi2bin3kx2hf6v5lj6ijnwna0s9h6xpq1pmyjn5rdg331r408di"
+   "commit": "5fd7b2c1ed78a60bf55819e0917fe1deccf23fb0",
+   "sha256": "15qkqgx8ma17ipjmnm9ksv3hk25cpd12dhgyx4pxkjmk0hshkrjn"
   },
   "stable": {
    "version": [
@@ -29220,16 +29315,16 @@
   "url": "https://git.savannah.gnu.org/git/emms.git",
   "unstable": {
    "version": [
-    20221006,
-    1511
+    20221209,
+    31
    ],
    "deps": [
     "cl-lib",
     "nadvice",
     "seq"
    ],
-   "commit": "d9f67eeb1ce68c228fcbe02596318c6452b6292a",
-   "sha256": "0mafdjgyn7f6yzzl8pxasmanrz57xr385n00xyzg0p9dl7xrb2rd"
+   "commit": "6910be1656283d0d8325c97bb9f00e7b37930737",
+   "sha256": "16f5jfkp4zs497zxxsk0pfyya7l86za3gn93xv9l4a21vipavvvi"
   },
   "stable": {
    "version": [
@@ -29330,8 +29425,8 @@
  },
  {
   "ename": "emms-player-mpv-jp-radios",
-  "commit": "09ba6da5057061f055d4a3212d167f9666618d4f",
-  "sha256": "0gdap5cv08pz370fl92v9lyvgkbbyjhp9wsc4kyjm4f4pwx9fybv",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1i11jbzpr9r8sz1dn2lrdr4rkfwqncwg95h5xqj3bmgbcaqz3hpn",
   "fetcher": "github",
   "repo": "momomo5717/emms-player-mpv-jp-radios",
   "unstable": {
@@ -29531,8 +29626,8 @@
  },
  {
   "ename": "emoji-recall",
-  "commit": "8f03b34d3e8e5edf9888c71b6e4bd2e1a5aec016",
-  "sha256": "06cahk2h6q3vlw2p4jmjrpzycxpm884p31yhbp77lagkqhs2fzbk",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1ahkzyqnyyci634sq1al7b8a9v7lihlkymyy4imsr14ab43wjr8k",
   "fetcher": "github",
   "repo": "lujun9972/emoji-recall.el",
   "unstable": {
@@ -29723,14 +29818,14 @@
   "repo": "hrs/engine-mode",
   "unstable": {
    "version": [
-    20220519,
-    1916
+    20221120,
+    2327
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "d99f9b4ab266b2b777f3f323f766687970456fa9",
-   "sha256": "1rmfdjg35an5s1grhja7vms10ngk3b980s4zhiszkayvyy61kpx0"
+   "commit": "b6fafabc688084c142fbc7df19a7be15f55f32f3",
+   "sha256": "0wzpq97za7sq9ncbvxd5js802vzryw9haa9n824lc42mzgmfi2bb"
   },
   "stable": {
    "version": [
@@ -29747,8 +29842,8 @@
  },
  {
   "ename": "enh-ruby-mode",
-  "commit": "cd1ac1ce69b77b11f34c4175611a852e7ec0806c",
-  "sha256": "0r486yajjf7vsaz92ypxpfmz2nsvw9giffpxb9szj7fcry3nfdns",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "07l7i1q08pixd215vq2qgwbsndvvvf13igw3mp7nkq77bnygsifk",
   "fetcher": "github",
   "repo": "zenspider/enhanced-ruby-mode",
   "unstable": {
@@ -29857,15 +29952,15 @@
   "repo": "purcell/envrc",
   "unstable": {
    "version": [
-    20221118,
-    1647
+    20221208,
+    932
    ],
    "deps": [
     "inheritenv",
     "seq"
    ],
-   "commit": "c54bf9e6972c563d345e20571ffd44d7bfb56974",
-   "sha256": "0nfk85qai1nfr7ls2vhrwnvqfrvf69gsfj4py2rk503wgxabchbx"
+   "commit": "417285c4e259abab8ae43e2d72b0e1110563efbc",
+   "sha256": "1dh9iaqdvp1v07pmsfbziqck79s8d8libs5ncnjqrcb3vyy3s9ra"
   },
   "stable": {
    "version": [
@@ -30002,15 +30097,16 @@
   "repo": "emacscollective/epkg",
   "unstable": {
    "version": [
-    20221118,
-    2249
+    20221213,
+    235
    ],
    "deps": [
     "closql",
-    "compat"
+    "compat",
+    "llama"
    ],
-   "commit": "40bb1f5e0c4fe155d34dc6f7b002fd2560c51013",
-   "sha256": "1lrpg2xwk8rs8zk125fs78w5nfs210r1qq1gbmi0zvyy2xz4jfrv"
+   "commit": "cfdc4fc3c63b663fd4c1643bd3b174cb4d79287c",
+   "sha256": "1kpxxvg3wqmwr97k8ajmvps65v31b9rfgxf8wyn1zbg1rzpwwk91"
   },
   "stable": {
    "version": [
@@ -30137,8 +30233,8 @@
  },
  {
   "ename": "eproject",
-  "commit": "d7e82668617a9b599f8994c720f3f123ba1e008a",
-  "sha256": "0kpg4r57khbyinc73v9kj32b9m3b4nb5014r5fkl5mzzpzmd85b4",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1fjiw0lhxgzgd4xag48ispwc5vxyj2nii8qyd6apwhzm3q8922py",
   "fetcher": "github",
   "repo": "jrockway/eproject",
   "unstable": {
@@ -30597,8 +30693,8 @@
  },
  {
   "ename": "ergoemacs-mode",
-  "commit": "02920517987c7fc698de9952cbb09dfd41517c40",
-  "sha256": "0h99m0n3q41lw5fm33pc1405lrxyc8rzghnc6c7j4a6gr1d82s62",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0lsbf3bk4v99zdns9kdvsn6d4rkrcfcd6sw2cvdl02gfxa1id296",
   "fetcher": "github",
   "repo": "ergoemacs/ergoemacs-mode",
   "unstable": {
@@ -30665,10 +30761,10 @@
     6,
     2,
     2,
-    20221106
+    20221128
    ],
-   "commit": "b00db9d927d8951c44ef2e80fd4941180e9f40e7",
-   "sha256": "17f1w71r4pbmssg40xx3nx2chk28f0nc8adhr4vnq3ijkw69v1c7"
+   "commit": "b9be3265956d9a6939fa96ab63194927712ecda0",
+   "sha256": "1md1viyankqq0qvmlxx4g5ym4bgwg4qlcw5zjxmpbvl4rjvvblfz"
   }
  },
  {
@@ -31637,11 +31733,11 @@
   "repo": "emacs-ess/ESS",
   "unstable": {
    "version": [
-    20221108,
-    1714
+    20221204,
+    1348
    ],
-   "commit": "7ec23bf341c23445c98f5e1faf6a1369b92f2e9f",
-   "sha256": "0g0gp2f5a1p4vh60yispyq4ilq744j5qa3bds362f9cwcf32q7cw"
+   "commit": "b6aefb9ca231c3cbb1a6532b8afa4022c2678f81",
+   "sha256": "0xjj842cxqg6lka9h4a0qamdjc0iifnhcddpdafarbssh2qaxiys"
   },
   "stable": {
    "version": [
@@ -32010,8 +32106,8 @@
  },
  {
   "ename": "eterm-fn",
-  "commit": "a1955059915511fd16c2d671c262dde47adf724a",
-  "sha256": "1v4kpix16a07i95lcryj65ln0l31vs9k7jfnmdyrpsf7q2mw7z0j",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "18rn0mhq9fmpj2cdr6i499n9p8r51pj6h5k0wa8kz52fjgf07l73",
   "fetcher": "github",
   "repo": "oitofelix/eterm-fn",
   "unstable": {
@@ -32270,15 +32366,15 @@
   "repo": "emacs-evil/evil",
   "unstable": {
    "version": [
-    20221115,
-    1255
+    20221122,
+    1450
    ],
    "deps": [
     "cl-lib",
     "goto-chg"
    ],
-   "commit": "5ce46a1fc175a8f13507ce2b6ec4c3618923f093",
-   "sha256": "19mkwjnsq04mldc70mimkl7bc9mqigc619rpzc9dl7z65z7fgk8c"
+   "commit": "2e8576188b1d0768fbf92c6bea2fb3fbed9f019f",
+   "sha256": "0zyqf6v5zk0mfclp5igsqxndsh93bf80xmxjw4gl0fj3fvpilx3w"
   },
   "stable": {
    "version": [
@@ -32394,14 +32490,14 @@
  },
  {
   "ename": "evil-cleverparens",
-  "commit": "e3b3637d6527b16ea0d606fd87b01004be446b09",
-  "sha256": "10zkyaxy52ixh26hzm9v1y0gakcn5sdwz4ny8v1vcmjqjphnk799",
+  "commit": "e00f4c64711143d30e754f48b1f38937aec9a5ef",
+  "sha256": "0wwav0094drn3wx2rdpafvjqb2458ni5nzw9c4aigsrih9qghhzq",
   "fetcher": "github",
-  "repo": "luxbock/evil-cleverparens",
+  "repo": "emacs-evil/evil-cleverparens",
   "unstable": {
    "version": [
-    20170718,
-    413
+    20221205,
+    1355
    ],
    "deps": [
     "dash",
@@ -32409,8 +32505,8 @@
     "paredit",
     "smartparens"
    ],
-   "commit": "9bce7cc5e2ab80adeafb0f1a579eb27bdb7a8d2f",
-   "sha256": "1wplh9lk0cplkpik088lk5am5b8ks0rs8bp3b6wn0bn1r0l3jcxg"
+   "commit": "22aa03d0f50aa70ae08fbe8765a88f5020afa635",
+   "sha256": "1lgdygkn50fn4gfyzvfvs1vcrib4icsqh733jsq23w1qypz0fg5k"
   }
  },
  {
@@ -32471,15 +32567,15 @@
   "repo": "emacs-evil/evil-collection",
   "unstable": {
    "version": [
-    20221031,
-    1942
+    20221206,
+    1743
    ],
    "deps": [
     "annalist",
     "evil"
    ],
-   "commit": "c3611aefc36d2236de1f085720c4c017ac0eb4cf",
-   "sha256": "0hbrvvb4h34w5fh4hplg3z3if13jqzll0lbsfg8ic1l61nicky4q"
+   "commit": "37ac0701d8de7677d4a54a4bcc69389044263701",
+   "sha256": "0cw1rq3siw0qdag2m9sv1lz78x66gqk4xm2fd9wy09i3r1nwgkpq"
   },
   "stable": {
    "version": [
@@ -33148,20 +33244,20 @@
   "repo": "redguardtoo/evil-nerd-commenter",
   "unstable": {
    "version": [
-    20221015,
-    245
+    20221207,
+    1245
    ],
-   "commit": "9609fb170da00aeca1716b022d93e1cb68464a34",
-   "sha256": "0xrbmz9mx4aclqgjyjaq7vj9xf4291rw4nxaz2nvqblv8yylqbr0"
+   "commit": "8c0f23d46a3927b9f83c1c2c4590be53d0b740db",
+   "sha256": "1v2iwci0yc1sld1sidrwdnqriyhs78ba3gp4d9az0af48grl7x1w"
   },
   "stable": {
    "version": [
     3,
-    5,
-    8
+    6,
+    0
    ],
-   "commit": "9609fb170da00aeca1716b022d93e1cb68464a34",
-   "sha256": "0xrbmz9mx4aclqgjyjaq7vj9xf4291rw4nxaz2nvqblv8yylqbr0"
+   "commit": "8c0f23d46a3927b9f83c1c2c4590be53d0b740db",
+   "sha256": "1v2iwci0yc1sld1sidrwdnqriyhs78ba3gp4d9az0af48grl7x1w"
   }
  },
  {
@@ -33491,14 +33587,14 @@
   "repo": "porras/evil-ruby-text-objects",
   "unstable": {
    "version": [
-    20200323,
-    1552
+    20221130,
+    1832
    ],
    "deps": [
     "evil"
    ],
-   "commit": "8f8085b3088b2d17e4f2ed1a61a97dbb27a19c3d",
-   "sha256": "1y8gji67drk45h05ijjcqsjr9hbwj8fnfbhrgdmvmfv80b6f8khj"
+   "commit": "41c8b3eddb610206626a8a03e69857f903209e86",
+   "sha256": "1gakixp64ds35vfykp0niy9gdxymr1rlx2hphlbic1952dinvx9c"
   },
   "stable": {
    "version": [
@@ -33794,15 +33890,15 @@
   "repo": "iyefrat/evil-tex",
   "unstable": {
    "version": [
-    20221021,
-    1344
+    20221127,
+    2033
    ],
    "deps": [
     "auctex",
     "evil"
    ],
-   "commit": "97616a81fb88ad558051b57d899fdaba56d8d7fa",
-   "sha256": "1v80bx3gq7ld03gzafbnsj2nkzc6zd7v7lsmdcp9qdpnnz88i3ky"
+   "commit": "3e0a26b91a1a56b0f35cbd450d01431057551750",
+   "sha256": "0bkr7hgwf0zi359l77r79dns2zx8xnb8l9h79hk20bn00d0dlg7v"
   },
   "stable": {
    "version": [
@@ -33973,15 +34069,15 @@
   "repo": "meain/evil-textobj-tree-sitter",
   "unstable": {
    "version": [
-    20221024,
-    351
+    20221206,
+    751
    ],
    "deps": [
     "evil",
     "tree-sitter"
    ],
-   "commit": "087c3c3ce249515446d01f4a98d9fadc2bc41666",
-   "sha256": "0jds213935jf84fq6ks0fcd6ilc14xzfs1rdmhr4kajalkl8127w"
+   "commit": "13d913ae952aa139cd82fe2a0b6fd3647dfbd812",
+   "sha256": "01nrqiv7xapxvbwqi3fk63dvl9z9hpm1x8qhh2f9jz3p5bzw3qig"
   }
  },
  {
@@ -34721,11 +34817,11 @@
   "url": "https://repo.or.cz/external-dict.el.git",
   "unstable": {
    "version": [
-    20221113,
-    1021
+    20221210,
+    407
    ],
-   "commit": "c790489635a497cdb8f4277a982677c95479ffb0",
-   "sha256": "08sh4j4hd09r9ahrr19g1lky14s7sqqpyjhjwn3lv0mbs971zhgn"
+   "commit": "a9ceb6c2e12df460ce1686d47cafd88f212d0291",
+   "sha256": "1sdnzdph6gck2ghmafad10xc99avj7i01ad2r9r6iixhpa5qbpb9"
   }
  },
  {
@@ -35020,25 +35116,18 @@
   }
  },
  {
-  "ename": "eziam-theme",
-  "commit": "4e0411583bd4fdbe425eb07de98851136fa1eeb0",
-  "sha256": "0iz3r4r54ai8y4qhnix291ra7qfmk8dbr06f52pgmz3gzin1cqpb",
+  "ename": "eziam-themes",
+  "commit": "d63e2c2812b3b0932d16bb945da13d4498cc59fe",
+  "sha256": "1f0wakas4fqf9bmx9w17i0a3k5w698jrx13faydd12kdz7kwbwdr",
   "fetcher": "github",
   "repo": "thblt/eziam-theme-emacs",
   "unstable": {
    "version": [
-    20221003,
-    1256
-   ],
-   "commit": "5bec687a692331f7d8e1fe012817d66c40234bad",
-   "sha256": "1br74wkzvq51wqhimsf0c7pzvfpcb80hb47dqjahh938y7x0fkdc"
-  },
-  "stable": {
-   "version": [
-    5
+    20221121,
+    1609
    ],
-   "commit": "5bec687a692331f7d8e1fe012817d66c40234bad",
-   "sha256": "1br74wkzvq51wqhimsf0c7pzvfpcb80hb47dqjahh938y7x0fkdc"
+   "commit": "7fba717293072d0afdbd1c45351ddf47b26b3064",
+   "sha256": "14v23aqyl971yaw00xmqymlmw6abkx1biflqy1q0908q6fzg170n"
   }
  },
  {
@@ -35286,11 +35375,11 @@
   "repo": "ideasman42/emacs-fancy-compilation",
   "unstable": {
    "version": [
-    20220725,
-    2313
+    20221212,
+    2307
    ],
-   "commit": "6d98cf908b0bbd6286a55e6bf11905010468a006",
-   "sha256": "0b4c8wr8r1ch0g8s7whpxxfj3gsysaay4n1xznas36157v9d4135"
+   "commit": "d205260849edabd037cb5a788ea806cdf7d9cfc4",
+   "sha256": "0i3flcnr6n6jpa108l1qwh570rkdw7xgap6m7i6716j1vwddnqsg"
   }
  },
  {
@@ -36172,11 +36261,11 @@
   "repo": "thisirs/find-temp-file",
   "unstable": {
    "version": [
-    20200117,
-    2254
+    20221119,
+    1350
    ],
-   "commit": "2bfcdba0d6a8a0e6faa080cb04ff0f7ed06491ba",
-   "sha256": "1fr48mkrwxmpjk5lrznrr6nhnj8h6d3v984261nm44c0rzziq7vj"
+   "commit": "601e39b052c66df4cd928cf7e308dd6a54769a99",
+   "sha256": "0mlzrwiv9m8404lx576gkig8icmp7v2fk36x7z1zw2r4vi6r0qc1"
   }
  },
  {
@@ -36660,11 +36749,11 @@
   "repo": "seblemaguer/flatfluc-theme",
   "unstable": {
    "version": [
-    20220522,
-    1657
+    20221204,
+    939
    ],
-   "commit": "1679983d22a3b213262e09b3b25db75818a9d37a",
-   "sha256": "1ikkr45bdkajg1s3slq00wwrk06iyly2rnrigzm5vnbw6b5ildn4"
+   "commit": "553167d27725d078f5c66ed7a31ca8ec9376dfd0",
+   "sha256": "1d7ffaa90r9n89xx79f0mkmg40p96f415n1lg603vfy6dls1dfmb"
   }
  },
  {
@@ -36799,8 +36888,8 @@
  },
  {
   "ename": "flim",
-  "commit": "94faf56ff9bf94f51ef5253e4c4244faec5eecfd",
-  "sha256": "1gkaq549svflx8qyqrk0ccb52b7wp17wmd5jgzkw1109bpc4k6jc",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0s1xjvizn3jwn9h5iq83vdmw6lgmpfk7dhvlj2ayb59q7bmf4xla",
   "fetcher": "github",
   "repo": "wanderlust/flim",
   "unstable": {
@@ -37025,14 +37114,14 @@
   "repo": "lewang/flx",
   "unstable": {
    "version": [
-    20211101,
-    146
+    20221213,
+    542
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "e3b3f0533e44c5250ce73d728b59a7e96c692b5d",
-   "sha256": "0sgs83gn6ms90yk68ygvcib8k5k94ql6s23qzllas07qzmx0cn48"
+   "commit": "7b44a5abb254bbfbeca7a29336f7f4ebd8aabbf2",
+   "sha256": "18vzjsscm9hsxxnacqfaskwayxhlg258rj8m7m8kim12nndgkzcy"
   },
   "stable": {
    "version": [
@@ -37055,15 +37144,15 @@
   "repo": "lewang/flx",
   "unstable": {
    "version": [
-    20180117,
-    1519
+    20221213,
+    542
    ],
    "deps": [
     "cl-lib",
     "flx"
    ],
-   "commit": "9c5cb5de0202b4eaac9359c84ca7ce9cbd7ee835",
-   "sha256": "0i7pj4l0ilihvkgal8d71idy5jr9zwanzxch350pg4myr6j1hnad"
+   "commit": "7b44a5abb254bbfbeca7a29336f7f4ebd8aabbf2",
+   "sha256": "18vzjsscm9hsxxnacqfaskwayxhlg258rj8m7m8kim12nndgkzcy"
   },
   "stable": {
    "version": [
@@ -37106,8 +37195,8 @@
   "repo": "flycheck/flycheck",
   "unstable": {
    "version": [
-    20221112,
-    1552
+    20221213,
+    107
    ],
    "deps": [
     "dash",
@@ -37115,8 +37204,8 @@
     "pkg-info",
     "seq"
    ],
-   "commit": "ab93e2db1dd8333e86f8aeeafbf1e2a0e5f0be38",
-   "sha256": "10q5jlkbg0hvm96n2xr8k16ykwdvchb04h79bzhhm4x3zd99q4p7"
+   "commit": "15f0759602f9a31aff134c44d001ab058fbe747c",
+   "sha256": "1qnix20f24ng7h2gh4mb7d7vz0pgaw5bqcdki7wgkd4nrh0f2cbk"
   },
   "stable": {
    "version": [
@@ -37465,8 +37554,8 @@
  },
  {
   "ename": "flycheck-clojure",
-  "commit": "c9c642a234f93ed4cf5edcf27a552a8916984946",
-  "sha256": "1b20gcs6fvq9pm4nl2qwsf34sg6wxngdql921q2pyh5n1xsxhm28",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0xfhgnn6ixypvaqysr2zc3lcqz5j6xsm2s5kb4id2xnl7s1pp0b3",
   "fetcher": "github",
   "repo": "clojure-emacs/squiggly-clojure",
   "unstable": {
@@ -38074,25 +38163,25 @@
   "url": "https://git.umaneti.net/flycheck-grammalecte/",
   "unstable": {
    "version": [
-    20220822,
-    2307
+    20221212,
+    1508
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "314de13247710410f11d060a214ac4f400c02a71",
-   "sha256": "0xxg98mny4f5x9j9s05an668v0b4d6r6f87nmsfni8wjf3f404zy"
+   "commit": "a6d31030197c7ee92de97314ac3ab37c75aab363",
+   "sha256": "1lldhcm7w28fkz75sc6xv9chkd961dpb9xkdhqghlp6v7jxbzjih"
   },
   "stable": {
    "version": [
     2,
-    1
+    2
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "314de13247710410f11d060a214ac4f400c02a71",
-   "sha256": "0xxg98mny4f5x9j9s05an668v0b4d6r6f87nmsfni8wjf3f404zy"
+   "commit": "a6d31030197c7ee92de97314ac3ab37c75aab363",
+   "sha256": "1lldhcm7w28fkz75sc6xv9chkd961dpb9xkdhqghlp6v7jxbzjih"
   }
  },
  {
@@ -38161,8 +38250,8 @@
  },
  {
   "ename": "flycheck-haskell",
-  "commit": "6ca601613788ae830655e148a222625035195f55",
-  "sha256": "12lgirz3j6n5ns2ikq4n41z0d33qp1lb5lfz1q11qvpbpn9d0jn7",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1pnggwx7b9rqg3rap8lck3cdqwn7lymrdyyfgmbsrlbw5fnldip8",
   "fetcher": "github",
   "repo": "flycheck/flycheck-haskell",
   "unstable": {
@@ -38531,26 +38620,26 @@
   "repo": "emacs-languagetool/flycheck-languagetool",
   "unstable": {
    "version": [
-    20220731,
-    2301
+    20221119,
+    1624
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "53b3e46d47a0e70fd2e5c49fea9134ee9aa41793",
-   "sha256": "1di51jp20ymqkp777rsvwkqzr9vpnpi90b8bd4db5v2ji46xrkjf"
+   "commit": "02299ff26adc7cbd9101ccface4437f67696f49e",
+   "sha256": "0rbs5v7qmw34i6j8i2ssaifirn5a8p7ncnqmwckzmssz3im64bhn"
   },
   "stable": {
    "version": [
     0,
-    3,
+    4,
     0
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "b6d0b1515418e5821241ac04143a12997c3bb240",
-   "sha256": "1klwi2ssjnjc5cirq201wl643w8cb32r42nmjhvxv4dgad14i659"
+   "commit": "8f488c0d765c3d42e84612561530c5ba925e8c9b",
+   "sha256": "0zynqp7r1k3ycgrk93mkwg3ycl14gny1sspgaxb1z3gsc54ya7sv"
   }
  },
  {
@@ -40366,14 +40455,14 @@
   "repo": "emacs-languagetool/flymake-languagetool",
   "unstable": {
    "version": [
-    20221116,
-    1917
+    20221129,
+    2359
    ],
    "deps": [
     "s"
    ],
-   "commit": "b4b4d9f041dbc887f3adfb61600e9df4e51f9917",
-   "sha256": "0vyqh5h5rc12hk8w801wqi1nrcq5m6r5swak9vca7fh0rihjimz6"
+   "commit": "4a3ab89a0f85caa88f058db20eab24a85b359c76",
+   "sha256": "0c70vdvwclxvg4db55l804lp3sdvbjki4sf56lgdr2rvkvrv3d38"
   },
   "stable": {
    "version": [
@@ -40477,8 +40566,8 @@
  },
  {
   "ename": "flymake-perlcritic",
-  "commit": "3416586d4d782cdd61a56159c5f80a0ca9b3ddf4",
-  "sha256": "1i0bc81cby2nsala2mhghzv7clhbf1gpp54vdxiq2wdanqy25vmk",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1h19mnx91g0jy6mpkzqx9szix8vibqvxy3s7q7sp9i5xpyjk21l4",
   "fetcher": "github",
   "repo": "flymake/emacs-flymake-perlcritic",
   "unstable": {
@@ -41570,11 +41659,11 @@
   "repo": "usaoc/elisp-for",
   "unstable": {
    "version": [
-    20221017,
-    634
+    20221211,
+    929
    ],
-   "commit": "7b5d13eae258c5299a6525cb32a3bb69fb7f652c",
-   "sha256": "1ax6wpawa6zlizbdcvgklyq7nz6jiwdmlz7ln9aq81m4qzap44ql"
+   "commit": "dadbb79c10fafaf988a523b89ee34f92de36c839",
+   "sha256": "0h7lgjzbxdhjf4c6sb949y8iwncv467215i1jrszv992pmbiapmj"
   },
   "stable": {
    "version": [
@@ -41602,8 +41691,8 @@
  },
  {
   "ename": "foreign-regexp",
-  "commit": "d05514013948a520cf0dcaf1dc2ef2300dd55e98",
-  "sha256": "189cq8n759f28nx10fn3w4qbq7q49bb788kp9l70pj38jgnjn7n7",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "15mjvw177n8f6xxs7cg4xb7xwaagmh36isr849296mnk8mbl084i",
   "fetcher": "github",
   "repo": "k-talo/foreign-regexp.el",
   "unstable": {
@@ -41674,8 +41763,8 @@
   "repo": "magit/forge",
   "unstable": {
    "version": [
-    20221025,
-    1208
+    20221208,
+    2159
    ],
    "deps": [
     "closql",
@@ -41689,8 +41778,8 @@
     "transient",
     "yaml"
    ],
-   "commit": "45b06b80137e981bca268b800469dada0ef7acb0",
-   "sha256": "0pv5bd3x074sl23x2ryfs8rbbvrmvc7pmaiqf6dxmns9rzy14jfy"
+   "commit": "3ab86bb44073e48ff7e6e432b6b4d2af12e45295",
+   "sha256": "0zkypjv21b94ijbq1gjdsy7bpczvb7fjvvs37hylg7zzjidrxk1r"
   },
   "stable": {
    "version": [
@@ -41745,15 +41834,15 @@
   "repo": "lassik/emacs-format-all-the-code",
   "unstable": {
    "version": [
-    20221008,
-    1655
+    20221210,
+    1608
    ],
    "deps": [
     "inheritenv",
     "language-id"
    ],
-   "commit": "c237c4cdf70a93c2d975b418314af33a210a5740",
-   "sha256": "17y2paxygi4akwndjmnzj7ngg814nq0ylxsrihkni0grxv5b76ww"
+   "commit": "c156ffe5f3c979ab89fd941658e840801078d091",
+   "sha256": "0h6sv36psl9rp1xvg5xzz4w2c7xlrz5iykivf7cfnq5g48aqsihs"
   },
   "stable": {
    "version": [
@@ -41839,8 +41928,8 @@
  },
  {
   "ename": "fortpy",
-  "commit": "73b277e19f5f9f6605f3e9b7afac95152dac0599",
-  "sha256": "1nn5vx1rspfsijwhilnjhiy0mjw154ds3lwxvkpwxpchygirlyxj",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1napc40chs3m2lhv4ig45i3v94jmw20nycfap41zkscihv9mvf21",
   "fetcher": "github",
   "repo": "rosenbrockc/fortpy-el",
   "unstable": {
@@ -41890,26 +41979,26 @@
   "repo": "rnkn/fountain-mode",
   "unstable": {
    "version": [
-    20211223,
-    405
+    20221212,
+    849
    ],
    "deps": [
     "seq"
    ],
-   "commit": "594d0b97fede90a01ed341bb3fc42ac51f31e1c4",
-   "sha256": "14m6vbiwapd33nmffvimr3y98mw2x1v6a4540csq4v83qjpfb1nx"
+   "commit": "ac45b86acd72d0bf8a053f9199bd85b382775343",
+   "sha256": "1d73i7cld2a3shcgy5mb9m1yhyb3xd3n9asams8abnswhdf8b2ia"
   },
   "stable": {
    "version": [
     3,
     6,
-    0
+    1
    ],
    "deps": [
     "seq"
    ],
-   "commit": "205d7caeb65766e7787d827a80cca893747a09cc",
-   "sha256": "14cb4r23pn98sxzh0qwjwpvm7k7q9hhpks8avydccwssm69x1s1w"
+   "commit": "fcb11a815f1536a96b5153f73792a53b02548a31",
+   "sha256": "1b1yjgink8psyggzkvqzwfnnimmawsv83yl34ccg9921z8bx27mb"
   }
  },
  {
@@ -42336,11 +42425,11 @@
   "repo": "pdo/frimacs",
   "unstable": {
    "version": [
-    20221113,
-    1231
+    20221127,
+    910
    ],
-   "commit": "ae3870ebced2fb92f7fac1aa0051f7e46b30d55b",
-   "sha256": "0r18cgi4hycif9r53vn1cakajkbrqpaziz240bq5yw2wnyvmkgfx"
+   "commit": "2aa343d743e70fa90ae06927fa2c7dabeca04fa2",
+   "sha256": "1rvhxyzljpdv4h1mwi767jyz4ql61806vq6q9681ixvm9jzxs8p4"
   }
  },
  {
@@ -42719,8 +42808,8 @@
  },
  {
   "ename": "fuz",
-  "commit": "2d3139563902bb1cb8aa48a517747f12a1ca1746",
-  "sha256": "0xmi3r7mhxc38rjmx2p0lhsn0gch21hhbr2s0gxy1h29mhgvy3sb",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "18jjk2aqvs7sjc9alxzbl3cr01swfag07mmnzmvd6ghi2y8v6px9",
   "fetcher": "github",
   "repo": "rustify-emacs/fuz.el",
   "unstable": {
@@ -42841,8 +42930,8 @@
  },
  {
   "ename": "fxrd-mode",
-  "commit": "796eb6b2126ec616c0de6af6abb7598900557c12",
-  "sha256": "17zimg64lqc1yh9gnp5izshkvviz996aym7q6n9p61a4kqq37z4r",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1cyniw1bzqvllcacisbg9ksmx1va348kk2lkcj0wsxn9q40kfr4j",
   "fetcher": "github",
   "repo": "msherry/fxrd-mode",
   "unstable": {
@@ -43040,11 +43129,11 @@
   "repo": "wavexx/gcode-mode.el",
   "unstable": {
    "version": [
-    20210522,
-    1025
+    20221205,
+    116
    ],
-   "commit": "1f83845af4102efc5e5856b55bd5ad165b2f0cdd",
-   "sha256": "0lrsnl08npknif66chs3spy6pnblx3mbxxw1dii8a7zcj2s0ripv"
+   "commit": "3b17b5ba85e5a05dac79b15b5231ad41f0a0fce5",
+   "sha256": "1i515clygcknp3f1rcf5kl63cx29vmqqkmfg4gk78s1pdika06qi"
   }
  },
  {
@@ -43156,25 +43245,26 @@
   "repo": "emacs-geiser/geiser",
   "unstable": {
    "version": [
-    20221115,
-    2228
+    20221205,
+    1417
    ],
    "deps": [
     "project"
    ],
-   "commit": "15dfe0fceea4d3508cd22a05fee18b617f84df2f",
-   "sha256": "10f048rkcw0rnn03dq9v5bgg61zclznnsl6hl9sqjanb16vhs5lp"
+   "commit": "a60efa80cdb8c72dacb1e16729a801206a4e80bf",
+   "sha256": "0hm4f13kxh6lj1dszac5xymnvpahlj7994d86g301w6zbj3bmrj9"
   },
   "stable": {
    "version": [
     0,
-    28
+    28,
+    1
    ],
    "deps": [
     "project"
    ],
-   "commit": "04dbdacfeca0190856abad859360da4bb873f9dd",
-   "sha256": "0dd20cq3nz4jjysaqx2aiqqaxvkfkbj2x4zm2mz3pd4rmydckj2y"
+   "commit": "a29ad0533090e804f84b72c064a595b35c077977",
+   "sha256": "111as99278vbv6pwj8rpl308g327f8iznnrz71mngl6d5mr0xpa1"
   }
  },
  {
@@ -43328,28 +43418,28 @@
   "repo": "emacs-geiser/guile",
   "unstable": {
    "version": [
-    20221115,
-    2230
+    20221205,
+    1425
    ],
    "deps": [
     "geiser",
     "transient"
    ],
-   "commit": "961c9630f90733f517a9124750e72da55b569f10",
-   "sha256": "1hhn4nrhwnkrks1kij27dza0zlj0z6jpw9k9nqqswb3h9qll3nvz"
+   "commit": "24ce15de235c105daf5ecfb818200dae1c9815ee",
+   "sha256": "178anfklxk7wnbwnbjnc1nhg54b2s07z66g6gybd4imacn09f1az"
   },
   "stable": {
    "version": [
     0,
     28,
-    0
+    1
    ],
    "deps": [
     "geiser",
     "transient"
    ],
-   "commit": "f5e82dc0f5a076335f201885a7edbefaa1ad435f",
-   "sha256": "13qxg1npm0pmnml5q268k5xk1clyqldp8v200ihrqwqlc3ga7f36"
+   "commit": "f57bfd5039ce158de95d2ef2933e64fb16def4f6",
+   "sha256": "0gp8xbfm7y2gabjyys8jylfy1pkkglqas32xxrbqxfh1hv0cfh2f"
   }
  },
  {
@@ -43476,11 +43566,11 @@
   "url": "https://git.carcosa.net/jmcbray/gemini.el.git",
   "unstable": {
    "version": [
-    20210909,
-    1442
+    20221127,
+    1619
    ],
-   "commit": "60bd07b3a1e532c950c132673777ceb635c9960d",
-   "sha256": "1dj6bmlrqkqvykasdav9f4jw8aykqj6c0jr09r9x4sb2w0pcd9ik"
+   "commit": "a7dd7c6ea4e036d0d5ecc4a5d284874c400f10ba",
+   "sha256": "1pvlk56mhh4xh4gwzqldfk79jsjbcpivv5scd9811pv3afc30gsx"
   }
  },
  {
@@ -43522,8 +43612,8 @@
  },
  {
   "ename": "genrnc",
-  "commit": "dd2d908ba5fa96d90643091573939e54d9165aaa",
-  "sha256": "1nwbdscl0yh9j1n421can93m6s8j9dkyb3xmpampr6x528g6z0lm",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "18x7zmgrgwwsqc19vkqy44l9xq771wcfhsb6jxlfyp8d68b8yfys",
   "fetcher": "github",
   "repo": "aki2o/emacs-genrnc",
   "unstable": {
@@ -43769,8 +43859,8 @@
   "repo": "sigma/gh.el",
   "unstable": {
    "version": [
-    20220302,
-    549
+    20221204,
+    1817
    ],
    "deps": [
     "cl-lib",
@@ -43778,8 +43868,8 @@
     "marshal",
     "pcache"
    ],
-   "commit": "27ccc892e94f7e747e5b879eec71119965d9ed6e",
-   "sha256": "0biljpqw14kjv0njyrahfdgglaphghva0kpfjhiprfwbd0rmmi1k"
+   "commit": "e1423a54fc97924e75d1fde27911c3c678a7d6c3",
+   "sha256": "1fr4pikcjasqy41g86pjwhz3alky42m2z7ziag051xhcd8nlm51s"
   },
   "stable": {
    "version": [
@@ -43950,16 +44040,16 @@
   "repo": "magit/ghub",
   "unstable": {
    "version": [
-    20220918,
-    2022
+    20221201,
+    1411
    ],
    "deps": [
     "compat",
     "let-alist",
     "treepy"
    ],
-   "commit": "f07790b36beb563d5b87be896efbd3b8533f2acf",
-   "sha256": "132b5b1jdk0r68rklmf05avnmgm39rawl2ak4cinwis5p5m0hw2n"
+   "commit": "142b0dbe2b8e94db9489061813b703481566dfa1",
+   "sha256": "1jzz6b56jg98c9fk858wp4wvgr9v6qiq30lgczq4w0s5j8pad16w"
   },
   "stable": {
    "version": [
@@ -44157,11 +44247,11 @@
   "repo": "wavexx/git-assembler-mode.el",
   "unstable": {
    "version": [
-    20210207,
-    1545
+    20221205,
+    1014
    ],
-   "commit": "1243bdc1a9cdc79802ece05c90731ee14e4f92c9",
-   "sha256": "1rc8z2r8lxzx836j7nk61snps8r0szzifg0inzfv3nb2z8bsiw0b"
+   "commit": "e88d69d1fd93f166d8b31e02790a1d241fea44aa",
+   "sha256": "1lvhgs57848jiqsv4nhr3y65jh2zx8fwjh301v7cc162l66bny56"
   }
  },
  {
@@ -44317,16 +44407,16 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20221106,
-    1128
+    20221127,
+    2227
    ],
    "deps": [
     "compat",
     "transient",
     "with-editor"
    ],
-   "commit": "161ab485209ecd0f304e16ca95f8a145327e7ffe",
-   "sha256": "0dm68s284ybcqr626d2fhfc6icyb1c0yrbmmdbwr0vdlc0zv1iha"
+   "commit": "3cf308c1c4cdb9404e3d3c6f9935ad9f628311d9",
+   "sha256": "1pnk7p165da96hxmh0gxayw9jf6sbnsa7w99nqcibv6b8vwaw8kh"
   },
   "stable": {
    "version": [
@@ -44663,11 +44753,11 @@
   "repo": "magit/git-modes",
   "unstable": {
    "version": [
-    20220422,
-    1611
+    20221127,
+    2150
    ],
-   "commit": "845d333732ad9c8d65a28f12af645c6682db6f45",
-   "sha256": "1616z9jvwcxs9pfsycbp0n4nss7gai9d0yx915l1mx9ksp631pf4"
+   "commit": "be96ef14fab6a2d76cca3ebf9a15b462a695923d",
+   "sha256": "1d0dcqmxxf21iqx572g28vd3hy9dgq0ps4sd3j2sb28p8njqgwsv"
   },
   "stable": {
    "version": [
@@ -45222,8 +45312,8 @@
  },
  {
   "ename": "gitlab",
-  "commit": "1d012991188956f6e06c37d504b0d06ab31487b9",
-  "sha256": "0vxsqfnipgapnd2ijvdnkspk68dlnki3pkpkzg2h6hyazmzrsqnq",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0ax1773qf1kpmpkfqkaxr5v69b6w7vy7gfbp53f4ff7rfiag2mp8",
   "fetcher": "github",
   "repo": "nlamirault/emacs-gitlab",
   "unstable": {
@@ -45577,11 +45667,11 @@
   "repo": "hajovonta/glue",
   "unstable": {
    "version": [
-    20221114,
-    1120
+    20221203,
+    914
    ],
-   "commit": "abfad405f240d9a89f792aae36efb3c2af43021f",
-   "sha256": "08iyb35mpcdca9raq636m06gdis6p3n67wqhzq612p71gpx9l4bl"
+   "commit": "36e9b217587b36ee5db771e3f45eb06d3c1c5900",
+   "sha256": "0bl1f7z96syd6nw8hb3zj98iimpdd8jm7dx8dmxfcx2q87bpaxps"
   }
  },
  {
@@ -45810,11 +45900,11 @@
   "repo": "akib/emacs-gnu-indent",
   "unstable": {
    "version": [
-    20220515,
-    1719
+    20221127,
+    2112
    ],
-   "commit": "ff3e10edbdf9b919747ec2ba3434d5858f5cc9fa",
-   "sha256": "040vlkzhgi7mhp6m4nrqz2srh8fr8xgpgbiqm8mbcs7py41smkg0"
+   "commit": "f31dbe60478b6270bb57b6b05998df8eec56f801",
+   "sha256": "06b02s78ln9bxrh924952w2kvzgiqw422p70cf102wwmrqknlqlf"
   }
  },
  {
@@ -45908,8 +45998,8 @@
   "repo": "deusmax/gnus-notes",
   "unstable": {
    "version": [
-    20210207,
-    1010
+    20221127,
+    1316
    ],
    "deps": [
     "async",
@@ -45920,14 +46010,14 @@
     "org",
     "s"
    ],
-   "commit": "1457bba34b40d5197aa14dbf0856925f83025ae1",
-   "sha256": "01jm2maa8q0zjpqa95c84k9b9jx5rgwvvhaqbwvw8ccz883mcdjm"
+   "commit": "b21907ca67dedaac730f4d5dcba8fb778283b23d",
+   "sha256": "1wl3gjklj9i552bal6h5nwif5dm4csy5pzwq3kl005x58bfbyfic"
   },
   "stable": {
    "version": [
     0,
     4,
-    1
+    2
    ],
    "deps": [
     "async",
@@ -45938,8 +46028,8 @@
     "org",
     "s"
    ],
-   "commit": "8cacba653f8912355d45847c5e5376eb83e6898f",
-   "sha256": "11d98vasn74p7ifyw8qnyzm4na8l0pnbh7a04cr2znnwqjbnzd7s"
+   "commit": "249e1471d586e0b3679a4b1ac4070e9f5c4516d2",
+   "sha256": "0jn8g4zw5f06nxfxl7iffyf4jdza3wq9zwa3mj36ir012jrn5xbm"
   }
  },
  {
@@ -46468,28 +46558,28 @@
   "repo": "grafov/go-playground",
   "unstable": {
    "version": [
-    20220106,
-    1618
+    20221127,
+    1342
    ],
    "deps": [
     "go-mode",
     "gotest"
    ],
-   "commit": "d2eb9ee18a7934c8f5395bdeedf52cb0f62f8aa2",
-   "sha256": "02p99180nqsy78g9xwqx2rvyxxv1bq95b09vwz0k1vz8xf6lqfbf"
+   "commit": "e70aeb111fbb4487b464a813feb8ecad1542dc1c",
+   "sha256": "0r7rds41m899ikc6lnjhlkkrhljmazsddk8f050nzngdfb60p3sa"
   },
   "stable": {
    "version": [
     1,
-    7,
-    1
+    8,
+    2
    ],
    "deps": [
     "go-mode",
     "gotest"
    ],
-   "commit": "d2eb9ee18a7934c8f5395bdeedf52cb0f62f8aa2",
-   "sha256": "02p99180nqsy78g9xwqx2rvyxxv1bq95b09vwz0k1vz8xf6lqfbf"
+   "commit": "e70aeb111fbb4487b464a813feb8ecad1542dc1c",
+   "sha256": "0r7rds41m899ikc6lnjhlkkrhljmazsddk8f050nzngdfb60p3sa"
   }
  },
  {
@@ -46601,8 +46691,8 @@
  },
  {
   "ename": "go-snippets",
-  "commit": "ca9f3022e7f4d5391be394cd56f6db75c9cff3b6",
-  "sha256": "1wcbnfzxailv18spxyv4a0nwlqh9l7yf5vxg0qcjcp5ajd2w12kn",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "08cif7lra3vmkraa5j44irjqap748rm8xysrc1hh6n80fklkxb4v",
   "fetcher": "github",
   "repo": "toumorokoshi/go-snippets",
   "unstable": {
@@ -46670,19 +46760,19 @@
   "repo": "lorniu/go-translate",
   "unstable": {
    "version": [
-    20221119,
-    627
+    20221211,
+    1327
    ],
-   "commit": "8746d229474958dc4456ef9ba4b0a258acff8e56",
-   "sha256": "1znqj87xgb880aqqd10mxq5r3walhasvldmm3mvmvnywg91rrdyj"
+   "commit": "65d5139f202320b71e6b8b03d752d02b7c0b8c6f",
+   "sha256": "0hpdfmb3j3pr5b1bz5ix5ykzgdvii4h4an663flzxwlap21j7h8p"
   },
   "stable": {
    "version": [
     0,
-    3
+    4
    ],
-   "commit": "8de1c3b660602b6739444ceed3e48214c417fe38",
-   "sha256": "0b8jbcs848ck0zbl6rmyyac3mbhx58zq04l7wvi7paficg9lphj9"
+   "commit": "923d117ab399a0598a496d3fab84188c6f460dae",
+   "sha256": "1bhfd41x3i2gabvf50pdpmnvcdqg69ygslyjcg7jvf486b44gvfk"
   }
  },
  {
@@ -46829,8 +46919,8 @@
  },
  {
   "ename": "golint",
-  "commit": "34f22d829257456abbc020c006b92da9c7a7860e",
-  "sha256": "1q4y6mgll8wyp0c7zx810nzsm0k4wvz0wkly1fbja9z63sjzzxwb",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1g3rpp8h911jrmkwhlpb6c6bsx8ig3ms1y6y7jpq1k40pb4zrxm2",
   "fetcher": "github",
   "repo": "golang/lint",
   "unstable": {
@@ -47276,7 +47366,7 @@
   "stable": {
    "version": [
     0,
-    29,
+    30,
     0
    ],
    "deps": [
@@ -47285,8 +47375,8 @@
     "magit-popup",
     "s"
    ],
-   "commit": "69ac8494c2bead55022dcd1dc18f9ca8b159ccd2",
-   "sha256": "04lsqq8ik8mgxhnxma24lkwn7qnjwr9djwrq0j0h3pw8bfbk4m29"
+   "commit": "eabc29ba6d1015a55593f71cf84d99f4518a2589",
+   "sha256": "06mbqwr3il2dwws8nr42smghx5qk2qh4dwqg5w4g1ngqc75jvj84"
   }
  },
  {
@@ -47328,6 +47418,21 @@
    "sha256": "01pnnqcxni55xr7r2lxcnsqiszm2w5iwnjcwp748p1faq6ywhi19"
   }
  },
+ {
+  "ename": "gpt",
+  "commit": "0064e7b747b695a213c233480c962233d10b7bb3",
+  "sha256": "1yd2fiaq21bk6pnx3gdl5mrj0n0i3jbxfagdrawsfs9i3ys7m7vf",
+  "fetcher": "github",
+  "repo": "stuhlmueller/gpt.el",
+  "unstable": {
+   "version": [
+    20221202,
+    2343
+   ],
+   "commit": "fc662ffbc826e4aa7526d805d6024d218ceaef93",
+   "sha256": "0j0nc7aiyxrvsxw9hrq9p42kph70ygf25akzfkkxz170yx07jzga"
+  }
+ },
  {
   "ename": "grab-mac-link",
   "commit": "e4cc8a72a9f161f024ed9415ad281dbea5f07a18",
@@ -47628,11 +47733,11 @@
   "repo": "vermiculus/graphql.el",
   "unstable": {
    "version": [
-    20221029,
-    1808
+    20221128,
+    1106
    ],
-   "commit": "4575642c3213593abe5972510c418ebb11bf1d99",
-   "sha256": "1apbnxbxzk6ngigdpbjkn52cli9axwxlkv2fhksyqsqvxrg8f119"
+   "commit": "b57b5ca5d2d0837e1fb4a4f30c051d5f3e643f0f",
+   "sha256": "18k2c2b7y5qgc7qpkqjmz1nv61w470ja3vwprmy5dlkzficzqsvf"
   },
   "stable": {
    "version": [
@@ -47699,11 +47804,11 @@
   "repo": "ppareit/graphviz-dot-mode",
   "unstable": {
    "version": [
-    20220309,
-    1336
+    20221128,
+    519
    ],
-   "commit": "6e96a89762760935a7dff6b18393396f6498f976",
-   "sha256": "04p8x4lwbp2qwlsr5xlzjn3a25bg0rsnk3nqfvvz66zv0srz62mn"
+   "commit": "46afe4825b4a3a5d1a1ac65ec7f585051f756b78",
+   "sha256": "1902ciyypy2sr91d31znkwwkpxg5yr9a55cv89k7iai7r0fw0h36"
   },
   "stable": {
    "version": [
@@ -48007,8 +48112,8 @@
  },
  {
   "ename": "groovy-mode",
-  "commit": "3fe318b4e51a280a55c01fa30455e4a180df8bd6",
-  "sha256": "1pxw7rdn56klmr6kw21lhzh7zhp338gyf54ypsml64ibzr1x9kal",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1q2zxx6glqp3z0ipsy4ry5fn4wrsz0slr5i36hxfhd8d1lrfn7ca",
   "fetcher": "github",
   "repo": "Groovy-Emacs-Modes/groovy-emacs-modes",
   "unstable": {
@@ -48044,11 +48149,11 @@
   "repo": "rexim/gruber-darker-theme",
   "unstable": {
    "version": [
-    20220107,
-    1815
+    20221122,
+    1143
    ],
-   "commit": "72278089c440d45c00fb8afcd53af82fd30f451b",
-   "sha256": "15akxpc1zgdbhzcjc1cs8w1wm4yjgnxicgmqjrcgcqc8g0zhagcf"
+   "commit": "6de7a37d7b18cf3f0ec51db799f4f2aa6e3e89ff",
+   "sha256": "1bqjn67s0kcnf86qjxz0ayaash4rbwfwqsppqyy7p9qfc00cjix2"
   },
   "stable": {
    "version": [
@@ -48123,13 +48228,13 @@
   "repo": "greduan/emacs-theme-gruvbox",
   "unstable": {
    "version": [
-    20220909,
-    241
+    20221213,
+    25
    ],
    "deps": [
     "autothemer"
    ],
-   "commit": "3177b458dcbd5db6135a8d57fd5b765131e4da6a",
+   "commit": "736729265bfe5e247cf1b48bcf996e56516b0d89",
    "sha256": "0dgjf86i8179l1nsjyc20chysqmy8yhphpd5lzv2ypx79l4z3jka"
   },
   "stable": {
@@ -48306,8 +48411,8 @@
  },
  {
   "ename": "guess-language",
-  "commit": "6e78cb707943fcaaba0414d7af2af717efce84d0",
-  "sha256": "1p8j18hskvsv4pn3cal5s91l19hgshq8hpclmp84z9hlnj9g9fpm",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1sbvvzzdb76wf9km9sp6p6yp6cc3irvajz4fz78y90iw3dka2w6q",
   "fetcher": "github",
   "repo": "tmalsburg/guess-language.el",
   "unstable": {
@@ -48388,14 +48493,14 @@
  },
  {
   "ename": "guix",
-  "commit": "b3d8c73e8a946b8265487a0825d615d80aa3337d",
-  "sha256": "0h4jwc4h2jv09c6rngb614fc39qfy04rmvqrn1l54hn28s6q7sk9",
-  "fetcher": "github",
-  "repo": "alezost/guix.el",
+  "commit": "f01c0af156ac4f89ebb706c93085f46f1740f212",
+  "sha256": "17gd0farvxs38l0a8v20cc1d6h1ri7nmdjl7i1mnwfb410rijvhy",
+  "fetcher": "git",
+  "url": "https://git.savannah.gnu.org/git/guix/emacs-guix.git",
   "unstable": {
    "version": [
-    20210608,
-    1653
+    20221011,
+    1244
    ],
    "deps": [
     "bui",
@@ -48404,8 +48509,8 @@
     "geiser",
     "magit-popup"
    ],
-   "commit": "c9aef52121b458297e70bb50f49f7276b4a8d759",
-   "sha256": "00xdxadbi9fxpfp60zah9190rcz3w08vl1blbhmaiy7c1hd2gi39"
+   "commit": "cf5b7a402ea503c3dcda85a86b9a6c6dd01896e0",
+   "sha256": "0wxiipgv91rlk9bhspx370rykywi52rxg5m1f7680vzs3ckc7nyd"
   },
   "stable": {
    "version": [
@@ -48509,8 +48614,8 @@
  },
  {
   "ename": "gvpr-mode",
-  "commit": "ab25afcf4232082dc0e48706734f141a308912a7",
-  "sha256": "19p6f06qdjvh2vmgbabajvkfxpn13j899jrivw9mqyssz0cyvzgw",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "07c5l9n3337nqzijkr3sz4q0mwf429i5jpyiqmnqrkdpwkbh26h3",
   "fetcher": "github",
   "repo": "rodw/gvpr-lib",
   "unstable": {
@@ -48545,6 +48650,21 @@
    "sha256": "1l5d1kh2dy3w42i8c3z63c7mzarxixxiby2g7ay2i809yxj10y1n"
   }
  },
+ {
+  "ename": "h5dump-mode",
+  "commit": "5c5d429299615aaf1917f9602eda7fa6f3d1a4f9",
+  "sha256": "04vl82x9zi1sjjzg85q4w9pj98lj7jr0a88xr93x2g82s4p9gkfg",
+  "fetcher": "github",
+  "repo": "berquist/h5dump-mode",
+  "unstable": {
+   "version": [
+    20221128,
+    1935
+   ],
+   "commit": "3c9e4608112da91db76bf316417023bed0422ef3",
+   "sha256": "17qqvl99vyfcxa90wkpqd2r7b2s05nnp4jnf3lhflx8s3dzmnpzy"
+  }
+ },
  {
   "ename": "habamax-theme",
   "commit": "77386484ad0b31c2818fae52cd312821c4632cb8",
@@ -49018,8 +49138,8 @@
  },
  {
   "ename": "haskell-emacs-base",
-  "commit": "5daff329a96a6d10bca11d838bbc95d1c8bcfbd9",
-  "sha256": "1fwkds6qyhbxxdgxfzmgd7dlcxr08ynrrg5jdp9r7f924pd536vb",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0lfn13vgp0jpqhgsxg6qhcr408bpfhnfr0dccs7c5i9rlk8xn0cv",
   "fetcher": "github",
   "repo": "knupfer/haskell-emacs",
   "unstable": {
@@ -49101,8 +49221,8 @@
  },
  {
   "ename": "haskell-snippets",
-  "commit": "b5534e58ea66fd90ba4a69262f0b303c7fb85af4",
-  "sha256": "10bvv7q694fahcpm83v8lpqihg1gvfzrp1hdzwiffxydfvdbalh2",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1pif4wv1d9gjhkxg57c5byg58gdlf0cpd8a4jjbkwlqqz1z7zgf5",
   "fetcher": "github",
   "repo": "haskell/haskell-snippets",
   "unstable": {
@@ -49184,14 +49304,14 @@
   "repo": "purplg/hass",
   "unstable": {
    "version": [
-    20220813,
-    1717
+    20221213,
+    306
    ],
    "deps": [
     "request"
    ],
-   "commit": "c6d9bd2e29fc2c4f37c0c72f3d136e43f34addbc",
-   "sha256": "0km3gcsd9vn4w9700rzfyfw4vj47sbd39xxn42lgqjw0h1bywdkw"
+   "commit": "65dc52effab92fea5b0a8896821b78fd00da66f0",
+   "sha256": "0li2kdjj7c71z1cyshzxaccr8kfni5qsrkap75ka4ra7dkaymqhr"
   },
   "stable": {
    "version": [
@@ -49388,21 +49508,21 @@
  },
  {
   "ename": "helm",
-  "commit": "38cea79ddef23a10098b5f3f8509e5be1e59536c",
-  "sha256": "032ypri8p6q1xz65imd89xizm4gzxkg62zaqyyv5pb2kbbv1y2b0",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "01h2k8xb4r98xxyff8cg53fzv3xc4nq7gl3qhghn03vla2l9hzpq",
   "fetcher": "github",
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20221117,
-    1800
+    20221212,
+    628
    ],
    "deps": [
     "helm-core",
     "popup"
    ],
-   "commit": "8de5444df2bafd1b3a91acd0e00cf1e0ee81682b",
-   "sha256": "09dk0dz8fkigi3zbinq76310nnnw29z4pca0ypsn2z6l0l3hg7zb"
+   "commit": "e81fbbc687705595ab65ae5cd3bdf93c17a90743",
+   "sha256": "16qicqm9a88mw6nanf0sb09z0lq86hl1sl92swwgdnd6yxi88xc8"
   },
   "stable": {
    "version": [
@@ -49718,8 +49838,8 @@
  },
  {
   "ename": "helm-bibtexkey",
-  "commit": "d35a2e5cb5232d16d5c98168706d8b6426fcfb44",
-  "sha256": "00i7ni4r73mmxavhfcm0fd7jhx6gxvxx7prax1yxmhs46fpz8jwj",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1rz9140miy9qnx2nhzhaqjggv8dp9kh0x6sr5m4a1z0j3720ql0a",
   "fetcher": "github",
   "repo": "kenbeese/helm-bibtexkey",
   "unstable": {
@@ -50300,14 +50420,14 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20221113,
-    1706
+    20221210,
+    1324
    ],
    "deps": [
     "async"
    ],
-   "commit": "51b28e8c5ba63aa891d5d05aca08ac2688701971",
-   "sha256": "10xicmc6h0qlxahnf7zd70jg40i2mcz9m7vr1b28wpjgi1rmf8ix"
+   "commit": "791a9aad778bd07b068bfe80011a0312415171f9",
+   "sha256": "0x6m19bvla0x7yrni4niiri7i56qshgac5n7fs97yi6dwpc41zca"
   },
   "stable": {
    "version": [
@@ -54136,10 +54256,10 @@
  },
  {
   "ename": "help-find-org-mode",
-  "commit": "572003398d1bba572fa9f6332b25ade9306bf718",
-  "sha256": "149rd61bcvgrwhnhlqriw6fn6fr4pwr4ynmj2bwcp558nwf0py0b",
+  "commit": "7ea0e06818d5bf0f48da5e491b39891c78744d67",
+  "sha256": "12yqgl2sm4kys6ar9sgxc6myixr0shdraxdh41702bn2chlxvkcc",
   "fetcher": "github",
-  "repo": "EricCrosson/help-find-org-mode",
+  "repo": "emacsorphanage/help-find-org-mode",
   "unstable": {
    "version": [
     20181204,
@@ -54166,8 +54286,8 @@
   "repo": "Wilfred/helpful",
   "unstable": {
    "version": [
-    20221108,
-    2042
+    20221209,
+    1743
    ],
    "deps": [
     "dash",
@@ -54175,8 +54295,8 @@
     "f",
     "s"
    ],
-   "commit": "dc4e356b55212f67c7022f3aec4f5986a23d5d5e",
-   "sha256": "18dy3nxdnxz3wyr4hza9jcv4agsyyqf82jp6jdqcj13kncfl9gn5"
+   "commit": "94c25337b2de2f9da60914a7c0c6cca9584c0231",
+   "sha256": "09da3d3kx4c8im58kwfv59zpwda70yvwnjk01w7r6lra1ww8d3yx"
   },
   "stable": {
    "version": [
@@ -54276,11 +54396,11 @@
   "repo": "kuanyui/hexo.el",
   "unstable": {
    "version": [
-    20200416,
-    1410
+    20221130,
+    1642
    ],
-   "commit": "d600b6c2d51959f1331c8abf3953365544322afa",
-   "sha256": "07w6jlq3z5y019n5kplqn38gw60ffk2yx4vchp6qgif98lhcjiyr"
+   "commit": "709c069ec0f9ffd8bc2f8fff18a66d80bc205f6d",
+   "sha256": "14jsanf2wc6k7rqiy3l2i8nzhlasknjvdmq7mh7q680ajj8hry7d"
   }
  },
  {
@@ -54380,8 +54500,8 @@
  },
  {
   "ename": "hiccup-cli",
-  "commit": "524a84be8692bd29b93e4897467e2e798be5fa53",
-  "sha256": "0xv6bq2ryz71lqqm1z6wg0lf1qmqwydg17zi614dsajsa5xhrjkb",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0b79709x1lj050jicwklp0bx3v0j9d5ymdzp5niqsnww5z81q0bb",
   "fetcher": "github",
   "repo": "kwrooijen/hiccup-cli",
   "unstable": {
@@ -54833,11 +54953,11 @@
   "repo": "fgeller/highlight-thing.el",
   "unstable": {
    "version": [
-    20220726,
-    2237
+    20221126,
+    2305
    ],
-   "commit": "cdf429c41c13c22d25fe43493cc5d85cc480dba6",
-   "sha256": "1p3q0s96f2pgmf327zzwx11sdy24im3dy9qv53bk2nb5zysvklzm"
+   "commit": "b9bb6e49fc20d2e1f688c2645f6f6653208145de",
+   "sha256": "1fmw5f40y4iyp4yh0cb6f6jhg2hbx22ij039nmja3knir2zanqch"
   }
  },
  {
@@ -55119,11 +55239,11 @@
   "repo": "ideasman42/emacs-hl-block-mode",
   "unstable": {
    "version": [
-    20220731,
-    2352
+    20221212,
+    1123
    ],
-   "commit": "a9e8e8cfd83972a448bdbb0a9967989d0aa1d05a",
-   "sha256": "0bdn9d28g2nmbxq0jhjrcpxadl18q0z231ciyqw2cvcc60i4n4rq"
+   "commit": "0487e23c49638b4e3c08e9477123bb3c55dada4e",
+   "sha256": "1k6jxj6ghwvk0zyqgb5hi66clhjwvmrv5vifn2zzg78hshjzigqg"
   }
  },
  {
@@ -55170,11 +55290,11 @@
   "repo": "ideasman42/emacs-hl-indent-scope",
   "unstable": {
    "version": [
-    20221016,
-    508
+    20221213,
+    420
    ],
-   "commit": "fa2f0f28ad869e83ae3c77d8d936dde5a1e45f24",
-   "sha256": "1lygcap8fk25cqqnvsdrkhhvca22c62vf02xq75ccx2aic9dnshh"
+   "commit": "78205e9ea48f064a81d6be6c766e8ce9e680f59a",
+   "sha256": "0vspjp0gydkpzbfkwdvxwbahjfp2d5rj3dy5zd3xwkmi6frf6836"
   }
  },
  {
@@ -55185,11 +55305,11 @@
   "repo": "ideasman42/emacs-hl-prog-extra",
   "unstable": {
    "version": [
-    20220731,
-    2353
+    20221212,
+    1123
    ],
-   "commit": "6d419cc36936f3bb3c9c63a6f77cc88a80b0db9c",
-   "sha256": "19k1g8g0z9sllqjq2arp2fdcpn9xs8d73d7nx7bn12s1kpa7viv6"
+   "commit": "507bf2793a5c61f5c0427b098f3b8f142421feee",
+   "sha256": "09hm83sql92khnyz3jbqx2v2hvdiv8hhlzbwp9z9wp15pb4dq64m"
   }
  },
  {
@@ -55642,20 +55762,20 @@
  },
  {
   "ename": "howm",
-  "commit": "570bde6b4b89eb74eaf47dda64004cd575f9d953",
-  "sha256": "0jc585z0whcph644k2iic41xvjgzln3w2kdibrmr8lpcifbfr5qk",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1i2lcgxcqbpdi5mh2684m0sqyvmw59pmd9rpx1kmpy17a9972b87",
   "fetcher": "git",
   "url": "https://scm.osdn.net/gitroot/howm/howm.git",
   "unstable": {
    "version": [
-    20220815,
-    1125
+    20221210,
+    1121
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "9982e74e212014bc8ed67bbe780eb6ca55dc5298",
-   "sha256": "05dfd8sqvv51miwkr82hym5z7byiiv38zsx47b7sqr8kkqj9jcf5"
+   "commit": "b8b3a4c48c9df05f31dcca60cc65eabfae8b3f6c",
+   "sha256": "06i0nqw6pnhd656xd0lzjcc4ys2d28mjzn5b8ympnkm33k0sy40w"
   }
  },
  {
@@ -55752,15 +55872,15 @@
   "repo": "plexus/html-to-hiccup",
   "unstable": {
    "version": [
-    20211129,
-    944
+    20221130,
+    1551
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "97ecc8cce11f577ad4406da0367aa5eeec1bd8c6",
-   "sha256": "0i96m9wpgwlxp8b6lw7a8lsjbxb7q9m12p8yra33q7q3ilav4g8p"
+   "commit": "0ba3e7c0d5d7f4c289589e56c5a31ca2a253b59f",
+   "sha256": "14k3bcdm0qk9wbsmq1nm4y9i7csgr7j37aga60ik3bkjnm6sl9j5"
   }
  },
  {
@@ -55807,8 +55927,8 @@
  },
  {
   "ename": "htmlize",
-  "commit": "075aa00a0757c6cd1ad392f0300bf5f1b937648d",
-  "sha256": "16nvvsi4nxi0zzk5a6mwmp43p0ls20zdx9r18mxz6bsaw6jangh2",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0wmsgvqyag03qq6rqiqkg2vmzv3rql7h7k090280lp1khgs4xyhk",
   "fetcher": "github",
   "repo": "hniksic/emacs-htmlize",
   "unstable": {
@@ -55894,11 +56014,11 @@
   "repo": "hassy/http-twiddle",
   "unstable": {
    "version": [
-    20160801,
-    1911
+    20221203,
+    1351
    ],
-   "commit": "46da2dbc40209925aa88ab19014ca982bcf9ac70",
-   "sha256": "03fdpl64lgwlz8yc29ia9scbh0s5xh7g7jbyfvvp6hcy2f0yiyx7"
+   "commit": "c07e8620183ec710623db35e26dd839b84c56007",
+   "sha256": "1r8lb9qzrvpkh8qjba7pjmq4jw2na6grjckydm3s2m65lq618vjg"
   }
  },
  {
@@ -56762,11 +56882,11 @@
   "repo": "ideasman42/emacs-idle-highlight-mode",
   "unstable": {
    "version": [
-    20220731,
-    2354
+    20221212,
+    1123
    ],
-   "commit": "b3eed5553fe8d7b28bd95b5093e4174d859695ca",
-   "sha256": "1wp6mcj7j7hdwhdg29d6csma2v02g1w5z5kv5aa9lwmb3w7pfdq6"
+   "commit": "0cdf8437183766de7e165d5f9ae76646ecccaaa2",
+   "sha256": "1xy2q17hj8jf3cdxx25szpjwvaqjf0809bky530m0r76808wy1gr"
   }
  },
  {
@@ -57180,15 +57300,15 @@
   "repo": "idris-hackers/idris-mode",
   "unstable": {
    "version": [
-    20221118,
-    1026
+    20221213,
+    1032
    ],
    "deps": [
     "cl-lib",
     "prop-menu"
    ],
-   "commit": "67e06eccbd063078df9671169c60ed5bb941d9cf",
-   "sha256": "1hc6f24l8z8nz0sg5dz14wrxsi40x5dzx9a4plldcfdh743lsvp6"
+   "commit": "e1d950e4fc8b7e532dcda4cc3b1c8048f92c3496",
+   "sha256": "0dfcchhdm6apvxyb20vxma1jk8k27pb3n9p2cqyfhy2i1bc92w0k"
   },
   "stable": {
    "version": [
@@ -57434,14 +57554,14 @@
   "repo": "tarsius/imake",
   "unstable": {
    "version": [
-    20221022,
-    2233
+    20221126,
+    1429
    ],
    "deps": [
     "compat"
    ],
-   "commit": "d9b5cb5c0a5483e663cc3c345df7659ddf08b61e",
-   "sha256": "0b53y83w1ksy96h10vnbn0f3is4g5nb3dxmh0v8plrchkwxb0pq3"
+   "commit": "2beb3588a523d9ea1db5be3babd4d249702911f0",
+   "sha256": "0r4l0i82inbid17k1g8vn8rx3rc6gbdm5cjw1dplrn08cm2pm527"
   },
   "stable": {
    "version": [
@@ -57684,8 +57804,8 @@
  },
  {
   "ename": "impatient-mode",
-  "commit": "aaa64c4d43139075d77f4518de94bcbe475d21fc",
-  "sha256": "07z5ds3zgzkxvxwaalp9i5x2rl5sq4jjk8ygk1rfmsl52l5y1z6j",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "11z0b8992k14jnpshbprsnhhgq1nsrpz3mxak9gz0wh6hi449f7j",
   "fetcher": "github",
   "repo": "skeeto/impatient-mode",
   "unstable": {
@@ -58135,11 +58255,11 @@
   "repo": "J3RN/inf-elixir",
   "unstable": {
    "version": [
-    20221013,
-    2100
+    20221120,
+    2028
    ],
-   "commit": "0eaea59f20889b3d0048719377e5a05a2e7fea1a",
-   "sha256": "1swiw3yih4xbgrh4dx7sqxrz4d7jjkhnjfirjdcds0c6mjg0cvzp"
+   "commit": "6fbb0867b586ad1bf8adc09cc55f33dfa72db833",
+   "sha256": "0gwg2hjz0s6gkyifvni3mghrp7174prwrl46sbxx5pi9s435djpm"
   },
   "stable": {
    "version": [
@@ -58571,11 +58691,11 @@
   "repo": "ideasman42/emacs-theme-inkpot",
   "unstable": {
    "version": [
-    20221029,
-    2301
+    20221212,
+    1123
    ],
-   "commit": "7b723a7c9c6381d09cc1c267fb067c055cfeab72",
-   "sha256": "1wrb6m7i180pxa2mg3737vhamzmrrwki0ii44iakp5588qyn7y3c"
+   "commit": "cf0af2f81512111cd62e4c93a02d03a75a4e968c",
+   "sha256": "03ry8x84wdj6vlgzs873jb2csci5hyawy98w1znfp9xg7j02mjmm"
   }
  },
  {
@@ -59310,14 +59430,14 @@
   "repo": "pythonic-emacs/isortify",
   "unstable": {
    "version": [
-    20190315,
-    2004
+    20221121,
+    1816
    ],
    "deps": [
     "pythonic"
    ],
-   "commit": "4d8ecfcadf58ea51368e66ecf6f2a95a95953fcf",
-   "sha256": "0gslib1r9d9dqd9r89dfg8npkybjw2bjdrbs0z2qcnfa82x4fq4z"
+   "commit": "2751fb23eea4a40437e7d9bca77cbc9c06b44f3d",
+   "sha256": "09j042cl7mvhbp1r1fzxl17qc9z5ba0s6h5nwjx1yph7x1f7gmcf"
   }
  },
  {
@@ -59423,8 +59543,8 @@
  },
  {
   "ename": "ivariants",
-  "commit": "ca17de8cdd53bb32a9d3faaeb38f19f92b18ee38",
-  "sha256": "00fgcm62g4fw4306lw9ld2k7w0c358fcbkxn969k5p009g7pk5bw",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1krll431c0jzy1g7w16b70lqa49is5pp9axaagn9nfv9l3hck8a6",
   "fetcher": "github",
   "repo": "kawabata/emacs-ivariants",
   "unstable": {
@@ -60437,6 +60557,29 @@
    "sha256": "08q0hbm4pvp8sf261w1ihqa93sg8blfybfkhq7wrnvgs6kasgwvq"
   }
  },
+ {
+  "ename": "jack",
+  "commit": "87a205d634c117b81f3e982ee75ebb9a0cbd0d08",
+  "sha256": "1f0a7nsmigw5qk7s6r80n3a7gi8bq2khsd96i3j58xd12mvnp38m",
+  "fetcher": "github",
+  "repo": "tonyaldon/jack",
+  "unstable": {
+   "version": [
+    20221122,
+    632
+   ],
+   "commit": "3b4ea97fcc107d0ffd201ea695129af52f390113",
+   "sha256": "1cizszj62ic41zc97glf2mdvm1kd95vdfg2dip3n2p2g0nlk2hjf"
+  },
+  "stable": {
+   "version": [
+    1,
+    0
+   ],
+   "commit": "7e4b1a1c732fdc8ccda4bb78c0aa8697bdf43491",
+   "sha256": "0w89qgjry3gp3mclnpglma1pvq8cdxbk074153v38scpw3ankp2h"
+  }
+ },
  {
   "ename": "jack-connect",
   "commit": "c0f5c5f8051f3046baebb08f41b0ca0bf0d73c85",
@@ -60962,14 +61105,14 @@
   "repo": "john2x/jenkinsfile-mode",
   "unstable": {
    "version": [
-    20220428,
-    1113
+    20221124,
+    30
    ],
    "deps": [
     "groovy-mode"
    ],
-   "commit": "fa5545be1329df3067dcfd81749bbd99df070d6b",
-   "sha256": "1cg1k3c4k21im499i09yajqhh20igmd2riyia8y65swvvksnzyrc"
+   "commit": "1d90c1ff8edc7ea88844af92a206e7c5f083b568",
+   "sha256": "0l51r96vyk8wq8d6jmbchna2ckv47qzm290k4mpybxp85phvajzj"
   }
  },
  {
@@ -61172,11 +61315,11 @@
   "repo": "ideasman42/emacs-jit-lock-stealth-progress",
   "unstable": {
    "version": [
-    20220905,
-    41
+    20221212,
+    1123
    ],
-   "commit": "ebcff242ab90e7562f9873c946a9b067459da779",
-   "sha256": "178hy00mjaanxry23prnpl3fzzx6v7pl6ma6qrszry7wiyavh7pf"
+   "commit": "b0edfbfcc0e0d5da673e5e2c5be14de3edc98891",
+   "sha256": "1fqhs2msckrm5pfxd2dv9qzg6cl1xkvd7gfh6z8iw5jqz2x4ihrz"
   }
  },
  {
@@ -61237,10 +61380,10 @@
   "unstable": {
    "version": [
     20221119,
-    901
+    1653
    ],
-   "commit": "c902ad94c2d043f620a44e4c9b1bd7f4d6f22229",
-   "sha256": "0xp149ibvjxr04pnlfl75gfcjwa91wxvk59dr6fa6761j6phc98j"
+   "commit": "baaffdfd22a19afb1997ec3715d063186b80d3f5",
+   "sha256": "0kjzgz8kzvyh7kqjcd9r2cfrhldv90v3yjkpd41vnzbb29b46d4h"
   },
   "stable": {
    "version": [
@@ -61417,11 +61560,11 @@
   "repo": "redguardtoo/js-comint",
   "unstable": {
    "version": [
-    20200117,
-    615
+    20221201,
+    1150
    ],
-   "commit": "0dedaf4753fbe8cdbab14aa85f05d7673cbee8b6",
-   "sha256": "09wfafrklkybfg44skn1lg2hvcj4gfdv908dq87w1r4wv6ibkvka"
+   "commit": "30e521ada5806ab780f68e09529715acb88f32cd",
+   "sha256": "1khxry9rvmcwh1mzqlxa5alfcwh2cqi2afz8b6yya3ahxfal5i5q"
   },
   "stable": {
    "version": [
@@ -61950,11 +62093,11 @@
   "repo": "iwahbe/jsonian",
   "unstable": {
    "version": [
-    20221119,
-    518
+    20221121,
+    522
    ],
-   "commit": "1e8103c281bf7781bf3246d2049165d8966710c6",
-   "sha256": "0xv5lsl21h0jg5iryg89j6qf4c97v2rw7rh5ja8bbch3s21bv69c"
+   "commit": "1d226db4da79d48427b623c2825e499030a6d50f",
+   "sha256": "19wzjdqdykr8q75k2q42h78smnh5bhf5k19xzadslkn09208dphk"
   }
  },
  {
@@ -62460,8 +62603,8 @@
  },
  {
   "ename": "k8s-mode",
-  "commit": "44085c3f730315a5fc2a9a003ffa16d5df9f9a52",
-  "sha256": "14m4s0l61a2h38pdq6iczva24cl3mqdkw99k1q0drisdrvy57f33",
+  "commit": "949da8f16687bad96f53714ccbde895587d439ff",
+  "sha256": "1xxz2y3wnlqy70d3d68icrblz7832yqhdlzc5h027c61j9p1pg07",
   "fetcher": "github",
   "repo": "TxGVNN/emacs-k8s-mode",
   "unstable": {
@@ -62751,8 +62894,8 @@
  },
  {
   "ename": "kaolin-themes",
-  "commit": "043a4e3bd5301ef8f4df2cbda0b3f4111eb399e4",
-  "sha256": "1pd2v54d578f1wbwvqzplkdz1qvy8w8s6na511b0v5y9sksgm2xw",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0f498cqs1an5d9spfl0581ycbv1kw4skqpjnvjbnlspldcqcqrx9",
   "fetcher": "github",
   "repo": "ogdenwebb/emacs-kaolin-themes",
   "unstable": {
@@ -63096,14 +63239,14 @@
   "repo": "tarsius/keycast",
   "unstable": {
    "version": [
-    20220422,
-    1611
+    20221205,
+    1138
    ],
    "deps": [
     "compat"
    ],
-   "commit": "0c37db482ca98e729430121209d70dd093082a5e",
-   "sha256": "1i4l145k9jrl8dv5wkcg3nbm6s0as1myz8vzh4k9rdi2ra6lkajr"
+   "commit": "53514c3dc3dfb7d4c3a65898b0b3edb69b6536c2",
+   "sha256": "0n8mldq1i18ipwrq5jnk3mihv5df7651glksz1gpja87dpc1b2s2"
   },
   "stable": {
    "version": [
@@ -63464,6 +63607,21 @@
    "sha256": "0ky167xh1hrmqsldybzjhyqjizgjzs1grn5mf8sm2j9qwcvjw2zv"
   }
  },
+ {
+  "ename": "kill-file-path",
+  "commit": "bbb76c99758c378c1cf26046a4e25e0933dfd947",
+  "sha256": "0gif8qrrgqj0vgffznqwxwia9c750nkpnwdszcavn2xfyrj67vf8",
+  "fetcher": "github",
+  "repo": "chyla/kill-file-path",
+  "unstable": {
+   "version": [
+    20221205,
+    1119
+   ],
+   "commit": "88de62d038d7e6e0e0a217c4773a1871549c7c3d",
+   "sha256": "0dry8wlci74qwpaaw8fic54hack71qhsybgbqvv48ly6a811rcpi"
+  }
+ },
  {
   "ename": "kill-or-bury-alive",
   "commit": "25016ed09b6333bd79b989a8f6b7b03cd92e08b3",
@@ -63792,11 +63950,11 @@
   "repo": "Emacs-Kotlin-Mode-Maintainers/kotlin-mode",
   "unstable": {
    "version": [
-    20220527,
-    1646
+    20221206,
+    1910
    ],
-   "commit": "99499e1500034b5fd5fdce9bfef367d90c61b5ce",
-   "sha256": "067m5idlnfz01aiynmnxh3x3vv4c2nkkldskv7g1cssxqaxagnxj"
+   "commit": "55eed95033a59d7448a4b2bc11879e62c05e361b",
+   "sha256": "0cbgvfvk56pqh24r3mpi9l7fdq2806zs6nwgzq4mg17j22zr1c8l"
   }
  },
  {
@@ -63905,8 +64063,8 @@
   "repo": "abrochard/kubel",
   "unstable": {
    "version": [
-    20221112,
-    240
+    20221123,
+    241
    ],
    "deps": [
     "dash",
@@ -63914,8 +64072,8 @@
     "transient",
     "yaml-mode"
    ],
-   "commit": "ca6c3f84cefaf1287e432f2f3b4bdf630edd3bac",
-   "sha256": "0y3f1c4fbzy0yb5n986bzmgkkaxhgw06wxjvla4mkln6hccnxdia"
+   "commit": "5962d566db17ddfa25ac3120b4591df1d741e979",
+   "sha256": "1mi5xp573ww0agscjd4qxvnxgsrqgk23f7kiy406p4cm2h2s7cfl"
   },
   "stable": {
    "version": [
@@ -64081,26 +64239,26 @@
   "repo": "emacsfodder/kurecolor",
   "unstable": {
    "version": [
-    20220830,
-    1620
+    20221213,
+    120
    ],
    "deps": [
     "s"
    ],
-   "commit": "553e852e19b01015f84846568d96cde9ef670ba2",
-   "sha256": "18csg7y73bwvdimsj1kjzkzbsh925yd2p3jjh2wcixqykxlqx3kr"
+   "commit": "43934ab70dabf8e307bcf832bb96258a33740bdf",
+   "sha256": "1fizl82a3cvy4g9rzs16kzv0f3m5ay6rjcw0h78kl0mm7rk4rh6k"
   },
   "stable": {
    "version": [
     1,
-    6,
-    2
+    7,
+    1
    ],
    "deps": [
     "s"
    ],
-   "commit": "553e852e19b01015f84846568d96cde9ef670ba2",
-   "sha256": "18csg7y73bwvdimsj1kjzkzbsh925yd2p3jjh2wcixqykxlqx3kr"
+   "commit": "ac67ceba85839ab1ced96fad605bf023b697263f",
+   "sha256": "0xi330md4av8qczm5973ps2qvmx4fc0z28547viq5as3v897psn2"
   }
  },
  {
@@ -64157,36 +64315,6 @@
    "sha256": "1zs0wn0ff5hbv4rgqa7137s3269dqi7fg9bam56rw5qrr72lq5a2"
   }
  },
- {
-  "ename": "l",
-  "commit": "a3645b08cb46e3d91081da7baa982b5283918447",
-  "sha256": "0ggbgbpskdbywyqh0mpyfq5jlcwlqpv8fbi7jcdmyzmsyfjwhbgd",
-  "fetcher": "sourcehut",
-  "repo": "tarsius/l",
-  "unstable": {
-   "version": [
-    20220422,
-    1612
-   ],
-   "deps": [
-    "seq"
-   ],
-   "commit": "e7c4cbd930fed4a4a183e473ad2598610de00e21",
-   "sha256": "0m0ck78d8pkm5hd9gicc33x3gcqjcnvlafny6cncl38kc33gv47a"
-  },
-  "stable": {
-   "version": [
-    0,
-    3,
-    0
-   ],
-   "deps": [
-    "seq"
-   ],
-   "commit": "5e2c05478868e9e5fac909ac1bee535ffc5c6695",
-   "sha256": "11fmcqn9xpq8hqwf914yd715xrbfyymki95iq5y3r4x42gl30q7s"
-  }
- },
  {
   "ename": "laas",
   "commit": "db04bf3e4da0a51cbbab7db4c6070f1d06053c90",
@@ -64243,11 +64371,11 @@
   "repo": "ksjogo/labburn-theme",
   "unstable": {
    "version": [
-    20200822,
-    2153
+    20221208,
+    1611
    ],
-   "commit": "4ef2892f56c973907361bc91495d14204744f678",
-   "sha256": "1kpin7r1a1la9s4khrn6rwhgkbib9j7lgyqk9b48fzjhp1h25mgq"
+   "commit": "bd0de2fdcf285d981f32e3e5ebc56fe3c9b589a5",
+   "sha256": "0nj61wqszm6wi4hvvc640iy1b65k8cwfggcys49p30f6f6jk6hlm"
   },
   "stable": {
    "version": [
@@ -64657,10 +64785,42 @@
    "sha256": "1m4f5p53275k8i9p0y105kkrp9nx1bwn6726my9s5dwnjhr5dnp2"
   }
  },
+ {
+  "ename": "latex-table-wizard",
+  "commit": "798041b4fe72da6a57224e909cd8a0312318d9e2",
+  "sha256": "0fiin25f4w3cs7mjkk34hw8g28hh8pg1psaj3dbfsxq6d8lavwfy",
+  "fetcher": "github",
+  "repo": "enricoflor/latex-table-wizard",
+  "unstable": {
+   "version": [
+    20221212,
+    524
+   ],
+   "deps": [
+    "auctex",
+    "transient"
+   ],
+   "commit": "9ce3165694f84be20e6ea58cf3f62fea8f7f3643",
+   "sha256": "02w3md5brpvwqdbws26d0kyqh4rxg78awccqsy42i41f17790mw5"
+  },
+  "stable": {
+   "version": [
+    0,
+    3,
+    0
+   ],
+   "deps": [
+    "auctex",
+    "transient"
+   ],
+   "commit": "9ce3165694f84be20e6ea58cf3f62fea8f7f3643",
+   "sha256": "02w3md5brpvwqdbws26d0kyqh4rxg78awccqsy42i41f17790mw5"
+  }
+ },
  {
   "ename": "latex-unicode-math-mode",
-  "commit": "9c021dfad8928c1a352e0ef5526eefa6c0a9cb37",
-  "sha256": "1p9gpp28vylibv1s95bzfgscznw146ybgk6f3qdbbnafrcrmifcr",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1z1f5fz08rghlfyczkyjp2yh5xijmkgy0r41vfb0lz4zxc12rmk0",
   "fetcher": "github",
   "repo": "Christoph-D/latex-unicode-math-mode",
   "unstable": {
@@ -64713,8 +64873,8 @@
  },
  {
   "ename": "launch-mode",
-  "commit": "876755fff14914b10a26d15f0c7ff32be7c51aa3",
-  "sha256": "1za0h16z84ls7da17qzqady0simzy5pk1mlw3mb0nhlg2cfmn060",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0686fb547lqzf9ngw3ln0lgh06qjamg4mvdbv9smwqkiqwm19l04",
   "fetcher": "github",
   "repo": "iory/launch-mode",
   "unstable": {
@@ -65012,8 +65172,8 @@
  },
  {
   "ename": "lean-mode",
-  "commit": "42f4d6438c8aeb94ebc1782f2f5e2abd17f0ffde",
-  "sha256": "0rdraxsirkrzbinjwg4qam15iy3qiixqgwsckngzw8d9a4s9l6sj",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0rwb4ca079myvipzq938mry5d0fvq5p7cj40fnjfx1cflwwfxbj8",
   "fetcher": "github",
   "repo": "leanprover/lean-mode",
   "unstable": {
@@ -65231,17 +65391,15 @@
   "repo": "phillord/lentic",
   "unstable": {
    "version": [
-    20210727,
-    1247
+    20221201,
+    47
    ],
    "deps": [
     "dash",
-    "f",
-    "m-buffer",
-    "s"
+    "m-buffer"
    ],
-   "commit": "36861bdf9c1d88492648da553f66529e3a879880",
-   "sha256": "0cj19czxmrxw1id1ym1ai3k7sv9shl3lz4fqj8qyg73j4kj1gbn0"
+   "commit": "6af878392e127e75409ae0f4bc08837a8f591d88",
+   "sha256": "134rk1kcfkqnzhn51c0vvkj4839d5lbn0g61bqfpkgsvfpn05wh4"
   },
   "stable": {
    "version": [
@@ -65533,11 +65691,11 @@
   "repo": "merrickluo/liberime",
   "unstable": {
    "version": [
-    20220928,
-    845
+    20221129,
+    616
    ],
-   "commit": "2217883b0ca3b308de4e2c670a0ac8c767fd633e",
-   "sha256": "0s0fsjs52x4v1h04j711fd2w7dmx55dc1chfd0s3czf1r5vr7hc3"
+   "commit": "bbd032c6aa438c240deaf5cefab51c8591029098",
+   "sha256": "0yysvlaj5b7s20w00f36j5iqdq9vih72ppm64wqx7wb164nj3b1f"
   },
   "stable": {
    "version": [
@@ -65715,6 +65873,24 @@
    "sha256": "106p73km11kzins0bx01n6ypz8if20g56ljx0dnnq0fi6hsn87d7"
   }
  },
+ {
+  "ename": "ligature-pragmatapro",
+  "commit": "c0dfe32d78143bd9cee66db92aad6c3caa29fe4a",
+  "sha256": "1by34q3nc4dkc96snks25gyyx4ix53lfnnxp43wsb0b0xc8i6hf4",
+  "fetcher": "gitlab",
+  "repo": "wavexx/ligature-pragmatapro.el",
+  "unstable": {
+   "version": [
+    20221127,
+    2252
+   ],
+   "deps": [
+    "ligature"
+   ],
+   "commit": "85f7b15a5cf5f2ee843bc0469e03602a0251c275",
+   "sha256": "1818lwncgx6iayvxpdmlwv1irbj1vdcmwipf464pvz7dmgfnz8hh"
+  }
+ },
  {
   "ename": "light-soap-theme",
   "commit": "053be1123bb934d80b4d6db0e7e39b59771be035",
@@ -65738,11 +65914,11 @@
   "repo": "ligolang/ligo",
   "unstable": {
    "version": [
-    20221031,
-    1737
+    20221122,
+    440
    ],
-   "commit": "d3c28b3f98a12af5f68abe729d378a597b26ecd9",
-   "sha256": "0fa01mgsj21cvd7isgy0fli5qpczbzy8dd2bdn5f6m23b9z1j1hy"
+   "commit": "5137f4a79fa51b1d7d62a581197b0d4b257a05b1",
+   "sha256": "1gqklk25y2qyqvy28j25zjsfyq1xblc8y2aapjjkimcjjhss9mad"
   },
   "stable": {
    "version": [
@@ -65762,8 +65938,8 @@
   "repo": "emacs-vs/line-reminder",
   "unstable": {
    "version": [
-    20221017,
-    747
+    20221130,
+    526
    ],
    "deps": [
     "fringe-helper",
@@ -65771,8 +65947,8 @@
     "indicators",
     "ov"
    ],
-   "commit": "501b4739e422ca4859f47b9226e2ea292ecb6800",
-   "sha256": "1kgkjr5gh0agibc0jbj2z7bab9cnjrwkxsdfs2b7p3jkcmfdd2qg"
+   "commit": "61f5ade3a7b385fc8ef5d572dc45797c8966d4c9",
+   "sha256": "03k6wv70bcna3xx9bmrb2h4pqd9i7bydv7vkxqhl47kl45kx2q8s"
   },
   "stable": {
    "version": [
@@ -66608,20 +66784,20 @@
   "repo": "donkirkby/live-py-plugin",
   "unstable": {
    "version": [
-    20221118,
-    341
+    20221203,
+    38
    ],
-   "commit": "388cb12be5f1e225449cf34bf8c0b18b718d932c",
-   "sha256": "1fbkz6j545sy33xqkg9kgkr83147yg7g1f7brr796hmc474f5h1k"
+   "commit": "c02c7a5002d817d6e9cd4d7a1551c0ee412a65f1",
+   "sha256": "0m5v46s4n4wq730pdzhmf26r4lxj23sg24l7yzf40dhsa7pfgh4p"
   },
   "stable": {
    "version": [
     4,
-    8,
+    9,
     1
    ],
-   "commit": "b10020b0414f15990f4139c363910b58c7ca0852",
-   "sha256": "0lch1m9xw5xq71sllkhiaxls8rbq9gdj24pyi66p7g6026n5fc21"
+   "commit": "c02c7a5002d817d6e9cd4d7a1551c0ee412a65f1",
+   "sha256": "0m5v46s4n4wq730pdzhmf26r4lxj23sg24l7yzf40dhsa7pfgh4p"
   }
  },
  {
@@ -66722,14 +66898,14 @@
   "repo": "tarsius/llama",
   "unstable": {
    "version": [
-    20220428,
-    1405
+    20221126,
+    1541
    ],
    "deps": [
     "seq"
    ],
-   "commit": "5d1da6dc68a1f76f52b7acc808ee430b72fb98ae",
-   "sha256": "18wzgwyqinsy75cg0hcgxicd40a8n65n6lyparf66aljlm9bq0qm"
+   "commit": "e919c6e55c091c360d708295f9f832f896d3a457",
+   "sha256": "001hjxb8i0sz0dxp1c3am2cka18x47h4phbqzmgkd2xlwgfmbs31"
   },
   "stable": {
    "version": [
@@ -67111,28 +67287,27 @@
   "repo": "doublep/logview",
   "unstable": {
    "version": [
-    20220916,
-    2058
+    20221206,
+    1843
    ],
    "deps": [
     "datetime",
     "extmap"
    ],
-   "commit": "3b0b544b69759f4c119d4460f98263b6e739e7de",
-   "sha256": "04sr8byk7q04vrk673kk9fk1lxawin5ysqkp7mhnxc1ib9535lp9"
+   "commit": "9bf89f7e628f947f3c0c47fe557bb1878843644a",
+   "sha256": "0j7qma1lff809d3yynd283jnml0s4nhiq76scxprv9waf3pp39sj"
   },
   "stable": {
    "version": [
     0,
-    15,
-    1
+    16
    ],
    "deps": [
     "datetime",
     "extmap"
    ],
-   "commit": "617d5d20662c0ab5e2e120609b11cb7b7ced0220",
-   "sha256": "1khri5632pjirj191x3ps94s4pyrwapf1pbrkmqqp0d26b50d3s2"
+   "commit": "155df70c7e4aa496f34a85e480c794f679651bfa",
+   "sha256": "0vw6brs76z7fkvlazakwhhgdcydjc099j150c7503kwi2hmmp0p8"
   }
  },
  {
@@ -67244,11 +67419,11 @@
   "repo": "0x60df/loophole",
   "unstable": {
    "version": [
-    20221111,
-    1517
+    20221126,
+    1556
    ],
-   "commit": "a4f161f9ab582ac7cd92e8621530f3a30a59372e",
-   "sha256": "0kxgkrw7bfk484qa3plh7y0acj8z8byrf2pfq7n8f0k1mcfd71wa"
+   "commit": "dadc3fadc68b13501c4dbe89109f30deb0d3441a",
+   "sha256": "1qjifn3rzqs0k7j2mfc98vkni7mzszc4pqd0i5zz9xald61di1dc"
   },
   "stable": {
    "version": [
@@ -67268,28 +67443,28 @@
   "repo": "okamsn/loopy",
   "unstable": {
    "version": [
-    20220821,
-    1746
+    20221128,
+    1743
    ],
    "deps": [
     "map",
     "seq"
    ],
-   "commit": "bb817524a6cc623e1496fb53c044b738c7dc69ab",
-   "sha256": "143grcv2md8fcj8hdg0w2br76wafzxc7xp10jscs8p83q1wij9xn"
+   "commit": "31dc58fde16e6515b36acb981460ce06ca25aa9a",
+   "sha256": "1n4h72r013y4brxvnacq7s6axlc227rgqnrq0icaynffrla8p3cj"
   },
   "stable": {
    "version": [
     0,
-    10,
-    1
+    11,
+    0
    ],
    "deps": [
     "map",
     "seq"
    ],
-   "commit": "cd49433244ef450a1dd10a65a7839076d61bdcf1",
-   "sha256": "0mdr09vqy4xrqb2l4g3j8n99zvqajw1jxxvvm9zv03zkwvcink1c"
+   "commit": "771c1d1edd4dfec96b576b1d2b551e4aae066dc9",
+   "sha256": "1z1bi1ms5508iv5w1jmmlml2fay21dhgl2lzbv2is5mnkkv0s6di"
   }
  },
  {
@@ -67300,28 +67475,28 @@
   "repo": "okamsn/loopy",
   "unstable": {
    "version": [
-    20220330,
-    127
+    20221125,
+    2001
    ],
    "deps": [
     "dash",
     "loopy"
    ],
-   "commit": "cd49433244ef450a1dd10a65a7839076d61bdcf1",
-   "sha256": "0mdr09vqy4xrqb2l4g3j8n99zvqajw1jxxvvm9zv03zkwvcink1c"
+   "commit": "771c1d1edd4dfec96b576b1d2b551e4aae066dc9",
+   "sha256": "1z1bi1ms5508iv5w1jmmlml2fay21dhgl2lzbv2is5mnkkv0s6di"
   },
   "stable": {
    "version": [
     0,
-    10,
-    1
+    11,
+    0
    ],
    "deps": [
     "dash",
     "loopy"
    ],
-   "commit": "cd49433244ef450a1dd10a65a7839076d61bdcf1",
-   "sha256": "0mdr09vqy4xrqb2l4g3j8n99zvqajw1jxxvvm9zv03zkwvcink1c"
+   "commit": "771c1d1edd4dfec96b576b1d2b551e4aae066dc9",
+   "sha256": "1z1bi1ms5508iv5w1jmmlml2fay21dhgl2lzbv2is5mnkkv0s6di"
   }
  },
  {
@@ -67332,11 +67507,11 @@
   "repo": "jschaf/emacs-lorem-ipsum",
   "unstable": {
    "version": [
-    20190819,
-    2042
+    20221211,
+    2246
    ],
-   "commit": "da75c155da327c7a7aedb80f5cfe409984787049",
-   "sha256": "04h97vnd758gsdfg30wkrhnh4hz7k63xbrw178dxfcwsylq32wi0"
+   "commit": "63e5e5f21c2ed41bfa7c921ee3a0aff159dd5a3c",
+   "sha256": "0brppjn4q1b6w7a0rc50zfgmhdqilbv24x1vc7c85k7bg4yf1286"
   }
  },
  {
@@ -67451,18 +67626,19 @@
   "repo": "emacs-lsp/lsp-docker",
   "unstable": {
    "version": [
-    20221025,
-    1659
+    20221204,
+    2022
    ],
    "deps": [
     "dash",
     "f",
     "ht",
     "lsp-mode",
+    "s",
     "yaml"
    ],
-   "commit": "3ffd7729cdd748586734135e36713517e14a1578",
-   "sha256": "0jvflkqgrvy5nadw0vdygcdfss1hnl11j4fi47wk0hnhlanvlj67"
+   "commit": "7c8cff5103595e1341f4aaa512c833dbc58d6886",
+   "sha256": "09q11i0r1hnyznmr09zxn9r28rq4hkm7xj49nqnvh1r5nklsgyfr"
   }
  },
  {
@@ -67843,19 +68019,20 @@
   "repo": "emacs-lsp/lsp-mode",
   "unstable": {
    "version": [
-    20221118,
-    815
+    20221213,
+    924
    ],
    "deps": [
     "dash",
+    "eldoc",
     "f",
     "ht",
     "lv",
     "markdown-mode",
     "spinner"
    ],
-   "commit": "b4e8aac32d28dfe0f73e0981387c5b20249f385c",
-   "sha256": "0pim03m7czfy6jphzmw9y38jxhagmffy02d0q95glwxxiz7m6h6r"
+   "commit": "5b25727f6939493509374704e7545887c83b9bc6",
+   "sha256": "0vkj50n06mqdv6yfjkwlryqniddjm10jcyifhx43vvz5xc9yfwfd"
   },
   "stable": {
    "version": [
@@ -68002,16 +68179,16 @@
   "repo": "emacs-lsp/lsp-pyright",
   "unstable": {
    "version": [
-    20220614,
-    1545
+    20221201,
+    1501
    ],
    "deps": [
     "dash",
     "ht",
     "lsp-mode"
    ],
-   "commit": "b7d6e5bbf2141d2a1efb469ad3451ecc12ddb1cd",
-   "sha256": "1z6yhv8ks48wi0m03nb0x5wx2f1fiq4d312amcca7j9mkwf41lqs"
+   "commit": "4cd2adbb32287278d9d9da59a3212a53ecdf8036",
+   "sha256": "0ys76xd1bg9r0hkgq1h3aq6wxsjxqplxmk7cfwazzh9nwmgp9s22"
   },
   "stable": {
    "version": [
@@ -68310,11 +68487,11 @@
   "repo": "lurk-lang/lurk-emacs",
   "unstable": {
    "version": [
-    20221114,
-    2218
+    20221122,
+    2058
    ],
-   "commit": "568fdce7b80a3d71d09369318b18f86de2372105",
-   "sha256": "03d2xlyw9bqd9wpxxim63c43jpdnjnxi2xyp16359zhxs2np9src"
+   "commit": "bd7cf661ccb31bfbfab542018c361bd79064d4f4",
+   "sha256": "0nrh517q7czfdr637qkv2j5mifd7wrdj0fzkfvbn8pz6s8fj0av1"
   }
  },
  {
@@ -68595,14 +68772,14 @@
   "repo": "amake/macports.el",
   "unstable": {
    "version": [
-    20221113,
-    1020
+    20221128,
+    403
    ],
    "deps": [
     "transient"
    ],
-   "commit": "78898be20e3fffef67b3f1eb812347df89cd151f",
-   "sha256": "1312gd7f02frc26c899cpdbdsxafqgw459i1lwxnnssck48m30vz"
+   "commit": "9f22bce8f4094830283e21e1b15c6cf8b06682ca",
+   "sha256": "0vnw6zv1kqi7y8s4r532iiwkjsj36y6azpzfwcnmx06zp6k1y63i"
   }
  },
  {
@@ -68789,8 +68966,8 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20221113,
-    2221
+    20221208,
+    1848
    ],
    "deps": [
     "compat",
@@ -68800,8 +68977,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "05b0d99d714350d51676b86da9f5daa2f6b7fa3e",
-   "sha256": "043y2fzvm7b9626qyaljab5zcgwflalw5vi9sln72q3pyx8zk8rw"
+   "commit": "99d9b3008adf72a0c2cdb7df70b5ae03ea9271c8",
+   "sha256": "0dw0w4zb5qi0rgz3xsdi8mnpxfh0iaj47k291g6wwd1mcc0xzj7i"
   },
   "stable": {
    "version": [
@@ -68880,14 +69057,14 @@
   "repo": "ideasman42/emacs-magit-commit-mark",
   "unstable": {
    "version": [
-    20220809,
-    625
+    20221212,
+    1123
    ],
    "deps": [
     "magit"
    ],
-   "commit": "9367f7e4038792073f090b2c881cdbde1ab47f40",
-   "sha256": "16cn28730q52fwfhv1x9z7ky9qngf4jr761qdn8pxi6b8x92c6xf"
+   "commit": "c89a38b7f1ae55984cd88bbe86f04cbdca173477",
+   "sha256": "0yq7sdkzycah8pln3l4habc9qkvf1c9mh4i64adq92fhnjhcwrji"
   }
  },
  {
@@ -69225,14 +69402,14 @@
   "repo": "dickmao/magit-patch-changelog",
   "unstable": {
    "version": [
-    20220313,
-    1229
+    20221209,
+    123
    ],
    "deps": [
     "magit"
    ],
-   "commit": "96936d2bd92c8bbf87f65bc293f3246014bc2764",
-   "sha256": "1k0674f9c0h468nl791nrvngymgbdljnsrwapnki5b3zvaxglckc"
+   "commit": "fd259cf6ce270a21df2f00b1e031193c8595a7a9",
+   "sha256": "01h07bg1w1gg33saa86ph6ma1y0vn18dbkhhxqnm3x1m1kq9ssi5"
   }
  },
  {
@@ -69311,15 +69488,15 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20220929,
-    1014
+    20221127,
+    2227
    ],
    "deps": [
     "compat",
     "dash"
    ],
-   "commit": "cfe5a1260bf19191adab837e90acc1004529a0c9",
-   "sha256": "04lfwy494bv1acmr9jhr4w46jrpi4hyjmg5wjsxf547vx666q6vd"
+   "commit": "3cf308c1c4cdb9404e3d3c6f9935ad9f628311d9",
+   "sha256": "1pnk7p165da96hxmh0gxayw9jf6sbnsa7w99nqcibv6b8vwaw8kh"
   },
   "stable": {
    "version": [
@@ -69977,8 +70154,8 @@
  },
  {
   "ename": "mandoku",
-  "commit": "1ae754064cd1f062bbdd6ecf9af03fa0c2798cf6",
-  "sha256": "00w246svp3lmbhq7cak2p7fmabnl6dbbsa3cx7wbiwq0f4hpjiaw",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0nhh8m9kyz1kh3c9iwv73q6m91lb9f2ra64vf430rfmn9p4ilr95",
   "fetcher": "github",
   "repo": "mandoku/mandoku",
   "unstable": {
@@ -70121,11 +70298,11 @@
   "repo": "minad/marginalia",
   "unstable": {
    "version": [
-    20221016,
-    1017
+    20221206,
+    147
    ],
-   "commit": "cc7a086cd7816ad41ff004c61c41bdd26ec3ea0b",
-   "sha256": "0ncdyczalvl677nim0iha003xway7rwxw8y35vcvkgsdk4vzv848"
+   "commit": "58ce23c92072a1274633f7567caa1aeca4c1b550",
+   "sha256": "0x8a5q4x34r18qm8xj34n49wjz2gwhaycj4q6a1fi6b3dmnikf76"
   },
   "stable": {
    "version": [
@@ -70241,11 +70418,11 @@
   "repo": "jrblevin/markdown-mode",
   "unstable": {
    "version": [
-    20221105,
-    236
+    20221210,
+    348
    ],
-   "commit": "c338cdff80012893e64ba62a199281f430db7021",
-   "sha256": "0glmrn96aji78jf3nvj5w0bkwswd0kyazfnm1jszgyy7h01am9rm"
+   "commit": "81bd743b2bc948bacf5e177f854b3bb8bdcbbfae",
+   "sha256": "03jshzp1xp8ahz9a1syfbm9k66mw2zgbhgvm1s710ivjnff3hii6"
   },
   "stable": {
    "version": [
@@ -70571,16 +70748,16 @@
   "repo": "martianh/mastodon.el",
   "unstable": {
    "version": [
-    20221117,
-    1357
+    20221211,
+    2130
    ],
    "deps": [
     "persist",
     "request",
     "ts"
    ],
-   "commit": "98276c45f29d4e45955ad7649758619453423cb4",
-   "sha256": "1sikn8jbq06k2z3qssrgh393hadrvmf667k6w3xd02sbas3zpk5d"
+   "commit": "d9c0d7eeea02c27173ed000af7c560ca978125ea",
+   "sha256": "1fsbpfdssjwfgx8cpl512y6x29q9660v6p0s51r0w2bvdqbqqm92"
   },
   "stable": {
    "version": [
@@ -70678,8 +70855,8 @@
  },
  {
   "ename": "math-symbols",
-  "commit": "d7b0799bddbbbecd12bc1589b56a6250acf76407",
-  "sha256": "0sx9cgyk56npjd6z78y9cldbvjl5ipl7k1nc1sylg1iggkbwxnqx",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "05m9sd93llbfl15nx0zbj03vggjfqh4i0j1rgx5nlqmrix6r3caq",
   "fetcher": "github",
   "repo": "kawabata/math-symbols",
   "unstable": {
@@ -70699,15 +70876,28 @@
   "repo": "enricoflor/math-tex-convert",
   "unstable": {
    "version": [
-    20220918,
-    1850
+    20221210,
+    1937
    ],
    "deps": [
     "auctex",
     "math-symbol-lists"
    ],
-   "commit": "91a9588f0d2d145f1695a531cc8bba8ec0adee3b",
-   "sha256": "1n6pizx5rnjrmr3xm98mwsq95xa50xagpg8k01k7vqwi472g7f3h"
+   "commit": "8b174d05e8e5269322a1ee90f94cf1ed018d4976",
+   "sha256": "0y8mk22jklj0bappvfjmkz8cf9j9ppsbgp770fvc6m62xf544jlx"
+  },
+  "stable": {
+   "version": [
+    0,
+    2,
+    0
+   ],
+   "deps": [
+    "auctex",
+    "math-symbol-lists"
+   ],
+   "commit": "8b174d05e8e5269322a1ee90f94cf1ed018d4976",
+   "sha256": "0y8mk22jklj0bappvfjmkz8cf9j9ppsbgp770fvc6m62xf544jlx"
   }
  },
  {
@@ -70795,8 +70985,8 @@
  },
  {
   "ename": "maxima",
-  "commit": "b46e83f2ea2c4df1ef343c79c7e249605c9639b3",
-  "sha256": "1vb9r501r1l4j721ybhl2pl90m2qzq0ky01dv2zipzph0gdx5q0a",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0wmnw3rwxfg2pha18b67qdk745w0hn0apsvs1p84mapkjl8cmw9l",
   "fetcher": "gitlab",
   "repo": "sasanidas/maxima",
   "unstable": {
@@ -70833,20 +71023,20 @@
   "repo": "dochang/mb-url",
   "unstable": {
    "version": [
-    20220921,
-    1904
+    20221201,
+    1855
    ],
-   "commit": "74fd873981b0fdc35518e4cfdd52527b6f95cdf5",
-   "sha256": "1ha890bvbcc2b4nvx35idsi3q244d30jg8vkzvwcw26ic5sjr03r"
+   "commit": "a6e5209a3569857836c5f6e58eb33ec98a9f6700",
+   "sha256": "0rypc37pr2v57fqkr50aaqrp2159lxw8llmvflkxl9zk3fwnrm80"
   },
   "stable": {
    "version": [
     0,
-    10,
+    11,
     0
    ],
-   "commit": "74fd873981b0fdc35518e4cfdd52527b6f95cdf5",
-   "sha256": "1ha890bvbcc2b4nvx35idsi3q244d30jg8vkzvwcw26ic5sjr03r"
+   "commit": "a6e5209a3569857836c5f6e58eb33ec98a9f6700",
+   "sha256": "0rypc37pr2v57fqkr50aaqrp2159lxw8llmvflkxl9zk3fwnrm80"
   }
  },
  {
@@ -71227,15 +71417,16 @@
   "stable": {
    "version": [
     0,
-    4
+    5
    ],
    "deps": [
     "async",
     "seq",
+    "url-scgi",
     "xml-rpc"
    ],
-   "commit": "4ce024e17bf8ae079b2cd67af475b3e636c82be1",
-   "sha256": "0bs5zlf8f5pil0z5bcq1p5vxrhlnlki1khfsmif56msxhsf0m6wc"
+   "commit": "480602f2ec5467aa2418ee98b328fb85d3b58d0c",
+   "sha256": "1yjlv14wab2a39bi5v1p5mkri696fq22j1fnac1k83qc3s67m4hi"
   }
  },
  {
@@ -71246,11 +71437,11 @@
   "repo": "meow-edit/meow",
   "unstable": {
    "version": [
-    20221027,
-    28
+    20221206,
+    156
    ],
-   "commit": "4ad1a11d14c8bc0ba4137900c7833fbdacf7bdb3",
-   "sha256": "0dnz5kd2swk7jn661nchj2sjhl7ydf4zks2vfxcyr7npgkxw78cf"
+   "commit": "2eb74b0921d246f952c2cb549eeed8fde574a900",
+   "sha256": "0gi3p4bcah20sbgd7jrz284qpf73ln597b7vihwcdj2486a9pzkp"
   },
   "stable": {
    "version": [
@@ -71270,21 +71461,22 @@
   "repo": "ocaml/merlin",
   "unstable": {
    "version": [
-    20220630,
-    1249
+    20221123,
+    1408
    ],
-   "commit": "2e006714bbd000e2e4ad8d67469254ca2988def6",
-   "sha256": "11d6x988mjpcbkrj812w9rv0j24hnhlxkk6g5fbcji19pxqrz3xn"
+   "commit": "8bcab034a680f57ddf58092fda6288dc4caddd2a",
+   "sha256": "18pp8rjdf0lbdppnp0yxb77hpl9bvxbxkk05yf4flbpa101q74cj"
   },
   "stable": {
    "version": [
     4,
-    6,
+    7,
+    1,
     -4,
-    414
+    500
    ],
-   "commit": "be753d9412387aedcf32aba88a1be9bcd33d97ba",
-   "sha256": "1cpa9x45w54l4mqqmc8z3s5gscggw37gb6z9i7wwss86fj1wgclh"
+   "commit": "f3643eab67b5d2a89c3310282b1b605eadeb1908",
+   "sha256": "05a87i2dkzv800nwb6y7b2j45avg8gs3gzb5a98wrj1i5zjqwh01"
   }
  },
  {
@@ -71295,29 +71487,30 @@
   "repo": "ocaml/merlin",
   "unstable": {
    "version": [
-    20210615,
-    1208
+    20221123,
+    1408
    ],
    "deps": [
     "auto-complete",
     "merlin"
    ],
-   "commit": "aa9a385e7b610b855911c4e544371725dd83511e",
-   "sha256": "159hsnjdkjhldn19vw43fnv2yzfb17yg3p8x41vs8wq3rw6msc7j"
+   "commit": "8bcab034a680f57ddf58092fda6288dc4caddd2a",
+   "sha256": "18pp8rjdf0lbdppnp0yxb77hpl9bvxbxkk05yf4flbpa101q74cj"
   },
   "stable": {
    "version": [
     4,
-    6,
+    7,
+    1,
     -4,
-    414
+    500
    ],
    "deps": [
     "auto-complete",
     "merlin"
    ],
-   "commit": "be753d9412387aedcf32aba88a1be9bcd33d97ba",
-   "sha256": "1cpa9x45w54l4mqqmc8z3s5gscggw37gb6z9i7wwss86fj1wgclh"
+   "commit": "f3643eab67b5d2a89c3310282b1b605eadeb1908",
+   "sha256": "05a87i2dkzv800nwb6y7b2j45avg8gs3gzb5a98wrj1i5zjqwh01"
   }
  },
  {
@@ -71328,29 +71521,30 @@
   "repo": "ocaml/merlin",
   "unstable": {
    "version": [
-    20210615,
-    1208
+    20221123,
+    1408
    ],
    "deps": [
     "company",
     "merlin"
    ],
-   "commit": "aa9a385e7b610b855911c4e544371725dd83511e",
-   "sha256": "159hsnjdkjhldn19vw43fnv2yzfb17yg3p8x41vs8wq3rw6msc7j"
+   "commit": "8bcab034a680f57ddf58092fda6288dc4caddd2a",
+   "sha256": "18pp8rjdf0lbdppnp0yxb77hpl9bvxbxkk05yf4flbpa101q74cj"
   },
   "stable": {
    "version": [
     4,
-    6,
+    7,
+    1,
     -4,
-    414
+    500
    ],
    "deps": [
     "company",
     "merlin"
    ],
-   "commit": "be753d9412387aedcf32aba88a1be9bcd33d97ba",
-   "sha256": "1cpa9x45w54l4mqqmc8z3s5gscggw37gb6z9i7wwss86fj1wgclh"
+   "commit": "f3643eab67b5d2a89c3310282b1b605eadeb1908",
+   "sha256": "05a87i2dkzv800nwb6y7b2j45avg8gs3gzb5a98wrj1i5zjqwh01"
   }
  },
  {
@@ -71390,29 +71584,30 @@
   "repo": "ocaml/merlin",
   "unstable": {
    "version": [
-    20220330,
-    1736
+    20221123,
+    1408
    ],
    "deps": [
     "iedit",
     "merlin"
    ],
-   "commit": "b94e980b7d10830a83b73794a90b7b9ad04239dc",
-   "sha256": "0iymv5kvybfbp5q0mkvy8nx5988nd9yh5p7xrbfmk3ds62gjwa35"
+   "commit": "8bcab034a680f57ddf58092fda6288dc4caddd2a",
+   "sha256": "18pp8rjdf0lbdppnp0yxb77hpl9bvxbxkk05yf4flbpa101q74cj"
   },
   "stable": {
    "version": [
     4,
-    6,
+    7,
+    1,
     -4,
-    414
+    500
    ],
    "deps": [
     "iedit",
     "merlin"
    ],
-   "commit": "be753d9412387aedcf32aba88a1be9bcd33d97ba",
-   "sha256": "1cpa9x45w54l4mqqmc8z3s5gscggw37gb6z9i7wwss86fj1wgclh"
+   "commit": "f3643eab67b5d2a89c3310282b1b605eadeb1908",
+   "sha256": "05a87i2dkzv800nwb6y7b2j45avg8gs3gzb5a98wrj1i5zjqwh01"
   }
  },
  {
@@ -71423,14 +71618,14 @@
   "repo": "abrochard/mermaid-mode",
   "unstable": {
    "version": [
-    20220716,
-    1705
+    20221129,
+    1253
    ],
    "deps": [
     "f"
    ],
-   "commit": "a98a9e733b1da1e6a19e68c1db4367bf46283479",
-   "sha256": "1xhvjng4av3k9n96p3gi0v9i47ya23rz02pwzgp7xxvhflbas4ph"
+   "commit": "75eed2cecc3b2be0f310c07a8b68fce1173aaa50",
+   "sha256": "0xac6wk0kjvv2vmzcvl9mpnndfhkqn6mlmnlkl0a3pa4yc225n9q"
   }
  },
  {
@@ -71682,17 +71877,17 @@
  },
  {
   "ename": "mew",
-  "commit": "362dfc4d0fdb3e5cb39564160de62c3440ce182e",
-  "sha256": "0423xxn3cw6jmsd7vrw30hx9phga5chxzi6x7cvpswg1mhcyn9fk",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0yh1z3y58mrl053biy3awrawy4k94vz3gp0bl5h4mbxwkdvpjz65",
   "fetcher": "github",
   "repo": "kazu-yamamoto/Mew",
   "unstable": {
    "version": [
-    20221117,
-    1310
+    20221129,
+    556
    ],
-   "commit": "7e4dd83a1896f44e1b6c820263c850e3b33eec50",
-   "sha256": "0zjnqnrz4gy1rikrgg8smg62wy3m50w0gpsq644606s24hvf7kwc"
+   "commit": "7ab02416029d0f15580efa3c4c3ff39f32d7c0ad",
+   "sha256": "1pglc9qj23d6k7rbzal29il7yv4xlza7hrpryjif7lf6897vibvy"
   },
   "stable": {
    "version": [
@@ -71726,19 +71921,20 @@
   "repo": "danielsz/meyvn-el",
   "unstable": {
    "version": [
-    20220821,
-    2242
+    20221206,
+    2219
    ],
    "deps": [
     "cider",
     "dash",
     "geiser",
+    "parseclj",
     "parseedn",
     "projectile",
     "s"
    ],
-   "commit": "43b2061f907dda533abd3136dccdb1ce467ec6c0",
-   "sha256": "0jrqxk0sf6360sm7b78cbmdkhi4ihgdjsyxgw5qn8xl81n41xas1"
+   "commit": "493e652b8fffcbed226f69a2ea82e6f9fc51ab08",
+   "sha256": "1k5r4k2l31vxn7cmfl2ijzlay4klyr66ljzp3c779mz967f0sf5h"
   },
   "stable": {
    "version": [
@@ -71775,8 +71971,8 @@
  },
  {
   "ename": "mhc",
-  "commit": "d8d3efa0fcd6cd4af94bc99b35614ef6402cbdba",
-  "sha256": "02ikn9hx0kcfc2xrx4f38zpkfi6vgz7chcxk6q5d0vcsp93b4lql",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0d5k7sfacf6158qfck9b10pblsrna7wl1a1r1vk4m73sq4hsk0b9",
   "fetcher": "github",
   "repo": "yoshinari-nomura/mhc",
   "unstable": {
@@ -72400,20 +72596,20 @@
   "repo": "jdtsmith/mlscroll",
   "unstable": {
    "version": [
-    20221101,
-    1715
+    20221204,
+    1608
    ],
-   "commit": "101821ad61222e318d924aaebac091650ec2a047",
-   "sha256": "1nh0bh8q2n02ys0jvvpgba8k188v20d4dvnnl71vfwkm2b17kpmw"
+   "commit": "de9f84531ca4db6e54a2ca7201638decc0ccadd4",
+   "sha256": "04gqvlqb00jmkxj4wv4yr3hyvyal4vp2i2x0r338144bhwcxmi71"
   },
   "stable": {
    "version": [
     0,
     1,
-    1
+    6
    ],
-   "commit": "5811cb564727f74eb0c8b8b075e6dc982e6ac5f6",
-   "sha256": "1wj71kz9zdp1rb2lmxrfrrwjg7wb4yjgsaqmhv2l4hyq97pzr0nm"
+   "commit": "aca5dc9b1be2e38d051c098cf5bc3412cec1ccee",
+   "sha256": "0k8v6wnscwm5bn6ksr0sbd9cj559ddcbqj7vhh0w67sfy9lgvriz"
   }
  },
  {
@@ -72585,8 +72781,8 @@
  },
  {
   "ename": "mocha-snippets",
-  "commit": "93c472e3d7f318373342907ca7253253ef12dab8",
-  "sha256": "0dbsdk4jpzxv2sxx0nia9zhd0a0wmkz1qcqmbd15m1909ccdwxds",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0kv2qcxga1fpdvyd898sjg1c64gj7d83fyjs5b24zx4yysxfp04z",
   "fetcher": "github",
   "repo": "cowboyd/mocha-snippets.el",
   "unstable": {
@@ -72749,11 +72945,11 @@
   "repo": "ideasman42/emacs-mode-line-idle",
   "unstable": {
    "version": [
-    20220731,
-    2355
+    20221213,
+    419
    ],
-   "commit": "11877416ef391dffa38eb1433ce2f337405c7ddc",
-   "sha256": "13vaxj7hy7zp7zy2g5vfgd4mrkhw6r3bi4hfn1h1h2ijf9hln3am"
+   "commit": "17b5639f48621f16bddaac0edfd13fb9e68f4812",
+   "sha256": "1ygf206apaiixraf4ir15dpf1rinfdbyxxy82kzg7xx96nxfz3c2"
   }
  },
  {
@@ -72869,11 +73065,11 @@
   "repo": "protesilaos/modus-themes",
   "unstable": {
    "version": [
-    20221117,
-    1155
+    20221129,
+    211
    ],
-   "commit": "30b622807601d3c1722347717f998d6d5a0146f3",
-   "sha256": "0iis4lc2sxbzf5syp23zqpy451avv7k1hwjc5d3y0lrnp4ivchln"
+   "commit": "18dd2457d233859ad4d102d797d6744525177ac4",
+   "sha256": "1yhj70j8fknrrr49nhlvr7aippsy0f77cjbslrcjd1hix6gwn7wz"
   },
   "stable": {
    "version": [
@@ -73031,8 +73227,8 @@
  },
  {
   "ename": "monky",
-  "commit": "9b33d35e3004f3cc8a5c17aa1ee07dd21d2d46dc",
-  "sha256": "1m7hy3ijwgxqjk3vjvqkxqj8b5bqnd201bmf302k45n0dpjmhshz",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "17cipbdbksr3aqd5slk8i0xf86kz7gw757mnl24dnc0j2z4a3c96",
   "fetcher": "github",
   "repo": "ananthakumaran/monky",
   "unstable": {
@@ -73367,8 +73563,8 @@
   "repo": "themkat/mos-mode",
   "unstable": {
    "version": [
-    20221007,
-    1641
+    20221209,
+    1353
    ],
    "deps": [
     "dap-mode",
@@ -73376,8 +73572,8 @@
     "ht",
     "lsp-mode"
    ],
-   "commit": "396abaa4afbca895fe27bc0570491fb005fc7693",
-   "sha256": "02br0xi6cqpj196f581c3gsl1j81wf7gqb2ras7v5f4c1jh3icw0"
+   "commit": "770f49417e8ad7dbf382c8691f6f689d793b9314",
+   "sha256": "0g3hk4s3wirrdr2j0hivyqkw0hzbibp62abbwy2q04svr9yyw6dj"
   }
  },
  {
@@ -73487,6 +73683,29 @@
    "sha256": "1hl7sddhs6wzn3z4h55znbix8n7jl9b85sd1b5s6x5n8wxj28gvz"
   }
  },
+ {
+  "ename": "move-mode",
+  "commit": "d492e6f0532df9c1d5966e1a61160ab8535be4e4",
+  "sha256": "1krki5spb8r9ajzaawrgz1y8kzfljwvpx9cfhml39izq7yi03kh4",
+  "fetcher": "github",
+  "repo": "amnn/move-mode",
+  "unstable": {
+   "version": [
+    20221205,
+    1433
+   ],
+   "commit": "fa34fbe977d62c8297abc3547b9cfb25802e033c",
+   "sha256": "1qxnkdvn0d2ybrkwm57wn0k5y1nr6sc82i9n3s2306anyflvn868"
+  },
+  "stable": {
+   "version": [
+    1,
+    0
+   ],
+   "commit": "87aabaac939b69bfd4cd23704e3b67f59c461358",
+   "sha256": "0sdb783i0rg1fgcs38xxn59z7mzkc43m9cgdx9vzb2ymzzfgg0z9"
+  }
+ },
  {
   "ename": "move-text",
   "commit": "82bfd0f41e42eed1d4c2361ec1d1685edebbac1b",
@@ -73848,8 +74067,8 @@
  },
  {
   "ename": "msvc",
-  "commit": "69939b85353a23f374cab996ede879ab315a323b",
-  "sha256": "04gq2klana557qvsi3bv6416l0319jsqb6bdfs7y6729qd94hlq3",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1j88a2nnrqjhq5avs665486l3xp20fc9789zh2izmf3msrxqimns",
   "fetcher": "github",
   "repo": "yaruopooner/msvc",
   "unstable": {
@@ -74015,14 +74234,14 @@
   "repo": "wavexx/mu4e-jump-to-list.el",
   "unstable": {
    "version": [
-    20211030,
-    2307
+    20221202,
+    1023
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "4d362a668be4ae624ee96bf7806b25505b4bdf5c",
-   "sha256": "0jqnmzaa2vf4gxy9yzrvhijm3s4zaip4qxgxjlb240fr9ray6rgf"
+   "commit": "cf19684d2333cb0cda7f6b62c7607144baa49310",
+   "sha256": "02kyqd4ihliahkhirqqy7a8fi7s8haf9csaq95xi2hc9zkbd2nx5"
   }
  },
  {
@@ -74416,14 +74635,14 @@
   "repo": "magnars/multiple-cursors.el",
   "unstable": {
    "version": [
-    20220821,
-    932
+    20221126,
+    743
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "1e4842d1297241a5277bfd5c7bfab9e8711da60a",
-   "sha256": "0qrkgbihbax422x0y0hhdx9aflplp4cbc089ry3dbzyl09s7mwfl"
+   "commit": "fe0d5167459b792a699af782685582a195852cb9",
+   "sha256": "094lvhg7acjlf8sa1jrw35vcxhmfddjc8z57bfvh95vckgrrzw8d"
   },
   "stable": {
    "version": [
@@ -74685,19 +74904,19 @@
   "repo": "NinjaTrappeur/my-repo-pins",
   "unstable": {
    "version": [
-    20221115,
-    1729
+    20221127,
+    1249
    ],
-   "commit": "e6d7d6c21c53d9120e54d5f68a6277f49acbe3bc",
-   "sha256": "0a1d5z8ma5b8mjkaiibblcf1x2rnlbr5zc0nxjnhv2lw569iv3ql"
+   "commit": "6ed7d45cecc3434c4e032f1bdd23e49577f621c7",
+   "sha256": "0rvmv3y12l7fpjwzfgwbvhzrmp6n2fxs3zjjx9cr1mxm7gkhw0y5"
   },
   "stable": {
    "version": [
     0,
-    2
+    3
    ],
-   "commit": "3a85c415b2fd6c9146de9de6cc99fe5de629cd07",
-   "sha256": "1ndn17jqlcgp7k7qwli67i23hvbcvgp0jyj967hfisbd553x9964"
+   "commit": "6ed7d45cecc3434c4e032f1bdd23e49577f621c7",
+   "sha256": "0rvmv3y12l7fpjwzfgwbvhzrmp6n2fxs3zjjx9cr1mxm7gkhw0y5"
   }
  },
  {
@@ -74723,20 +74942,26 @@
   "repo": "redguardtoo/mybigword",
   "unstable": {
    "version": [
-    20220715,
-    615
+    20221213,
+    139
    ],
-   "commit": "6c35dd44369930b039a37f6174617bb6ab93be27",
-   "sha256": "04kljxzzja1hb2lr45vik8x7v3l32xmbyl5vq85s0p74qmm5pcxi"
+   "deps": [
+    "avy"
+   ],
+   "commit": "d2d806027ee8dc6ccac26d21c8c37e661dc71392",
+   "sha256": "0l49a9wnpr1lp0k7ddyz2y14vc80dprrm5ggxjw83yjd3kzvxl3f"
   },
   "stable": {
    "version": [
     0,
-    1,
-    1
+    2,
+    3
+   ],
+   "deps": [
+    "avy"
    ],
-   "commit": "4c1386252444df2ade734e02078069a06f3f0f97",
-   "sha256": "0gbynsf84dgsg2m6h2m2xj54ph0a7kiz9njd33j4xp7r36d268f8"
+   "commit": "d2d806027ee8dc6ccac26d21c8c37e661dc71392",
+   "sha256": "0l49a9wnpr1lp0k7ddyz2y14vc80dprrm5ggxjw83yjd3kzvxl3f"
   }
  },
  {
@@ -75462,8 +75687,8 @@
  },
  {
   "ename": "ncl-mode",
-  "commit": "2eea3936b8a3a7546450d1d7399e0f86d855fefd",
-  "sha256": "1niy0w24q6q6j7s0l9fcaqai7zz2gg1qlk2s9sxb8j79jc41y47k",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1ddirhz98j55f2c44dprkwkg32n6nmcw6f00ycs7vsbap2nx47yy",
   "fetcher": "github",
   "repo": "yyr/ncl-mode",
   "unstable": {
@@ -76037,20 +76262,20 @@
   "repo": "m-cat/nimbus-theme",
   "unstable": {
    "version": [
-    20221003,
-    1934
+    20221210,
+    2257
    ],
-   "commit": "3afc9b9d5288f4125f19176888f7639c3ae64500",
-   "sha256": "0fbv3dpm3a50vaprs15zz92x4wygds2q52x8c11xssmnmsydnzy9"
+   "commit": "5caf48fec49adc5578cdf55b621994787d1982a9",
+   "sha256": "1gi8rnjhss65qvfh832966rd96cvhkr392wwbqysvvyvwaq9zd09"
   },
   "stable": {
    "version": [
     1,
-    1,
+    3,
     0
    ],
-   "commit": "5ae0bee99d005e62c3b18e793a81405a1a3ca0e5",
-   "sha256": "15fhim7cj7inc2kyl0xgv18a8p4lygnpkxgbq34nl567y9374vs4"
+   "commit": "178557148f2e132c79be25429d04c5b89f6535dd",
+   "sha256": "09lcyxd4nds79m8bpk5pq5p5brb8c6czzvniarn8njzj13lcy2g6"
   }
  },
  {
@@ -76163,24 +76388,28 @@
   "repo": "NixOS/nix-mode",
   "unstable": {
    "version": [
-    20221109,
-    17
+    20221202,
+    228
    ],
    "deps": [
     "magit-section",
     "transient"
    ],
-   "commit": "127d76202f10973e5af760fdb7804cc55cf51152",
-   "sha256": "1vaw5mc551ikgfqrww2v4njh16nxka9jacymga3v1mhzfw5gmqjk"
+   "commit": "54e5626829168e22126b233e079f04dff3c71b90",
+   "sha256": "1xvrnpk7cnjm55ja6j7bdnszkzj914gmyzb12r89jh0z25r09crq"
   },
   "stable": {
    "version": [
     1,
-    4,
-    5
+    5,
+    0
    ],
-   "commit": "471a90ac96f4c94a717e5138fb0b03a167cfbf26",
-   "sha256": "1bqlhkxg0faddhvxx909dq46dxdxk4mdyhdpww92dmzgxdpq38sx"
+   "deps": [
+    "magit-section",
+    "transient"
+   ],
+   "commit": "54e5626829168e22126b233e079f04dff3c71b90",
+   "sha256": "1xvrnpk7cnjm55ja6j7bdnszkzj914gmyzb12r89jh0z25r09crq"
   }
  },
  {
@@ -76460,14 +76689,14 @@
   "repo": "emacscollective/no-littering",
   "unstable": {
    "version": [
-    20221027,
-    346
+    20221123,
+    1316
    ],
    "deps": [
     "compat"
    ],
-   "commit": "cb277b8a84ca5857b607b3ff6132ee3663a57953",
-   "sha256": "1x6jcsndmlxvj9ncrg2nam5zqvcs0a5jjjm7ij3q929rdn5fl3kc"
+   "commit": "fea487d7cb0e9a09fcf0b522c91fbc89d57ef1bb",
+   "sha256": "0z7rfvqy1gn7sw8p6mgdx698nyqspczpq07xxnl9yhdmbigal3g0"
   },
   "stable": {
    "version": [
@@ -76947,15 +77176,15 @@
   "repo": "tarsius/notmuch-transient",
   "unstable": {
    "version": [
-    20221028,
-    1344
+    20221126,
+    1407
    ],
    "deps": [
     "compat",
     "notmuch"
    ],
-   "commit": "757ee082a2228e70151468f049eee2f14ed1e8d2",
-   "sha256": "0l3bpqcd10fi7ggalgxak5fy5dx70ag3acbki7w38q9100gzl3rd"
+   "commit": "6cb27dec4b3eb7f83017a99254047d47be1e591d",
+   "sha256": "13a55031iprhccbazbb1akpfzak93wvcmdd6df42srww8mizj4av"
   },
   "stable": {
    "version": [
@@ -77832,11 +78061,11 @@
   "repo": "mzimmerm/ob-dart",
   "unstable": {
    "version": [
-    20170106,
-    1624
+    20221201,
+    633
    ],
-   "commit": "2e463d83a3fe1c9c86f2040e0d22c06dfa49ecbf",
-   "sha256": "0qkyyrrgs0yyqzq6ks1xcb8iwm1qfxwan1n8ichmrsbhwsc05jd3"
+   "commit": "f6d5664d5cc8b15e002f6899f8adedcb10ced5f1",
+   "sha256": "0zlr12sk2821fsjblhxgj6l5wwrb75w7asdqvc0d92jcjjhjl7r6"
   }
  },
  {
@@ -78163,8 +78392,8 @@
  },
  {
   "ename": "ob-ipython",
-  "commit": "557c36e86844c211f2d2ee097ce51ee9db92ea8b",
-  "sha256": "06llf365k8m81ljmlajqvxlh84qg6h0flp3m6gb0zx71xilvw186",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0f2zxi0wl0d8g2fqr2q3xjypnf1ins750j9pjjjpclsafgm6119q",
   "fetcher": "github",
   "repo": "gregsexton/ob-ipython",
   "unstable": {
@@ -78274,14 +78503,14 @@
   "repo": "lurk-lang/lurk-emacs",
   "unstable": {
    "version": [
-    20221107,
-    1338
+    20221122,
+    2058
    ],
    "deps": [
     "lurk-mode"
    ],
-   "commit": "b341ffbf5959bbbc7dd33b35e207ce8b7bfbf565",
-   "sha256": "1hs4msdqi1m74ypgqrzag49x868i2vxf6wybb6kcc26kb9f36pwp"
+   "commit": "bd7cf661ccb31bfbfab542018c361bd79064d4f4",
+   "sha256": "0nrh517q7czfdr637qkv2j5mifd7wrdj0fzkfvbn8pz6s8fj0av1"
   }
  },
  {
@@ -78535,8 +78764,8 @@
  },
  {
   "ename": "ob-sagemath",
-  "commit": "a3c6e6adb1a63534275f9d3d3d0fe0f5e85c549b",
-  "sha256": "1xb8s4xm9wzfpdlhj5rym2lh4naz3h13v4sjqh71zxw6hy82gba3",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "099crpv8367zhzrm7wxwbwinr9k97ngh6xmhf84zq44l22y5x65n",
   "fetcher": "github",
   "repo": "sagemath/ob-sagemath",
   "unstable": {
@@ -78950,11 +79179,11 @@
   "repo": "ideasman42/emacs-theme-oblivion",
   "unstable": {
    "version": [
-    20221029,
-    2302
+    20221212,
+    1123
    ],
-   "commit": "a86b744d3baa4b6888e36d9109675853e0b3b9b8",
-   "sha256": "0zjzjp3g38kcp0x5imyk09pn4qylzzxrdj6b6h27jiff08jcbi3w"
+   "commit": "bf0d96a9f30ce2dc37bb72e088081167450815ab",
+   "sha256": "0br2arv1r3rjw6k5qghl4rxhixbj7k3i5km9gyid5fl0vnl7f763"
   }
  },
  {
@@ -79096,8 +79325,8 @@
  },
  {
   "ename": "ocodo-svg-modelines",
-  "commit": "5b9651865f4f8009c9b31fa1e5561de97a5ad8de",
-  "sha256": "0fa88ns70wsr9i9gf4zx3fvmn1a32mrjsda105n0cx6c965kfmay",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1j9cvs9wr71jgg51f8cbx8v5qnwvm8kk6jsgkydi7lwb042xs4vn",
   "fetcher": "github",
   "repo": "ocodo/ocodo-svg-modelines",
   "unstable": {
@@ -79209,32 +79438,32 @@
  },
  {
   "ename": "oer-reveal",
-  "commit": "7c4e4d7c68548415413d4ad972b2c804e7d867f8",
-  "sha256": "04rwyhq500c8wcgfhg2xmb246az9sc6s2y45ichxhvvhvqgxjib3",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0bhcqgq8jv7rxwllpjksibp1zi4wvb2cavgj8gsl1fv6x57w822r",
   "fetcher": "gitlab",
   "repo": "oer/oer-reveal",
   "unstable": {
    "version": [
-    20221005,
-    1718
+    20221121,
+    1358
    ],
    "deps": [
     "org-re-reveal"
    ],
-   "commit": "a5a292c5a5f3757e01bdd13bbd57bbf7b55bda0b",
-   "sha256": "1b3anr0mm9ikk0sjckhm77ih5ahf40wpgjf3n7zax632a70aaq0k"
+   "commit": "561f16f6c730ee7206d29e69decf8640fd7dda01",
+   "sha256": "0644kkzmlvspic0qikqb0p7x8gryjx2nlhbhjrkfn75fwrv5lqk5"
   },
   "stable": {
    "version": [
     4,
-    8,
-    0
+    9,
+    1
    ],
    "deps": [
     "org-re-reveal"
    ],
-   "commit": "a5a292c5a5f3757e01bdd13bbd57bbf7b55bda0b",
-   "sha256": "1b3anr0mm9ikk0sjckhm77ih5ahf40wpgjf3n7zax632a70aaq0k"
+   "commit": "561f16f6c730ee7206d29e69decf8640fd7dda01",
+   "sha256": "0644kkzmlvspic0qikqb0p7x8gryjx2nlhbhjrkfn75fwrv5lqk5"
   }
  },
  {
@@ -79620,8 +79849,8 @@
  },
  {
   "ename": "omtose-phellack-theme",
-  "commit": "478b1e07ed9010408c12598640ec8d154f9eb18d",
-  "sha256": "0aj0sw611w13xryn762ws63dfalczxixa5rv3skglmfy9axg3v3b",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0bc7cdxycginrzhimfi5nz9mp78rjdxsz42d340gmqb8h5k6ysp9",
   "fetcher": "github",
   "repo": "franksn/omtose-phellack-theme",
   "unstable": {
@@ -79741,8 +79970,8 @@
  },
  {
   "ename": "open-in-msvs",
-  "commit": "09a462fac31a7ceda4ee84a8550ff1db6d11140f",
-  "sha256": "0cng0brxjdriyhwsbn85pfrgqg56chzk24lvkx91rzgz15fbpnv5",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0q2rscnw9hzlh37i4v2h5f3kpmkdbl6wlrxh7wz13jfn5xdj6420",
   "fetcher": "github",
   "repo": "evgeny-panasyuk/open-in-msvs.el",
   "unstable": {
@@ -80008,19 +80237,19 @@
   "repo": "oantolin/orderless",
   "unstable": {
    "version": [
-    20221113,
-    1719
+    20221128,
+    2330
    ],
-   "commit": "2debd96da6f75703ccbca6d852ad994ce84fa529",
-   "sha256": "0ppwlp6a105m5ic5k2xgxz4c5wwsq025vhclzgvbnk73lmmg2c0v"
+   "commit": "004cee6b8e01f8eb0cb1c683d0a637b14890600f",
+   "sha256": "115bwqi2yc44bgvcl7lha8p2s6jgh5hksn4wa9s0kpfxhi14jwmy"
   },
   "stable": {
    "version": [
     0,
-    7
+    8
    ],
-   "commit": "92008e762b30cb445a2227e458cbb9a5e1b1d4e8",
-   "sha256": "0m9nyz80j0qnn14drbgk8vn5yr7sv0z6yiz8w95ahcw2qwlgyjs7"
+   "commit": "004cee6b8e01f8eb0cb1c683d0a637b14890600f",
+   "sha256": "115bwqi2yc44bgvcl7lha8p2s6jgh5hksn4wa9s0kpfxhi14jwmy"
   }
  },
  {
@@ -80549,6 +80778,21 @@
    "sha256": "05lgxqaffnqaqnzl24frafdkskran88hl2ml05qvyjhs4jjbgw9g"
   }
  },
+ {
+  "ename": "org-calibre-notes",
+  "commit": "5596b73bc4e8a61d90fa8e306d52983d17bab2d9",
+  "sha256": "0xcpf8c9m6bmshds5xjxg119zz5slpwvvqywsb7r87j4w1yih4gy",
+  "fetcher": "github",
+  "repo": "bpanthi977/org-calibre-notes",
+  "unstable": {
+   "version": [
+    20221202,
+    1657
+   ],
+   "commit": "3120797ecbcb58827b91e3610e65579593d9a402",
+   "sha256": "0kamfmh2zkamzg72kw51p4cvj7p1bx3k8vk1dssv62r2kq7j349k"
+  }
+ },
  {
   "ename": "org-capture-pop-frame",
   "commit": "e608f40d00a3b2a80a6997da00e7d04f76d8ef0d",
@@ -80566,8 +80810,8 @@
  },
  {
   "ename": "org-category-capture",
-  "commit": "6760daac1ef9d9d7ba07e2fc9668873020f901f1",
-  "sha256": "0l5n71h9lc8q9k0sb5ghzwb81lah4l1ykc06shfl9zw5lqqvahav",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1sl5kxnvzhd5xzfr75spyk9334n8njd253j653d9xky7ipl2fhdg",
   "fetcher": "github",
   "repo": "IvanMalison/org-projectile",
   "unstable": {
@@ -80635,14 +80879,14 @@
   "repo": "dfeich/org-clock-convenience",
   "unstable": {
    "version": [
-    20220515,
-    849
+    20221124,
+    2304
    ],
    "deps": [
     "org"
    ],
-   "commit": "9201db80862d144459f1316d571842f5389a47eb",
-   "sha256": "010wl014dh8sipfqnyasxy1rq5q726bgxm50v4fyqlqkpc6r07d2"
+   "commit": "9d21d3a5ba2f8656aa23b8cb557017440f1b74e8",
+   "sha256": "187mccgv555phchmbn8622l0why6qf7h0scwvncdzc37g8jkpdi2"
   }
  },
  {
@@ -81284,8 +81528,8 @@
   "repo": "kidd/org-gcal.el",
   "unstable": {
    "version": [
-    20221119,
-    0
+    20221212,
+    1817
    ],
    "deps": [
     "aio",
@@ -81296,14 +81540,14 @@
     "request",
     "request-deferred"
    ],
-   "commit": "86faad251d3109a900661d40001f214cf51bc635",
-   "sha256": "1ygl4c6x7h1wlwhh92b75wiqf5hkmi3q5j4q9klvicn2hb1hfgaa"
+   "commit": "9bb3720525ad1c45823abab8ce910dd1225e7dcd",
+   "sha256": "0b7i1xc21vsjcvbkakkgzhidnypc5anmb9mdkh9mab09d7kxkbc7"
   },
   "stable": {
    "version": [
     0,
     4,
-    0
+    2
    ],
    "deps": [
     "aio",
@@ -81314,8 +81558,8 @@
     "request",
     "request-deferred"
    ],
-   "commit": "86faad251d3109a900661d40001f214cf51bc635",
-   "sha256": "1ygl4c6x7h1wlwhh92b75wiqf5hkmi3q5j4q9klvicn2hb1hfgaa"
+   "commit": "3cc48a989ac859a97d25964c28874317a6e1672a",
+   "sha256": "11whjprc6h7knapjg29wz85mw338mvmyjwcmdai65m25pplxr25i"
   }
  },
  {
@@ -81620,8 +81864,8 @@
  },
  {
   "ename": "org-iv",
-  "commit": "e7db0c34f0f6fb9c3b9e581a74304cc9a26ed342",
-  "sha256": "1akhabp6mdw1h7zms6ahlfvwizl07fwsizwxpdzi4viggfccsfwx",
+  "commit": "56c38111ad4b7e9f015122ff3151e15cfefff274",
+  "sha256": "1nphccwfl87yz72vj7xf8g4xn8zp7m9p8a35bi7cjz89hk5whx2b",
   "fetcher": "github",
   "repo": "kuangdash/org-iv",
   "unstable": {
@@ -81680,14 +81924,14 @@
   "repo": "bastibe/org-journal",
   "unstable": {
    "version": [
-    20220920,
-    1514
+    20221209,
+    2122
    ],
    "deps": [
     "org"
    ],
-   "commit": "1ea9e3b672ed384922ede6af96598446f3691873",
-   "sha256": "0qkdy6vf9pallr21hz9blj1ac08i5q832rz9fr0gajizadf4g3b1"
+   "commit": "9c1e60a91d1497df94bc3d183276395295e7815b",
+   "sha256": "13apymxb5a2ppc3j3s49gb210wap0a25q7d96c821iy92wvwmfn6"
   },
   "stable": {
    "version": [
@@ -81827,20 +82071,20 @@
  },
  {
   "ename": "org-link-beautify",
-  "commit": "acd9bcc86c90e507fcd76f16e7ab57d64114f8b4",
-  "sha256": "1k1rczs3w3cxh9fryd1qr1dnr5v2hhxad1vcyjrqvyqpbm1dqnlh",
+  "commit": "2cbc9e1af903ffc900be7ec0ed1050ae9ad81011",
+  "sha256": "1h4ppxc9giii3rg5hvpf2dm4c9w0wwd56ivmqyx0q4b9fi69lswa",
   "fetcher": "git",
   "url": "https://repo.or.cz/org-link-beautify.git",
   "unstable": {
    "version": [
-    20221117,
-    1124
+    20221209,
+    420
    ],
    "deps": [
     "all-the-icons"
    ],
-   "commit": "f4d9c343c75dc0bbda5375d5315cdee8c819a61e",
-   "sha256": "0vxw5f8fcx6n6gkmzxh0vd0gmpzjaczsa3a9ig1hxz6zw46q1vzi"
+   "commit": "098684c0fd8b9c9d940122faf96f62f579d98699",
+   "sha256": "0r0whjkwm5vdaargax7shrx91nvdsw2ma6ims0qd2psrs7x9wnav"
   }
  },
  {
@@ -82080,19 +82324,19 @@
   "repo": "minad/org-modern",
   "unstable": {
    "version": [
-    20221020,
-    749
+    20221209,
+    1941
    ],
-   "commit": "59b2e3c94756b4e37b2cf7b9f81028c6d4758672",
-   "sha256": "1n5csrj560crc66iqpfsx60055cgzh817v169s6jqkqzrzdigzvy"
+   "commit": "067f9319d67b1170d46a394e039537bb9cb413e3",
+   "sha256": "0gpnnm8kxxvznpn6ivkjpjvlm7b789b4idiw7d48414mfhphksiz"
   },
   "stable": {
    "version": [
     0,
-    5
+    6
    ],
-   "commit": "ed9d67d00f26148019acd67b4aac0e26360a33b1",
-   "sha256": "1gny2p3w6ck5sarv6vap2y1lj6h9qaxbh7r7bzszb9qj8rhapk6q"
+   "commit": "e87ca8a9ec45fcfa2556028aa9feffb7bc3aecee",
+   "sha256": "03zpwb475rpbhq1s6101clj0j9mcxdg033clvvybp0p7hm4inwaz"
   }
  },
  {
@@ -82126,6 +82370,24 @@
    "sha256": "1h514knqys20nv9qknxdl5y6rgmyymyr42i07dar8hln9vj0ywqm"
   }
  },
+ {
+  "ename": "org-mpv-notes",
+  "commit": "65be49ab5f7680f4b65b657d62c4de337425484e",
+  "sha256": "0rd91dc19b38q0s4vgsa0habg1par395b8kwyv4qb1vl64f7zblp",
+  "fetcher": "github",
+  "repo": "bpanthi977/org-mpv-notes",
+  "unstable": {
+   "version": [
+    20221202,
+    1657
+   ],
+   "deps": [
+    "mpv"
+   ],
+   "commit": "8c123996044cfb87101da6c5f16634188f019cca",
+   "sha256": "1nr4n74c5l2azgyv3w828g6n8p3bjfrs8s6b37j87v9vscc24mic"
+  }
+ },
  {
   "ename": "org-mru-clock",
   "commit": "b36bf1c1faa4d7e38254416a293e56af96214136",
@@ -82401,8 +82663,8 @@
  },
  {
   "ename": "org-page",
-  "commit": "80c4f9e9f3e398dd6d230068ae2a42b060bd84cd",
-  "sha256": "0pf7rjdaiz9y1kr8sc3bb2bz3bzmd4msziya5h4cfkmzx6pq8a3n",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0a3ijqaiw6m8sbf3hpzfnbsgfv8ian71jfqi1a5i22phk8w86zv6",
   "fetcher": "github",
   "repo": "emacsorphanage/org-page",
   "unstable": {
@@ -82664,8 +82926,8 @@
  },
  {
   "ename": "org-projectile-helm",
-  "commit": "6760daac1ef9d9d7ba07e2fc9668873020f901f1",
-  "sha256": "0x79j5yr9wsgzjf1dpp7d4xiji8hgyhr79vb973an5z2r02vnaf4",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1zs3f4g5pn2l1gz1yfbbldm6d8ypzn8581ppgzbw3mvhcxxz23bj",
   "fetcher": "github",
   "repo": "IvanMalison/org-projectile",
   "unstable": {
@@ -82728,8 +82990,8 @@
   "repo": "alphapapa/org-ql",
   "unstable": {
    "version": [
-    20221007,
-    2334
+    20221210,
+    233
    ],
    "deps": [
     "dash",
@@ -82743,8 +83005,8 @@
     "transient",
     "ts"
    ],
-   "commit": "5f70636556bffca92d8ef8297ba3002a4ab5b52d",
-   "sha256": "1fyqsl8ybx3x413p04cywzj0gdwwpidqw1ja2433ij21vvmph1vj"
+   "commit": "d253b123cf5bf869857ef978e40e2d42c2d301f4",
+   "sha256": "1nh5hn58i1ypbnkkfki61bgw82zb26v3gqszw1jvh0ab133drzqp"
   },
   "stable": {
    "version": [
@@ -82991,25 +83253,26 @@
   "repo": "m-cat/org-recur",
   "unstable": {
    "version": [
-    20211007,
-    238
+    20221213,
+    1339
    ],
    "deps": [
     "org"
    ],
-   "commit": "093c1726ffe4358d60fbb97c1bcf01b785827098",
-   "sha256": "004g7av1dx3i25lr0r33dd2ch4i9r5mcgjh7gjm6rj6nbyh1gqhb"
+   "commit": "ca343791d91a20b0970a579285c6cc271057ce38",
+   "sha256": "0y7bz2n3qwcy1yzgzwiw18halk28nv03xys9kmcc71g6mk45blfg"
   },
   "stable": {
    "version": [
     1,
-    3
+    3,
+    1
    ],
    "deps": [
     "org"
    ],
-   "commit": "093c1726ffe4358d60fbb97c1bcf01b785827098",
-   "sha256": "004g7av1dx3i25lr0r33dd2ch4i9r5mcgjh7gjm6rj6nbyh1gqhb"
+   "commit": "ca343791d91a20b0970a579285c6cc271057ce38",
+   "sha256": "0y7bz2n3qwcy1yzgzwiw18halk28nv03xys9kmcc71g6mk45blfg"
   }
  },
  {
@@ -83035,8 +83298,8 @@
   "repo": "jkitchin/org-ref",
   "unstable": {
    "version": [
-    20221015,
-    1308
+    20221129,
+    1925
    ],
    "deps": [
     "avy",
@@ -83051,8 +83314,8 @@
     "parsebib",
     "s"
    ],
-   "commit": "25fddfc5c4d700cba4600ae114a8c12603ae1649",
-   "sha256": "01rd5acrn7s5ihqzh1fqzciflj1mhdqcgykqfiwcsrm31kmzwm83"
+   "commit": "26735e914f09559c7b9753462a596e62595b135e",
+   "sha256": "07y3qhpj84w4q7s4bi20vfahh7269mzihqmja9v8xgpar6vzi8xz"
   },
   "stable": {
    "version": [
@@ -83128,28 +83391,28 @@
   "repo": "akirak/org-reverse-datetree",
   "unstable": {
    "version": [
-    20221119,
-    1134
+    20221203,
+    259
    ],
    "deps": [
     "dash",
     "org"
    ],
-   "commit": "b6d6b7179019e87b13dfdfeef28037821ed4d01f",
-   "sha256": "0yibkc1mh8z15lpjws92d71d8vxr6svcbdnlxi9rpr1c108vqqkg"
+   "commit": "fca95cd22ed29653f3217034c71ec0ab0a7c7734",
+   "sha256": "15jymjfdsmbcr5l03c605kbi68afcnwandhpgkcn912add9iqczr"
   },
   "stable": {
    "version": [
     0,
     4,
-    1
+    2
    ],
    "deps": [
     "dash",
     "org"
    ],
-   "commit": "f1fcb0c6391f8e38c94a18f7c2a19124196e4862",
-   "sha256": "07yv157ci814ndzwrynmys80w5iiq9k43qvv4hajn5x7c467vm97"
+   "commit": "6e5240f54423a3b98167e2fb7bbe51a1f15b7f75",
+   "sha256": "09xvkw2h7i702wr4k5zqcd91sc4jwqzawwqsxf13qiwdm4kfxfk8"
   }
  },
  {
@@ -83199,8 +83462,8 @@
   "repo": "org-roam/org-roam",
   "unstable": {
    "version": [
-    20220908,
-    1625
+    20221205,
+    355
    ],
    "deps": [
     "dash",
@@ -83209,8 +83472,8 @@
     "magit-section",
     "org"
    ],
-   "commit": "d95d25615e69e7cc847641800c1886366336c97e",
-   "sha256": "0k9wfmjpkzbzsqd4npn8vxs0xch42glnmmh28a55rzkyc2bh8n1r"
+   "commit": "f9228ce31969cab9ca46ad4890e82e2ea7de3738",
+   "sha256": "01843hsvlmkgg2wrwvx1xqwmhscvzwdgr5al37glwazf8f8dad0a"
   },
   "stable": {
    "version": [
@@ -83614,11 +83877,11 @@
   "repo": "bastibe/org-static-blog",
   "unstable": {
    "version": [
-    20221024,
-    605
+    20221212,
+    1051
    ],
-   "commit": "f830e027986df120be4f199f4f36b8f2948f3247",
-   "sha256": "1vz9zjwk3m03yvx28p14jx0a075wc2b11xilldsaqvq8srijim16"
+   "commit": "b3b591742efa2f863f6bfa528fb9307485f886ed",
+   "sha256": "0bwhjr3igd151jv96m5bpyji2dybw3rvcmvz7kayz8a6nggx1z9m"
   },
   "stable": {
    "version": [
@@ -83854,15 +84117,15 @@
   "url": "https://repo.or.cz/org-tag-beautify.git",
   "unstable": {
    "version": [
-    20221031,
-    326
+    20221211,
+    941
    ],
    "deps": [
     "all-the-icons",
     "org-pretty-tags"
    ],
-   "commit": "1c0600d10e513aebd6a991d0acde9ccea4122909",
-   "sha256": "1gkc3d6xgaimlxcw3bw2zgyi290z379vlqm0md8lc1jzay7xzls7"
+   "commit": "5eb75d86c143c1801c71b54fe0da832affc3adc3",
+   "sha256": "17hq54v6f1b4cbjf9dsxq7f72ls5bal8lmhfjd27kkbhj2h5ky1w"
   }
  },
  {
@@ -83916,8 +84179,8 @@
  },
  {
   "ename": "org-tfl",
-  "commit": "d9e97f2fee577c7e3fb42e4ca9d4f422c8907faf",
-  "sha256": "1rqmmw0222vbxfn5wxq9ni2j813x92lpv99jjszqjvgnf2rkhjhf",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "05rxa0anf1kv2akidjdvdr1kkzah37ji3ywxfxkzvx2dkjb3by1i",
   "fetcher": "github",
   "repo": "storax/org-tfl",
   "unstable": {
@@ -84335,11 +84598,11 @@
   "repo": "amno1/org-view-mode",
   "unstable": {
    "version": [
-    20220218,
-    2106
+    20221208,
+    327
    ],
-   "commit": "7061ae94d20b6a047f424f35dc3d229824bfd60f",
-   "sha256": "1vbcx61qrplcmvara8y1nssdkxwzrqln7i5nlba0rl9b4prhwkia"
+   "commit": "014f96acb7093ffae93c62aabff750e63c3babc5",
+   "sha256": "1m9jv6nssf2nqkav8nx1748wwc8i5338bc2brxlqajcy4dcz3fbg"
   }
  },
  {
@@ -84427,16 +84690,16 @@
   "repo": "akhramov/org-wild-notifier.el",
   "unstable": {
    "version": [
-    20221107,
-    1009
+    20221202,
+    932
    ],
    "deps": [
     "alert",
     "async",
     "dash"
    ],
-   "commit": "544df8a78090411479495494f9de724c350649ac",
-   "sha256": "1xwx3q18kl5za2qzq596v1ibhggnrmn7b3r8sd77c7kffjd8k6ib"
+   "commit": "9a503675a0b33decadca4eb2e52ac5b6bc8d3efb",
+   "sha256": "186vn0y2f2vhqkz3x1785ixyznkqhdlf9axd2ad4kdr34ri4j4na"
   },
   "stable": {
    "version": [
@@ -84799,16 +85062,16 @@
   "repo": "magit/orgit",
   "unstable": {
    "version": [
-    20220425,
-    1157
+    20221127,
+    2228
    ],
    "deps": [
     "compat",
     "magit",
     "org"
    ],
-   "commit": "6dc4d4bfffd6c11550952203a51346b13e120165",
-   "sha256": "1xpkwp3qk2jr1rphrcxdmld498prh3cds12y2a9cln27yfg8lkql"
+   "commit": "ae5252fd47dd49a908d257fb59e9e8f53c5aad08",
+   "sha256": "035gwhx78ckf9incz4bbvj33pnscfc72vsavj4ds5pbq150r2g3c"
   },
   "stable": {
    "version": [
@@ -84832,8 +85095,8 @@
   "repo": "magit/orgit-forge",
   "unstable": {
    "version": [
-    20220422,
-    1625
+    20221127,
+    2228
    ],
    "deps": [
     "compat",
@@ -84842,8 +85105,8 @@
     "org",
     "orgit"
    ],
-   "commit": "0ffae0b325824372e5e6b1451e5e863e170cdef3",
-   "sha256": "0cbxz5hsyyl8p9zzgi9kinr0x9hjmwdj9fc5flw3c1ir8gwvmcrp"
+   "commit": "198caef15ba2ebff010eaa03f14402e17e021a13",
+   "sha256": "07g59m246ry4wv9qfa5sjgk07dz2y0b25ph12lngf2yf5j6qh0ah"
   },
   "stable": {
    "version": [
@@ -85121,8 +85384,8 @@
  },
  {
   "ename": "osa",
-  "commit": "df18def95ae792387da2e21f1050cfc25af772fb",
-  "sha256": "1knzkwvdq9wwy2x7kgl1nf0p564247l2y82ms77r0j5vfqhsfd9s",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1kdhrslsjcdndbi1cf4r53zj4imd0zw2a5ishw3xf0x0rfda2b9m",
   "fetcher": "github",
   "repo": "atomontage/osa",
   "unstable": {
@@ -85136,8 +85399,8 @@
  },
  {
   "ename": "osa-chrome",
-  "commit": "b9c83566892095706033869da370a12e8eccc590",
-  "sha256": "1spihfihcd5iblsl1xp19ayk65mn9ik32jlqn2pg15jwhyfmvyfs",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0ha4n12298p9splvvc2j6g9l19wp7mxshhs5y28hwjyfscasxfpw",
   "fetcher": "github",
   "repo": "atomontage/osa-chrome",
   "unstable": {
@@ -85160,11 +85423,11 @@
   "repo": "minad/osm",
   "unstable": {
    "version": [
-    20221021,
-    1152
+    20221206,
+    140
    ],
-   "commit": "5b24ed076c9998be627c19549d403d5b219b7b28",
-   "sha256": "1c0wymsrfdjsapwyhkp1a497hw96pkps7j5fkf0rd2sp9c4fln7y"
+   "commit": "9f717ca40efc3f05ed9cafd4589baa887559edb5",
+   "sha256": "1g0k88cfbnz393b0924mwjyiwjk5mgy7bsvighm4757plasl586m"
   },
   "stable": {
    "version": [
@@ -85299,8 +85562,8 @@
  },
  {
   "ename": "osx-org-clock-menubar",
-  "commit": "cade09308a6b8c998800f2ad2592ad6ea79f65ca",
-  "sha256": "1y5qxslxl0d93f387nyj8zngz5nh1p4rzdfx0lnbvya6shfaxaf6",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "018g269qp9qv0ddxdhmmk7p4d5i9c800zg7h0gsvbym7kphqz05m",
   "fetcher": "github",
   "repo": "jordonbiondo/osx-org-clock-menubar",
   "unstable": {
@@ -85424,16 +85687,16 @@
   "repo": "Titan-C/cardano.el",
   "unstable": {
    "version": [
-    20220810,
-    1617
+    20221210,
+    1155
    ],
    "deps": [
     "bech32",
     "cbor",
     "dash"
    ],
-   "commit": "5e1bf8b8ffa4c75bece7a93feab9858f0e7d676e",
-   "sha256": "0n2zf8pqaylrjy9w2qdir9hch7zhmrkcxnajnrbjswn1cwk8l2mm"
+   "commit": "587d6d740d15b5721d5a24b40e8bd3382f97a548",
+   "sha256": "1gwbv8pfh3wf6jx4zx374pw0v9n6jjy7gr9k8zyrqrf5zhrnfcy5"
   }
  },
  {
@@ -86312,11 +86575,11 @@
   "repo": "0x60df/ox-qmd",
   "unstable": {
    "version": [
-    20210826,
-    1425
+    20221127,
+    702
    ],
-   "commit": "8a6e14416ba8865bb6e254754fefd8570b4ff403",
-   "sha256": "0sf9v0nzq97k3mv5mp5hkl866bl7cfia0rbkx59yl9g1fslpk218"
+   "commit": "026e4bd227589b3500294a56c2eca43b3405f992",
+   "sha256": "0s0wnssc2ky4w7hjp3s4c8acw8c1g6rx356ddzx8ih8f8khl868q"
   }
  },
  {
@@ -86356,14 +86619,14 @@
   "repo": "yjwen/org-reveal",
   "unstable": {
    "version": [
-    20220627,
-    1539
+    20221127,
+    814
    ],
    "deps": [
     "org"
    ],
-   "commit": "8567d2b1118bde343980b878af9a38f14d85ffcd",
-   "sha256": "0prxa7rijhxha3z4y1vyy7y0pr8wzavj7gq1aqaw42rvlpnbdv84"
+   "commit": "f55c851bf6aeb1bb2a7f6cf0f2b7bd0e79c4a5a0",
+   "sha256": "1ck8v9qwk434w4ib9bmlmpqmiv8k1is5bcr5h7pnswgmgma68dka"
   }
  },
  {
@@ -86459,14 +86722,14 @@
   "repo": "lorniu/ox-spectacle",
   "unstable": {
    "version": [
-    20181211,
-    953
+    20221213,
+    1454
    ],
    "deps": [
     "org"
    ],
-   "commit": "9d3ec9a6326289074d8620e97d65e3105307ff51",
-   "sha256": "1gm8wwpsq10cfppzl104g3x2g9bha1209p2n8mj9azv71b9mszqx"
+   "commit": "15fca34fa5ddf6bcd5c9549e7ae7c6711c0d74b8",
+   "sha256": "152qrqlhp1k83359hapy410w1an35paycajhw2y1d8ms2x76j4l8"
   }
  },
  {
@@ -86832,11 +87095,11 @@
   "repo": "melpa/package-build",
   "unstable": {
    "version": [
-    20221113,
-    1600
+    20221127,
+    2229
    ],
-   "commit": "9190f3d21b7cd1c0e7c26f4c1cf6b4a07f7ab8fa",
-   "sha256": "02r5bs5ifm95j0lcdkaqkn77wdwvdmd2f6r6b4b5ynyx3rlp9003"
+   "commit": "c975d4fc3b8cbb261ca177af853927250ca19282",
+   "sha256": "1f6hznaajzp7bzdgizh7a1006y8by4sayfw8hxb5m0s17g4d4m7k"
   },
   "stable": {
    "version": [
@@ -86999,29 +87262,32 @@
  },
  {
   "ename": "packed",
-  "commit": "ad320d60e2c95881f31628c19ad3b9ece7e3d165",
-  "sha256": "19bqa1j2g453gk9h0k4pvi1mgpyx9f9rh7ang28sq13hzd9c8mjb",
+  "commit": "f7cc44a1b339829cf7ee9b0cb4b2f113befd2c0d",
+  "sha256": "166s0kff4jn38xi1ygcalpqd90y124zscjvf5szqwxyjrrpqhdx8",
   "fetcher": "github",
-  "repo": "emacscollective/packed",
+  "repo": "emacsorphanage/packed",
   "unstable": {
    "version": [
-    20220422,
-    1626
+    20221130,
+    2228
    ],
    "deps": [
     "compat"
    ],
-   "commit": "2d4ed03032b3ddc008182f48bd3b81dbda0cbefc",
-   "sha256": "0fchl8gkh8x6mj787gbnclb2y0h6szaw5b0sfbxyydn4pgmm699j"
+   "commit": "169064f7acfe198cc7dd43d02518b773691e1314",
+   "sha256": "1y3dbyaxr5smw9zxvy0cgfcg1i3ciq7r40njf8dkra4080ibxdnx"
   },
   "stable": {
    "version": [
     3,
-    0,
-    4
+    1,
+    0
+   ],
+   "deps": [
+    "compat"
    ],
-   "commit": "51f22a68e23b87626d162c58a0afbc21ad22f210",
-   "sha256": "1gpv2vaci0m48fzn0sy7iwl1mnkkqc30bf05jjrqlpn9kpbjyf1p"
+   "commit": "c0d075fa02424b39bd5a3492167f914b8522f686",
+   "sha256": "0i2j5yk6xhv4rh3317f241y9llwf4wk18a6a4lkqrvbjpvi9yvn0"
   }
  },
  {
@@ -87306,15 +87572,15 @@
   "repo": "joostkremers/pandoc-mode",
   "unstable": {
    "version": [
-    20220907,
-    2117
+    20221128,
+    2034
    ],
    "deps": [
     "dash",
     "hydra"
    ],
-   "commit": "0e1a50717599e813e2b872f2af9f40b2272793fd",
-   "sha256": "1qjwpxjnqnf0pxmsdqwpa7wxs173mivdj4prahjpykknvb0v7z36"
+   "commit": "8f955abec9c1d75acd9b03389b90a276ec4e2137",
+   "sha256": "0jpjd3vhwc85vrp050qr7gmxm661m248pv3mndjq5w6z4862annm"
   },
   "stable": {
    "version": [
@@ -87425,20 +87691,20 @@
  },
  {
   "ename": "parchment-theme",
-  "commit": "f2302f512053b22e5abbd6a654cf94e4d5c7f5ca",
-  "sha256": "1dkl1f0zmnkw8xd89m5kd42rk4pg6a6wnm52g4p1b4yqqq27h6zm",
-  "fetcher": "github",
+  "commit": "cb6cf7e2af2800ad0e295db6116a63009ba8eea0",
+  "sha256": "0f2h41rj96779pbfd78j9pcq5byv328j1wdcmhr1khkqhzflvzsg",
+  "fetcher": "gitlab",
   "repo": "ajgrf/parchment",
   "unstable": {
    "version": [
-    20200910,
-    2310
+    20221206,
+    1541
    ],
    "deps": [
     "autothemer"
    ],
-   "commit": "95e8248edbdb01fedc7db4472bcce90d2d872106",
-   "sha256": "13rcajw03sbddks5wgzznvrz7ibd7m0jx8mcw1amfk97ghs57h7s"
+   "commit": "07c9887be6e7d94a8546db625c7d62c54d2e5923",
+   "sha256": "0hr2dmxz7iv2vd7x17ndx4j7hzl52j46x6gnx8m2mnwviipgriq1"
   },
   "stable": {
    "version": [
@@ -87461,18 +87727,18 @@
   "url": "https://mumble.net/~campbell/git/paredit.git",
   "unstable": {
    "version": [
-    20220709,
-    916
+    20221127,
+    1452
    ],
-   "commit": "42500e5d450c88a3b249b548be447577d8549b17",
-   "sha256": "1phyyqnmdjxyx60k6ngyypgc9bl723sj1s1ws19h2pnpycr3ymhd"
+   "commit": "d700549d8aad684f1fabcfff565a9ad8b468199b",
+   "sha256": "0lx0l07psdm4dypvfadgdsx2wsjd7xpsdlagfbr7jr2nbgjkxzy7"
   },
   "stable": {
    "version": [
-    24
+    26
    ],
-   "commit": "82bb75ceb2ddc272d6618d94874b7fc13181a409",
-   "sha256": "13wzz5fahbz5svc4ql3ajzzpd1fv0ynwpa5widklbcp5yqncv1vm"
+   "commit": "72cc1f6055321a53021186b86d2f825167b81478",
+   "sha256": "1hwl2jhv1fhsdrspfhprq77n763i4zsj350q024ajy0m2kaql6ws"
   }
  },
  {
@@ -87545,14 +87811,14 @@
   "repo": "tarsius/paren-face",
   "unstable": {
    "version": [
-    20220422,
-    1627
+    20221126,
+    2342
    ],
    "deps": [
     "compat"
    ],
-   "commit": "7117d73a4d006be8a1e6730bb167d691e284c78b",
-   "sha256": "06xx3bx6fv41iz82d60civlvrimnyy08i0498wklvmnjw050b1bm"
+   "commit": "bf741a6038a2554abf98d31e658421c33f8bf7a4",
+   "sha256": "01vr3bk7ffhwihz02g7dvh9n2c22x1nn2mdk84k0nhlrbb91lgy0"
   },
   "stable": {
    "version": [
@@ -87595,11 +87861,11 @@
   "repo": "justinbarclay/parinfer-rust-mode",
   "unstable": {
    "version": [
-    20210413,
-    2
+    20221209,
+    1619
    ],
-   "commit": "c2c1bbec6cc7dad4f546868aa07609b8d58a78f8",
-   "sha256": "0az4qp118vsqzgsl87wgszzq91qzqkpabifd8qrr2li3sizsn049"
+   "commit": "398f3dc4d17c277a4bf9b883cc534f13f2611828",
+   "sha256": "1dd9n9qy1crbza55gjc63mpakrq2a734q23imyr5im4nqnzn5z5p"
   },
   "stable": {
    "version": [
@@ -87845,26 +88111,26 @@
   "repo": "pjones/passmm",
   "unstable": {
    "version": [
-    20210109,
-    8
+    20221204,
+    1927
    ],
    "deps": [
     "password-store"
    ],
-   "commit": "d78d1bf4f397180d2256248df589f33aafb4c8b4",
-   "sha256": "0r2nj2p6kx40lhmsv06xsyylj5b9lqji32rc4ipr1biaai52w2b6"
+   "commit": "66691e301dff476eaff7c6e817ed9df96d4404c8",
+   "sha256": "1rk0yrjdkhvqms137rlfryfmlyzkavs2m5qmdx644l7w4v86jd2n"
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
     "password-store"
    ],
-   "commit": "b25a92048c788a8477cc5ffe14c0c4a4df19d79a",
-   "sha256": "1jg2rs010fmw10ld0bfl6x7af3v9yqfy9ga5ixmam3qpilc8c4fw"
+   "commit": "66691e301dff476eaff7c6e817ed9df96d4404c8",
+   "sha256": "1rk0yrjdkhvqms137rlfryfmlyzkavs2m5qmdx644l7w4v86jd2n"
   }
  },
  {
@@ -88279,8 +88545,8 @@
  },
  {
   "ename": "pcmpl-git",
-  "commit": "6a51c16bed8d0a2fecad0ae9580d58cd44cc8930",
-  "sha256": "12y9pg1g4i1ghnjvgfdpa6p84h4bcqrr23y9bazwl9n6aj20cmxk",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "078ajwsalirr9xkqfbbbmc5z3fdh9n5jckc6z7r90g899cxwcyzz",
   "fetcher": "github",
   "repo": "leoliu/pcmpl-git-el",
   "unstable": {
@@ -88444,29 +88710,28 @@
   "repo": "vedang/pdf-tools",
   "unstable": {
    "version": [
-    20221007,
-    1404
+    20221202,
+    1104
    ],
    "deps": [
     "let-alist",
-    "nadvice",
     "tablist"
    ],
-   "commit": "d6980bc3273e1cf1a73feee6bb523d1568405685",
-   "sha256": "1a0l76k183fmkd7wjw86lf0mwcvkvd0gsyyh3p49z56094srxjar"
+   "commit": "b8079e4ebc2936f9772657332d50936350a65825",
+   "sha256": "1w6k028mzcs1cfn2rr85pycy2026kxvl18qkwn2l85k9d7hmvqlp"
   },
   "stable": {
    "version": [
+    1,
     0,
-    91
+    0
    ],
    "deps": [
     "let-alist",
-    "nadvice",
     "tablist"
    ],
-   "commit": "2f5a1b939369657eb56d4cfa4bdf0b5c11aacb1d",
-   "sha256": "07ixspgn4s1jg66w7m2f3sh43giakz9srhp7rpw389z32g57i1rx"
+   "commit": "1885cefc24883c220cdd4acafdf1d14f290a6979",
+   "sha256": "1idazz46zx2q84di4p73770l4bcnai2a03q95psg827ykdnmjwij"
   }
  },
  {
@@ -89053,19 +89318,19 @@
   "repo": "emarsden/pg-el",
   "unstable": {
    "version": [
-    20221111,
-    756
+    20221210,
+    1215
    ],
-   "commit": "3e79c965063bc15d1e2ed9a1c152ba603b84e68a",
-   "sha256": "1g3qh1xvdri2vp652jzihzvfnn39wbpy79sscaav09lkbc4phgb5"
+   "commit": "f91d546a35ed3479cdb656b17525285e11565892",
+   "sha256": "0a38rvl5rwfb77p4xxmjhrs6s67pfkzjfm0pdxvf0b6xh7h404kh"
   },
   "stable": {
    "version": [
     0,
-    16
+    20
    ],
-   "commit": "11f27360086f27936401e1f4b196f73dbd11d880",
-   "sha256": "1jdnslpgdm16klaga02p33g7c8bjzg164kxz3jd7gs5v9gqa6ppz"
+   "commit": "f91d546a35ed3479cdb656b17525285e11565892",
+   "sha256": "0a38rvl5rwfb77p4xxmjhrs6s67pfkzjfm0pdxvf0b6xh7h404kh"
   }
  },
  {
@@ -89085,8 +89350,8 @@
  },
  {
   "ename": "ph",
-  "commit": "f62ca074ca2df780ab32aac50b2b828ee6a9934c",
-  "sha256": "0azx4cpfdn01yrqyn0q1gg9z7w0h0rn7zl39v3dx6yidd76ysh0l",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0xrg7d1mqgvv3s0l4biyyccn3bj1khs496rdwih91bazs634g2y4",
   "fetcher": "github",
   "repo": "gromnitsky/ph",
   "unstable": {
@@ -89398,8 +89663,8 @@
  },
  {
   "ename": "php-eldoc",
-  "commit": "7af452f42847a947e87edd6aa559f807d08920c1",
-  "sha256": "1q5fkl8crqrgxik2mxbkqv10qnqhqrazd66rgfw797s3jcchv58j",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "14kgydh5vm5kqsigs6z9bnkzjh53syq4a43j9gdkbvsisibjl5iq",
   "fetcher": "github",
   "repo": "sabof/php-eldoc",
   "unstable": {
@@ -89734,8 +89999,8 @@
  },
  {
   "ename": "pig-snippets",
-  "commit": "a0d7c07d28e2f229b281201a781ebaceed6465ed",
-  "sha256": "1sqi0a2dsqgmabkrncxiyrhibyryyy25d11b15ybhlngd05wqbx2",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1g983r0jj7ziysdsxv94ikdncpagdl16a23xzshlvrx4qyfyl4pn",
   "fetcher": "github",
   "repo": "motus/pig-mode",
   "unstable": {
@@ -89895,8 +90160,8 @@
  },
  {
   "ename": "pinot",
-  "commit": "f75cd89811b4bb668c1e7a93246b93fbcf5d9c47",
-  "sha256": "1kjzq02pddnkia637xz2mnjjyglyh6qzragnf7nnxbw9ayiim58i",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0gw6xzaw60vp89jk035pvl7k13w9anvf371wrpxp49y49bg4qjy1",
   "fetcher": "github",
   "repo": "tkf/emacs-pinot-search",
   "unstable": {
@@ -90418,10 +90683,10 @@
  },
  {
   "ename": "playerctl",
-  "commit": "6db0d82c2eef7c5bef5f9f2c15969da4c404b62d",
-  "sha256": "1pix3hcsg6ymzajiixwcq4v3clvadpkl0rhplkhachv6wmci327x",
+  "commit": "d866d72f544ca6833b142ec2731afec142952ddc",
+  "sha256": "0nvd3290lbw8c6r3z5famyl47pzlg3iz7rpndv8hs0mb54q8mpz0",
   "fetcher": "github",
-  "repo": "thomasluquet/playerctl.el",
+  "repo": "thomas-louvigne/playerctl.el",
   "unstable": {
    "version": [
     20220714,
@@ -90511,11 +90776,11 @@
   "repo": "flexibeast/plisp-mode",
   "unstable": {
    "version": [
-    20200427,
-    405
+    20221130,
+    524
    ],
-   "commit": "59e682d77569b04e9fc80af9c4b05e4a997dbcec",
-   "sha256": "10v9j7sv5q9ywq8bdj2g1j262ggsy3hwqybn6rnrcim5v1f7a51r"
+   "commit": "3a0ec9741ae7ca67852022c6fa85519fcb4b69ba",
+   "sha256": "1lfn6bylpsam2la8r1k0gb3aik1fbbvpln37zc0hmdj3k0w4clci"
   }
  },
  {
@@ -91384,8 +91649,8 @@
  },
  {
   "ename": "pony-mode",
-  "commit": "a1fd64317610fb6ef5b14e8bf15e727680d5ff09",
-  "sha256": "1hgiryhpxv30bjlgv9pywzqn2ypimwzdhx03znqvn56zrwn1frnl",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0yzkin6akmdmwdyjsc65clj40j8m8vwzgzkpcx3i3p2pg0d8nlxh",
   "fetcher": "github",
   "repo": "davidmiller/pony-mode",
   "unstable": {
@@ -91791,11 +92056,11 @@
   "repo": "tumashu/posframe",
   "unstable": {
    "version": [
-    20221118,
-    614
+    20221213,
+    842
    ],
-   "commit": "48b7130ca3b5c98bdb21bf99b64a3536acf2b0eb",
-   "sha256": "1v8jkrgfkj2a08m82dz7vrlyjw3wrk3nd33wi4c166agssznlmih"
+   "commit": "219dc8f35b7a2cd8f313777a349e0abdbd2e1dff",
+   "sha256": "0bvgrk52801l0v9ca5jhxvbgx2q31m1h17gas25cr7p4lkrg6hdp"
   },
   "stable": {
    "version": [
@@ -92216,8 +92481,8 @@
  },
  {
   "ename": "prettier",
-  "commit": "e9992d6d5ed3bd677976262d8a887e5c0a4f4914",
-  "sha256": "07zhjbb40jl6xkfdzavqg33z17z8s4nyrv3qjh8c0m3si8abh6zb",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1b6kmx72c19l1z74lbs3k0w4yj20xq8692mc4hnkz0hivwb6f3fy",
   "fetcher": "github",
   "repo": "jscheid/prettier.el",
   "unstable": {
@@ -92917,20 +93182,20 @@
   "repo": "bbatsov/projectile",
   "unstable": {
    "version": [
-    20221118,
-    1035
+    20221122,
+    2032
    ],
-   "commit": "5703797bb2a400e962479e670086aca4241a77b7",
-   "sha256": "0xm6792q1z90mjmxrp54vw2yh34hzxisdxz5dl5df78ckkgbxsww"
+   "commit": "14beeaee7a77601aee4d4982811f6a27f696403c",
+   "sha256": "0ybd41iss8vd56qv6czpxqq7a99s4h7i3a2r4khy4rf5blj5zdqi"
   },
   "stable": {
    "version": [
     2,
-    6,
+    7,
     0
    ],
-   "commit": "e3bae8c91bb69c501dcc2e74f9ea14e89cf0a09c",
-   "sha256": "0xs52fv4scb6389fzd0mp1qjh695z3b7n7116bb0mn50kjws6447"
+   "commit": "14beeaee7a77601aee4d4982811f6a27f696403c",
+   "sha256": "0ybd41iss8vd56qv6czpxqq7a99s4h7i3a2r4khy4rf5blj5zdqi"
   }
  },
  {
@@ -93218,8 +93483,8 @@
  },
  {
   "ename": "projmake-mode",
-  "commit": "df23138073d2416fa6522beca86b7a62eb4d42e3",
-  "sha256": "192gvmhcz1anl80hpmcjwwd08dljyrap9sk6qj0y85mcnaafm882",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1hsw13lpnwxdi4h1vwd9inkv6fakx5f5s24hfqk276cnmjf53ms4",
   "fetcher": "github",
   "repo": "ericbmerritt/projmake-mode",
   "unstable": {
@@ -93323,11 +93588,11 @@
   "repo": "ProofGeneral/PG",
   "unstable": {
    "version": [
-    20220930,
-    1309
+    20221130,
+    946
    ],
-   "commit": "ef18ee4d6ffa160fe563307561f2cad12e9478b5",
-   "sha256": "12sy38s3ys1jyvbfrbq9xwhdvvdmhcj3bymnqfvgqlhi7p3frrp8"
+   "commit": "bbbb1e2604996513cd05f54da1b8ef059a8e8968",
+   "sha256": "1vdg6fyzk3shbw9m2ca6f4l45gw9zrkp96wsdk6z3xqjwk7bslfd"
   },
   "stable": {
    "version": [
@@ -93394,17 +93659,17 @@
   "repo": "ksjogo/proportional",
   "unstable": {
    "version": [
-    20200309,
-    1556
+    20221205,
+    1417
    ],
-   "commit": "0e4537af7ba2bc9dbb449c38350bce012b382f51",
-   "sha256": "0k4kwmyja5nb6rmbbq71vzxw7nnxr0w8f9vzws14an28niwr4s8p"
+   "commit": "6b675694292a5dbebb52b6196e8ccee6e3a73042",
+   "sha256": "098252kjmq2cadz2rnjla9f8636ak8n6qj0axp4l7h4wvf618pzi"
   }
  },
  {
   "ename": "prosjekt",
-  "commit": "6d359ec827573dd8c871c4f23df5d1737f1830e7",
-  "sha256": "1fn7ii1bq7bjkz27hihclpvx0aabgwy3kv47r9qibjl2jin97rck",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0qhg86p7dndj0sm5nys6207hsylrir4yvv1nl85b39gzwxlgq8ni",
   "fetcher": "github",
   "repo": "abingham/prosjekt",
   "unstable": {
@@ -93436,10 +93701,10 @@
   "stable": {
    "version": [
     21,
-    9
+    11
    ],
-   "commit": "90b73ac3f0b10320315c2ca0d03a5a9b095d2f66",
-   "sha256": "0g904h7z2nb8vx0529zzq3gm0jal9w4l5ch0zl1q9i1g0n3q1dfp"
+   "commit": "a474c5b9ff43c4dda5d3132024eee8cef71b83fc",
+   "sha256": "1ynmziyz4z6acd4phz3raihf6zzk529yjm2mxr9vl9akr15zza0h"
   }
  },
  {
@@ -93681,8 +93946,8 @@
  },
  {
   "ename": "ptemplate-templates",
-  "commit": "3207d42ba3c5d9c2f2e7621934e95ad2755ca1e0",
-  "sha256": "0i1zipjdcwclrkcs0n7g8n64ggd2lfbndbas6aqpnww4b3kdzdxv",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1cmf8q02532hz0m2zacdkbzvc6mg2qcmhy3kwww0082ck9vwvz95",
   "fetcher": "github",
   "repo": "nbfalcon/ptemplate-templates",
   "unstable": {
@@ -93808,17 +94073,17 @@
  },
  {
   "ename": "pulseaudio-control",
-  "commit": "7964f226e12c3a27ff856e28f4b030ebf304aea2",
-  "sha256": "1vdhg85lbdx7sj1xg2vhhfmhrrp5q2x560agnsb0gxi2akp6z9r0",
-  "fetcher": "github",
+  "commit": "4fa5695bc55b40eb57ff925ab4af354b789d5224",
+  "sha256": "0ry55jvf3v7yy9lxwxb37wkn0hhp0kbkcri4vy9vmmf10sv2rx89",
+  "fetcher": "sourcehut",
   "repo": "flexibeast/pulseaudio-control",
   "unstable": {
    "version": [
-    20220418,
-    742
+    20221205,
+    747
    ],
-   "commit": "22f54ae7282b37eaec0231a21e60213a5dbc7172",
-   "sha256": "0y87i8qpf1fvz37zly9srss1y9hpn4jjj8gsikc72c4qs9n0ljv0"
+   "commit": "b5d4334951fcb465c07f55b95d84e01e9ab5cf80",
+   "sha256": "0wh4yggz07j8ab8vpb5cpa3zkyb704wklnrji0wwhqp88gv05zkm"
   }
  },
  {
@@ -93883,26 +94148,35 @@
   "repo": "AmaiKinono/puni",
   "unstable": {
    "version": [
-    20221016,
-    427
+    20221203,
+    1548
    ],
-   "commit": "af8dfe1f5a3e5c4ba650fd15716ae707f29b33f8",
-   "sha256": "1pdghwwcx28f056w0v26d21da6l3nwh8nsmw7lf8zrn43b259yas"
+   "commit": "370c456859ca808dd1333caadc88343b8800865f",
+   "sha256": "0kcflzdqh0pnc6wp9yi18db84cv9x8r65247iqn165rb5c5d370n"
   }
  },
  {
-  "ename": "punpun-theme",
-  "commit": "20b2cc78b41a26e434b984943681fea774fd3c50",
-  "sha256": "10mgyrxz2habhaqyg1g4c5kn13q425j0xpkkdlg10cdfvxfl9d1s",
+  "ename": "punpun-themes",
+  "commit": "41af65d99ccf3d366a9fd7c857aba3063d074805",
+  "sha256": "1hjrcqq80m7045g3s0qxcwqn8c4av6xpv5f3qz3nqkz30cmdcs7c",
   "fetcher": "git",
-  "url": "https://depp.brause.cc/punpun-theme.git",
+  "url": "https://depp.brause.cc/punpun-themes.git",
   "unstable": {
    "version": [
-    20210508,
-    1635
+    20221121,
+    1018
    ],
-   "commit": "7026684cd568cb691af3ced5de14c375fe6f5a1a",
-   "sha256": "1nwvlp93l5lj259mchd1a2glq3jxd0h1vazsbjqfi07hsg86xjp0"
+   "commit": "6a7e04de1ad9f7ba9074b7206bffc9241c33349c",
+   "sha256": "0661rhlh3nbbrjdg118y9nk7kmshb5p0jzgfpnqvqmf7j6p6rpg7"
+  },
+  "stable": {
+   "version": [
+    0,
+    0,
+    2
+   ],
+   "commit": "6a7e04de1ad9f7ba9074b7206bffc9241c33349c",
+   "sha256": "0661rhlh3nbbrjdg118y9nk7kmshb5p0jzgfpnqvqmf7j6p6rpg7"
   }
  },
  {
@@ -94067,11 +94341,11 @@
   "repo": "ideasman42/emacs-py-autopep8",
   "unstable": {
    "version": [
-    20220802,
-    1154
+    20221212,
+    1123
    ],
-   "commit": "4e5a8d5ddd77b45841f0e55d7c5326854f565830",
-   "sha256": "1k1yvf5n5ygzf170bfb6wjhw3jrk3wsycb9bf39k53p8gzanh435"
+   "commit": "4695a229617cfabb2874395130d909a041871e04",
+   "sha256": "1fa9jqwz7n4vxivwh8zzz5k93j2xa8hyqqb71b2hsdlb1233r57a"
   },
   "stable": {
    "version": [
@@ -94425,8 +94699,8 @@
  },
  {
   "ename": "pyim-cangjiedict",
-  "commit": "a82ac773bb9bc36727314d1eb5a75610ec9ca694",
-  "sha256": "0ma99y1ijpdqrmypmj108ny7bfj9ylryav7hj7dnp9gj4b1bhxhh",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0n3qp5i23p6vgahhlhvzmb03sxnfsn0g45jjv4nk4a81np277ddx",
   "fetcher": "github",
   "repo": "p1uxtar/pyim-cangjiedict",
   "unstable": {
@@ -94443,8 +94717,8 @@
  },
  {
   "ename": "pyim-smzmdict",
-  "commit": "8bad2e8162f5a44bdbe1117efa31133ae7814489",
-  "sha256": "104kxd8d2b7rch0pfsdz5w98rskx1sl6fx0lqspcilir9k9my1cc",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1j0cdg13n1nhayaagf4zd1simbsknzk9589i103b1zg5fp2rlryz",
   "fetcher": "github",
   "repo": "p1uxtar/pyim-smzmdict",
   "unstable": {
@@ -94575,8 +94849,8 @@
  },
  {
   "ename": "pynt",
-  "commit": "fdb297084188a957a46dcd036e65d9d893044bea",
-  "sha256": "07c0zc68r3pskn3bac3a8x5nrsykl90a1h22865g3i5vil76vvg3",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0dklikclzaxp2d0mq2k9731is6gmv3rzglqs1j3gzj6v7vg2qrfh",
   "fetcher": "github",
   "repo": "ebanner/pynt",
   "unstable": {
@@ -94659,8 +94933,8 @@
  },
  {
   "ename": "pytest-pdb-break",
-  "commit": "4ed7d5d5e81818dad55edda73fbeca8c5021b932",
-  "sha256": "0dxn53y9zjlip0bjynjql984wrf39pmg5fsx1qgsrj1bw78xqw26",
+  "commit": "949da8f16687bad96f53714ccbde895587d439ff",
+  "sha256": "13kbs1zcnjsp6ysdklwd0l1kby68ripp0cvaz4fvalc3lgy1866q",
   "fetcher": "github",
   "repo": "poppyschmo/pytest-pdb-break",
   "unstable": {
@@ -94884,11 +95158,11 @@
   "repo": "jdtsmith/python-mls",
   "unstable": {
    "version": [
-    20221003,
-    1451
+    20221125,
+    1705
    ],
-   "commit": "398ba92372cc37bae5d63e4d4c42e65edf7db74b",
-   "sha256": "0mdlqmdwv6kz8dqlzwv46rwz4qkr53a05kh8wgz5mln1x77rwax7"
+   "commit": "55f198493b028153af04d2c6e56b40a42f76da78",
+   "sha256": "0b9fnh57ffk5mfv88bb0fzz96fvvmh1l67kmzpvp7s3rr509vqjn"
   },
   "stable": {
    "version": [
@@ -94908,11 +95182,11 @@
   "repo": "python-mode-devs/python-mode",
   "unstable": {
    "version": [
-    20221031,
-    1030
+    20221204,
+    1348
    ],
-   "commit": "d0fd742a28e051b99490e48971dafd9766064553",
-   "sha256": "17jzl1njx420aram9p2kki1f1drwrnr0n6zglc8sv8azli0nxsq4"
+   "commit": "d8f4dbf726c752f558a81036cf6f4d12d4e90ce1",
+   "sha256": "173vmwdj1wb3gfl0g4ny0g48394wxi0mqfyd6rbpvzmkjvw2w7g4"
   },
   "stable": {
    "version": [
@@ -95158,10 +95432,10 @@
  },
  {
   "ename": "qt-pro-mode",
-  "commit": "e9af710be77ccde8ffa5f22168d2c8a06b73dd6a",
-  "sha256": "1k3ph9bqvvg6i6n623qrwdpsffs8w9rv9nihmlggb4w30dwqc9nf",
+  "commit": "9f7e0dfaed647cdfc77101f1f3ab98293a736cbd",
+  "sha256": "1w1ydl2dqdvj7hgnm7l426ifdssr59f3vxxdm81jr38w7lqfmwzb",
   "fetcher": "github",
-  "repo": "EricCrosson/qt-pro-mode",
+  "repo": "emacsorphanage/qt-pro-mode",
   "unstable": {
    "version": [
     20170604,
@@ -95262,11 +95536,11 @@
   "repo": "quelpa/quelpa",
   "unstable": {
    "version": [
-    20220928,
-    919
+    20221120,
+    2019
    ],
-   "commit": "37962e3b264795b7a3593109c7f14dbf57d9b77e",
-   "sha256": "1xdqr73y8lpxhmgp1yrap3bw5pf8lhaw2v3jib1pka6aj40vi2di"
+   "commit": "e3826145d6aacc63ba3ab9b280f4675e86361b29",
+   "sha256": "12z3s8v46gasrhf72l90lnqxfvbbvb50s0h6gz1fy4rf1qnvbkxv"
   },
   "stable": {
    "version": [
@@ -95593,11 +95867,11 @@
   "repo": "greghendershott/racket-mode",
   "unstable": {
    "version": [
-    20221118,
-    1721
+    20221210,
+    1639
    ],
-   "commit": "28d19dee861354d92108692dd80d9f18b2db0c46",
-   "sha256": "08blxg2ibf9nr2m1hhrw9l232a1zly44sw8xrzbznipv6s9388w1"
+   "commit": "9905d8d0e87747749566d98068ce9b2996305fc1",
+   "sha256": "06d8yh4p4j6gahlmmpq0yava3nilxvg5zadvs8q0phs3k5156jc6"
   }
  },
  {
@@ -96092,8 +96366,8 @@
  },
  {
   "ename": "rcirc-alert",
-  "commit": "735aa2256660efffdaf6ecbd61a3e2818a48327f",
-  "sha256": "0lyd3gz1sflp93xb7xbvk1gh69w468ync1p144avyh2pybl40q4a",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "03ysdgfki2yn4cn85kmxrhrrlrzjd9s26p93zh46llghgwa12qrd",
   "fetcher": "github",
   "repo": "csantosb/rcirc-alert",
   "unstable": {
@@ -96802,11 +97076,11 @@
   "repo": "ideasman42/emacs-recomplete",
   "unstable": {
    "version": [
-    20221017,
-    37
+    20221212,
+    1123
    ],
-   "commit": "44d4e57a2bfb401c282e4a460db755680e896de9",
-   "sha256": "191mw99sk027jzhp6gn9g4mx6a318bycfyjdmgsdhms21lxjz0j0"
+   "commit": "679db5defe2ffaf7ee6cc2cb2c9430d25806c1eb",
+   "sha256": "02xj2kgjmjw3lnf4kqf38fl4rsnrvdcgpj8lidjdvd2q49z1s0yf"
   }
  },
  {
@@ -97361,11 +97635,11 @@
   "repo": "DamienCassou/related-files",
   "unstable": {
    "version": [
-    20221101,
-    1909
+    20221125,
+    1824
    ],
-   "commit": "4085ed9c235983e530da24cb1fbe33a5b7928ab3",
-   "sha256": "1nnhggbxgvl9h5k796kq3ni2jvv61kki68f3yk54s6yc9h2sgn6p"
+   "commit": "0c2e38d0bb0db45a50a082d3e8362c07fc60a1f2",
+   "sha256": "0n87x3ilnn7kc607pa5zffrkpbnkv4xa9hlzyx8ga8xj756zk558"
   },
   "stable": {
    "version": [
@@ -97385,14 +97659,14 @@
   "repo": "torgeir/remark-mode.el",
   "unstable": {
    "version": [
-    20210504,
-    1238
+    20221123,
+    2127
    ],
    "deps": [
     "markdown-mode"
    ],
-   "commit": "9f15285445fdb53e720ffe72f5cf05231d340906",
-   "sha256": "0mgkcdagj4n47nahsxnk7l1b4v15cbwqaac4fr8809jvis1rfx5g"
+   "commit": "5a2a702d2af8fd007ae02237d5824356d0c1acc6",
+   "sha256": "0b6gk1r90m4wrmn0aimlz4xmpk7jnfm38ri80vpikm3alds5wp7d"
   }
  },
  {
@@ -97857,11 +98131,11 @@
   "repo": "pashky/restclient.el",
   "unstable": {
    "version": [
-    20220909,
-    1233
+    20221203,
+    1808
    ],
-   "commit": "1fb570643b08ba66eb70831b6f874f52546917f1",
-   "sha256": "0npij1p1yw4p1f1yrx6bl8q18nav5p2xvbp7qhzhn7lb2fdn5jqv"
+   "commit": "0ba72816f92f3d5906cdf76f418fd0a3ee72809b",
+   "sha256": "16npyzj4d9qaby1nw8dhs5llqkl2jdy1gmxjayjvn0chkjlidq9x"
   }
  },
  {
@@ -98086,11 +98360,11 @@
   "repo": "ideasman42/emacs-revert-buffer-all",
   "unstable": {
    "version": [
-    20220731,
-    2351
+    20221212,
+    1123
    ],
-   "commit": "c07996fcf3e8f7ee156055327522586f32582ce1",
-   "sha256": "16288519g1q07rkg8j3kmxv6lssjl04kw7ni4mj44jfgzimm6vn6"
+   "commit": "3898b1315b1ba2cae5b83a3f515c6874cd1e960b",
+   "sha256": "1bx4v9nc9bxhp1512q4yimrgxidqyrbaqn6zfalakyfz78mkgg7r"
   }
  },
  {
@@ -98131,23 +98405,20 @@
   "repo": "galdor/rfc-mode",
   "unstable": {
    "version": [
-    20221013,
-    1342
+    20221123,
+    1643
    ],
-   "commit": "93208d44516e1f4c6e181ee5d374f2dbd7199d0c",
-   "sha256": "0rxsmxk3kdlywmyaw2nrq26hqb84l46cj56l1f15b98c3m0pzxzg"
+   "commit": "53ec006aa6aa4fae9c6c64004692aa3d01b38275",
+   "sha256": "0qfl774796wpplzsv8ns31472615sb6hh6r7z2mvqhm3i0a5d35z"
   },
   "stable": {
    "version": [
     1,
-    3,
+    4,
     0
    ],
-   "deps": [
-    "helm"
-   ],
-   "commit": "02546beecf4c495940885e7b7b911d84b12646ef",
-   "sha256": "1v52vbs2zbqv62wcgcrqgjcwcdq0w6hdb14nma4yhqldnqi57875"
+   "commit": "73bb2a18bb34136c9eeddef5f138840872ece752",
+   "sha256": "1b4wd9ny6rmlw0cr2kvhs0kn33gx0zq4hv6vgr91a9wwj5y33lav"
   }
  },
  {
@@ -98158,15 +98429,15 @@
   "repo": "dajva/rg.el",
   "unstable": {
    "version": [
-    20221024,
-    1631
+    20221117,
+    1908
    ],
    "deps": [
     "transient",
     "wgrep"
    ],
-   "commit": "3880e8c734c976a2d393aeacf60d510f56d8217d",
-   "sha256": "10rbfncv2baz28zls0zcqbz5gahbvdi3ixab4cm6gfm13xbgwvf7"
+   "commit": "14d4c6a754d127c5cacd58fb66bb0992faff68e4",
+   "sha256": "0s92az5n9a9qf9asmbgs0h57cwqhw64ps7f4kn94s5crpicjyjn4"
   },
   "stable": {
    "version": [
@@ -98601,14 +98872,14 @@
   "repo": "dgutov/robe",
   "unstable": {
    "version": [
-    20221115,
-    149
+    20221207,
+    225
    ],
    "deps": [
     "inf-ruby"
    ],
-   "commit": "c29b47f588715b911da4588a59f3a5245f844138",
-   "sha256": "05b60l9pn4hh3fdxlk0q98qi2w283a62x7jw02v958y33p030bqd"
+   "commit": "4ddcc847542ffbba41339e83e462c7d9aaaac860",
+   "sha256": "1srd3rlvm0bg0i592zw41nbf73w4c92mcsv0isih62686237gnzi"
   },
   "stable": {
    "version": [
@@ -98790,11 +99061,11 @@
   "repo": "DerBeutlin/ros.el",
   "unstable": {
    "version": [
-    20221031,
-    2003
+    20221212,
+    1047
    ],
-   "commit": "3c4be0ec8dc14d69f2f0b5f46521edf60535b12d",
-   "sha256": "1srrm2i0yff0dns6rk5wzj8s1hnnbki6ijvih6gn6pfqz3ndvpn6"
+   "commit": "b437e46bee8f64eec1b8e61f86476977dab6cdb4",
+   "sha256": "0vbadwr5gmr7px40mhphm4v11ix302bj9f4m8mw7h5mwm8y84skb"
   }
  },
  {
@@ -98868,15 +99139,15 @@
   "repo": "pezra/rspec-mode",
   "unstable": {
    "version": [
-    20221018,
-    1123
+    20221122,
+    1311
    ],
    "deps": [
     "cl-lib",
     "ruby-mode"
    ],
-   "commit": "4437a243b2042585db994d77e6b7c85864a8d11a",
-   "sha256": "1ynvrly22v4jzydr168534xl5kxxnbxg7wm15zj4bjiiq1b47b5z"
+   "commit": "cd845c4bf9e991c97cdfe7bd3f4e51bc81ceac15",
+   "sha256": "0h3vzg7anq2idn5nh7bmrzknxng612j20nq8fpzrsy56l6fr41bm"
   },
   "stable": {
    "version": [
@@ -99374,16 +99645,16 @@
   "repo": "semenInRussia/emacs-run-command-recipes",
   "unstable": {
    "version": [
-    20221023,
-    1807
+    20221204,
+    1907
    ],
    "deps": [
     "dash",
     "f",
     "run-command"
    ],
-   "commit": "ca44efc45b906bd377871b876171476f977e9fc1",
-   "sha256": "10i801x33ld4x7gyfc6fvmhc292hd9dn20qqvyjf1wiqijb1nddc"
+   "commit": "02dd25fc7abdfd719bc36f383651c837ff5e8314",
+   "sha256": "1q1y3sxl37fmsbbr0y0a6xl825fmvl6j11cczgrdg8sph2n3ilpv"
   }
  },
  {
@@ -99394,11 +99665,11 @@
   "repo": "ideasman42/emacs-run-stuff",
   "unstable": {
    "version": [
-    20221009,
-    2235
+    20221212,
+    1123
    ],
-   "commit": "984e5219adbee369487768a3ad6a408515e15446",
-   "sha256": "0k4m4rab3dqcsww3c9wz9d3ms7z93nvm97s94gy6i27xw3na5hca"
+   "commit": "1cadb7422a3d1c000eaee9c2c462b03b74139e51",
+   "sha256": "0wfsc3hz8hq5mz3wz6jrw3xszr0bispjx756s1hnvy5gp9jigpbn"
   }
  },
  {
@@ -99532,8 +99803,8 @@
   "repo": "brotzeit/rustic",
   "unstable": {
    "version": [
-    20221119,
-    1151
+    20221203,
+    328
    ],
    "deps": [
     "dash",
@@ -99547,8 +99818,8 @@
     "spinner",
     "xterm-color"
    ],
-   "commit": "1dfa9b5dfbab261bda7555e675ab2b6db13d0be2",
-   "sha256": "1lara2q3m2mxfxk8bjhal58gqwkaj1rmh9v2racydzp32hjwk6xg"
+   "commit": "ab685bfcac7e549748bca22f3e87dd4779c06278",
+   "sha256": "1kzjkvqj5h9fvzbh8wn4s1i6vd4ihwqqg1apxllfg23vy2jw2p9y"
   },
   "stable": {
    "version": [
@@ -100081,11 +100352,11 @@
   "repo": "openscad/emacs-scad-mode",
   "unstable": {
    "version": [
-    20221114,
-    559
+    20221129,
+    918
    ],
-   "commit": "188c9708e06f59c580866e4b9ead81513dc92df0",
-   "sha256": "08l9kxxzzm3apfrrwvkqsxyscal8357b7w87c3aagbbwvmxc3zfw"
+   "commit": "acf2bdb5d1fa5e8fd108e620f18e6291b5eb6a9e",
+   "sha256": "159270v3v3q4mfzsfnjnadpzc33dd8r587fwvkhc8nh5mg05na58"
   },
   "stable": {
    "version": [
@@ -100229,8 +100500,8 @@
  },
  {
   "ename": "scion",
-  "commit": "faf180d15c3847fc6f832866338494dd99b6654d",
-  "sha256": "17qmc7fpvbamqkzyk8jspp2i0nw93iya4iwddvas7vdpjy7mk81d",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "18nh0bch29ikd2ang7w36n95a5sf3halvlz0dh7sh4zxcpp00n2s",
   "fetcher": "github",
   "repo": "nominolo/scion",
   "unstable": {
@@ -100264,8 +100535,8 @@
  },
  {
   "ename": "sclang-snippets",
-  "commit": "680e5757e074c16efd31084a7dc5dcea339597f5",
-  "sha256": "0q1bh316v737a0hm9afijk1spvg144cgrf45jm0bpd60zhiv7bb2",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0d01grpq2zqqdpgh8jwn2428h3xinfkx1cl4lbh0nv6m9pbrvzbb",
   "fetcher": "github",
   "repo": "ptrv/sclang-snippets",
   "unstable": {
@@ -100288,14 +100559,14 @@
   "repo": "technomancy/scpaste",
   "unstable": {
    "version": [
-    20210223,
-    1902
+    20221125,
+    1731
    ],
    "deps": [
     "htmlize"
    ],
-   "commit": "4ec352fb9fe261ffb8b78449dea986dc34d337b3",
-   "sha256": "0219jzj3rwcx4k6f4grzrarq0v05jgmmracis3jb25rv0cln3i9r"
+   "commit": "56c67ef63be86ef1f03e15a62ad17c3983e1e5dc",
+   "sha256": "1ndfcb4zj4vangav1n5g6mbf7ys3a5kw1q4a7dnr36f2n2f6rnb4"
   }
  },
  {
@@ -100465,11 +100736,11 @@
   "repo": "ideasman42/emacs-scroll-on-drag",
   "unstable": {
    "version": [
-    20221030,
-    2303
+    20221212,
+    1123
    ],
-   "commit": "a11a242b085f6a4bd64c2846aeed220528572956",
-   "sha256": "07210wrnxzyq9q5kzsv3gaz9cm9cy8aqbaawhsrqr47jhyngzklp"
+   "commit": "3c6863c9ef3925cd92c2cae49a1dfa3f58bdad5b",
+   "sha256": "0q6rmbfv38vpm3lgrh0c2d97ghjwlzll8mxkwbplhfha7k43qyfi"
   }
  },
  {
@@ -100480,11 +100751,11 @@
   "repo": "ideasman42/emacs-scroll-on-jump",
   "unstable": {
    "version": [
-    20221029,
-    1138
+    20221212,
+    1123
    ],
-   "commit": "b0525ea8812579b11428f3bd0cebc41dcb192ef0",
-   "sha256": "1qvv36hmm7yb5m2khlv115rfh8m0s9lhg6jda0dwgs3nifhgxf8v"
+   "commit": "5c189bdcbe597656001c4fe1b830153866139f43",
+   "sha256": "1d4qz40pddi2gyx3sjn6nry0ljnnkimpblzycxcj8bzh1aqld4vy"
   }
  },
  {
@@ -100879,8 +101150,8 @@
  },
  {
   "ename": "selectric-mode",
-  "commit": "08922071b9854142eab726302e75f1db2d326ec5",
-  "sha256": "1k4l0lr68rqyi37wvqp1cnfci6jfkz0gvrd1hwbgx04cjgmz56n4",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1ih3n2b867p09r1hnia22f4cj46iqfkdqlpmphix241d9zph6r30",
   "fetcher": "github",
   "repo": "rbanffy/selectric-mode",
   "unstable": {
@@ -101283,8 +101554,8 @@
  },
  {
   "ename": "serverspec",
-  "commit": "5a4f4757d8886d178a85d4bc8ac9399a99d8c4d4",
-  "sha256": "001d57yd0wmz4d7qmhnanac8g29wls0sqw194003hrgirakg82id",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0avyii5xif5dxipmrgf1slp09g8j73565bkc1a1j07p08vrap9c5",
   "fetcher": "github",
   "repo": "k1LoW/emacs-serverspec",
   "unstable": {
@@ -101650,11 +101921,11 @@
   "repo": "qhga/shanty-themes",
   "unstable": {
    "version": [
-    20220816,
-    1830
+    20221205,
+    1608
    ],
-   "commit": "9ddd8ccd94b51ad5b19ee7097dcfccb3588b5eef",
-   "sha256": "0j0vf6v4cw9v661zk1hcm3cnxl0lgfk5bpd7xwdah8v38mb02k8w"
+   "commit": "682bb45afc47d8a4fe4a35e812da706105ffb6d2",
+   "sha256": "1pravcfg0a3rjpna0v215p90q7nbl9fffjkv0z668fk4yidwx5i7"
   }
  },
  {
@@ -101937,11 +102208,11 @@
   "repo": "deech/shen-elisp",
   "unstable": {
    "version": [
-    20210530,
-    349
+    20221211,
+    1313
    ],
-   "commit": "dabb829d0d86f454ceb3b0846cdfc11af1f91cc7",
-   "sha256": "1h7v3bbljkw7lsxz4ijvw47c6fj070j0p268v4il2xh2mzw1nhjm"
+   "commit": "957ab44654fc7a7cc1b78181d244fa25166f9b09",
+   "sha256": "0xfs48fryqjaiy9w7rwxsi9g950gbjq6haacah1lf8h59pa9ff2w"
   },
   "stable": {
    "version": [
@@ -102508,11 +102779,11 @@
   "repo": "ideasman42/emacs-sidecar-locals",
   "unstable": {
    "version": [
-    20220921,
-    501
+    20221212,
+    1123
    ],
-   "commit": "4175fe207de8530474c4ec368d4507ddf97dc412",
-   "sha256": "04abaql2l8y8na0rcl8hhpc7bjyiv2bylvvikcpzazdj75zgjcni"
+   "commit": "6557e868fbe21cdf082bd4999a9165e3869a48bc",
+   "sha256": "1ry41bgzgf9q0cd543spwllg7537gv1fl0l9zycvqr9w3wg3vn70"
   }
  },
  {
@@ -102612,14 +102883,14 @@
   "repo": "emacs-sideline/sideline-flymake",
   "unstable": {
    "version": [
-    20221009,
-    1555
+    20221120,
+    743
    ],
    "deps": [
     "sideline"
    ],
-   "commit": "e1e1f5cbdfa9ac352e884de97d68da4ea41cc060",
-   "sha256": "0y3adfvi7d28xkaxa539ys9i1rndn2c9ahs221vlmyf0g9ijxcxh"
+   "commit": "6ab3557fadfe832bd9ea3e4818012d3ea5c4759b",
+   "sha256": "06sp20zc5ckp00fj5kqhnz10zsz8r3q0h1dsb6idf6g6xk46v3ij"
   },
   "stable": {
    "version": [
@@ -102837,15 +103108,15 @@
   "repo": "semenInRussia/simple-indentation.el",
   "unstable": {
    "version": [
-    20221113,
-    1645
+    20221127,
+    1232
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "77685b3dd802dade7d60817fc0e24e60c101776b",
-   "sha256": "0dsrqip19pjdbdg039pq56wqynx271h5f25wx13k0y08smgpylnm"
+   "commit": "74efe02aa6c1612ae9b32b88f97b7d6d309726b2",
+   "sha256": "03dmq63cqymj37mnqxgm4qxmvv6vcxbj5kanr0qwdv1nzkh16dgw"
   }
  },
  {
@@ -103096,8 +103367,8 @@
   "repo": "magit/sisyphus",
   "unstable": {
    "version": [
-    20221013,
-    1729
+    20221127,
+    2255
    ],
    "deps": [
     "compat",
@@ -103105,8 +103376,8 @@
     "llama",
     "magit"
    ],
-   "commit": "64860faa0eba4bac8c794af4e8969c9458deb550",
-   "sha256": "1km8xsl6l1ydc0gj4slwlmchbi4g1svq2spv0b7bj3wwn8knk9mf"
+   "commit": "1018df74396211c42403e20f6e96dfdf39c2f582",
+   "sha256": "1prykfjndi7p9kzj1d0x91f7j86yx3ix382zssqmhr9lh61n118g"
   },
   "stable": {
    "version": [
@@ -103122,10 +103393,25 @@
    "sha256": "1nnb2l77bi58pg63w1sifxkj8hzzp14bzgldznk3q7b9hibjqlzd"
   }
  },
+ {
+  "ename": "sixcolors-mode",
+  "commit": "05204862ed7a9513e7f6a8771292efe47ec63699",
+  "sha256": "15wmasn7m8nij77szxhsqwx0xhsdh1v4l2r3g1ydjdn56cndjym6",
+  "fetcher": "github",
+  "repo": "mastro35/sixcolors-mode",
+  "unstable": {
+   "version": [
+    20221127,
+    1208
+   ],
+   "commit": "fbcf57749ebc74d7b77d148da6c021b1a8e0f650",
+   "sha256": "072jcm4da8b9vjss4jyb3bs18qdrjdd6mlgp4xwy097ypfdyijm3"
+  }
+ },
  {
   "ename": "skeletor",
-  "commit": "1e63aefc869900c2af6f958dc138f9c72c63e2b8",
-  "sha256": "1vfvg5l12dzksr24dxwc6ngawsqzpxjs97drw48qav9dy1vyl10v",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0gbd7x8vy73dzngw2rk6n712wfm1fbcpy8l9xvz7ykj35zvv4g2v",
   "fetcher": "github",
   "repo": "chrisbarrett/skeletor.el",
   "unstable": {
@@ -103232,8 +103518,8 @@
  },
  {
   "ename": "skewer-mode",
-  "commit": "10fba4f7935c78c4fc5eee7dbb161173dea884ba",
-  "sha256": "1zp4myi9f7pw6zkgc0xg12585iihn7khcsf20pvqyc0vn4ajdwqm",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1kh0gnzzh4jik737fwv0rwq3jbk41fhy30x5m9wv2crmrh4bsdw2",
   "fetcher": "github",
   "repo": "skeeto/skewer-mode",
   "unstable": {
@@ -103399,21 +103685,21 @@
  },
  {
   "ename": "slime",
-  "commit": "570bde6b4b89eb74eaf47dda64004cd575f9d953",
-  "sha256": "06f005f7q6wk6n6kyiamw5zgp1hx5mca45n06y8798f1dwwnq9wl",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "117h3zymami8yxgv919l6fzg4wjyd1m5kdwa5nykgxs4mkfdp3xy",
   "fetcher": "github",
   "repo": "slime/slime",
   "unstable": {
    "version": [
-    20221003,
-    936
+    20221206,
+    26
    ],
    "deps": [
     "cl-lib",
     "macrostep"
    ],
-   "commit": "f41e5590e28a1dff1fc07111b43841eb1692de94",
-   "sha256": "083yr0gy4id40yy2ny50y047p6b0pz8xyc07i7dpqw9l830bsjwq"
+   "commit": "4d540c8fc963515662b14197a9835573c1d28687",
+   "sha256": "1dn74sg8crq3aff4k97ma04xwddx144b5684y3ziwcbdn5g8xziv"
   },
   "stable": {
    "version": [
@@ -103526,8 +103812,8 @@
  },
  {
   "ename": "slime-volleyball",
-  "commit": "853f47f469e372bdbae40f3cea60d9598e966fab",
-  "sha256": "1dzvj8z3l5l9ixjl3nc3c7zzi23zc2300r7jzw2l3bvg64cfbdg7",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "12vcs97wlvwchg1lifl20av8f6mawq6js0c8flyr682j9by2nq15",
   "fetcher": "github",
   "repo": "fitzsim/slime-volleyball",
   "unstable": {
@@ -103659,15 +103945,15 @@
   "repo": "mmgeorge/sly-asdf",
   "unstable": {
    "version": [
-    20220707,
-    5
+    20221119,
+    2235
    ],
    "deps": [
     "popup",
     "sly"
    ],
-   "commit": "3180921efdc19a2195960e1d601b2a6f31a6feea",
-   "sha256": "0gncp8xv33s4wx594bgd35vr1455bcggv1bg28qv75mhv41nzw97"
+   "commit": "6f9d751469bb82530db1673c22e7437ca6c95f45",
+   "sha256": "0bxan0h12xqdsfr3bpk7n8zj7d5xvp4v3wg4fbcf2xw63j02m810"
   },
   "stable": {
    "version": [
@@ -104144,15 +104430,15 @@
   "repo": "Fuco1/smartparens",
   "unstable": {
    "version": [
-    20220623,
-    1523
+    20221127,
+    1250
    ],
    "deps": [
     "cl-lib",
     "dash"
    ],
-   "commit": "8b6a3c3b31afd5b3f846e09859b5fc62eb06e7c1",
-   "sha256": "1bifalcx0v9h28q9mdnbad4mrxzr58f4l0wfnw1jhg5khgx4kgl2"
+   "commit": "0a23136dd6b1f326419c5828f4197ecfd820b204",
+   "sha256": "0l8q352mklagvjgipf1dfycnmxr5s6ichqczfkz51kr0dwsgh8fw"
   },
   "stable": {
    "version": [
@@ -104502,8 +104788,8 @@
  },
  {
   "ename": "smotitah",
-  "commit": "326c213450fc515573b963e794584b7b5ac995fa",
-  "sha256": "1m5qjl3r96riljp48il8k4rb6rwys1xf1pl93d4qjhprwvz57mv2",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0fwzm88v7shl997zlwd1fgryb4zkvl7ay03x5p551mjhd84sahyz",
   "fetcher": "github",
   "repo": "laynor/smotitah",
   "unstable": {
@@ -104691,8 +104977,8 @@
  },
  {
   "ename": "snitch",
-  "commit": "8d08307e483c328075bbf933b2ea0c03bffe8b7c",
-  "sha256": "1zck9r251jj3q6q1glxj20812yhkv630qnd2y7q1kkjgp68gby7g",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0jh7cs89gwck5589mhswx52wkfs2pbmrwlivk7qzdxisdkyb0vf8",
   "fetcher": "github",
   "repo": "mrmekon/snitch-el",
   "unstable": {
@@ -104781,14 +105067,14 @@
   "repo": "md-arif-shaikh/soccer",
   "unstable": {
    "version": [
-    20220905,
-    740
+    20221127,
+    1534
    ],
    "deps": [
     "dash"
    ],
-   "commit": "4bd4131c452f46f47b029bf38c7d98a2d3337b8f",
-   "sha256": "0772ld106dq1bqk6xib9a4ml2jsqqikfrjgz4bz0dc039yw34cp1"
+   "commit": "49d0db4f6274f1bd39c58255be069f79e310f465",
+   "sha256": "1br5dzz3k9ng58v8s64dp9g35j0871jpf1ax23nadq87n6m4q58k"
   },
   "stable": {
    "version": [
@@ -104979,11 +105265,11 @@
   "repo": "ethereum/emacs-solidity",
   "unstable": {
    "version": [
-    20221024,
-    220
+    20221119,
+    1735
    ],
-   "commit": "929ce58ff0d42cf1109f9fb0655c787ee58cc2da",
-   "sha256": "0yy9bdbab8k84csskq6lq6vgrzpm3zjj8a9gxbnwxc4ksarm1npg"
+   "commit": "ddb4a901c33bd29ba2eefff3b7f7461849c6e833",
+   "sha256": "1hppvvh9mq7yg129490b66bmdnnx6c03acbml03ipbcrfc6950y0"
   },
   "stable": {
    "version": [
@@ -105060,6 +105346,30 @@
    "sha256": "038waszklswq6pb9ayx731924z809b3hf3xy87vzf9a4nl9xv4p0"
   }
  },
+ {
+  "ename": "soong-mode",
+  "commit": "bac368b425fb24140528cf70a8787b00f6871bfb",
+  "sha256": "01xwwlrr5nj54z8n2vrapnn45pqpqi2m23lsf8j919p88c4gfa47",
+  "fetcher": "github",
+  "repo": "bobrofon/soong-mode",
+  "unstable": {
+   "version": [
+    20221121,
+    1930
+   ],
+   "commit": "7a8fa60f5c9431aa061248646dad377183b51f7c",
+   "sha256": "1vin9wrpgnyam1pj2zz80hifsjq55pmmcww0f5z09h1q6vfvjaha"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    1
+   ],
+   "commit": "c51326d92862fd2b74275deed24092454c89dd2b",
+   "sha256": "1c3cxii4y15n8h0swax1x9xf8k0qr8vy2cgcf6qnamfp8r7m0rrd"
+  }
+ },
  {
   "ename": "soothe-theme",
   "commit": "6f26b8281f9bd05e3c8f2ef21838275711e622c9",
@@ -105592,10 +105902,10 @@
   "repo": "ideasman42/emacs-spatial-navigate",
   "unstable": {
    "version": [
-    20221030,
-    1131
+    20221212,
+    1123
    ],
-   "commit": "4dd8a164f35affa322c67d9e65af8eda21f99775",
+   "commit": "8274d89341df1c4c24245c46e7005bfe2196ce59",
    "sha256": "1k8r70j9cqv60pxn8mdy9ixx7l5wbkxs445l7fl9v9h5msav2w7c"
   }
  },
@@ -105607,11 +105917,11 @@
   "repo": "condy0919/spdx.el",
   "unstable": {
    "version": [
-    20221117,
-    127
+    20221209,
+    116
    ],
-   "commit": "9364053159df98809996f3dce622b192638e40ee",
-   "sha256": "046vfbz6capsymqniclbsyhx6zc1l25z6391709kchyl4as2qlp7"
+   "commit": "d7ea306ad91e2fb767b2c48d5ce96675bc76bc6f",
+   "sha256": "1plxj6zd56lbg72mdvfl9ma7gf4kf5l1xrvfsx1ix9351n38c0sk"
   }
  },
  {
@@ -105664,11 +105974,11 @@
   "repo": "dakra/speed-type",
   "unstable": {
    "version": [
-    20220815,
-    1458
+    20221207,
+    1151
    ],
-   "commit": "304cb8cd6c30d07577d7d864fd32858a29a73dba",
-   "sha256": "0n7rcb0bfw5d22fmy0kb14i4z88z0p4k23zxq5i23srcskihbkl8"
+   "commit": "11a8bd33711711fb5e22d93ac2ed950e4a2e76fc",
+   "sha256": "0067mz1inp00q2q9vsnshdm6yjakgz9ll58slfg0qvd2yrqgm8k5"
   },
   "stable": {
    "version": [
@@ -105732,11 +106042,11 @@
   "repo": "ideasman42/emacs-spell-fu",
   "unstable": {
    "version": [
-    20221015,
-    431
+    20221213,
+    158
    ],
-   "commit": "d9078002221609bf69dfb420fea3623d2f534b12",
-   "sha256": "1splj1g8cjk3vlwzzhr8s889s80nbxgfld55y4nm303m4hm91xr5"
+   "commit": "9594f275c486666acad6bd05ba322380175a1fcd",
+   "sha256": "012ywhajwgwflchamj23j28hmj8sgadbi8hrm5jy54qxjr8fmjyr"
   }
  },
  {
@@ -106340,11 +106650,11 @@
   "repo": "srfi-explorations/emacs-srfi",
   "unstable": {
    "version": [
-    20221116,
-    52
+    20221211,
+    252
    ],
-   "commit": "689d27ed94254e3a3ce5a104057acc525e68a2ff",
-   "sha256": "0d14p5ijhs3aii7bzlbkaj7wwsbky2ar8mw55qqvz247b0zr4061"
+   "commit": "84ae13c57d1b26337d760e10cf3b14fe8adaa81c",
+   "sha256": "19jkmxzys7zg4lz6i3j18lv9h6rmq5zk4jrjby22qz8xlypzz1yz"
   },
   "stable": {
    "version": [
@@ -106683,8 +106993,8 @@
  },
  {
   "ename": "status",
-  "commit": "dca8976de7060fcfc37a1623280869e0cef7b0a2",
-  "sha256": "0a9lqa7a5nki5711bjrmx214kah5ndqpwh3i240gdd08mcm07ps3",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "01qjh4bqv9aqc85c2pavdx01q2h8k641d7ra3i02qwy1cglkkf49",
   "fetcher": "github",
   "repo": "tromey/emacs-status",
   "unstable": {
@@ -106784,11 +107094,11 @@
   "stable": {
    "version": [
     2,
-    0,
-    2
+    1,
+    0
    ],
-   "commit": "7c0fb7928fa691df68107a8473d1970cd6909945",
-   "sha256": "1pr4asqm2ql29jg3z5racp2z7nl56rj13bzy5jx5rd31gyaqi69f"
+   "commit": "35a9822ba130613b7ae88d241df48556aaff01b3",
+   "sha256": "0h82dq2r0bxsv5il15nb9j2v3pikc5g7aaiwvrlkkfjc7ld563a9"
   }
  },
  {
@@ -107768,25 +108078,26 @@
   "repo": "thblt/sway.el",
   "unstable": {
    "version": [
-    20221101,
-    2243
+    20221211,
+    1439
    ],
    "deps": [
     "dash"
    ],
-   "commit": "6268291a29da9c6165432f9bbdebf6bab13c72f5",
-   "sha256": "0cbk44ldrimb9aai1az5vq63m32qcpapc1hsy13lxwnwi2ixcr6w"
+   "commit": "117eb40691e7a4d2dcd6b5a7fd9f803c7d42c32c",
+   "sha256": "08jjwh2d1hjbbv493qgaznxjhjhm7ama27wcnaag6mics7ivn59n"
   },
   "stable": {
    "version": [
     0,
-    4
+    6,
+    1
    ],
    "deps": [
     "dash"
    ],
-   "commit": "8a3487115eec5893d317254b423f2ce058f5f795",
-   "sha256": "1vsz6jdkqh2haphdlyxj7zxaj8bngy1wiljlwv8snci65g9n4479"
+   "commit": "117eb40691e7a4d2dcd6b5a7fd9f803c7d42c32c",
+   "sha256": "08jjwh2d1hjbbv493qgaznxjhjhm7ama27wcnaag6mics7ivn59n"
   }
  },
  {
@@ -108868,14 +109179,14 @@
   "repo": "mclear-tools/tabspaces",
   "unstable": {
    "version": [
-    20221114,
-    1744
+    20221119,
+    1528
    ],
    "deps": [
     "project"
    ],
-   "commit": "f25bb670c0f7b3f7555634d19fcdd3eb979ac7c0",
-   "sha256": "0y32r7p4mh56zjhmd5pfkgic3gx0xlwabay690pxzl9sqjpnai4p"
+   "commit": "cf48657fbdb322bb059051737a2515e6f648b12c",
+   "sha256": "1qhsjj4cqr4qs0v5hvj3vvkpw0qbc51g0bna9ylkk9f6g4nl8rkj"
   }
  },
  {
@@ -109035,11 +109346,11 @@
   "repo": "11111000000/tao-theme-emacs",
   "unstable": {
    "version": [
-    20221108,
-    9
+    20221203,
+    429
    ],
-   "commit": "632e735c70b16828b3f50bd415b5e218e9780ead",
-   "sha256": "1h1lskg0nysp3xpzpqn90p05fzvix1dpws5fmrklfbd7m7nzbn2a"
+   "commit": "17ed50416d6f90d0f4a16f30bc0cf5425aed2a9a",
+   "sha256": "0gwscag4wldnalv5w41fln8b2g1jacnsl4df6fgajsjghwcj090q"
   },
   "stable": {
    "version": [
@@ -109166,8 +109477,8 @@
  },
  {
   "ename": "tc",
-  "commit": "9fddfc79ed2c614c33e90ba80f300912fdab88a3",
-  "sha256": "05lnsaizlh4wqjkp0wqcm1756r9ia46as8zf01k8qsi0mm452g6q",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1l73y78k3snx2174kz3zv5gv74f3sm4jfy14l35kgyq8ddw3zfkg",
   "fetcher": "github",
   "repo": "kanchoku/tc",
   "unstable": {
@@ -109250,15 +109561,15 @@
   "repo": "zevlg/telega.el",
   "unstable": {
    "version": [
-    20221105,
-    1528
+    20221207,
+    1013
    ],
    "deps": [
     "rainbow-identifiers",
     "visual-fill-column"
    ],
-   "commit": "870fe3201c14f828cfec0529aa78c110958e9aae",
-   "sha256": "1xrcgkrz8x24wb6k9f5jss6dixdzng1lsyw3jby5r19xsi742fc6"
+   "commit": "b778a404cef3159a16037ea2bc76cefa31015977",
+   "sha256": "14z7zcs30nf75a4v0pf6i18x5lv24wpb60s90qdsc35gfi4s96qq"
   },
   "stable": {
    "version": [
@@ -109371,11 +109682,11 @@
   "repo": "minad/tempel",
   "unstable": {
    "version": [
-    20221016,
-    1017
+    20221127,
+    454
    ],
-   "commit": "7d7adf155760d33b8c391fbf1e99c5be85bab85a",
-   "sha256": "1za73zszj373r8pxf89cwwfrwsf8dy6nxciw11adcccrm92xwdsz"
+   "commit": "1203094cad705b4b9c861eee120e57a5a26e6ef1",
+   "sha256": "01ap4jg0yjnrpqxn5r6mp6pq5h776alcl4a7zhfivrkk50a3zj4j"
   },
   "stable": {
    "version": [
@@ -109386,6 +109697,24 @@
    "sha256": "1za73zszj373r8pxf89cwwfrwsf8dy6nxciw11adcccrm92xwdsz"
   }
  },
+ {
+  "ename": "tempel-collection",
+  "commit": "f5771cd6a865393c809adb1d9b3d58daa32cd146",
+  "sha256": "15syfqr46d5dx7ikdqr1jj74mb6rcij66v5ihhxdhk9acdianzl3",
+  "fetcher": "github",
+  "repo": "Crandel/tempel-collection",
+  "unstable": {
+   "version": [
+    20221128,
+    2256
+   ],
+   "deps": [
+    "tempel"
+   ],
+   "commit": "dda5210d31fa4859d2f539c640b4795007c35254",
+   "sha256": "06q7ix5ycpxa7cgzxbq219lqma90pck2sj78wbidx4z4wl076prd"
+  }
+ },
  {
   "ename": "template-overlays",
   "commit": "8856e67aae1f623714bc2a61a7b4773ed1fb2934",
@@ -109893,15 +110222,15 @@
   "repo": "emacsorphanage/terraform-mode",
   "unstable": {
    "version": [
-    20221117,
-    409
+    20221208,
+    2213
    ],
    "deps": [
     "dash",
     "hcl-mode"
    ],
-   "commit": "80f0433358b79ed4ba88c51829c7359baa1af8b1",
-   "sha256": "0gcxsd9zv47hzq1d5xqblyzgcf7vk215743s7x7ciiiwlg5xndnw"
+   "commit": "e67459fefc871fdbf20e27be8f85b98b10b97b1b",
+   "sha256": "1wrsld0h18fxd79vj5blm851k62ak38w9ax96az47ny8hxql0x4b"
   },
   "stable": {
    "version": [
@@ -110438,12 +110767,12 @@
   "stable": {
    "version": [
     2022,
-    11,
-    14,
+    12,
+    12,
     0
    ],
-   "commit": "68ba6854cce62923446c15e7f638417a8d7da7c8",
-   "sha256": "06nf0cs5cyi69d15471j4mnwbkkli80jnffpkwb23173q2n10h81"
+   "commit": "17b62a6e2b99a8bfeb614d431cb170f591654c56",
+   "sha256": "0q741nc4isdjddi1sr3808ggalimbx4p8vs22fn2nx71wn5gfnfw"
   }
  },
  {
@@ -110768,6 +111097,29 @@
    "sha256": "13adchpry39fv3rz3mnc21hr66d176d52hbgmgh5p8p9ylay7xha"
   }
  },
+ {
+  "ename": "timu-caribbean-theme",
+  "commit": "ab002b78cc839615ea53342250d185438ab16ae7",
+  "sha256": "03yqh3kx1irz68bxbs0zl1sply4b3ikhbpaa088kza1dgdc2nvn5",
+  "fetcher": "gitlab",
+  "repo": "aimebertrand/timu-caribbean-theme",
+  "unstable": {
+   "version": [
+    20221203,
+    1256
+   ],
+   "commit": "9ec69150ede7f0e9dd8083cb4093caae913f9b5c",
+   "sha256": "1720gknqfschzj6g36mm1vswbaxn9c0zzb42sxgr7chsyzasckqd"
+  },
+  "stable": {
+   "version": [
+    1,
+    3
+   ],
+   "commit": "9ec69150ede7f0e9dd8083cb4093caae913f9b5c",
+   "sha256": "1720gknqfschzj6g36mm1vswbaxn9c0zzb42sxgr7chsyzasckqd"
+  }
+ },
  {
   "ename": "timu-rouge-theme",
   "commit": "5062b3e2d0d1b3bdbde2d0f58ca42952e90a9acf",
@@ -110776,19 +111128,19 @@
   "repo": "aimebertrand/timu-rouge-theme",
   "unstable": {
    "version": [
-    20220717,
-    2158
+    20221202,
+    2140
    ],
-   "commit": "bbfc8bbba01e5caa9d11628f0bc2276605c75901",
-   "sha256": "0r2647yll9yx9i5i1j2gqr8ammxll5pc367prs9jz8il6nd4irpa"
+   "commit": "6ec95d29ecfe0e3ed827de697347c5fd046774e3",
+   "sha256": "0hcv2aq17adcr1z5rsswqsnnfrkpb6ffd8rvj47p5zb4b3f9qz1z"
   },
   "stable": {
    "version": [
     1,
-    4
+    6
    ],
-   "commit": "02281cde75ab7e5bb624003dc0de035dc14f2469",
-   "sha256": "1xv0cjiwl86hvyb9f8awjwx14b158qpnlmfxlxn7f0z3lzim9d7x"
+   "commit": "6ec95d29ecfe0e3ed827de697347c5fd046774e3",
+   "sha256": "0hcv2aq17adcr1z5rsswqsnnfrkpb6ffd8rvj47p5zb4b3f9qz1z"
   }
  },
  {
@@ -110799,19 +111151,19 @@
   "repo": "aimebertrand/timu-spacegrey-theme",
   "unstable": {
    "version": [
-    20221007,
-    1029
+    20221203,
+    1855
    ],
-   "commit": "278ff2d30f3c2f657c0a828d177ecb37837386d5",
-   "sha256": "0c879srhnn6fqmsnh9mjfdbrilwrymh8x2wn0w3jw0pp7x3brp65"
+   "commit": "f4b14e3005951f62989e05f67d9c70632163ddef",
+   "sha256": "0qhn5clzxwwb73pqfg32yjyw5a3sgj78w6h955dvvybxcrx1777g"
   },
   "stable": {
    "version": [
     2,
-    1
+    3
    ],
-   "commit": "d8db5dceb95144ad50c1dc3577196eef7a10d5b3",
-   "sha256": "14r325a9qq9xigqbp03dbblc8lnw3hz7hbnmj9d58jshd6avdcnc"
+   "commit": "2848825221964bdd0b0a2e4265a0ab3b4a208cb9",
+   "sha256": "09q4kp84via55h08a2bhd4s7q71xjdnfcbzkvpgxh113614l48b4"
   }
  },
  {
@@ -111143,11 +111495,11 @@
   "repo": "topikettunen/tok-theme",
   "unstable": {
    "version": [
-    20221003,
-    1909
+    20221212,
+    909
    ],
-   "commit": "adef847adc38b9346ccb83df61ebc51e44776dc5",
-   "sha256": "078g924qvkg2bmm456n7ami14sl7lq51ssv2v0vlyd3wzmd637d7"
+   "commit": "9726cf6616217fd92972bf3b754799e4380a54ee",
+   "sha256": "1wndhj9w4hhy2z6kpmr6q10y1vd6ycjw7wsz5vwi7af00jd84l5k"
   }
  },
  {
@@ -111657,14 +112009,14 @@
   "repo": "magit/transient",
   "unstable": {
    "version": [
-    20221118,
-    1443
+    20221202,
+    1727
    ],
    "deps": [
     "compat"
    ],
-   "commit": "804c27f1f585c05a777c288fbcfa1c16a3c0cd45",
-   "sha256": "1krw6rhgc6qvldb83zg021n13gg22l5afddnzpas5z7c0p154dm9"
+   "commit": "c6cf2f2705ab56cd89d807e723ce45b9fcdfb9e1",
+   "sha256": "1x0c5sv52ff2lb60pa3b234hh95117v2jypf7srb8gfwvwniqpxa"
   },
   "stable": {
    "version": [
@@ -111745,14 +112097,14 @@
   "repo": "holomorph/transmission",
   "unstable": {
    "version": [
-    20210705,
-    2152
+    20221130,
+    212
    ],
    "deps": [
     "let-alist"
    ],
-   "commit": "a03a6f5c7b133e0a37896b6d993dd6d6d4532cc2",
-   "sha256": "1znpl4ps0ah6lmrlyha6wbkbvnx90qkvksp5xp87apfb61zqzqwz"
+   "commit": "243d5dc15917df2611fd0c9f288faea17a00a396",
+   "sha256": "1dp1ypz0vwcggp09rwr1d7dh34d05vlxz0mvry9p44g58dc99cz0"
   },
   "stable": {
    "version": [
@@ -112079,26 +112431,26 @@
   "repo": "emacs-tree-sitter/tree-sitter-langs",
   "unstable": {
    "version": [
-    20221114,
-    1054
+    20221126,
+    446
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "df7d7d1a46b5145d4101f6b313d22e815e4f42b4",
-   "sha256": "0a34032r6vdnyg4akvil559q1jx091sbmzaq5l59a20pz8jxw349"
+   "commit": "bf125472c185f098136b26b30d5e74332b4ee46b",
+   "sha256": "0kh11nhg223i95icjng1pv4xg76n4pyg5ynh0bbqprhwh1awshva"
   },
   "stable": {
    "version": [
     0,
     12,
-    5
+    8
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "df7d7d1a46b5145d4101f6b313d22e815e4f42b4",
-   "sha256": "0a34032r6vdnyg4akvil559q1jx091sbmzaq5l59a20pz8jxw349"
+   "commit": "bf125472c185f098136b26b30d5e74332b4ee46b",
+   "sha256": "0kh11nhg223i95icjng1pv4xg76n4pyg5ynh0bbqprhwh1awshva"
   }
  },
  {
@@ -112440,11 +112792,11 @@
   "repo": "volrath/treepy.el",
   "unstable": {
    "version": [
-    20220919,
-    759
+    20221205,
+    2224
    ],
-   "commit": "de1a2ddc3fd7152d0bfbd9e14312ff8a4864ab2b",
-   "sha256": "15dm6ccwr4k8dir384417hn7cg3alczrpx7xqf1sfady7q85xcv4"
+   "commit": "7c4a0d21322506a4d4b2301b4274ec955b429b47",
+   "sha256": "1q5wcnr3lnbk6rcwbjxnvhi11d57g4497pkm059714ca5pflvmlr"
   },
   "stable": {
    "version": [
@@ -112666,8 +113018,8 @@
  },
  {
   "ename": "tsc",
-  "commit": "f07a741d1a14f99a634041cc9b4c200e75461ae5",
-  "sha256": "03g9wyna387bcmqcb1z4g5ybmlsxh3vg24i0x3ynvkm8knj8nl2v",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1vcsha1r99kmcb8zvfabkkd3h1yzq04na0chjxi5c793rx5nl6n7",
   "fetcher": "github",
   "repo": "emacs-tree-sitter/elisp-tree-sitter",
   "unstable": {
@@ -113519,11 +113871,11 @@
   "repo": "ideasman42/emacs-undo-fu",
   "unstable": {
    "version": [
-    20221015,
-    433
+    20221212,
+    1123
    ],
-   "commit": "9a7a297e98114deed6c66f7569b7d0ee4aa2ee0a",
-   "sha256": "1a0w645a79z74g2zh8yffmsjyf4vd1niaw8cq4r5wk8zlgg6dqqn"
+   "commit": "601fed8e4bbed041dea5969600d985c0c17759ad",
+   "sha256": "0pyymj2rzl0jmic6y9gyq2iqzfzclp2xizsj9j5hxm7v0jwlkdh3"
   }
  },
  {
@@ -113534,11 +113886,11 @@
   "repo": "ideasman42/emacs-undo-fu-session",
   "unstable": {
    "version": [
-    20220731,
-    2356
+    20221212,
+    1123
    ],
-   "commit": "48544cb102fd3d761acf92598076b20bbb4075f9",
-   "sha256": "1qyb9ssglg0wnrrpkaqdkrc01f88i976c9fg7hyd7pknfjg7glrf"
+   "commit": "a8f84132f2c6ac35c5a741d2f9912474b429d171",
+   "sha256": "1gq0xcf02jyj9jlay0qfq067a5vpikha3y6mfm60avxhqd685dy7"
   }
  },
  {
@@ -114254,14 +114606,14 @@
   "repo": "jwiegley/use-package",
   "unstable": {
    "version": [
-    20221117,
-    1610
+    20221209,
+    2013
    ],
    "deps": [
     "bind-key"
    ],
-   "commit": "9090080b15486c3e337be254226efe7e5fde4c99",
-   "sha256": "03mqkv63ink2ysy86slac8ac7a5g22bi0pwvxyncfasm43q9d0sx"
+   "commit": "bcf0984cf55b70fe6896c6a15f61df92b24f8ffd",
+   "sha256": "0pmz5x7ghwsjyr4lhaqa53c7190bjqxaczljpsr62s60bn55fdsi"
   },
   "stable": {
    "version": [
@@ -114349,15 +114701,15 @@
   "repo": "jwiegley/use-package",
   "unstable": {
    "version": [
-    20221116,
-    1928
+    20221209,
+    2013
    ],
    "deps": [
     "system-packages",
     "use-package"
    ],
-   "commit": "41bf2aaf8854973d06f79ef69a638d0ef3ccf2bc",
-   "sha256": "0jji4lydv80dl9brbjhf2vyrsf52564nkvlqdrf0xbgaxjh34bnk"
+   "commit": "bcf0984cf55b70fe6896c6a15f61df92b24f8ffd",
+   "sha256": "0pmz5x7ghwsjyr4lhaqa53c7190bjqxaczljpsr62s60bn55fdsi"
   },
   "stable": {
    "version": [
@@ -114440,11 +114792,11 @@
   "repo": "jcs-elpa/use-ttf",
   "unstable": {
    "version": [
-    20220930,
-    1951
+    20221201,
+    751
    ],
-   "commit": "105577c6290934119978e23b168f0b97c9d586ba",
-   "sha256": "143iy63rlibxlyrzxj2qfh3vjwsdgzypimazs7vd6x7l4p45xzrj"
+   "commit": "3ae1dd908c822e98e017ada034181ad3ffebc1d6",
+   "sha256": "0f0gbhv6gi9spfsfwg9bjlz90029r9whzgfaba5qq8f9rs390c35"
   },
   "stable": {
    "version": [
@@ -114464,11 +114816,11 @@
   "repo": "ideasman42/emacs-utimeclock",
   "unstable": {
    "version": [
-    20220710,
-    1024
+    20221212,
+    1123
    ],
-   "commit": "32994d27771f77a384b246e69a621c4d26e27f4f",
-   "sha256": "1zjb0sr4z0qpdivzdpskidxcdl3c6y6f80yim7yfs1bhdd049kld"
+   "commit": "4a54bdb41e808dea01327b360f708c3715698ec6",
+   "sha256": "1iqyp9wxmhymwkqfh4b7iayskxhrxl3irqy6w7b0l731ydf8h4f5"
   }
  },
  {
@@ -114547,11 +114899,11 @@
   "repo": "kborling/uwu-theme",
   "unstable": {
    "version": [
-    20221022,
-    49
+    20221130,
+    127
    ],
-   "commit": "188d74cb279537f476c6f35b4e4f966d38884314",
-   "sha256": "16idjqc6bdqg60mv2h3bgip38j1mpfwpffckpg5vzan9ylsivxxx"
+   "commit": "7c1e7eb0a004b5afd2c3241ccd07df08212c53f1",
+   "sha256": "0l7n2pxdr4kdznn0fic8nqhfjrkikg682ag2jf68639lni802lnc"
   }
  },
  {
@@ -114655,8 +115007,8 @@
  },
  {
   "ename": "vagrant-tramp",
-  "commit": "baea9f16e245aec3f62e55471358c7208f61372d",
-  "sha256": "0ij7k27zj22sl7inx141l4dg0ymywnvyabjvaqzc0xjdj0cky5c5",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0yqy8nz4501wvzb9bqj2i2aimdkp04bnk40p33cwqakrkprg1gfq",
   "fetcher": "github",
   "repo": "dougm/vagrant-tramp",
   "unstable": {
@@ -114751,8 +115103,8 @@
  },
  {
   "ename": "vbasense",
-  "commit": "8e7dd1e985d55149f48e4f93a31fb28ec01a4add",
-  "sha256": "1440q2bi4arpl5lbqh7zscg7v3884clqx54p2fdfcfkz47ky4z9n",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0p9kc10xbbjlk9li1ch9589jykn290npq423xvb7zvj0bgjnfhzh",
   "fetcher": "github",
   "repo": "aki2o/emacs-vbasense",
   "unstable": {
@@ -114851,11 +115203,11 @@
   "repo": "venks1/emacs-fossil",
   "unstable": {
    "version": [
-    20220607,
-    617
+    20221120,
+    908
    ],
-   "commit": "8ce6113aa272583130e5f929fefd67115c8f572a",
-   "sha256": "087na2g22dnyw52cwaxkzdgbl13p2ldvby7lmqg05bm02cmsv9c2"
+   "commit": "e059ca466cc8914757c6bdb26fa9cc6b0820a9c1",
+   "sha256": "0bsb1wv581cwkl46vqm6r726fikv701rvzgx2nqr2ws07p9y4v99"
   }
  },
  {
@@ -115375,8 +115727,8 @@
  },
  {
   "ename": "vertica-snippets",
-  "commit": "d3c8cb5c0fdbb6820a08091d8936dd53a3c43c56",
-  "sha256": "0044qcf6dyxp2h14ij6w19zs7ikx9xalfrz6jqbl8sy35wcihmhn",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1d39q0i1nzmcc36pmiavz10q2fi72mxmgn454qasl07lgsqyg795",
   "fetcher": "github",
   "repo": "baron42bba/vertica-snippets",
   "unstable": {
@@ -115995,11 +116347,11 @@
   "repo": "emacs-vs/vs-dark-theme",
   "unstable": {
    "version": [
-    20221024,
-    1544
+    20221121,
+    1655
    ],
-   "commit": "94694257af1831359e645ae87a88437457d2fc49",
-   "sha256": "0cdywisdy3696qk5861gckd7pnkca7asnxnp2f24y384g2gjhpnp"
+   "commit": "286271bb868058804992b7ee616001625cd9f693",
+   "sha256": "15qn74y5lx9vb6js7vmw03grdpfwv2261nshmvx3b0w0ynspagck"
   },
   "stable": {
    "version": [
@@ -116018,11 +116370,11 @@
   "repo": "emacs-vs/vs-light-theme",
   "unstable": {
    "version": [
-    20221024,
-    1546
+    20221121,
+    1654
    ],
-   "commit": "344a4dc59ecb25be772b5a15f07b448f3eb339b9",
-   "sha256": "0xskb48klafspqwymfy9x708lxsgymd3r054nmalnl2z4q1wvh7s"
+   "commit": "204c9d59ce6081294fa02542dfbbd5e95b8bb172",
+   "sha256": "189n4pcy9n9dw8n2sgzbaw2pz5lgzj1gva45cn2d5y7pfzy38z1w"
   },
   "stable": {
    "version": [
@@ -116056,11 +116408,11 @@
   "repo": "ianyepan/vscode-dark-plus-emacs-theme",
   "unstable": {
    "version": [
-    20220320,
-    530
+    20221121,
+    1846
    ],
-   "commit": "cec18a9d816fef372a4e70f6ad1e16a42aa93b06",
-   "sha256": "1byssa2rv2j9s3m10v7ihi1avqkjc5wqj62393wkp85k73z9v3dq"
+   "commit": "f33e1f92f6b34bbd7ecc81cb4c6d48f9cab393d9",
+   "sha256": "1s2jp3s6vnhdhdv53sp4qkpg19pxfjgwgpch9xc5nqb7ljk22fqx"
   },
   "stable": {
    "version": [
@@ -116238,8 +116590,8 @@
   "repo": "d12frosted/vulpea",
   "unstable": {
    "version": [
-    20220714,
-    1856
+    20221128,
+    633
    ],
    "deps": [
     "dash",
@@ -116247,8 +116599,8 @@
     "org-roam",
     "s"
    ],
-   "commit": "8070a599583f0126a089f386e35df62451e51a91",
-   "sha256": "1zwgsg8p1xghzzim1kpzijin098p707skhwm38cgv258hp4sgw22"
+   "commit": "bee9bda6a17657155d233e375a2cae693fbe8676",
+   "sha256": "1j075p8716kfqd68rlfcax3rv8a2aggmz0m8hw3kic91q7psnb7m"
   },
   "stable": {
    "version": [
@@ -116353,11 +116705,11 @@
   "repo": "emacs-w3m/emacs-w3m",
   "unstable": {
    "version": [
-    20221116,
-    2331
+    20221206,
+    2328
    ],
-   "commit": "b1642c87fe83700a929aebb774c89071e23c84e0",
-   "sha256": "1qblbxv4zbyv2ax1m42wfh1nx6bpl7snixx0whg8jiiqmk9sy6rb"
+   "commit": "4f278108c0d88fc8d7bc93beb5e283b98fff6efe",
+   "sha256": "16vxx8jwgb1ln22110qscpa98hpzz37v25sv9q3s9npz5ihl9k5z"
   }
  },
  {
@@ -116612,8 +116964,8 @@
  },
  {
   "ename": "wanderlust",
-  "commit": "426172b72026d1adeb1bf3fcc6b0407875047333",
-  "sha256": "0lq7fvqc0isv49lcm7ql6prc3hpcj5cx4kf8f4gcnfv5k8159cq9",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "03lv7fzwh3s87m8sf0jj69c7nsagj0bkiysjdn8l2vgh5br0pvzs",
   "fetcher": "github",
   "repo": "wanderlust/wanderlust",
   "unstable": {
@@ -116835,8 +117187,8 @@
  },
  {
   "ename": "web-completion-data",
-  "commit": "604f155a3ce7e5375dcf8b9c149c5af403ef48bd",
-  "sha256": "1zzdmhyn6bjaidk808s4pdk25a5rn4287949ps5vbpyniaf6gny9",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "07bz8gkyqg4clifnrxqgwn2h3rd73607m6w86ni8vzni02s24wqd",
   "fetcher": "github",
   "repo": "osv/web-completion-data",
   "unstable": {
@@ -117019,8 +117371,8 @@
  },
  {
   "ename": "weblogger",
-  "commit": "e8ccb10a5d1f4db3b20f96dee3c14ee64f4674e2",
-  "sha256": "0k0l715lnqb0a4hlkfjkyhr8i1jaml8z2xzhal7ryhjgvf8xinvs",
+  "commit": "ed9e52d5ddfca4fe7f139eff949596ad76c21002",
+  "sha256": "1r7xi5bm4b3b2zrcfk5k6lhbkp6bwl4zi08bzndywnz0bd5j15si",
   "fetcher": "github",
   "repo": "hexmode/weblogger-el",
   "unstable": {
@@ -117404,6 +117756,21 @@
    "sha256": "00cwqzb94jlq4mwgv8z7r3mn0a6mhq95z6j189kacq9g4473zh8d"
   }
  },
+ {
+  "ename": "wgsl-mode",
+  "commit": "4861b04693f404acadecf938117a27aa6e7f3f2e",
+  "sha256": "12k311nsv57mrxwhfc0lmp4f8avhy2b23blyqydnrmijl841a0zy",
+  "fetcher": "github",
+  "repo": "acowley/wgsl-mode",
+  "unstable": {
+   "version": [
+    20221127,
+    2129
+   ],
+   "commit": "e7856d6755d93e40ed74598a68ef5f607322618b",
+   "sha256": "0344db2kx1hw1gr971iqxhwy7qzn2vfkjgg8ccla9zsf22nlqxk3"
+  }
+ },
  {
   "ename": "what-the-commit",
   "commit": "9af2c90af887e37c080a4a70e84ec5691c599d94",
@@ -117662,11 +118029,11 @@
   "repo": "akib/emacs-why-this",
   "unstable": {
    "version": [
-    20221014,
-    1653
+    20221129,
+    817
    ],
-   "commit": "258f010001b4d3da89eea56b329f9f24bed0f6ce",
-   "sha256": "1pcfcbh55a26si8hb2hbgax7iww7nhcgy9m93ncikxhwrk8s8k37"
+   "commit": "5203d9379afaf6703746823a580c804e1dd98e08",
+   "sha256": "0ng6z0w6qx4bhgndg14qiabv8qh1vgxdqqzgf0ngidyrm4n43rpp"
   }
  },
  {
@@ -118163,10 +118530,10 @@
    "version": [
     1,
     0,
-    7
+    8
    ],
-   "commit": "3c9e708df324289f39ada9f1f8beae7e7a84f326",
-   "sha256": "0fxngiy8dmryh3gx4g1q7nnamc4dpszjh130g6d0pmi12ycxd2y9"
+   "commit": "49630734fdd8dcee906ce405b1ca406b43c34040",
+   "sha256": "1hqwdmx081icv516cyndjkwvgr7b41hi5qdaylkv0jran35jwjiw"
   }
  },
  {
@@ -118207,14 +118574,14 @@
   "repo": "magit/with-editor",
   "unstable": {
    "version": [
-    20220810,
-    1159
+    20221127,
+    2243
    ],
    "deps": [
     "compat"
    ],
-   "commit": "14a958d4f2fc932db1c1af30ca405e6570d60e24",
-   "sha256": "1m5cw9z4jl3rhfsf31g8k27bj8yvhll2lm0hk3l3djgqz0ay612r"
+   "commit": "4da109748da0828b79198701eb641d5b724153ce",
+   "sha256": "118qg4h71lrmwdn16gy4hiclcbd7zsmnn04m6l4xb9hmx76z14xl"
   },
   "stable": {
    "version": [
@@ -118421,8 +118788,8 @@
  },
  {
   "ename": "wonderland",
-  "commit": "ed02d5e4cba10023ebc7c26f90ba8d1e8ee32a08",
-  "sha256": "1b4p49mbzqffm2b2y8sbbi56vnkxap2jscsmla9l6l8brybqjppi",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "0vjbhj2c80lkbdqm4cpwb31jcd8agk75js5ca0dn6jijg9amcw2j",
   "fetcher": "github",
   "repo": "kurisuwhyte/emacs-wonderland",
   "unstable": {
@@ -118521,14 +118888,14 @@
   "repo": "martianh/wordreference.el",
   "unstable": {
    "version": [
-    20221114,
-    1300
+    20221121,
+    1318
    ],
    "deps": [
     "s"
    ],
-   "commit": "31d5c2c06f07a695d41212760726bd5036297405",
-   "sha256": "1q5g5j63z2j43zfiyr76gq12mkslp194mhnmljsnfv4c0gbgihwj"
+   "commit": "5c1bb812ac68be341b87c119cce89aab314b8f05",
+   "sha256": "1i5ivh6bzsiby8ban8a0gl5s9rlczzhi4irmh8lbis8hs9yc21ik"
   }
  },
  {
@@ -118607,8 +118974,8 @@
  },
  {
   "ename": "workgroups2",
-  "commit": "4f9cfb740cce05a6805d9a047e4c1380305da4df",
-  "sha256": "0vhj6mb3iflli0l3rjlvlbxz5yk6z3ii5r71gx0m4vp4lhxncy3v",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1dr0sx92mm9gybdn3gq64lkr3gsphdxazp09vkiyaabvk2hwv4ng",
   "fetcher": "github",
   "repo": "pashinin/workgroups2",
   "unstable": {
@@ -118640,14 +119007,15 @@
   "repo": "akib/emacs-workroom",
   "unstable": {
    "version": [
-    20221114,
-    350
+    20221212,
+    1037
    ],
    "deps": [
+    "compat",
     "project"
    ],
-   "commit": "b81e76e0a39937b7544bf77cbff16cc8c239b58f",
-   "sha256": "137nc6zm8fnj1ymvmrmkm7y41132cpfr6i8akzj7sj8jmvayzv98"
+   "commit": "a00e8561cb2c06416346b455298bd9f6620b7d8c",
+   "sha256": "1h64qwk2pamfjcfhi7ph1dwf1jgs2h312klmhjaimaam0x20agwr"
   }
  },
  {
@@ -118956,17 +119324,17 @@
  },
  {
   "ename": "x509-mode",
-  "commit": "27145423eb4e68e006ef96868a35b99d119a3099",
-  "sha256": "15k3pxj3a2vaf64cl2xrzzlvzbqzqc29qyfd8brhq6yc69snr0vj",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1i3sv9m5kzxchdbdwv87jn7iillw7bk8vh1dzy4j4cxwl17gkfb0",
   "fetcher": "github",
   "repo": "jobbflykt/x509-mode",
   "unstable": {
    "version": [
-    20221115,
-    1401
+    20221209,
+    1053
    ],
-   "commit": "814114b3dfe44ac477831c8ca5da0050a9d0fdf1",
-   "sha256": "0p0l8q1m3mj9lfss2sjbglpcp4dxzf46zjl9c2vzqf2v7hxlps2a"
+   "commit": "916c2a542dc25ce70896e2cd665b0e837a9f10d0",
+   "sha256": "1ks45xhsq4q9856z9dsn5n72gfghjbid2vyny3h89xxvih1mjjvf"
   }
  },
  {
@@ -119427,11 +119795,11 @@
   "repo": "ideasman42/emacs-xref-rst",
   "unstable": {
    "version": [
-    20220710,
-    1033
+    20221212,
+    1123
    ],
-   "commit": "e1dd4439e535185a0cd195bb392f70982cf5aadc",
-   "sha256": "0snl51bnm69zwb8wm8yr0xr263m2sr6f2b1d30p1yp0p0jv40i33"
+   "commit": "132bda83cfecb524a8c7553b2c57f534f6fc4ff5",
+   "sha256": "1lzch0qlv6awfphvcr5lbm4n5i9ycbbzbza1kbypb6xbyxzbafjr"
   }
  },
  {
@@ -119442,11 +119810,11 @@
   "repo": "martenlienen/xresources-theme",
   "unstable": {
    "version": [
-    20190108,
-    1851
+    20221208,
+    2015
    ],
-   "commit": "5239acb51aa2dfa89a207e57012108d8fcf60562",
-   "sha256": "13pls0f85n5rpbrbqcmrmcznv9hxiaglrnwpzivrli33cba92fpm"
+   "commit": "76532fc4330e9e31accc580708514b83b15d70a7",
+   "sha256": "1ilvjdz7j2s1flq4ivn7lcq47d4lshn24sn9qmzj7nln2qz63r7n"
   },
   "stable": {
    "version": [
@@ -119483,8 +119851,8 @@
  },
  {
   "ename": "xterm-keybinder",
-  "commit": "656f8e27b4e6055a634249f134a4fc0667fa0e95",
-  "sha256": "1n0zp1mc7x7z0671lf7p9r4qxic90bkf5q3zwz4vinpiw2qh88lz",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "13bgkmdl3ijm5i6ks5rgld6a73b8plsr7s7njp7daiy6krckd98a",
   "fetcher": "github",
   "repo": "yuutayamada/xterm-keybinder-el",
   "unstable": {
@@ -119759,8 +120127,8 @@
  },
  {
   "ename": "yaml-imenu",
-  "commit": "71e7c2df9e34093ad2634d5a56133fa30126fb5c",
-  "sha256": "03r7020gyr96m1z7p947nb7z8szzlkqv21g1hm10sqa8qp7k0qli",
+  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
+  "sha256": "1w3kl28lvcq8y80gxx7kaarb715434xah5z1i9n5nav1fg89r37z",
   "fetcher": "github",
   "repo": "knu/yaml-imenu.el",
   "unstable": {
@@ -120144,11 +120512,11 @@
   "url": "https://www.yatex.org/hgrepos/yatex",
   "unstable": {
    "version": [
-    20220929,
-    123
+    20221201,
+    2342
    ],
-   "commit": "923a6c0183be469fb4f94b1258527f2ca1cc5b79",
-   "sha256": "0f5xgzid2bl0qy803vzy1dn8hiq022rbdq2lnj4zxjcvz9jd5cm7"
+   "commit": "38a414d755c1b25097898224170d6ce6891dd863",
+   "sha256": "12x0didlarkx9z5dilshq9jhr3rlvvdpck9mzf90021rbjwvkr95"
   },
   "stable": {
    "version": [
@@ -120898,16 +121266,16 @@
   "repo": "Vidianos-Giannitsis/zetteldesk.el",
   "unstable": {
    "version": [
-    20221009,
-    2122
+    20221121,
+    1811
    ],
    "deps": [
     "hydra",
     "major-mode-hydra",
     "zetteldesk"
    ],
-   "commit": "7d99ea13b8187cea1cc6c44fc70100a2fdd8ed15",
-   "sha256": "178dvb1ais0p87xf7lqnvax9fs066zdlxw0hsaplyrfwlb6p3k4a"
+   "commit": "b3e1479286932c59d951c68682675137acd834f9",
+   "sha256": "1plph3ha1prq7p5cf75d9nm6l1sv0mhd5hl3b6v15jk54mfxj7hw"
   },
   "stable": {
    "version": [
@@ -121058,11 +121426,11 @@
   "repo": "ziglang/zig-mode",
   "unstable": {
    "version": [
-    20220521,
-    1148
+    20221127,
+    856
    ],
-   "commit": "dbc648f5bca8f3b9ca2cc7827f326f5530115144",
-   "sha256": "0hwkkwhc5b2pzyqa2h0xw8wxijsrp1fk70fhyv8hx19shzlc4la3"
+   "commit": "a4e1ce7296c11e668487ed9962be358755b9a6fc",
+   "sha256": "1ggjjhx70a4indvd50jvw15h66l8wc29vajyvhrfr878zcnkccc7"
   }
  },
  {
@@ -121113,11 +121481,11 @@
   "repo": "localauthor/zk",
   "unstable": {
    "version": [
-    20221104,
-    1238
+    20221121,
+    1252
    ],
-   "commit": "509b84e2eabb42f951e3a0a4f94218c285e3ac0c",
-   "sha256": "01pd24m95cdygnwzqqfz3k4jx7h0ibkjlsagalqckri2vpp1q03i"
+   "commit": "afddac4018c8cf8d8088b4ca128adb01a872e741",
+   "sha256": "0xmxfkrkijh0n73g0gpynb9rmrxf4mhmk0pwmf2q53wmvpvyn6bm"
   },
   "stable": {
    "version": [
@@ -121155,14 +121523,14 @@
   "repo": "localauthor/zk",
   "unstable": {
    "version": [
-    20221107,
-    1204
+    20221209,
+    1331
    ],
    "deps": [
     "zk"
    ],
-   "commit": "8cc0ca548f8fc1930bbc14b273b8a30df0c6327c",
-   "sha256": "0akqvgvlkfv05dl2d11gkb3ym38l1apsdp3d7l8sli7jdwqrhiaf"
+   "commit": "34fb7d2efffe3f0a9318da3fd3a055e805518b3d",
+   "sha256": "1sq1mvnnh0ynq7yn9q35dw188mlg5kzb0afd2fc10mirwryimwqi"
   },
   "stable": {
    "version": [
@@ -121184,15 +121552,15 @@
   "repo": "localauthor/zk-luhmann",
   "unstable": {
    "version": [
-    20220820,
-    1643
+    20221210,
+    1227
    ],
    "deps": [
     "zk",
     "zk-index"
    ],
-   "commit": "304536486ccae8129dd681265d199062f2026891",
-   "sha256": "1b4nmf7dicp11hn7sp0p1j5wg5fix9fg32wky29wgr8p3qsnr9wl"
+   "commit": "d797ce0a143e3bf40d767fa47dee914dd3a2645a",
+   "sha256": "1kqc6v3c3wkisz8b95727r1qj6gh9yqc9s45gfqc0n4nlh63lz15"
   }
  },
  {
