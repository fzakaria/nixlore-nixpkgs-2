From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] melpa-packages: updated 2022-11-12
Date: Tue, 08 Nov 2022 10:59:30 +0000
Message-ID: <200190.patch.a94b0cfdc0db@nixpkgs.nixlore.dev>
In-Reply-To: <200190@nixpkgs.nixlore.dev>
References: <200190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200190/commits/a94b0cfdc0dbb071726d463f0b6d6687c4296b6e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/recipes-archive-melpa.json | 856 +++++++++---------
 1 file changed, 415 insertions(+), 441 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index ec5bf637f7fc..99c329284c14 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -1893,25 +1893,25 @@
   "repo": "minad/affe",
   "unstable": {
    "version": [
-    20221011,
-    1135
+    20221109,
+    841
    ],
    "deps": [
     "consult"
    ],
-   "commit": "56aa6b3dc866872f0f3544cc2b4d616e28e6eda8",
-   "sha256": "08a9sm2n8iw80bgk82gdr39lzsrn346f87qpqyamm1z33rp6f57b"
+   "commit": "ff75fbe6f6b280815c33ed2d6694bf0ee74dd1fe",
+   "sha256": "01cza8ffx6djh1mign5bzkdvmcjrd69g3hwc3s0grpcidbqi0qic"
   },
   "stable": {
    "version": [
     0,
-    4
+    5
    ],
    "deps": [
     "consult"
    ],
-   "commit": "0982fbfee5877b2492568cce2d746b263f198db3",
-   "sha256": "01hmhg3smjni8gpyap4wmqb4ax6dxfn6jnwlpdp76imbvb9m26ma"
+   "commit": "ff75fbe6f6b280815c33ed2d6694bf0ee74dd1fe",
+   "sha256": "01cza8ffx6djh1mign5bzkdvmcjrd69g3hwc3s0grpcidbqi0qic"
   }
  },
  {
@@ -2366,16 +2366,16 @@
   "repo": "jwiegley/alert",
   "unstable": {
    "version": [
-    20220914,
-    2051
+    20221110,
+    1614
    ],
    "deps": [
     "cl-lib",
     "gntp",
     "log4e"
    ],
-   "commit": "2c11cf9374f88bfc657764afe39ec7f6bad1779d",
-   "sha256": "12iliic7ivcx4wjw0ibxw2wywjv3ywpizk7kc74akwx3r3k44sp5"
+   "commit": "730184b7923a65241fdff695485a3ad432caf201",
+   "sha256": "0xvb7rbfpwpkdqrbnnv0dy4q1gpy25lm849rf2gqqlrgdmywxafk"
   },
   "stable": {
    "version": [
@@ -2841,14 +2841,15 @@
   "url": "https://repo.or.cz/amread-mode.git",
   "unstable": {
    "version": [
-    20220519,
-    45
+    20221111,
+    845
    ],
    "deps": [
-    "cl-lib"
+    "cl-lib",
+    "pyim"
    ],
-   "commit": "21f3cf796c08625cf70d534a990f4ae2273a5d4f",
-   "sha256": "1rs5ybxh779fzb2xr0y8rhh4qzdpgrfgir4r81rpfxyhksls88xx"
+   "commit": "3ff235a6204e224d47cb0c99368e6a0f21bf8dce",
+   "sha256": "03q5rndj0ywkg3gq91rhmzwb71y2qd4yc4x5x6vsi8kfxmbv73bs"
   }
  },
  {
@@ -3647,19 +3648,19 @@
   "repo": "radian-software/apheleia",
   "unstable": {
    "version": [
-    20221025,
-    101
+    20221112,
+    350
    ],
-   "commit": "b4aa52da76b46c3c1be44cf8b312b55a6082c104",
-   "sha256": "1r37sv48yx2r3pmawq6ik294aw20sy8rs9lyrpklfqqb1dlcmd65"
+   "commit": "33d4542b58476d50f01464576664de1acea1f62f",
+   "sha256": "1gcsw3sfm4ixasfcmq2gjd878ap94sigkhis41l62y6kwzp9z63b"
   },
   "stable": {
    "version": [
     3,
-    0
+    1
    ],
-   "commit": "18ccacc5cf0806ecf11d0a3d462de1803e46a9ad",
-   "sha256": "0fpqh4wv69msfsnv3k88cai3nbja70ab5c02xf8gwfgg3613pjdd"
+   "commit": "5286b1c61c82755e9486cb210524ceed038b265f",
+   "sha256": "1145zh7nqadgz5r2llwjwgj2aciv08mn2cpp3zlf0rf3awg86yg7"
   }
  },
  {
@@ -4167,26 +4168,26 @@
   "repo": "zkry/asm-blox",
   "unstable": {
    "version": [
-    20221102,
-    500
+    20221112,
+    48
    ],
    "deps": [
     "yaml"
    ],
-   "commit": "1c850acd0e0e4c8865b687c9a70e9cba6a0222a0",
-   "sha256": "1yz41glim9ync4cmwnclr1zfrql476qsimnw597dd28hgzjx7979"
+   "commit": "374d9703afd2976736abe6a73c4d4561a3238211",
+   "sha256": "1lgy0yrvf5cx9cw95kg8w3xdy3fniagny9pv7an1lydhbfh8nn9w"
   },
   "stable": {
    "version": [
     0,
-    3,
+    4,
     0
    ],
    "deps": [
     "yaml"
    ],
-   "commit": "d73e111a0b96d335e9bca69a234bd0004dfe36f9",
-   "sha256": "1f19822ygyn07lpzfvvxhk49cjk2lc5zam1wd59whfqmpl93s0y3"
+   "commit": "374d9703afd2976736abe6a73c4d4561a3238211",
+   "sha256": "1lgy0yrvf5cx9cw95kg8w3xdy3fniagny9pv7an1lydhbfh8nn9w"
   }
  },
  {
@@ -5602,21 +5603,6 @@
    "sha256": "1hyp49bidwc53cr25wwwyzcd0cbbqzxkfcpnccimphv24qfsai85"
   }
  },
- {
-  "ename": "autotest",
-  "commit": "5fc2c4a590cbeccfb43003972a78f5d76ec4a9e7",
-  "sha256": "0f46m5pc40i531dzfnhkcn192dcs1q20y083c1c0wg2zhjcdr5iy",
-  "fetcher": "github",
-  "repo": "zenspider/elisp",
-  "unstable": {
-   "version": [
-    20190331,
-    2230
-   ],
-   "commit": "b59013510006294b5e7623522f620d5cbac95cf3",
-   "sha256": "06ij30gvpf7244xsdv14qdb86nqqahfrr20gafla764w6r1il62z"
-  }
- },
  {
   "ename": "autotetris-mode",
   "commit": "4c5c698b7dfb179f43b9fdf4652b96e2d7f8e7c6",
@@ -8742,14 +8728,14 @@
   "repo": "astoff/buffer-env",
   "unstable": {
    "version": [
-    20220811,
-    1159
+    20221110,
+    2137
    ],
    "deps": [
     "compat"
    ],
-   "commit": "9ccfbd07c4b2e2af38fe315ce7e3d905298d2fdd",
-   "sha256": "1hsf5r96pd3j4s90xym3dkrsnxqg8pwlmrj93p0xvdr493gms2a4"
+   "commit": "1817692a5a7751601e8a96d905dc94bfa6b1d485",
+   "sha256": "0pbp152275k50zgp6zhca9yq4hkrssdf9jbqr7zjb2qmq8fq9pxd"
   }
  },
  {
@@ -10056,19 +10042,19 @@
   "repo": "minad/cape",
   "unstable": {
    "version": [
-    20221022,
-    1804
+    20221109,
+    839
    ],
-   "commit": "df9067ca3b9e80f53c31ff425561710a23e74721",
-   "sha256": "0isls22xi86m0pbjg42ml2ifhbdq7zf781zk6izqkp0vrg9irarx"
+   "commit": "4b32036a6c667b445dcc001fd70a01eee8baa924",
+   "sha256": "0kcnyzksj8yglk67g1130wxzscgipm7cz2hs8mvdqpcbz4i38jny"
   },
   "stable": {
    "version": [
     0,
-    9
+    10
    ],
-   "commit": "5cd6b861b7fb88c7a0a3d5062b36631b561fea8c",
-   "sha256": "09lzzhx438s9wlpmiyyx9bbb2hlscf415f080bkz6gyw4nsdh0g4"
+   "commit": "4b32036a6c667b445dcc001fd70a01eee8baa924",
+   "sha256": "0kcnyzksj8yglk67g1130wxzscgipm7cz2hs8mvdqpcbz4i38jny"
   }
  },
  {
@@ -10865,17 +10851,17 @@
  },
  {
   "ename": "cfengine-code-style",
-  "commit": "c737839aeda583e61257ad40157e24df7f918b0f",
-  "sha256": "1ny8xvdnz740qmw9m81xnwd0gh0a516arpvl3nfimglaai5bfc9a",
+  "commit": "6a0ae196cac93c467cba4221efa8785d44049cb8",
+  "sha256": "0f155i1593dvsi4xqww3cxz21hkz0i484k7cczqycp209b69rlrg",
   "fetcher": "github",
-  "repo": "cfengine/core",
+  "repo": "cfengine/cfengine-code-style",
   "unstable": {
    "version": [
-    20171115,
-    2108
+    20171111,
+    1027
    ],
-   "commit": "10e43677e99a29d8072bb120e7cd7b9d03b1218f",
-   "sha256": "0mncl7wb2vi620snk4z01k0wdbvvd5b2nw9nlnfr9a4hkn3fg44r"
+   "commit": "92a25872a6d1de00c5bfc2b9455ccb0082bf6569",
+   "sha256": "19nv6czxbl6kpcx54bq57xr2df2dyjwjg11vwal19hy6w7yd1av1"
   },
   "stable": {
    "version": [
@@ -11708,8 +11694,8 @@
   "repo": "clojure-emacs/cider",
   "unstable": {
    "version": [
-    20221028,
-    1025
+    20221109,
+    2212
    ],
    "deps": [
     "clojure-mode",
@@ -11719,8 +11705,8 @@
     "sesman",
     "spinner"
    ],
-   "commit": "e9324acf81391f089932c657b70031ae3c3d0824",
-   "sha256": "1k05wzi2x9s36pw7hjhj6v5xjsdirsi9mz632ra1rgh6qqj41nzg"
+   "commit": "5064287ba71c4c8ede169b0f561d707f4a365c55",
+   "sha256": "01r53aclh5wf70l6kpzmnx64jm6ixx6x9c390hbdvjbif6mp8xbv"
   },
   "stable": {
    "version": [
@@ -12193,11 +12179,11 @@
   "repo": "universal-ctags/citre",
   "unstable": {
    "version": [
-    20221026,
-    1325
+    20221111,
+    1230
    ],
-   "commit": "bce7ad69e1a1947232de7368eb18e75bd159ba65",
-   "sha256": "1018bg47p3f8li2yp9n13yplrwhapxjab7hqdmvgjsns7iygc975"
+   "commit": "244501472ddf31c91cc374231849a05c86dfb1fb",
+   "sha256": "1051lqy1wbcmzdwmyqx0320mqrq64wrafk70dymyki2q9y291782"
   },
   "stable": {
    "version": [
@@ -13262,10 +13248,10 @@
     25,
     0,
     -1,
-    3
+    4
    ],
-   "commit": "b45f9b364382839995c76bc9794bb5ae8fb787b5",
-   "sha256": "1h62rkqz50c73zpwdy86rarsqqkhqcjg70y5mqn5q7bqh0mb6wm0"
+   "commit": "30c42dbbad245e54857b63faaa64c7bbec7da684",
+   "sha256": "09l3i94g8yycn3yscwc80k6qahx1zm2ph7csj439wh852a8i3rwf"
   }
  },
  {
@@ -13450,8 +13436,8 @@
   "repo": "wandersoncferreira/code-review",
   "unstable": {
    "version": [
-    20220629,
-    1215
+    20221111,
+    1212
    ],
    "deps": [
     "a",
@@ -13465,8 +13451,8 @@
     "transient",
     "uuidgen"
    ],
-   "commit": "95b36ec8e7935f96b2f3c6c9086d49cf4a72cbff",
-   "sha256": "1mplrc84a5qd6cqv0kcqm13zdmvn71g5pmilhjdagn36dsb1vn16"
+   "commit": "182c1cc6ebced5c161aa37d01142dfab7eb8e7b3",
+   "sha256": "0yi6i1ayfax5c1qmxx9xx318wg2ajp98k6r2rb8fwr8183flc993"
   },
   "stable": {
    "version": [
@@ -15534,28 +15520,27 @@
   "repo": "radian-software/prescient.el",
   "unstable": {
    "version": [
-    20220911,
-    138
+    20221112,
+    344
    ],
    "deps": [
     "company",
     "prescient"
    ],
-   "commit": "928cc72ec3dca8e9a60d356b9b8ce896ec5ff621",
-   "sha256": "1hyn000z6xy5cb2k7h8xairxvhlhk2pcc1rqabwg76jlh8qbr24w"
+   "commit": "c28bca2213efd2666b0328c29f2c26e9b603cc9a",
+   "sha256": "0156sbs4b535mcwm44qjr8lx48svmjvdqh8c8hr6d0l709f27yq3"
   },
   "stable": {
    "version": [
-    5,
-    2,
-    1
+    6,
+    0
    ],
    "deps": [
     "company",
     "prescient"
    ],
-   "commit": "07d61b7779c4cca3009390383e7f98a55de7e17e",
-   "sha256": "0z97d7nnl1hgxj4fsvgw3hb3j4dc9wkdq2vq3dw607f29lwqiadk"
+   "commit": "c28bca2213efd2666b0328c29f2c26e9b603cc9a",
+   "sha256": "0156sbs4b535mcwm44qjr8lx48svmjvdqh8c8hr6d0l709f27yq3"
   }
  },
  {
@@ -16178,26 +16163,26 @@
   "repo": "mkcms/compiler-explorer.el",
   "unstable": {
    "version": [
-    20220807,
-    1136
+    20221108,
+    825
    ],
    "deps": [
     "request"
    ],
-   "commit": "04da0fd822d7e9eca82c993c99f6318df824b652",
-   "sha256": "0f9lmwjh644cnifk8wmsv36rwi3zvc8x1g9sm0rqh0mq4fxbgcka"
+   "commit": "36a2cbf0863d4563096546c38ff26db3d7a3e18c",
+   "sha256": "0529mwqp5p0lca010dxvjs1ka9fjbywpl0yii71wqc6rbc1kblvi"
   },
   "stable": {
    "version": [
     0,
-    1,
+    2,
     0
    ],
    "deps": [
     "request"
    ],
-   "commit": "0195db82b767e9defa36a2e298e6ac4aa4b47e69",
-   "sha256": "1ky63d2szw4sfgjd8xyfxswg2x7b8vnqnly6h1yisxc17994vl4v"
+   "commit": "36a2cbf0863d4563096546c38ff26db3d7a3e18c",
+   "sha256": "0529mwqp5p0lca010dxvjs1ka9fjbywpl0yii71wqc6rbc1kblvi"
   }
  },
  {
@@ -16232,8 +16217,8 @@
   "repo": "emacs-php/composer.el",
   "unstable": {
    "version": [
-    20200616,
-    1717
+    20221111,
+    1808
    ],
    "deps": [
     "f",
@@ -16241,8 +16226,8 @@
     "s",
     "seq"
    ],
-   "commit": "7c7f89df226cac69664d7eca5e913b544dc475c5",
-   "sha256": "0iyajdlp95mii462xqy6fqbv5q7vai3ya4jip8433zwwr2pkdbsr"
+   "commit": "6a6e3eb46b4ae380f9f56362d6525d6725fc1b0a",
+   "sha256": "0qf73cgy7jmchk8hvabg7v07wq0scfdm06vsbf1m2ds5zq8lcbnb"
   },
   "stable": {
    "version": [
@@ -16480,14 +16465,14 @@
   "repo": "minad/consult",
   "unstable": {
    "version": [
-    20221020,
-    2154
+    20221109,
+    836
    ],
    "deps": [
     "compat"
    ],
-   "commit": "3226c1a01e0a2a4352b2c885b8f4eb22610d99af",
-   "sha256": "0cx03ia2wvfhacj7lq8gsqv8axjs936gd2gjndw1ilwyzmrq0lnd"
+   "commit": "6d1342002bd82debe46ea88e9f49d15aa9a0bb49",
+   "sha256": "0bf3klk1cva3kii8fl15fi8rdskh36an26fg2z2n5hhzldznyp4q"
   },
   "stable": {
    "version": [
@@ -16642,27 +16627,27 @@
   "repo": "minad/consult-flycheck",
   "unstable": {
    "version": [
-    20221002,
-    1838
+    20221109,
+    842
    ],
    "deps": [
     "consult",
     "flycheck"
    ],
-   "commit": "1d43437c1f8305051954b972aa9dd18413b3379b",
-   "sha256": "0kq5sh2dxavsxhgahdlz3fd4wb05z9swgz1f1p7c8zrsvd5jf2kn"
+   "commit": "7a10be316d728d3384fa25574a30857c53fb3655",
+   "sha256": "1xg46wynfabk4pd7z7lk7d8x8rwlqk8dxjg4aki5dv6il1swg4cs"
   },
   "stable": {
    "version": [
     0,
-    8
+    9
    ],
    "deps": [
     "consult",
     "flycheck"
    ],
-   "commit": "92b259e6a8ebe6439f67d3d7ffa44b7e64b76478",
-   "sha256": "15lihfdjdp5ynmq0g8wkq8dhb2jdlvfcqbb2ap588igi5vax3glz"
+   "commit": "7a10be316d728d3384fa25574a30857c53fb3655",
+   "sha256": "1xg46wynfabk4pd7z7lk7d8x8rwlqk8dxjg4aki5dv6il1swg4cs"
   }
  },
  {
@@ -16774,16 +16759,16 @@
   "repo": "mclear-tools/consult-notes",
   "unstable": {
    "version": [
-    20221105,
-    2242
+    20221108,
+    1835
    ],
    "deps": [
     "consult",
     "dash",
     "s"
    ],
-   "commit": "b2d6479715c89967d904d2577022ed6089aabd66",
-   "sha256": "14sbbisgwcmb5zr5z6k53kc057zl45hcynj4j60il4ddimgzky24"
+   "commit": "92f54a5fe345d390a11acf9008661fe73ae28539",
+   "sha256": "0rc5cj6x4basnlvrndnwph0bk6drk07mh8chhrrh4pqlw9nv089f"
   }
  },
  {
@@ -18790,19 +18775,19 @@
   "repo": "radian-software/ctrlf",
   "unstable": {
    "version": [
-    20220911,
-    6
+    20221112,
+    340
    ],
-   "commit": "e4bd61ef59f10b3c6bd480041396c21bf62174ec",
-   "sha256": "1lkl4b24bdnmv66kk3zgl7c9y47r827rj4dsyk7vzi836sa32qci"
+   "commit": "9b4cf6c79a961f2bfbb949805aa300fcf1eb40a6",
+   "sha256": "061id540spjycgy2xshj8kwgdngkjinznhx2qp5pmqzzx7z7rpfb"
   },
   "stable": {
    "version": [
     1,
-    5
+    6
    ],
-   "commit": "495b9bc1002d27356929c101c458e69e4201e214",
-   "sha256": "1nd1yk86s0dyf87q77dg724f6629p270q3ar85jgp8gclw5plvyz"
+   "commit": "9b4cf6c79a961f2bfbb949805aa300fcf1eb40a6",
+   "sha256": "061id540spjycgy2xshj8kwgdngkjinznhx2qp5pmqzzx7z7rpfb"
   }
  },
  {
@@ -19476,8 +19461,8 @@
   "repo": "jyp/dante",
   "unstable": {
    "version": [
-    20221031,
-    1841
+    20221111,
+    1506
    ],
    "deps": [
     "company",
@@ -19488,8 +19473,8 @@
     "lcr",
     "s"
    ],
-   "commit": "9c9927d35ca31603ab0e99d1fc529da41d7a79bf",
-   "sha256": "1g25cbhgx0blhpxx1hg6y8swlf5601xwhsc4nwmx0ngvz1v0h26x"
+   "commit": "cceb89bb218fb69371c41838c94a5c3270bf7448",
+   "sha256": "1jpi0bjh4pplpq3xfmwa61xvcs4km7n6mx9qb7syfd4hr3s5zqvh"
   },
   "stable": {
    "version": [
@@ -20919,11 +20904,11 @@
   "repo": "niklaseklund/detached.el",
   "unstable": {
    "version": [
-    20221107,
-    1803
+    20221111,
+    1152
    ],
-   "commit": "7f70f00340f11d41fa3d561787386f3e70cef75b",
-   "sha256": "0n28phgs7j6pz3qjbhc4bhffdmxb4bliw75dibydbca18kd4wb9m"
+   "commit": "b4e3f1933c21878f34dd22efabb7ec2a76cd1096",
+   "sha256": "0aavqkgl8g3vx3941gzhjp2zd0pxpav7hmik9f6xskl2k8fqkgip"
   },
   "stable": {
    "version": [
@@ -23741,28 +23726,28 @@
   "repo": "seagle0128/doom-modeline",
   "unstable": {
    "version": [
-    20221107,
-    225
+    20221111,
+    711
    ],
    "deps": [
     "compat",
     "shrink-path"
    ],
-   "commit": "4729f2babbbd6a7ab02ee8f21290ae2625cb9b72",
-   "sha256": "08ha06irkzlby6ds5pvbclffh9zk93nsvb24w1gijdq679m5whgr"
+   "commit": "440fd160b4dff530465938bed40094a0d413fc11",
+   "sha256": "0ablv6fyqb6mzzk7iyx24nj5xmmmhw7kqmi2xldjv0a7aplmxbqr"
   },
   "stable": {
    "version": [
     3,
     3,
-    1
+    2
    ],
    "deps": [
     "compat",
     "shrink-path"
    ],
-   "commit": "156b02445c3360added80009ab3c1a33dd88c5d9",
-   "sha256": "0p728hbphfch6kmkjxm1qwxrwz6l94s3sj7wl1wc4mp82zrdsi15"
+   "commit": "aa0e2ddbaa5703d85a8ffea85979aa9a2db9eeb5",
+   "sha256": "1v24hiqs4zbq613vanixgng9cx697di63jpafpmjlsripjfvk1qp"
   }
  },
  {
@@ -26937,11 +26922,11 @@
   "repo": "doublep/eldev",
   "unstable": {
    "version": [
-    20221101,
-    2209
+    20221111,
+    1951
    ],
-   "commit": "dc3f73c38a31567fce8db529da238151aa44c307",
-   "sha256": "195dbpjw9gjgphpksb3j85ljaz3w0m03i2qp2vxbbxfb8x829hvn"
+   "commit": "00b29384e96c49375112613939e333d46565b310",
+   "sha256": "14d9a617qj6yrwfi5gg1prcd9ibmns21m08n78rsv61xg9c2f1iz"
   },
   "stable": {
    "version": [
@@ -29004,11 +28989,11 @@
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20221023,
-    1837
+    20221111,
+    143
    ],
-   "commit": "9796324be854889d32b6c7e301c9274e9dd50146",
-   "sha256": "1q0hs9i4vnhryar8cqg7pjgsa7msqn7fgny5s7lszm45rq3m2fhj"
+   "commit": "2aba953bf11f01b8ac9b2f44d151335eaf09802f",
+   "sha256": "0fd3x4f5dbm4bhqq3g2z03w6fb2zrrlvw6zxl39ldmq5gmparfbn"
   },
   "stable": {
    "version": [
@@ -29179,11 +29164,11 @@
   "repo": "smihica/emmet-mode",
   "unstable": {
    "version": [
-    20210820,
-    1124
+    20221111,
+    329
    ],
-   "commit": "0d03a59201383f37632f718012bd835222d11a8d",
-   "sha256": "1y1wna9pisnzqg4h7db6vhjzgf5bi9vv9xra5b6y7asimg8jxk2b"
+   "commit": "63b6932603184956b5ea8919036d2b307b48d7fd",
+   "sha256": "1g0fvp98w23dsyi75idyv4jf90635z80hchd1k13pychla6bw76j"
   },
   "stable": {
    "version": [
@@ -31620,11 +31605,11 @@
   "repo": "emacs-ess/ESS",
   "unstable": {
    "version": [
-    20221105,
-    1918
+    20221108,
+    1714
    ],
-   "commit": "97911d3d645da5989ce9bd33610194c2141921b6",
-   "sha256": "1b1shh56jv3wzwhyqzshlg9wlhxs0vzi40h5gpn8lvv12qbp1hzw"
+   "commit": "7ec23bf341c23445c98f5e1faf6a1369b92f2e9f",
+   "sha256": "0g0gp2f5a1p4vh60yispyq4ilq744j5qa3bds362f9cwcf32q7cw"
   },
   "stable": {
    "version": [
@@ -32253,15 +32238,15 @@
   "repo": "emacs-evil/evil",
   "unstable": {
    "version": [
-    20221105,
-    18
+    20221109,
+    2247
    ],
    "deps": [
     "cl-lib",
     "goto-chg"
    ],
-   "commit": "c59f2c09c63de5f001c19f8513a19dfc72858e75",
-   "sha256": "0pchhziifbzjfhs5zszkaqbwxmsdm8rgcv0m7nyca1zr0409wmx6"
+   "commit": "7c3343cef739ae223eb3ca991897d97f2d017462",
+   "sha256": "1wcm5v6rfvql04jkwyc1r87kj0pf683yj10cb5kbg8ijwzyqca4j"
   },
   "stable": {
    "version": [
@@ -34239,10 +34224,10 @@
  },
  {
   "ename": "ewal-doom-themes",
-  "commit": "b95fa8694bd49595da9fb56454e6539e76feff97",
-  "sha256": "0fn1ds2w7zcfqrcn9p74sz4hkccwg4xf8dbcgxg9sxzl89waya4b",
+  "commit": "9a6ca6eda4e8c94950af90d7d2889c7603597e83",
+  "sha256": "0hbrb05aja245zzkbcgm8ri5l6jkk8lv6kygmgm2b5klswg4vacx",
   "fetcher": "github",
-  "repo": "wurosh/ewal",
+  "repo": "cyruseuros/ewal",
   "unstable": {
    "version": [
     20200922,
@@ -35876,8 +35861,8 @@
   "repo": "knpatel401/filetree",
   "unstable": {
    "version": [
-    20220312,
-    1650
+    20221108,
+    236
    ],
    "deps": [
     "dash",
@@ -35885,8 +35870,8 @@
     "seq",
     "transient"
    ],
-   "commit": "9125e5b7ebbb99b8c007018fcfd5034e7ac6630d",
-   "sha256": "1gwx52498q6yg8vyfdw4mrxjj49cbcaf9r95rl2dcms9rb9s5rqv"
+   "commit": "1c48ef63a639bfe1ae4d5095725ef88a3f2c590d",
+   "sha256": "1y20zz6n72g4bqlfxfjlc7zgpf2qpd7q6qn13bvrn47104v9qjli"
   }
  },
  {
@@ -37089,8 +37074,8 @@
   "repo": "flycheck/flycheck",
   "unstable": {
    "version": [
-    20221104,
-    549
+    20221110,
+    824
    ],
    "deps": [
     "dash",
@@ -37098,8 +37083,8 @@
     "pkg-info",
     "seq"
    ],
-   "commit": "5f31d75af803e541684eb606fa9831106b02039c",
-   "sha256": "038qp162fzdlfsdxxgm9v3r2ijbhm9cs7rkg26vn4355rs1jgajh"
+   "commit": "15559e8243b81d63c63f62a42d251f2db9e4995d",
+   "sha256": "1pn5mqjd76898n9d60ym1jklswnmficz9d1h5zcfjzs9hnq3np3x"
   },
   "stable": {
    "version": [
@@ -38150,8 +38135,8 @@
   "repo": "flycheck/flycheck-haskell",
   "unstable": {
    "version": [
-    20220426,
-    2358
+    20221111,
+    59
    ],
    "deps": [
     "dash",
@@ -38160,8 +38145,8 @@
     "let-alist",
     "seq"
    ],
-   "commit": "d92dea78fb8638f7c27a3eb925d84c669fb257dd",
-   "sha256": "0sv8k40h4qxlfwz2g8qzrri5vwwan5aadk9snaif10ix84zyfzbn"
+   "commit": "50425a8b96fea84ea15940a4a07b184e43bb8e7a",
+   "sha256": "088w5f8zw01lr4h6dzdnl36hg5ijln9mknwp7ydvl1scw6v4clf0"
   },
   "stable": {
    "version": [
@@ -39774,15 +39759,15 @@
   "repo": "mohkale/flymake-collection",
   "unstable": {
    "version": [
-    20221103,
-    1504
+    20221111,
+    1815
    ],
    "deps": [
     "flymake",
     "let-alist"
    ],
-   "commit": "cdac31a3f7de0a6436e39ef7bd68d7defab98e8f",
-   "sha256": "1jhwzs1swj5srvk5c7yvafphlq5bih26lr9n9hagq989avl4v7a4"
+   "commit": "976ac70153a0a18da22e068c740c3394bec28545",
+   "sha256": "1zxbks772vq4pj289n11fm79f7xk4iy69z99wvvmy4mv9mim5hrv"
   },
   "stable": {
    "version": [
@@ -42477,14 +42462,14 @@
   "repo": "factor/factor",
   "unstable": {
    "version": [
-    20211221,
-    2127
+    20221108,
+    1757
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "f93602c02915dc97014f77ffbdef778376002996",
-   "sha256": "0c8315a1hdvlbmz268hr2sdmswj34yha7y23ashv4l6n11dan5xs"
+   "commit": "8c9bb02fe3c958d657857117825a83548cdfe2f0",
+   "sha256": "1gjbz95nzv348qnj76pxgmc3515sv4zw59axkhbp841cfjkd091g"
   },
   "stable": {
    "version": [
@@ -44276,16 +44261,16 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20221101,
-    2237
+    20221106,
+    1128
    ],
    "deps": [
     "compat",
     "transient",
     "with-editor"
    ],
-   "commit": "2a5815fee1ed091751b8bbfa242f7a78d7e5e039",
-   "sha256": "0pcmcmcgd1zwxqafbhlpnc4qcd0r8xhj138m48maw91brap97h1q"
+   "commit": "161ab485209ecd0f304e16ca95f8a145327e7ffe",
+   "sha256": "0dm68s284ybcqr626d2fhfc6icyb1c0yrbmmdbwr0vdlc0zv1iha"
   },
   "stable": {
    "version": [
@@ -44704,14 +44689,14 @@
   "repo": "pidu/git-timemachine",
   "unstable": {
    "version": [
-    20220920,
-    828
+    20221109,
+    2051
    ],
    "deps": [
     "transient"
    ],
-   "commit": "77a3e7239fd8c194eee4b35f66f63bffdcd66ce6",
-   "sha256": "1k1rsfdj0kvacii2lkhrb8vdhvbagsgrn4xxvzrcp5zwrcj6rs2d"
+   "commit": "d8ffd0d7cc4ab3dd7de494c9ea36dfd99e2744fa",
+   "sha256": "1vg29wwzpkd5qf3z2xsl34cfmyh1gq7pf2nz335ln5nfkzz4jnbc"
   },
   "stable": {
    "version": [
@@ -45754,11 +45739,11 @@
   "repo": "emacs-gnuplot/gnuplot",
   "unstable": {
    "version": [
-    20220913,
-    1152
+    20221111,
+    821
    ],
-   "commit": "d50c352b23d921ca94bbb4219b3c99697fbcd435",
-   "sha256": "1qwcb4qyqqh74fl37wgmvjkzw41mkd97i8wf7xg8jqjpzzhnxsk3"
+   "commit": "72e70e309978f48cf4724cd99e78d09331f7acee",
+   "sha256": "0ms993dhrdnj1c4y3c02ls21myms43ndyrq3g2abzlr7n6jd60sn"
   },
   "stable": {
    "version": [
@@ -46599,11 +46584,11 @@
   "repo": "lorniu/go-translate",
   "unstable": {
    "version": [
-    20221107,
-    1605
+    20221112,
+    616
    ],
-   "commit": "d2299f0a926d7765ce05e0eff37bedc0e4be9239",
-   "sha256": "1n9fgm8p5qja2zb7a2zha36q8kyg20zprnj7hlp86i5r08ib1a3w"
+   "commit": "6fd5c0a32cfc90df950f6b6921e5de77eb1f0016",
+   "sha256": "1yhdw0qxg01gyw575flm23yhi3r9ixvsc0s32dz3nbggfxzhf0fb"
   },
   "stable": {
    "version": [
@@ -46637,11 +46622,11 @@
   "repo": "emacsorphanage/god-mode",
   "unstable": {
    "version": [
-    20221104,
-    448
+    20221109,
+    707
    ],
-   "commit": "c4aea10fb278d5ddbdd047c211444eb1b0b5da60",
-   "sha256": "1ydk1ihspmciyd0c9gk56m5qqdz2z5yzf6q6nv91qadrcm2fq0qj"
+   "commit": "49c1a1753188e5b2788b8c1f1f9fbd1264460bab",
+   "sha256": "0h1kfvr4zahk8ihvri1r16b2nkg3dg3524ic64c6w0jing2gr37c"
   },
   "stable": {
    "version": [
@@ -47351,7 +47336,7 @@
     929
    ],
    "commit": "3019f86e555ee94388795a0475cfa213e3897bbb",
-   "sha256": "PpdaJ5ccAEwS7uC7YkDP4++ZexG7goDXsFEcHZhDdJ4="
+   "sha256": "17kl8fc1s72in3bq10mv25xrkvz3rx065fz0xq94q00wjwkmm5ry"
   },
   "stable": {
    "version": [
@@ -47360,7 +47345,7 @@
     1
    ],
    "commit": "3019f86e555ee94388795a0475cfa213e3897bbb",
-   "sha256": "PpdaJ5ccAEwS7uC7YkDP4++ZexG7goDXsFEcHZhDdJ4="
+   "sha256": "17kl8fc1s72in3bq10mv25xrkvz3rx065fz0xq94q00wjwkmm5ry"
   }
  },
  {
@@ -49323,28 +49308,28 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20221107,
-    1658
+    20221111,
+    1942
    ],
    "deps": [
     "helm-core",
     "popup"
    ],
-   "commit": "8ed0ab7762ad76da02d8832aa18d03e1288ea6d5",
-   "sha256": "0vhmh2iyv079sj84m17rhj8v498kqiywszds3z3n3hyzgd6cqpx4"
+   "commit": "dd72b3281afb38eaedd1e0015ab3c92d8ab7ef8f",
+   "sha256": "1gk4bq6ilbra85nlvr9hsj0h23bbrks6aryx5wsh8xkgaygw1plr"
   },
   "stable": {
    "version": [
     3,
     8,
-    8
+    9
    ],
    "deps": [
     "helm-core",
     "popup"
    ],
-   "commit": "0a9a1e32cf130d181b26e23919402c8c25f41996",
-   "sha256": "1i8hbdp5sg99h3imqydk4wd7mqsa04113yavk5sx1wgc17jm1l42"
+   "commit": "dd72b3281afb38eaedd1e0015ab3c92d8ab7ef8f",
+   "sha256": "1gk4bq6ilbra85nlvr9hsj0h23bbrks6aryx5wsh8xkgaygw1plr"
   }
  },
  {
@@ -50229,26 +50214,26 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20221106,
-    1821
+    20221111,
+    1942
    ],
    "deps": [
     "async"
    ],
-   "commit": "27d21f76371c46ed61cbd744011ba4666af449a5",
-   "sha256": "0vh3hngfac3gnz0wiwp9spwav76fraz87g135lxh0p4pysxby6k0"
+   "commit": "dd72b3281afb38eaedd1e0015ab3c92d8ab7ef8f",
+   "sha256": "1gk4bq6ilbra85nlvr9hsj0h23bbrks6aryx5wsh8xkgaygw1plr"
   },
   "stable": {
    "version": [
     3,
     8,
-    8
+    9
    ],
    "deps": [
     "async"
    ],
-   "commit": "0a9a1e32cf130d181b26e23919402c8c25f41996",
-   "sha256": "1i8hbdp5sg99h3imqydk4wd7mqsa04113yavk5sx1wgc17jm1l42"
+   "commit": "dd72b3281afb38eaedd1e0015ab3c92d8ab7ef8f",
+   "sha256": "1gk4bq6ilbra85nlvr9hsj0h23bbrks6aryx5wsh8xkgaygw1plr"
   }
  },
  {
@@ -54095,8 +54080,8 @@
   "repo": "Wilfred/helpful",
   "unstable": {
    "version": [
-    20221024,
-    134
+    20221108,
+    2042
    ],
    "deps": [
     "dash",
@@ -54104,8 +54089,8 @@
     "f",
     "s"
    ],
-   "commit": "60c1cd49f72e930b8796e5644bd222e8fc466740",
-   "sha256": "076i46567ck2l991py3vq9w1qyxf3vp16kv8sw95lfabxc4cdh05"
+   "commit": "dc4e356b55212f67c7022f3aec4f5986a23d5d5e",
+   "sha256": "18dy3nxdnxz3wyr4hza9jcv4agsyyqf82jp6jdqcj13kncfl9gn5"
   },
   "stable": {
    "version": [
@@ -57109,15 +57094,15 @@
   "repo": "idris-hackers/idris-mode",
   "unstable": {
    "version": [
-    20220609,
-    1232
+    20221111,
+    1219
    ],
    "deps": [
     "cl-lib",
     "prop-menu"
    ],
-   "commit": "9bc7697406f719258d93835df3c1761efbfecaa7",
-   "sha256": "1d1f7kx0fw632js7qd1sra5wbpwyamcqs5wpzhyynmr5ybb0vyl7"
+   "commit": "ea83139b3981113f3b2115ea3c3efd3d7af6ca89",
+   "sha256": "0l2n0rypmi10i6vqc7v9m1wrlbxl6valjc9mk15mpf0isrv9x2bn"
   },
   "stable": {
    "version": [
@@ -58569,11 +58554,11 @@
   "repo": "BlueFlo0d/insecure-lock",
   "unstable": {
    "version": [
-    20221104,
-    143
+    20221111,
+    2002
    ],
-   "commit": "808b211244886a5c94b22adbb9b3d0fc397c5b7c",
-   "sha256": "1a77n9f0iwvb6dlq3541065rayipyw1fnvrsv6xfvplmjbpbfzgr"
+   "commit": "2750190c70ebf564fe142ab5ee7e44675609b06a",
+   "sha256": "0929nkdz3xdkk2mvprxkzjyi6wnljwvlp7wg2fl014w46izs4kkg"
   }
  },
  {
@@ -59995,28 +59980,27 @@
   "repo": "radian-software/prescient.el",
   "unstable": {
    "version": [
-    20220601,
-    1652
+    20221112,
+    344
    ],
    "deps": [
     "ivy",
     "prescient"
    ],
-   "commit": "07d61b7779c4cca3009390383e7f98a55de7e17e",
-   "sha256": "0z97d7nnl1hgxj4fsvgw3hb3j4dc9wkdq2vq3dw607f29lwqiadk"
+   "commit": "c28bca2213efd2666b0328c29f2c26e9b603cc9a",
+   "sha256": "0156sbs4b535mcwm44qjr8lx48svmjvdqh8c8hr6d0l709f27yq3"
   },
   "stable": {
    "version": [
-    5,
-    2,
-    1
+    6,
+    0
    ],
    "deps": [
     "ivy",
     "prescient"
    ],
-   "commit": "07d61b7779c4cca3009390383e7f98a55de7e17e",
-   "sha256": "0z97d7nnl1hgxj4fsvgw3hb3j4dc9wkdq2vq3dw607f29lwqiadk"
+   "commit": "c28bca2213efd2666b0328c29f2c26e9b603cc9a",
+   "sha256": "0156sbs4b535mcwm44qjr8lx48svmjvdqh8c8hr6d0l709f27yq3"
   }
  },
  {
@@ -63812,8 +63796,8 @@
   "repo": "abrochard/kubel",
   "unstable": {
    "version": [
-    20220909,
-    2022
+    20221112,
+    240
    ],
    "deps": [
     "dash",
@@ -63821,8 +63805,8 @@
     "transient",
     "yaml-mode"
    ],
-   "commit": "723736950beafd7d611fa42790ffc41ec202abd9",
-   "sha256": "157bvdc6qmbx0ml26l42ix1r437hi09mc0pyi7831lx83aslsb56"
+   "commit": "ca6c3f84cefaf1287e432f2f3b4bdf630edd3bac",
+   "sha256": "0y3f1c4fbzy0yb5n986bzmgkkaxhgw06wxjvla4mkln6hccnxdia"
   },
   "stable": {
    "version": [
@@ -66429,14 +66413,14 @@
   "repo": "Atreyagaurav/litex-mode",
   "unstable": {
    "version": [
-    20221023,
-    2254
+    20221108,
+    300
    ],
    "deps": [
     "units-mode"
    ],
-   "commit": "8141679de6779b13d1ee50102f43f8637ce8243d",
-   "sha256": "0dyrf3bz17zj4h814wmpsppb5m2bwr4s0nrph1zqamffq35mdsga"
+   "commit": "72e20233db66cb37306bdc066c68e6d7086ab3c4",
+   "sha256": "017lqavwks3f0q71aw0mw45k79d0ydjfdn2l9i66bmvdms5bjih5"
   },
   "stable": {
    "version": [
@@ -67151,11 +67135,11 @@
   "repo": "0x60df/loophole",
   "unstable": {
    "version": [
-    20221106,
-    941
+    20221110,
+    1449
    ],
-   "commit": "c78c95f6f9624f45839d6528a76bb3fe753e2c7b",
-   "sha256": "0fdvaivy66089bminxw6yb4fy4sya9fjrlv5g4w9261ch10zg8ja"
+   "commit": "5fdb2bf6fe04d8e121643638cfccfbe77761cace",
+   "sha256": "1mi15wwpq3v3j6yr6viy1f4x36p73k439qigxrm6039fpbfqsv3y"
   },
   "stable": {
    "version": [
@@ -67314,8 +67298,8 @@
   "repo": "emacs-lsp/lsp-dart",
   "unstable": {
    "version": [
-    20221107,
-    1539
+    20221108,
+    1242
    ],
    "deps": [
     "dap-mode",
@@ -67327,14 +67311,14 @@
     "lsp-mode",
     "lsp-treemacs"
    ],
-   "commit": "1cd9e746789ba3bd9a838bb52ea43026b092a103",
-   "sha256": "0awk0k3rfcsn8k3ryg4sldsg0a29bxy6yhxdjxy3i4ly8w3psv46"
+   "commit": "cc6c51b1e7887736c08260dbbcd28215c019a67a",
+   "sha256": "1cq730i2nnj1xyxr2f9kc0y2w7abmnhn6ga05f57wzy2bnx5vhi5"
   },
   "stable": {
    "version": [
     1,
     24,
-    0
+    1
    ],
    "deps": [
     "dap-mode",
@@ -67346,8 +67330,8 @@
     "lsp-mode",
     "lsp-treemacs"
    ],
-   "commit": "62f98e7dcd76b304644400c212eb027ef90543a4",
-   "sha256": "0pmfmipfn8p9cr3572jqmjicpw04gln594h5bgqffxs79qk3kqg1"
+   "commit": "cc6c51b1e7887736c08260dbbcd28215c019a67a",
+   "sha256": "1cq730i2nnj1xyxr2f9kc0y2w7abmnhn6ga05f57wzy2bnx5vhi5"
   }
  },
  {
@@ -67750,8 +67734,8 @@
   "repo": "emacs-lsp/lsp-mode",
   "unstable": {
    "version": [
-    20221107,
-    1917
+    20221109,
+    1221
    ],
    "deps": [
     "dash",
@@ -67761,8 +67745,8 @@
     "markdown-mode",
     "spinner"
    ],
-   "commit": "1c92e7fef392c9e824ba03cc447739233f2280a0",
-   "sha256": "08s4ri9vy4l0mab6gkfs670cxzfk3fsp44qxsacs53yprcb6i3xn"
+   "commit": "3195c4e0d06e77e9c0185a6251c71c29281c80a9",
+   "sha256": "0zwp38sjrf6ygsyzpzd2xqbyx6kgbfi87rz2z864w6kladq3zw2a"
   },
   "stable": {
    "version": [
@@ -70463,16 +70447,16 @@
   "repo": "martianh/mastodon.el",
   "unstable": {
    "version": [
-    20221107,
-    1258
+    20221110,
+    1948
    ],
    "deps": [
     "persist",
     "request",
     "ts"
    ],
-   "commit": "e61ba4cccfeddce5fe0f2b4a43cbd444861cf31e",
-   "sha256": "1307x7vqv5a1cm9i3pv2jfgh47nvvr913ndvpbkkcg91jvy7lwk3"
+   "commit": "404d2fce2a5a975888a499aa224c81e862f60b82",
+   "sha256": "0mqah8jfi1v97ia408a9750zwhsh95k3vfh1p3fjs2v5lx900vb6"
   },
   "stable": {
    "version": [
@@ -74577,11 +74561,11 @@
   "repo": "NinjaTrappeur/my-repo-pins",
   "unstable": {
    "version": [
-    20220726,
-    813
+    20221111,
+    1020
    ],
-   "commit": "f460f17c524db2c815966a0b1ffe86ac450d4908",
-   "sha256": "1ma1fgnka7v03jf0vn0fxn137k0gj4i9c58a34d7gqf6i2j7wajn"
+   "commit": "98500ddde2d9c1e19ec319a7bab28bd2eb0dbcab",
+   "sha256": "0gnqb1n1cxrbr3cfgnnjrzkq9pmrnn2zbrpig63p9vgffs3xr2hd"
   },
   "stable": {
    "version": [
@@ -76055,15 +76039,15 @@
   "repo": "NixOS/nix-mode",
   "unstable": {
    "version": [
-    20221031,
-    1601
+    20221109,
+    17
    ],
    "deps": [
     "magit-section",
     "transient"
    ],
-   "commit": "b76c8477941429aae6ebe42448f1c75d28bc842f",
-   "sha256": "0gsqclywm8vhpzx7i8la57h7yj1wpj2aq15hp8f2ap832xi2vfp3"
+   "commit": "127d76202f10973e5af760fdb7804cc55cf51152",
+   "sha256": "1vaw5mc551ikgfqrww2v4njh16nxka9jacymga3v1mhzfw5gmqjk"
   },
   "stable": {
    "version": [
@@ -77909,14 +77893,15 @@
   "repo": "juergenhoetzel/ob-fsharp",
   "unstable": {
    "version": [
-    20170618,
-    1429
+    20221112,
+    1135
    ],
    "deps": [
-    "fsharp-mode"
+    "fsharp-mode",
+    "seq"
    ],
-   "commit": "65ec2b626ac55313d8a04e746940370f615fed1e",
-   "sha256": "12k6z3zsh8av3avhl2a62v475bpxpcdy56v8i248bv1wgd3ma2mi"
+   "commit": "fee0042f14edc32c33fb8bfc9599bb7b5c529c29",
+   "sha256": "1bv424y22lssmhv8l6zbibv1zcnasncyjkbhd3mg6x6znkq0c680"
   }
  },
  {
@@ -78838,8 +78823,8 @@
   "repo": "licht1stein/obsidian.el",
   "unstable": {
    "version": [
-    20221102,
-    1643
+    20221110,
+    1824
    ],
    "deps": [
     "dash",
@@ -78848,14 +78833,14 @@
     "s",
     "yaml"
    ],
-   "commit": "7365533a5d1abbecd2e3dfb1091a83196e2d8bde",
-   "sha256": "0ny7iq6xplds1rdzm66hqs6rzglqm0d9qzgnbspiyq7z89m6lwhw"
+   "commit": "749583cf04c8e703ff1e1094792c0a52d493c8ed",
+   "sha256": "1574yz9jzs7q4mi0h748wra27i3h82vbsn24gl7nyvzkpiipj8ja"
   },
   "stable": {
    "version": [
     1,
     1,
-    7
+    8
    ],
    "deps": [
     "dash",
@@ -78864,8 +78849,8 @@
     "s",
     "yaml"
    ],
-   "commit": "d5431f131668d7d55708f46ee9836d2b4ad35c2f",
-   "sha256": "01dhl0da5iwwr78cfjlch8sdgw02kcy9ab13m0ivybfnja829mfn"
+   "commit": "a8925d3674dd0928895f4dca824e7cba0f031c72",
+   "sha256": "0qzs8n3lp0ab0gfv874px4ki1mym557j81qbgxniw8n3qhcklqnx"
   }
  },
  {
@@ -79605,11 +79590,11 @@
   "repo": "ProofGeneral/opam-switch-mode",
   "unstable": {
    "version": [
-    20221101,
-    1944
+    20221109,
+    2306
    ],
-   "commit": "5f3d2102ae6e38a4220e7c7c2d15acc795b94866",
-   "sha256": "1y4l56c5swrng5ig4kz31p88xm44ag3lycd06c9x10zdv5acrzqk"
+   "commit": "dea35145a39b80b7d1df217395928d76abab0b13",
+   "sha256": "196x7nk7669xpcadl7dcs2mjqc9b5sml2kpqsb3dqw5b5rww82ih"
   }
  },
  {
@@ -81679,8 +81664,8 @@
   "repo": "yangsheng6810/org-latex-impatient",
   "unstable": {
    "version": [
-    20210409,
-    2251
+    20221111,
+    623
    ],
    "deps": [
     "dash",
@@ -81688,8 +81673,8 @@
     "posframe",
     "s"
    ],
-   "commit": "39f22dc98cb8268af67c6df71778ec5784d2b683",
-   "sha256": "14rjgdl941kja3hndc55q3c65fi7plviirxihffkw498h0vkbyhs"
+   "commit": "031025a8be9bf7255aa047388d027642cd2d6183",
+   "sha256": "1hr4xk89zphahaa8n1fjwf6y7bfvnn30ck8pysjlfwa5510fpw0w"
   }
  },
  {
@@ -84163,11 +84148,11 @@
   "repo": "flexibeast/org-vcard",
   "unstable": {
    "version": [
-    20220206,
-    1209
+    20221111,
+    328
    ],
-   "commit": "bdaebcb4ef44c155a92d9c89a21a1d29019ee026",
-   "sha256": "1djpjs0v0w6drqpi39y58hs563rqszcfwmldnwcmyp3f3cgqd8k3"
+   "commit": "92345fa9f1e1f928278a654ac5ad57d22d74dbef",
+   "sha256": "1yd5ff89lss0dcnqkgmcb30bb719lixcad4pfkggpssnnix998rv"
   },
   "stable": {
    "version": [
@@ -88905,11 +88890,11 @@
   "repo": "emarsden/pg-el",
   "unstable": {
    "version": [
-    20221029,
-    1055
+    20221111,
+    756
    ],
-   "commit": "5a6209750453b742c56482d0e9eb6dd8b251d43b",
-   "sha256": "1y77n2mm726r3xaipz7vaggwp3rvrsk0dhqw6124rp7m01610s8q"
+   "commit": "3e79c965063bc15d1e2ed9a1c152ba603b84e68a",
+   "sha256": "1g3qh1xvdri2vp652jzihzvfnn39wbpy79sscaav09lkbc4phgb5"
   },
   "stable": {
    "version": [
@@ -91762,14 +91747,14 @@
   "repo": "milkypostman/powerline",
   "unstable": {
    "version": [
-    20220122,
-    1904
+    20221110,
+    1956
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "566c77844f053cb39fa7acdfbc143a855450f0b5",
-   "sha256": "0nhh2bq35s8rgz6g38i97759d92d6z5yak66687lnk481wca3x4l"
+   "commit": "c35c35bdf5ce2d992882c1f06f0f078058870d4a",
+   "sha256": "0k1n5pg8v3ybkqxcipw80jqv94ka0dp63qxl0hvjwlxk16gxp8kb"
   },
   "stable": {
    "version": [
@@ -92006,20 +91991,19 @@
   "repo": "radian-software/prescient.el",
   "unstable": {
    "version": [
-    20221001,
-    127
+    20221112,
+    344
    ],
-   "commit": "a86b71431002f7c7be6ea86f6f2694d206564b13",
-   "sha256": "1hxfilsd8bia4zn2gzsfzpll39bb980z4j76wqh4ry69nx84w2gf"
+   "commit": "c28bca2213efd2666b0328c29f2c26e9b603cc9a",
+   "sha256": "0156sbs4b535mcwm44qjr8lx48svmjvdqh8c8hr6d0l709f27yq3"
   },
   "stable": {
    "version": [
-    5,
-    2,
-    1
+    6,
+    0
    ],
-   "commit": "07d61b7779c4cca3009390383e7f98a55de7e17e",
-   "sha256": "0z97d7nnl1hgxj4fsvgw3hb3j4dc9wkdq2vq3dw607f29lwqiadk"
+   "commit": "c28bca2213efd2666b0328c29f2c26e9b603cc9a",
+   "sha256": "0156sbs4b535mcwm44qjr8lx48svmjvdqh8c8hr6d0l709f27yq3"
   }
  },
  {
@@ -92770,11 +92754,11 @@
   "repo": "bbatsov/projectile",
   "unstable": {
    "version": [
-    20221105,
-    1641
+    20221112,
+    914
    ],
-   "commit": "3de6bdc2ae6c5ce08bce3726cec936e4da5d9bad",
-   "sha256": "0in0v8190srd8xd4vdh9qd4c9d69n5nlmkmrwpwiqfl65a9d45dm"
+   "commit": "1ca2303eaa60abc3fda94bd54572a2a5f1ce7c16",
+   "sha256": "0s1biz7wvb3rhfjkm87ga70fly4j7kp0q4n9mqpmmjnq1wnsjkfy"
   },
   "stable": {
    "version": [
@@ -94390,17 +94374,17 @@
  },
  {
   "ename": "pylint",
-  "commit": "a073c91d6f4d31b82f6bfee785044c4e3ae96d3f",
-  "sha256": "1138a8dn9y4ypbphs1zfvr8gr4vdjcy0adsl4xfbgsls4kcdwpxx",
+  "commit": "89fc03827a999fc978864f5a2a39d64ae1863fe0",
+  "sha256": "1igci9rq79x8h7q5k98awhw0i696mqbfgl99ykznzfhzpwxywr3j",
   "fetcher": "github",
-  "repo": "PyCQA/pylint",
+  "repo": "emacsorphanage/pylint",
   "unstable": {
    "version": [
-    20210411,
-    1931
+    20221111,
+    2150
    ],
-   "commit": "38d15c98316359c7b0b190f2245a3b2e2bf62109",
-   "sha256": "1iipx981kz25iznb2p90a3cag71abw6np96r0mf99g44z8ghaapd"
+   "commit": "8958821959b7380ba762a29f607cfcacf3a5ca1f",
+   "sha256": "0zl84fmvk7rm32ljcca70zcn3k2mq1mfl158lf6ypypb33sa4zbv"
   },
   "stable": {
    "version": [
@@ -95433,10 +95417,10 @@
   "unstable": {
    "version": [
     20221107,
-    1233
+    1846
    ],
-   "commit": "3b92a5bfcb42334b53a591d87967cb600e5b8a33",
-   "sha256": "1f7k8i10mvk9r7rgp9kv62ps9rjiffapy8235nyq9q8dx0q66gwg"
+   "commit": "74999273195dfeed98bfbe63114df1002e53eee6",
+   "sha256": "0rsnyg8y5zzhmfpl4qk47jvcrddzxhg0s43d2jhf8x60fjzz17l7"
   }
  },
  {
@@ -98440,14 +98424,14 @@
   "repo": "dgutov/robe",
   "unstable": {
    "version": [
-    20221106,
-    140
+    20221108,
+    40
    ],
    "deps": [
     "inf-ruby"
    ],
-   "commit": "a4085d7329d771b5cba02c8fe9bca2622ea31ed7",
-   "sha256": "1isd9x3xl3skkl8227q8kgj3p985hyp4bmsia1lj1jv98xlns6a9"
+   "commit": "9211e329c717a7c63ef1347e583274c1fd1e019a",
+   "sha256": "1d3psvi6x9pizchx39hfnfma9033blns6j06b32109798mqddk8n"
   },
   "stable": {
    "version": [
@@ -98494,20 +98478,20 @@
   "repo": "kopoli/robot-mode",
   "unstable": {
    "version": [
-    20210425,
-    1925
+    20221109,
+    1630
    ],
-   "commit": "e7e9c4d4750d048ad771fa735621ad813fa9c128",
-   "sha256": "127lydk66n90ih39q8gxzb44rss2xllb7bn3ygxrf5m5vvl9w5rj"
+   "commit": "fb9be47a1d4e57a80ae2c0d4dff3eba2fe29ebdc",
+   "sha256": "10i4lwjf60ms3dj8s7k9c0vb24rhszskhciz9lijphcdh8k622hz"
   },
   "stable": {
    "version": [
     0,
-    6,
-    1
+    7,
+    0
    ],
-   "commit": "e7e9c4d4750d048ad771fa735621ad813fa9c128",
-   "sha256": "127lydk66n90ih39q8gxzb44rss2xllb7bn3ygxrf5m5vvl9w5rj"
+   "commit": "fb9be47a1d4e57a80ae2c0d4dff3eba2fe29ebdc",
+   "sha256": "10i4lwjf60ms3dj8s7k9c0vb24rhszskhciz9lijphcdh8k622hz"
   }
  },
  {
@@ -99914,17 +99898,25 @@
  },
  {
   "ename": "scad-mode",
-  "commit": "2d27782b9ac8474fbd4f51535351207c9c84984c",
-  "sha256": "04b4y9jks8sslgmkx54fds8fba9xv54z0cfab52dy99v1301ms3k",
+  "commit": "298a2b6bf4c7ed9e63e8127b55da7d8266789de1",
+  "sha256": "1ng9fng5c4iwy11647fab8xzhmqgplsii26ms092dghh1nbb30pj",
   "fetcher": "github",
-  "repo": "openscad/openscad",
+  "repo": "openscad/emacs-scad-mode",
   "unstable": {
    "version": [
-    20200830,
-    301
+    20221111,
+    1803
    ],
-   "commit": "aa43490a2b0085a6b32f2d8a1a6ded8de2a3a11b",
-   "sha256": "0vd61am22frcnarif1xgd1flk56jv46xwpmh8b17w11x3wmbpr6p"
+   "commit": "efc5f1cf1485b28ce77c9d83506d98bdca932659",
+   "sha256": "1bg1d42v0id406yqkggylmwfynsj0r0f5fh0f1w28qjiqx8mi0k6"
+  },
+  "stable": {
+   "version": [
+    93,
+    0
+   ],
+   "commit": "61f306462ad97981ac8b952b4baba2e31f745a89",
+   "sha256": "1prdc1fdd7n9vgq20wk7q16px8yn6zr26nq8naw8d0ndinsly94m"
   }
  },
  {
@@ -100763,28 +100755,27 @@
   "repo": "radian-software/prescient.el",
   "unstable": {
    "version": [
-    20220911,
-    138
+    20221112,
+    344
    ],
    "deps": [
     "prescient",
     "selectrum"
    ],
-   "commit": "928cc72ec3dca8e9a60d356b9b8ce896ec5ff621",
-   "sha256": "1hyn000z6xy5cb2k7h8xairxvhlhk2pcc1rqabwg76jlh8qbr24w"
+   "commit": "c28bca2213efd2666b0328c29f2c26e9b603cc9a",
+   "sha256": "0156sbs4b535mcwm44qjr8lx48svmjvdqh8c8hr6d0l709f27yq3"
   },
   "stable": {
    "version": [
-    5,
-    2,
-    1
+    6,
+    0
    ],
    "deps": [
     "prescient",
     "selectrum"
    ],
-   "commit": "07d61b7779c4cca3009390383e7f98a55de7e17e",
-   "sha256": "0z97d7nnl1hgxj4fsvgw3hb3j4dc9wkdq2vq3dw607f29lwqiadk"
+   "commit": "c28bca2213efd2666b0328c29f2c26e9b603cc9a",
+   "sha256": "0156sbs4b535mcwm44qjr8lx48svmjvdqh8c8hr6d0l709f27yq3"
   }
  },
  {
@@ -102669,15 +102660,15 @@
   "repo": "semenInRussia/simple-indentation.el",
   "unstable": {
    "version": [
-    20220907,
-    1733
+    20221111,
+    1848
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "f5a8e9ae755e1cc1e7a3b5e3cc37e2ebf40cce2e",
-   "sha256": "01pbbn2mizzgp2kql4vfx2mdqsbpsaf1p2lswhaf91njr75bdp37"
+   "commit": "06c3d16849f011ae492d190b5ddb0d7484967286",
+   "sha256": "1i93v5aq92q81a49rygw1s3vi9vl1f8s2z2ajkq1pc11plknplwk"
   }
  },
  {
@@ -103476,11 +103467,11 @@
   "repo": "joaotavora/sly",
   "unstable": {
    "version": [
-    20221018,
-    1049
+    20221108,
+    2234
    ],
-   "commit": "ea83bbf0b3e1a20ab172fde42a196b7b8cf0812c",
-   "sha256": "081rpyvzxma5ms2am9mpkwbigbhqbgkxgrclj1fhccv5xpp163wp"
+   "commit": "992e3f3c1a599a8a10af12323d547b35ce70362c",
+   "sha256": "0krbfrb304b1v3ps2kiy60bb5d7iw9xx2k1qdxc7x4m6smimbrhi"
   }
  },
  {
@@ -103504,14 +103495,15 @@
   "stable": {
    "version": [
     0,
-    1,
+    2,
     0
    ],
    "deps": [
+    "popup",
     "sly"
    ],
-   "commit": "c387ba34a75b172e8a75747220c416462ae9de31",
-   "sha256": "1cr6p11vsplb6afh2avwb585q606npp692gb5vqs377nni5vx7km"
+   "commit": "3180921efdc19a2195960e1d601b2a6f31a6feea",
+   "sha256": "0gncp8xv33s4wx594bgd35vr1455bcggv1bg28qv75mhv41nzw97"
   }
  },
  {
@@ -105438,11 +105430,11 @@
   "repo": "condy0919/spdx.el",
   "unstable": {
    "version": [
-    20221101,
-    1947
+    20221112,
+    139
    ],
-   "commit": "d88fa0d7c8ce438f43b5b7edd033d581a7faa13d",
-   "sha256": "0wpjr9lvkv9i8ix2qf04mnsgx5xwxscb4gzk2bdrk4ca46z19j1l"
+   "commit": "73e7279bb95b2e9640b9dfbe3f6ffea366da90d1",
+   "sha256": "0w1q2bixa061ddgh7a7mlaai4hcazi02avs6blcanckcl4jy3xvc"
   }
  },
  {
@@ -106063,11 +106055,11 @@
   "repo": "pekingduck/emacs-sqlite3-api",
   "unstable": {
    "version": [
-    20220529,
-    1106
+    20221110,
+    1050
    ],
-   "commit": "2f6095201b1d943d92cc017e100eec571a8d2aab",
-   "sha256": "00kxjvfgw3qcy49l5qkkxar32m7kk25knc9kij7xr8fz8pqhr633"
+   "commit": "108521be0242bedf232775a28728588da9699336",
+   "sha256": "0xcybd9470lvlw3nwlnpz0s8nx1h2r1qfwcd1sqk65p8p3gi60q9"
   },
   "stable": {
    "version": [
@@ -106171,11 +106163,11 @@
   "repo": "srfi-explorations/emacs-srfi",
   "unstable": {
    "version": [
-    20221106,
-    0
+    20221110,
+    2251
    ],
-   "commit": "8aac9d38e75f1fceba06f1070a869571b905318b",
-   "sha256": "0iik2mdzjh3zk8w0bihys596x158fxb4hcrk73j6hv4yjh9dypgg"
+   "commit": "d8b801b192debb72c22506e8391bc35ccca822ff",
+   "sha256": "09p9n0nr9464g5xw4kzwvvbyvw5m4pils34i295ca1vnw36r9y8x"
   },
   "stable": {
    "version": [
@@ -106616,10 +106608,10 @@
    "version": [
     2,
     0,
-    0
+    1
    ],
-   "commit": "a32891b46e04129ef3a42aab4e4ed9c76c1773a7",
-   "sha256": "0nh7x9y1szpxv5mi9fg64bff5lbq1shdyn4c481jm9pfq4x6xsqb"
+   "commit": "d9e2ce90abd41260cabd99ed85b8b9ce604ec616",
+   "sha256": "01w18w5h5981bbrqh395zn41qzmr7c8a1yaihjxyn386cjqx5bbp"
   }
  },
  {
@@ -108102,8 +108094,8 @@
   "repo": "countvajhula/symex.el",
   "unstable": {
    "version": [
-    20221008,
-    1605
+    20221111,
+    2236
    ],
    "deps": [
     "evil",
@@ -108115,8 +108107,8 @@
     "seq",
     "undo-tree"
    ],
-   "commit": "b999c02284f6e72ff2061a98cbaa084954c44879",
-   "sha256": "1m7m0zmzib8kz765ny1miy9ydp512jgxix7bhdbxg1gfidqndp32"
+   "commit": "32f4d28fd115c0ba417f48afafef62a6cc0c264c",
+   "sha256": "0ppcadpl7mrrv84n8vqym6g8b9srg9nhclbzlcjx0mqksa6p6mlr"
   },
   "stable": {
    "version": [
@@ -108699,14 +108691,14 @@
   "repo": "mclear-tools/tabspaces",
   "unstable": {
    "version": [
-    20220924,
-    1805
+    20221110,
+    133
    ],
    "deps": [
     "project"
    ],
-   "commit": "93a2b5650e4a75bc844251b1807ec0aa48ea27e9",
-   "sha256": "1rqy6wxbriz1xxsk5mjifsczvi1dpqn3adhj677r4b9lbrl4jkqk"
+   "commit": "0f9726ae80384eb51d506cd5bee4c40430bd0439",
+   "sha256": "01vfqkdb4y8gn0xcfic29asx4jzifq8dkgybg51sh53vrwkndhxp"
   }
  },
  {
@@ -108866,11 +108858,11 @@
   "repo": "11111000000/tao-theme-emacs",
   "unstable": {
    "version": [
-    20220414,
-    354
+    20221108,
+    9
    ],
-   "commit": "d6fe980783e22df310df1ae51ac249c28c83ac53",
-   "sha256": "0pi1rbz6fdqy7l39ymqa509n8f16lfgwv9b9995g29xp0sil35hm"
+   "commit": "632e735c70b16828b3f50bd415b5e218e9780ead",
+   "sha256": "1h1lskg0nysp3xpzpqn90p05fzvix1dpws5fmrklfbd7m7nzbn2a"
   },
   "stable": {
    "version": [
@@ -110773,11 +110765,11 @@
   "repo": "kuanyui/tldr.el",
   "unstable": {
    "version": [
-    20210921,
-    1715
+    20221109,
+    1501
    ],
-   "commit": "d3fd2a809a266c005915026799121c78e8b358f0",
-   "sha256": "0jbyz1anxq2ql8351v97dw9l70akys7mvh5m8q35nska2sgbzkax"
+   "commit": "2b5d53571bd30b75d4f5a642aa129055803a6bfb",
+   "sha256": "0i58abjzxi6qkfclwhphp7ljdc4sx80cj7izcq76glkpkif6sysn"
   }
  },
  {
@@ -110921,24 +110913,6 @@
    "sha256": "1gjqwxpl1ysrjcmbs9w39hvim1avac7nm4rhmqhmrgwn84bxm2fl"
   }
  },
- {
-  "ename": "toggle",
-  "commit": "bd02426ce7ab46361363c7a6c56b1575642003e0",
-  "sha256": "08lk8h2dk5s8k93j5vmxdlgg453pif8wbcx2w3xkjlh43dw1vdfq",
-  "fetcher": "github",
-  "repo": "zenspider/elisp",
-  "unstable": {
-   "version": [
-    20180316,
-    3
-   ],
-   "deps": [
-    "cl-lib"
-   ],
-   "commit": "ee8a9c3052446876057ff853369d136aea7831f5",
-   "sha256": "15sla4n88003fclni5nhsrw3ib7bql11ks8pb7rgjyjddqrq274r"
-  }
- },
  {
   "ename": "toggle-quotes",
   "commit": "0f6e83e3184d336891f76c4740f64646d58ea980",
@@ -110986,17 +110960,17 @@
  },
  {
   "ename": "tok-theme",
-  "commit": "a3645b08cb46e3d91081da7baa982b5283918447",
-  "sha256": "0809srvdwzwhcy2vq1w0vryl9cwr0bxqzh99sbq4c23j4jgxw6wj",
-  "fetcher": "sourcehut",
-  "repo": "tok/tok-theme",
+  "commit": "db6d990692684c9e1ed7cbd96539d94d434b3f1d",
+  "sha256": "12rd1h5sphwq90pkd8j6fqdwfhifr4rzrfm3z8b4rc8w0hwwdsj9",
+  "fetcher": "github",
+  "repo": "topikettunen/tok-theme",
   "unstable": {
    "version": [
-    20220928,
-    1823
+    20221003,
+    1909
    ],
-   "commit": "eb67fd9ba96a29e00d6c62261721ddf7c156e26b",
-   "sha256": "0m9hczl0jdwr7i3k4ba1rx0k4lvbjvjgg0fdvpax8p8lc1yav4cy"
+   "commit": "adef847adc38b9346ccb83df61ebc51e44776dc5",
+   "sha256": "078g924qvkg2bmm456n7ami14sl7lq51ssv2v0vlyd3wzmd637d7"
   }
  },
  {
@@ -111624,11 +111598,11 @@
   "repo": "emacsorphanage/transpose-frame",
   "unstable": {
    "version": [
-    20220913,
-    1749
+    20221109,
+    2053
    ],
-   "commit": "7b7f8a1582436749a57ebbba6ead716b5a0edddc",
-   "sha256": "0m9jmfwwhgkwxbq3y000ymx7parbgqr7gq3yjm2wh1ll747gv51y"
+   "commit": "94c87794d53883a2358d13da264ad8dab9a52daa",
+   "sha256": "106rxnzyd7rqfw885wx385wx0c2jqrfbh99rf16b7acxbwnskbvy"
   },
   "stable": {
    "version": [
@@ -116183,11 +116157,11 @@
   "repo": "emacs-w3m/emacs-w3m",
   "unstable": {
    "version": [
-    20221107,
-    2347
+    20221108,
+    22
    ],
-   "commit": "ceb4650af76bb94f1f9dbcaab8871909c7857b55",
-   "sha256": "1gm2j0b5k4j5xh0h66dd0ch6d26823l0fdshy1xr43a2y3sj6gk7"
+   "commit": "1ee184aab337b662f9725378bd49bf3a29dd984c",
+   "sha256": "017fxa7agwvf0r29mm479f7pppb0rmfix3ynbrja6sr2gjp1mfaz"
   }
  },
  {
@@ -116260,11 +116234,11 @@
   "repo": "wakatime/wakatime-mode",
   "unstable": {
    "version": [
-    20220621,
-    616
+    20221110,
+    1632
    ],
-   "commit": "48234857e86391b687df6adf3551d02e62a6db23",
-   "sha256": "04lmszp0ky83m62f4p37kfr24ib418rijl74w1dvgw1q654w9949"
+   "commit": "ef923829912c3854d230834f81083814b7c9d992",
+   "sha256": "0m29817s2din4n42pflvzg2538i91s0n06y78pf8q94qf0mfspcl"
   }
  },
  {
@@ -118219,11 +118193,11 @@
   "repo": "hsjunnesson/wolfram.el",
   "unstable": {
    "version": [
-    20220621,
-    1228
+    20221111,
+    816
    ],
-   "commit": "b1d9905666eb075fb2f40d09beec272200f6eb3b",
-   "sha256": "05682cbflka1nvqr1jm1bpf92ia7zr7ad1cwndpgsxggidnsns3q"
+   "commit": "e3e8bbc70adf544022dfbd3e95b8904d70e71471",
+   "sha256": "04d0jcj2lzhyc0bsywn8vpgxr3cbfv1vdfij5d82d018vyn5s1jz"
   },
   "stable": {
    "version": [
@@ -118351,14 +118325,14 @@
   "repo": "martianh/wordreference.el",
   "unstable": {
    "version": [
-    20220909,
-    1548
+    20221109,
+    1339
    ],
    "deps": [
     "s"
    ],
-   "commit": "13c474678f1efbf56ae7ca6bda70566496ea3b80",
-   "sha256": "0xrbxjl1nsyfllq24mxb29w37z1avy9fhhc9xg3200p1j7kk99vl"
+   "commit": "02d44e1ef05dc991fd964f70264a2fe362574843",
+   "sha256": "1q7b3w4fsi8hy37h67qfpfslfa3kfghk31ridh3lpl0z7fss7zdn"
   }
  },
  {
