From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] melpa-packages 2022-04-14
Date: Thu, 14 Apr 2022 14:02:18 +0000
Message-ID: <168638.patch.243a9656cc63@nixpkgs.nixlore.dev>
In-Reply-To: <168638@nixpkgs.nixlore.dev>
References: <168638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168638/commits/243a9656cc636d8db3fd9a0bbdcc3b1bdf4653cf
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/recipes-archive-melpa.json | 3998 ++++++++++-------
 1 file changed, 2254 insertions(+), 1744 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index 1de739b5645c..f6f82db01a5b 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -153,8 +153,8 @@
     20210929,
     1510
    ],
-   "commit": "9ad2d18252b729174fe22ed0b2b7670c88f60c31",
-   "sha256": "0zkv4xvw1jdsfxqqkxskl2l380gfs13n86hj4hhzrqf0sb6aymws"
+   "commit": "93e5ed8c495794d1ba3c04b43041b95ce01079b1",
+   "sha256": "17wxgssx5myvmxxjwd455sl47sb9wblh8npm5wg199j1d8z097w9"
   },
   "stable": {
    "version": [
@@ -1893,14 +1893,14 @@
   "repo": "minad/affe",
   "unstable": {
    "version": [
-    20220308,
-    1016
+    20220407,
+    2313
    ],
    "deps": [
     "consult"
    ],
-   "commit": "36d8654a8d7e862d2e64f6bece370e664218ab1a",
-   "sha256": "1wj63vqr5vf2mzwsx1j837ahjkj0p20zn4vkxl52rxdl8m01m2yv"
+   "commit": "5dd63fd156577aa7e9a3a631e2f48444565f463e",
+   "sha256": "09glzw3h2miqlnr1g7311nz909wgdphi50c6j1npzm68vi4xpnyp"
   },
   "stable": {
    "version": [
@@ -2347,8 +2347,8 @@
    "deps": [
     "flycheck"
    ],
-   "commit": "1bcc7c68abcd6471604c9b7fe7f85b0878bbd435",
-   "sha256": "10kpdra8m015xsh7w25v18zd62csayji0p5jqgif20bw6g8g20a7"
+   "commit": "c8ab1ec50f7c62fb42a78c0617624b91ba62a162",
+   "sha256": "1jvy66cw9vb5nv0bmzaliqdhjxkkwzz2ydq6zkwax5p15y81sw0q"
   },
   "stable": {
    "version": [
@@ -2513,14 +2513,14 @@
   "repo": "iyefrat/all-the-icons-completion",
   "unstable": {
    "version": [
-    20220106,
-    1310
+    20220409,
+    1204
    ],
    "deps": [
     "all-the-icons"
    ],
-   "commit": "9e7d456b0934ecb568b6f05a8445e3f4ce32261f",
-   "sha256": "04bnmmd6lyx0p39sgymqvmcy7bk8mr7sikbpy49adxi7d2891ldg"
+   "commit": "286e2c064a1298be0d8d4100dc91d7a7a554d04a",
+   "sha256": "19q35l8ljsgk5f5pcxals2wr7mq4gs278y8bhy983gnlwm80ww43"
   }
  },
  {
@@ -2585,8 +2585,8 @@
    "deps": [
     "all-the-icons"
    ],
-   "commit": "66317e945dc63b7947b99162d8c482ffe936ff96",
-   "sha256": "0wdlcgr11yq0f8ld8fkks51fbf63d8ddm2firga0402g5gs8ybqc"
+   "commit": "21d5859f1412413f165e0ca44f6002902409a9f9",
+   "sha256": "0a5ny68g82rwjd262ni4dflq1mgv6i99fgxbbp5m2w781mvcgl7a"
   },
   "stable": {
    "version": [
@@ -2641,28 +2641,28 @@
   "repo": "seagle0128/all-the-icons-ivy-rich",
   "unstable": {
    "version": [
-    20220324,
-    317
+    20220411,
+    222
    ],
    "deps": [
     "all-the-icons",
     "ivy-rich"
    ],
-   "commit": "498ea281656569593b8fe4b47162447767daf408",
-   "sha256": "1zpqvzg76i5k48a2qvafls7fg3y0lrwfk9im0zhngczjy5gadldq"
+   "commit": "b2fc7db5432431e56babb3440c7a4aab8ff0744d",
+   "sha256": "1620wmakvgnar61np80jsr52gixxir70fmbf70kn2kv0ybza1ngw"
   },
   "stable": {
    "version": [
     1,
     7,
-    0
+    1
    ],
    "deps": [
     "all-the-icons",
     "ivy-rich"
    ],
-   "commit": "a866ed554932d4c52f802b2235e6d5c3382d8a67",
-   "sha256": "0id821qis6yqaicr0dv2cxyfdy8dh0m5xp7zbfrgnbzk1ah0npd5"
+   "commit": "42dead856fe4647fdc18bc5a8b64440f03026525",
+   "sha256": "167hwik7mjlvq502r0kx8hcrpizcyv532g5j3jayp5rvv2x6zwki"
   }
  },
  {
@@ -2676,8 +2676,8 @@
     20210306,
     1040
    ],
-   "commit": "a7dc21078e25dab2b054d64e5b40ecce2878edb2",
-   "sha256": "12q9wddkynl90hl8vcy69hwl2g9flfz7r4fsp81bwc3vv130s7cg"
+   "commit": "6503bf0e5429a51906fb1db94941a4fa678bf9b1",
+   "sha256": "0dypf86x9i1lcqn1kqg5dk3h5bs1k5psw2w4al6c6iy9765ws3b4"
   }
  },
  {
@@ -2715,8 +2715,8 @@
     20220212,
     1526
    ],
-   "commit": "490f9b781d6aa2be376b01326b4ccdea756ff382",
-   "sha256": "1bp5rcqni80izky8mzg0bmf8q8n3niwhjix6jsa9w81584kmcaha"
+   "commit": "68d4f3bc6a29b3941f43bbc8067aa8870023cffc",
+   "sha256": "14asfxn6sa55gcvlp2ixim742w5c2s0nnk42sjzrx75xsl0fasrs"
   },
   "stable": {
    "version": [
@@ -3229,11 +3229,11 @@
   "repo": "bastibe/annotate.el",
   "unstable": {
    "version": [
-    20220225,
-    1955
+    20220408,
+    921
    ],
-   "commit": "5bf59f80389d03f11bc0daa7b9cb24a0bc29f6c5",
-   "sha256": "0xkv0b8d8zywv86160bxhb5z7v401lzgqssagk08rzvb3vrrjf31"
+   "commit": "a3d42262f518a52e221c038cca3c1630ea90db25",
+   "sha256": "0vxyqkhdsvl2rch0ln3jbrs6wn96lbwn5bhpgrvr93bh6lzq3zl4"
   },
   "stable": {
    "version": [
@@ -3271,18 +3271,18 @@
     20200914,
     644
    ],
-   "commit": "724723ed0a6b179398f4105f5eb5ea088d1bac4a",
-   "sha256": "0qzg5qhf3p4ifspbz6l1yj4fl6sdgbi74kprql20sx9y58dyhamd"
+   "commit": "505464961f07f0991263708fd8cbf5f7ad12f53f",
+   "sha256": "149g366ijc7aqglf27xsy806az8r2s8s6p8w8rx4wvdrhds2wpl7"
   },
   "stable": {
    "version": [
     2,
     6,
     2,
-    1
+    2
    ],
-   "commit": "59c7944b1a2e8015e473eb1932353818614a1e5b",
-   "sha256": "0p6jh8hyyf7xg0sni2rchck2fd1wyr5v106dfxxm09krxxawh0nh"
+   "commit": "442c76badc353d1b621243c43293106f60f7d746",
+   "sha256": "0kskd56y71p4w1bgr15szbzjl05kfxpf1cs4bd9dnwdwfp5s0ygw"
   }
  },
  {
@@ -3624,19 +3624,19 @@
   "repo": "raxod502/apheleia",
   "unstable": {
    "version": [
-    20220114,
-    2329
+    20220410,
+    2121
    ],
-   "commit": "9ed3c9d72ada133426a40bac6f4a719706d99532",
-   "sha256": "1zg1yk6g7kx22vxg74srzkxgw4880lwf6aifxgz058v3fhk0zgks"
+   "commit": "806210414b84549f1c19d2df94a4a0491a581f2f",
+   "sha256": "0y3iyd5p0sbwijqhpsnlfrvg3ra19cqkmv9q0jshy74k674gwpbs"
   },
   "stable": {
    "version": [
-    1,
-    2
+    2,
+    0
    ],
-   "commit": "443f5aeb1a7115a2db7af4a0a66e111c13d4252c",
-   "sha256": "06i912zybc6c1djb9xqfqydl6achgxsmx6hjy50y9lxc0f2p5py9"
+   "commit": "84b04329d7c0ddf41e41433b3f732714995a2bfd",
+   "sha256": "0kd0aydpfvxzq8qc6cknx11hcc6vwp7lxzjwbkcr5w4jynza59v1"
   }
  },
  {
@@ -3699,11 +3699,11 @@
   "repo": "alexmurray/apparmor-mode",
   "unstable": {
    "version": [
-    20211014,
-    2319
+    20220411,
+    648
    ],
-   "commit": "9d1937af52cd8ecfeec27185644ea8cbf0dc1c08",
-   "sha256": "1kzvqxz0m2lgcm0whb121g1580vi7bvk4fj780d5xqqqlv0091a0"
+   "commit": "abc2a6adf563b89daee9f8fa07a71d78957defdb",
+   "sha256": "1gyvz9659r3563hn68644v4lahnsa0ax9np31p7y4p8j6mhsc0y8"
   }
  },
  {
@@ -3741,8 +3741,8 @@
     20210802,
     1715
    ],
-   "commit": "9b4b41cac699e85cb36bd0e4ef2cb39f7af1cf3d",
-   "sha256": "1khbqp8iqm6p5a83bvcvdiykd9qpa4c2545l3sbb5q3qg8js67cn"
+   "commit": "1221be63e78c6cfe1af31e01b0909eeb08d9cc9a",
+   "sha256": "0dgzk00kq5a6bxzwjzvhdn9h8vsij5n4in7lni9nv0qmqc0p3hm2"
   },
   "stable": {
    "version": [
@@ -3761,11 +3761,11 @@
   "repo": "vietor/aproject",
   "unstable": {
    "version": [
-    20190730,
-    152
+    20220410,
+    541
    ],
-   "commit": "b534e2a62738ad59a8a3cddd386466c145dad3b2",
-   "sha256": "08nhfa845cn20kx0q9rchs24imfmvpywi1b8mn40d1lw587yr519"
+   "commit": "13e176ee69851403bec6471c5cceed17b7912b6f",
+   "sha256": "1kb1vlqla4l2mixkd5awmgbh0bzwbngj8sq5mjvrw6slf7i35xjn"
   },
   "stable": {
    "version": [
@@ -3784,11 +3784,11 @@
   "repo": "waymondo/apropospriate-theme",
   "unstable": {
    "version": [
-    20220323,
-    1703
+    20220411,
+    2036
    ],
-   "commit": "7bcabbbbef2cb1dd12917f248402565b557d8f60",
-   "sha256": "1frlcjd82g0m3aj3wi45gv5gzqy16frj7as22v4c07b78xg1mzks"
+   "commit": "0f8ff945942ecb036691ce4400c664a16545c491",
+   "sha256": "104inw43k4rmrjr4fl64phr3phlmnvdrmqrr7zjiqc1h5rj6qn57"
   },
   "stable": {
    "version": [
@@ -3895,8 +3895,8 @@
     20220314,
     1647
    ],
-   "commit": "379dddfbe4e801df6fdb81a55528fab6c7dbb78e",
-   "sha256": "1w505zv614xsc0bjc0539fw68x88vfxmd8k9mnp5364pvjfc7g87"
+   "commit": "515d2230352fffcc982ae2e322d95cbee6aca760",
+   "sha256": "1x8mwhfwcpbwaha5qb5hnl6ga29cbi27a26m0q4840agpr53s1km"
   },
   "stable": {
    "version": [
@@ -4336,8 +4336,8 @@
     20201026,
     339
    ],
-   "commit": "3f4b12016bd1d0115207013ebc3f02fa7f50917b",
-   "sha256": "07gf5p6c78kxyji4q89gz2ffyixdccn5h610d7nidiiix1bwvh1p"
+   "commit": "bc04527ce11d15117130b3f2932b4ad9176c8062",
+   "sha256": "09kpk1k5sn5jc6xpsp2imljsi0cbcqxhblsff1bzcksxnmnm3jdk"
   },
   "stable": {
    "version": [
@@ -4360,8 +4360,8 @@
     20210731,
     609
    ],
-   "commit": "7e07005dbbca6a5f409f37af37e5f5f81d057ded",
-   "sha256": "1mm9xfsk2kgqfy29k27b5z43j12nkpx1ssgp4y9k6bymrgbfx08v"
+   "commit": "d9d3f49fc8c5c650527ff5a0c6e2baa3f62a4332",
+   "sha256": "0lly3djprmxr6chifr3apsjqkvv39yx8g6572c2hf03242s0663z"
   },
   "stable": {
    "version": [
@@ -4661,8 +4661,8 @@
     "keytar",
     "s"
    ],
-   "commit": "f235a34306e230dcbf60f63e19fdc3b06425f7cf",
-   "sha256": "1pa4syiq7ds1hfpi268krlkyi8vl7hfr23md2x16zh0wlnsxnpm2"
+   "commit": "a5240ecbf07a503ce13a648a02bf53da6aeaffd7",
+   "sha256": "0f3mgvvfainfmg60rp5bg24mgjx8jjwvvn6mdqf9q6ypbc1bcdxk"
   },
   "stable": {
    "version": [
@@ -4767,14 +4767,14 @@
   "repo": "emacscollective/auto-compile",
   "unstable": {
    "version": [
-    20220111,
-    1108
+    20220407,
+    1522
    ],
    "deps": [
     "packed"
    ],
-   "commit": "3b4d94b020a2557e439233dbaa9d83fdea68f05a",
-   "sha256": "1zymk8kzw1mvkasf0dryy2sbwxdr8ppr0a4j5r69y108dmvplqwn"
+   "commit": "597969e4aa0ef18751d6a51cb59dd06d41317445",
+   "sha256": "109hmij1y4l4l7j3fyysnjwkxwvqwp5g84jq8jdikrdif4kylxwj"
   },
   "stable": {
    "version": [
@@ -5147,8 +5147,8 @@
    "deps": [
     "ht"
    ],
-   "commit": "939aa7f58c555a05451238e40c34bc8da0150870",
-   "sha256": "1rqphhfvi91vgqqxahgm2zkxk12dvqxvqgraqgagc75xpqsgw423"
+   "commit": "cb52226184bbaf37231c1be2d65466d20949b79a",
+   "sha256": "1yy03dn9bgmq8r01fr0pl35hmfjy1blxfbq92m4ha8xwjc46x00i"
   },
   "stable": {
    "version": [
@@ -5297,8 +5297,8 @@
     20210805,
     1344
    ],
-   "commit": "5551157ab81b55322e7787ce16ba84162933aece",
-   "sha256": "18zrh7s8xn9spr5lg5zasdb3rkldnvmhi31z08d4rxjfpfhikcql"
+   "commit": "84812796da212fd31ac534336d6d2a7a99a0ee43",
+   "sha256": "03kihmfvihirm5rp9zirbxsxj3xw0rsbc37fg4lkbipiklrw5l8n"
   },
   "stable": {
    "version": [
@@ -5710,8 +5710,8 @@
     "avy",
     "embark"
    ],
-   "commit": "b80d96ce0ab79e73829322e46c6d7493eb2b8c34",
-   "sha256": "1jsynjl0y7w0jqxqlibg8m4rwzv9lxj443m6dlac6zncz8plnizp"
+   "commit": "ab778510d5db9935a2d436b13d98c47b824172ee",
+   "sha256": "1w2jiv8wffm4lf22bkc4znbk20jarnpwl5483jd3bfg712ykqcsq"
   },
   "stable": {
    "version": [
@@ -6043,14 +6043,14 @@
   "repo": "tarsius/backline",
   "unstable": {
    "version": [
-    20200104,
-    1851
+    20220331,
+    2327
    ],
    "deps": [
     "outline-minor-faces"
    ],
-   "commit": "dc541a6daf82ab73774904ae9ccecd13e3c2af48",
-   "sha256": "0410p7144k2kh1bz050h45zrfd98j10sbx409la5x01l9xrmb03y"
+   "commit": "5610466a2d2d526a8338dd3b2ffabb9031485a42",
+   "sha256": "0ma1dfr6cf108whh6slgmshyk2aag6q8z2xm9psk6xrka7wm8yaj"
   },
   "stable": {
    "version": [
@@ -6298,11 +6298,11 @@
   "repo": "szermatt/emacs-bash-completion",
   "unstable": {
    "version": [
-    20210821,
-    1941
+    20220328,
+    844
    ],
-   "commit": "c5eaeed156ab906190c662d491269230967104b1",
-   "sha256": "0r221iirqsbz13s76r68i496izbirrvcw8ql3wsh205zmxa3jqg1"
+   "commit": "29b5fc860a5b0db9828acfceca09b773fbdb8e8a",
+   "sha256": "1gj62v4j3s21kbm1zapb7scv1zh4q9k1jjpgrr4wy0fqk7gzfprq"
   },
   "stable": {
    "version": [
@@ -6538,19 +6538,21 @@
   "url": "https://git.savannah.nongnu.org/git/bbdb.git",
   "unstable": {
    "version": [
-    20220224,
-    403
+    20220328,
+    1456
    ],
-   "commit": "00a003c9a3788c3a0fe8bd89b827b4e9bbdf2261",
-   "sha256": "0iskn78ynz24wdbq1ja24m0pqcbhb4dfipnxx0nijdsbf6xpj37r"
+   "commit": "a50c89a6f01be757335e64df322837300c4ced04",
+   "sha256": "1ymcrpf97prhxdbv4x8nzyb6yn9b1k69xq51l35vmjdvhhdcfhz2"
   },
   "stable": {
    "version": [
     3,
-    2
+    2,
+    2,
+    1
    ],
-   "commit": "f18720ff5cd963a0bf6fc0e41293e50c0172b8ae",
-   "sha256": "1s5qi8njiqdpgnzlik36islzh13zfhybnynqisr61p602pn4ghk7"
+   "commit": "a50c89a6f01be757335e64df322837300c4ced04",
+   "sha256": "1ymcrpf97prhxdbv4x8nzyb6yn9b1k69xq51l35vmjdvhhdcfhz2"
   }
  },
  {
@@ -6770,20 +6772,20 @@
   "repo": "DamienCassou/beginend",
   "unstable": {
    "version": [
-    20210504,
-    341
+    20220409,
+    846
    ],
-   "commit": "4b4e4808dc3248ea61b3d8bdd7c6b73edd3b6902",
-   "sha256": "0cx8k5vvqkhkaa9ay4cnb2gshi8118zq87ddbxmffai6ryj2lg7b"
+   "commit": "bbcfdc0909c20ddee41e95b7ade7de63af73b220",
+   "sha256": "06z0c2ryq8j3sd3m5pph5l6qnxy51bdqy6b8ya3z94qa63xm3ksb"
   },
   "stable": {
    "version": [
     2,
-    2,
+    3,
     0
    ],
-   "commit": "9c7a92779d75f6fd985cf707ff5241bc98ccea6c",
-   "sha256": "1r9033zlx2q2dk3bjz004flxdiw79qiswq0zqdjnlzwassvk0f35"
+   "commit": "62c75804ba7d74f4c01c0629722c061c11bed393",
+   "sha256": "17r8v1sjvgcmprywny9fdg54x4pssp8p7a9ivv5mrygkqjz1vykk"
   }
  },
  {
@@ -6934,8 +6936,8 @@
     20210715,
     1004
    ],
-   "commit": "7183369a489a12f4a776f03c8e1a9bfe62d0ab3d",
-   "sha256": "1fg0w1c1fdvqjf5rki4zw2m8zwdxsc2g43s9vm635v6akb8ryqmy"
+   "commit": "dbfa68942862f12f1034d08adaccd94fdd81921e",
+   "sha256": "10g24wxghl15z1dwbvfc9nv9w060zgnm66l7xmcif0333ks1q5il"
   },
   "stable": {
    "version": [
@@ -7178,8 +7180,8 @@
   "repo": "tmalsburg/helm-bibtex",
   "unstable": {
    "version": [
-    20220117,
-    1131
+    20220404,
+    1608
    ],
    "deps": [
     "biblio",
@@ -7189,8 +7191,8 @@
     "parsebib",
     "s"
    ],
-   "commit": "db73156576ee3e4ea9d7fb06a20e3cc2c8225eaf",
-   "sha256": "086skvifcm6jnzbmhx9xlcjx303a9w6v00q557pc1qja0hanxic9"
+   "commit": "c089a1cc87d91611366b9430c2890c628b3342c4",
+   "sha256": "1vlpq96w4bvbjz4pa3f2l8vs0jp7gb7k7jlhqjbdpm5qv09q513k"
   },
   "stable": {
    "version": [
@@ -7232,11 +7234,11 @@
   "repo": "tarsius/bicycle",
   "unstable": {
    "version": [
-    20220101,
-    1042
+    20220402,
+    1036
    ],
-   "commit": "c69b010c7b4899b6c016f926ad3a6e11ebfec0bc",
-   "sha256": "141mq2ivwpmb952zdh7rvr24awi0ffpz5nm7wyc6kz8wlm5pgavv"
+   "commit": "624de5d111adb277ff3fb0d044bf685e24642de5",
+   "sha256": "02m6n4cscxzzdbifgmlyc1xqn2497dr3m6kklck4p31vimy3qyyj"
   },
   "stable": {
    "version": [
@@ -7632,26 +7634,20 @@
   "repo": "Artawower/blamer.el",
   "unstable": {
    "version": [
-    20220302,
-    1936
-   ],
-   "deps": [
-    "a"
+    20220404,
+    1917
    ],
-   "commit": "0dc1328b8640207ac75a009c690d392f63c44f4d",
-   "sha256": "1sdgbwv3iiwcw5af7hdk04ab841nl8y8xm854b9qdh9n0micwx3a"
+   "commit": "f5c0b5ef2ae46062ba13dd03215cdfc49d0fd30b",
+   "sha256": "1acwh5xcfizmd6m4kwlvpyysznknjwzqmgppc33khldqiv3ga9sp"
   },
   "stable": {
    "version": [
     0,
     4,
-    4
-   ],
-   "deps": [
-    "a"
+    6
    ],
-   "commit": "0dc1328b8640207ac75a009c690d392f63c44f4d",
-   "sha256": "1sdgbwv3iiwcw5af7hdk04ab841nl8y8xm854b9qdh9n0micwx3a"
+   "commit": "f5c0b5ef2ae46062ba13dd03215cdfc49d0fd30b",
+   "sha256": "1acwh5xcfizmd6m4kwlvpyysznknjwzqmgppc33khldqiv3ga9sp"
   }
  },
  {
@@ -8057,11 +8053,11 @@
   "repo": "ideasman42/emacs-bookmark-in-project",
   "unstable": {
    "version": [
-    20220212,
-    156
+    20220401,
+    348
    ],
-   "commit": "70ae40b4c4cdf44999ee4c738f5a4ae34a2d8421",
-   "sha256": "1hidzm6yv5fqx93shfxx70xsjbyzkia00ylxd06jniqpydl3fydh"
+   "commit": "e95aa25b933e705e87b7a9328e89c8cf0898c201",
+   "sha256": "14vradzbh7rd11427q3kzbwsq3kmy6m8by2bd74bwpkyaw5x44ci"
   }
  },
  {
@@ -8072,11 +8068,11 @@
   "repo": "minad/bookmark-view",
   "unstable": {
    "version": [
-    20220216,
-    2024
+    20220403,
+    2204
    ],
-   "commit": "314e74e11386af72ca282e228996321a8a6d4c9a",
-   "sha256": "1bqajd2slg5gh33q84ps9cpv0g04y5gz6m8gy55m01f2zrwxvyqc"
+   "commit": "0d40ac67f53b7fa75fe65c38a5ef65701ce4c3da",
+   "sha256": "0sa5lypdxgffzz22kq2jpcc02xmcmr77bsc0iggh7b2khnxjppxj"
   },
   "stable": {
    "version": [
@@ -8152,15 +8148,15 @@
   "repo": "emacscollective/borg",
   "unstable": {
    "version": [
-    20220216,
-    1925
+    20220406,
+    1207
    ],
    "deps": [
     "epkg",
     "magit"
    ],
-   "commit": "378089e179e439a4999e14a410868743694cb911",
-   "sha256": "07wygkg94m5xr0r4yfcvcxdy3a9mh7pxfg3gzvy8dka6cax7fj25"
+   "commit": "b4c9081c8c697fdc2fa71cb07adc2f77dc3c27dd",
+   "sha256": "1cigyvyxpg3740dsjsx9xx6lg7rwxg0xp3icr0cvcxk5nnd7lcfm"
   },
   "stable": {
    "version": [
@@ -8447,11 +8443,11 @@
   "repo": "browse-kill-ring/browse-kill-ring",
   "unstable": {
    "version": [
-    20200210,
-    921
+    20220410,
+    1509
    ],
-   "commit": "c7a188a6148f6391b6926d25b9cf191d4a8b3f42",
-   "sha256": "12ajcdzqajhs1li0pd8vp2wm6kl5vxcsnka1ygd2144cbi0dx6gk"
+   "commit": "6e06736a8245a8cdf436f6585c71439239219836",
+   "sha256": "0i7np8bz7v3j19z33f0cq0fx096d3h6p130md0jmzgq945lxvp3a"
   },
   "stable": {
    "version": [
@@ -8545,15 +8541,15 @@
   "repo": "niedbalski/emacs-btc-ticker",
   "unstable": {
    "version": [
-    20151113,
-    1459
+    20220409,
+    1647
    ],
    "deps": [
     "json",
     "request"
    ],
-   "commit": "845235b545f070d0812cd1654cbaa4997565824f",
-   "sha256": "022j0gw5qkxjz8f70vqjxysifv2mz6cigf9n5z03zmpvwwvxmx2z"
+   "commit": "2ed18ac6338d5fe98c578f0875840af07f0bc42a",
+   "sha256": "0hx96ah2y1s5hj5f3i2y50v1m0lfphg71sr4fhssjls0yvl995sr"
   }
  },
  {
@@ -8853,8 +8849,8 @@
     20200924,
     345
    ],
-   "commit": "1734ee6cadaa8094e6b06876c57dbca5dbd289cf",
-   "sha256": "0h8da68hclfjrxpq3h84fanldm8vgkriljw0qn2vwpdd5yw5258v"
+   "commit": "10cdf0ddee1af7b5f34b625b395523595390c96c",
+   "sha256": "0qn2hrh39d9jj7wrz1m3n2rgzmn37jv0x7j9q68fly8yjm77fh93"
   },
   "stable": {
    "version": [
@@ -9100,14 +9096,14 @@
   "repo": "alphapapa/burly.el",
   "unstable": {
    "version": [
-    20211005,
-    1159
+    20220413,
+    1529
    ],
    "deps": [
     "map"
    ],
-   "commit": "c94fe0a355859fe6ddfa34cf7d362dca896f38a1",
-   "sha256": "0jl8dj4mk4zc0kckdj3qmrhc21xxchp4x9cgd9fdhza50icbmy92"
+   "commit": "96f59fe24fdce14d14f204372f99bf522ab192bf",
+   "sha256": "0mzv82qd2w3nsfjj08kmsb8sjg0fmmhjldbymqd60ybx3gq9h9ba"
   },
   "stable": {
    "version": [
@@ -9252,19 +9248,19 @@
   "repo": "jorgenschaefer/emacs-buttercup",
   "unstable": {
    "version": [
-    20220321,
-    1903
+    20220410,
+    1557
    ],
-   "commit": "c365dae776f823aa7489bcf0f750ca748fefdb28",
-   "sha256": "1p7c6p33nk23jywwd9b7c7062chr8x0bjffgall9rxsyqczdqzxx"
+   "commit": "ceedad5efa797e860dbb356bc2c3028a4e0321ec",
+   "sha256": "1fp9f0lprmzdacjsd78yrbbrzksk2kz0bvals1cbnrqr4dhknxhi"
   },
   "stable": {
    "version": [
     1,
-    24
+    25
    ],
-   "commit": "1de6be465cfe2c3f00183de9351bd838690c9f81",
-   "sha256": "1w02p4bfkyga6sign4flq2kw0hawyvnv63410pyh8nm7acp311gg"
+   "commit": "ba62f80555d46faf49dc451c0ad20f39f6a170ab",
+   "sha256": "0fsysvsypda6b7azc15bpaprq3bwx4gb6rlq2mj6f8rgwdqc8153"
   }
  },
  {
@@ -9933,11 +9929,11 @@
   "repo": "minad/cape",
   "unstable": {
    "version": [
-    20220313,
-    58
+    20220413,
+    2256
    ],
-   "commit": "79e8771c18c76a5bef5fdbf74718527e74b6d702",
-   "sha256": "1v5q066xppxf0crzcliqa2mya0x18qjmz5xp0mcr2szi1nps8z7s"
+   "commit": "aadf69d01512bf980245ffe073df5710ccdb6385",
+   "sha256": "0hjj5jw7sa8nqpxbkyvn57f6k70v6f8lc7a2algg9qq8swk0ic6r"
   },
   "stable": {
    "version": [
@@ -10131,8 +10127,8 @@
     "s",
     "shut-up"
    ],
-   "commit": "218433b408b95efdc026081ee3f44e976a3aa36b",
-   "sha256": "08bniq7hba6438nfwfnmhkvm1yqln5f27239ndq1gbhc3wnnq61q"
+   "commit": "50df921ddb48682da4ca5437a8ed20618ae9717e",
+   "sha256": "081kvqii4siipkvlfiz4adzpwrqsq47lxxp13yp7mrj9g22p0bqp"
   },
   "stable": {
    "version": [
@@ -10164,8 +10160,8 @@
     20160410,
     1449
    ],
-   "commit": "7c6719d3bb4fe552958634bd5a11abc56681f3a7",
-   "sha256": "0gywc2mzdzq3ny0jjffa3151vi7zb9i8ddy5d63x4yhicf5sxlh1"
+   "commit": "be8b69e55916cf2e78886927f58c7c49b969c0b8",
+   "sha256": "1sv5rcj04i374f9z7rg7d2p0gclhclczys4j5x4q493kv15c6zir"
   },
   "stable": {
    "version": [
@@ -10274,6 +10270,21 @@
    "sha256": "0kdlmmqgpgmhbbvafywllqdwkkd5a41rf8zhfmxhs3ydza86hmlg"
   }
  },
+ {
+  "ename": "catppuccin-theme",
+  "commit": "8d488aefda7d252649daa5be0af70e5623a4b2ec",
+  "sha256": "1bhf7blfdbsbfwyj53nf5xnlagspn0nri6hbqziha3zv1vzlg741",
+  "fetcher": "github",
+  "repo": "catppuccin/emacs",
+  "unstable": {
+   "version": [
+    20220330,
+    1021
+   ],
+   "commit": "352ebf62099e95cb4a71060a7d4a228f00358b97",
+   "sha256": "01qh2q0vlgpni66mks4xzvdzm22yq314n5n4jx20bdknbhlvb8rq"
+  }
+ },
  {
   "ename": "cbm",
   "commit": "f28dbc97dc23cdb0b4c74f8805775c787635871e",
@@ -10648,8 +10659,8 @@
     20171115,
     2108
    ],
-   "commit": "6bbfdf3109f044191750ac893aadbfc0d1b2fb0e",
-   "sha256": "0mz18pj1phxpjp54w4l7xcrm3lzp9jick4fws1wy8mk4566qiixm"
+   "commit": "8a11a6ae40396bac028437b5bb472ac722c54dda",
+   "sha256": "0pjms66ygx7icwxr3iq1s9m06vr4g6xvrd6m90jjxra78ywbc8ys"
   },
   "stable": {
    "version": [
@@ -10804,8 +10815,8 @@
     20220318,
     1007
    ],
-   "commit": "140a63995ca15d393c7e7003cf0e6edddcd4088c",
-   "sha256": "1ssl0nzm2bs3iyjak9x2gkl3206v5ihbzsspqrvrgijfv3h9yhzr"
+   "commit": "595be50f2ecdf603b87f9aeed7b8089f4317ad29",
+   "sha256": "0z4qzy63awxa7q7jflgv3asiixnl9fv162999cp5nfmnyx1jkizn"
   },
   "stable": {
    "version": [
@@ -11319,16 +11330,16 @@
   "url": "https://tildegit.org/contrapunctus/chronometrist.git",
   "unstable": {
    "version": [
-    20220326,
-    1439
+    20220401,
+    1453
    ],
    "deps": [
     "dash",
     "seq",
     "ts"
    ],
-   "commit": "3f52469f31f0bc23dd63d0b3c29bc2040dfcd98a",
-   "sha256": "1mjvn02dwhnwq6x1llnlpxzvpfkl753mbs68dahd520fvyjglnrq"
+   "commit": "059579e841148362d5081a43dcb27c8a3c7751ea",
+   "sha256": "1jrq5rjw8q88vcd82f2z5qfgzj2agb4ywsyflaj04k3fwxqgnwnf"
   },
   "stable": {
    "version": [
@@ -11372,14 +11383,14 @@
   "url": "https://tildegit.org/contrapunctus/chronometrist.git",
   "unstable": {
    "version": [
-    20220326,
-    1439
+    20220401,
+    1453
    ],
    "deps": [
     "chronometrist"
    ],
-   "commit": "3f52469f31f0bc23dd63d0b3c29bc2040dfcd98a",
-   "sha256": "1mjvn02dwhnwq6x1llnlpxzvpfkl753mbs68dahd520fvyjglnrq"
+   "commit": "059579e841148362d5081a43dcb27c8a3c7751ea",
+   "sha256": "1jrq5rjw8q88vcd82f2z5qfgzj2agb4ywsyflaj04k3fwxqgnwnf"
   },
   "stable": {
    "version": [
@@ -11409,8 +11420,8 @@
     "chronometrist",
     "spark"
    ],
-   "commit": "3f52469f31f0bc23dd63d0b3c29bc2040dfcd98a",
-   "sha256": "1mjvn02dwhnwq6x1llnlpxzvpfkl753mbs68dahd520fvyjglnrq"
+   "commit": "059579e841148362d5081a43dcb27c8a3c7751ea",
+   "sha256": "1jrq5rjw8q88vcd82f2z5qfgzj2agb4ywsyflaj04k3fwxqgnwnf"
   },
   "stable": {
    "version": [
@@ -11482,8 +11493,8 @@
   "repo": "clojure-emacs/cider",
   "unstable": {
    "version": [
-    20220324,
-    542
+    20220405,
+    1216
    ],
    "deps": [
     "clojure-mode",
@@ -11493,8 +11504,8 @@
     "sesman",
     "spinner"
    ],
-   "commit": "36277802a47b0dbc9c1fd60f60908963c59c58d6",
-   "sha256": "0z05paq62aq520n3nqc089pyx58yn670r80cda896syqs7qrxpq9"
+   "commit": "db972bbdfbe777272529ec848c9f1991ae94dbda",
+   "sha256": "0hvgczbyki9yvip00gx75laxshjbx0lixf3ibc4rj1mfplfvlcxk"
   },
   "stable": {
    "version": [
@@ -11640,14 +11651,14 @@
   "repo": "ailiop/cilk-mode",
   "unstable": {
    "version": [
-    20211222,
-    1541
+    20220411,
+    1342
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "6e46cdb72ae0348c77b70f1679b34a1155e70797",
-   "sha256": "02rrjjaak0kjm0kifdfb7a427b6q86whs1hkc515fdl1bdr7slaj"
+   "commit": "794821e129ea47b04fdeedc61d9ccb3c4240c72d",
+   "sha256": "0yvh3f165j3i4qk4qixk7xnqvfckz4dh5z7sdm3940f3wgk2g2mv"
   },
   "stable": {
    "version": [
@@ -11792,8 +11803,8 @@
   "repo": "bdarcus/citar",
   "unstable": {
    "version": [
-    20220324,
-    1539
+    20220411,
+    146
    ],
    "deps": [
     "citeproc",
@@ -11801,8 +11812,8 @@
     "parsebib",
     "s"
    ],
-   "commit": "e97e33128051b5311d640492a3dfaf8dd7cdfcfd",
-   "sha256": "0yyb3gq140cl4dxlaagm8rwxf4cvv51g20sv5d3xfkhbkymbqjf6"
+   "commit": "c94799e9f33e0645b5ac8696e19bdc9328d7cb7e",
+   "sha256": "1p8jdm08r4gyc7p00i1dp2k52ddhqwxyy7f1wzkpx6rxjbqlah95"
   },
   "stable": {
    "version": [
@@ -11905,11 +11916,11 @@
   "repo": "universal-ctags/citre",
   "unstable": {
    "version": [
-    20220324,
-    1741
+    20220406,
+    315
    ],
-   "commit": "8b51e58819e0a4b65c15f01177d1a154d9a9d153",
-   "sha256": "0yrcqypj1paszp2iwv0c67bh7vy1p3fj9n4h1ghn1y0pcqgbccb9"
+   "commit": "0ae60846b0b58f09ea463f603bcc3f414a8fb35d",
+   "sha256": "0wqvsdbasbz0hbw90883683mh5h1h8rcy7qw6qbabdiyigsv2867"
   },
   "stable": {
    "version": [
@@ -12688,14 +12699,14 @@
   "repo": "emacscollective/closql",
   "unstable": {
    "version": [
-    20220216,
-    1906
+    20220402,
+    1037
    ],
    "deps": [
     "emacsql-sqlite"
    ],
-   "commit": "1ba85ce9f7094aeddce25044689278eda6739531",
-   "sha256": "1s9riibws28xjn2bjn9qz3m2gvcmrn18b7g5y6am4sy7rgkx3nwx"
+   "commit": "522cc52a4df6b55099888e89a18f48f7c9275c3d",
+   "sha256": "16kk5x8p0jh9lvn043i5b4pnndrjxipnzz1crbr552qkkh7wy0fb"
   },
   "stable": {
    "version": [
@@ -12871,19 +12882,17 @@
     20220322,
     1258
    ],
-   "commit": "843d1d198d15f65781d71118573461fb03a3101c",
-   "sha256": "000ls9briydjr5akwm7zcia3ir9l9i7xwgn06qp3wl5j9wgasbh2"
+   "commit": "56dafdf19906bc19c5f90c0ea8ede02c3b44958b",
+   "sha256": "0x8q7g2snbisf44mryb3a8j9122h3aqqw2rhja41m8h5gbh0adxg"
   },
   "stable": {
    "version": [
     3,
     23,
-    0,
-    -1,
-    5
+    1
    ],
-   "commit": "18b02cc127730e3b007c2b56c6e115d476f0d5e0",
-   "sha256": "0qglzmmy4kyylz5fxg25mhwg01d5x5dpblh4zm3vyvmydbrdik7r"
+   "commit": "efe08e289466683b0945a5396f6848064dec5ae0",
+   "sha256": "1sm70am8h6fxbpxv7ky2vnx394i3qvg0vl215hg2lqaf9p9ll0ld"
   }
  },
  {
@@ -13068,8 +13077,8 @@
   "repo": "wandersoncferreira/code-review",
   "unstable": {
    "version": [
-    20220318,
-    1429
+    20220328,
+    108
    ],
    "deps": [
     "a",
@@ -13082,8 +13091,8 @@
     "markdown-mode",
     "uuidgen"
    ],
-   "commit": "6a10610826990e62c99486e30c0b3ef5869559e3",
-   "sha256": "0zajjm560vyjryr9yclda0j6f13w44mqzh1rz7kqxfl5sp6sv53m"
+   "commit": "85ab2080e489b4ca01c787f5a316ade02a4ee877",
+   "sha256": "0j0ijnzfd7b3a2jqi94zlky8iqv9g7vj9fx5fd4g2k53ilgapmdl"
   },
   "stable": {
    "version": [
@@ -13283,14 +13292,14 @@
   "repo": "ankurdave/color-identifiers-mode",
   "unstable": {
    "version": [
-    20220318,
-    1558
+    20220327,
+    1143
    ],
    "deps": [
     "dash"
    ],
-   "commit": "05dfc97b004f1a962313710d81cffae3b2f9c98a",
-   "sha256": "161mn6b14kbpf4lyqw9ijxqir8qxbz9rr7ydx03z6shjfp7ciz54"
+   "commit": "6fe76f0c3090f6023da3806e9d760e93810905d4",
+   "sha256": "05lsgksrif3isrlgr31fcwpmndgbl6qggj6jxznj3lqvhq9vz5zj"
   },
   "stable": {
    "version": [
@@ -13426,11 +13435,11 @@
   "repo": "purcell/color-theme-sanityinc-tomorrow",
   "unstable": {
    "version": [
-    20210907,
-    1208
+    20220412,
+    1643
    ],
-   "commit": "e2857533627f3eda3e9e21de7f2a99b8634c1c15",
-   "sha256": "0hi1wg9v5ax71q14jk6mpp3mpfx2ma490l0kxdq2wkajkmh4apr1"
+   "commit": "2b373a767129ed4e8c4d52e0ee827786224d7106",
+   "sha256": "13hkqpczf256r44vczf8nbbs4rwjikjwsshgj54alzzgcxsxc174"
   },
   "stable": {
    "version": [
@@ -13535,8 +13544,8 @@
    "deps": [
     "s"
    ],
-   "commit": "d4958edf2a4a8cbe55097320e191045d496847d8",
-   "sha256": "1yi1ha4iyfb0362x7wk65lksh6377mga0xyva65s035i75r4k05n"
+   "commit": "3e7e10bfa7124a7d29a79ab1385d2f1f413952ed",
+   "sha256": "1i719q025nb053mn65rj9r2hxln7drk998nq3j2ib1g89vvj12kg"
   },
   "stable": {
    "version": [
@@ -13870,11 +13879,11 @@
   "repo": "company-mode/company-mode",
   "unstable": {
    "version": [
-    20220326,
-    48
+    20220406,
+    2323
    ],
-   "commit": "783287526a791590bea4f9a23992c2bfebdb4c8d",
-   "sha256": "1cxr4dc0yfnccjk3l3sc15ys0pzff0r133msq59nzk6r48ba9p0q"
+   "commit": "1005540b1cdf176cbcf893b2fa83d2075cbbe3ca",
+   "sha256": "0fh1ym2axvhw25i4g56znsclapr9mvidq9n33cz4gxp4g2l82z2v"
   },
   "stable": {
    "version": [
@@ -14328,8 +14337,8 @@
     "emojify",
     "ht"
    ],
-   "commit": "34f33e4bd1fc11da306c1d159def96cd92e4c00f",
-   "sha256": "0v6j7xjl5gs513gydxj2hn5f17p6y6fqbf8ik8v5ac5lifhwcn6q"
+   "commit": "2ea893fcf436b1795ebacbb01f3a1ae93ed88dfc",
+   "sha256": "17xwhipidalj3ai5xl7i1y72qzvyv9d5ab0ql452a99ib8dkxy04"
   },
   "stable": {
    "version": [
@@ -14424,16 +14433,16 @@
   "repo": "jcs-elpa/company-fuzzy",
   "unstable": {
    "version": [
-    20220325,
-    1206
+    20220409,
+    1753
    ],
    "deps": [
     "company",
     "ht",
     "s"
    ],
-   "commit": "4fd30469d50a5d49e035a02a29c6acf5fb72a494",
-   "sha256": "1qqdma87jvmybd0af5ls86v2k62586ijqkymg99w6dxvlsd8wj6w"
+   "commit": "a3a5803ddc77e092db01b4e46288e406e6568262",
+   "sha256": "1nyw0cd8qjxz3q5iahqr1kg749p9i3vcmwhd5gnv6370knxyd35s"
   },
   "stable": {
    "version": [
@@ -15096,15 +15105,15 @@
   "repo": "tumashu/company-posframe",
   "unstable": {
    "version": [
-    20220110,
-    1017
+    20220331,
+    2141
    ],
    "deps": [
     "company",
     "posframe"
    ],
-   "commit": "ede518dbe05c93b3699052204d0b7a98b2e1c0df",
-   "sha256": "0mginqfmf42h3f88s6mgpqngbnwsnbv1x6k08cr2mmqc1khg4xnw"
+   "commit": "df0e34f69dc8e9aaa1a6c5e88783898f4ae3f2df",
+   "sha256": "0qkyxjlzgrpg7vrpdknqhb7649qqhqp4m1ry6as6sf288nbnw28s"
   },
   "stable": {
    "version": [
@@ -15217,8 +15226,8 @@
     "company-quickhelp",
     "popup"
    ],
-   "commit": "fe68967d901ec284022fd67d296866795476e60d",
-   "sha256": "1586vwl280z463h9yb5ijjhwi3dmizcmwxy54rh2pd8yljgxsjlm"
+   "commit": "c438a75d229d2803299207e9bf8a38fdea30c0c6",
+   "sha256": "1wid4sy5qizxng1hfmh821x3dj9fji2i87vzfww491bd99nq2d00"
   },
   "stable": {
    "version": [
@@ -15638,26 +15647,26 @@
   "repo": "johannes-mueller/company-wordfreq.el",
   "unstable": {
    "version": [
-    20210201,
-    1839
+    20220405,
+    2000
    ],
    "deps": [
     "company"
    ],
-   "commit": "3787785af2135c42af7b22562da554628141afdb",
-   "sha256": "0iwhi1pw14finc9n9avlv79wnyl8628cmdka5j83hjv1bs2fnysw"
+   "commit": "83569cf346c2320ef22f6a858e3424f771c4324e",
+   "sha256": "1rmv8985adf1vibs070fnzzjnbxaj0qgwjyqmnd5v7v020rkpmrc"
   },
   "stable": {
    "version": [
     0,
     1,
-    1
+    2
    ],
    "deps": [
     "company"
    ],
-   "commit": "3787785af2135c42af7b22562da554628141afdb",
-   "sha256": "0iwhi1pw14finc9n9avlv79wnyl8628cmdka5j83hjv1bs2fnysw"
+   "commit": "83569cf346c2320ef22f6a858e3424f771c4324e",
+   "sha256": "1rmv8985adf1vibs070fnzzjnbxaj0qgwjyqmnd5v7v020rkpmrc"
   }
  },
  {
@@ -16077,11 +16086,11 @@
   "repo": "minad/consult",
   "unstable": {
    "version": [
-    20220319,
-    2221
+    20220412,
+    1243
    ],
-   "commit": "47c4f405efdf4692c6b7e1dd2098573db9aeae6c",
-   "sha256": "1nph35a4q2a4sbsmh9hcxvwcr4pfshnmrc8ahk4qn825a7iny70w"
+   "commit": "af452dc5d429e15fb1228dd6967d592f1c483640",
+   "sha256": "0b87i9v4mdd9ay1kngsylp725vkw9wvi3r1mqd6gb49ygs9bz6f6"
   },
   "stable": {
    "version": [
@@ -16150,15 +16159,16 @@
   "repo": "mohkale/consult-eglot",
   "unstable": {
    "version": [
-    20210905,
-    1830
+    20220409,
+    1238
    ],
    "deps": [
     "consult",
-    "eglot"
+    "eglot",
+    "project"
    ],
-   "commit": "f93c571dc392a8b11d35541bffde30bd9f411d30",
-   "sha256": "1jqg6sg6iaqxpfn7symiy221mg9sn4y1rn0l1rw9rj9xmcnng7s0"
+   "commit": "0da8801dd8435160ce1f62ad8066bd52e38f5cbd",
+   "sha256": "1qxk1npxbf8m3g9spikgdxcf6mzjx6cwy3f5vn6zz5ksh14xw3sd"
   },
   "stable": {
    "version": [
@@ -16182,15 +16192,15 @@
   "repo": "minad/consult-flycheck",
   "unstable": {
    "version": [
-    20210530,
-    202
+    20220403,
+    1810
    ],
    "deps": [
     "consult",
     "flycheck"
    ],
-   "commit": "0ad7e8ff15683a4d64b79c29b3fcf847edfe244b",
-   "sha256": "09h9p7axy4gavzz2fn847hx2xvfxlnz4x9lpvp9arivjzn0yqrzi"
+   "commit": "9b40f136c017fadf6239d7602d16bf73b4ad5198",
+   "sha256": "0m30kz2ixxih433kddkyi0sfh7hkwm746417l2f30b273vlfj7ya"
   },
   "stable": {
    "version": [
@@ -16263,29 +16273,29 @@
   "repo": "gagbo/consult-lsp",
   "unstable": {
    "version": [
-    20220320,
-    1125
+    20220409,
+    1107
    ],
    "deps": [
     "consult",
     "f",
     "lsp-mode"
    ],
-   "commit": "0dfc9d55876d4cf7c32f8a663fe6343927f78052",
-   "sha256": "15w586gp8x4d52wlf4b6lcmgsidav8slqr97yrj1jfhyri2sryx9"
+   "commit": "a8eb3a062feb2715f174500d0624d3a85e000cf7",
+   "sha256": "12yq494xd256fsqzlvcpv70i6szyvqchhrw9wnkw320ciim815sw"
   },
   "stable": {
    "version": [
-    0,
-    6
+    1,
+    0
    ],
    "deps": [
     "consult",
     "f",
     "lsp-mode"
    ],
-   "commit": "c3d9f1bbb5ac8504b874d79fb3a573457d584640",
-   "sha256": "13haynm8s406rasqkdsl2x5j2lbjcw3q3knv6mr9z0da2igwrag9"
+   "commit": "a750a90c265176f0285cb13aded119383836a7b2",
+   "sha256": "14dyclspkf1a34nvjj800ckz1phsizq07ps8k4x0ah6ik0hfhy1w"
   }
  },
  {
@@ -16296,15 +16306,15 @@
   "url": "https://codeberg.org/jao/consult-notmuch.git",
   "unstable": {
    "version": [
-    20220302,
-    229
+    20220408,
+    1923
    ],
    "deps": [
     "consult",
     "notmuch"
    ],
-   "commit": "883527072b56bb09dd921800bca13860caaa4ffe",
-   "sha256": "0xzpkpf2sb89qkbqcrwddp4pgnzdjp40bc5da22jq9r4pf67y7qs"
+   "commit": "5e952b540552dea5965929711a716775b9a0dc74",
+   "sha256": "1jg05qng54j8m5rnvp8x5fv9ib4i8ba2g569vjgazjq20g6b3lc8"
   },
   "stable": {
    "version": [
@@ -16319,6 +16329,25 @@
    "sha256": "0xzpkpf2sb89qkbqcrwddp4pgnzdjp40bc5da22jq9r4pf67y7qs"
   }
  },
+ {
+  "ename": "consult-org-roam",
+  "commit": "f34e29fd26e1b708274dd0b44baa29af762cf1a5",
+  "sha256": "1h952zkb4a9a4l1kdgzs0lwlvmvqggqgwghcgxkxj3pk3qvf0slx",
+  "fetcher": "github",
+  "repo": "jgru/consult-org-roam",
+  "unstable": {
+   "version": [
+    20220410,
+    632
+   ],
+   "deps": [
+    "consult",
+    "org-roam"
+   ],
+   "commit": "53b50493309a8f5e4dcc3951ec341b3124fddbf6",
+   "sha256": "00bc1padsnw6dmnfabl90p4qj8709446vvmb8i0gbk5a36m2yjn0"
+  }
+ },
  {
   "ename": "consult-project-extra",
   "commit": "c7df62c7b77134617aa018025736a37760fad471",
@@ -16424,15 +16453,15 @@
   "repo": "mohkale/consult-yasnippet",
   "unstable": {
    "version": [
-    20211122,
-    810
+    20220409,
+    1209
    ],
    "deps": [
     "consult",
     "yasnippet"
    ],
-   "commit": "9f38ad510328e708370a3a6b41cf40e8bd031b04",
-   "sha256": "019m29j9xf49shd3qnkvxx8bb20d7xavq1y5a07k5vn9lahmzhj2"
+   "commit": "cdb256d2c50e4f8473c6052e1009441b65b8f8ab",
+   "sha256": "0sr0v6kd91sbz8zfg35b5y2s3mr047a75kwh9himn2jgrm75kl50"
   }
  },
  {
@@ -16708,14 +16737,14 @@
   "repo": "galeo/corfu-doc",
   "unstable": {
    "version": [
-    20220318,
-    1052
+    20220407,
+    1556
    ],
    "deps": [
     "corfu"
    ],
-   "commit": "95fdae5755e6c88cf77b409b555290c36961ec6c",
-   "sha256": "09lmvb88nj7ivsr6gh93xhbfav80pm69z3dgnifnn1g2gfjnjjka"
+   "commit": "07307b68a3e22537cc16e0b326b0212c6e8bc58e",
+   "sha256": "08bv49jpnm9yi890ppzsnajy7n21mhjm9bm2z5pp0qyj0zlfq9gf"
   }
  },
  {
@@ -16796,15 +16825,15 @@
   "repo": "abo-abo/swiper",
   "unstable": {
    "version": [
-    20211230,
-    1909
+    20220402,
+    953
    ],
    "deps": [
     "ivy",
     "swiper"
    ],
-   "commit": "c97ea72285f2428ed61b519269274d27f2b695f9",
-   "sha256": "05ivdsq6l6ixdn5p0rjh7mcgw19fm38m137xb8yi2c9gii6yk6g2"
+   "commit": "7489968257a74f176c0d1de7ec8bd1e2011f0db4",
+   "sha256": "0gmgfv9d5vicd5lqcbzn0i6qfjw42whhww6hdqch2pgkhl4i1ria"
   },
   "stable": {
    "version": [
@@ -17034,14 +17063,14 @@
   "repo": "redguardtoo/counsel-etags",
   "unstable": {
    "version": [
-    20220213,
-    1104
+    20220405,
+    510
    ],
    "deps": [
     "counsel"
    ],
-   "commit": "80b5816c1fab8c0621601f7fbe7ba65b2c67e9cd",
-   "sha256": "10bprk9ixbsyfzrl7b23gc6wgwwyg4ksyw9w28071r2hpz2dssv7"
+   "commit": "c74ae94297c4a2dc0b6878c2e9460a4f386158d4",
+   "sha256": "01a11dij88ysnrpmrs0flc9m43mlbc41zcahwmaqdp58rvgc24ji"
   },
   "stable": {
    "version": [
@@ -17428,16 +17457,16 @@
   "repo": "AdamNiederer/cov",
   "unstable": {
    "version": [
-    20211203,
-    416
+    20220410,
+    2247
    ],
    "deps": [
     "elquery",
     "f",
     "s"
    ],
-   "commit": "6c951cca9867e26df316ca5dc313ceabd22070a5",
-   "sha256": "16xf7hfyq39wc363g6lqmdcl0vidk4i9wycdws17954w9gzhahq6"
+   "commit": "8396fa82a84965cd88fa23f5b361ab80ff28e231",
+   "sha256": "14qgws2zi9qvw7jvp155xh8437g409g02bv7042xkjxz13bwa5ss"
   }
  },
  {
@@ -18630,14 +18659,14 @@
   "repo": "ideasman42/emacs-cycle-at-point",
   "unstable": {
    "version": [
-    20220220,
-    431
+    20220406,
+    1340
    ],
    "deps": [
     "recomplete"
    ],
-   "commit": "ea22b90f35f4cef73387047b3ef3fad83787d4e2",
-   "sha256": "100aziv6wwrkalx07sy8za6kvnj30pknj1shbymspw13bpp7wqxj"
+   "commit": "4637a9288028f3eaa31cfa9658cfe78f423b16cf",
+   "sha256": "11s016kcv15p8001xivimjlrc7h9xiisa47s769wq1n93csq9749"
   }
  },
  {
@@ -18723,8 +18752,8 @@
     20211111,
     1407
    ],
-   "commit": "d85cbf676dd7bec80fbfc23d038575a21859ac87",
-   "sha256": "16ix9zxwmr0m8c6p61dddwmgs95jv942pr9alz9az7dw71d0flac"
+   "commit": "d2d2ea33a21e1915a52790ef64fdd1f28867854c",
+   "sha256": "13ckyzfw8y2skdx9ynwn4m0cpmcd13qr4fxdymaxfid7x162i62r"
   },
   "stable": {
    "version": [
@@ -19132,11 +19161,11 @@
   "repo": "bradyt/dart-mode",
   "unstable": {
    "version": [
-    20210830,
+    20220401,
     0
    ],
-   "commit": "3bac14200f9f8f8fcebc383087572da5c3823c34",
-   "sha256": "1vql8m4nj0brmv58b6lkbhykik8n6j4i7d3nylcls78y7ihc2cz8"
+   "commit": "9c846769abd37f7fdc7ba8388d1f3a2b844b75e3",
+   "sha256": "1qlxjfmw8hbg1d1ll4jivsjw6a3x6j5q00w6kkvl58n65pkpm5ng"
   },
   "stable": {
    "version": [
@@ -19192,11 +19221,11 @@
   "repo": "magnars/dash.el",
   "unstable": {
    "version": [
-    20210826,
-    1149
+    20220404,
+    2004
    ],
-   "commit": "da167c51e9fd167a48d06c7c0ee8e3ac7abd9718",
-   "sha256": "14fwib33l32fmmjr03zyk9xynblrkggb1b47x2ihh6jfxq8i9qm1"
+   "commit": "dc61f4641779616122692e34a32ba2a158ee034c",
+   "sha256": "1lhcqlmysqlv38i3nx09bn4ad8q3ly9r5i0ba0lx3a1al94djmpl"
   },
   "stable": {
    "version": [
@@ -19271,8 +19300,8 @@
    "deps": [
     "dash"
    ],
-   "commit": "da167c51e9fd167a48d06c7c0ee8e3ac7abd9718",
-   "sha256": "14fwib33l32fmmjr03zyk9xynblrkggb1b47x2ihh6jfxq8i9qm1"
+   "commit": "dc61f4641779616122692e34a32ba2a158ee034c",
+   "sha256": "1lhcqlmysqlv38i3nx09bn4ad8q3ly9r5i0ba0lx3a1al94djmpl"
   },
   "stable": {
    "version": [
@@ -19295,11 +19324,11 @@
   "repo": "emacs-dashboard/emacs-dashboard",
   "unstable": {
    "version": [
-    20220326,
-    725
+    20220409,
+    620
    ],
-   "commit": "1d3fce6e8e8605f770f2b23184b055029128c477",
-   "sha256": "0kylaqz16xmc22xainarnwn31rlanw3ycapdxga0hgyg972p1z45"
+   "commit": "126743bb77c02d12d4f7e3678cef47d6a836cbc1",
+   "sha256": "168cxkwray5b30nlc77ypmb1z3f3s258psvkb6lxyyc6xfswcjv9"
   },
   "stable": {
    "version": [
@@ -19347,8 +19376,8 @@
    "deps": [
     "dashboard"
    ],
-   "commit": "73d280e029dfb68c2666dbc20130300439b170b7",
-   "sha256": "1rsv008hfk8v8wkhfqhhpyf5k7hhhh0aisa36ram6a3y5gwj0ac5"
+   "commit": "2b0bf850e893c87380ae0b64d887db0b3a3fcead",
+   "sha256": "0l9ijqia6z0miwpfxzi3pab90bq9iirc2b8aansly6jg4ybihmxj"
   },
   "stable": {
    "version": [
@@ -19957,8 +19986,8 @@
     "s",
     "wiki-summary"
    ],
-   "commit": "ba801ce1851a83bad2b962c47aef1f86f56286dd",
-   "sha256": "0psf7cnps4qkxz48cqvkgqcqyll825d5zdlw297v670rjjxbpclm"
+   "commit": "63095df0b1b55207a6b51b745ca00bb152dbedf6",
+   "sha256": "1nmmwxg2yfliqhdy9c7d8dfcqiwzw84hd4a8a7jy9cq4ribpavgh"
   },
   "stable": {
    "version": [
@@ -20344,11 +20373,11 @@
   "repo": "astoff/devdocs.el",
   "unstable": {
    "version": [
-    20220326,
-    943
+    20220410,
+    1627
    ],
-   "commit": "be6cdf690a49d5bb39da7ea29c10cec660f7c60a",
-   "sha256": "0wq220bv7k2aqqsfc83akg6ygrwshn5haaqibpzgr05n8w4264v6"
+   "commit": "4257e59dafbffb2616d240f84c5c25770ee28cac",
+   "sha256": "1ddzydqrgz2c12s24gy3c1gb2d9344z7ykxy2yn5gn6dzjynfnl9"
   }
  },
  {
@@ -20591,14 +20620,14 @@
   "repo": "dgutov/diff-hl",
   "unstable": {
    "version": [
-    20220124,
-    323
+    20220405,
+    2359
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "4a08b02afec1fc6b1e84de46cc34f75f6c9c3bcc",
-   "sha256": "1c8v4c9cz9mcn70dws79yh1fd3nxkbb6mdrlqs5nwy7m3d2l567a"
+   "commit": "9d5dc2ffa1e4c7b43734b03dccb5ae6a80800569",
+   "sha256": "1mk0lqfgln23zqx4fc1z6vv2wprmksjv2cy7yyrj8qvkm29fqm94"
   },
   "stable": {
    "version": [
@@ -20691,6 +20720,21 @@
    "sha256": "0ivy5ydww69gnxws6y37hgvyyvs9gssvdljzs1h13pcycm05hdxb"
   }
  },
+ {
+  "ename": "diffsync",
+  "commit": "581413a6c017265568a89b08ad608bb0b4563123",
+  "sha256": "1kny243c3gy9wkyhc06mw12wwbmigsidicrhl7bzhrpbam7an4w4",
+  "fetcher": "github",
+  "repo": "ber-ro/diffsync",
+  "unstable": {
+   "version": [
+    20220408,
+    1341
+   ],
+   "commit": "32a3e64bec16b34c3df4dc41d3df09a2ca2dc63f",
+   "sha256": "0znbk21nymmiq5hprvqly0w6dfsbsabaqnqkgnncc35cqm2qx8cl"
+  }
+ },
  {
   "ename": "diffview",
   "commit": "0ea5dd4c9c114618ac20f565c878f509ce8d9872",
@@ -20858,8 +20902,8 @@
     20220101,
     1042
    ],
-   "commit": "d7f5ba3169c1c6962bc7fb0bdbfb2c6fae018025",
-   "sha256": "1apipnqpmzfvlarsyjkpx02773krw878hxdgcax2y0f77vmqpnrr"
+   "commit": "63471f8798157d15776fc8d9470796e56d1a415b",
+   "sha256": "0m06fmq7ldxd5gsk25w4wcwin06x13y37gl0lcdapn902rly4l5g"
   },
   "stable": {
    "version": [
@@ -20935,8 +20979,8 @@
     20220218,
     1541
    ],
-   "commit": "8f517bbb04411a125860ce4fb169bcea06b364e9",
-   "sha256": "0frffd2b7q22xdvk9li9vivd810sy6xkw001ajc0q7c70wxj0ksk"
+   "commit": "94749f5095353343ce458f08ba4cfeb880b4bf24",
+   "sha256": "044zjpp37a3ciq2dhfpzjnvc408ch53fpszl9zsj7c0gv9npd2jg"
   },
   "stable": {
    "version": [
@@ -21633,14 +21677,14 @@
   "repo": "jojojames/dired-sidebar",
   "unstable": {
    "version": [
-    20220317,
-    1546
+    20220413,
+    753
    ],
    "deps": [
     "dired-subtree"
    ],
-   "commit": "aed7e44b5a4ef37fa7be6210ddfe73bb724bac6f",
-   "sha256": "1wc4lb7rpim4npjl7aszc1ddpsqf2an8v7j4dasxlvdq0n2zz6qn"
+   "commit": "0521cdc53e4a7ae7ea4728e5ac9f69287528dc56",
+   "sha256": "0r25hnij6yfdnspp0kmcp1j8dkw44xgq05ldvxqmricawxnsaxw8"
   },
   "stable": {
    "version": [
@@ -21813,8 +21857,8 @@
     20220103,
     1744
    ],
-   "commit": "f9140b2c42151dca669003d685c9f079b2e3dc37",
-   "sha256": "0m4hsg50ykbkgmv5kl6y0h4i20ln813fw9yzwslxgnz2479nad2b"
+   "commit": "59f8e5bf5c2991aa54a471f61f14d77976db194a",
+   "sha256": "1ai5hxy87ljz6ch8blj4khm4v9clqxmrfhh5m5hnz9kd7n3d2wyh"
   },
   "stable": {
    "version": [
@@ -21978,11 +22022,11 @@
   "repo": "alexluigit/dirvish",
   "unstable": {
    "version": [
-    20220325,
-    1418
+    20220413,
+    1257
    ],
-   "commit": "7d26d98df1a7af0266261e0e666a890a86a52bd0",
-   "sha256": "1yw1y5kdhs2213bvsmd65yhw3h2c7dzb70977bjd0pa083xddr0p"
+   "commit": "78ba565d1aa476d76e799876716ea2ff79a6aadc",
+   "sha256": "0p7r3vj8vjhbw3kxw9i1210l3fvhg0hm2pp1a0jamn3a7d31534l"
   },
   "stable": {
    "version": [
@@ -22694,8 +22738,8 @@
   "repo": "Silex/docker.el",
   "unstable": {
    "version": [
-    20220320,
-    1935
+    20220409,
+    1157
    ],
    "deps": [
     "aio",
@@ -22706,8 +22750,8 @@
     "tablist",
     "transient"
    ],
-   "commit": "fbd896e3138f497b89a128d17b6f5e0e5286515b",
-   "sha256": "0d430ignd6yw117srysc8bxghlq0h8k533pl8k882q0mfgpnaqhw"
+   "commit": "cf137f5b8af7cbda17ef1d09c626db35e0e84078",
+   "sha256": "0rdi882r746nv8zzpcc3rv9p110ylwv1bk7nbzcychn7qsc05ydz"
   },
   "stable": {
    "version": [
@@ -22909,8 +22953,8 @@
    "deps": [
     "s"
    ],
-   "commit": "6267907a6b57c32b430b481fe129a6cae8792784",
-   "sha256": "1blgf4jw5crd4daidcnj5hv57hzvhqwhfsgxvxb8rlzaapk751wc"
+   "commit": "604999a4a40d0599808fdef99612740c143cc590",
+   "sha256": "1a9kwy6p5dw1kvdr9d52kgxn6w89xxn3r2p9y6hxl4f9s923j70a"
   },
   "stable": {
    "version": [
@@ -23070,16 +23114,16 @@
   "repo": "seagle0128/doom-modeline",
   "unstable": {
    "version": [
-    20220325,
-    554
+    20220412,
+    853
    ],
    "deps": [
     "all-the-icons",
     "dash",
     "shrink-path"
    ],
-   "commit": "edf18b93cceb5cf00e1006d0034663ef4d9fdc11",
-   "sha256": "0l0lb3in80p9hgqqbrjrnbcjb2vqxw4qxgxl42vz6kvx77fk77j7"
+   "commit": "7d8eb7c44087a62d8dd6e8ba1afc26facd914fbc",
+   "sha256": "0y050g6qgzzw7krabgw0gx2dx6mv7kkzy5y501id37cgryhws483"
   },
   "stable": {
    "version": [
@@ -23809,8 +23853,8 @@
     20210909,
     1010
    ],
-   "commit": "33d625d08bcf596a6c309d791a2cab70f2b8abce",
-   "sha256": "1pak38z3bq35b21lz3wm0jvhjznffhi7i6h9nvs1qcf9s7frw2b6"
+   "commit": "a27ffbdbd6153db839fdb01495753f2556759640",
+   "sha256": "0kl1b8g64gv524g8ys5rimy0xm4bvvr7c7s4q4qcyjx5h51fpa45"
   },
   "stable": {
    "version": [
@@ -23836,8 +23880,8 @@
    "deps": [
     "reformatter"
    ],
-   "commit": "eda7a16ae378e7c482c11228c43ef32b893a1520",
-   "sha256": "0z39a1c227si435j3k8vkf4q6l01jdf70x69dywsmnrkcrcvrbf8"
+   "commit": "196f16a01f4c855de7becddbc4cfed2f6788693a",
+   "sha256": "0znk3z8khzkb068rqz9ms9c28i4f30cmb4kafqjhxf6980mcp9vn"
   },
   "stable": {
    "version": [
@@ -24575,14 +24619,14 @@
   "repo": "joostkremers/ebib",
   "unstable": {
    "version": [
-    20220314,
-    2256
+    20220407,
+    2003
    ],
    "deps": [
     "parsebib"
    ],
-   "commit": "600b5e3d3dd98ba4017ad257470424b4507b4e59",
-   "sha256": "0mybyw2hh104z53lnp2pvcm9sg01wdad0hqyxl6msrq12n8pkr4x"
+   "commit": "6a044c9cc3429ff6c4072be1c184e0c6ffc49b58",
+   "sha256": "1isv6gmqcfqxlc8nsflsm4z266x8x56w3msj4skz9nvjljyhgd77"
   },
   "stable": {
    "version": [
@@ -25244,11 +25288,11 @@
   "repo": "sinic/ednc",
   "unstable": {
    "version": [
-    20220226,
-    1619
+    20220404,
+    2105
    ],
-   "commit": "bf588399e241742962613ce2a96f0cffc86417f6",
-   "sha256": "0y0rxiqa1vxz4ylhagr9mnh1x4lghg1md3k1pqzciq9gnqgl3fpn"
+   "commit": "d1a3c37235dd87e0bce6ffc75f5568218d6d83b4",
+   "sha256": "19k9mi6phdny1ihxf5apkxfv67cvyihl0za7al29dvim6172km4y"
   }
  },
  {
@@ -25467,8 +25511,8 @@
   "repo": "joaotavora/eglot",
   "unstable": {
    "version": [
-    20220324,
-    1606
+    20220406,
+    1459
    ],
    "deps": [
     "eldoc",
@@ -25478,8 +25522,8 @@
     "seq",
     "xref"
    ],
-   "commit": "03fc783c4b701fc8c19096b7167b73bd5d8f63a8",
-   "sha256": "1w2j3rrbgh1mffhzbjgm3hcvijmfdcfp06pkgnacfi9dydwcap62"
+   "commit": "2c34dae387c583aa307615779ff570a84d5e723c",
+   "sha256": "1wzl0vj5fvxgm3j596vmczjazdn1ix6dgh4fvg3zn25i2rbxa7l0"
   },
   "stable": {
    "version": [
@@ -25505,16 +25549,16 @@
   "repo": "fsharp/emacs-fsharp-mode",
   "unstable": {
    "version": [
-    20211020,
-    1758
+    20220409,
+    1811
    ],
    "deps": [
     "eglot",
     "fsharp-mode",
     "jsonrpc"
    ],
-   "commit": "b3aa4c53fc9e98648b25ad036e657632ae2fe192",
-   "sha256": "14n1xpj5waflhc1zj8mfnm4xavy560n1hamqk6a0dvsahpixjx6g"
+   "commit": "454a4ac3efaec2109178c3b0ca7392ce2818ec26",
+   "sha256": "1zdah0d52806bkbm24lz0hl9z97224w1k6r8c0fbyyi16265ghc3"
   },
   "stable": {
    "version": [
@@ -25536,15 +25580,15 @@
   "repo": "yveszoundi/eglot-java",
   "unstable": {
    "version": [
-    20211213,
-    1014
+    20220403,
+    1815
    ],
    "deps": [
     "eglot",
     "jsonrpc"
    ],
-   "commit": "66b9615ab021d26d92de34e5131cee44f8e58886",
-   "sha256": "0lfifd43fz09avwgy6gs7j06s2xxlll6vkrbfbb9gl4r6q17786y"
+   "commit": "da76eb69b3f86992d62302649a987f157b7b7371",
+   "sha256": "0m64jdv20pch1f1n41rh28bgi4cxa84vdfpq7sdxjgs8laqc928g"
   }
  },
  {
@@ -25762,6 +25806,30 @@
    "sha256": "0dbp2zz993cm7mrd58c4iflbzqwg50wzgn2cpwfivk14w1mznh4n"
   }
  },
+ {
+  "ename": "el-fetch",
+  "commit": "97761f51eec22d45a64f6fcc9765b7ac924e56ef",
+  "sha256": "0mk9zyrx1bs9mii748vjvsj1h4frhqac7hda7jp6xyxlr6n4ys88",
+  "fetcher": "gitlab",
+  "repo": "xgqt/emacs-el-fetch",
+  "unstable": {
+   "version": [
+    20220404,
+    2144
+   ],
+   "commit": "2af3483c4ced80c22f0b4ccabdea06d87a23b5f9",
+   "sha256": "0jqmh7ivn6vaxsni4adxzyd8df4z6j6jf4iqfn88cqci7ddh7zjb"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    0
+   ],
+   "commit": "3ccb2619e75c966b1bf1ad8a68919566be70042f",
+   "sha256": "0jqmh7ivn6vaxsni4adxzyd8df4z6j6jf4iqfn88cqci7ddh7zjb"
+  }
+ },
  {
   "ename": "el-fly-indent-mode",
   "commit": "237311b98eec4b577409f55e16d8e640936d41a2",
@@ -25881,8 +25949,8 @@
     20170824,
     1954
    ],
-   "commit": "5df1d3a956544f1d3ad0bcd81daf47fff33ab8cc",
-   "sha256": "06ldnrpqvbdxfzr8v7pj9xacgvkp36xjlhvjkpxldmqj1l5v8a6w"
+   "commit": "6ebfe64410d54b4cf76f655e416d49935d5e2ceb",
+   "sha256": "0s04nrcm7y9zljj4sni5ij2b3jciwqrxxscsm1ibchh48i1gffp7"
   },
   "stable": {
    "version": [
@@ -25932,8 +26000,8 @@
     "hercules",
     "org-ql"
    ],
-   "commit": "dd7edc12568902561c8939e389626b3f0c7f6312",
-   "sha256": "0zc6d58plwnmmf0k0dgklfaya5k6ai6gmabpjl5n16r50x39jafs"
+   "commit": "4ac85deae0a2c5f76337cffc0744c8373e5d8f5d",
+   "sha256": "0rl31hh80xfdgawpfpwfpnbhbphc43h5immk36p6cv357nb2xj4s"
   }
  },
  {
@@ -25951,8 +26019,8 @@
     "el-secretario",
     "elfeed"
    ],
-   "commit": "dd7edc12568902561c8939e389626b3f0c7f6312",
-   "sha256": "0zc6d58plwnmmf0k0dgklfaya5k6ai6gmabpjl5n16r50x39jafs"
+   "commit": "4ac85deae0a2c5f76337cffc0744c8373e5d8f5d",
+   "sha256": "0rl31hh80xfdgawpfpwfpnbhbphc43h5immk36p6cv357nb2xj4s"
   }
  },
  {
@@ -25970,8 +26038,8 @@
     "el-secretario",
     "org-ql"
    ],
-   "commit": "dd7edc12568902561c8939e389626b3f0c7f6312",
-   "sha256": "0zc6d58plwnmmf0k0dgklfaya5k6ai6gmabpjl5n16r50x39jafs"
+   "commit": "4ac85deae0a2c5f76337cffc0744c8373e5d8f5d",
+   "sha256": "0rl31hh80xfdgawpfpwfpnbhbphc43h5immk36p6cv357nb2xj4s"
   }
  },
  {
@@ -25989,8 +26057,8 @@
     "el-secretario",
     "notmuch"
    ],
-   "commit": "dd7edc12568902561c8939e389626b3f0c7f6312",
-   "sha256": "0zc6d58plwnmmf0k0dgklfaya5k6ai6gmabpjl5n16r50x39jafs"
+   "commit": "4ac85deae0a2c5f76337cffc0744c8373e5d8f5d",
+   "sha256": "0rl31hh80xfdgawpfpwfpnbhbphc43h5immk36p6cv357nb2xj4s"
   }
  },
  {
@@ -26001,16 +26069,16 @@
   "url": "https://git.sr.ht/~zetagon/el-secretario",
   "unstable": {
    "version": [
-    20211222,
-    1620
+    20220328,
+    1246
    ],
    "deps": [
     "dash",
     "el-secretario",
     "org-ql"
    ],
-   "commit": "dd7edc12568902561c8939e389626b3f0c7f6312",
-   "sha256": "0zc6d58plwnmmf0k0dgklfaya5k6ai6gmabpjl5n16r50x39jafs"
+   "commit": "4ac85deae0a2c5f76337cffc0744c8373e5d8f5d",
+   "sha256": "0rl31hh80xfdgawpfpwfpnbhbphc43h5immk36p6cv357nb2xj4s"
   }
  },
  {
@@ -26731,6 +26799,25 @@
    "sha256": "0rkm3vyyklpcyaz7zs2a5azyf20bnbj9nd8ik3jgcg2lsd6jgj5m"
   }
  },
+ {
+  "ename": "elfeed-summary",
+  "commit": "18ebc0f8936a60ab06cb5da512d8b168179a06cb",
+  "sha256": "04jk4ncmnhv8l233vwlk1aj1jqi6yp885y505hw5shhx2wi1ps8d",
+  "fetcher": "github",
+  "repo": "SqrtMinusOne/elfeed-summary",
+  "unstable": {
+   "version": [
+    20220331,
+    1634
+   ],
+   "deps": [
+    "elfeed",
+    "magit-section"
+   ],
+   "commit": "517cea6cb6fbf95ef3cb062591364bb7bda8c251",
+   "sha256": "17ir0kmb6v9fyl6ink2mc25fxf0hs2kbcpfaxwcr8kz087n2bz7n"
+  }
+ },
  {
   "ename": "elfeed-web",
   "commit": "62459d16ee44d5fcf170c0ebc981ca2c7d4672f2",
@@ -27143,8 +27230,8 @@
     "s",
     "seq"
    ],
-   "commit": "d4e434fa1857ba2f58d27c7520ebeac0515cd140",
-   "sha256": "0vqqi7g2xwsldmgffi1ygfv87qar6xyqk9r2j23hpyqjh9pzcvx5"
+   "commit": "1e277684d8a6681a2410cce2dd589ee30a998369",
+   "sha256": "1gnr61ibzcznfqy5f8capmbz75rcfikwy106rjdmp45qz2jwp4di"
   },
   "stable": {
    "version": [
@@ -27451,20 +27538,20 @@
   "url": "https://thelambdalab.xyz/git/elpher.git",
   "unstable": {
    "version": [
-    20220228,
-    1307
+    20220411,
+    818
    ],
-   "commit": "ecb5e17d37249bc38c25ee278094fb93b63b0a49",
-   "sha256": "0q2wmsxvcg6c98fbnldk64lc49zlzd42k8zisk03f8g91l12wxac"
+   "commit": "ab75cffa4572115c3d6b17348b6bfa2f746f4798",
+   "sha256": "166fjq9d883hifa35zklyjrm4c575nd6zxdx7akbwibrgwi65bl0"
   },
   "stable": {
    "version": [
     3,
     3,
-    2
+    3
    ],
-   "commit": "6e3a8ef5af192eddcd834efac49866f84e2c73dd",
-   "sha256": "1p43x7mf14q84armxhp294xaclq5c6mpggq619ravia0kdrqij1w"
+   "commit": "ab75cffa4572115c3d6b17348b6bfa2f746f4798",
+   "sha256": "166fjq9d883hifa35zklyjrm4c575nd6zxdx7akbwibrgwi65bl0"
   }
  },
  {
@@ -27546,15 +27633,26 @@
   "repo": "AdamNiederer/elquery",
   "unstable": {
    "version": [
-    20200628,
-    1756
+    20220331,
+    143
    ],
    "deps": [
-    "dash",
-    "s"
+    "dash"
+   ],
+   "commit": "38f3bd41096cb270919b06095da0b9ac1add4598",
+   "sha256": "169i8nd0iwapn2r9grni40qcgzkwsa7267c2z1cdwmwlb5whqs34"
+  },
+  "stable": {
+   "version": [
+    1,
+    1,
+    0
    ],
-   "commit": "cba7629ad886c4e51d66f8b509aad48bdfe100cc",
-   "sha256": "119g9ca40rg0aam7i2n4jhjzjzm8r7bg6q0yjaw5x1j7ywks5af6"
+   "deps": [
+    "dash"
+   ],
+   "commit": "8d82d0d3005d6ec6d1e7fcd7f26abb1a165cc79a",
+   "sha256": "035zjzmd7yfw0rsjpaklc2wwiqw6brkjadch9x8n8n2gjyxg05mn"
   }
  },
  {
@@ -27804,11 +27902,11 @@
   "repo": "emacscollective/elx",
   "unstable": {
    "version": [
-    20220321,
-    1200
+    20220331,
+    2252
    ],
-   "commit": "fb5fe4e017d5a10a9ae4c9e17d6a9c8ac656530a",
-   "sha256": "1rhrvn9vmb00makvg2gdaaakg76wpsl7spn402hyzgg7jhmqhfgs"
+   "commit": "ea0b10340b22e8dd0454fe37ba84ff2157fada4f",
+   "sha256": "1p2jcq3yyasad6c9dbnc4sm3ksx1z023s1j55qfffl238rh0kgrh"
   },
   "stable": {
    "version": [
@@ -27828,11 +27926,11 @@
   "repo": "tecosaur/emacs-everywhere",
   "unstable": {
    "version": [
-    20220220,
-    1404
+    20220407,
+    329
    ],
-   "commit": "f23230e67c45536501d651ef6b93546b4ac9fe4f",
-   "sha256": "0x9kfrcf59l0ql9b71a4hbgxjl9lb5w0fwydxcyz5ib0yk5nca55"
+   "commit": "54b9ba1ac0d7f8b644354fd6d27c9e3aff111dcc",
+   "sha256": "165ba97ll0k8fsr3k2bxpwg4lnmd3513vn4mdgxcx9ll5p1jr4nd"
   }
  },
  {
@@ -27882,11 +27980,11 @@
   "repo": "skeeto/emacsql",
   "unstable": {
    "version": [
-    20220101,
-    1820
+    20220408,
+    1614
    ],
-   "commit": "374726060d74df0e2bcb9d0355ff41e2c400ed30",
-   "sha256": "0z382qksrwhkv0ayjp8nays65c3xwd4kylj41k1pc3nnqg6b2k45"
+   "commit": "373975cbccf7776af771e23f86043b236a330702",
+   "sha256": "0p4aj1h0qp201vywdlsc8snga8b6bn1ndzrzsaw7rwpa3b6c4i4s"
   },
   "stable": {
    "version": [
@@ -27898,40 +27996,6 @@
    "sha256": "1c84gxr1majqj4b59wgdy3lzm3ap66w9qsrnkx8hdbk9895ak81g"
   }
  },
- {
-  "ename": "emacsql-libsqlite3",
-  "commit": "4e7ce4ac946c7b7e2c4feecd3b753ea163ecc435",
-  "sha256": "0cpniv5r9k38qapyzhzcjhb0hpv7i6jxqnxy6nwm7ml6nhrgkai9",
-  "fetcher": "github",
-  "repo": "emacscollective/emacsql-libsqlite3",
-  "unstable": {
-   "version": [
-    20220129,
-    2241
-   ],
-   "deps": [
-    "emacsql",
-    "emacsql-sqlite",
-    "sqlite3"
-   ],
-   "commit": "2aca80a3869d4fd654e79c4a1e20b5227fc2ba39",
-   "sha256": "0x0fmxgjs17hckx2a32y96nlqdcsx42wcw4lpyc6nk98ikraipgq"
-  },
-  "stable": {
-   "version": [
-    0,
-    3,
-    0
-   ],
-   "deps": [
-    "emacsql",
-    "emacsql-sqlite",
-    "sqlite3"
-   ],
-   "commit": "2aca80a3869d4fd654e79c4a1e20b5227fc2ba39",
-   "sha256": "0x0fmxgjs17hckx2a32y96nlqdcsx42wcw4lpyc6nk98ikraipgq"
-  }
- },
  {
   "ename": "emacsql-mysql",
   "commit": "9cc47c05fb0d282531c9560252090586e9f6196e",
@@ -27946,8 +28010,8 @@
    "deps": [
     "emacsql"
    ],
-   "commit": "374726060d74df0e2bcb9d0355ff41e2c400ed30",
-   "sha256": "0z382qksrwhkv0ayjp8nays65c3xwd4kylj41k1pc3nnqg6b2k45"
+   "commit": "373975cbccf7776af771e23f86043b236a330702",
+   "sha256": "0p4aj1h0qp201vywdlsc8snga8b6bn1ndzrzsaw7rwpa3b6c4i4s"
   },
   "stable": {
    "version": [
@@ -27976,8 +28040,8 @@
    "deps": [
     "emacsql"
    ],
-   "commit": "374726060d74df0e2bcb9d0355ff41e2c400ed30",
-   "sha256": "0z382qksrwhkv0ayjp8nays65c3xwd4kylj41k1pc3nnqg6b2k45"
+   "commit": "373975cbccf7776af771e23f86043b236a330702",
+   "sha256": "0p4aj1h0qp201vywdlsc8snga8b6bn1ndzrzsaw7rwpa3b6c4i4s"
   },
   "stable": {
    "version": [
@@ -28006,8 +28070,8 @@
    "deps": [
     "emacsql"
    ],
-   "commit": "374726060d74df0e2bcb9d0355ff41e2c400ed30",
-   "sha256": "0z382qksrwhkv0ayjp8nays65c3xwd4kylj41k1pc3nnqg6b2k45"
+   "commit": "373975cbccf7776af771e23f86043b236a330702",
+   "sha256": "0p4aj1h0qp201vywdlsc8snga8b6bn1ndzrzsaw7rwpa3b6c4i4s"
   },
   "stable": {
    "version": [
@@ -28022,6 +28086,45 @@
    "sha256": "1c84gxr1majqj4b59wgdy3lzm3ap66w9qsrnkx8hdbk9895ak81g"
   }
  },
+ {
+  "ename": "emacsql-sqlite-builtin",
+  "commit": "780e7b4449c54f6ff5716b4953c85accfb7f0ebd",
+  "sha256": "1a062am3ff11i8nh368m8yq8vwcgl9d7i4bcfilpx9zzm1car1va",
+  "fetcher": "github",
+  "repo": "emacscollective/emacsql-sqlite-builtin",
+  "unstable": {
+   "version": [
+    20220331,
+    1934
+   ],
+   "deps": [
+    "emacsql",
+    "emacsql-sqlite"
+   ],
+   "commit": "0f7b7b02fb9a49fbebda2c0f830f2e43dd1e22d0",
+   "sha256": "063j84zv4zfhbgszkjy4ldqbh9ij11sfpd5l6a1hyr81ywrq45j8"
+  }
+ },
+ {
+  "ename": "emacsql-sqlite-module",
+  "commit": "0efbc8e05348b2e87f9d1f08629e7a2389a089f4",
+  "sha256": "1p3jh49r7cmbc3r79ws3l44pxyrf9faywvgwhiakpa51295ilcqc",
+  "fetcher": "github",
+  "repo": "emacscollective/emacsql-sqlite-builtin",
+  "unstable": {
+   "version": [
+    20220407,
+    1931
+   ],
+   "deps": [
+    "emacsql",
+    "emacsql-sqlite",
+    "sqlite3"
+   ],
+   "commit": "0f7b7b02fb9a49fbebda2c0f830f2e43dd1e22d0",
+   "sha256": "063j84zv4zfhbgszkjy4ldqbh9ij11sfpd5l6a1hyr81ywrq45j8"
+  }
+ },
  {
   "ename": "emacsql-sqlite3",
   "commit": "5a25cf38b4f39b1c4d259143f1586fdad605b101",
@@ -28156,11 +28259,11 @@
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20220326,
-    56
+    20220413,
+    2146
    ],
-   "commit": "b80d96ce0ab79e73829322e46c6d7493eb2b8c34",
-   "sha256": "1jsynjl0y7w0jqxqlibg8m4rwzv9lxj443m6dlac6zncz8plnizp"
+   "commit": "ab778510d5db9935a2d436b13d98c47b824172ee",
+   "sha256": "1w2jiv8wffm4lf22bkc4znbk20jarnpwl5483jd3bfg712ykqcsq"
   },
   "stable": {
    "version": [
@@ -28179,15 +28282,15 @@
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20220321,
-    239
+    20220413,
+    1944
    ],
    "deps": [
     "consult",
     "embark"
    ],
-   "commit": "b80d96ce0ab79e73829322e46c6d7493eb2b8c34",
-   "sha256": "1jsynjl0y7w0jqxqlibg8m4rwzv9lxj443m6dlac6zncz8plnizp"
+   "commit": "ab778510d5db9935a2d436b13d98c47b824172ee",
+   "sha256": "1w2jiv8wffm4lf22bkc4znbk20jarnpwl5483jd3bfg712ykqcsq"
   },
   "stable": {
    "version": [
@@ -28627,8 +28730,8 @@
     "emojify",
     "request"
    ],
-   "commit": "8ebfc21d243fc17faf074b36dbc4be6141139906",
-   "sha256": "1mdh1f3lbng0nbwih3haf7wj4x4mmgviziv5fwki449495mw041q"
+   "commit": "97848eefd56b569e6090f9f09d4f1c21c57a4249",
+   "sha256": "1mvxdlr0a4rwjy0pj4n7rp00q80ah8i6cyz62wlyp942aazmjp7j"
   },
   "stable": {
    "version": [
@@ -28947,8 +29050,8 @@
     "inheritenv",
     "seq"
    ],
-   "commit": "57d78f0138d9c676dff182e713249ad055ccf85d",
-   "sha256": "12bs9ywyf30qrmhibbdvcf5i24mvq8l2j3y0fv32fb2ydk4lpcmw"
+   "commit": "4730b31ff1479b6d822ccc7517251dcb52de45b3",
+   "sha256": "0w2fnqqihiqkkqw1x1gghgd0644gf7r5wp12dr7h1ljhfcb4kz83"
   },
   "stable": {
    "version": [
@@ -29085,14 +29188,14 @@
   "repo": "emacscollective/epkg",
   "unstable": {
    "version": [
-    20220216,
-    1916
+    20220402,
+    1046
    ],
    "deps": [
     "closql"
    ],
-   "commit": "475bfb19e293edcdbeb23d30b2e4954ca7ab8f39",
-   "sha256": "0f4p5xrlsfmsn61xvh3mx9y84bklsyjz6jgkdajiyd7wrmhlyjzf"
+   "commit": "eb16c8ca8cfe989ac085d335c9b17f2c496fd29f",
+   "sha256": "0wfhjz5dcws4vg8xj58qs60pr27nh1kwskfg29wcfq4gix4v701l"
   },
   "stable": {
    "version": [
@@ -29122,8 +29225,8 @@
     "epkg",
     "marginalia"
    ],
-   "commit": "d41cfe1a00d01a45938d2af2fb311fdb17d3c381",
-   "sha256": "0i295rr9fslhxrqh8967whq1h903i3a45c4x6ycff1fhrxb87frf"
+   "commit": "6e6bf0c552e27416dccaf90cb2abdd37f244c2ff",
+   "sha256": "063cjypy35argxr99g23hfhls3bd04k6ywa0r5zb8721vcd6qrkr"
   },
   "stable": {
    "version": [
@@ -29216,21 +29319,6 @@
    "sha256": "1qa1nq63kax767gs53s75ihspirvh69l4xdm89mj57qvrbpz36z5"
   }
  },
- {
-  "ename": "eprime-mode",
-  "commit": "41405ce2b327350415db3c4f13266856909d0cf9",
-  "sha256": "0vhp6ccsxjxnka4gsicnf71d7qy9wsxh2adnvhxk2v4p99ifygsl",
-  "fetcher": "github",
-  "repo": "VioletHynes/eprime-mode",
-  "unstable": {
-   "version": [
-    20140513,
-    1816
-   ],
-   "commit": "17a481af26496be91c07139a9bfc05cfe722506f",
-   "sha256": "1wwg46xdb488wxvglwvsy08vznrnmdmmbcvm9vb60dy3gqjmz7cw"
-  }
- },
  {
   "ename": "eproject",
   "commit": "d7e82668617a9b599f8994c720f3f123ba1e008a",
@@ -29699,14 +29787,14 @@
   "repo": "ergoemacs/ergoemacs-mode",
   "unstable": {
    "version": [
-    20220223,
-    1148
+    20220411,
+    338
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "757475874a840f99b20c56182c7199257b6ae477",
-   "sha256": "1ipwzl0l26g5qvc1sgmz2ra5vn1j3hl0mnkgzpa3j4p8gsmxdiqr"
+   "commit": "9cd89eef490f6c9f4af273bb3dd2c68d5ed2de61",
+   "sha256": "10p8pi5hlaka2pbrrzfcxjsrv142394k17z8hdx1fq0gvjcycrpl"
   },
   "stable": {
    "version": [
@@ -29752,18 +29840,18 @@
     20200914,
     644
    ],
-   "commit": "724723ed0a6b179398f4105f5eb5ea088d1bac4a",
-   "sha256": "0qzg5qhf3p4ifspbz6l1yj4fl6sdgbi74kprql20sx9y58dyhamd"
+   "commit": "505464961f07f0991263708fd8cbf5f7ad12f53f",
+   "sha256": "149g366ijc7aqglf27xsy806az8r2s8s6p8w8rx4wvdrhds2wpl7"
   },
   "stable": {
    "version": [
     2,
     6,
     2,
-    1
+    2
    ],
-   "commit": "59c7944b1a2e8015e473eb1932353818614a1e5b",
-   "sha256": "0p6jh8hyyf7xg0sni2rchck2fd1wyr5v106dfxxm09krxxawh0nh"
+   "commit": "442c76badc353d1b621243c43293106f60f7d746",
+   "sha256": "0kskd56y71p4w1bgr15szbzjl05kfxpf1cs4bd9dnwdwfp5s0ygw"
   }
  },
  {
@@ -29777,18 +29865,18 @@
     20220215,
     1844
    ],
-   "commit": "510b025db164ec18e49117d070f4e08ebe8f4da1",
-   "sha256": "1wliqzp5nw07qxmy9024i2dmbidn9216niz09299q9z447raisp3"
+   "commit": "ca880f9bdde00289e3e8563712a84d164abf7654",
+   "sha256": "0danaqzagnmgj8i9645pk3963qg7y79kiipmivhjyrksi2llgg9g"
   },
   "stable": {
    "version": [
     25,
     0,
     -1,
-    2
+    3
    ],
-   "commit": "85d0a8366e64f8272e332a63a2cba59afa3f7eb9",
-   "sha256": "0nln44fd5kxjsgr0k95xn46jshp035s66rna7gb0lsm2iggcfwy8"
+   "commit": "47f121af8ee55a0dbe2a8c9ab85031ba052bad6b",
+   "sha256": "1ir42hz81bzxn1shqq0gn824hxd6j774889vjy68psi95psfs8r2"
   }
  },
  {
@@ -30310,14 +30398,14 @@
   "repo": "Phundrak/eshell-info-banner.el",
   "unstable": {
    "version": [
-    20220326,
-    933
+    20220402,
+    1721
    ],
    "deps": [
     "s"
    ],
-   "commit": "9c17e92f0229c9002e071842a88396c3f2439d72",
-   "sha256": "08kqqlvia3hzl9yq5yia92a27rk3fsahdizlf7rpywkmj5aix43l"
+   "commit": "53fc69b8712b9869cee49468a6e418d64d2c3ab9",
+   "sha256": "16ma3z7sxj95p3jfaszdvaj45rjkmb806mlm2vv5pgcbzqjfhrp6"
   },
   "stable": {
    "version": [
@@ -30491,6 +30579,30 @@
    "sha256": "13dwaq8q23rwmrkpy3gvf7aswrkk6b9ak5221xl7n0bld4wdhq3j"
   }
  },
+ {
+  "ename": "eslint-disable-rule",
+  "commit": "1098ad81fe2478db807fb7860f32368bef26f576",
+  "sha256": "0659b6yqi5hyq6sbvx759axx0ngfw3zmar08l84vdzs564zkcjy7",
+  "fetcher": "github",
+  "repo": "DamienCassou/eslint-disable-rule",
+  "unstable": {
+   "version": [
+    20220328,
+    354
+   ],
+   "commit": "7d4cc05d336fbc465f91a87b38bf360efaf76fcf",
+   "sha256": "08428v3w80v16c8a57gd6abfz2jafvrh0sbscsxm07ykcsp7y2cf"
+  },
+  "stable": {
+   "version": [
+    0,
+    2,
+    0
+   ],
+   "commit": "7d4cc05d336fbc465f91a87b38bf360efaf76fcf",
+   "sha256": "08428v3w80v16c8a57gd6abfz2jafvrh0sbscsxm07ykcsp7y2cf"
+  }
+ },
  {
   "ename": "eslint-fix",
   "commit": "b46e83f2ea2c4df1ef343c79c7e249605c9639b3",
@@ -30515,6 +30627,24 @@
    "sha256": "1l7pm0ywjby0giilyn6qsz1zh54sgmvmii7y9jhrva13c5kgg9an"
   }
  },
+ {
+  "ename": "eslint-rc",
+  "commit": "05462dc69319f57b3f0a3eb0ecb7d3d97978f364",
+  "sha256": "1pn1mwlkqnb4cfb07wvqc39v2071sp0vhi275rrkhxip3gib1sgd",
+  "fetcher": "github",
+  "repo": "jjuliano/eslint-rc-emacs",
+  "unstable": {
+   "version": [
+    20220328,
+    800
+   ],
+   "deps": [
+    "eslint-fix"
+   ],
+   "commit": "eb6f3e715792952bc957d5dc8ab1a607f3dbbd55",
+   "sha256": "1bdv3lbcq8wppcn8dcbp53zsxrz3qaz72iazpg5dbdq047rm6s1x"
+  }
+ },
  {
   "ename": "eslintd-fix",
   "commit": "c72d2b3ee9b8066d51d09e165e58e9846ca879cc",
@@ -30925,8 +31055,8 @@
     "cl-lib",
     "kv"
    ],
-   "commit": "f88a323bd15ad7bd94eda684e1a36525ba81a089",
-   "sha256": "1sx8mjk0pfbl664brfwmswn6q1z0iyz23d1457z1imh98b1g91xy"
+   "commit": "23c9684af4c0548dc00e28fd7b504fcfd43abb5f",
+   "sha256": "0sr31xarr8d9711x3mhy2p2wh6f5mk7j39sr5233b9qkq9a4k947"
   },
   "stable": {
    "version": [
@@ -31275,6 +31405,29 @@
    "sha256": "19s6cid42q0lm2w94a7f6sxvmy3zpjdj5r5dbwcxxp5n3qfs7nip"
   }
  },
+ {
+  "ename": "everlasting-scratch",
+  "commit": "7d14ddda9729eec229a72a8827d0f0a5be779db7",
+  "sha256": "0ikpp9cvi4xh2bqlza8p2bnw26mv0km33ywp0l3a6n35n1f068v6",
+  "fetcher": "github",
+  "repo": "beacoder/everlasting-scratch",
+  "unstable": {
+   "version": [
+    20220412,
+    921
+   ],
+   "commit": "b3f8339f9564a1926bd8b71c163fa7660cc3b1f4",
+   "sha256": "17lbrcgddrxw111a8al3i5cgnksmkv1qi0wzqzmvvggq073mvmqr"
+  },
+  "stable": {
+   "version": [
+    0,
+    1
+   ],
+   "commit": "509cf24422d4047b110aac8ed077b52a8011cfe7",
+   "sha256": "04snf28gk7lc9pd5ilv9w1xjm14fi3ajp6dwaz4bbq8haacm3hpz"
+  }
+ },
  {
   "ename": "evil",
   "commit": "69567536a89f0294726ae58f748386a8d336c55e",
@@ -31283,15 +31436,15 @@
   "repo": "emacs-evil/evil",
   "unstable": {
    "version": [
-    20220309,
-    2216
+    20220413,
+    2212
    ],
    "deps": [
     "cl-lib",
     "goto-chg"
    ],
-   "commit": "3e41a823334abbba9cf16e482855699054d9dfe0",
-   "sha256": "1ir4ybrnylx9slyb7znrshfjf0gw1xi7f9nf6bryidqxspsn2ri5"
+   "commit": "05714e8daacadb7603a05ffe81d1fbda7439a748",
+   "sha256": "0240j6xqvy6mpsj4id5xs1i5g9scipa40i02m29c0m4nw8alyg11"
   },
   "stable": {
    "version": [
@@ -31485,15 +31638,15 @@
   "repo": "emacs-evil/evil-collection",
   "unstable": {
    "version": [
-    20220314,
-    1559
+    20220414,
+    250
    ],
    "deps": [
     "annalist",
     "evil"
    ],
-   "commit": "e55718869252a8cd46e61e350bb514194a37f2f8",
-   "sha256": "0inq608gk9kn3383qni7ll93qhw3qqy7yi22ympv0y3279n8725b"
+   "commit": "ceac1a9681cb47de35aa37d63532b1b92cd58b72",
+   "sha256": "1w77sbfgpyhg0631a3f8lfi4qg5ncqalklkx21fpx2195lsjhd17"
   },
   "stable": {
    "version": [
@@ -32051,26 +32204,26 @@
   "repo": "redguardtoo/evil-matchit",
   "unstable": {
    "version": [
-    20210923,
-    931
+    20220404,
+    221
    ],
    "deps": [
     "evil"
    ],
-   "commit": "14c7c7ed0a1ca8d3407688e0150f794db9389997",
-   "sha256": "1yhn38hh8rqi60h3pfqb18fvdgxks91v561dbfrbsnwnlw8babxn"
+   "commit": "1884276feca8bd927a371760673b0f99d734e1c5",
+   "sha256": "12as39q0ya1174h867fkz3g3vph8mdni6k0mbdfb8r3l6x7rw6sl"
   },
   "stable": {
    "version": [
     2,
     4,
-    1
+    3
    ],
    "deps": [
     "evil"
    ],
-   "commit": "9b228b097a863e9deef8033b11747597e055674b",
-   "sha256": "0cxv1bmbnir59k778dip5mkjyqhbh10pk9b4ayvwpgiz25dlp4ss"
+   "commit": "1884276feca8bd927a371760673b0f99d734e1c5",
+   "sha256": "12as39q0ya1174h867fkz3g3vph8mdni6k0mbdfb8r3l6x7rw6sl"
   }
  },
  {
@@ -32186,20 +32339,20 @@
   "repo": "redguardtoo/evil-nerd-commenter",
   "unstable": {
    "version": [
-    20220106,
-    1224
+    20220404,
+    301
    ],
-   "commit": "42ba1a473b4f1df061baddd2f8b812a2f35e366e",
-   "sha256": "1y6qy4gv7k8aghi5snvh248nxpgxv0daryd2794n6gfb4ciwycrr"
+   "commit": "29ced6fda6a76771a8a054ef55c13a1330793d4d",
+   "sha256": "0xnm8i23c2p3mdf4xxjk00766ygvysk7c8iib2jkah5pfg6jc9vb"
   },
   "stable": {
    "version": [
     3,
     5,
-    6
+    7
    ],
-   "commit": "42ba1a473b4f1df061baddd2f8b812a2f35e366e",
-   "sha256": "1y6qy4gv7k8aghi5snvh248nxpgxv0daryd2794n6gfb4ciwycrr"
+   "commit": "29ced6fda6a76771a8a054ef55c13a1330793d4d",
+   "sha256": "0xnm8i23c2p3mdf4xxjk00766ygvysk7c8iib2jkah5pfg6jc9vb"
   }
  },
  {
@@ -32620,15 +32773,15 @@
   "repo": "hlissner/evil-snipe",
   "unstable": {
    "version": [
-    20211114,
-    1647
+    20220403,
+    1639
    ],
    "deps": [
     "cl-lib",
     "evil"
    ],
-   "commit": "a79177df406a79b4ffa25743c752f21363bba1cc",
-   "sha256": "0pz2s0g0859zhyryvn1glngw1aq7a04x9rydl1l89h50hf5avmvj"
+   "commit": "1444065e3fb637ec3c976ce68a4679625713b1d5",
+   "sha256": "1lzjw22fmjhw1ivnn9053n3zicnb8k2jgwyzvyv6x29fvqhw5xgb"
   },
   "stable": {
    "version": [
@@ -32714,14 +32867,14 @@
   "repo": "emacs-evil/evil-surround",
   "unstable": {
    "version": [
-    20210615,
-    2119
+    20220412,
+    1724
    ],
    "deps": [
     "evil"
    ],
-   "commit": "282a975bda83310d20a2c536ac3cf95d2bf188a5",
-   "sha256": "0f9y5dwjkjv768s63bypp6nb51kklhkq58ixgzfs59r423y8l1nl"
+   "commit": "2bc8aa6425f1311e985cf51ea6b5233c1ee6ce1c",
+   "sha256": "1ghc10rsrfvmd7m5qf7695gz241v9m5c2fg2mflwy8pw0h2l9nki"
   },
   "stable": {
    "version": [
@@ -32811,8 +32964,8 @@
    "deps": [
     "evil"
    ],
-   "commit": "3e41a823334abbba9cf16e482855699054d9dfe0",
-   "sha256": "1ir4ybrnylx9slyb7znrshfjf0gw1xi7f9nf6bryidqxspsn2ri5"
+   "commit": "05714e8daacadb7603a05ffe81d1fbda7439a748",
+   "sha256": "0240j6xqvy6mpsj4id5xs1i5g9scipa40i02m29c0m4nw8alyg11"
   },
   "stable": {
    "version": [
@@ -32835,15 +32988,15 @@
   "repo": "iyefrat/evil-tex",
   "unstable": {
    "version": [
-    20211208,
-    1631
+    20220412,
+    639
    ],
    "deps": [
     "auctex",
     "evil"
    ],
-   "commit": "0fa85c3fc88d96621002b5a1b79efcc06776642f",
-   "sha256": "0r38d1z7xdmiwxvpkzfbisd8scjj5i4v1y629j5n73f2xapk83df"
+   "commit": "ae397c8bfe8d16e54e96a9955273b767fc2347fd",
+   "sha256": "1lz787yshg8zadd9bplx0cppn4ch7sfrwppa5spivnysnnxh876k"
   },
   "stable": {
    "version": [
@@ -33014,15 +33167,15 @@
   "repo": "meain/evil-textobj-tree-sitter",
   "unstable": {
    "version": [
-    20220325,
-    1401
+    20220404,
+    1501
    ],
    "deps": [
     "evil",
     "tree-sitter"
    ],
-   "commit": "d488792ee1ceadf3ae4a8b7b93ca3a88d36111cc",
-   "sha256": "0mwxv0al1i8vplsh2bl8y5vl9zga6zlz6f8mjbbm6gvcnzpbz5ff"
+   "commit": "e5fda8eca926e65f7aadc9ed27d768eb6d1d415f",
+   "sha256": "00r744a9yym36by50d94xarnk0pcdvikka65681j1wrwcxv9narm"
   }
  },
  {
@@ -33061,8 +33214,8 @@
     "tree-edit",
     "tree-sitter"
    ],
-   "commit": "63816d614e6e2112c2f26e65afd7440f022ba2ad",
-   "sha256": "1c0s9hsm5wisikgxzskmnkin0r2vs9yc5yhgkjrsrvaiiv05g9ip"
+   "commit": "774a1e9598617f334fcd31aa606c5e738012fb60",
+   "sha256": "1bc51pmrr37yf116vmw436y2gidr5410ya2vlylrh3scssyd6zgw"
   }
  },
  {
@@ -33465,8 +33618,8 @@
    "deps": [
     "cl-lib"
    ],
-   "commit": "3a8d97c096c2c5714b667130fd8a80d5622ee067",
-   "sha256": "1fdfg9zblk82546fhmha84lz45g4nrgmqqq39jsr601axalfkl7q"
+   "commit": "6336db9be13d46e2d4bc3b50bc37a3fbf30fdc9e",
+   "sha256": "17nw4rim92mf5yvfgjwryx2r8cijkdrqxsvsjcyhhkcycylhkyjv"
   },
   "stable": {
    "version": [
@@ -33766,11 +33919,11 @@
   "repo": "agzam/exwm-edit",
   "unstable": {
    "version": [
-    20200728,
-    8
+    20220414,
+    106
    ],
-   "commit": "2fd9426922c8394ec8d21c50dcc20b7d03af21e4",
-   "sha256": "1gwqwj50ch8iib5yqbyvski7vxiwid6s49lj2xcy5kksnx1a2410"
+   "commit": "b5b7e950f57e30befd68d51df34540b70e6ac28f",
+   "sha256": "11yjvry950xiq91rzbx9jsa8hx3lnabhkqzgiqlcgx36q6diw6fh"
   }
  },
  {
@@ -34035,15 +34188,15 @@
   "repo": "rejeep/f.el",
   "unstable": {
    "version": [
-    20210624,
-    1103
+    20220405,
+    1534
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "50af874cd19042f17c8686813d52569b1025c76a",
-   "sha256": "0k6qp5vqyiql9f6i6z95iskjpv9wn6sd66wnf2x0jxbws4r2bjxy"
+   "commit": "b5cb884b3b4372a6f3d1d4428cf092ca1e5c8044",
+   "sha256": "04wa28css71k5h7faxybczl0qy008kk1m5pdfb53g7ybjrn5cxdn"
   },
   "stable": {
    "version": [
@@ -34206,19 +34359,19 @@
   "repo": "WJCFerguson/emacs-faff-theme",
   "unstable": {
    "version": [
-    20220318,
-    2213
+    20220407,
+    145
    ],
-   "commit": "c58c162a2d1284033497feff4bfa8c3210685d9d",
-   "sha256": "0v5xn0zpc2khy97pbhvhja724hfc9y3rm9fmqf0xzpm6czbgi4xr"
+   "commit": "f824c3f55ea42d65e0b632879c6948d3eb43b2f3",
+   "sha256": "1i36ndcak5svml173v98dnw9vwa8bc0qxhnkwsrwmrnvg44rw0a0"
   },
   "stable": {
    "version": [
     3,
-    1
+    2
    ],
-   "commit": "1385058dfe1db579cc5e08bd81ad9b15282f0650",
-   "sha256": "1ph7myinasxbamr7vpiijihqniq06ng4h58jgh04xb7vvi4b07nx"
+   "commit": "fffae9ada9057e81812f90edbd589f4a4f346768",
+   "sha256": "1rcjawwjk0jkihv26wrhhp0ncnj9qq1q16gkb9c8ys1qvaqyaiah"
   }
  },
  {
@@ -34706,11 +34859,11 @@
   "url": "https://git.sr.ht/~technomancy/fennel-mode",
   "unstable": {
    "version": [
-    20220309,
-    445
+    20220329,
+    116
    ],
-   "commit": "c55eecd7c731a18c40be98684370c4c6903d243d",
-   "sha256": "1cg21a2p9pqx9dif35k0p393ckz8f433qznwxgircajjmz65b7b2"
+   "commit": "50ef3c6246f36085cd908cf5432133cadb792304",
+   "sha256": "0rk5x4ipam32aizdjinhbmb0cjg7wakdh78fnm60jc7a07175ip3"
   },
   "stable": {
    "version": [
@@ -34752,8 +34905,8 @@
     "f",
     "s"
    ],
-   "commit": "dd51ad1a5a0d85ab3c71e9bd31499d50ec8b1f74",
-   "sha256": "1qvi1z6w8j94pp71gwvjd8h14m6fnf0wg824iwk7pvfyhfmi3p91"
+   "commit": "f261845c9b051614a8408be4c772912b12e8f2c9",
+   "sha256": "0kb1yafk1hrc80l7r6q2ffq1pmy93xajahrdrs6w37qyn00pwp32"
   },
   "stable": {
    "version": [
@@ -34926,8 +35079,8 @@
     20210707,
     354
    ],
-   "commit": "466b2314f48aee2bab17810eb4fd7f9b061c9a46",
-   "sha256": "1dmdmgmb7gw2p62p1i1ii1b4b6wvh0kg1vvvlfpx5jmv2ix01drc"
+   "commit": "68fc17bd7e7cfdcdfc25b8c30fe44a3e8c165dd5",
+   "sha256": "0h31p0dxs6gyphcmn0s5bay653fmdqmyj4yzb42bhngpdid0ykb6"
   },
   "stable": {
    "version": [
@@ -35207,8 +35360,8 @@
     "s",
     "transient"
    ],
-   "commit": "be1ae9bcb1b85d93f138c510dbc16c28af228916",
-   "sha256": "0jslc8j153sglagfjq5vrcnhgzjjxkf763h3md9735z231svvvk6"
+   "commit": "6e707da7ffc87d4e90c90694004d91dfa8b1d4ca",
+   "sha256": "16cxd0hdn7wn3v8bwrr06y1q0grcllqj5qyajhbrlqwws1y86d0h"
   },
   "stable": {
    "version": [
@@ -36069,8 +36222,8 @@
   "repo": "flycheck/flycheck",
   "unstable": {
    "version": [
-    20220314,
-    27
+    20220328,
+    1518
    ],
    "deps": [
     "dash",
@@ -36078,12 +36231,12 @@
     "pkg-info",
     "seq"
    ],
-   "commit": "278d0810f05eb03600d835c2bdd67d6b55a58034",
-   "sha256": "1c722aapkqbkxqchpchd2id9kz4hv2dckyl851x4na3yd7k0dzky"
+   "commit": "55f25fd98abc145c0c464756504132c271f0f039",
+   "sha256": "0z1j5w7kifk130ijgkajbxg7n3kj3znn3rd4kwpxb2njwi5ml18x"
   },
   "stable": {
    "version": [
-    31
+    32
    ],
    "deps": [
     "dash",
@@ -36091,8 +36244,8 @@
     "pkg-info",
     "seq"
    ],
-   "commit": "401b115d10e202a1b31f57340438420081af21ce",
-   "sha256": "141i6wzqlb0dslmca6930cal7q4y5wbwzmxrpjk3hgm6nxz483p8"
+   "commit": "3b5b4248074f016922c2674789d4a242528cf4c7",
+   "sha256": "0dx6wqxz1yfp4shas4yn6abqc8bz21ks3glcyzznm3xspjdaq21s"
   }
  },
  {
@@ -36163,14 +36316,14 @@
   "repo": "leotaku/flycheck-aspell",
   "unstable": {
    "version": [
-    20220128,
-    1518
+    20220411,
+    826
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "ffe905560bb917ae4bbbbb8ad2d7e2c70664225a",
-   "sha256": "1rk5vlw8c2d0jycp1i7r030gldwg0fikj23fj7z3sw5x254p7waq"
+   "commit": "5ec0f9b28b1d86eec192b23bc24d9a33dfe51882",
+   "sha256": "02qv8gxlnasak87gggfg1643m5281fzjh4snpq1gjwyv6biqlldz"
   }
  },
  {
@@ -36410,8 +36563,8 @@
    "deps": [
     "flycheck"
    ],
-   "commit": "d8a6ee9a16aa24b5be01f1edf9843d41bdc75555",
-   "sha256": "010gzxwvr2p2wv358r76ajkn48ilgmkmv7z6bckqbap0cjhrqq43"
+   "commit": "35daaccc75b0367844b249a8cb05bf73bcebd52a",
+   "sha256": "0id3jp0d2bkrk17l6svj5c518yp6ndlqg7py962qdrvzz82004j7"
   },
   "stable": {
    "version": [
@@ -36995,8 +37148,8 @@
    "deps": [
     "flycheck"
    ],
-   "commit": "6b76fa9c43834fabe501c7ab1816797af4e4a7d1",
-   "sha256": "1l2lv9n159c04rk3z044ib5w1kpgld6j1i63106bmr3za3kkkqv6"
+   "commit": "69ccdf4b6e9cd87e8cce615884287b65d6ee6bb6",
+   "sha256": "1xk9ya7267yx8419cb9bm79p0nbxp9974lswypgxv90l4ra5p1jb"
   },
   "stable": {
    "version": [
@@ -37074,8 +37227,8 @@
     "grammarly",
     "s"
    ],
-   "commit": "2b71f7708798aba0c766768eeb161bd2696d663d",
-   "sha256": "0vg9gpa4sifzdv6z5ax3cqgmqa1xzaq4g5fqpswsyr55jaxpi5r7"
+   "commit": "b3c9c3f0e1f8954dcee9cd6661a8e39c6d7eddb9",
+   "sha256": "0vdcsy8hgs7pn9pinp1kv3bzxjqcp1ba43licinkxfpf08laiwdc"
   },
   "stable": {
    "version": [
@@ -37494,14 +37647,14 @@
   "repo": "emacs-languagetool/flycheck-languagetool",
   "unstable": {
    "version": [
-    20220228,
-    737
+    20220402,
+    1703
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "018b4e12b9b5e80e0169ce044fb2a898a747bd1f",
-   "sha256": "0v8wf6jax2gzqrsj8lijybc47bkz665mbw87a73iz6dcmlyrxsmy"
+   "commit": "60b1098139d5367c2d07b615d80d83f39ee316bc",
+   "sha256": "13rz1fy7pj16lfwnvhrgr1wzv32kiqvibi2sssb3vwnv6qfg885i"
   },
   "stable": {
    "version": [
@@ -37777,8 +37930,8 @@
     "flycheck",
     "package-lint"
    ],
-   "commit": "ecd03f83790611888d693c684d719e033f69cb40",
-   "sha256": "00py39n1383761wq6wp194pvyk94ydqdbxj9kl64g9jnipkp7849"
+   "commit": "615c1ed8c6fb7c73abec6aaa73d3fef498d231bc",
+   "sha256": "1qlsnqw88qalnh3sa0mzjkf8nfbyk6cdy7xmqiwdshym878qj4q0"
   },
   "stable": {
    "version": [
@@ -38226,8 +38379,8 @@
     "flycheck",
     "relint"
    ],
-   "commit": "4d112871b82d5ea6d0d3e4aaacc55a45536707b7",
-   "sha256": "1plqica209q1x8kzyy4iz97bvd8vqxgv1l00mlf946q201ps7yb1"
+   "commit": "c66d0c8d2e3a8abb6a3dfda597801e460b2eeb6f",
+   "sha256": "0ccvpj6bjjbski4kycdy97vhjxfz3wy4vsf62a3prygd1vjyplz5"
   },
   "stable": {
    "version": [
@@ -38709,11 +38862,11 @@
   "repo": "leotaku/flycheck-aspell",
   "unstable": {
    "version": [
-    20220128,
-    1518
+    20220411,
+    826
    ],
-   "commit": "ffe905560bb917ae4bbbbb8ad2d7e2c70664225a",
-   "sha256": "1rk5vlw8c2d0jycp1i7r030gldwg0fikj23fj7z3sw5x254p7waq"
+   "commit": "5ec0f9b28b1d86eec192b23bc24d9a33dfe51882",
+   "sha256": "02qv8gxlnasak87gggfg1643m5281fzjh4snpq1gjwyv6biqlldz"
   }
  },
  {
@@ -38788,8 +38941,8 @@
    "deps": [
     "flymake"
    ],
-   "commit": "097c8754367f68ea84eac9f5f31664cecb95eeb9",
-   "sha256": "1nw2lib8c919bwiljqbj2b098frw6ciamyd66ms131pzm633iplc"
+   "commit": "3163144d06fe1f9b10bc5a711ac22e5619aabc52",
+   "sha256": "1qhbijl750gbrwyi0lalrqapvzqrlxk0vf5zsf5iypgkxp02lv61"
   },
   "stable": {
    "version": [
@@ -38910,8 +39063,8 @@
    "deps": [
     "flycheck"
    ],
-   "commit": "850a3f2f6908db5d4a3739e385b2c9fb3ad488f9",
-   "sha256": "1axr0wgmjr58fhhl2zwh5l4wd9x8h66rv2917ynxwq61p955wi87"
+   "commit": "9040be3763b8f9952dccd9a04be25ac20a0f8745",
+   "sha256": "1003mxx8xl62z4srbdd9sz8f2l3g6h6rs29nvx99gpz4alh0ycd2"
   }
  },
  {
@@ -39016,8 +39169,8 @@
     "grammarly",
     "s"
    ],
-   "commit": "bb8bae85b0cd5a3d4603bbb35f9237bcd83d250f",
-   "sha256": "1a2mzmgp6sb0wylcasg764rczlqc0nj09wbxdfmdjghdcl679pr1"
+   "commit": "665f1404b4f99e5f067445f368042d3ec9388925",
+   "sha256": "0mjx0n1zh9chx6ywymrvb29br7zbxx8xxi93fy7kwcv0jk1jzysx"
   },
   "stable": {
    "version": [
@@ -39032,6 +39185,21 @@
    "sha256": "14irzjkqjk1ylwwb1w148f1rs8rlhkmi57mplj2mkx9q5hf6v6dz"
   }
  },
+ {
+  "ename": "flymake-hadolint",
+  "commit": "0d0ffd0d2b8c8b0557d5664b471c6050eeffa0fc",
+  "sha256": "16xn6i77r8c0m7v2m8n277gvifvvvn5mhpm06jgzhkgkkzdxn5g8",
+  "fetcher": "github",
+  "repo": "buzztaiki/flymake-hadolint",
+  "unstable": {
+   "version": [
+    20220328,
+    823
+   ],
+   "commit": "82a6df7f6cc95e1ab95c5d28f2edcd8c1d4c7382",
+   "sha256": "07fanb8ifdpwfnf1rr1h4v2dihmdnnxsikb9s9qxmfbpf0rmjnf9"
+  }
+ },
  {
   "ename": "flymake-haml",
   "commit": "cae2ac3513e371a256be0f1a7468e38e686c2487",
@@ -39257,14 +39425,14 @@
   "repo": "emacs-languagetool/flymake-languagetool",
   "unstable": {
    "version": [
-    20211227,
-    1908
+    20220414,
+    109
    ],
    "deps": [
     "s"
    ],
-   "commit": "330a277f6469f3382fb758bd19117aa4ca5aabf9",
-   "sha256": "1sgcws103qbj259zi0qrpn5cgjiab36sl2w2nnfs96bky228byc9"
+   "commit": "47170c0fffc95f965d4e1ef742cf052cfadd3439",
+   "sha256": "0na86dg6z75rycqpbg0f0mlzxzyjwvr78qjcvj1sh9pq8dwcilbl"
   },
   "stable": {
    "version": [
@@ -39380,8 +39548,8 @@
    "deps": [
     "flymake"
    ],
-   "commit": "dba854423933224f0d983bde8981f7c6b62a7865",
-   "sha256": "08j9zcj42zxwdlycqcivhh58rr1abafb66vbgcik9h2givnkx2ys"
+   "commit": "ca33d4816f30dfc589eaf9b38988607d622b6a3e",
+   "sha256": "0yfcghkbvi5f5vz1xigl0r0dl3091g5j9zafjy2pk2m8mh2jsnpw"
   },
   "stable": {
    "version": [
@@ -39469,8 +39637,8 @@
    "deps": [
     "flymake-easy"
    ],
-   "commit": "8f6222324e4f205312b51c8a862b24562db0e02e",
-   "sha256": "1cpfif8v9qrcfiklfy0rvj31f8ixj6npydzkqsn2xjxd8j8266zb"
+   "commit": "58aa83015faa491e336357a9a8592604fba52701",
+   "sha256": "1kl6b40a6p8nbhf4i6iv0wgn4dcfwpiw3s2hfyk6vp7lryc9jakn"
   },
   "stable": {
    "version": [
@@ -39608,15 +39776,15 @@
   "repo": "mohkale/flymake-rest",
   "unstable": {
    "version": [
-    20220313,
-    1311
+    20220409,
+    1233
    ],
    "deps": [
     "flymake",
     "let-alist"
    ],
-   "commit": "6c0f39ae1e8b476b195adfe477b40cf6c4a162b6",
-   "sha256": "1qmzf49ags9ymdfi7q4mk4amp522ssq2hnrknkrx1sj0lfxkkypw"
+   "commit": "4b7051222b64650e2ec8c8340fdbe792138ede83",
+   "sha256": "1bxyhqz4rgclqp4p29jkr5wvg143cd1f8nlv38zj23x8hfp2n6si"
   },
   "stable": {
    "version": [
@@ -39751,6 +39919,30 @@
    "sha256": "0v8sf5m0mygqahjyadxgffdf7p59wb0qnghyxajhc69sbg58hnnd"
   }
  },
+ {
+  "ename": "flymake-swi-prolog",
+  "commit": "2cd3a22a666eaa1161860e7c45a46dd51187773b",
+  "sha256": "0r5xr8gg5sshyf5iacmqiad10jrb1xay92mrc6v6a34y4x9grlmg",
+  "fetcher": "git",
+  "url": "https://git.sr.ht/~eshel/flymake-swi-prolog",
+  "unstable": {
+   "version": [
+    20220404,
+    950
+   ],
+   "commit": "ae0e4b706a40b71c007ed6cb0ec5425d49bea4c3",
+   "sha256": "07wpm394vm026ihw1lzndmrw8bx9fk48bh6569llvcw439ni0mzy"
+  },
+  "stable": {
+   "version": [
+    0,
+    2,
+    2
+   ],
+   "commit": "ae0e4b706a40b71c007ed6cb0ec5425d49bea4c3",
+   "sha256": "07wpm394vm026ihw1lzndmrw8bx9fk48bh6569llvcw439ni0mzy"
+  }
+ },
  {
   "ename": "flymake-vala",
   "commit": "855ea20024b606314f8590129259747cac0bcc97",
@@ -40502,8 +40694,8 @@
   "repo": "magit/forge",
   "unstable": {
    "version": [
-    20220326,
-    908
+    20220407,
+    1932
    ],
    "deps": [
     "closql",
@@ -40516,8 +40708,8 @@
     "transient",
     "yaml"
    ],
-   "commit": "2aaf4462e868acf6eca95e5ca2c3693c3f059c2b",
-   "sha256": "16d3zcjwxhy18jhgcznwx643v9fc93yxb6fxgkasrzb0dlxrhhwq"
+   "commit": "22c43d3471760dfe00cff0f27e8349ce0e3cb247",
+   "sha256": "1d0npv5vwp5nb0cl6dp917qg8c5w305w7k18hqm9kwz6wxn7v2cv"
   },
   "stable": {
    "version": [
@@ -40572,15 +40764,15 @@
   "repo": "lassik/emacs-format-all-the-code",
   "unstable": {
    "version": [
-    20220322,
-    1003
+    20220412,
+    1141
    ],
    "deps": [
     "inheritenv",
     "language-id"
    ],
-   "commit": "eb2a7fa6da15d23b57921218a36ac67d523e81f1",
-   "sha256": "1lf719fifgaci4hirz1bdnf918ijmkp017ynmlg1gq0lfx7ay7gj"
+   "commit": "a07bf109ce8e27458a40420508943f53856549fc",
+   "sha256": "0sj30s70nmm09rlq5h2fxjmrlw2mcwq30ncwqvlxqawpfpxzn5yj"
   },
   "stable": {
    "version": [
@@ -40657,11 +40849,11 @@
   "repo": "larsbrinkhoff/forth-mode",
   "unstable": {
    "version": [
-    20210829,
-    1824
+    20220402,
+    2103
    ],
-   "commit": "38d5152011ee67e0cff9d4a5ddfb1f908e5be013",
-   "sha256": "09irbi8z1p2006abl4fnkyfj3c16nzzf55wqighlc2ri2v8bbisb"
+   "commit": "122a9916c1ad1f1e3f4888951e1ad92a2fc10804",
+   "sha256": "1fb99l3kmxhhd9dyl99wy48b0r7zz5279nf4iargv7641xwkksy8"
   }
  },
  {
@@ -40877,11 +41069,11 @@
   "repo": "tarsius/frameshot",
   "unstable": {
    "version": [
-    20210819,
-    2123
+    20220407,
+    1933
    ],
-   "commit": "029df561ef6572b1ab034490ac48d909d037ac1d",
-   "sha256": "1b6frjhv4gkix0yj6ibvjgaf4y2b94xq0x4y021v086sp5ifsh3g"
+   "commit": "e33a2cfd591f59fe75723c556285669858d714bf",
+   "sha256": "0n94pn68bchm3s12mj0s46m3kvsrp4ijh0rry29azbkb4k0p791k"
   },
   "stable": {
    "version": [
@@ -41268,14 +41460,11 @@
   "repo": "fsharp/emacs-fsharp-mode",
   "unstable": {
    "version": [
-    20211229,
-    1121
-   ],
-   "deps": [
-    "s"
+    20220408,
+    1321
    ],
-   "commit": "b3aa4c53fc9e98648b25ad036e657632ae2fe192",
-   "sha256": "14n1xpj5waflhc1zj8mfnm4xavy560n1hamqk6a0dvsahpixjx6g"
+   "commit": "454a4ac3efaec2109178c3b0ca7392ce2818ec26",
+   "sha256": "1zdah0d52806bkbm24lz0hl9z97224w1k6r8c0fbyyi16265ghc3"
   },
   "stable": {
    "version": [
@@ -41341,8 +41530,8 @@
    "deps": [
     "cl-lib"
    ],
-   "commit": "cd194eebbf3bfc8ab795b41f99613faae342df34",
-   "sha256": "1qj9wvggyakp0v1yyr2fkj13ddgjj67g0fad2yk1xma44d454xfm"
+   "commit": "60005b6cfda0ae7d5c21e5a59f6edc90bd9707cc",
+   "sha256": "1h3sn8g5vb2gr4czrfdsm30c2cv7jm0455zj8ca9z9kapa43fmdi"
   },
   "stable": {
    "version": [
@@ -41495,14 +41684,14 @@
   "repo": "diku-dk/futhark-mode",
   "unstable": {
    "version": [
-    20220211,
-    1009
+    20220331,
+    1711
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "03c6ab09c8a580aaaab89709edcd999e66fca0e7",
-   "sha256": "12rf82ijlisvksq6jvkzgd73y3vgiwmprxfjssjzz8p5myp0m42i"
+   "commit": "f5daf5c340ed1242756e0d72f70ff6f9af6358e3",
+   "sha256": "1fyqrzrwpgv4cizqznaad98xpdk8mxd635kqxsl54n9f96ra2hd2"
   }
  },
  {
@@ -41540,8 +41729,8 @@
     20211231,
     1837
    ],
-   "commit": "9c500225fc1e084935f4865e2117acef8e30c5f5",
-   "sha256": "1y7439ipgpj57asmxhdgnkjyakh7ijj2242al5ljpswqmb5404kk"
+   "commit": "63993780a628dc2cf357ce44789017b44d7f7b06",
+   "sha256": "1zbijvavwa2niqwqajs1b7fgrmkq1lvz3j6kbaqmv2649krpnshq"
   },
   "stable": {
    "version": [
@@ -41608,11 +41797,11 @@
   "repo": "tarsius/fwb-cmds",
   "unstable": {
    "version": [
-    20220101,
-    1035
+    20220402,
+    1732
    ],
-   "commit": "1143188080e33afd3330f540c7e7df48898a4777",
-   "sha256": "032ykl67f5x1f98gm8s9jiynlvip16r4lkl64a7xn36g32a4g4x9"
+   "commit": "254dfda0a9f0e03b8b865089343845d3da2c8743",
+   "sha256": "1x50s5mvxlbcaqrx3bf3kjvb5xgc2rsk3i0ify9l8y2rpc8lbh92"
   },
   "stable": {
    "version": [
@@ -41941,15 +42130,15 @@
   "repo": "emacs-geiser/geiser",
   "unstable": {
    "version": [
-    20220324,
-    51
+    20220410,
+    306
    ],
    "deps": [
     "project",
     "transient"
    ],
-   "commit": "cbfab92584072ba0e1c4119612a8438db61ecbf6",
-   "sha256": "1gxa5ba5n7k169klg3zyrl8ywyljmcp006x2fql3s7awz0c98rw0"
+   "commit": "1300dd1a410a172588c529734a4fb1c8b58eaef1",
+   "sha256": "0ssw15rmn06nhk9zdpgkqclc603phx5jh3r5zjvf2pm0gdacwy2y"
   },
   "stable": {
    "version": [
@@ -42436,16 +42625,16 @@
   "repo": "thisch/gerrit.el",
   "unstable": {
    "version": [
-    20220323,
-    1105
+    20220413,
+    1219
    ],
    "deps": [
     "dash",
     "magit",
     "s"
    ],
-   "commit": "b7603d14f3869e1fba6265bd8255469a47be7357",
-   "sha256": "1hshq5bv3cmd04mkq8lckk9cnmjlhb4l34wapgpqrsyhfnz18zxw"
+   "commit": "1f2be2a157555b9f328cc3f8bc07c5898038b331",
+   "sha256": "1qjnwz8f678nf0zd2qy7jazqw9r9ccxpmsb84mlc7l6xg64kdgzw"
   }
  },
  {
@@ -42736,15 +42925,15 @@
   "repo": "magit/ghub",
   "unstable": {
    "version": [
-    20220325,
-    1028
+    20220403,
+    1248
    ],
    "deps": [
     "let-alist",
     "treepy"
    ],
-   "commit": "fdf2e5bb9ba34216d6a76444c1889863db447b29",
-   "sha256": "03c1934gck19gmhmy1cv3m2fma7f9pxi9l7p1pcz7iy1x6cyi6bm"
+   "commit": "8c4d0baa37230ef47f4950e7b101304851dd5c95",
+   "sha256": "13rkw6ydpfp7v92py4yxfyd0ifm4pxnr6069vpvblmg4y8z4zh30"
   },
   "stable": {
    "version": [
@@ -43035,15 +43224,15 @@
   "repo": "walseb/git-backup-ivy",
   "unstable": {
    "version": [
-    20200709,
-    818
+    20220412,
+    1914
    ],
    "deps": [
     "git-backup",
     "ivy"
    ],
-   "commit": "0a5c52e64d0062f77ffefc9213e75690c6d7b111",
-   "sha256": "060x20c4q7cr5zrfsa28z2zgr6isfb2y2ys450h46a9yi3w9h60f"
+   "commit": "c53e1bc800963c0d826226c37c22e36f2353c70d",
+   "sha256": "02ilrrgb2vijhd7sylj8dxdbpxh83zxhkkb8m9kqn8mqxpj0ii1g"
   }
  },
  {
@@ -43102,15 +43291,15 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20220222,
-    1036
+    20220331,
+    2308
    ],
    "deps": [
     "transient",
     "with-editor"
    ],
-   "commit": "b1702991eec2c068d282fc2f1bd665726a14e10d",
-   "sha256": "0gyvbhwm5x7wgm4cdp3v0h8vv5vkw066fmwsvlvgyqqppkq5pqz3"
+   "commit": "3cfc8458e14c705afdfbeb7dcd3d3f43d7479344",
+   "sha256": "1v21p89srk09ahszwm257j950f8j939y3yx8qzmrvmwya4isi9n7"
   },
   "stable": {
    "version": [
@@ -43207,8 +43396,8 @@
     20211222,
     913
    ],
-   "commit": "abe65ed3937fe038123549b948f37a3bbf1c4029",
-   "sha256": "1jkhvxlk4lkfjgd5vlfjy8z7w6n7j91rxqr48ricyzzl62p4v2wr"
+   "commit": "46a20d2db8a0b330f5ac838bad67c9795d95e7fe",
+   "sha256": "1qlpdpdxc6xhaiv5s6f8k2y35dn1wvbn17vxzy0d31nqhbqgbwhx"
   },
   "stable": {
    "version": [
@@ -43321,30 +43510,30 @@
   "repo": "akirak/git-identity.el",
   "unstable": {
    "version": [
-    20210905,
-    1208
+    20220402,
+    708
    ],
    "deps": [
     "dash",
     "f",
     "hydra"
    ],
-   "commit": "e2620767694d8cd2860b632c47fbe92e20a9ef14",
-   "sha256": "1wyfszd9jzg6c7lbl2rw7xpbr6fr4rj70h0jyqnwz081j9w92bb1"
+   "commit": "e7da2b3e3a5a790311431e3263b00df41d335136",
+   "sha256": "0mm5fbp9x1far97bk7n2y5hmcjbmd3iss9wx7iqh1852b4k4087x"
   },
   "stable": {
    "version": [
     0,
     2,
-    0
+    1
    ],
    "deps": [
     "dash",
     "f",
     "hydra"
    ],
-   "commit": "e2620767694d8cd2860b632c47fbe92e20a9ef14",
-   "sha256": "1wyfszd9jzg6c7lbl2rw7xpbr6fr4rj70h0jyqnwz081j9w92bb1"
+   "commit": "e7da2b3e3a5a790311431e3263b00df41d335136",
+   "sha256": "0mm5fbp9x1far97bk7n2y5hmcjbmd3iss9wx7iqh1852b4k4087x"
   }
  },
  {
@@ -43394,11 +43583,11 @@
   "repo": "sshaw/git-link",
   "unstable": {
    "version": [
-    20220217,
-    2315
+    20220406,
+    2328
    ],
-   "commit": "f5691f8c66eb0f6050d9ab3834ab32661244b378",
-   "sha256": "1ifq9z4p0rbz2bpm6qz89xg5ycn5fflsyradzzxzsgyys0zc6szx"
+   "commit": "0197c9812417e18df2c7b5cd5c0084271c2f3286",
+   "sha256": "0vsgb6jridasscp45prqlwf8lh9x7br3cfqby2lwzgzr8kqphivv"
   },
   "stable": {
    "version": [
@@ -43450,8 +43639,8 @@
     20211020,
     2306
    ],
-   "commit": "62fbf2e5b84ca789e7bc2f87939386023b5ba3df",
-   "sha256": "0aqz65pcqc35h5z4s606f48iqn87h5v9nj3cp6n9yjxa2v7w5hfk"
+   "commit": "bb71cb2226a1cf105c329f3186bfcb5bb37e2f2d",
+   "sha256": "1k3wncwsywdxyfimaz2lg14528zcs3kr8dd4x4yv1v04b5r6myz5"
   },
   "stable": {
    "version": [
@@ -43707,8 +43896,8 @@
     20220313,
     2033
    ],
-   "commit": "2123bcd08fe42094b07180632be2cd2af606ee21",
-   "sha256": "1n41px99cs6q53lfs2dn9h7ml6hc4yz7mbjlg30hp4l8a3j74lz3"
+   "commit": "785d2192d7cd30fb7d9c6cd660133a4002f598cc",
+   "sha256": "0pm91mmpfflm5ids34nflhda7pxhq67qj187wkmpy9lr3wgz695l"
   },
   "stable": {
    "version": [
@@ -44549,11 +44738,26 @@
   "repo": "lokedhs/gnu-apl-mode",
   "unstable": {
    "version": [
-    20211012,
-    1139
+    20220404,
+    341
+   ],
+   "commit": "c8695b0d55b5167263a843252ffd21a589018427",
+   "sha256": "03hwnzzxn5d1wdw93dgznflsx9m9hb133gv54pbrij2454pkvm4g"
+  }
+ },
+ {
+  "ename": "gnu-indent",
+  "commit": "51c6eeb58d893e129177d5de77b3d53fb8139441",
+  "sha256": "17jrj1v0kvpqm1aa75zzn58yqariql5pj9ywf9iv1s9670ydhql9",
+  "fetcher": "git",
+  "url": "https://codeberg.org/akib/emacs-gnu-indent.git",
+  "unstable": {
+   "version": [
+    20220330,
+    422
    ],
-   "commit": "5d998206a963f2205dc6c4eddb41fb34187cb527",
-   "sha256": "1yzyq8k770j78f2gkkr1n1d5jpdfmj9l3w40pjd7fmn94xg3qw9a"
+   "commit": "cd5dc79ac65c24e9e775bd2582ad620e316f2182",
+   "sha256": "07ccrjlh5ph8sdsrd7k5ihrjl4qgsjf9qr54y90fq5b9hzy9ksgp"
   }
  },
  {
@@ -45075,8 +45279,8 @@
     "cl-lib",
     "go-mode"
    ],
-   "commit": "3273fcece5d9ab7edd4f15b2d6bce61f4e5a0666",
-   "sha256": "00qzn136d8cl3szbi44xf3iiv75r6n1m7wwgldmzn4i5mpz8dbq7"
+   "commit": "fa2693278637f56759480d2bf203bb8aad107230",
+   "sha256": "1dy96rgss19pwj3pp39wrm5kk933xbqmk79y6a599mnkiixdyaaz"
   },
   "stable": {
    "version": [
@@ -45171,8 +45375,8 @@
     20220114,
     2239
    ],
-   "commit": "3273fcece5d9ab7edd4f15b2d6bce61f4e5a0666",
-   "sha256": "00qzn136d8cl3szbi44xf3iiv75r6n1m7wwgldmzn4i5mpz8dbq7"
+   "commit": "fa2693278637f56759480d2bf203bb8aad107230",
+   "sha256": "1dy96rgss19pwj3pp39wrm5kk933xbqmk79y6a599mnkiixdyaaz"
   },
   "stable": {
    "version": [
@@ -45292,8 +45496,8 @@
    "deps": [
     "go-mode"
    ],
-   "commit": "3273fcece5d9ab7edd4f15b2d6bce61f4e5a0666",
-   "sha256": "00qzn136d8cl3szbi44xf3iiv75r6n1m7wwgldmzn4i5mpz8dbq7"
+   "commit": "fa2693278637f56759480d2bf203bb8aad107230",
+   "sha256": "1dy96rgss19pwj3pp39wrm5kk933xbqmk79y6a599mnkiixdyaaz"
   },
   "stable": {
    "version": [
@@ -45409,11 +45613,11 @@
   "repo": "lorniu/go-translate",
   "unstable": {
    "version": [
-    20220321,
-    210
+    20220404,
+    1240
    ],
-   "commit": "2616a4c2e26827ecba0f2576d26b01a63546b452",
-   "sha256": "00bs8alcd2hj4c2yz1m6h1h0zddy9vicmhvipz5q1lsmnbaamwmr"
+   "commit": "b3b3e0acfe5ebeba556f3b98bcff089b889c82c4",
+   "sha256": "00d1z91zq2sixl80g4ax7n7hc1wh4dmzg5c1p66i9lsmybg2aaxh"
   },
   "stable": {
    "version": [
@@ -45495,11 +45699,11 @@
   "repo": "minad/goggles",
   "unstable": {
    "version": [
-    20220222,
-    1514
+    20220403,
+    1812
    ],
-   "commit": "5d10b00b5f4ee686683c48804235f62d644ae2ef",
-   "sha256": "0q7vnvqr9283wg0gj7cwn8b540syhzyibjkhv3h81qi3cwk5a5fy"
+   "commit": "6941fd5bc19c0a2789dda38334d2be582ed34e5a",
+   "sha256": "16vc4j1hbs25vy414wjid8i821cx1pcld3ilnrlapix3hlsnnjbc"
   },
   "stable": {
    "version": [
@@ -45682,8 +45886,8 @@
     20220210,
     1659
    ],
-   "commit": "af78b49ac4fef8083094d5105f72528ee7d09073",
-   "sha256": "00vryh0h5sc72f49172nxnxwkphw811k58ivkmal97zd2v3m6w7g"
+   "commit": "629edc1ca95113f882e0c136d155a0f2e2e952bb",
+   "sha256": "15yiv4lx77aan23mjzrzd5da6lcr0brs7agimxm05ya2lhs4n0jq"
   }
  },
  {
@@ -45907,8 +46111,8 @@
     20210323,
     332
    ],
-   "commit": "573a53f070c71e02d89866f4cdc2ba5ccdc9cecb",
-   "sha256": "1am0l056dyi71wwzv7viigia9qybdh9b19w4ql1fkrr80zr5m0v3"
+   "commit": "75597233576dd60e43f535f20d11650404f9207d",
+   "sha256": "06nv842ycvksvbqacsydbq4pwj8hr304llifrpyalk9wdv15jldi"
   },
   "stable": {
    "version": [
@@ -45994,8 +46198,8 @@
     20210323,
     422
    ],
-   "commit": "27fcc9e7062c9d672a513ba306fd32f7736dab78",
-   "sha256": "1zmpmv7121cv2v5sm3pg5jz7rfhikj8351isx2qa2z165b3ixssz"
+   "commit": "6355c1bab7a1c543b517c9cb1236071576a82c59",
+   "sha256": "01650x7vnjrcf5v8d2a2zx1xscbw6hrcxyfjj4d43l9hzsp4kx9m"
   },
   "stable": {
    "version": [
@@ -46024,8 +46228,8 @@
     "magit-popup",
     "s"
    ],
-   "commit": "fcb4f7ccee1a01bd759c3d4e7331d40c61a1feca",
-   "sha256": "1qdlmj8gpsc5365kplm0wif93y8bwfnya47y013nqjk748ins8vv"
+   "commit": "b76ddb07718332bbd6cb59bda77c62dad7dcfcb9",
+   "sha256": "1zhskkvdczk8f0bz7zxp4f0b7maz4zmzy6agh2a4jxsvnig6sj4q"
   },
   "stable": {
    "version": [
@@ -46172,20 +46376,20 @@
   "repo": "lifeisfoo/emacs-grails",
   "unstable": {
    "version": [
-    20200519,
-    1909
+    20220407,
+    1847
    ],
-   "commit": "d47273a619d6731683afe60636259b02e2c78a2e",
-   "sha256": "1j2sd51bnn6ngz5sd01akmrnh9938g7v1fh6mxq4lbzjwgnzbvgy"
+   "commit": "350869ecc4f429fc4e26f826d6050d068e724c5d",
+   "sha256": "1zw8hh97jlxjdgi5spsfd40qgahwbcca2cg2wbqyn1pgq4rjdx0i"
   },
   "stable": {
    "version": [
     0,
-    4,
-    2
+    5,
+    0
    ],
-   "commit": "d47273a619d6731683afe60636259b02e2c78a2e",
-   "sha256": "1j2sd51bnn6ngz5sd01akmrnh9938g7v1fh6mxq4lbzjwgnzbvgy"
+   "commit": "350869ecc4f429fc4e26f826d6050d068e724c5d",
+   "sha256": "1zw8hh97jlxjdgi5spsfd40qgahwbcca2cg2wbqyn1pgq4rjdx0i"
   }
  },
  {
@@ -46196,11 +46400,11 @@
   "repo": "Groovy-Emacs-Modes/groovy-emacs-modes",
   "unstable": {
    "version": [
-    20160504,
-    911
+    20220407,
+    1954
    ],
-   "commit": "bf732d367b16887f81d404481c11ed1a58671d4e",
-   "sha256": "1w7ly961mqb1396653ali52h0311f0dz3pbmlaxml67dshidjjci"
+   "commit": "29210e5a969c02169b68e04f2e28e3bf2fc13363",
+   "sha256": "1m1j5c7pjs4iv39m8axxp5cq648misvhh7fyyfs22lv3yf805q1l"
   },
   "stable": {
    "version": [
@@ -46259,8 +46463,8 @@
     "s",
     "websocket"
    ],
-   "commit": "067c58d79a90071a0d70012fa1722c5c79abdc01",
-   "sha256": "1w3mj1izjs0y7xpbpy7vrkj7ljpbiz7ivkv4h17847q6w79y92wa"
+   "commit": "9cde43ad6c5dc1a120e731c36bc8e708a4c9a5b5",
+   "sha256": "060kfibdn0vz2wqi5036ghm4fhrngqm943d7hvpw056hz2iywkqc"
   },
   "stable": {
    "version": [
@@ -46672,8 +46876,8 @@
     20220323,
     1519
    ],
-   "commit": "3b06e0f594efc5d835eb30a4b89ad951e7b4d7a1",
-   "sha256": "026r6wh0plpwb6ag05ysfhcsw7l4001xwb7wqw1xchxh7jhvpmdy"
+   "commit": "6b427143a8f61bb0b5dd070d554e5058130d15ff",
+   "sha256": "07nxnyqli58kydpx7b8y4qv134d8n4pb0458max74w7ivgz3jrh2"
   },
   "stable": {
    "version": [
@@ -46759,8 +46963,8 @@
     "dash",
     "s"
    ],
-   "commit": "bf732d367b16887f81d404481c11ed1a58671d4e",
-   "sha256": "1w7ly961mqb1396653ali52h0311f0dz3pbmlaxml67dshidjjci"
+   "commit": "29210e5a969c02169b68e04f2e28e3bf2fc13363",
+   "sha256": "1m1j5c7pjs4iv39m8axxp5cq648misvhh7fyyfs22lv3yf805q1l"
   },
   "stable": {
    "version": [
@@ -46809,8 +47013,8 @@
     20211119,
     815
    ],
-   "commit": "1b3b807e84cb250f0cc70876a438fed3b27eb756",
-   "sha256": "1p99lrq6p6xyn9lc2zmf68ns70kayhri1xls0h1h6ibxsqzvxyac"
+   "commit": "ac92a8d54efe000557564a9b01a426f34cc01dfa",
+   "sha256": "0i46i060ndls8pvczmgr7myfbj2cljg4q178n4a6dfa9sr5z6ja2"
   },
   "stable": {
    "version": [
@@ -47036,14 +47240,14 @@
   "repo": "tmalsburg/guess-language.el",
   "unstable": {
    "version": [
-    20210623,
-    1505
+    20220408,
+    1545
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "e6b78ed2a36bf5debd3d07ffd99a5a8ca60609d6",
-   "sha256": "0g0vdz42s6hns249lfxcha7l7ihqpyay3n5iijziwrbrrhqi6rx6"
+   "commit": "b1fc363ca2c30b8a8ddaf2e366bca7770c8cfbec",
+   "sha256": "1sgzvi6ax05rfnjdlmhkd52sr26b6w3q1lfcrrv6rdzsifarh2iv"
   }
  },
  {
@@ -47640,15 +47844,16 @@
   "repo": "otavioschwanck/harpoon.el",
   "unstable": {
    "version": [
-    20220301,
-    607
+    20220402,
+    446
    ],
    "deps": [
     "f",
-    "hydra"
+    "hydra",
+    "project"
    ],
-   "commit": "331eea2ed64e34cdbea024fa0fd6ba930b60d95f",
-   "sha256": "0clfdvsw08hb68iq9rhhlfb8rzp1dd81yx5k0d7zs0nqbldr71av"
+   "commit": "a23571eaab94fb2da0569ed5ab3c1b469f123b97",
+   "sha256": "0xl7lfj9cc9qp72ibjyilrdxrknvfd07fk206c8933yngrkqf376"
   }
  },
  {
@@ -47777,11 +47982,11 @@
   "repo": "haskell/haskell-mode",
   "unstable": {
    "version": [
-    20220324,
-    1803
+    20220331,
+    1645
    ],
-   "commit": "b1505b727b1fb8ae352e59dc90ec6dd05369ce32",
-   "sha256": "1a2znlg42jg5v2ml1n6a5chrh4365kppfrrd2y6f8rk4x6jwr6mx"
+   "commit": "4ec2aa32b1772e629a6a2b47b84048e1990d6728",
+   "sha256": "0m0irwlwz17dmx4k1x82slmbxaxkmhxdjm9ha1490jf4wbbh93q4"
   },
   "stable": {
    "version": [
@@ -47877,26 +48082,26 @@
   "repo": "purplg/hass",
   "unstable": {
    "version": [
-    20211222,
-    2321
+    20220402,
+    1326
    ],
    "deps": [
     "request"
    ],
-   "commit": "6b025d526dbb9f701a318f4163b4bab0d3b47e59",
-   "sha256": "1zrkfdf1dmjbfblswl3bhsa3dbwdcbxzmjkqlx06ayjbq48q990f"
+   "commit": "c6bded14ae4b68194bd9e35428e9973ca144569b",
+   "sha256": "1qklrp1gskcr93j8gzi1nsp6kzjq7pra1rnyls67l4nchff2knl3"
   },
   "stable": {
    "version": [
     2,
-    0,
-    0
+    1,
+    2
    ],
    "deps": [
     "request"
    ],
-   "commit": "3deecf853a1089186973dddf3a1a2a78d874feac",
-   "sha256": "14aiybj07w65a1hd8izc6awlqffz02gl670szwrk4lj9abxrs0gj"
+   "commit": "22873f7df205cc1144ebff7aa2dc9bb85031c8a3",
+   "sha256": "1qklrp1gskcr93j8gzi1nsp6kzjq7pra1rnyls67l4nchff2knl3"
   }
  },
  {
@@ -47947,8 +48152,8 @@
     20210108,
     1835
    ],
-   "commit": "b6daf4c8bfd7fa6ba7b4bdbfe03c0be7704add04",
-   "sha256": "0g4xp5z6wqhfivyls6asjnqdxmafbyl24fvcqk2s5zd9j94x6649"
+   "commit": "2390e7899eec7497202c3b58de435060ca2ceaa0",
+   "sha256": "0sxq05cbz1h2f1h860dzx0k7lxbxpli0smdh3pq03fa926jp8iry"
   },
   "stable": {
    "version": [
@@ -48087,15 +48292,15 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20220319,
-    1850
+    20220413,
+    708
    ],
    "deps": [
     "helm-core",
     "popup"
    ],
-   "commit": "5e035c9193bf1e1d4bb709794a154957544dcfc7",
-   "sha256": "1my6c87ia7h99dbbbw1yxcmgacwss1j36rf3swn3k2ab6k34hsf4"
+   "commit": "5546efa7d177068c4f28fe41a02927cf19a7b018",
+   "sha256": "1p0blx8k6vvmi8y5v0wkz9n1bvljin4gn5apk0k26cv6npllrycz"
   },
   "stable": {
    "version": [
@@ -48194,8 +48399,8 @@
    "deps": [
     "helm"
    ],
-   "commit": "9109208978bc739fb8fdae760abcea4225048dd1",
-   "sha256": "0cm1r1qmmmvdmr0sshsndvi9s99n52y4nkirq7cs8alg86iyiyrk"
+   "commit": "1b464c0d2b9e50a0cef2310dbf8babb1a9933834",
+   "sha256": "1v7v96h1kls7znxf9ph34j8h1y7jnfad91dbiq6j0pff885s9190"
   },
   "stable": {
    "version": [
@@ -48387,8 +48592,8 @@
     "cl-lib",
     "helm"
    ],
-   "commit": "db73156576ee3e4ea9d7fb06a20e3cc2c8225eaf",
-   "sha256": "086skvifcm6jnzbmhx9xlcjx303a9w6v00q557pc1qja0hanxic9"
+   "commit": "c089a1cc87d91611366b9430c2890c628b3342c4",
+   "sha256": "1vlpq96w4bvbjz4pa3f2l8vs0jp7gb7k7jlhqjbdpm5qv09q513k"
   },
   "stable": {
    "version": [
@@ -48993,14 +49198,14 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20220319,
-    1850
+    20220409,
+    756
    ],
    "deps": [
     "async"
    ],
-   "commit": "5e035c9193bf1e1d4bb709794a154957544dcfc7",
-   "sha256": "1my6c87ia7h99dbbbw1yxcmgacwss1j36rf3swn3k2ab6k34hsf4"
+   "commit": "5546efa7d177068c4f28fe41a02927cf19a7b018",
+   "sha256": "1p0blx8k6vvmi8y5v0wkz9n1bvljin4gn5apk0k26cv6npllrycz"
   },
   "stable": {
    "version": [
@@ -49557,8 +49762,8 @@
    "deps": [
     "helm"
    ],
-   "commit": "6a1d1fefad4b7f3723220da2edaef0b7d6f09a0e",
-   "sha256": "0wzq9pj1gbyv7cyar0r4hgmskwmksq7xfpjldibw30vzrpiqapas"
+   "commit": "0feb38491cd000d7d6fd3595cc3bf572bf3b60f9",
+   "sha256": "0i2c9ig4z9c0dvs5a5nym6rh6sg4vji3llrjdgn58w3zsx6784nv"
   },
   "stable": {
    "version": [
@@ -49662,15 +49867,15 @@
   "repo": "PythonNut/helm-flx",
   "unstable": {
    "version": [
-    20180103,
-    516
+    20220402,
+    21
    ],
    "deps": [
     "flx",
     "helm"
    ],
-   "commit": "6640fac5cb16bee73c95b8ed1248a4e5e113690e",
-   "sha256": "1fh1dy6xpc476hs87mn9fwxhxi97h7clfnnm7dxb7hg43xmgsjjs"
+   "commit": "27dd9e3ce385a3ca15092150e65781de14b5b00b",
+   "sha256": "1ipg6sfwnv9ilhy3qy84ml3awf74gm18vjmkw42adcsvyg54w843"
   }
  },
  {
@@ -49822,8 +50027,8 @@
     "flx",
     "helm"
    ],
-   "commit": "e0cf739c0765c3f0186b9d5f691c2c7750a484c2",
-   "sha256": "1kkcnczk295aib8r37qfl0bcvrvki12wi0r5aqjc1g8vklaf9vbp"
+   "commit": "5ea8a2db5fec36ae3604c94c5f8fff1ed459feff",
+   "sha256": "19yxfrvybfpannnrracw9dkflafj98f5pmf2vkh7k2sxkswbmll0"
   },
   "stable": {
    "version": [
@@ -50169,8 +50374,8 @@
    "deps": [
     "helm"
    ],
-   "commit": "06255ec6347efb8f1884b4a844f40f94239137bb",
-   "sha256": "1yp1l6na6mf91wym28pnmc06zwbhg2i3p9i1z7kx9wf3mc3982gn"
+   "commit": "85a3af1a45221ec326df2e5638c28996348fe09a",
+   "sha256": "0k701c3dzdw051bv1s17bc82qd62v2zglrgsrk27d8aa5cix40xq"
   },
   "stable": {
    "version": [
@@ -51995,8 +52200,8 @@
     "s",
     "searcher"
    ],
-   "commit": "fedb0c735270764a0fd38cebcd2b3c32612fd455",
-   "sha256": "0jv8qbffr5wckblkdy2ka0rryczr72m8kgmg5y2is1jajnxsfwam"
+   "commit": "5d43df9ceedaa5a712d2ceef2aa2317ed4b7cc1d",
+   "sha256": "0s08q1ssgbp69q4vj6ysz424mrn79wk3dqpfbwp0v5kgq0882x9l"
   },
   "stable": {
    "version": [
@@ -52476,8 +52681,8 @@
    "deps": [
     "helm-core"
    ],
-   "commit": "c1d5f9a2ccdb133aaf6122632166ba4b6fbc188b",
-   "sha256": "05vd7gxa21lg49hhs0pg0skpidav9qmhcijkjakzi4v8p29qjg72"
+   "commit": "c9f5a998e8b69f0bcf0c0bb25931155a436c36cb",
+   "sha256": "1ma941sqvnzrb2dr3qvzfsxiy57v6iwji5a0la86s2mgv06zhp3c"
   },
   "stable": {
    "version": [
@@ -52529,15 +52734,15 @@
   "repo": "Giedriusj1/helm-tree-sitter",
   "unstable": {
    "version": [
-    20220124,
-    2246
+    20220328,
+    1345
    ],
    "deps": [
     "helm",
     "tree-sitter"
    ],
-   "commit": "1cace1f9a8c5c519b985f7ee542ba3375eabd0e1",
-   "sha256": "1ka0xq5ghhn4r82k1aq5v4scariwvpwbr7c179j36axxlyvr6zkn"
+   "commit": "ef5209bd1deb56d6cab7a26e6d55615161f2115a",
+   "sha256": "1cmjz8dl8r218r1bx85slzb91xwlrhxq9w73p5ql967wd9dzi60g"
   }
  },
  {
@@ -52859,8 +53064,8 @@
   "repo": "Wilfred/helpful",
   "unstable": {
    "version": [
-    20220220,
-    2308
+    20220412,
+    421
    ],
    "deps": [
     "dash",
@@ -52868,8 +53073,8 @@
     "f",
     "s"
    ],
-   "commit": "67cdd1030b3022d3dc4da2297f55349da57cde01",
-   "sha256": "064rnxcf1w7zrjr39a72hngyndj24wkmmyqrgr1bpgsl87zgvbrg"
+   "commit": "c2729a236a84a1fbd3d184c163fbd10e0fd62077",
+   "sha256": "0q5a1s4wkxjp56gy95qzkxzz8w46djacgh9fhwm509rkkdxpp30c"
   },
   "stable": {
    "version": [
@@ -53427,20 +53632,20 @@
   "url": "https://git.sr.ht/~tsdh/highlight-parentheses.el",
   "unstable": {
    "version": [
-    20210821,
-    1957
+    20220408,
+    845
    ],
-   "commit": "98178e79a92515fcacd278fb486702dedde0bed3",
-   "sha256": "02psp4sfirvab6bv9nylfqqfrmmz87wv8x1sf8bmrrqqk0rwn37p"
+   "commit": "438a1cb2563e2a2496be4678cc0df8d5b22caf5d",
+   "sha256": "0ixjai9w9x4sm1lx9yljl58r7ydbbjlkb0a2pbv316l8qph8w44r"
   },
   "stable": {
    "version": [
     2,
-    0,
-    4
+    1,
+    1
    ],
-   "commit": "8d43acc799328023ea1ca687122bbf8f068b4989",
-   "sha256": "0i3fcrkkwalgcb9whw6gjcl5f4yr7vd4vp450i8lj9nab22p7mqc"
+   "commit": "438a1cb2563e2a2496be4678cc0df8d5b22caf5d",
+   "sha256": "0ixjai9w9x4sm1lx9yljl58r7ydbbjlkb0a2pbv316l8qph8w44r"
   }
  },
  {
@@ -53878,20 +54083,20 @@
   "repo": "tarsius/hl-todo",
   "unstable": {
    "version": [
-    20220323,
-    1714
+    20220402,
+    1112
    ],
-   "commit": "c0f0555a6b9f3818f29e6394db0b45d6d5675edf",
-   "sha256": "15sndz0dd8aasg23yp298rlrw17pn73irzn048fmvri8wl8951hv"
+   "commit": "7772ce536e5146f44efc3cc0ce2d9326f115683d",
+   "sha256": "03gb1vp44bf6a0h6r298bw1zsfd7rxxpph2ll2prspx7kzi2f5ph"
   },
   "stable": {
    "version": [
     3,
     4,
-    1
+    2
    ],
-   "commit": "c0f0555a6b9f3818f29e6394db0b45d6d5675edf",
-   "sha256": "15sndz0dd8aasg23yp298rlrw17pn73irzn048fmvri8wl8951hv"
+   "commit": "e52285965b5ee89c18080661d4f80270143ae8dc",
+   "sha256": "03i3dvg7scvbxx6z07916zqc7p8w5s9nxv4v2phr68046zjz05dw"
   }
  },
  {
@@ -54192,8 +54397,8 @@
     20210924,
     936
    ],
-   "commit": "e963cef1bf24b2da491c1aafd4260ee6ae3a766c",
-   "sha256": "1w51drd0zchgl5yxyg1a3rd0xkxf6cybfalzdz7cjprd8kmipmj5"
+   "commit": "95a1be449624aa2b25128b900b6211034d0e17bb",
+   "sha256": "1lfwa6r3z79kvahgily4drmpf2y4sfwkv5gqbpn57fjxh2sq4rwp"
   }
  },
  {
@@ -54483,8 +54688,8 @@
     20200929,
     559
    ],
-   "commit": "a221c1af3d0a2bdc849adabd4044bb3f63895b54",
-   "sha256": "1warqfy5gq56mxypkpzd29k280yka2zzi131rrm1j2rr49ipj6dq"
+   "commit": "88beaf52358a5b59c598e1f6c9fc16dd6bd5a850",
+   "sha256": "1ldf07gaynb463giwlplb332fc1k2xabrrzpw64f0n2rnmjhafll"
   },
   "stable": {
    "version": [
@@ -56048,11 +56253,11 @@
   "repo": "tarsius/imake",
   "unstable": {
    "version": [
-    20210918,
-    2046
+    20220401,
+    1051
    ],
-   "commit": "e69a09e7962afe81474aa6c88974a1e6add15624",
-   "sha256": "0953irnlzx0nl4iirpgf7llyld2n8yl1w9yjkh0lvlz1l9gcpvqy"
+   "commit": "2541fb021dec9eaa3083aca4c8ce30b67a50d6b9",
+   "sha256": "0k89lbq9dfi3vx7kmf8z3an0x278806skr5s86y54c2l0190giz3"
   },
   "stable": {
    "version": [
@@ -56339,8 +56544,8 @@
    "deps": [
     "impatient-mode"
    ],
-   "commit": "8376bcfc2bbb3762e26dfc1bb8866c452f7935fe",
-   "sha256": "01g5r3sh1qma3vpyzzhixpw62y0kvphznpnfd80w4a5a3gbwp5m2"
+   "commit": "e5513ae24dfdb58b7c2c2bba544124af4619b241",
+   "sha256": "1m841f9d9iqmmlycaa703d43svpizix3vbyhqbzrp9idn2l68xb2"
   },
   "stable": {
    "version": [
@@ -56480,8 +56685,8 @@
     20220227,
     653
    ],
-   "commit": "c6373bdfaf43255141983aea245571364f04d3cb",
-   "sha256": "0iphkl27ihnv2dmjaj1b3292xsx8g8m11r7hjikh421n9f1p5xy0"
+   "commit": "604027eda4ee8a44b085ffebbee944ad0d57fa20",
+   "sha256": "01s4l66afvzs6fb8mv3r8zs514ak6j13p1jhjrsw16s4dnmgc1nj"
   },
   "stable": {
    "version": [
@@ -57005,8 +57210,8 @@
     20210204,
     354
    ],
-   "commit": "7e4c8b0d0a43b6f1c6c4d6dbd2f3bf5ce7f20067",
-   "sha256": "1qc54wx5f1yvap9hxi1k5qqsascxxs9lq317qpzipmbazw7qk7ch"
+   "commit": "c2c879acf89682559b157fb069e1da008f4912ea",
+   "sha256": "1j7vrrdwxr1m78i08aciws4bacb30fxfrix7ciscx0ii7ifx3hc4"
   },
   "stable": {
    "version": [
@@ -57137,11 +57342,11 @@
   "repo": "ideasman42/emacs-inkpot-theme",
   "unstable": {
    "version": [
-    20220326,
-    733
+    20220412,
+    538
    ],
-   "commit": "a8d0d2ecd4855ba91e21d0481b02dff3755f8afd",
-   "sha256": "0qz91mzfp8ywk9ngaw60q0nczxykanl5sbgf42v9xfgm6fys8yal"
+   "commit": "8e5c3ce6269debfe7879dfa33a82a4f63c881720",
+   "sha256": "1q3j1vfyh0a5fmqayz6q6znwszmkpbyv717lzqpjlll4yj8bzw37"
   }
  },
  {
@@ -57716,8 +57921,8 @@
    "deps": [
     "f"
    ],
-   "commit": "1ccf7219c2f78485aa23174e46aa8cd77a98a6a0",
-   "sha256": "0bws8fiqysqjcyw1y1ng1dic7nv7g1syml9hldb9gf7b0xan35yz"
+   "commit": "3a56ce86e96bd843123f01785d304e022dd020c4",
+   "sha256": "02c9yrjpqa30skimvh1bf45p9zr12n8m53r7992hjpnk8xadyvj9"
   },
   "stable": {
    "version": [
@@ -57949,11 +58154,11 @@
   "repo": "abo-abo/swiper",
   "unstable": {
    "version": [
-    20211231,
-    1730
+    20220406,
+    1052
    ],
-   "commit": "c97ea72285f2428ed61b519269274d27f2b695f9",
-   "sha256": "05ivdsq6l6ixdn5p0rjh7mcgw19fm38m137xb8yi2c9gii6yk6g2"
+   "commit": "7489968257a74f176c0d1de7ec8bd1e2011f0db4",
+   "sha256": "0gmgfv9d5vicd5lqcbzn0i6qfjw42whhww6hdqch2pgkhl4i1ria"
   },
   "stable": {
    "version": [
@@ -57980,8 +58185,8 @@
     "avy",
     "ivy"
    ],
-   "commit": "c97ea72285f2428ed61b519269274d27f2b695f9",
-   "sha256": "05ivdsq6l6ixdn5p0rjh7mcgw19fm38m137xb8yi2c9gii6yk6g2"
+   "commit": "7489968257a74f176c0d1de7ec8bd1e2011f0db4",
+   "sha256": "0gmgfv9d5vicd5lqcbzn0i6qfjw42whhww6hdqch2pgkhl4i1ria"
   },
   "stable": {
    "version": [
@@ -58013,8 +58218,8 @@
     "cl-lib",
     "ivy"
    ],
-   "commit": "db73156576ee3e4ea9d7fb06a20e3cc2c8225eaf",
-   "sha256": "086skvifcm6jnzbmhx9xlcjx303a9w6v00q557pc1qja0hanxic9"
+   "commit": "c089a1cc87d91611366b9430c2890c628b3342c4",
+   "sha256": "1vlpq96w4bvbjz4pa3f2l8vs0jp7gb7k7jlhqjbdpm5qv09q513k"
   },
   "stable": {
    "version": [
@@ -58227,8 +58432,8 @@
     "ivy",
     "s"
    ],
-   "commit": "eb358d8460b944bf764cb6c01f205e6af94c4861",
-   "sha256": "07lazz8ca9sshrgswl47zz8gvc0niwyi397m3x3vrn5738qd0bf9"
+   "commit": "eb004b51b6bf7f41cf084aecc6d31e90a174ffd6",
+   "sha256": "08gbbmv6ksd6lpwc53acjvxb5yni78r4rxfi5bnxvqq2fn1vw1iz"
   },
   "stable": {
    "version": [
@@ -58341,15 +58546,15 @@
   "repo": "abo-abo/swiper",
   "unstable": {
    "version": [
-    20210311,
-    1108
+    20220402,
+    1348
    ],
    "deps": [
     "hydra",
     "ivy"
    ],
-   "commit": "c97ea72285f2428ed61b519269274d27f2b695f9",
-   "sha256": "05ivdsq6l6ixdn5p0rjh7mcgw19fm38m137xb8yi2c9gii6yk6g2"
+   "commit": "7489968257a74f176c0d1de7ec8bd1e2011f0db4",
+   "sha256": "0gmgfv9d5vicd5lqcbzn0i6qfjw42whhww6hdqch2pgkhl4i1ria"
   },
   "stable": {
    "version": [
@@ -58681,8 +58886,8 @@
     "s",
     "searcher"
    ],
-   "commit": "63d55b3c333881d3c9d1e3f1ee50a72e79fd9e0e",
-   "sha256": "1mydy1akn25xb9wy8y08vmk997h2nvqdm48fnxldxbkli2d0zv1j"
+   "commit": "4501687a2cc9d8746a054bbc89691e7e2deff1f3",
+   "sha256": "08nk430yygbc6hqj7s8nn0w62p36hk92a6cfylbbpqgbc5cyrsjj"
   },
   "stable": {
    "version": [
@@ -59288,8 +59493,8 @@
     "auto-complete",
     "jedi-core"
    ],
-   "commit": "e942a0e410cbb2a214c9cb30aaf0e47eb0895b78",
-   "sha256": "1c4nqgg1w2qv0mhpi6hhz3xr5kk4bbxc951fhik6dpi2c2w8p73s"
+   "commit": "81c5a42b83f3a3c9d062b487f48009def11310f8",
+   "sha256": "0pg6yl2bgx6gh74nnvicak12fwsi257fivkvgy4zlikhbi2b17ar"
   },
   "stable": {
    "version": [
@@ -59321,8 +59526,8 @@
     "epc",
     "python-environment"
    ],
-   "commit": "e942a0e410cbb2a214c9cb30aaf0e47eb0895b78",
-   "sha256": "1c4nqgg1w2qv0mhpi6hhz3xr5kk4bbxc951fhik6dpi2c2w8p73s"
+   "commit": "81c5a42b83f3a3c9d062b487f48009def11310f8",
+   "sha256": "0pg6yl2bgx6gh74nnvicak12fwsi257fivkvgy4zlikhbi2b17ar"
   },
   "stable": {
    "version": [
@@ -59867,8 +60072,8 @@
     20180807,
     1352
    ],
-   "commit": "516abed166d687aa8b197973315bd6ea0900fb62",
-   "sha256": "0l0hk6lfn6rvfxjmnkyigc0qqh6k1jbfg4i3g2s2d994hihdynhp"
+   "commit": "b8b4e3e54118b38fd6003cb97e1ff6e456a24f26",
+   "sha256": "18wx2lrww2qa2ig7g2vry14ql767hyy01sf6kb6ml1f1fs0crqn9"
   },
   "stable": {
    "version": [
@@ -60058,14 +60263,14 @@
   "repo": "mooz/js2-mode",
   "unstable": {
    "version": [
-    20220316,
-    1506
+    20220402,
+    2211
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "b9ed9e406d59661bb099cb2307dfbfcc1d47beae",
-   "sha256": "15c5smxfh2dgk6da012fsvjz9c075cxfp2q8fglbalazplzwv4zc"
+   "commit": "fed41615b26404e0bfd7e4f64643981ca798a34b",
+   "sha256": "007b4z3qpdy6apljb48aay9v1pf6pkrq0prhwhdqcqkq9rbghg7m"
   },
   "stable": {
    "version": [
@@ -60554,8 +60759,8 @@
     20211023,
     1434
    ],
-   "commit": "47f43f7d839019cac3ba6559d93b29487ca118cb",
-   "sha256": "0gfm6xnijxxgc1fjqgbsvzf9m68pfcbdhrii6c7a29v5cw6khkaj"
+   "commit": "b1a7119843cb81677d15cba9df64d02b30ea08a8",
+   "sha256": "1n1dzwg0sfsdkcm18iqiqwf6jspmp2vwipiasdja54ns1m98w2cv"
   },
   "stable": {
    "version": [
@@ -60849,20 +61054,20 @@
   "repo": "leon-barrett/just-mode.el",
   "unstable": {
    "version": [
-    20210818,
-    1526
+    20220401,
+    1814
    ],
-   "commit": "8cf9e686c8c7bb725c724b5220a4a3ed17d005d0",
-   "sha256": "0i280w7nv6zdzpwsyc9njlz5n75awqgpmmh3wklzrfh7mh1vzp89"
+   "commit": "35f1bd4748cd3e960e6930b34310e5506212b304",
+   "sha256": "19piyjnkvy8g87s7gyn07wh67kdygxksv3k7xiq49wb3rpqdrr0g"
   },
   "stable": {
    "version": [
     0,
     1,
-    5
+    6
    ],
-   "commit": "8cf9e686c8c7bb725c724b5220a4a3ed17d005d0",
-   "sha256": "0i280w7nv6zdzpwsyc9njlz5n75awqgpmmh3wklzrfh7mh1vzp89"
+   "commit": "35f1bd4748cd3e960e6930b34310e5506212b304",
+   "sha256": "19piyjnkvy8g87s7gyn07wh67kdygxksv3k7xiq49wb3rpqdrr0g"
   }
  },
  {
@@ -61229,15 +61434,15 @@
   "repo": "ogdenwebb/emacs-kaolin-themes",
   "unstable": {
    "version": [
-    20220317,
-    1238
+    20220413,
+    1705
    ],
    "deps": [
     "autothemer",
     "cl-lib"
    ],
-   "commit": "78df90fa411c0d24d884abd47bf63a167231a84c",
-   "sha256": "05z7w4ig17w5vxz3g4waghkq8ay9cdjc22aihn34h3q7h1vlv5dd"
+   "commit": "bd37ae6e48d918e9d72513345903093239a8ad8d",
+   "sha256": "0sv1f7yhh5ap6j1a5j6ysrgbhqmnk4mpgkmzdjlclg8209d8as24"
   },
   "stable": {
    "version": [
@@ -61568,11 +61773,11 @@
   "repo": "tarsius/keycast",
   "unstable": {
    "version": [
-    20220211,
-    2035
+    20220407,
+    1930
    ],
-   "commit": "a94f9839addabc2d491ee5c8927453ae2c5ce0fb",
-   "sha256": "0yxi1s4czkxhzl6dp3b9iaqds35gjccqgrghvfmqyyvmzi0lzss4"
+   "commit": "809ce7625a8c8c7ae1ca4e4a38aa857f83c4e732",
+   "sha256": "0qv5y3zj3d3pv4mw2s38g1dnq5lf57ja7nka2k50j5sdfyhy15h6"
   },
   "stable": {
    "version": [
@@ -61665,14 +61870,14 @@
   "repo": "tarsius/keymap-utils",
   "unstable": {
    "version": [
-    20220101,
-    1036
+    20220402,
+    1112
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "753fa7b5bdb761a1eb9a7b09db50c0bee3ae5241",
-   "sha256": "0604l1rxvxq88i2pnb4q0jaf9i3pmf3756nkrivvaj1l4v6nswlk"
+   "commit": "7f51c35abdb7e7c5b6e91f2dc01eb59df70bc3ca",
+   "sha256": "1xashacybsn90c9a9pvk2bgrja7d8j3ziwdrc4h6i7acxhskvmsq"
   },
   "stable": {
    "version": [
@@ -61803,8 +62008,8 @@
     20220222,
     639
    ],
-   "commit": "33e5e50b795a48315d869d9545c650b7641eed0a",
-   "sha256": "12zkfsbsbf3s5ifyfrbv5xyyrif59rkk89in83ghys03qp5kmybs"
+   "commit": "4d99f966deaf5345d68b4c852a196bd2c09396bc",
+   "sha256": "0ybqjavid761abc0pfiw12mp2iwcvm4xqzmb8k47znvfa0c54wwn"
   },
   "stable": {
    "version": [
@@ -62059,8 +62264,8 @@
     20210318,
     2106
    ],
-   "commit": "06c15c1f7567c6dbc97248c85467bdfd2fcf3cf8",
-   "sha256": "0w36wggnmf7dq0kqkkm66zq9adq2r1f8zrdjw6qnbg7b9bdxwxik"
+   "commit": "4fbf9059ce5917ac27685d2b5795e4c447a3f571",
+   "sha256": "0f2ix6kkixvvqjrr0nz9s6vjckd7s8dn03sf5zmq1xnph6cbrzf4"
   },
   "stable": {
    "version": [
@@ -62359,11 +62564,11 @@
   "repo": "r0bobo/kubedoc.el",
   "unstable": {
    "version": [
-    20211005,
-    810
+    20220401,
+    1113
    ],
-   "commit": "20692189359ce0517726a945c8ab798bb91a8624",
-   "sha256": "1f1lv4wbfx4w371gvnplzmm4rmgr4zlbk2fy4cmck5vp8g179q4h"
+   "commit": "f8503f121e38f0ff9343544a5c912e50b25efd4c",
+   "sha256": "0j4w8dqbcmdy571xn870jib92fmsl6sj71pm1mi39bgh28yfqbvg"
   }
  },
  {
@@ -62374,8 +62579,8 @@
   "repo": "abrochard/kubel",
   "unstable": {
    "version": [
-    20220318,
-    2124
+    20220331,
+    1355
    ],
    "deps": [
     "dash",
@@ -62383,8 +62588,8 @@
     "transient",
     "yaml-mode"
    ],
-   "commit": "6ce4a13b1de666a90f5acfdfd8c78f6ea2013c60",
-   "sha256": "16xam2yhj77mj388hrzbh2ah8y1k5sbfacavjmriaxrnn5c8v16d"
+   "commit": "b598b21988b8d5b2f44803a31f891f12ea511982",
+   "sha256": "1p0y4a4g0y77b4v1x650mz7m504iqjdf2xwnqhjygc9n3a0cqsp5"
   },
   "stable": {
    "version": [
@@ -62416,8 +62621,8 @@
     "evil",
     "kubel"
    ],
-   "commit": "6ce4a13b1de666a90f5acfdfd8c78f6ea2013c60",
-   "sha256": "16xam2yhj77mj388hrzbh2ah8y1k5sbfacavjmriaxrnn5c8v16d"
+   "commit": "b598b21988b8d5b2f44803a31f891f12ea511982",
+   "sha256": "1p0y4a4g0y77b4v1x650mz7m504iqjdf2xwnqhjygc9n3a0cqsp5"
   },
   "stable": {
    "version": [
@@ -62440,8 +62645,8 @@
   "repo": "kubernetes-el/kubernetes-el",
   "unstable": {
    "version": [
-    20220213,
-    1809
+    20220331,
+    1314
    ],
    "deps": [
     "dash",
@@ -62452,8 +62657,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "d52ad7dacf17b659060e52d5e3318cafd7946616",
-   "sha256": "05ibxsbfdaqdiabwl92j3mgcyf0gk5bzlwdlfms2f76wbrmpqw0l"
+   "commit": "e0d0cd6b949802fe63ff8940cc743cc7efedb089",
+   "sha256": "1xnl8bci3j0l14gkb0n23kr4867cmypyxcydjn59niwab9srg7pm"
   },
   "stable": {
    "version": [
@@ -62487,8 +62692,8 @@
     "evil",
     "kubernetes"
    ],
-   "commit": "d52ad7dacf17b659060e52d5e3318cafd7946616",
-   "sha256": "05ibxsbfdaqdiabwl92j3mgcyf0gk5bzlwdlfms2f76wbrmpqw0l"
+   "commit": "e0d0cd6b949802fe63ff8940cc743cc7efedb089",
+   "sha256": "1xnl8bci3j0l14gkb0n23kr4867cmypyxcydjn59niwab9srg7pm"
   },
   "stable": {
    "version": [
@@ -62632,14 +62837,14 @@
   "url": "https://git.sr.ht/~tarsius/l",
   "unstable": {
    "version": [
-    20211118,
-    1837
+    20220412,
+    1418
    ],
    "deps": [
     "seq"
    ],
-   "commit": "5e2c05478868e9e5fac909ac1bee535ffc5c6695",
-   "sha256": "11fmcqn9xpq8hqwf914yd715xrbfyymki95iq5y3r4x42gl30q7s"
+   "commit": "6a3e0b9709b2b386ac83f1dd05e54ad2a1ae11e3",
+   "sha256": "108kd0ymm4rfqchryjgmyvxsfd11xbp8ddlynprbckp61mjhqsaj"
   },
   "stable": {
    "version": [
@@ -62795,8 +63000,8 @@
     "highlight",
     "math-symbol-lists"
    ],
-   "commit": "c73645f35868bf436f9b50dc81a75b58c7e10806",
-   "sha256": "0bpyzm71b1fh48yp73m4vh99c7q4sd69lynkww6c8yrjdqlwbb27"
+   "commit": "d264cd8ed859635dc0f71e1d9213a911b46939b6",
+   "sha256": "1x87q32r73vfawk0ijxddlib1f278lwmj8fq8zhs090npj0rw427"
   },
   "stable": {
    "version": [
@@ -62935,19 +63140,19 @@
   "repo": "lassik/emacs-language-id",
   "unstable": {
    "version": [
-    20220321,
-    638
+    20220411,
+    1932
    ],
-   "commit": "46a44793a2ac73c7b70f8b4c11818423aa1582e3",
-   "sha256": "0i3qww2lc7kcvw27iwwvi871k81s8jc2rbfbpcnrsy3cnrxx7smd"
+   "commit": "5325af36d9cd726de47a698ac159fce59f3fd6d9",
+   "sha256": "0fyalqpipw6855dacrv72fqmvbmn7nvbgb5byz8wl68qpykyla6b"
   },
   "stable": {
    "version": [
     0,
-    18
+    19
    ],
-   "commit": "c945568a2e40e8d7e9738a534ce54e9ff59779c6",
-   "sha256": "0ny0sicma48snzyhh6xv1zv4vc87mmf4jyacpky3i6mk6gdwxfl8"
+   "commit": "9efb210e5f746dd83bb3f132b46fb0b1f035def4",
+   "sha256": "0p1kx67fdg8r8fp479170b4hl5j9r3n2x41bi189aq29b02qh94m"
   }
  },
  {
@@ -63573,8 +63778,8 @@
     20220307,
     854
    ],
-   "commit": "b55384d9cd14aa0ba3eb100660f929cfa6674558",
-   "sha256": "0wn9v7qarciq16hhcl8dy8yp1hcdhmircqkla59g5khv3qybjphs"
+   "commit": "11e850395448ee7012dba16bd6df103f5552ebfb",
+   "sha256": "0hzky36vrlb7kvpyz4gy3zn01zdlmlx0s58w6ggk5djbcvjc2rfx"
   },
   "stable": {
    "version": [
@@ -63852,11 +64057,11 @@
   "repo": "tecosaur/lexic",
   "unstable": {
    "version": [
-    20220211,
-    1347
+    20220405,
+    1339
    ],
-   "commit": "6301a5ad00cf8eb74e7a522c84c7ccabbec16241",
-   "sha256": "1bh5x3zhcx0pdfbqr90dvh6b4q361z6nsmzzcry4pld093wji0dn"
+   "commit": "83e78f8b1b42b15a890aa29dbeccb2eb389215fb",
+   "sha256": "16iancwz1n50g2kqvs8ipyljh7x268ssj6lkzy82mmngskfz7sz8"
   }
  },
  {
@@ -63889,8 +64094,8 @@
     20220102,
     1653
    ],
-   "commit": "fc5ae30f6738dfd0664864698bfebb5423241ff8",
-   "sha256": "1ici0jqx136vcqh3rzcg4xgqsh3kjg65d5hnpivvhmflbjhkbxzr"
+   "commit": "6e1e42768d40528e7a13f7cebf0a56cffbeda3c6",
+   "sha256": "03ml1jk2d25f7rcz08f4g354sw3vb4yx5fanqaa9dnkr9zwrn9wr"
   },
   "stable": {
    "version": [
@@ -64113,8 +64318,8 @@
    "deps": [
     "request"
    ],
-   "commit": "52fcd8efc293694af1b23ea401a2991f8554dbbc",
-   "sha256": "1cp0301l3byhzd4gyil9p7iljfgkjn2c93ilc9b88b1kj7cvbp2z"
+   "commit": "e6959223f8e0760063a1048d433d9a9d76c09dd6",
+   "sha256": "1jvsqfhm64avzav7n0q6l588vc09w14bbaz6lbgl5pdcc1dgvjcj"
   },
   "stable": {
    "version": [
@@ -64155,8 +64360,8 @@
     20220209,
     755
    ],
-   "commit": "618d98641a4fc1c55d07de72c12754b85da27910",
-   "sha256": "1kvkbj4rpvilxl6w119xh7x9w8xdw4cgnw7gd3vl50krzj9s1ajz"
+   "commit": "0f5db066c87fe91c1f269cf6b92653f3230c44a1",
+   "sha256": "19a822jdfpxw7safhgyfsygav4wmr78i0fvw70jarhm2vj9wknpq"
   },
   "stable": {
    "version": [
@@ -64176,8 +64381,8 @@
   "repo": "emacs-vs/line-reminder",
   "unstable": {
    "version": [
-    20220309,
-    848
+    20220405,
+    1658
    ],
    "deps": [
     "fringe-helper",
@@ -64185,8 +64390,8 @@
     "indicators",
     "ov"
    ],
-   "commit": "d60c0d498f12d550200d505cd8b43f953eff2ae4",
-   "sha256": "1kx2k2fsygf9qq9wq9cs6h7c4lr58ip781l9yrffj2vhhhmrg5kj"
+   "commit": "45519a4738a999b06f6d40f7dcf2022904e67aa9",
+   "sha256": "1d5mvxkjy6fpi2jiinc532pbmwdlcgql80bna7kwkg88cdyws1n4"
   },
   "stable": {
    "version": [
@@ -64319,14 +64524,14 @@
   "repo": "noctuid/link-hint.el",
   "unstable": {
    "version": [
-    20220320,
-    1727
+    20220414,
+    56
    ],
    "deps": [
     "avy"
    ],
-   "commit": "44e98956e04dfa8e440951c6cc6cefb9e64f1658",
-   "sha256": "0fhs1ha2j4k1pkfhyvc3x2mp9r3xl7slj6y4hqfzgllmhzmr93g0"
+   "commit": "a24546e0dee901bce94e3a11c20b1ed12a22b9c6",
+   "sha256": "0zdsm2wp04nlnlixgwgrs49hcg6a0pwyxv44y9is449kk5593m11"
   }
  },
  {
@@ -64431,8 +64636,8 @@
     20211004,
     1429
    ],
-   "commit": "08e6da70e485307b7c5777caeb60737de183d228",
-   "sha256": "0d5vkm5cpnl38zfbjfhbl6wffmrlxx4bxkh4w4f04pr97i899n9z"
+   "commit": "ba6b7c16ea633112282c3fbdf41b06c82727a541",
+   "sha256": "1fw6ld08a2gd8bhyjpgxqbjjmb6kv317bcrc98n3v093cph1b58w"
   },
   "stable": {
    "version": [
@@ -65022,11 +65227,11 @@
   "repo": "donkirkby/live-py-plugin",
   "unstable": {
    "version": [
-    20220208,
-    308
+    20220404,
+    0
    ],
-   "commit": "d3c813f90083ee1a146b3e2d96c8bc47b9e7ff7b",
-   "sha256": "18kak48a6zs065xx7q47kqs9hx5n0lbr0a2pvlh1wxhncnh8vgpj"
+   "commit": "09ae89505a7b411ab659bba83dd1a2a26a584a2e",
+   "sha256": "0i65v6p306ch08plcham1n1g9b0ln9s3hmkrdd52mp9bjjhwqcgk"
   },
   "stable": {
    "version": [
@@ -65421,8 +65626,8 @@
     "ht",
     "s"
    ],
-   "commit": "b5ca8bd44a900fb85636fec9b326d0c117d3b8a6",
-   "sha256": "1ay81g4s02jkwwy62s2c3218b5z9z012nyrqihlx44fyglyi27b1"
+   "commit": "87cdae737bc540520aa8c8eb3e90a9a3a2108592",
+   "sha256": "10956s0ix1m19g8r9b0pm8wicm19nyk87k1bqbpcg9f28c2rml9k"
   },
   "stable": {
    "version": [
@@ -65447,11 +65652,11 @@
   "url": "https://hg.osdn.net/view/lognav-mode/lognav-mode",
   "unstable": {
    "version": [
-    20191124,
-    1011
+    20220410,
+    1344
    ],
-   "commit": "7eb9cd2af5b47116fe475870b41dded55052c14c",
-   "sha256": "10f3im4x55ag6mhrrsjkylmaxm5s7dj7mwmppzm2yvs1nq0fxa79"
+   "commit": "100541ec31468b771073a7d2ad4512c1dcb1eb07",
+   "sha256": "11kk4irx6mgq4frfbwinx9bw1lg5nyk4js137j50rq3wfgkbjsbs"
   }
  },
  {
@@ -65656,28 +65861,28 @@
   "repo": "okamsn/loopy",
   "unstable": {
    "version": [
-    20220209,
-    320
+    20220330,
+    127
    ],
    "deps": [
     "map",
     "seq"
    ],
-   "commit": "e3933cccbce289eef2591cd0bbd42de55a56cba7",
-   "sha256": "14wd16dkqcn8ip6ijhzchdm9i6i205lgin66g7amrqs26vx6wqw6"
+   "commit": "cd49433244ef450a1dd10a65a7839076d61bdcf1",
+   "sha256": "0mdr09vqy4xrqb2l4g3j8n99zvqajw1jxxvvm9zv03zkwvcink1c"
   },
   "stable": {
    "version": [
     0,
-    9,
+    10,
     1
    ],
    "deps": [
     "map",
     "seq"
    ],
-   "commit": "f75f906397fb95a20ecdb61589d02712de0264fb",
-   "sha256": "02za26xsivayqmdbs2fy36vp1jvlvr5zanb19ayglbpakmg8ply2"
+   "commit": "cd49433244ef450a1dd10a65a7839076d61bdcf1",
+   "sha256": "0mdr09vqy4xrqb2l4g3j8n99zvqajw1jxxvvm9zv03zkwvcink1c"
   }
  },
  {
@@ -65688,28 +65893,28 @@
   "repo": "okamsn/loopy",
   "unstable": {
    "version": [
-    20211020,
-    157
+    20220330,
+    127
    ],
    "deps": [
     "dash",
     "loopy"
    ],
-   "commit": "e3933cccbce289eef2591cd0bbd42de55a56cba7",
-   "sha256": "14wd16dkqcn8ip6ijhzchdm9i6i205lgin66g7amrqs26vx6wqw6"
+   "commit": "cd49433244ef450a1dd10a65a7839076d61bdcf1",
+   "sha256": "0mdr09vqy4xrqb2l4g3j8n99zvqajw1jxxvvm9zv03zkwvcink1c"
   },
   "stable": {
    "version": [
     0,
-    9,
+    10,
     1
    ],
    "deps": [
     "dash",
     "loopy"
    ],
-   "commit": "f75f906397fb95a20ecdb61589d02712de0264fb",
-   "sha256": "02za26xsivayqmdbs2fy36vp1jvlvr5zanb19ayglbpakmg8ply2"
+   "commit": "cd49433244ef450a1dd10a65a7839076d61bdcf1",
+   "sha256": "0mdr09vqy4xrqb2l4g3j8n99zvqajw1jxxvvm9zv03zkwvcink1c"
   }
  },
  {
@@ -65880,8 +66085,8 @@
     "request",
     "s"
    ],
-   "commit": "20112b40fd3f6cbd20c659ef43a6da6635e610df",
-   "sha256": "1p3f90f0gsa8mj9pv905f51zb1ymyfbhz20171hv69klz4hlqfsn"
+   "commit": "bc1c71d797d919869f9a7086f8413d260e9df3ef",
+   "sha256": "1q8m98a0xz49sd080sxg8dcp8jn50d2lm11nmz4pbcn7cf678hy9"
   },
   "stable": {
    "version": [
@@ -66040,26 +66245,26 @@
   "repo": "fredcamps/lsp-jedi",
   "unstable": {
    "version": [
-    20210602,
-    1925
+    20220407,
+    406
    ],
    "deps": [
     "lsp-mode"
    ],
-   "commit": "ab265f7fb26f4fa0385158a9f9d3649b606d2e23",
-   "sha256": "013vmhcxz7648jxxhk69rr0v5br2839517l72fwzk770l02mc6si"
+   "commit": "b22927b2b51bde8692e70ea60cbb90ff4bfaffb4",
+   "sha256": "1aadck54fx2f907wi0bm9bwrhjf9ivzfyrrgp50m8a4yjnh9acfv"
   },
   "stable": {
    "version": [
     1,
-    0,
+    1,
     0
    ],
    "deps": [
     "lsp-mode"
    ],
-   "commit": "a6a6dcfbab69caee0b88dbe4244772e0bea5531a",
-   "sha256": "0l2dawi7avzb9i1wfff4kdfbz9s7vp4443y7x3va0jrsn3v33485"
+   "commit": "b22927b2b51bde8692e70ea60cbb90ff4bfaffb4",
+   "sha256": "1aadck54fx2f907wi0bm9bwrhjf9ivzfyrrgp50m8a4yjnh9acfv"
   }
  },
  {
@@ -66138,8 +66343,8 @@
    "deps": [
     "lsp-mode"
    ],
-   "commit": "435128d5cdc8822ccf1bb58f45184cdd9fb8589f",
-   "sha256": "197drh6lwghdcf52hdk7kc315jlpxlaz8cj76b4q28s0g63bh8bc"
+   "commit": "ac7d53f72b50df121ee69d0d8fe684d327adade6",
+   "sha256": "1093g7lyf7k2zcxgmcy0hkjkz3x302x0l3v7g8madrd7axx23sbb"
   },
   "stable": {
    "version": [
@@ -66164,8 +66369,8 @@
   "repo": "emacs-lsp/lsp-metals",
   "unstable": {
    "version": [
-    20220314,
-    1111
+    20220330,
+    1958
    ],
    "deps": [
     "dap-mode",
@@ -66177,8 +66382,8 @@
     "scala-mode",
     "treemacs"
    ],
-   "commit": "b7fe3ade85d020560947f1a4f4913130c9dd1809",
-   "sha256": "0dq18p5bqqyf36mqck0iprydjm77y29k8n2d25xz26i64s3pkykq"
+   "commit": "b7f77de69431786c54e9a57845e4f2d75fbee053",
+   "sha256": "02bp1j7k5hmp3rmlswhn3plr7f8vl10bqgb68safl88hmqlvvgxd"
   },
   "stable": {
    "version": [
@@ -66208,8 +66413,8 @@
   "repo": "emacs-lsp/lsp-mode",
   "unstable": {
    "version": [
-    20220325,
-    1415
+    20220412,
+    1914
    ],
    "deps": [
     "dash",
@@ -66219,8 +66424,8 @@
     "markdown-mode",
     "spinner"
    ],
-   "commit": "95a5270ff783af063392286e8f45cf338c5a9765",
-   "sha256": "1sbww4m1pm5n0y3gzsqdggv39ic39gy0l15va5m26pvz9ffd7367"
+   "commit": "d1be7c90e0c6bf6c810e19a12b6a6e76568f0456",
+   "sha256": "1qksj5l8iz9s7yhrkrsvf012w7kbdxjnwqi9bvzy7lk518xqhk97"
   },
   "stable": {
    "version": [
@@ -66367,16 +66572,30 @@
   "repo": "emacs-lsp/lsp-pyright",
   "unstable": {
    "version": [
-    20211103,
-    619
+    20220411,
+    1753
+   ],
+   "deps": [
+    "dash",
+    "ht",
+    "lsp-mode"
+   ],
+   "commit": "308ba57a272c5b17705e534584bd52933e2ace6b",
+   "sha256": "020njrx0g4isjshldq4gd3f0jp6h3xgk7xs0n0a7czp5hakx9p3n"
+  },
+  "stable": {
+   "version": [
+    0,
+    2,
+    0
    ],
    "deps": [
     "dash",
     "ht",
     "lsp-mode"
    ],
-   "commit": "fa6698a6e33880feb16d264172aa665d14cb8a6f",
-   "sha256": "10y3gsc4wawh4rjv25dr10wb65wmwmrz1wnf5qsaglq2c5svhxhy"
+   "commit": "3598bc7c47c2f2ff6fc94ca50b5a4e4db4c25f97",
+   "sha256": "020njrx0g4isjshldq4gd3f0jp6h3xgk7xs0n0a7czp5hakx9p3n"
   }
  },
  {
@@ -66393,8 +66612,8 @@
    "deps": [
     "lsp-mode"
    ],
-   "commit": "ab052be5c4347e909dbfeecc83d43b9d75ccedda",
-   "sha256": "1bdlkqkqssz56kskff2pm2bkdb0bscfbqbd1vk3li20036c5dq05"
+   "commit": "a56459216b3fdd99f7e3703ce0d20bb517b0222e",
+   "sha256": "0m23gbxfs1gyhj4i2iwq7g7818qpr2z6hwp7cllnflxf3j5m95s0"
   },
   "stable": {
    "version": [
@@ -66517,8 +66736,8 @@
   "repo": "emacs-lsp/lsp-treemacs",
   "unstable": {
    "version": [
-    20220102,
-    1517
+    20220328,
+    625
    ],
    "deps": [
     "dash",
@@ -66527,8 +66746,8 @@
     "lsp-mode",
     "treemacs"
    ],
-   "commit": "72d367757a89453a712f6ba1df9b6e789ece2bbd",
-   "sha256": "0jy4zq1b5l6m2nd2zz99m0fy88w570d4n8v84lrkkzllc1n488lk"
+   "commit": "355e468b7fa9887c616a8bfe873d8e456303b67b",
+   "sha256": "0a9m0n50j3lkig9zsdach6fwxc0m6z33mb2pwwxyhv1xp3jksv92"
   },
   "stable": {
    "version": [
@@ -66554,16 +66773,16 @@
   "repo": "emacs-lsp/lsp-ui",
   "unstable": {
    "version": [
-    20220311,
-    1634
+    20220411,
+    1413
    ],
    "deps": [
     "dash",
     "lsp-mode",
     "markdown-mode"
    ],
-   "commit": "96b1ecbfbf87a775f05b5f0b55253376a3bd61e7",
-   "sha256": "0xjskdws354zbs906frcmx37862xldpai09sicdk8jy2sdwhamk6"
+   "commit": "7698f9b683349f13c0ff92c1b0f68c2fb11995b7",
+   "sha256": "1wgzbnwg04gdm6jn3qgyc3nv0ff5zj2rc905m39gsl6bzaz6vbda"
   },
   "stable": {
    "version": [
@@ -66667,11 +66886,11 @@
   "repo": "hawk/lux",
   "unstable": {
    "version": [
-    20220121,
-    913
+    20220328,
+    1301
    ],
-   "commit": "4304c89b3c9cccb256655b7d1058d7619e926dc7",
-   "sha256": "1fynv13wv13dzl7s84x6b4sav1im3rhrzds38w4vl1nx2jvgiya4"
+   "commit": "924dcda3e4212c0b28e8ce140b9d8e9a1117c5ef",
+   "sha256": "0gq5f2jg0nlmqg6vlgkvms0axa1yjqbql6xjkgv1qh5iwwgkiinx"
   }
  },
  {
@@ -67050,11 +67269,11 @@
   "repo": "roadrunner1776/magik",
   "unstable": {
    "version": [
-    20220311,
-    1219
+    20220408,
+    1250
    ],
-   "commit": "86f1ca9f0f45e61a1ac7b96c809a85defc4ca665",
-   "sha256": "0scg4n7p9k7kj18w2v73f3w5f6xwf7fpjvf0sa253jwpdk6ln5b8"
+   "commit": "9c0faba222afc875cf604dd7fe4265f1ff891535",
+   "sha256": "17wz1mwfnpjzqzzlhns5jk7zc7ma22kasb0wfpwrnsra8wdx4svj"
   },
   "stable": {
    "version": [
@@ -67074,8 +67293,8 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20220326,
-    946
+    20220412,
+    2029
    ],
    "deps": [
     "dash",
@@ -67084,8 +67303,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "b1702991eec2c068d282fc2f1bd665726a14e10d",
-   "sha256": "0gyvbhwm5x7wgm4cdp3v0h8vv5vkw066fmwsvlvgyqqppkq5pqz3"
+   "commit": "3cfc8458e14c705afdfbeb7dcd3d3f43d7479344",
+   "sha256": "1v21p89srk09ahszwm257j950f8j939y3yx8qzmrvmwya4isi9n7"
   },
   "stable": {
    "version": [
@@ -67164,14 +67383,14 @@
   "repo": "ideasman42/emacs-magit-commit-mark",
   "unstable": {
    "version": [
-    20220315,
-    250
+    20220406,
+    2314
    ],
    "deps": [
     "magit"
    ],
-   "commit": "f0fff86ffb669357b0897132d386c4c19dbf300e",
-   "sha256": "0l9fg19izp4f4ph9by1zz6nwpxpvgdl77kcbxykphf22wx5j0jyr"
+   "commit": "18d03e38f2825dfcf9d121720ee550294e5611a0",
+   "sha256": "0621rcfbd81p6vlr2i3h9lbbqagp4iyr4z63g38y0bylfj4hlc8j"
   }
  },
  {
@@ -67443,15 +67662,15 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20220130,
-    2007
+    20220331,
+    2308
    ],
    "deps": [
     "libgit",
     "magit"
    ],
-   "commit": "b1702991eec2c068d282fc2f1bd665726a14e10d",
-   "sha256": "0gyvbhwm5x7wgm4cdp3v0h8vv5vkw066fmwsvlvgyqqppkq5pqz3"
+   "commit": "3cfc8458e14c705afdfbeb7dcd3d3f43d7479344",
+   "sha256": "1v21p89srk09ahszwm257j950f8j939y3yx8qzmrvmwya4isi9n7"
   },
   "stable": {
    "version": [
@@ -67599,14 +67818,14 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20220325,
-    1720
+    20220329,
+    1154
    ],
    "deps": [
     "dash"
    ],
-   "commit": "b1702991eec2c068d282fc2f1bd665726a14e10d",
-   "sha256": "0gyvbhwm5x7wgm4cdp3v0h8vv5vkw066fmwsvlvgyqqppkq5pqz3"
+   "commit": "3cfc8458e14c705afdfbeb7dcd3d3f43d7479344",
+   "sha256": "1v21p89srk09ahszwm257j950f8j939y3yx8qzmrvmwya4isi9n7"
   },
   "stable": {
    "version": [
@@ -68181,8 +68400,8 @@
     20210108,
     1832
    ],
-   "commit": "3a8398de3a79ca03f9fe55f6f31f70f3f62f8999",
-   "sha256": "1788n96c5h2s0qmwc7xw9anhcw6l0qqfbgx8mrp2n95mdix04n18"
+   "commit": "4d00496bffe0299ef4ea26c705b895e4b50f4cf2",
+   "sha256": "14ihhixwj4rsjc6f1d7159zi4hwgfn1z6rrgl3vvqxxsxp7al4jy"
   },
   "stable": {
    "version": [
@@ -68207,8 +68426,8 @@
    "deps": [
     "manage-minor-mode"
    ],
-   "commit": "492307c6c67c1b397084d85129e2b82cfd2c6556",
-   "sha256": "1di0m42hxi276a1axqayzvwqalw77zxy89qlnshldh373r5s20ax"
+   "commit": "006eabbde7be9d6bf2038bfd9597323c794a8292",
+   "sha256": "0k6r9i7c4ji747km760xdxfwsk7nbydwfl7av0bvp0kpdda50n0w"
   },
   "stable": {
    "version": [
@@ -68384,11 +68603,11 @@
   "repo": "minad/marginalia",
   "unstable": {
    "version": [
-    20220312,
-    1357
+    20220413,
+    621
    ],
-   "commit": "e63d27e6fb24ed16339de9d813c555d40aa1e4ca",
-   "sha256": "0pfl2h0xgd9jbpzw8b25pa601gad8p4l470yrkhzyzv5hs7774s4"
+   "commit": "20c019e8847128b1303fbbad339a55a7ec2a482d",
+   "sha256": "06f4y3l767x07rih7jr7zcdb73ilsrmnk5ychkd8ci9ylcimlhni"
   },
   "stable": {
    "version": [
@@ -68504,11 +68723,11 @@
   "repo": "jrblevin/markdown-mode",
   "unstable": {
    "version": [
-    20220212,
-    728
+    20220406,
+    410
    ],
-   "commit": "521658eb32e456681592443e04ae507c3a59ed07",
-   "sha256": "162xfchw2nxsx5a53kx15qlhr0vqqsn1vpqjnfp3ys7yngs3vvdm"
+   "commit": "d2a3d5b8625a7c6be21f19f9146745cd5c791a6a",
+   "sha256": "00wiyghp38x788hn5rbm26lihx0bjwj4w76ya1bx6vl5g8k1h2yw"
   },
   "stable": {
    "version": [
@@ -68719,8 +68938,8 @@
     20200720,
     1034
    ],
-   "commit": "9fb36834f151ff47ae4122cc18c341f366f035fc",
-   "sha256": "0yb4kr5986shjjd8j6sjvynh4ijmq38y4yjy2hmrzk7chd658qnc"
+   "commit": "e624dd8a9075aafade6d53a5e8b4e83db4123110",
+   "sha256": "1058wnv1vf8k01i0xndazildns8fxwfkg3s7i93hdadga0vh838s"
   },
   "stable": {
    "version": [
@@ -68800,24 +69019,28 @@
   "url": "https://codeberg.org/martianh/mastodon.el",
   "unstable": {
    "version": [
-    20220216,
-    1103
+    20220405,
+    1531
    ],
    "deps": [
     "request",
     "seq"
    ],
-   "commit": "f7de456e918fdde1c7728e6fe435d9d40d98dd4b",
-   "sha256": "0hk3w0z9qh5wn76rab6glb269s2fardcy82llg4azjp2vna4zb4l"
+   "commit": "b3649a12a398537ade7136d704f2f05ccc856e23",
+   "sha256": "13swcbvwhjl8ksrgzvmfafkgd3iz8znk49bs1n48w3g9qvh097w7"
   },
   "stable": {
    "version": [
+    1,
     0,
-    9,
     0
    ],
-   "commit": "5095797ef32b922d2a624fa6beb970b5e9cf5ca0",
-   "sha256": "0hwax6y9dghqwsbnb6f1bnc7gh8xsh5cvcnayk2sn49x8b0zi5h1"
+   "deps": [
+    "request",
+    "seq"
+   ],
+   "commit": "b3649a12a398537ade7136d704f2f05ccc856e23",
+   "sha256": "13swcbvwhjl8ksrgzvmfafkgd3iz8znk49bs1n48w3g9qvh097w7"
   }
  },
  {
@@ -68908,11 +69131,11 @@
   "url": "https://git.code.sf.net/p/matlab-emacs/src",
   "unstable": {
    "version": [
-    20220311,
-    1955
+    20220412,
+    913
    ],
-   "commit": "45febb409c474417562f79e90387d3568b4fc024",
-   "sha256": "0sn4c8gbvf68sn3qh75lq499lqds1rcc7ccifj5zgzxcgaf2x2wf"
+   "commit": "5069e3ca0034e0da64eb9b3cd426f52992938d06",
+   "sha256": "02b4gayf67fgsridj2a57p0x298pj4dly8nkimyjm15k8152s9c9"
   }
  },
  {
@@ -69415,11 +69638,11 @@
   "repo": "meow-edit/meow",
   "unstable": {
    "version": [
-    20220321,
-    2047
+    20220409,
+    24
    ],
-   "commit": "979acca991cdada7438f360ef0fec573b20f4f96",
-   "sha256": "0m46nil2bbmks6d9zg18246xfwjyghdfsim5fvfhxq39amw5rp9j"
+   "commit": "ec03160337ea0c9f073b137791eea908491ff840",
+   "sha256": "13r5zlkw887dap6v5p24aff738r3gk4v56h8wcnzlfm09x6fwh07"
   },
   "stable": {
    "version": [
@@ -69439,21 +69662,21 @@
   "repo": "ocaml/merlin",
   "unstable": {
    "version": [
-    20220318,
-    2012
+    20220404,
+    2046
    ],
-   "commit": "fb5cfc2a5091ffa77894629538efb0ec953fb6e7",
-   "sha256": "13g281pyfdid3kcd00x04k12f5b4zyx3xk19h636wah9hn27dyjn"
+   "commit": "4b8acadcfc4d703d3afe7c6d16477567cfa15442",
+   "sha256": "0qiqyhp2mfj90mbfba268rzipi7f3jyqkzsw7ilq1kwrcvwbblvr"
   },
   "stable": {
    "version": [
     4,
-    4,
+    5,
     -4,
-    413
+    414
    ],
-   "commit": "7607238326a9352cbee9ecf612669e28ae9fa36e",
-   "sha256": "0wijg1vh2q6yr46vkv34vvksligd0ajl4hv7m6qbz3ywqr8akg23"
+   "commit": "cc1582373e5baea1d236a63be39493858032a182",
+   "sha256": "125gyk63fg9plqkyrkl3wvpr3czjxgvshf4496fc4swldl7z587c"
   }
  },
  {
@@ -69471,22 +69694,22 @@
     "auto-complete",
     "merlin"
    ],
-   "commit": "fb5cfc2a5091ffa77894629538efb0ec953fb6e7",
-   "sha256": "13g281pyfdid3kcd00x04k12f5b4zyx3xk19h636wah9hn27dyjn"
+   "commit": "4b8acadcfc4d703d3afe7c6d16477567cfa15442",
+   "sha256": "0qiqyhp2mfj90mbfba268rzipi7f3jyqkzsw7ilq1kwrcvwbblvr"
   },
   "stable": {
    "version": [
     4,
-    4,
+    5,
     -4,
-    413
+    414
    ],
    "deps": [
     "auto-complete",
     "merlin"
    ],
-   "commit": "7607238326a9352cbee9ecf612669e28ae9fa36e",
-   "sha256": "0wijg1vh2q6yr46vkv34vvksligd0ajl4hv7m6qbz3ywqr8akg23"
+   "commit": "cc1582373e5baea1d236a63be39493858032a182",
+   "sha256": "125gyk63fg9plqkyrkl3wvpr3czjxgvshf4496fc4swldl7z587c"
   }
  },
  {
@@ -69504,22 +69727,22 @@
     "company",
     "merlin"
    ],
-   "commit": "fb5cfc2a5091ffa77894629538efb0ec953fb6e7",
-   "sha256": "13g281pyfdid3kcd00x04k12f5b4zyx3xk19h636wah9hn27dyjn"
+   "commit": "4b8acadcfc4d703d3afe7c6d16477567cfa15442",
+   "sha256": "0qiqyhp2mfj90mbfba268rzipi7f3jyqkzsw7ilq1kwrcvwbblvr"
   },
   "stable": {
    "version": [
     4,
-    4,
+    5,
     -4,
-    413
+    414
    ],
    "deps": [
     "company",
     "merlin"
    ],
-   "commit": "7607238326a9352cbee9ecf612669e28ae9fa36e",
-   "sha256": "0wijg1vh2q6yr46vkv34vvksligd0ajl4hv7m6qbz3ywqr8akg23"
+   "commit": "cc1582373e5baea1d236a63be39493858032a182",
+   "sha256": "125gyk63fg9plqkyrkl3wvpr3czjxgvshf4496fc4swldl7z587c"
   }
  },
  {
@@ -69559,29 +69782,29 @@
   "repo": "ocaml/merlin",
   "unstable": {
    "version": [
-    20210615,
-    1208
+    20220330,
+    1736
    ],
    "deps": [
     "iedit",
     "merlin"
    ],
-   "commit": "fb5cfc2a5091ffa77894629538efb0ec953fb6e7",
-   "sha256": "13g281pyfdid3kcd00x04k12f5b4zyx3xk19h636wah9hn27dyjn"
+   "commit": "4b8acadcfc4d703d3afe7c6d16477567cfa15442",
+   "sha256": "0qiqyhp2mfj90mbfba268rzipi7f3jyqkzsw7ilq1kwrcvwbblvr"
   },
   "stable": {
    "version": [
     4,
-    4,
+    5,
     -4,
-    413
+    414
    ],
    "deps": [
     "iedit",
     "merlin"
    ],
-   "commit": "7607238326a9352cbee9ecf612669e28ae9fa36e",
-   "sha256": "0wijg1vh2q6yr46vkv34vvksligd0ajl4hv7m6qbz3ywqr8akg23"
+   "commit": "cc1582373e5baea1d236a63be39493858032a182",
+   "sha256": "125gyk63fg9plqkyrkl3wvpr3czjxgvshf4496fc4swldl7z587c"
   }
  },
  {
@@ -69761,14 +69984,20 @@
   "repo": "AdamNiederer/metamorph",
   "unstable": {
    "version": [
-    20201025,
-    2357
+    20220328,
+    129
    ],
-   "deps": [
-    "ov"
+   "commit": "3633e32a9601c491df32d6c2212dbe63dc6484f4",
+   "sha256": "1wpibd9ib27xp4693d1hq2qcf0yfcdyrc97i5b7zkc4h6ll3hxyc"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    0
    ],
-   "commit": "ec74c733d78c995af69ed24aa5b8a3d84e0c1b29",
-   "sha256": "0xkj9m9j2mgd61lxnag1n97zd01dkh9dgwpvinq142v145rd4xvn"
+   "commit": "3633e32a9601c491df32d6c2212dbe63dc6484f4",
+   "sha256": "1wpibd9ib27xp4693d1hq2qcf0yfcdyrc97i5b7zkc4h6ll3hxyc"
   }
  },
  {
@@ -70326,11 +70555,11 @@
   "repo": "tarsius/minions",
   "unstable": {
    "version": [
-    20211110,
-    142
+    20220402,
+    1113
    ],
-   "commit": "fca3ba548dccc6e553affca8068c9aecb6a9a789",
-   "sha256": "1bzxxs8mxaihpjkbxgynhsi39lbbnij28grdc3sk9sq09j9752vw"
+   "commit": "edf4173ec7e49ecaa2bff7e49e2194e9d1edb258",
+   "sha256": "1hwwb64cm5f2fm25pmqlzfvhc0nxq2lmnr021njf5p403wjx43si"
   },
   "stable": {
    "version": [
@@ -70843,11 +71072,11 @@
   "repo": "tarsius/mode-line-debug",
   "unstable": {
    "version": [
-    20210525,
-    2014
+    20220402,
+    1122
    ],
-   "commit": "41184eb66a3205abcc32a885780004207df86dbd",
-   "sha256": "0qnrvddbka8klmihfaydpkwrigrjmbabxnm0vkybdqwzx619hwyi"
+   "commit": "eaf123f451113c946977482807e90f3b351a619a",
+   "sha256": "13rjb2r6ml3mflv13pcrdibn7rm3b9pc7z856da55kxkl4v9n40j"
   },
   "stable": {
    "version": [
@@ -70867,11 +71096,11 @@
   "repo": "ideasman42/emacs-mode-line-idle",
   "unstable": {
    "version": [
-    20220211,
-    548
+    20220406,
+    2322
    ],
-   "commit": "ab45689351aa089c9fa82805b2cf34847d26b407",
-   "sha256": "08flayni445wfzkmzzvppw6ak03c0asipxdl3b8rwmwjjxglx9pd"
+   "commit": "6ff3eb73586e9f3d6197447290aa92fd49f467e8",
+   "sha256": "1ygsfzw2s3d8jli2z6qsgmy3yrmigpy364525v7jrn2ns7p9i3kd"
   }
  },
  {
@@ -70906,19 +71135,19 @@
   "repo": "SpecialBomb/emacs-modern-fringes",
   "unstable": {
    "version": [
-    20200321,
-    1817
+    20220401,
+    202
    ],
-   "commit": "108daba8407dc8acf140157e7f49137c397a0af7",
-   "sha256": "15370yw3147fzx8ly1svk7xvm0l9fg2gbzd8sx9ls93nyml7c5k7"
+   "commit": "98473694a33922cfdddb18b4791028e4854b53b5",
+   "sha256": "0j1lyzia3i37q6b35pd06j5bkz2yji0f0r6xcgg79177zyyqj0lp"
   },
   "stable": {
    "version": [
     4,
-    4
+    5
    ],
-   "commit": "6884dd16e4d76dedd792f0c5fed48ca8a2f11222",
-   "sha256": "10h5557sppi41pgbbjsffc9n67h8ja28skhdlklc0n6zap71m87s"
+   "commit": "98473694a33922cfdddb18b4791028e4854b53b5",
+   "sha256": "0j1lyzia3i37q6b35pd06j5bkz2yji0f0r6xcgg79177zyyqj0lp"
   }
  },
  {
@@ -70981,26 +71210,26 @@
  },
  {
   "ename": "modus-themes",
-  "commit": "1d0f3490e4b5d9b04398bc0ecd1e9a997c269d78",
-  "sha256": "1f1c9dkmrxn4ih50w3xnkl0j5n03sp8zc201h2iga1ig22rgy7h4",
-  "fetcher": "gitlab",
-  "repo": "protesilaos/modus-themes",
+  "commit": "efe3a60d8d9f467713e928b3890233c1224c3128",
+  "sha256": "1j4vp4j6z916mh0b2g5rzii0h9xnl1ambiaqvl5i8jycmwd38gg0",
+  "fetcher": "git",
+  "url": "https://git.sr.ht/~protesilaos/modus-themes",
   "unstable": {
    "version": [
-    20220325,
-    617
+    20220413,
+    1844
    ],
-   "commit": "03f7046dff86c5342af778ad3f9850af7e950aed",
-   "sha256": "1ab0s4jqav3l66zzgxpx9gr6p0s3d6rhd98jkh3i3hba7qqsjn7x"
+   "commit": "dd2b51a76f7177224202b68efdd1bec6fdc65553",
+   "sha256": "110qj8ivbr21lgfssbb6hvi0a1798aaapwclasiigj458db5z6iy"
   },
   "stable": {
    "version": [
     2,
-    2,
-    0
+    3,
+    2
    ],
-   "commit": "7b203db9e4295903792d999c40eb912b107ad30c",
-   "sha256": "14sik5hf3k2p4p6h2qrr5cknfzmksxyhng4xb2fg2cxdvxw7s1aa"
+   "commit": "6bdc035ea1d5559ec6220521d5926780539f04b9",
+   "sha256": "00c3sa663rnl2rvnjdqzghcyfbdri09xjfigyrgd5xa3y0mnpqiz"
   }
  },
  {
@@ -71334,11 +71563,11 @@
   "repo": "tarsius/moody",
   "unstable": {
    "version": [
-    20220120,
-    1155
+    20220402,
+    1624
    ],
-   "commit": "aa6666eb344947bf1eb9d14619f4249403048321",
-   "sha256": "09yyihx6cpa724z6cj2rqspajwj325ipgpmckklpgq6l4h5xnwy4"
+   "commit": "9c81859e522717f9a5c2b3ae88cf673a02bffc23",
+   "sha256": "0h2v7rsjgms71pljc8lqis3bxkjln3gs8jja8bk5ndy9d4d986jz"
   },
   "stable": {
    "version": [
@@ -71455,20 +71684,20 @@
   "repo": "tarsius/morlock",
   "unstable": {
    "version": [
-    20220223,
-    1454
+    20220329,
+    1833
    ],
-   "commit": "ca6d72900392f1940914ee38ac3ebbce89f11373",
-   "sha256": "1bb1z1ycbafzyd3rq7mdr9akjcyfyvx3p0l68akkach1yj4gk137"
+   "commit": "1fbeea5d4a5f1f236814fcecaee1d158fb50094c",
+   "sha256": "1iwm8yb46czvyp6i77w2r5c1bqh1q5i791jjsxgy1hnj03gwm6b3"
   },
   "stable": {
    "version": [
     1,
     0,
-    3
+    4
    ],
-   "commit": "ca6d72900392f1940914ee38ac3ebbce89f11373",
-   "sha256": "1bb1z1ycbafzyd3rq7mdr9akjcyfyvx3p0l68akkach1yj4gk137"
+   "commit": "6683502bdb4ad0a1c37862df10b3ebfeb8ac6391",
+   "sha256": "16bnxp066ll5rd1f2vasrdc0zhvvpf001ssn3zrdnn12g778v555"
   }
  },
  {
@@ -71637,8 +71866,8 @@
     20210306,
     1053
    ],
-   "commit": "1b950579e8a422ef3aaaa1e183db330a448f18e5",
-   "sha256": "1gay1s7kgpkml9bk6s9a2srp19g64m57q2cc6r42h89z128wgh0k"
+   "commit": "f8331d15a81fe39a8532ec537d273221e1f1d0b7",
+   "sha256": "014bh3nbmpmq1l6fx5h4y513bis91jql7mm22idgx543kmjz9mmq"
   },
   "stable": {
    "version": [
@@ -72039,16 +72268,16 @@
   "repo": "xzz53/mu4e-alert",
   "unstable": {
    "version": [
-    20220320,
-    1917
+    20220411,
+    2
    ],
    "deps": [
     "alert",
     "ht",
     "s"
    ],
-   "commit": "cfd8bf3edab29ba7babb7cbe75c67aeb15a8a386",
-   "sha256": "1wgfs61x2m9prjnmc0019km177p9ayzyhxxf8py97fckxn2hkwlz"
+   "commit": "56c58eea4fe5cd015300649d98d0314b454b0fc7",
+   "sha256": "17k981q708jgc5jbzd8fpagyqbscb395hnpzdlpnj8w0kpf38mjk"
   },
   "stable": {
    "version": [
@@ -72502,14 +72731,14 @@
   "repo": "magnars/multiple-cursors.el",
   "unstable": {
    "version": [
-    20211112,
-    2223
+    20220328,
+    1724
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "8a60fc7ef0ae6e5ca089a7c95264cd0ae83e7274",
-   "sha256": "14yayh8hmv00f27kgz5y57z035ccv94cmsgqpyl15p1vnwiq2if3"
+   "commit": "aae47aebc0ae829211fa1e923232715d8e327b36",
+   "sha256": "1rpimqf8srlvilnqi02lr7my9ccxc89gc14pzs6jdffc60gb4659"
   },
   "stable": {
    "version": [
@@ -74254,8 +74483,8 @@
    "deps": [
     "reformatter"
    ],
-   "commit": "0df268136d14f27770fa5bb3bdb991e987337cf4",
-   "sha256": "137hvv9ry2h5975v06x22bdirdn7ms0gv216wkz6y68897k7hv3p"
+   "commit": "487b8e26c1ea816894c590790978762daf2ee339",
+   "sha256": "1nqrp2jmsw21cq01xmy285nyb5rj5s5ikzi8hb981jifcdy7bdji"
   },
   "stable": {
    "version": [
@@ -74447,8 +74676,8 @@
    "deps": [
     "cl-lib"
    ],
-   "commit": "13414b7a294fa6f35bbeb535cdcab6b256e39da7",
-   "sha256": "1grc5fk7ng4d6i8fwfpm3cb2b19s9sbdjbdn8ybchk7cj45kkl24"
+   "commit": "2d7237a49ad6a9b6425e68fa4d3245cbe5a7169d",
+   "sha256": "0509b6n0sjkfpj5hhxm5cb2zxhjnaxjnjmr9dcfbkfmyx3s8gkc0"
   },
   "stable": {
    "version": [
@@ -74486,15 +74715,15 @@
   "repo": "thomp/noaa",
   "unstable": {
    "version": [
-    20210606,
-    2050
+    20220410,
+    1334
    ],
    "deps": [
     "dash",
     "request"
    ],
-   "commit": "e2a4870fd5f8e37956d9317b74317d99f17b87ad",
-   "sha256": "1djlfvnmzcjva1s4pjhr4hhmqmd30mm48933lpgy3pnwp7gq910x"
+   "commit": "bfa7b2f9abcc7a18472c6998634450c876900170",
+   "sha256": "1d6c1zad3gava05ncnqxznbcy1y3m4hcs1x9p5dbqcs2vsw5l5ln"
   }
  },
  {
@@ -74787,8 +75016,8 @@
     20220226,
     1200
    ],
-   "commit": "8ed6a172b35708428f84f30af44fa81c12852e43",
-   "sha256": "1gknm711bfyvl7mrd0an1rjlw584vrxj8j922wy60j9mrka1wmgz"
+   "commit": "97f16b26518036b2c493dd6af11d98006ca49f77",
+   "sha256": "006q9qchgzsj5w1d2k10nwcp1zaa6p8f4kmgjv0ca29avhb2qjwm"
   },
   "stable": {
    "version": [
@@ -74807,14 +75036,14 @@
   "url": "https://git.sr.ht/~tarsius/notmuch-addr",
   "unstable": {
    "version": [
-    20210615,
-    1512
+    20220402,
+    1624
    ],
    "deps": [
     "notmuch"
    ],
-   "commit": "c447ddb94b3c2a473ec1762fc083794acd6057f0",
-   "sha256": "0x6vvi3j27xi2gkgd9mf7mfprmymdhc4zvna9gn71padpaqf9v50"
+   "commit": "4fc0621106bf5d3ef66152456a22403bccdf0a4d",
+   "sha256": "0318zjp7nv02pyycllpf6zbi6ccf7yf6n0466qk3hmsb1jd2vxjl"
   },
   "stable": {
    "version": [
@@ -74926,14 +75155,14 @@
   "url": "https://git.sr.ht/~tarsius/notmuch-transient",
   "unstable": {
    "version": [
-    20210703,
-    2133
+    20220402,
+    1625
    ],
    "deps": [
     "notmuch"
    ],
-   "commit": "d43ac12e397e1f014deef6c76aaf9b187b17ba5b",
-   "sha256": "1hv3p124wg8lc9jzb8llp47q9x3c9bwy7k6zvsncb1p513n7z8di"
+   "commit": "d8994bd33d50cc70e0c0bb04588ab384f5104185",
+   "sha256": "14z6lmgq3l6q2csswk6x95h8dr2kdvm2ifzfv6n4fqyl39za8hjz"
   },
   "stable": {
    "version": [
@@ -74956,28 +75185,26 @@
   "url": "https://depp.brause.cc/nov.el.git",
   "unstable": {
    "version": [
-    20220320,
-    1009
+    20220406,
+    1747
    ],
    "deps": [
-    "dash",
     "esxml"
    ],
-   "commit": "b6ea69a83fef6c4f547da3a4551ebed2cfe436a7",
-   "sha256": "1jxqwn8ybb61y59p7302ac9ph65xlqyrk8nqmswrr2czm1px7zjb"
+   "commit": "12faf16fbbaf09aadec26dfbda5809d886248c02",
+   "sha256": "10507fdfx02wb3j7g34w4ii8rgnjbmriq63ir6x1agf38s3i9p52"
   },
   "stable": {
    "version": [
     0,
-    3,
-    4
+    4,
+    0
    ],
    "deps": [
-    "dash",
     "esxml"
    ],
-   "commit": "b3c7cc28e95fe25ce7b443e5f49e2e45360944a3",
-   "sha256": "0va9xjrq30cv5kb59a4rq5mcm83ggnv774r8spmskff3hj8012wf"
+   "commit": "12faf16fbbaf09aadec26dfbda5809d886248c02",
+   "sha256": "10507fdfx02wb3j7g34w4ii8rgnjbmriq63ir6x1agf38s3i9p52"
   }
  },
  {
@@ -75300,11 +75527,11 @@
   "repo": "enricoflor/numbex",
   "unstable": {
    "version": [
-    20220323,
-    2011
+    20220327,
+    2049
    ],
-   "commit": "c1db2846cf7448307500fec718fab7a02b179c8b",
-   "sha256": "0kssw66g4hy5xs8map2vn3vygjhawp9jl0wx7nmjaaz8vagv8zca"
+   "commit": "78a4f72e666a67486dd616b89f7318a8ae3c125b",
+   "sha256": "1f5fhwj9bm3i3rnaig3gp88lg5l0b5yq4anqid6479j7ig3g7w0i"
   }
  },
  {
@@ -75426,11 +75653,11 @@
   "repo": "TeMPOraL/nyan-mode",
   "unstable": {
    "version": [
-    20200526,
-    1054
+    20220408,
+    2334
    ],
-   "commit": "06e67ab2c490756d3eeed4a68aba7c33e508a5d5",
-   "sha256": "0d0hdjliad8afz4br38gwidph9zhmm5s09y45n95kqlazq62jfsx"
+   "commit": "09904af23adb839c6a9c1175349a1fb67f5b4370",
+   "sha256": "03xp4dvq3y3q9xyb6pm9m5gb756rvbxcqk52ind08n7prqv4w1lp"
   },
   "stable": {
    "version": [
@@ -75506,6 +75733,37 @@
    "sha256": "0z9vkssdxkikwjcb3vrby5dfcixy4lw9r2jp7g9nls6w88l184jf"
   }
  },
+ {
+  "ename": "ob-ada-spark",
+  "commit": "4f04564c778f9d404f50381c895a75f22361dae3",
+  "sha256": "0iyyhq8xvjs3a263xdmnba7gx8lzwgqbsqk64dcr2bcrpqiia9f8",
+  "fetcher": "github",
+  "repo": "rocher/ob-ada-spark",
+  "unstable": {
+   "version": [
+    20220401,
+    926
+   ],
+   "deps": [
+    "f"
+   ],
+   "commit": "1213b877bc893ac5990a20052ea2bf2d8f086260",
+   "sha256": "18v4psk9ilvbnsbdksarix7zak7pbyxbn0rfy3kv9r2p0nrw9brj"
+  },
+  "stable": {
+   "version": [
+    1,
+    2,
+    5,
+    2
+   ],
+   "deps": [
+    "f"
+   ],
+   "commit": "1213b877bc893ac5990a20052ea2bf2d8f086260",
+   "sha256": "18v4psk9ilvbnsbdksarix7zak7pbyxbn0rfy3kv9r2p0nrw9brj"
+  }
+ },
  {
   "ename": "ob-applescript",
   "commit": "23b075774be913539c3f057dcb7f24fbc05c37a4",
@@ -75573,6 +75831,21 @@
    "sha256": "0p8kbxfcrx1ib8g17g6h2i2ygy35qq992n3s2xa6ysij7wrfn4hd"
   }
  },
+ {
+  "ename": "ob-bitfield",
+  "commit": "4032df23d0f2fdab9655a386bf5645d30acf5f53",
+  "sha256": "0aiq97h595h03fv6hz276vx1aaacl6gk4yn60ncizkas3vs8sj6h",
+  "fetcher": "github",
+  "repo": "gsingh93/ob-bitfield",
+  "unstable": {
+   "version": [
+    20220401,
+    600
+   ],
+   "commit": "28e01448ee66b8b6858294cad1b7dae0b9a85e6a",
+   "sha256": "16j2f54ys401q8h4hj4qvd0z7fqwk2lnfi8995sgvs00xnx2wdzk"
+  }
+ },
  {
   "ename": "ob-blockdiag",
   "commit": "261b77a3fd07644d1c250b16857de70cc1bbf478",
@@ -75697,11 +75970,11 @@
   "repo": "TxGVNN/ob-compile",
   "unstable": {
    "version": [
-    20220320,
-    1343
+    20220413,
+    228
    ],
-   "commit": "cbfad24503491ba2bb0fff7454c339e655968c90",
-   "sha256": "01jmyvan8f5p4v8yyafyvv6j6fm01y184b3y6wxfk4c80m2zh86f"
+   "commit": "eb4fca6dc728cdc1e73d5d7ca8cad0f4cb1ad36a",
+   "sha256": "0y7pfb6q90mxh8rv0cdz4m28jb2alnwpkhhb7iyyhh0n4166da23"
   }
  },
  {
@@ -75812,6 +76085,21 @@
    "sha256": "0kx95lvkvg6h6lhs9knlp8rwi05y8y0i8w8vs7mwm378syls0qk0"
   }
  },
+ {
+  "ename": "ob-dsq",
+  "commit": "aeef41c7d1882f400d30615e9718a22445f14697",
+  "sha256": "16g99k7v1x3n3bsc92kf692xx7d4016x378m4ndhh1jpvbg2gmn0",
+  "fetcher": "github",
+  "repo": "fritzgrabo/ob-dsq",
+  "unstable": {
+   "version": [
+    20220405,
+    2219
+   ],
+   "commit": "37090235c064ba5a5e436b0b77b5442f606cf5b3",
+   "sha256": "0vpxjbri5vs560rjfgy1fy8zi0jadfa0bxj0hqdc23bjmvdg45wx"
+  }
+ },
  {
   "ename": "ob-elixir",
   "commit": "287e4758f6f1df0152d68577abd91478c4a3f4ab",
@@ -76760,6 +77048,21 @@
    "sha256": "16ans9pmzfjqdz0gi92yaah0vv6g4vmjbq3g1jqhcykin6ba8lpg"
   }
  },
+ {
+  "ename": "oblivion-theme",
+  "commit": "7d4af0029c1d935137aebebcc19eda206bf5f9ac",
+  "sha256": "0a8q63kxlxd2svz5l8sbh6yiyhd6bl8a3hz335a09w1501f23lki",
+  "fetcher": "gitlab",
+  "repo": "ideasman42/emacs-oblivion-theme",
+  "unstable": {
+   "version": [
+    20220411,
+    525
+   ],
+   "commit": "d46983d69d75d8db6284ad297b17eedc495be2eb",
+   "sha256": "1wgv1hjm7xsy4f0xgh2ndiknxxbr4scrvzvqqz530f3nxx00hwz9"
+  }
+ },
  {
   "ename": "obsidian-theme",
   "commit": "e90227252eb69d3eac81f5a6bd5e3a582d33f335",
@@ -76786,8 +77089,8 @@
     20220307,
     1315
    ],
-   "commit": "f490dbb90052516e532b7cc2f4e6bce149e1cfb3",
-   "sha256": "141rd4a80vvf4hmlnfzprjg6hzgjs6g09rpy0wzxi1jsz7f0xc9j"
+   "commit": "9324ea439a77b4f3a31e9302b97ce1812cf8f17d",
+   "sha256": "0rznnw6id09s5gvx40zgsl8dlwiinpya26pdw2w0a0bm0kf5k148"
   },
   "stable": {
    "version": [
@@ -76980,26 +77283,26 @@
   "repo": "oer/oer-reveal",
   "unstable": {
    "version": [
-    20220321,
-    1632
+    20220402,
+    1505
    ],
    "deps": [
     "org-re-reveal"
    ],
-   "commit": "8ac1829bbe3458a100ef7de1195a9714b59db98b",
-   "sha256": "0f75k0vvikvzlkd6yr7wl53lh167njfwd0hkfp8mkxfzls36rwxk"
+   "commit": "df7180a8d75dedb2fd8878843a3d3cc654be508d",
+   "sha256": "0wf02hziqxmjvcxbnl8nr6dmgw9ivmx2n1ybrqh2k75zz1rnzasc"
   },
   "stable": {
    "version": [
     4,
-    3,
+    4,
     0
    ],
    "deps": [
     "org-re-reveal"
    ],
-   "commit": "8ac1829bbe3458a100ef7de1195a9714b59db98b",
-   "sha256": "0f75k0vvikvzlkd6yr7wl53lh167njfwd0hkfp8mkxfzls36rwxk"
+   "commit": "df7180a8d75dedb2fd8878843a3d3cc654be508d",
+   "sha256": "0wf02hziqxmjvcxbnl8nr6dmgw9ivmx2n1ybrqh2k75zz1rnzasc"
   }
  },
  {
@@ -77050,15 +77353,15 @@
   "url": "https://git.sr.ht/~tarsius/ol-notmuch",
   "unstable": {
    "version": [
-    20210530,
-    2054
+    20220402,
+    1627
    ],
    "deps": [
     "notmuch",
     "org"
    ],
-   "commit": "126fb446d8fa9e54cf21103afaf506fd81273c02",
-   "sha256": "1pkb333m1rryhxf26p8661y7w9fnsaarn0qkzys1pyfj09q9rsmj"
+   "commit": "48a7245f560f2da61bfdb374d0059bea81639ddf",
+   "sha256": "17zb3hn8343mlpszdxf47kskd08lisw4ggw999m62ybji88yfxib"
   },
   "stable": {
    "version": [
@@ -77136,11 +77439,11 @@
   "repo": "rnkn/olivetti",
   "unstable": {
    "version": [
-    20211030,
-    838
+    20220330,
+    635
    ],
-   "commit": "a31ac05a161a91fe5c157930b62a6c07037982ee",
-   "sha256": "0wc0rki4zvzdxs126g5c8d92h1vfn9slfkdx831rr9d0jx93wc7s"
+   "commit": "8d287a80c5e3d72ac01b56c8afe60b01f18500b4",
+   "sha256": "0axgfpnwsi2wfr8nrzmfqkmj7y31h28sadl4yqv58m849x90gdra"
   },
   "stable": {
    "version": [
@@ -77727,11 +78030,11 @@
   "repo": "oantolin/orderless",
   "unstable": {
    "version": [
-    20220312,
-    1944
+    20220406,
+    1434
    ],
-   "commit": "f2c78c4a6059c5f892e48a3887d4368a547515ff",
-   "sha256": "1zr3pk1ifvn9j4f4n7g53q4wcd3r4zybjni8kyiil4jadmvsglfl"
+   "commit": "8f64537f556f26492fe5ee401d8d578d7d88684b",
+   "sha256": "068sqaxlig3fj7z3a5hc34mnw6g3lv9kn68ibq6yw1b4q8r82knq"
   },
   "stable": {
    "version": [
@@ -77923,14 +78226,14 @@
   "repo": "awth13/org-appear",
   "unstable": {
    "version": [
-    20220211,
-    727
+    20220405,
+    1146
    ],
    "deps": [
     "org"
    ],
-   "commit": "ffbd742267ff81ba8433177fac5d7fe22b6d68a9",
-   "sha256": "0h1689mzkcgnrnpjwlh3a9ks9vb0a8sj60nlyn9x2nkcalg6vsw4"
+   "commit": "8dd1e564153d8007ebc4bb4e14250bde84e26a34",
+   "sha256": "0aq6vqya8cj6wjgi8yjbrvkjg9if2ampyx4g6szdpmyc5mq7zgll"
   },
   "stable": {
    "version": [
@@ -77953,11 +78256,11 @@
   "repo": "bkaestner/org-arbeitszeit",
   "unstable": {
    "version": [
-    20220127,
-    754
+    20220328,
+    1951
    ],
-   "commit": "5b307ebc0db0d58ed6b94d4db30f2653b5782e41",
-   "sha256": "0dcawxni158af3jdhr22zkh39b39qvzsdk6kc5l8vjwjd37r1kks"
+   "commit": "60e6adfe457bcc4ee47e3e5805b6b40544f98ee0",
+   "sha256": "0m93d60bybw2sjw75h65y76r9aspdfpv846pwm6xvjph9v614dgy"
   }
  },
  {
@@ -78110,10 +78413,10 @@
  },
  {
   "ename": "org-board",
-  "commit": "d8063ee17586d9b1e7415f7b924239826b81ab08",
-  "sha256": "00jsrxc8f85cvrh7364n7337frdj12yknlfp28fhdgk2ph6d7bp4",
+  "commit": "92100b66bac72090515e957ab53d654829c922cf",
+  "sha256": "0rvwycaq6xsnnz2l8mnyj5vdq5bc0zj7iax0kz18lv2gr4cpx4sx",
   "fetcher": "github",
-  "repo": "scallywag/org-board",
+  "repo": "charlesroelli/org-board",
   "unstable": {
    "version": [
     20200619,
@@ -78310,14 +78613,14 @@
   "repo": "Chobbes/org-chef",
   "unstable": {
    "version": [
-    20210930,
-    1418
+    20220412,
+    1423
    ],
    "deps": [
     "org"
    ],
-   "commit": "87e9a6c4844ff32f47c8d1108ec0f087a3148a8e",
-   "sha256": "0xdfaf3shl3iij7nnshb5ryccqq70rpk0zm0d3fdwdbfa8rf7fkp"
+   "commit": "f244b33a5a42d2879b9a6f4fcfeedcefb3326b94",
+   "sha256": "19dnp8s3aplcran1byr525fc3pmvyva6lac9ba68685ga0pxc4j9"
   }
  },
  {
@@ -79262,16 +79565,16 @@
   "repo": "ahungry/org-jira",
   "unstable": {
    "version": [
-    20220225,
-    158
+    20220328,
+    407
    ],
    "deps": [
     "cl-lib",
     "dash",
     "request"
    ],
-   "commit": "96e92585ed6f510f87363be3cb10d804f67e1b52",
-   "sha256": "1n1h3xby4998hdv6j4gllznzbhh4gl2wr9bm4235n859zypq9b4l"
+   "commit": "502de6d31d0b2fd8480787461b7167d5dd3b088a",
+   "sha256": "16wm0k5sa7r12chfz96nfk2474a3wa7q7dinhc7hfl1x5c7v60zk"
   },
   "stable": {
    "version": [
@@ -79296,14 +79599,14 @@
   "repo": "bastibe/org-journal",
   "unstable": {
    "version": [
-    20220103,
-    829
+    20220408,
+    629
    ],
    "deps": [
     "org"
    ],
-   "commit": "f121450610650c63aabf13afd0d2089e05fad2e4",
-   "sha256": "0hai9m2bxwhnk3xcbcdis93spz4ncvcrhdwi8cdp1j5gsvgdxm86"
+   "commit": "839a2e19865a03bec30ef32431f981f33880a754",
+   "sha256": "0ggg9p1i016pkwa2322chpwisbllzp1vd4p3qbkzyd5mdp59gwph"
   },
   "stable": {
    "version": [
@@ -79341,21 +79644,21 @@
   "repo": "SqrtMinusOne/org-journal-tags",
   "unstable": {
    "version": [
-    20220305,
-    2019
+    20220411,
+    2018
    ],
    "deps": [
     "magit-section",
     "org-journal",
     "transient"
    ],
-   "commit": "b395f5c90aa06885aa9441217cc0abaaa53ccc11",
-   "sha256": "1kkf6sryj9xgplxpf69lz3wz1zaifarr1cwgq5if3yc1bb868ax2"
+   "commit": "1e19f7a1a815881e244c6ff42a12c56d3249c6f5",
+   "sha256": "02maqn8hpl3cmjq1bhd2pfvy8gqw00jjijfmzzdfx7wwfvgz3vb7"
   },
   "stable": {
    "version": [
     0,
-    1,
+    2,
     0
    ],
    "deps": [
@@ -79363,8 +79666,8 @@
     "org-journal",
     "transient"
    ],
-   "commit": "16e7ad11ca3ff3085f3098f492c5cfb3f6ded253",
-   "sha256": "12l0r1ayi7qwczaaa9590rqfmib8rj0f287c0s7gphmvyds078j7"
+   "commit": "66740f8615bd487097e8614ffa8caa9aab81c1eb",
+   "sha256": "1m1a8kfnz544j7xjjhpii2sj20sqfbpfzg4l4606smb6i7zszvdh"
   }
  },
  {
@@ -79437,8 +79740,8 @@
     "posframe",
     "s"
    ],
-   "commit": "d18e73dbed8ae104699295143a44356fa1029358",
-   "sha256": "0387n6z3kyqvslv395wajmbsg3p05918wn1wgm2bi4d9kjw6y3qm"
+   "commit": "832bbb9bbdee8b58170c984ead487f3ad612820c",
+   "sha256": "1m459hv1064yjg4dhif5b249rfrb70590kgdxx818w5x3va80i3l"
   }
  },
  {
@@ -79673,11 +79976,11 @@
   "repo": "minad/org-modern",
   "unstable": {
    "version": [
-    20220325,
-    1506
+    20220413,
+    2110
    ],
-   "commit": "dc19304f409259d1b258c51cedd2d362e0ff9b98",
-   "sha256": "1b0cis1n786c4lkrsi71ak2wv21mhgbfk3q2pp6qiqhddah0l1cg"
+   "commit": "8cd0d0653a962e1f9e99e9c8dc126d8615f132f0",
+   "sha256": "1844f71lzarhxyyjfpdlz3pb31rdwyj8jgjlvd434gbsm8mkchaj"
   },
   "stable": {
    "version": [
@@ -79751,14 +80054,14 @@
   "repo": "jeremy-compostella/org-msg",
   "unstable": {
    "version": [
-    20210916,
-    1114
+    20220331,
+    1707
    ],
    "deps": [
     "htmlize"
    ],
-   "commit": "77f5911b7d390a069104db20be86293506ffbff2",
-   "sha256": "08kv8639zdfr3fpzx4zpbgf40vjpa1xwkhxzz7vdpmjq19i3c28w"
+   "commit": "60e22e446325a9b3387396459d98be7c1c52579d",
+   "sha256": "077g7gvn1k6i2x4m2kd3dkrznc89f5a5pd916wsmpy703pv0aca5"
   }
  },
  {
@@ -80423,28 +80726,28 @@
   "repo": "oer/org-re-reveal",
   "unstable": {
    "version": [
-    20220315,
-    1704
+    20220402,
+    1456
    ],
    "deps": [
     "htmlize",
     "org"
    ],
-   "commit": "e5bae22b9ef63a9fcfbbaa000e087703751eaad0",
-   "sha256": "1njib0ah1913lk3ma18y8m5k8jqki17i9298cc03k7vvfw3l19wz"
+   "commit": "c787ebf93d51b63b8726df241e3e2fcda35d4ae1",
+   "sha256": "02y6qm4va43c25i7b0q3pvk888war64rrb2p9bmv5p8176dy1mjw"
   },
   "stable": {
    "version": [
     3,
-    12,
-    5
+    13,
+    0
    ],
    "deps": [
     "htmlize",
     "org"
    ],
-   "commit": "e5bae22b9ef63a9fcfbbaa000e087703751eaad0",
-   "sha256": "1njib0ah1913lk3ma18y8m5k8jqki17i9298cc03k7vvfw3l19wz"
+   "commit": "c787ebf93d51b63b8726df241e3e2fcda35d4ae1",
+   "sha256": "02y6qm4va43c25i7b0q3pvk888war64rrb2p9bmv5p8176dy1mjw"
   }
  },
  {
@@ -80599,8 +80902,8 @@
   "repo": "jkitchin/org-ref",
   "unstable": {
    "version": [
-    20220318,
-    2105
+    20220331,
+    2336
    ],
    "deps": [
     "avy",
@@ -80614,8 +80917,8 @@
     "parsebib",
     "s"
    ],
-   "commit": "ec449195438f815698241f0b01a5395221b3306e",
-   "sha256": "19hf4lp1z14gczs0d39vi8lcl67bbraz2wkimshk8fwhjc14wf4l"
+   "commit": "10ed481413a8cbc676d26e754a3e7c6ff7d44cf3",
+   "sha256": "0nwbjh5pn8p16w33jd0d4vi497aaww7368899q1hr12yjl9b6c3q"
   },
   "stable": {
    "version": [
@@ -80698,8 +81001,8 @@
     "dash",
     "org"
    ],
-   "commit": "c42078f8601b7f600135f66e75246a53c5f9975f",
-   "sha256": "1afmv6ncjbm6dalgz459lhh0rif8rlag23n05jwdv7izibwb1dm2"
+   "commit": "9ebd42b521e7adf26a35cbb17144113a83f73264",
+   "sha256": "0wjz26qmjwiz1594b4s9vycbbz7zhs52xpa0ksph92fcl21c5fp5"
   },
   "stable": {
    "version": [
@@ -80723,11 +81026,11 @@
   "repo": "brabalan/org-review",
   "unstable": {
    "version": [
-    20160907,
-    537
+    20220411,
+    1205
    ],
-   "commit": "058e75b7f28d2ad2390290fe17a63d98ef5ab763",
-   "sha256": "1j917zblg5ncls9lbvpzhqal55mx27d3kpvhzvjw2h7x47ji6iym"
+   "commit": "466f7d8f183f226f1e665cf806cb094471903d9c",
+   "sha256": "122l2n1qz5qps3jphimp1dd743ckbqcvnjdwc5zcdzp9x70yy3nh"
   }
  },
  {
@@ -80762,8 +81065,8 @@
   "repo": "org-roam/org-roam",
   "unstable": {
    "version": [
-    20220319,
-    1902
+    20220409,
+    2317
    ],
    "deps": [
     "dash",
@@ -80772,8 +81075,8 @@
     "magit-section",
     "org"
    ],
-   "commit": "d71675fb479d11da3ae597bb13bc1c96256ff0b0",
-   "sha256": "056gkk7fxla2rm8lzzig1rq8brhznciifdn0pqfxwwyvpa6sy1i5"
+   "commit": "3bb45afccb9f17758c5604e4d883c769f4fc3545",
+   "sha256": "04pdlix7wcgkfml41dy2arr2sv3z9s4g3r4ydrbash4w257q9bqq"
   },
   "stable": {
    "version": [
@@ -81426,15 +81729,15 @@
   "url": "https://repo.or.cz/org-tag-beautify.git",
   "unstable": {
    "version": [
-    20220315,
-    1159
+    20220409,
+    2310
    ],
    "deps": [
     "all-the-icons",
     "org-pretty-tags"
    ],
-   "commit": "aad66c775e3010f7af2ebd3e0914aa6a57127f1b",
-   "sha256": "01y53nh9z7y77gns28dg5s2sr672i3sb39vpflx7mhfcijkribzj"
+   "commit": "72456c2a1caa811a4cda2f7b07ba58645c3efbb8",
+   "sha256": "04lgrbgk0jsmgkla8jif6kma9328535ajrvqaiyja0r2c5d5x7ng"
   }
  },
  {
@@ -81858,20 +82161,20 @@
   "repo": "nullman/emacs-org-visibility",
   "unstable": {
    "version": [
-    20220227,
-    1536
+    20220404,
+    1502
    ],
-   "commit": "623d596ff02e54d7e090fa30c67a4d0dd4e7fe72",
-   "sha256": "0cnwrjhbp8jfsbax7v46xiq6xzcp4by73dbkkgw19bjj5mywiqc9"
+   "commit": "a3aef6573d23309f9a6f340b41fa103cca3c79a6",
+   "sha256": "0fc9zisw87kn5jp5pkac13jwai9m5jrm9xvbmsig7s2yr12ifwch"
   },
   "stable": {
    "version": [
     1,
     1,
-    4
+    5
    ],
-   "commit": "623d596ff02e54d7e090fa30c67a4d0dd4e7fe72",
-   "sha256": "0cnwrjhbp8jfsbax7v46xiq6xzcp4by73dbkkgw19bjj5mywiqc9"
+   "commit": "71b888c9c5cbabb762e83ae7b2b5b9b4e4f4283c",
+   "sha256": "0fc9zisw87kn5jp5pkac13jwai9m5jrm9xvbmsig7s2yr12ifwch"
   }
  },
  {
@@ -81935,16 +82238,16 @@
   "repo": "akhramov/org-wild-notifier.el",
   "unstable": {
    "version": [
-    20220221,
-    928
+    20220402,
+    2331
    ],
    "deps": [
     "alert",
     "async",
     "dash"
    ],
-   "commit": "860392e309e75474ae03128ce52b6592bd28027a",
-   "sha256": "1npl118j457zcsmn2b4vsx6kmz8v6k8czrqgmi2fl7aql5xhvp6j"
+   "commit": "4b1d874aafdee90815136c308f1f3bd3577971ec",
+   "sha256": "0wqcm65gisiapkx9m8zd5l6ysir2m7vk0px8adv04kjb5j937isq"
   },
   "stable": {
    "version": [
@@ -81970,30 +82273,30 @@
   "repo": "marcIhm/org-working-set",
   "unstable": {
    "version": [
-    20220228,
-    1652
+    20220407,
+    1708
    ],
    "deps": [
     "dash",
     "org",
     "s"
    ],
-   "commit": "25ddd0169eafece581bbb4919427a4d64dab8ae8",
-   "sha256": "08s9rf57yci4xla6dlkb9av9qd2nwls487vxr4zfyb932j8vdp4h"
+   "commit": "d5375818919f21910a97c4617b2a316c40272fb9",
+   "sha256": "0kdb3m36msy2hqq1mkzzdvbp5dxazv3rfgr17vhi4nm0na47wk2p"
   },
   "stable": {
    "version": [
     2,
     6,
-    1
+    2
    ],
    "deps": [
     "dash",
     "org",
     "s"
    ],
-   "commit": "25ddd0169eafece581bbb4919427a4d64dab8ae8",
-   "sha256": "08s9rf57yci4xla6dlkb9av9qd2nwls487vxr4zfyb932j8vdp4h"
+   "commit": "d5375818919f21910a97c4617b2a316c40272fb9",
+   "sha256": "0kdb3m36msy2hqq1mkzzdvbp5dxazv3rfgr17vhi4nm0na47wk2p"
   }
  },
  {
@@ -82246,8 +82549,8 @@
     "ht",
     "s"
    ],
-   "commit": "3cdd1985ec06fe42b81f3029512c7530a33f15c8",
-   "sha256": "0xg4vikw8k3kzn5vlqcf1jagalnq2xwd4wps8l37fr1iqkpr7wqb"
+   "commit": "484ec25e863a619e53d1ddd351c70541f19cc45a",
+   "sha256": "0q9ykb9lxb9lwcgy77db8c994ka1rxpaid0immj3zvpxwi2hkbld"
   },
   "stable": {
    "version": [
@@ -82305,15 +82608,15 @@
   "repo": "magit/orgit",
   "unstable": {
    "version": [
-    20220211,
-    25
+    20220402,
+    1629
    ],
    "deps": [
     "magit",
     "org"
    ],
-   "commit": "42b7f682b3e4e487ff209a44221a729921241133",
-   "sha256": "0vns8fbavfgyazlhbvwgc17w3v5iaf7ng92na2sl4lvc33rk941j"
+   "commit": "bc4168ecd241a8e2b4b30af51f671b53fe3187be",
+   "sha256": "16fyp8vd9d0c97s0vp7n8qg34dh38g5z2h4llvdrs3y51s2v5zyd"
   },
   "stable": {
    "version": [
@@ -82337,8 +82640,8 @@
   "repo": "magit/orgit-forge",
   "unstable": {
    "version": [
-    20220211,
-    26
+    20220402,
+    1632
    ],
    "deps": [
     "forge",
@@ -82346,8 +82649,8 @@
     "org",
     "orgit"
    ],
-   "commit": "36e57a0359992e02312f453b8086512e77beb150",
-   "sha256": "0mrq7mrgvj5r0bmxa4365xycfwp6m42mdqi5l5pljr5xz6k3rnc4"
+   "commit": "a2e547d152e154eda48675f172b7d78c7307315a",
+   "sha256": "0a76b4x6wl2dr9cpmv6a25prh6ip5k3h7k1sld501212qyay2khs"
   },
   "stable": {
    "version": [
@@ -82373,15 +82676,15 @@
   "repo": "tarsius/orglink",
   "unstable": {
    "version": [
-    20220101,
-    1045
+    20220402,
+    1637
    ],
    "deps": [
     "org",
     "seq"
    ],
-   "commit": "d0210403b62eaf5c68f04a313f509589f253bc12",
-   "sha256": "1619ly90vh2lla5rbw87a4n0rfal3wpbf7005jjiyv2ay88nc7l9"
+   "commit": "bb4b19f48134f43410cd9762a086da59fa338e98",
+   "sha256": "0r930pzfks9b0whbmawmgx4s6vxk8hfsz9k19lddn6rxb64c9db0"
   },
   "stable": {
    "version": [
@@ -82663,11 +82966,11 @@
   "repo": "minad/osm",
   "unstable": {
    "version": [
-    20220325,
-    2356
+    20220403,
+    904
    ],
-   "commit": "881b1c969fcf3dae5c020ce520e5a16f8f2b6f18",
-   "sha256": "06ryshf804m6npygf8546kxg1xsjsl52kgbzr147h2ay5kq90q06"
+   "commit": "ae8194e3032d8740edd7c08380ff5dbc6767fd9d",
+   "sha256": "137lc50913c3fjfsw668d2rvg58r122z722wc314f6rvdsxx7h1d"
   },
   "stable": {
    "version": [
@@ -82942,11 +83245,11 @@
   "repo": "tarsius/outline-minor-faces",
   "unstable": {
    "version": [
-    20210530,
-    1259
+    20220402,
+    1637
    ],
-   "commit": "942bd43ea7099984e9ebccf48db70af345d4b6bf",
-   "sha256": "0xnzwb1ybhq38qgd3ml18565bbagfx6yzcfndc5d4ll7bzij6jbh"
+   "commit": "d9b220eaa7e845a02fd17779f3f1820527a6ef50",
+   "sha256": "071lhipssh79kzy2lm7j2phmmsfp745yl2n95h7w5c7i9kxvc2zh"
   },
   "stable": {
    "version": [
@@ -83381,6 +83684,25 @@
    "sha256": "0drdypmgxk3238hmkqw9s3cw9wv94cyfqar5ar0bv0k69s92pxj8"
   }
  },
+ {
+  "ename": "ox-gist",
+  "commit": "d376675eec6ebaa711431b296b467385dc02d44a",
+  "sha256": "1svl5m50fcyygiljybaawz6380xkq3vlznnb4kchqbhy20020riz",
+  "fetcher": "github",
+  "repo": "punchagan/ox-gist",
+  "unstable": {
+   "version": [
+    20220410,
+    2034
+   ],
+   "deps": [
+    "gist",
+    "s"
+   ],
+   "commit": "e9f1f11af0e97fee30c2b15b56c236b1f4e1f400",
+   "sha256": "0qxbqrcqvxs2pz5and0lxpc813v68j7a7qpw4y2l2adxx4zjazzj"
+  }
+ },
  {
   "ename": "ox-haunt",
   "commit": "94b0a0a20d25dbe10333bb167d81f036b9fd03e0",
@@ -83436,25 +83758,26 @@
   "repo": "kaushalmodi/ox-hugo",
   "unstable": {
    "version": [
-    20220322,
-    137
+    20220411,
+    1555
    ],
    "deps": [
     "org"
    ],
-   "commit": "d04f41af6d128ccb9421c9bcd83b5fb12d14f440",
-   "sha256": "0qqaqykcm3pzc8a3ap4jnspn2p1034f6qhv6xyf43iqy8nhvrl03"
+   "commit": "d3d4c57444f03898e78d2ae11e97fdb94a4655c5",
+   "sha256": "0wzn9pm72bm1r9z42d7g38l0s1s5dplgmvnqppl02mx6ls1lx1rz"
   },
   "stable": {
    "version": [
     0,
-    8
+    10,
+    0
    ],
    "deps": [
     "org"
    ],
-   "commit": "9751d34e1133b89a533a978c085b0715f85db648",
-   "sha256": "11h464cyc28ld0b0zridgm4drydc1qjxbm1y24zrwlkyqqjk6yr7"
+   "commit": "ad412e0d2c8b36232abe090893cc731ffb1b8e17",
+   "sha256": "0x9hixb518bblaap0zjbp19dswv1davi4qkqz2a6a2ilvmfi47zz"
   }
  },
  {
@@ -83795,14 +84118,14 @@
   "repo": "yjwen/org-reveal",
   "unstable": {
    "version": [
-    20220216,
-    1506
+    20220410,
+    1533
    ],
    "deps": [
     "org"
    ],
-   "commit": "fed9be1f4c317c08ca2372bd45cb9d1bcf8a3f7e",
-   "sha256": "1vmkj60lmah79r62k2gigkblilkw21ciyj324iwvk6hqmaahw6km"
+   "commit": "862b41df7734f57019543f6bd82ff7dad7183358",
+   "sha256": "1009w8bp2rkqjvks97xlzbprrb1fxhcdb9fzx08ak229glvwav08"
   }
  },
  {
@@ -84285,15 +84608,15 @@
   "repo": "purcell/package-lint",
   "unstable": {
    "version": [
-    20220213,
-    1457
+    20220412,
+    1648
    ],
    "deps": [
     "cl-lib",
     "let-alist"
    ],
-   "commit": "873025ffc85b5e40ec361e953218fa09c6ebd621",
-   "sha256": "10sinzpnk41xvdb1va9vv6nnwyyryvmyrvxxwq6xska9ab580g6y"
+   "commit": "80a9d9815ab2919c992ad29ae4846443dec43a35",
+   "sha256": "0sfxpw19vi7hsr3j86wbwxfi02020z38qg1w72j8k6mm0m9m21yi"
   },
   "stable": {
    "version": [
@@ -84322,8 +84645,8 @@
    "deps": [
     "package-lint"
    ],
-   "commit": "873025ffc85b5e40ec361e953218fa09c6ebd621",
-   "sha256": "10sinzpnk41xvdb1va9vv6nnwyyryvmyrvxxwq6xska9ab580g6y"
+   "commit": "80a9d9815ab2919c992ad29ae4846443dec43a35",
+   "sha256": "0sfxpw19vi7hsr3j86wbwxfi02020z38qg1w72j8k6mm0m9m21yi"
   },
   "stable": {
    "version": [
@@ -84420,11 +84743,11 @@
   "repo": "emacscollective/packed",
   "unstable": {
    "version": [
-    20211021,
-    1753
+    20220402,
+    1638
    ],
-   "commit": "51f22a68e23b87626d162c58a0afbc21ad22f210",
-   "sha256": "1gpv2vaci0m48fzn0sy7iwl1mnkkqc30bf05jjrqlpn9kpbjyf1p"
+   "commit": "1e2d1a96a2105fec7c1e95d3484790da45fbdf36",
+   "sha256": "0ph97hkbvv1hdf6g7mjxgqahj1z8zwhiha1kjw2dj0g0ymwh6iwm"
   },
   "stable": {
    "version": [
@@ -84506,8 +84829,8 @@
     20210104,
     2224
    ],
-   "commit": "28783cd6b86b3cd41e51e6b2486173e2485a76cc",
-   "sha256": "0c9971l4xz2qm6pskad9fga6rcz72lyr2jfzwjxwhqx1v7ss46bc"
+   "commit": "cc283621c64e4f1133a63e0945658a4abecf42ef",
+   "sha256": "1rivzf1brs45sh4pcdc0cyx0kads0pfqsz62csh4njs9mhxlxp2k"
   },
   "stable": {
    "version": [
@@ -84559,8 +84882,8 @@
   "repo": "r0man/paimon.el",
   "unstable": {
    "version": [
-    20220325,
-    1032
+    20220326,
+    2051
    ],
    "deps": [
     "aio",
@@ -84572,14 +84895,14 @@
     "request",
     "transient"
    ],
-   "commit": "8e28efe96a171b04b1fd83f763ca26e939dd44ed",
-   "sha256": "1d3bcy1wb7wsw6qqihwdy835z32pibz9d8ia8xcarzcg5c983is8"
+   "commit": "01675ff30ce0f29ad81f9275b4fc0797c0a7073f",
+   "sha256": "0kpn9i8dd1ij5fx8h9ycilfhz9ik2kaw5dq2xn4j5jifqrfbl268"
   },
   "stable": {
    "version": [
     0,
     1,
-    3
+    5
    ],
    "deps": [
     "aio",
@@ -84591,8 +84914,8 @@
     "request",
     "transient"
    ],
-   "commit": "b29ccfcedefd03cc05d98cd06a5935ecf4bd6917",
-   "sha256": "1wd1z2l0jyx20y2h95w6ybjabjn613m09gmrp6bj13ry4355sfvs"
+   "commit": "01675ff30ce0f29ad81f9275b4fc0797c0a7073f",
+   "sha256": "0kpn9i8dd1ij5fx8h9ycilfhz9ik2kaw5dq2xn4j5jifqrfbl268"
   }
  },
  {
@@ -84993,11 +85316,11 @@
   "repo": "tarsius/paren-face",
   "unstable": {
    "version": [
-    20220129,
-    2216
+    20220402,
+    1639
    ],
-   "commit": "4f6ad761a7d508bb6b3e6539559929d2706caa10",
-   "sha256": "13d8psgd2j3vqmgwwf62gwyq7h6qlj8rrs31fxwjqmzzdblwqy1y"
+   "commit": "1e66895083bd9e6d918450b1cd8be61a19bfc67f",
+   "sha256": "0aqs201b30i6zlk4v90m03g99hzbiyw9b6c4wd31z51x5h9prvxa"
   },
   "stable": {
    "version": [
@@ -85109,8 +85432,8 @@
    "deps": [
     "s"
    ],
-   "commit": "c6330d9fc28fe92c83415c2a56e675a6e04841fa",
-   "sha256": "1bgpbc38f37ja6xsny7q28wwvg0m6hs34zgqk3q39zadq595q6iy"
+   "commit": "dbeb8f474b3cf2dfc13a38a2edef2c2c242621ae",
+   "sha256": "0y9cl85f55p8y47j9vmgw10vj9vvx8wv7anipr16lvccdjhl77hc"
   },
   "stable": {
    "version": [
@@ -85186,11 +85509,11 @@
   "repo": "clojure-emacs/parseclj",
   "unstable": {
    "version": [
-    20220313,
-    1649
+    20220328,
+    558
    ],
-   "commit": "f32c041f2b301e790429fd16677c8cab11645702",
-   "sha256": "1i3xrhfhdjadq6qyn492r37ayd88cna1yih87b9n3iky1ziryljj"
+   "commit": "b04eae67384c1d8181edf318fd62d422a8220724",
+   "sha256": "10vavzmhwh0bh10sp4zkhjp17cxpy8whnaxmk7icc543r7z1vyzd"
   },
   "stable": {
    "version": [
@@ -86304,14 +86627,14 @@
   "repo": "nex3/perspective-el",
   "unstable": {
    "version": [
-    20220320,
-    437
+    20220412,
+    547
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "d3afc52ed098b713b6607943bd1ee0ef899db267",
-   "sha256": "0bbpmrjyz0zfgbfhf340axnx93ln39ml58frpqiiablz9n1xvj0j"
+   "commit": "9f898cadc43c2c2e947d72636af30f028e2b925f",
+   "sha256": "0ay7h3gr1qf01im17jn1jpj82lyd5mw0ynryq4l21mjxbsb9vvmf"
   },
   "stable": {
    "version": [
@@ -86802,8 +87125,8 @@
     20220120,
     1959
    ],
-   "commit": "5f26bec865ee159dc30d3922f17bc42adfcfed50",
-   "sha256": "0132az773sk6w1wdz4a1wxmxy5w69x4h2jrgd67h94k845nyl348"
+   "commit": "f8cbf368c803cbcc8ca2468f98a37cf915673c1c",
+   "sha256": "0avlzya8b2lg190y6kkinh7s6rizhr5m6c150zfq7dp9djc4p62r"
   },
   "stable": {
    "version": [
@@ -88851,11 +89174,11 @@
   "repo": "karthink/popper",
   "unstable": {
    "version": [
-    20220309,
-    457
+    20220406,
+    336
    ],
-   "commit": "60297066e31e012b8087b1b7818febd73e02d2cf",
-   "sha256": "1ivj61hjg5gqlivb04ynnk2mry8bac9mmf9f473naplzwnd741p1"
+   "commit": "6599c9b5a12b411c6cf1536bf200ae233fa24389",
+   "sha256": "0k306s29qj8dxgjzv24lxz3xnykra99h2gv76802snlyjbnzc50y"
   },
   "stable": {
    "version": [
@@ -88877,8 +89200,8 @@
     20211231,
     1823
    ],
-   "commit": "e112ef1cc6c86151ea97a0bad49026fbbacc768c",
-   "sha256": "1iwq7p7f1xpiwzlizqqm2jzf2ly0cgaj8zskjrya0lymfz8rw7dx"
+   "commit": "0a4a906ef747948eb6ee5521b47607970a7f3044",
+   "sha256": "1r9gvgdgp8bl4i56jway2rw9r2sv4dz48mxsl1xli49xrp41k1lg"
   },
   "stable": {
    "version": [
@@ -89021,8 +89344,8 @@
     20210215,
     1849
    ],
-   "commit": "8f90c6faeecd77c88883cafc03c37a5cce4b1982",
-   "sha256": "0zs4z22ib34jg1lblqr5b0gdywb88fp769dk2x53s6sq1gi7cvkp"
+   "commit": "76b8b427cc1bbb5aeaa2dc20cfa0443b89efab43",
+   "sha256": "0p00q4ffdxzb9i0dcnafaby6wzh3q1vdbxq8ysprb62mdz8lmpi6"
   },
   "stable": {
    "version": [
@@ -89262,11 +89585,11 @@
   "repo": "jschaf/powershell.el",
   "unstable": {
    "version": [
-    20220103,
-    925
+    20220402,
+    643
    ],
-   "commit": "ce1f0ae0b2e41cd0934a9dfbf2ff016b1d14e9c0",
-   "sha256": "111aqj1858ykimwdp2kh2j599n3rzz0nnv0sq424jn8dypx0fcvr"
+   "commit": "77b27faf8a292f1dc9f54c872241dc53b6791bf1",
+   "sha256": "0i66gq5pzgnh4x2y05vsd54cnb8v3adp7gxljwzzljm2jpwmb8hn"
   }
  },
  {
@@ -89352,8 +89675,8 @@
   "repo": "blahgeek/emacs-pr-review",
   "unstable": {
    "version": [
-    20220213,
-    1524
+    20220412,
+    440
    ],
    "deps": [
     "ghub",
@@ -89361,8 +89684,8 @@
     "magit-section",
     "markdown-mode"
    ],
-   "commit": "5c44b06e314a43a30de8323cae75b1e87594f991",
-   "sha256": "1f2lrwbb85i31vcjin9b0gi89m2zn9w2npwi1sqp0bjd0ndimwp5"
+   "commit": "cfc5643c4ab66f17a31d82418465ae434486d8db",
+   "sha256": "0gf5s7f4906qypy3imaqh7zy24xd1ijz57rh72vdvjd33n4x857f"
   }
  },
  {
@@ -89396,28 +89719,28 @@
   "repo": "LaurenceWarne/prefab.el",
   "unstable": {
    "version": [
-    20220314,
-    2005
+    20220403,
+    1026
    ],
    "deps": [
     "f",
     "transient"
    ],
-   "commit": "4d9cac415a4ee86bb5793ce18a350a30f562c2fd",
-   "sha256": "0f4cm5kvsa14yl93vw750ll51vf1g4b04vl6zivq1nzrb8gjj6zr"
+   "commit": "ffcf9c640c8c458a58b752ef2608e07a929a1104",
+   "sha256": "119gbadnzgxhrw5y5swyzkm5268wjpjnxfy21ybsxw8dj2rsvvzj"
   },
   "stable": {
    "version": [
     0,
     1,
-    0
+    1
    ],
    "deps": [
     "f",
     "transient"
    ],
-   "commit": "70c20db8423e39e9889222531ba52715c6d5ce87",
-   "sha256": "1f4qikrs9zdnnr6f1a5vwb0f9kqn1b7fb5n5n9r14h1wc6pn6y48"
+   "commit": "e4775959e5410a24f84fa2855b9709fb65fc89b3",
+   "sha256": "0c6kr1m28gf8yvn9rcbdrrwmyfma3c27l3iy8jhsd8rm6girm102"
   }
  },
  {
@@ -89558,14 +89881,14 @@
   "repo": "jjuliano/prettier-rc-emacs",
   "unstable": {
    "version": [
-    20220321,
-    1516
+    20220330,
+    145
    ],
    "deps": [
     "prettier-js"
    ],
-   "commit": "f2aa1a7469d62a11479a3abb826c8fb96dd00082",
-   "sha256": "1rlfh2c680nl2bbv82mp4y6k6cp7qwp2axi0v998zb62ymw6p1bv"
+   "commit": "99e40a9783299e41911f6b37156626d53e43809e",
+   "sha256": "0qbjrrmkm1qnmmki80didis903dmc60aacxh773xlvglyxlvgyxn"
   },
   "stable": {
    "version": [
@@ -89785,6 +90108,30 @@
    "sha256": "0zng64f5vwnpkf9fk59yv1ndc646q608a6awr1y9qk0mhzbfzhqm"
   }
  },
+ {
+  "ename": "private-comments-mode",
+  "commit": "ee5f195654dbb1b55ab1a31f39e497a85bf23639",
+  "sha256": "0ncmka1r5p79amiy9pkikcvnxwzfm9blkr6jm8nd6fm41mp12ld9",
+  "fetcher": "github",
+  "repo": "masukomi/private-comments-mode",
+  "unstable": {
+   "version": [
+    20220330,
+    1316
+   ],
+   "commit": "57eb1ba3812e44344b7d5336c3a3ad14a28e4f9e",
+   "sha256": "0m5qksmzbjwzv10n7hb3v8sa6zab4kp2w7ayv2g7fc94cm1aljz2"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    0
+   ],
+   "commit": "9d7a650278749cdbcc2564b54b15d66be8213efc",
+   "sha256": "0mzrrk1j07arc126h70v9plib32gnfr0haavf2qb219rh6hrljzg"
+  }
+ },
  {
   "ename": "private-diary",
   "commit": "ef39950941c522e64ea991c9eeecfb5f6f18f6a2",
@@ -90009,8 +90356,8 @@
     20210715,
     1213
    ],
-   "commit": "7bd4d77808e15bc3845b0ab2421bb31c20e981cc",
-   "sha256": "16ybwsqlw5j92bynm9x56s351y4mh2s51ycbcfcl3460b9adqsxl"
+   "commit": "7ec546f2fb96b8220a7967f248d0d6df7c55b9c8",
+   "sha256": "1wvavcdlikw33r7vs2fr7f6a5i96fmcf3y546f39dh1xbw1qyz7i"
   },
   "stable": {
    "version": [
@@ -90151,11 +90498,11 @@
   "repo": "fritzgrabo/project-tab-groups",
   "unstable": {
    "version": [
-    20211018,
-    2252
+    20220331,
+    918
    ],
-   "commit": "f0a6c93c2cefdb781b6f1ef6628aff54aac35e7d",
-   "sha256": "1y8xzabh7n7p4g0b2zhv4z9n771skr1fpxfwlm0lia1g4c37rsyh"
+   "commit": "837267a23fa57199599b96af94c2db2e80a859d3",
+   "sha256": "1yrypgykgvvfq0qpkv4arc766r5kq1cidpmkk6ymlj376rviivvf"
   }
  },
  {
@@ -90166,11 +90513,11 @@
   "repo": "bbatsov/projectile",
   "unstable": {
    "version": [
-    20220313,
-    1334
+    20220402,
+    624
    ],
-   "commit": "20df208385ce7b80207602c9931e31094eca85fb",
-   "sha256": "15nnmnapyclk6v69l2l0vhy5k5x682l0kj9nj454nmdqqh4lmkwy"
+   "commit": "defce6e6bb504bdfab1e091550e2f709310327b9",
+   "sha256": "1qxns4s8wf02aiwp8hwcbqqydyldvj0ssh6rdbyi3fkq87fajcp6"
   },
   "stable": {
    "version": [
@@ -90240,8 +90587,8 @@
   "repo": "asok/projectile-rails",
   "unstable": {
    "version": [
-    20210810,
-    1303
+    20220403,
+    1621
    ],
    "deps": [
     "dash",
@@ -90251,8 +90598,8 @@
     "projectile",
     "rake"
    ],
-   "commit": "30828afbfa7b0e07970e3e668e975e7916b824c4",
-   "sha256": "1m1n1rvna9qhq3dl4sd90lnkzvk7vaz2832r3zhfyg6l5d7dybh6"
+   "commit": "2a0107e83d8320507e288c853e0762bec110cd15",
+   "sha256": "1vihbp5phm1mkhjlr7vdlvpz6cm7664sgwkxp8dif2h3q9ggrzla"
   },
   "stable": {
    "version": [
@@ -90572,11 +90919,11 @@
   "repo": "ProofGeneral/PG",
   "unstable": {
    "version": [
-    20220310,
-    2253
+    20220329,
+    655
    ],
-   "commit": "f34a4938399e6b863f14315ba5eeefb5ce047c50",
-   "sha256": "1cgnjpxjrdwf1sk8a7b76gsdvlsl8p0cwb4yhizvafm5p4276v5s"
+   "commit": "a894bcc5f915f1c76a2a83c12c12ea3497542426",
+   "sha256": "0s3glxi0382xhs6asv7ajrs3qzfj27qd8j4szdn8a8pmskl3c81m"
   }
  },
  {
@@ -90671,17 +91018,19 @@
     20220303,
     1716
    ],
-   "commit": "b5a35bcc7e4cc4ff00eb105449b300fca3a8b0d2",
-   "sha256": "1gydvww2n64gsa2nyi5150jwsgxg0mdpxr3h9kpzdd4rqxab07z7"
+   "commit": "eb27c201f121b02c990c3665edce5171a8c70192",
+   "sha256": "1ccp9gj2h8snm9y8hkmii8yy4xr4as2ymjzxnnk9mpw84jqbf0r8"
   },
   "stable": {
    "version": [
     3,
     20,
-    0
+    1,
+    -1,
+    1
    ],
-   "commit": "bc799d78f81115940eec953e2937245c70e3e6e4",
-   "sha256": "0qnr8dp0cc2sfhacgjws1kc3s5c1xvbcrn5pi83p0axj0kdhjdbm"
+   "commit": "7db4eca77f2b03f93632edca5825f33ab65590e7",
+   "sha256": "00nykcx2xkvsvlj92vr6gnh04mpifh5cwynnqihgnh7lrgxlm2b7"
   }
  },
  {
@@ -91083,11 +91432,11 @@
   "repo": "AmaiKinono/puni",
   "unstable": {
    "version": [
-    20220204,
-    1645
+    20220405,
+    1808
    ],
-   "commit": "e6681214afc6b5ae06e4813492633bb4ad9b2b1b",
-   "sha256": "0jqii5ijbnppayawrl27b22accpxayf5i4h15zx1s0wpb77km0s8"
+   "commit": "bb9b1e271b51b3dfae984da15f0e40f5be5b2473",
+   "sha256": "1m581adq9pp6q22n2dfazzmnlyb375ggk4f0ihpccrwccf2kzdk3"
   }
  },
  {
@@ -91145,8 +91494,8 @@
     20210109,
     244
    ],
-   "commit": "0acd1af446424ba855153161fe07a20f67dc0a89",
-   "sha256": "0rxdsmx8826az4blhnnvqrx7bjky9hwph6gkyrh33sck26xhh3g5"
+   "commit": "9c37067e611b5253a095f03245c247aa97bd7614",
+   "sha256": "03kxds61qzn5f8ffz4mdcsck8nlnp4z87h1wm4l4560qkcx2p95y"
   }
  },
  {
@@ -91577,15 +91926,15 @@
   "repo": "tumashu/pyim",
   "unstable": {
    "version": [
-    20220130,
-    722
+    20220411,
+    238
    ],
    "deps": [
     "async",
     "xr"
    ],
-   "commit": "028e443527166e8cd6ecc903e635fbe89aca9c91",
-   "sha256": "1qpskp8jqxwfbg274lkl95fmilygzxqpy2i7vv0vdl7pdknvbkgk"
+   "commit": "01d6c038b87ddf61cb60e77e7b43e398b9f780b5",
+   "sha256": "126hdpng1zi0x63l4mlc468hpfqcwpk6l4yz7x6gsdy2v6ib4zrg"
   },
   "stable": {
    "version": [
@@ -91762,17 +92111,17 @@
     20210411,
     1931
    ],
-   "commit": "556304eb1e54c67940d0f9d0497ffa368b50a22a",
-   "sha256": "0j6vwjw83wyhalwzic94pimjvjwsxyyz6mh6zsic44hc80ycnrj0"
+   "commit": "01676aea6042da07bf52a35b5bf82cc55865d13a",
+   "sha256": "183ijnn4502m4aa86d72dy5rnxj6qngszqnp5v7y70nds8f2pcid"
   },
   "stable": {
    "version": [
     2,
     13,
-    1
+    5
    ],
-   "commit": "0e1ca11ac65cbe5a65437518fca1e25f1ad0e48e",
-   "sha256": "049mfnlwan1qq0awnxriw29v285ly4d3r8a8xgxhzpwg3k2z3sdn"
+   "commit": "95cbd2bd14576cb5d9eade4798e73e8601c884de",
+   "sha256": "0kwkv2qbdr4k9ah2h09g3nrdwi7ky4k53hrqf4s3g89dcnz7s7ql"
   }
  },
  {
@@ -92110,11 +92459,11 @@
   "repo": "python-mode-devs/python-mode",
   "unstable": {
    "version": [
-    20220315,
-    1118
+    20220408,
+    1906
    ],
-   "commit": "29c6815c585c200eda2541b678e499d06c3e14d2",
-   "sha256": "1b146lq5hwr76fl1abg189xsjdvz8ggaas18n8d3yx4zvjskiqs9"
+   "commit": "ee956c6a6c5aacf3cc32479eed9f84ccc5aec7dd",
+   "sha256": "1gdff63rn5aiwxkaxr5bqgs4zda3qd84bc1bqd40wjdfmhzr41if"
   },
   "stable": {
    "version": [
@@ -92134,8 +92483,8 @@
   "repo": "wbolster/emacs-python-pytest",
   "unstable": {
    "version": [
-    20211215,
-    1101
+    20220404,
+    1635
    ],
    "deps": [
     "dash",
@@ -92143,8 +92492,8 @@
     "s",
     "transient"
    ],
-   "commit": "ea53891a219659d9339220d5db50a8c525f199af",
-   "sha256": "176c4banbgd474iw49cw17wbvncr13xwgqjsfpvvakd0awpyvzw1"
+   "commit": "08df2134393d47887a6e411d45b86e137cfcd28a",
+   "sha256": "1vw8yd0vpm53avdr9mjcs5ck4axhmkqypy32xmn4h3qzyc121cha"
   },
   "stable": {
    "version": [
@@ -92305,11 +92654,11 @@
   "repo": "psaris/q-mode",
   "unstable": {
    "version": [
-    20220123,
-    1721
+    20220306,
+    1629
    ],
-   "commit": "0bc3cdb32636278b1dc0bcc55741b147441347f6",
-   "sha256": "0dyf35fhm2wzq6p2wcgdhf81y4rs92j5np7jvrwp9ic9xzw51cx5"
+   "commit": "3eac36d23131088e32057716a3241407fa8dc041",
+   "sha256": "1wlgkyh8ci03448n5fm0p4z7jkhbrvrd3s8rbxvbdbl6ll1d9x15"
   }
  },
  {
@@ -92420,8 +92769,8 @@
   "repo": "quarto-dev/quarto-emacs",
   "unstable": {
    "version": [
-    20220306,
-    2243
+    20220405,
+    1556
    ],
    "deps": [
     "markdown-mode",
@@ -92429,8 +92778,8 @@
     "polymode",
     "request"
    ],
-   "commit": "9250975a4602d7a78efa2b0e477088aa2df5659c",
-   "sha256": "0n0cqcfmq9d36vdqa47scpny8hpdr975ykw01nf7924zacwgnjfb"
+   "commit": "2a199735866dc34126a061c6f2990378b381e687",
+   "sha256": "0bdigc8d2b9g2dgdcalf5f0a7hh56sji7k78vv23ikdydmag5bi1"
   }
  },
  {
@@ -92494,8 +92843,8 @@
     "leaf",
     "quelpa"
    ],
-   "commit": "1fb156302a4b14ee003720b7dbac5f3041345842",
-   "sha256": "18cy7kjhi6jcixnbl3vvmszrbkh04cbpkjk8ls1m6apvc0l0g9ll"
+   "commit": "82f6fa34f0b4747fe535bed56e67a66812195e97",
+   "sha256": "0xg3s0l8a1gysbmvbazwa54pp1d4wdfm66bnxkswrsfdr2zwfrwf"
   },
   "stable": {
    "version": [
@@ -92633,8 +92982,8 @@
     20210904,
     1553
    ],
-   "commit": "c680f5137c49e352ff3779f9c82a3f1bd4a2d9b6",
-   "sha256": "1jjvjdig87krjmnwlxmlal56ks0nx4pgwrb5836srkd3aqlir90b"
+   "commit": "66f44ba79ed098ae07dc7a9ef445cc8c3687a119",
+   "sha256": "06sd5hx86higqhk3jvmbpw1j3n7jmd9550h81hhkpxhk629w1nkr"
   },
   "stable": {
    "version": [
@@ -92792,11 +93141,11 @@
   "repo": "greghendershott/racket-mode",
   "unstable": {
    "version": [
-    20220325,
-    1342
+    20220406,
+    1330
    ],
-   "commit": "c1774ad168bd0857cf695ad39ae4d61cd668f6d9",
-   "sha256": "1rksxymhadsj6zikhbn68j9iq0b01m9ajdddkk4kbaczh35vwyx5"
+   "commit": "e7efbb52fdf2219532230a199153d8a33889c26f",
+   "sha256": "10d089fvbdxlkqy8hhl42ljsj89j5vzrzckw0vs0im55a8vrih9r"
   }
  },
  {
@@ -93796,20 +94145,20 @@
   "repo": "xendk/reaper",
   "unstable": {
    "version": [
-    20220211,
-    1223
+    20220413,
+    2343
    ],
-   "commit": "d073fa8d00411af58fced861b7236aaa23b0692d",
-   "sha256": "0qg81yasilwk15jpxm0177slh9byihni9kc217m44pn0fxgpnsmi"
+   "commit": "b5c03fc4c2104b1ae661327a0e72d5ce02ee5584",
+   "sha256": "17gn1nlzmflhc6hnpckdkxlm9l2m9mbfadcgm9n0i20i8gp88f76"
   },
   "stable": {
    "version": [
     1,
-    2,
-    1
+    3,
+    0
    ],
-   "commit": "d30397ffccc91b633bc0bdca9d3d1a340981009b",
-   "sha256": "0i46fkhrd14x21grqrmf9avkqxm81dsmrisndwmvkxk6jy5i6dd6"
+   "commit": "5a69cc206c8719bde897394376555bb74e77b915",
+   "sha256": "0c0a0mvhs0cx2lq3rkimxagyc33gn8ha1vb3p3py6h466lmyqbh4"
   }
  },
  {
@@ -94101,11 +94450,11 @@
   "repo": "minad/recursion-indicator",
   "unstable": {
    "version": [
-    20220224,
-    1333
+    20220403,
+    1812
    ],
-   "commit": "e9bca04318fef45badd487cda002ff9617429f6b",
-   "sha256": "0cjn61dn67vxz3495h7klszqwkjv17bmlfv01adj8d2cibc5wqi3"
+   "commit": "63d946c5cb11b81184151f1385efed325f6cac2d",
+   "sha256": "1p0m1fklflvfd78p506js2i687fxv061j8n959wiiv6avm41nccp"
   },
   "stable": {
    "version": [
@@ -94334,8 +94683,8 @@
     20210831,
     1405
    ],
-   "commit": "b57f5d480003ab7b0880e0059dcc51747fb2e088",
-   "sha256": "16ajp4p26aaswxcxpqgh43p3dk699gab1xc3l3aj7x1sjf3ag3zq"
+   "commit": "452a99b556ebf1953f92fe3e16c20d10d1fed466",
+   "sha256": "1brdpwnjl46hzlbyhkizy73p9vvfqyydi140rbmxap29y9iyzi1d"
   },
   "stable": {
    "version": [
@@ -94928,8 +95277,8 @@
     20210902,
     2140
    ],
-   "commit": "9c32dc6fcd05c72177ec1659c33f3b834233b890",
-   "sha256": "0vpxk1hmic9r1z7z2yxh1pff2m7zlvrh3j27bdcc0q3xnbzkmh7m"
+   "commit": "350d717f5c2564817179c4b6b1c615b10fd062e8",
+   "sha256": "1068ypgnlza1y8zpzpr1fayda72bxcfcy9ikmhrpkzhpvznqr2x4"
   }
  },
  {
@@ -95101,8 +95450,8 @@
     "f",
     "s"
    ],
-   "commit": "4ff5fd1660eabaccca1fdbec8bdfbe0ad84eeb6a",
-   "sha256": "18c5gg6cgxg6dijrc6ijiw0mkxfkyb6pw3dd8vzipz17pszf2bjf"
+   "commit": "e01c36223728bb5d0293a7312f047d83e4ba64ae",
+   "sha256": "1iy13vkn0lhj4hxi925vhbqh1cvcdwfc9yic5khb52qwqsb0ycyw"
   },
   "stable": {
    "version": [
@@ -95304,11 +95653,11 @@
   "repo": "ROCKTAKEY/rhq",
   "unstable": {
    "version": [
-    20220308,
-    1254
+    20220329,
+    1027
    ],
-   "commit": "9cd8c2d61c3b8d4c92542a8c7f7493f61a850dc0",
-   "sha256": "0pj9900jmlid6ygwv5r8nnz1j4axcspyk73hl2vi1xvlna93yxdr"
+   "commit": "46a3108436cc4a2c5343b010f2086088d7b9682b",
+   "sha256": "1swc4i5fb1b7khwk01n0hyz4k473mxfigihqca1b8xfi8vsa3bvy"
   },
   "stable": {
    "version": [
@@ -95916,15 +96265,15 @@
   "repo": "pezra/rspec-mode",
   "unstable": {
    "version": [
-    20220203,
-    211
+    20220401,
+    306
    ],
    "deps": [
     "cl-lib",
     "ruby-mode"
    ],
-   "commit": "4215ff1f2d1cee24a144ff08297276dc7b971c25",
-   "sha256": "11bada87rji78pw0d3l9g70vz2i1cvdlwxl4ixxcyc6whlfbff3f"
+   "commit": "a54ac64097b6ccc6acc52a8b077ceb63766fc4d1",
+   "sha256": "0s512jgd62rh0x5x24jzkmnw7hs6m1s1bcys41hr1vv27i0j2zvh"
   },
   "stable": {
    "version": [
@@ -97106,8 +97455,8 @@
     20200830,
     301
    ],
-   "commit": "e34e756d264800b701c07414ceffd9dd768cdf84",
-   "sha256": "0v6njsp1g7m0qjss4rhmbnrg8yccxyk7dy477cbpdijxw3fdi2yv"
+   "commit": "e62afcf5d524638aaf5014fbd32ff8ddeac9e29d",
+   "sha256": "1m2mraic2xkrmgs3swyjlgnwb3jxryzw1kvl317nrdd13vlnndk9"
   }
  },
  {
@@ -97575,20 +97924,20 @@
   "repo": "t-e-r-m/sculpture-themes",
   "unstable": {
    "version": [
-    20220311,
-    2122
+    20220406,
+    2330
    ],
-   "commit": "407cbed4145af8feb5232b1161a5f79b6a9878fb",
-   "sha256": "0x15fwrc53z1g517jrqyjdd8diil8sjdp9qhbhnbm2nsp97f07yk"
+   "commit": "a21871b75cc7cb575ceb43640d039307fbb412e1",
+   "sha256": "0ki45bvc93p76mxpsm5pyknqgf67xz6c122yssps1hcxhdazij5v"
   },
   "stable": {
    "version": [
     1,
-    3,
-    0
+    4,
+    3
    ],
-   "commit": "07d74b29908447ff33365c23686682066549d671",
-   "sha256": "1azfr5np6m2zg7r3ga172mls3x64gb3m57lcfzwxgb9l8pmjy3an"
+   "commit": "a21871b75cc7cb575ceb43640d039307fbb412e1",
+   "sha256": "0ki45bvc93p76mxpsm5pyknqgf67xz6c122yssps1hcxhdazij5v"
   }
  },
  {
@@ -97665,8 +98014,8 @@
     "dash",
     "f"
    ],
-   "commit": "09ae519ce825affeb6a033dac81bf7af946127ad",
-   "sha256": "1gprpjnm7r2faj53qcnch7s05s4jjrsh94hiji50kdi3lrwf2rs3"
+   "commit": "a144b16ba107f26f497b65da70b306a802b1d6d4",
+   "sha256": "0542l0pbmiap01an8nhnzvpdbscn244l66bblkfikc5f6rh6s7fy"
   },
   "stable": {
    "version": [
@@ -98111,15 +98460,15 @@
   "repo": "twlz0ne/separedit.el",
   "unstable": {
    "version": [
-    20220226,
-    1344
+    20220315,
+    1610
    ],
    "deps": [
     "dash",
     "edit-indirect"
    ],
-   "commit": "a33a04479fc1d4fa0ee618833965ce9914b9c1f4",
-   "sha256": "1llvhm9kwv67rng7zd91j5cfx34aklx64drs3hrm5nlxpjass7sm"
+   "commit": "c3c493a700a9bf8078d65b23b9ae1aad3774b8d9",
+   "sha256": "0dri9i2x62xy2zbgws719ivx9l39pjq01bxpnjzs9n69zx9il9ff"
   },
   "stable": {
    "version": [
@@ -98604,6 +98953,21 @@
    "sha256": "11g9lsgakq8nf689k49p9l536ffi62g3bh11mh9ix1l058xamqw2"
   }
  },
+ {
+  "ename": "shanty-themes",
+  "commit": "202aaca417d9e7a5a473fe4e448b13fa4ca3a444",
+  "sha256": "004dgk5nqrv222jvln5mpv85asxr7khif0g1sgx2qbzq859am983",
+  "fetcher": "github",
+  "repo": "qhga/shanty-themes",
+  "unstable": {
+   "version": [
+    20220405,
+    1126
+   ],
+   "commit": "55b6a2653e43187559ff8b5103bcb9dc54e68ab6",
+   "sha256": "0c11jkzalm714q0qj0rcbk946i2v4gxh73n22k7q63afqdk9sizw"
+  }
+ },
  {
   "ename": "share2computer",
   "commit": "47647167cc7b9d7ad0a2fc4785849f69dc07d6cb",
@@ -98790,20 +99154,20 @@
   "repo": "redguardtoo/shellcop",
   "unstable": {
    "version": [
-    20211118,
-    1229
+    20220409,
+    620
    ],
-   "commit": "c97a80b58337f7ac257cace4a3fbed86f7fe8456",
-   "sha256": "0spivhcsnjjpc1x51nqy7ax57661ssq46sf7x9z1l3v8paxgaqxs"
+   "commit": "f6060cc292d0143c925252b27d5db21de03ce7f0",
+   "sha256": "0gqrmfxg1wd42pp071ax66kv9vfy88wgfp7hpvsq6ba3mrvqah4w"
   },
   "stable": {
    "version": [
     0,
     0,
-    7
+    8
    ],
-   "commit": "8213452241244b797f84e936e6ccd18b6dec3de5",
-   "sha256": "01kvxvwq1v87125arv7lpmlcbjf84pqcyyxm3lfhvzka25d5ibga"
+   "commit": "f6060cc292d0143c925252b27d5db21de03ce7f0",
+   "sha256": "0gqrmfxg1wd42pp071ax66kv9vfy88wgfp7hpvsq6ba3mrvqah4w"
   }
  },
  {
@@ -98937,8 +99301,8 @@
    "deps": [
     "reformatter"
    ],
-   "commit": "8496b0df2209cf6792c5197b924dd55807f0cffd",
-   "sha256": "1sb9zdig0ypr3c0dmm26cysc6dsij5vxf3zypqpjdh77si5asx24"
+   "commit": "ceb1ed4df3d7e198e4c5af0c2fd44c4d9d65832e",
+   "sha256": "1apaka8w4iwpa2ba652zpl5kl17ixjfnws0pnmx52yyvfj7bjv7n"
   },
   "stable": {
    "version": [
@@ -99002,11 +99366,11 @@
   "repo": "emacs-w3m/emacs-w3m",
   "unstable": {
    "version": [
-    20211029,
-    150
+    20220405,
+    124
    ],
-   "commit": "6112c6a9e13c00c2c7aecd96820a46b4800d4cda",
-   "sha256": "18c1rbcpxv289fbzl66lvyd41l1jhkia7296sksaqsgv9n79c2w6"
+   "commit": "c3a3a947fb267df1f03287be2eab4f7119707e90",
+   "sha256": "1f065v3i7n60lgdz9nzvla3n1xzcvznrg8f3kbf2ccvp5viwzi10"
   }
  },
  {
@@ -99081,8 +99445,8 @@
     20210715,
     1227
    ],
-   "commit": "ff41a9988523891de92379b611f8c00b44d4127e",
-   "sha256": "0k29xx6ym2mqcn6rszxl4p05zqfpfvhcwvc3h3cx0bf5b8pnxd3j"
+   "commit": "2a83fd87252a71391d9c17d03ff0e5b1f94ae05d",
+   "sha256": "155wfql6j6a4rsw8zr1iy13a672yi4dlg60yayk4rmlxh91dj4nw"
   },
   "stable": {
    "version": [
@@ -99942,11 +100306,11 @@
   "repo": "dawranliou/sketch-themes",
   "unstable": {
    "version": [
-    20211209,
-    1708
+    20220404,
+    1741
    ],
-   "commit": "f0425fb8d2c78a414c653d7bd1b3bf4d282afa1a",
-   "sha256": "0vfq8yhskprhj80wag7r82vzlgf8avj1v612yxi510c2wjrnygzq"
+   "commit": "8a609ec8fbf12231ba67aab9fcbb6b3ad0420359",
+   "sha256": "1mfy1vzdsli5qrdbbpm0bkhmvq8qp0692za5ykp7fbq9sxmqd65c"
   },
   "stable": {
    "version": [
@@ -101174,14 +101538,14 @@
   "repo": "zzkt/smog",
   "unstable": {
    "version": [
-    20200211,
-    528
+    20220405,
+    251
    ],
    "deps": [
     "org"
    ],
-   "commit": "531957d7356f623b026aa45923e536421f682c1a",
-   "sha256": "0rb8vjnkn9pp0lrmmvsfslmw7xya4n18s82vs98545phwc4bjga5"
+   "commit": "28b053198ff9c1b142789614d85d7d762d9b0fa3",
+   "sha256": "0hqmpgvggsrq2dj0zxy3675dvf6wbw7kyhv72wjqb2ldx35j52pq"
   }
  },
  {
@@ -101409,15 +101773,15 @@
   "repo": "SpringHan/sniem",
   "unstable": {
    "version": [
-    20220210,
-    1654
+    20220404,
+    307
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "5824a3c33ee51acc1d3cba36ef6892ebb3a8df1c",
-   "sha256": "0svjaid3x3l7c59g7ckpgsnmgh7j118rakmfs0qhjh5xla60bglm"
+   "commit": "afe4286dec79ef45a42a343033f69d90dd308535",
+   "sha256": "1nq1w4vxcb1sv0gbdfrmjxjk07vailjrigk6yhjms65ansy7qfsq"
   }
  },
  {
@@ -101762,16 +102126,16 @@
   "repo": "artenator/somafm.el",
   "unstable": {
    "version": [
-    20200224,
-    48
+    20220402,
+    2131
    ],
    "deps": [
     "cl-lib",
     "dash",
     "request"
    ],
-   "commit": "918e7c876f26f74ab21b585de2607819e9e74c08",
-   "sha256": "1a2bsz5b9mz5wxj5bf4k79ddjln987k8s2d12q8fifq5pnj1gp26"
+   "commit": "90b661fb1abc652feb6508eb61735919d02e9687",
+   "sha256": "0n8y8aj42j646vfjarl6w1dxn7wxqx3w6vjwbm8wj4i8nm17a77z"
   }
  },
  {
@@ -101940,8 +102304,8 @@
     "cl-lib",
     "deferred"
    ],
-   "commit": "323a364d2c220873f935ad46142c05c4fd1dea1d",
-   "sha256": "1dsb6j2kli0a0y06yn7gj5c72f6qz9fpwqhnvh9glcbqf6vv068r"
+   "commit": "d9f499f960eab07fbb56f3513a2992f69df7ab44",
+   "sha256": "1cj0vclk82j2llg9zrlj4p735k5cna9fcvin2hlak1raqjdx5riw"
   },
   "stable": {
    "version": [
@@ -102327,11 +102691,11 @@
   "repo": "condy0919/spdx.el",
   "unstable": {
    "version": [
-    20220325,
-    106
+    20220327,
+    113
    ],
-   "commit": "914df7fa483825d813e7aaeb9dffce629aae2a52",
-   "sha256": "0ccw0wmc5kx9x31x0ycw74ngh6zdkjqm10my9ypfc97rfv2q6bh1"
+   "commit": "279caa7aa99e7b5d6f2f9307b20e9fcb730ffb29",
+   "sha256": "1ilkyi7j1nj9g6xdvq8y85wk34qhb7zan5a1ds1q3nbmdzgxgmwj"
   }
  },
  {
@@ -102895,8 +103259,8 @@
    "deps": [
     "reformatter"
    ],
-   "commit": "0351dad6bec06a381484c0c95309d46a7a8acdb4",
-   "sha256": "0hra8lrg4fkqr6x6cq9mbqx8y7fkbccgzxmqfngy8cj2dbcvp9k9"
+   "commit": "5d3f776c7eaac0c353ad184b54ef17b2ebc58015",
+   "sha256": "1k7rfdm9vd21lfa2h967423swq6w9yp2h4al481yl774cbssdc1y"
   },
   "stable": {
    "version": [
@@ -102941,11 +103305,19 @@
   "repo": "pekingduck/emacs-sqlite3-api",
   "unstable": {
    "version": [
-    20220202,
-    728
+    20220327,
+    521
    ],
-   "commit": "88dfeae8f9612cb3564a7393aa8a5c867aacbaf8",
-   "sha256": "0sj1fsgcgfzz6dfpmp8r5gmdwpbdzpk5g5lm8j7c3nqj6wqgg7g6"
+   "commit": "7cb4b660fe30deb8a4229f3abb18bd99ca9c971c",
+   "sha256": "1b7if1dp6i5kqwhq25gna89xbca66i4mmgx1a5yn12kncfdgs6d7"
+  },
+  "stable": {
+   "version": [
+    0,
+    15
+   ],
+   "commit": "7cb4b660fe30deb8a4229f3abb18bd99ca9c971c",
+   "sha256": "1b7if1dp6i5kqwhq25gna89xbca66i4mmgx1a5yn12kncfdgs6d7"
   }
  },
  {
@@ -103041,11 +103413,11 @@
   "repo": "srfi-explorations/emacs-srfi",
   "unstable": {
    "version": [
-    20220321,
-    2152
+    20220406,
+    1831
    ],
-   "commit": "5efe17755c04dedb62033c1c53eda3c28c3a5f65",
-   "sha256": "0yxjzp1wxyggjk15d84b0399z5d5xspphdsy4m8r52aqcfxaqnd6"
+   "commit": "dbcdc58d3ea9e0767b24bb0f05fc8de8849889fe",
+   "sha256": "1a7s7p3lq5gvgkw9ldzgg8nvjap4j6szdk0gw5njq02jccfzc7ll"
   },
   "stable": {
    "version": [
@@ -103196,14 +103568,14 @@
   "repo": "death/ssh-tunnels",
   "unstable": {
    "version": [
-    20190622,
-    931
+    20220410,
+    1424
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "d32e2072f50bcbde787196abb5862735837dc8be",
-   "sha256": "1i0wmdv0pglsz1pbhfjrpr1q6sxh1q74s41vnjxk5r2q8p1fh69n"
+   "commit": "a74488a71c2827dcaf42d9381d0d974aca96e27f",
+   "sha256": "0lrfrzxwjrhj90ampkg92pcpblb4i7744kwx2sl6ivkp7ldklyfn"
   }
  },
  {
@@ -103337,11 +103709,11 @@
   "repo": "SFTtech/starlit-emacs",
   "unstable": {
    "version": [
-    20220325,
-    1418
+    20220412,
+    1312
    ],
-   "commit": "9a76710497482110f5cba6e86aea66d94f5dbb50",
-   "sha256": "16nswflx3ccqkc64ijy4wvq0qqikijqh5dvj0j2ylf8bydnv4xqb"
+   "commit": "ba7f57db3988075394d6ccec97f0dcb35ebb089d",
+   "sha256": "19vlv75ycsr89wi4fhh5fsw0q37dw32hyhbznbbc83dpahmxda8n"
   }
  },
  {
@@ -103534,11 +103906,11 @@
   "repo": "motform/stimmung-themes",
   "unstable": {
    "version": [
-    20220326,
-    1241
+    20220412,
+    1434
    ],
-   "commit": "659d5814c5f9b21b159778ffab30aa9d8fb2cb96",
-   "sha256": "0skvns8x15cffwmv904sfgqz5rh4kv84aflwk547p7j1fcz8pja2"
+   "commit": "77146bd3ad4f275847c965148572bb0ff0b54c1e",
+   "sha256": "1xmak2mcqvjvckip2hp6gx63nn6k59la4sk8a8rprissd7mj0mkg"
   }
  },
  {
@@ -103568,14 +103940,28 @@
   "repo": "beacoder/stock-tracker",
   "unstable": {
    "version": [
-    20200228,
-    542
+    20220414,
+    131
+   ],
+   "deps": [
+    "async",
+    "dash"
+   ],
+   "commit": "6ad9c9d39569d89753b2a54ccb5e8636e04c016e",
+   "sha256": "1lsmgrlx5izw565af06ixnrr6j2gpyw09flp26qhvgb1xfgrkmhk"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    2
    ],
    "deps": [
+    "async",
     "dash"
    ],
-   "commit": "32ae436a4cad49fea5038cc3e8eb638a3a83dd6c",
-   "sha256": "0dmjvgkhd445azs6vrj8lzcfmnm3h4prajr0c416s2ircrzpgnd9"
+   "commit": "971382eff7c291e4c247aa9b8b846281be324d7a",
+   "sha256": "0bpjc7dgylv0fra5dskjq0kx4naz62aafsyd9wcvs01sfkafymva"
   }
  },
  {
@@ -103995,14 +104381,14 @@
   "url": "https://git.sr.ht/~amk/subsonic.el",
   "unstable": {
    "version": [
-    20211231,
-    1449
+    20220403,
+    1208
    ],
    "deps": [
     "transient"
    ],
-   "commit": "992bce5fe3c2322101610d53d08a89ec3bb8fc43",
-   "sha256": "0vd003r0f7n5pp1xw6lvg2cvyz1mr5w42v35y67028cyjdlv1mxd"
+   "commit": "e9acece0f840bc6ea096ae56e77573939a2c510c",
+   "sha256": "0pynzc34bzppdfl1bxkhb0r7z4c0kd1bil5vblnyn4gnjx00jb94"
   },
   "stable": {
    "version": [
@@ -104354,8 +104740,8 @@
    "deps": [
     "svg-lib"
    ],
-   "commit": "fee61c6a0b0570bd24fd335efef17c7385297aa0",
-   "sha256": "1lyizbmh5f6dq5jaymri219k8i5ww7yi1pzncha03qskg8r0qncl"
+   "commit": "07640c97a1dcc305010a384fffdaa7788c342da7",
+   "sha256": "0f5p07li2nr65jil57b52qiryp8b5blzcnymx05cc4pm4m539aff"
   }
  },
  {
@@ -104525,16 +104911,16 @@
   "repo": "danielmartin/swift-helpful",
   "unstable": {
    "version": [
-    20210801,
-    2036
+    20220402,
+    1433
    ],
    "deps": [
     "dash",
     "lsp-mode",
     "swift-mode"
    ],
-   "commit": "75f2fc6bd4530a230946ae7cc9eaf67a36fa3ee4",
-   "sha256": "0z6prh1xrc8ddq57kas6kvp6n4pia25aps5pg3aq78cwfchzzrk0"
+   "commit": "fe5c4a97fabbc89bd4761cfe4f8f8ce6f6d89703",
+   "sha256": "1wjb0cdxz9wkbz1xj062z67i8vjkyfl86206px8xvfx6dgbnikd0"
   },
   "stable": {
    "version": [
@@ -104648,8 +105034,8 @@
    "deps": [
     "ivy"
    ],
-   "commit": "c97ea72285f2428ed61b519269274d27f2b695f9",
-   "sha256": "05ivdsq6l6ixdn5p0rjh7mcgw19fm38m137xb8yi2c9gii6yk6g2"
+   "commit": "7489968257a74f176c0d1de7ec8bd1e2011f0db4",
+   "sha256": "0gmgfv9d5vicd5lqcbzn0i6qfjw42whhww6hdqch2pgkhl4i1ria"
   },
   "stable": {
    "version": [
@@ -105276,11 +105662,11 @@
   "repo": "jabranham/system-packages",
   "unstable": {
    "version": [
-    20210103,
-    8
+    20220409,
+    1023
    ],
-   "commit": "05add2fe051846e2ecb3c23ef22c41ecc59a1f36",
-   "sha256": "0n4qr5qqy6hbc1hg4wi1d2ckdl870v5mf9xhv5m9vrlwaphvnnjr"
+   "commit": "c087d2c6e598f85fc2760324dce20104ea442fa3",
+   "sha256": "00idwy8jzvkgs8qzafiy6s344rgms452n8mxbjg6yszwp3y3hmq1"
   },
   "stable": {
    "version": [
@@ -105541,6 +105927,24 @@
    "sha256": "0pzsdg0rm59daw34ppss79cg05z9wnr8nkmdcc48nkd0p69ip2yy"
   }
  },
+ {
+  "ename": "tabspaces",
+  "commit": "d0adcadc4cf81da6e1a7ec7c65ba510ff2f8f45c",
+  "sha256": "0aq9vqs5ixp78ppagzgw1jcjbvfafj6gz4a8jd438l7cd6ngsq6a",
+  "fetcher": "github",
+  "repo": "mclear-tools/tabspaces",
+  "unstable": {
+   "version": [
+    20220403,
+    2030
+   ],
+   "deps": [
+    "project"
+   ],
+   "commit": "04af3a2e31d300d58eeb2b13458edd9b283241db",
+   "sha256": "13whrvgxrkmllsn6kc608i33q8gj40k00isypnc24pvwc084izn5"
+  }
+ },
  {
   "ename": "tabula-rasa",
   "commit": "e79d0cf9ea9ce714e784373385132c15ae1ca2f1",
@@ -105659,11 +106063,11 @@
   "repo": "11111000000/tao-theme-emacs",
   "unstable": {
    "version": [
-    20211221,
-    1443
+    20220414,
+    354
    ],
-   "commit": "891338eba148d8f0e80102323d18ce8e9eda30d4",
-   "sha256": "1sdj6n2ma004m6b88nrd3mri4vyciyac4zbd1ivqc6mgwj5b7vhy"
+   "commit": "d6fe980783e22df310df1ae51ac249c28c83ac53",
+   "sha256": "0pi1rbz6fdqy7l39ymqa509n8f16lfgwv9b9995g29xp0sil35hm"
   },
   "stable": {
    "version": [
@@ -105683,11 +106087,11 @@
   "repo": "saf-dmitry/taskpaper-mode",
   "unstable": {
    "version": [
-    20220117,
-    2118
+    20220410,
+    1953
    ],
-   "commit": "f4fd155f48c24393a42bb7e04f71161e6da6b284",
-   "sha256": "1bxlaz84fc5yw2ca2m2va8cjspfa142r1ba9wwsnnlnw7ma8fs3l"
+   "commit": "15c81940078207e43cb6930abeea1e9c47fefc52",
+   "sha256": "1ikkz6shhhbvfww75sx8vlmrcaz8fyc3kxck5gl46696wg9arhrh"
   },
   "stable": {
    "version": [
@@ -105995,11 +106399,11 @@
   "repo": "minad/tempel",
   "unstable": {
    "version": [
-    20220310,
-    2211
+    20220413,
+    2112
    ],
-   "commit": "56ee3bf1462efeb40caf7008ac93a3ea25866453",
-   "sha256": "1rd2w6j8yrv1d7fcxj39lgqdms2r6wsm4szqcd3fya216cmblyqd"
+   "commit": "d915e56b3c5cee3388a9e60334447a1b2ab3e2d4",
+   "sha256": "14w59kyx5z2wi42qfx59zy6zl3glqvc9y9wxj80dvvcg5dnfmgn0"
   },
   "stable": {
    "version": [
@@ -106689,11 +107093,11 @@
   "repo": "Dspil/text-categories",
   "unstable": {
    "version": [
-    20220310,
-    1053
+    20220411,
+    2150
    ],
-   "commit": "f046a0e3da5283fdf3046b2f4cf3689a520ae552",
-   "sha256": "0amx3wa5vr913vvvz7vlyajvg8d5nagjfnc9gmi842nzqcm2699j"
+   "commit": "44cf654a4da7907fb53c8783f1eefa69fce00b43",
+   "sha256": "1y66cibv191qvqj89jnb63iygwk0az1cgqws5d3vnfnj5lh63lz7"
   }
  },
  {
@@ -106756,6 +107160,29 @@
    "sha256": "0fjapb7naysf34g4ac5gsa90b2s2ss7qgpyd9mfv3mdqrsp2dyw7"
   }
  },
+ {
+  "ename": "textsize",
+  "commit": "103d9c9206ee686dbee5fdf55f28a697d114609d",
+  "sha256": "1871cidjp98ihq5nnjzda45igz4ykiqhzi45zsmsmih9hlnxv1wv",
+  "fetcher": "github",
+  "repo": "WJCFerguson/textsize",
+  "unstable": {
+   "version": [
+    20220323,
+    1330
+   ],
+   "commit": "6d20632d2b3467144babe01e55275b699219f171",
+   "sha256": "11rg08waziii410g9d1lkyhmpnp0dw5r2bsw5l3x80f4n5c1k0a0"
+  },
+  "stable": {
+   "version": [
+    2,
+    0
+   ],
+   "commit": "c4ce18bc57f3d3171920bd79e0221509e15894ca",
+   "sha256": "0s00kbgkyw422jil5avzlrpjj77m3l50qr9gba4li375szxp301c"
+  }
+ },
  {
   "ename": "textx-mode",
   "commit": "a3c6e6adb1a63534275f9d3d3d0fe0f5e85c549b",
@@ -106821,11 +107248,11 @@
   "repo": "monkeyjunglejuice/matrix-emacs-theme",
   "unstable": {
    "version": [
-    20220115,
+    20220331,
     632
    ],
-   "commit": "70edeba78da844bfbcbcaa24abd5c8983a9df0d7",
-   "sha256": "17w40rz4wd7c6w893ksasrsw203jna4n9jsnpymssdmjdf7sbwxk"
+   "commit": "00f3e6ffda899ddd0ac2366753d6e810dbdf7bbb",
+   "sha256": "06r8nxsx4k6pa46dv7w9chwh1f8s545rpl4m2ipbyfmppyvarf4x"
   }
  },
  {
@@ -107018,18 +107445,18 @@
     20200212,
     1903
    ],
-   "commit": "9cdad0dbf6fdc6078b3c04c3941fd4e87fe40d2c",
-   "sha256": "1irfw968wsryry9sf9bs3n1854wa6m2xprb2pkk7wgj0z1701mx8"
+   "commit": "324f6a7e36232aedd8151ed9014ce5c3c45264c5",
+   "sha256": "0mv8sqwslmpsvc5y72dykv7xyqhc7wlmv2d2wi85nfnnvcnadlbd"
   },
   "stable": {
    "version": [
     2022,
-    3,
-    21,
+    4,
+    11,
     0
    ],
-   "commit": "5e4ce0994de546bc7e17a0ba588518cabd01f303",
-   "sha256": "1fj5zgpwvw6ybs72f09r3zf72glwjg4930mggwpl3ki1fql81g6w"
+   "commit": "a16ba4dfe78d98335c6d1990c13ee8c89cf970f1",
+   "sha256": "0nrgk6xa3r2gvak0zqlmhzqjz1b03kkrxc24qk9xqbg1c4sqnaiv"
   }
  },
  {
@@ -107565,16 +107992,16 @@
   "repo": "abrochard/emacs-todoist",
   "unstable": {
    "version": [
-    20220318,
-    2120
+    20220412,
+    2337
    ],
    "deps": [
     "dash",
     "org",
     "transient"
    ],
-   "commit": "383d139a4627f4199cdda99f08551ed3237595a2",
-   "sha256": "1wvf1mq0j7bnjswssvnn2b4vqfxd19hw15v2ch6c7zai0jrqylzh"
+   "commit": "f6906be346073f082a6d1f9ae14932ec2bfd99f5",
+   "sha256": "0iwsic69cffwiy63dhxmypy89zvadrr82pjcn228ipdnimkgd11p"
   }
  },
  {
@@ -107696,11 +108123,40 @@
   "repo": "topikettunen/tok-theme",
   "unstable": {
    "version": [
-    20220222,
-    1140
+    20220411,
+    655
    ],
-   "commit": "b21fe53b70fa2936b052b9db8e2d4704ac40d9f6",
-   "sha256": "08si1qbdcy36h08256a9fgybifbx3bghx3z9l6j6j1kyz6s1w6gy"
+   "commit": "f8ec6b3e301d511649ce84b36067c8eab7038c72",
+   "sha256": "08lssap3c9dsy1w66mhbyam9f2rhdmb2dw25fzzgy1ziqg1mn0rv"
+  }
+ },
+ {
+  "ename": "tokei",
+  "commit": "6d4fb56833636a71c6fedc352c4fd1bf84600637",
+  "sha256": "1qhwblza7w2yd0y2wll4m5hfy08xmgpg4pqi35k2l9fkzz9mj5dg",
+  "fetcher": "github",
+  "repo": "nagy/tokei.el",
+  "unstable": {
+   "version": [
+    20220413,
+    1836
+   ],
+   "deps": [
+    "magit-section"
+   ],
+   "commit": "c6e1f333283c6c3f366141ba32dcd57252f6947e",
+   "sha256": "0jzfhxpkv4syl1wxfyxzkjhkr5h9j8562xwafr2vai2vc6y9p94y"
+  },
+  "stable": {
+   "version": [
+    0,
+    1
+   ],
+   "deps": [
+    "magit-section"
+   ],
+   "commit": "3308412efdf72bc9d5a64250678e0c0c0e0f8511",
+   "sha256": "02w0v1lpj02xv9c3yhqlnd3fbadnqfz72gy2sck784pkv09zkfg1"
   }
  },
  {
@@ -107801,20 +108257,20 @@
   "repo": "trevorpogue/topspace",
   "unstable": {
    "version": [
-    20220323,
-    2050
+    20220413,
+    630
    ],
-   "commit": "1daae45343622c65fdfc9abe456020fd17e9168d",
-   "sha256": "1gwv7r6xaxkpnd7nyyj1v6xh4pd8lrnh3crlbf2d1sz49c5rf1zd"
+   "commit": "cb9dbf5c0f7a7d7c60daeed8f00c20e750f5ffec",
+   "sha256": "1zbsj1vakh0k646hbmlg10gmh7yg6jddagpg55j9w3pzzwm31psi"
   },
   "stable": {
    "version": [
     0,
-    1,
-    2
+    2,
+    0
    ],
-   "commit": "270b4ace5151f38ee5145689437d2b7a2d52cd96",
-   "sha256": "1mj5fd7kqmaz7qdx8rdqlri4999np8fd492hgpwli98zr6ha8spc"
+   "commit": "edb0d582ae70549ad37b80c7ef22ae434feed3f2",
+   "sha256": "1mhp5wqwwhcn2crq277nj4bxl3nfn1l2gfbf6sirjksgs1zmrmkm"
   }
  },
  {
@@ -108142,17 +108598,17 @@
  },
  {
   "ename": "tramp-term",
-  "commit": "5c84660c641f0bdf3cca8ad2a0f8f6e5d18b59c3",
-  "sha256": "1vbdwj8q66j6h5ijqzxhyaqf8wf9rbs03x8ppfijxl5qd2bhc1dy",
+  "commit": "2a828684033d39d34639aeecac83a50f8d0a3385",
+  "sha256": "1lns8krf78nix805n2as9bqzw6ks4l0i0ws7i3p24y4lzk57sqhp",
   "fetcher": "github",
-  "repo": "randymorris/tramp-term.el",
+  "repo": "cuspymd/tramp-term.el",
   "unstable": {
    "version": [
-    20190628,
-    1207
+    20220412,
+    1546
    ],
-   "commit": "fdc3d5a29ca9549db462cd66d8f5d97026a1200f",
-   "sha256": "1xznm3q2d4xffynqb1bkpcif8jr6mpkrir4hc7gmi4q987j2lpdr"
+   "commit": "e2e5375a444d4eb5d144bef12e066c02befd1352",
+   "sha256": "1jdjf2m4kdq13ipx1mn57bj28n2wfnjd89xvxbw3cn4im61j7iyw"
   }
  },
  {
@@ -108181,11 +108637,11 @@
   "repo": "magit/transient",
   "unstable": {
    "version": [
-    20220325,
-    1619
+    20220413,
+    2332
    ],
-   "commit": "270eff1c7cc910dfe9882e97df608627028eaa40",
-   "sha256": "197j1jih73vjd3awycbiyfkj1fxmizaqs8h3id0kd1gyyjq4anck"
+   "commit": "19cf9bef5d5c70fdd636ea021a0d26f0104a473d",
+   "sha256": "044x5h4hzwk6d3npcqi3v0w58glgb9bx153pwvpy1i4aml7vg26x"
   },
   "stable": {
    "version": [
@@ -108234,6 +108690,30 @@
    "sha256": "1aq1vbkww55xplyaa3xagz9z4kdlsxk13x054asnk0dqps4bcgbf"
   }
  },
+ {
+  "ename": "translate-mode",
+  "commit": "4fe526726c4ba96b75971b3b1f97cf0f17e488f0",
+  "sha256": "08zd2xw72bjx7jkcrdw4ha87d0hzf5kzs01wm8hns3g9lar30xza",
+  "fetcher": "github",
+  "repo": "rayw000/translate-mode",
+  "unstable": {
+   "version": [
+    20220402,
+    853
+   ],
+   "commit": "fb73b3d928a8011a21402e2c14aa4aab56bd05ae",
+   "sha256": "1a01kvkpr0d2c7llj5hawwampz45ysv55gzvdvdldc0yc9qhvhyl"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    2
+   ],
+   "commit": "fb73b3d928a8011a21402e2c14aa4aab56bd05ae",
+   "sha256": "1a01kvkpr0d2c7llj5hawwampz45ysv55gzvdvdldc0yc9qhvhyl"
+  }
+ },
  {
   "ename": "transmission",
   "commit": "9ed7e414687c0bd82b140a1bd8044084d094d18f",
@@ -108314,8 +108794,8 @@
     20200910,
     1636
    ],
-   "commit": "8cf1c0d52509fa789870b300f2a7b3564e021104",
-   "sha256": "0kq5piwrby9xdx4xmqm63nsbg597xa46lzh4v59irkf89irsay49"
+   "commit": "e3721ed8bd1ac985c497eb718112906a2534bdbc",
+   "sha256": "10nklm1r8sqxwbdbs6qv2fqg5ga4n7wqcf2mrs8rps6gm2pa8vsq"
   },
   "stable": {
    "version": [
@@ -108395,14 +108875,14 @@
   "url": "https://git.sr.ht/~tarsius/tray",
   "unstable": {
    "version": [
-    20210214,
-    1119
+    20220402,
+    1640
    ],
    "deps": [
     "transient"
    ],
-   "commit": "e2b169daae9d1d6f7e9fc32365247027fb4e87ba",
-   "sha256": "1wrip00q6lbpllhaz0c7llnm774dq2mizr39ynfssvsdci38z1lm"
+   "commit": "5bd96ecb464844749712e5fa786e2e5258b1885d",
+   "sha256": "1g8nh86afj75na9bzlam28ng0nafvwc2alxpwx6snc9xm8px0cl4"
   },
   "stable": {
    "version": [
@@ -108425,8 +108905,8 @@
   "repo": "ethan-leba/tree-edit",
   "unstable": {
    "version": [
-    20220319,
-    1652
+    20220407,
+    1629
    ],
    "deps": [
     "dash",
@@ -108436,8 +108916,8 @@
     "tree-sitter-langs",
     "tsc"
    ],
-   "commit": "63816d614e6e2112c2f26e65afd7440f022ba2ad",
-   "sha256": "1c0s9hsm5wisikgxzskmnkin0r2vs9yc5yhgkjrsrvaiiv05g9ip"
+   "commit": "774a1e9598617f334fcd31aa606c5e738012fb60",
+   "sha256": "1bc51pmrr37yf116vmw436y2gidr5410ya2vlylrh3scssyd6zgw"
   }
  },
  {
@@ -108493,15 +108973,15 @@
   "url": "https://codeberg.org/FelipeLema/tree-sitter-indent.el.git",
   "unstable": {
    "version": [
-    20220305,
-    1919
+    20220411,
+    1439
    ],
    "deps": [
     "seq",
     "tree-sitter"
    ],
-   "commit": "785b8cb8ab17bffec958e421260746e16b438727",
-   "sha256": "03c7lbig8rflny20v85w7bpla2x9653dk4azjifcs0m0vpjjghma"
+   "commit": "4ef246db3e4ff99f672fe5e4b416c890f885c09e",
+   "sha256": "0hs8fiwa5idhfxiskdp9k37ciqy32ll08fmf50y3bvrh6512dd66"
   },
   "stable": {
    "version": [
@@ -108524,26 +109004,26 @@
   "repo": "emacs-tree-sitter/tree-sitter-langs",
   "unstable": {
    "version": [
-    20220319,
-    356
+    20220328,
+    1344
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "f4effc81fcac3592bce7072619a0e17043412cf4",
-   "sha256": "01bzlhnz7n781gp9d48973gxkcc95rscjs0c24am73505srl38jz"
+   "commit": "0dd5e56e2f5646aa51ed0fc9eb869a8f7090228a",
+   "sha256": "0jyzpiyl3b88vwfzkda7ak77kl0b2nybvsz0j9cndl3pf95d62g0"
   },
   "stable": {
    "version": [
     0,
     11,
-    4
+    6
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "f4effc81fcac3592bce7072619a0e17043412cf4",
-   "sha256": "01bzlhnz7n781gp9d48973gxkcc95rscjs0c24am73505srl38jz"
+   "commit": "0dd5e56e2f5646aa51ed0fc9eb869a8f7090228a",
+   "sha256": "0jyzpiyl3b88vwfzkda7ak77kl0b2nybvsz0j9cndl3pf95d62g0"
   }
  },
  {
@@ -108590,8 +109070,8 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20220216,
-    1950
+    20220411,
+    1944
    ],
    "deps": [
     "ace-window",
@@ -108603,8 +109083,8 @@
     "pfuture",
     "s"
    ],
-   "commit": "b18a05b1f62074a40e6011d83cd4c92cbee040dd",
-   "sha256": "0975n5d1rl9dqi9qwsg724cjxl753rw30xxngg7qs6338mp77c1y"
+   "commit": "6e206216cec383d47acec872a0c8ef6e70b7746b",
+   "sha256": "1ahk3ijhs6qgxqwz0v0zx1x8pz1x7l2902m8n2548npqa868gxrh"
   },
   "stable": {
    "version": [
@@ -108641,8 +109121,8 @@
     "all-the-icons",
     "treemacs"
    ],
-   "commit": "b18a05b1f62074a40e6011d83cd4c92cbee040dd",
-   "sha256": "0975n5d1rl9dqi9qwsg724cjxl753rw30xxngg7qs6338mp77c1y"
+   "commit": "6e206216cec383d47acec872a0c8ef6e70b7746b",
+   "sha256": "1ahk3ijhs6qgxqwz0v0zx1x8pz1x7l2902m8n2548npqa868gxrh"
   },
   "stable": {
    "version": [
@@ -108673,8 +109153,8 @@
     "evil",
     "treemacs"
    ],
-   "commit": "b18a05b1f62074a40e6011d83cd4c92cbee040dd",
-   "sha256": "0975n5d1rl9dqi9qwsg724cjxl753rw30xxngg7qs6338mp77c1y"
+   "commit": "6e206216cec383d47acec872a0c8ef6e70b7746b",
+   "sha256": "1ahk3ijhs6qgxqwz0v0zx1x8pz1x7l2902m8n2548npqa868gxrh"
   },
   "stable": {
    "version": [
@@ -108704,8 +109184,8 @@
    "deps": [
     "treemacs"
    ],
-   "commit": "b18a05b1f62074a40e6011d83cd4c92cbee040dd",
-   "sha256": "0975n5d1rl9dqi9qwsg724cjxl753rw30xxngg7qs6338mp77c1y"
+   "commit": "6e206216cec383d47acec872a0c8ef6e70b7746b",
+   "sha256": "1ahk3ijhs6qgxqwz0v0zx1x8pz1x7l2902m8n2548npqa868gxrh"
   },
   "stable": {
    "version": [
@@ -108736,8 +109216,8 @@
     "pfuture",
     "treemacs"
    ],
-   "commit": "b18a05b1f62074a40e6011d83cd4c92cbee040dd",
-   "sha256": "0975n5d1rl9dqi9qwsg724cjxl753rw30xxngg7qs6338mp77c1y"
+   "commit": "6e206216cec383d47acec872a0c8ef6e70b7746b",
+   "sha256": "1ahk3ijhs6qgxqwz0v0zx1x8pz1x7l2902m8n2548npqa868gxrh"
   },
   "stable": {
    "version": [
@@ -108770,8 +109250,8 @@
     "persp-mode",
     "treemacs"
    ],
-   "commit": "b18a05b1f62074a40e6011d83cd4c92cbee040dd",
-   "sha256": "0975n5d1rl9dqi9qwsg724cjxl753rw30xxngg7qs6338mp77c1y"
+   "commit": "6e206216cec383d47acec872a0c8ef6e70b7746b",
+   "sha256": "1ahk3ijhs6qgxqwz0v0zx1x8pz1x7l2902m8n2548npqa868gxrh"
   },
   "stable": {
    "version": [
@@ -108804,8 +109284,8 @@
     "perspective",
     "treemacs"
    ],
-   "commit": "b18a05b1f62074a40e6011d83cd4c92cbee040dd",
-   "sha256": "0975n5d1rl9dqi9qwsg724cjxl753rw30xxngg7qs6338mp77c1y"
+   "commit": "6e206216cec383d47acec872a0c8ef6e70b7746b",
+   "sha256": "1ahk3ijhs6qgxqwz0v0zx1x8pz1x7l2902m8n2548npqa868gxrh"
   },
   "stable": {
    "version": [
@@ -108837,8 +109317,8 @@
     "projectile",
     "treemacs"
    ],
-   "commit": "b18a05b1f62074a40e6011d83cd4c92cbee040dd",
-   "sha256": "0975n5d1rl9dqi9qwsg724cjxl753rw30xxngg7qs6338mp77c1y"
+   "commit": "6e206216cec383d47acec872a0c8ef6e70b7746b",
+   "sha256": "1ahk3ijhs6qgxqwz0v0zx1x8pz1x7l2902m8n2548npqa868gxrh"
   },
   "stable": {
    "version": [
@@ -108869,8 +109349,8 @@
     "dash",
     "treemacs"
    ],
-   "commit": "b18a05b1f62074a40e6011d83cd4c92cbee040dd",
-   "sha256": "0975n5d1rl9dqi9qwsg724cjxl753rw30xxngg7qs6338mp77c1y"
+   "commit": "6e206216cec383d47acec872a0c8ef6e70b7746b",
+   "sha256": "1ahk3ijhs6qgxqwz0v0zx1x8pz1x7l2902m8n2548npqa868gxrh"
   }
  },
  {
@@ -109882,8 +110362,8 @@
     20200719,
     618
    ],
-   "commit": "b9069b8af1bfa360d3b7197a7101fe0233c92750",
-   "sha256": "05873v76z7f7jrhkc78bmkgmqjvbidyaf1dymcccc8cgsc7bixp1"
+   "commit": "e0edb861ea256e28faaa7d447ca8f16b144d410d",
+   "sha256": "0b0swqhd5k7i4fk02gxyr1knxjnc8iq1rx9i87iwbha95r0zpm1d"
   },
   "stable": {
    "version": [
@@ -109926,11 +110406,11 @@
   "repo": "ideasman42/emacs-undo-fu",
   "unstable": {
    "version": [
-    20220211,
-    548
+    20220412,
+    2337
    ],
-   "commit": "e81c8da4416b15cac9d5ac7574e11471417a65ca",
-   "sha256": "1f25h3rx09ci56gkpypsscp8bkqmj7fr2yfniki0y92czix9x70s"
+   "commit": "f9c39c248cb965cd3c7cb3c8e15a4eee71921f8c",
+   "sha256": "071k1fnhk102psqg7myj25aqdd61wpvd4zhv4k4p2hlx4d6a2wi6"
   }
  },
  {
@@ -109941,11 +110421,11 @@
   "repo": "ideasman42/emacs-undo-fu-session",
   "unstable": {
    "version": [
-    20220326,
-    622
+    20220412,
+    1212
    ],
-   "commit": "7bbc89a42f6bb4abcd4513488bd45784cf4041e4",
-   "sha256": "1is1ywsr78k9fil44psb8hqhm8b2a8hmv1pf6a8h04hwv3svpf3q"
+   "commit": "d2a5ca1299d35f88419e94bf941d6347ce140f2e",
+   "sha256": "0qwvql0vdir0yv78gk3yzpqasm53bylpdjm5cm6i5sxh41865d12"
   }
  },
  {
@@ -110004,8 +110484,8 @@
     20210106,
     220
    ],
-   "commit": "3bd4c8d3df15fb54a79f97e26177819fc0ebf877",
-   "sha256": "1dwy1pcvsqdxi7zrfgh3k9g2h9dnc3yyaqabmin5h3abs6mivb7v"
+   "commit": "cd354ea1a74338760ac6f5872d573e3ecb6b4bd2",
+   "sha256": "1yi0lhsg84dvy2jp8dq2g09419fw6h6dipbxapfvzdklr4svgm3c"
   },
   "stable": {
    "version": [
@@ -110799,8 +111279,8 @@
    "deps": [
     "exec-path-from-shell"
    ],
-   "commit": "31d8bbec16eff342bd4c02b0cb12ea31dd31bf19",
-   "sha256": "0388kwc65hpbimd53br2x9z9dvxw20wnny09kldw5nnlvzvzrba1"
+   "commit": "b2995563f41c162a082cd4823a499887f807176e",
+   "sha256": "087cjh7qlq0sglqj58g5jkywzn9sc26lv9f706g6ffirq7x6xizv"
   },
   "stable": {
    "version": [
@@ -110826,8 +111306,8 @@
     20220220,
     150
    ],
-   "commit": "fb82a02b6c86e6224482b27caa08662b023b40a1",
-   "sha256": "1lncgprxmir4czq8iiww9cmpd4si77vipkgksjrv37r9xz5hgyr4"
+   "commit": "005706b5c2ae70c2c442030dcccfa7c7e3c23ddb",
+   "sha256": "0kk2r8lfc6q7rb1yykkf1z156mryb3zs0xbpw3czr7m576zwwrzi"
   },
   "stable": {
    "version": [
@@ -110868,20 +111348,20 @@
    "deps": [
     "tuareg"
    ],
-   "commit": "d5dbad6b807f09731d87344ea778b29c432b76e2",
-   "sha256": "0lndsas27h9mmrjv1g2r5jhwjip1si6xrinp58w04kvzcvgypp2w"
+   "commit": "5d72a0ab34bf621b2150e9e267ec108fb1c5899a",
+   "sha256": "0f3lyiqxkl9gqhfa8d7nmk8kq8r8m8b0c6iprqr6l715cwk8qzfz"
   },
   "stable": {
    "version": [
     2,
     9,
-    0
+    1
    ],
    "deps": [
     "tuareg"
    ],
-   "commit": "676e2cd6545fd327e02330d1ccb20c02d6b26eab",
-   "sha256": "1mdpqc1b67p5rm2jsbwy0gjjgdlfqcakjyh1cwdj959ykz4zy9ld"
+   "commit": "d273db2a3561e5c760bafd0075f1f82af000e6c7",
+   "sha256": "1pmsmi0j4gb1vsd69j0bppkv79wbwz5xcffq78n1i2ibhff6r4j0"
   }
  },
  {
@@ -110907,11 +111387,11 @@
   "repo": "kanru/uuidgen-el",
   "unstable": {
    "version": [
-    20200816,
-    1308
+    20220405,
+    1345
    ],
-   "commit": "b50e6fef2de4199a8f207b46588c2cb3890ddd85",
-   "sha256": "08m74kj7h70kna3pifk3sgsy7mck11p32vi48h9wzqnafyq3n55d"
+   "commit": "7b728c1d92e196c3acf87a004949335cfc18eab3",
+   "sha256": "1z7x4p1qgyginn74xapd1iq0k53m9qbfk57dzc8srg7fcn5ip1js"
   },
   "stable": {
    "version": [
@@ -110930,11 +111410,11 @@
   "repo": "kborling/uwu-theme",
   "unstable": {
    "version": [
-    20220324,
-    1828
+    20220411,
+    1904
    ],
-   "commit": "a40f96f35cd6dafe0fc98bd19c9783f6b265173c",
-   "sha256": "1ppar0fz98xsbdl9yvh3rk09i1zk9170n4j7rlnvj3a9gnp9bdvq"
+   "commit": "feef3e73dbcb3fbba431c62a99a3333959f6158e",
+   "sha256": "0b16d5fkrqbj5v83cbkzchzgp4fhj7qqj67lsd5ix8pgqfgbhi4y"
   }
  },
  {
@@ -111094,6 +111574,21 @@
    "sha256": "0b2b5dm85jwgkqvga23r3vfya07vxv2n7a3a6r1pxpk8asqlw41c"
   }
  },
+ {
+  "ename": "vampyricdark-theme",
+  "commit": "37f00aa9b7158a5f00a19eb2bdcf5342d8037268",
+  "sha256": "1rdi1bh3q1v2bq4w9wd2z858kqn0psxh159mahr46xr9kilvn1mm",
+  "fetcher": "github",
+  "repo": "VampyricDark/emacs",
+  "unstable": {
+   "version": [
+    20220405,
+    2235
+   ],
+   "commit": "7b9ac67efd38466765b85b1dd131d6b64d8f71f9",
+   "sha256": "1qr69mi3lqkb9j4wgc8sb6d1rxbdvaqqcg5pp2z35vsxw44x8ck1"
+  }
+ },
  {
   "ename": "vbasense",
   "commit": "8e7dd1e985d55149f48e4f93a31fb28ec01a4add",
@@ -111166,11 +111661,11 @@
   "repo": "velkyel/vc-darcs",
   "unstable": {
    "version": [
-    20170905,
-    320
+    20220406,
+    659
    ],
-   "commit": "390fb1ebdda1ffac45b9be02626dde3b6d95ac11",
-   "sha256": "1fcqkavc7hlbhswx5nnaqhash42cjsbr72ijznx5cplr582g3mfq"
+   "commit": "56426a235b742618b48fad8538777a9b3ffb7240",
+   "sha256": "16q9kp9fvm6vpdr9b5p16lyjqbs8zplj4klz93s96n3jwxv50kim"
   }
  },
  {
@@ -111414,16 +111909,16 @@
   "repo": "DamienCassou/vdirel",
   "unstable": {
    "version": [
-    20210813,
-    754
+    20220412,
+    646
    ],
    "deps": [
     "helm",
     "org-vcard",
     "seq"
    ],
-   "commit": "dccc51bf68ad3f0066a462b354ec395229bd6a7f",
-   "sha256": "0mlfmigqsqmvn3rzyxnpq5zy6k0xf4vd2ww2qrr7kd2dqyv55hhw"
+   "commit": "4eebcf91bdb9ee10fbbba198c4995ae070442f26",
+   "sha256": "055qn11in0wz3mcvhi8kf187m7z55w4gs8pxq017bpx094xmqvhz"
   },
   "stable": {
    "version": [
@@ -111971,11 +112466,11 @@
   "repo": "thanhvg/emacs-virtual-comment",
   "unstable": {
    "version": [
-    20220301,
-    430
+    20220405,
+    229
    ],
-   "commit": "5205379bcfa1774a745e3dcbaa4ea861ff6a9ad2",
-   "sha256": "1blgy286id63mqr2gan7xkg88rn2nwj36vqdsyyxq8w2p3f5qh54"
+   "commit": "d1f08e8bec3b52818d44ff06f719950b89204126",
+   "sha256": "0fsjly3c9b29z8b113h7jzizlvb45xpp3jc7ay0dq3x5mfgpmnxb"
   }
  },
  {
@@ -112294,8 +112789,8 @@
     20220319,
     1730
    ],
-   "commit": "94021437d4dded5039e75c236b4a230d9fbdf7d6",
-   "sha256": "09q43zpx010jmwiz3wbsfwy4kmfz23z1xy7ka7a9nymd97kjnq9p"
+   "commit": "7389cb19e2d32435c6d19a67a851335a51490920",
+   "sha256": "0pf39fanzp45l92mw3cpl8ymvzhhrrpl98dj378wipgr7qnk89ch"
   },
   "stable": {
    "version": [
@@ -112317,8 +112812,8 @@
     20220319,
     1729
    ],
-   "commit": "a1a6708419944c95fd36bdc8f8771fb8746a698b",
-   "sha256": "04jccdrsx5r7q067sfyx5qcamlb3df1lx2v04zc436v7cxmj9s9z"
+   "commit": "05e80702e57a192be0bdc9f6271f0c4abbd17c29",
+   "sha256": "03ncnrqi22fpjw0a1wpbr03jg833s2bw6j76k501n51dz2dqfyyk"
   },
   "stable": {
    "version": [
@@ -112391,11 +112886,11 @@
   "repo": "akermu/emacs-libvterm",
   "unstable": {
    "version": [
-    20211226,
-    817
+    20220412,
+    1140
    ],
-   "commit": "a940dd2ee8a82684860e320c0f6d5e15d31d916f",
-   "sha256": "0r1iz92sn2ddi11arr9s8z7cdpjli7pn55yhaswvp4sdch7chb5r"
+   "commit": "a2f2286c40725244257f46d3a27a730e73f9f596",
+   "sha256": "08z9r3wz5rnx5pbv82pi5123hynbnwyhzgpkldxfcj4w3cd4qwhs"
   }
  },
  {
@@ -112647,11 +113142,11 @@
   "repo": "emacs-w3m/emacs-w3m",
   "unstable": {
    "version": [
-    20211122,
-    335
+    20220405,
+    124
    ],
-   "commit": "6112c6a9e13c00c2c7aecd96820a46b4800d4cda",
-   "sha256": "18c1rbcpxv289fbzl66lvyd41l1jhkia7296sksaqsgv9n79c2w6"
+   "commit": "c3a3a947fb267df1f03287be2eab4f7119707e90",
+   "sha256": "1f065v3i7n60lgdz9nzvla3n1xzcvznrg8f3kbf2ccvp5viwzi10"
   }
  },
  {
@@ -112727,8 +113222,8 @@
     20211104,
     1455
    ],
-   "commit": "0f94ac2dd4fa125fc5f152700779edce75a6b03b",
-   "sha256": "1iqmd763gik32blrc8ki9rikm3k5iksm0xg12rffmilawc2vn480"
+   "commit": "a53c0e819258ea9dbea3ad64b16e4c6c6201f5a5",
+   "sha256": "0iig6sqngd51cmsmcp31dawfjl7vd0rr7r1q82vv1jwk6xa7wsqg"
   }
  },
  {
@@ -112746,6 +113241,21 @@
    "sha256": "1p23jr4h6hhalvsi3mk3kcf6dbph6di2h3h92ym86fxry4jjxlzh"
   }
  },
+ {
+  "ename": "wal-mode",
+  "commit": "6e345508060284bb98d9b5ba604f4ddda80c32fb",
+  "sha256": "07v4hgf7n8jb5z44v4j8lb3wjmh3paijf6fmq61n7mwgqrys39wi",
+  "fetcher": "github",
+  "repo": "LucasKl/wal-major-mode",
+  "unstable": {
+   "version": [
+    20220409,
+    1214
+   ],
+   "commit": "1daaf882824e8483419dc999c2d5507ad30cc929",
+   "sha256": "080lb9qk7ra931sqcz6j65yd7f8jvkwgly9gv12qq0h9sid8i5k4"
+  }
+ },
  {
   "ename": "walkclj",
   "commit": "44472b35938fe70d4cb3d15397495fe321fcd464",
@@ -113785,8 +114295,8 @@
     20210510,
     533
    ],
-   "commit": "b108b73ddf8f7e747d5a20a681560171e02ad037",
-   "sha256": "13il7yi6j0cd995xzadbilhg50zcvzbpcqvivh9r1qbqq3q5aw1y"
+   "commit": "b2e35321f03914cae90be4f942d911b7e7175899",
+   "sha256": "14ralz7jn98ckcmwshq1yg35bpybjlfw04cxy9qcnk67sfnp3ggv"
   },
   "stable": {
    "version": [
@@ -113858,8 +114368,8 @@
    "deps": [
     "cl-lib"
    ],
-   "commit": "3c1a55103e52c7a3010ee0043af22484d23a441e",
-   "sha256": "0bkfx18jpy8b91yq917va5x2mkrzqlyi6a38bi90zfqhxz5h69g4"
+   "commit": "500ad90695e8a5a0cefabb7500158eab0835a0ce",
+   "sha256": "1v6i32fmnbqri86k6wrp0b3dj8ij2941wc1hbyzwnd5g3jyy3yqj"
   },
   "stable": {
    "version": [
@@ -114417,11 +114927,11 @@
   "repo": "magit/with-editor",
   "unstable": {
    "version": [
-    20220318,
-    1640
+    20220412,
+    1340
    ],
-   "commit": "e8569e027ff5c9bef8d9ff0734e3293e1c0574a2",
-   "sha256": "1q5c46kinh0s3pyms64nbzzbzgfq5a29qjzw4khsh0b73p8245gf"
+   "commit": "3d1af157b466c689ae2c4d1ddc1562d613d84879",
+   "sha256": "1xd35ma3mm45dzz3gw9cqjdsnl04bpzq7q9qwibc93i2c0l0xf60"
   },
   "stable": {
    "version": [
@@ -114802,11 +115312,11 @@
   "repo": "pashinin/workgroups2",
   "unstable": {
    "version": [
-    20220308,
-    1314
+    20220327,
+    1001
    ],
-   "commit": "b2c457a720e98dd1c560860e44a6a80372ef07ef",
-   "sha256": "198bm8l8jf6xvc7djy3d9z7xm437pkabmi9i30pd79g5l2dikj8f"
+   "commit": "59952e80acecfd6f8b79f075d473501ee468085e",
+   "sha256": "0jsk210ahf05dm0bmpbl1hj9xld2cvwiyjp09wg084fj5h6fdk6d"
   },
   "stable": {
    "version": [
@@ -115586,11 +116096,11 @@
   "repo": "ideasman42/emacs-xref-rst",
   "unstable": {
    "version": [
-    20220211,
-    548
+    20220406,
+    2311
    ],
-   "commit": "f07722ac9c2952e86d9e84546c3c5eb1a768247e",
-   "sha256": "1wq815c2bs1fqjkl7kjpzmhdlw95dsayvcgclnkk1bb70xgzsivg"
+   "commit": "7964709276ff033cd138efabfafb4f2179e75c22",
+   "sha256": "15sdarz7iqifk9jazgp8l4v8ni48jb6rrixzmf1h60d5r3rf0z68"
   }
  },
  {
@@ -115924,14 +116434,14 @@
   "repo": "knu/yaml-imenu.el",
   "unstable": {
    "version": [
-    20210530,
-    251
+    20220406,
+    1703
    ],
    "deps": [
     "yaml-mode"
    ],
-   "commit": "01741205fb33d2ed511502d1cd65a711e07a3117",
-   "sha256": "1z8yzi322y8wnvci77xp7fb7x5l3z8zy1ng4zaa1z856va8x2971"
+   "commit": "c1fbba8b03a7bef4fc2b87404914fa9c6eb67b55",
+   "sha256": "1p5zyjj9hvqjfhyp68c04w6cxj5qh4psd4y8kafyrz3n05wimzl5"
   },
   "stable": {
    "version": [
@@ -116146,8 +116656,8 @@
     20220212,
     1742
    ],
-   "commit": "82772ac2508a4549c75f2aa31d901caea468a0fb",
-   "sha256": "1ccyf0y9886vq4007xr4g8w05jnw3v8pfzlqxdk7j4babj8kyjw9"
+   "commit": "a5ae81e44c8707949fad521ba532bc92568f79c2",
+   "sha256": "1s4qxxqz81sz1jydgrs9j7qkw3lyzcg76zx32646ibb6i093x8mf"
   },
   "stable": {
    "version": [
@@ -116215,14 +116725,14 @@
   "repo": "AndreaCrotti/yasnippet-snippets",
   "unstable": {
    "version": [
-    20220221,
-    1234
+    20220401,
+    1534
    ],
    "deps": [
     "yasnippet"
    ],
-   "commit": "b7c09f1ad7e1a62da6f6042bfaa2b26d111c7e81",
-   "sha256": "0r4rjsgd13n8k0ijypwh3ky0dzzmz0p08lfaalpbqk3w555mkzyf"
+   "commit": "c5bf4c4085aa61b9c07563de89f7aacc2a357db5",
+   "sha256": "12kvg1nl93893pwhhx49a78camb8m8yzrgn6wg7kh9y50bqmh9ma"
   },
   "stable": {
    "version": [
@@ -116730,11 +117240,11 @@
   "repo": "bbatsov/zenburn-emacs",
   "unstable": {
    "version": [
-    20220221,
-    2005
+    20220412,
+    2023
    ],
-   "commit": "cef1e26146c1b8b32fc5ce346f2cfa9861eb67d4",
-   "sha256": "198n2pikpvk65bqivw7f8bvy9j9mpc2149zxzqc16m2868l9ngsx"
+   "commit": "89c0e39317850d5ccf14dcbbaff06b0a193454a6",
+   "sha256": "06f7jaglgrckfw36l2pb63y1qxn64svc7wa3c6np3hjpjs5y13f5"
   },
   "stable": {
    "version": [
@@ -116914,15 +117424,15 @@
   "repo": "EFLS/zetteldeft",
   "unstable": {
    "version": [
-    20211214,
-    2221
+    20220331,
+    1903
    ],
    "deps": [
     "ace-window",
     "deft"
    ],
-   "commit": "7fd18ba9eb3552befcb564ddd5e2201d7aa39ee5",
-   "sha256": "0w252rsfzy3vm08bqxi8f0mb9mpx532c7bkyminal8x7ssn1bdn6"
+   "commit": "9309bdb1cba8120b43158c09da86727c6bd42373",
+   "sha256": "1nnq9zsf2whfmd8bm1razsvc00ljgkky840h9ara64wggrh9sli9"
   },
   "stable": {
    "version": [
@@ -117061,11 +117571,11 @@
   "repo": "localauthor/zk",
   "unstable": {
    "version": [
-    20220321,
-    2050
+    20220412,
+    1937
    ],
-   "commit": "4c6426e5e26e6a4d375442660d4f78aaea1691f7",
-   "sha256": "056xx1xlq9hwfjbympkl517544n1gfs605q0c7jkixh2vs6ipydr"
+   "commit": "9f3eac6ad104eeb54e14f9688641b2f49ce15942",
+   "sha256": "0iwm3swln4mah3xd69b9bbi1fx2zvd0fjsp2sirzqrqxwxqa2s8a"
   }
  },
  {
@@ -117082,8 +117592,8 @@
    "deps": [
     "zk"
    ],
-   "commit": "4c6426e5e26e6a4d375442660d4f78aaea1691f7",
-   "sha256": "056xx1xlq9hwfjbympkl517544n1gfs605q0c7jkixh2vs6ipydr"
+   "commit": "9f3eac6ad104eeb54e14f9688641b2f49ce15942",
+   "sha256": "0iwm3swln4mah3xd69b9bbi1fx2zvd0fjsp2sirzqrqxwxqa2s8a"
   }
  },
  {
@@ -117281,20 +117791,20 @@
   "repo": "cyrus-and/zoom",
   "unstable": {
    "version": [
-    20201215,
-    1913
+    20220411,
+    1126
    ],
-   "commit": "c7beef180bc4037404e2d56b9ab9b7c76d1713a0",
-   "sha256": "0vzrg5vfb4rnripdxlnl2gs6mm85ysiwnn8rclsaljrmk5xrp5ls"
+   "commit": "2104abb074682db79b9ff3a748e8e2e760a4d8cf",
+   "sha256": "0wp7a1ibyqll8rpirsiazpf51lnd0q3yrya9pqvlx9ik5r41jp2m"
   },
   "stable": {
    "version": [
     0,
     2,
-    3
+    4
    ],
-   "commit": "85694c9baa99bcf247528a6743383a3a1e5323fe",
-   "sha256": "1xckqfkrx95b2bfdczz90y0b23bghlqkp2k5ml59ai2drb96l17h"
+   "commit": "2104abb074682db79b9ff3a748e8e2e760a4d8cf",
+   "sha256": "0wp7a1ibyqll8rpirsiazpf51lnd0q3yrya9pqvlx9ik5r41jp2m"
   }
  },
  {
@@ -117308,8 +117818,8 @@
     20201205,
     1038
    ],
-   "commit": "1823f8431b36beae112a67f5b102e06afaaa52bf",
-   "sha256": "0mqz10ngfn2kyhm918gwx185zmmvzj47vha5dvwwkqxx28xcsfq6"
+   "commit": "6d9caa87d1ef3cf3e4ac995c15cd7aa6aecd4ee3",
+   "sha256": "0p6sxgfjh9ld5d2ylx5w8im0m2skzgdk45bcn0sran4dsvp6jf3d"
   },
   "stable": {
    "version": [
@@ -117417,15 +117927,15 @@
   "repo": "egh/zotxt-emacs",
   "unstable": {
    "version": [
-    20210222,
-    347
+    20210908,
+    402
    ],
    "deps": [
     "deferred",
     "request"
    ],
-   "commit": "45961801f9e0350d7457d0d84c5004f63aed9070",
-   "sha256": "18hi6m2ngl9yz599q5bhifafi4vz1adc06bjl0bhb3rs62vbkwk2"
+   "commit": "96a132d6b39f6bc19a58913b761d42efc198f8a4",
+   "sha256": "1qwn5ym2ljzbliy1qbafm3wzh8ayl177m3z2fvj2fy3cg9smi3bv"
   },
   "stable": {
    "version": [
