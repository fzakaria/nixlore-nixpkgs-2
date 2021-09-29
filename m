From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] melpa-packages 2021-09-29
Date: Wed, 29 Sep 2021 16:01:41 +0000
Message-ID: <139934.patch.61598989427c@nixpkgs.nixlore.dev>
In-Reply-To: <139934@nixpkgs.nixlore.dev>
References: <139934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139934/commits/61598989427c63aff9ae9df9ebfed26aff25f875
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/recipes-archive-melpa.json | 3605 +++++++++--------
 1 file changed, 1971 insertions(+), 1634 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index 2b89f5466d56..56acbe908152 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -279,11 +279,11 @@
   "repo": "afroisalreadyinu/abl-mode",
   "unstable": {
    "version": [
-    20210122,
-    1508
+    20210923,
+    950
    ],
-   "commit": "fdd83e732b2c870f4ddc0f62b5b261e03bfb212a",
-   "sha256": "1ny3386n5h3s3lg9235vj17vwsx6n1y99kln6vgqy6kk37q0ig42"
+   "commit": "fc0eeb780d22aa1aac337f06cc9b479c51600243",
+   "sha256": "1vv3p6fkp352chrjm7jwc3frifzfral1jyrkx4m8pfq0cyj2g197"
   }
  },
  {
@@ -297,8 +297,8 @@
     20210519,
     322
    ],
-   "commit": "fb1fe91ab8ec75dcd52130c38f13759f19d20fe9",
-   "sha256": "05fqxsk0fk6llc5sgk4gqnpx4xy598nyl2kkjv6rhld2xjaps3q9"
+   "commit": "85d0512e239f2ec2217da7f316a5aed350041fd9",
+   "sha256": "0ca375q90fg29c0y47s7ljb5ymwf8wnq6b8v375r06rkqvi7svdx"
   },
   "stable": {
    "version": [
@@ -1044,8 +1044,8 @@
     "auto-complete",
     "yasnippet"
    ],
-   "commit": "e29075f810af73f6bf7803eebf15d96bffee7154",
-   "sha256": "08vfdp7q6x5fk2nn5dl884cyysxrl2gw8f16g7wqvf7v24jmx71d"
+   "commit": "933805013e026991d29a7abfb425075d104aa1cf",
+   "sha256": "0qzb6wlh2hf0kp9n74m2q6hrf4rar62dfxfh8yj1rjx2brpi1qdq"
   },
   "stable": {
    "version": [
@@ -1070,8 +1070,8 @@
   "repo": "xcwen/ac-php",
   "unstable": {
    "version": [
-    20210820,
-    1000
+    20210909,
+    918
    ],
    "deps": [
     "dash",
@@ -1081,8 +1081,8 @@
     "s",
     "xcscope"
    ],
-   "commit": "e29075f810af73f6bf7803eebf15d96bffee7154",
-   "sha256": "08vfdp7q6x5fk2nn5dl884cyysxrl2gw8f16g7wqvf7v24jmx71d"
+   "commit": "933805013e026991d29a7abfb425075d104aa1cf",
+   "sha256": "0qzb6wlh2hf0kp9n74m2q6hrf4rar62dfxfh8yj1rjx2brpi1qdq"
   },
   "stable": {
    "version": [
@@ -1148,8 +1148,8 @@
     "auto-complete",
     "rtags"
    ],
-   "commit": "3a057f127b931c683288f8731f05ba5e2aab4133",
-   "sha256": "1brf05grh0xdcjllaiixpjxmcg2j130gcrxkqm5v4ryb1w9fki7g"
+   "commit": "cdff9b47fc17710aad7815652490c3c620b5e792",
+   "sha256": "0mrb2dayd8ls56cjlp63315ai0ds09d4qsajgv5kks2gqqxbkrjb"
   },
   "stable": {
    "version": [
@@ -1962,8 +1962,8 @@
     "annotation",
     "eri"
    ],
-   "commit": "731f300deac14e10792a0bbf22c86cbe0c9c7e4b",
-   "sha256": "1fgqk0xvfxaqj737b62ngnqivd8fhp5pakwbh2zvvdl76frkbsmv"
+   "commit": "7f58030124fa99dfbf8db376659416f3ad8384de",
+   "sha256": "0hhc3n6z7p366rywn0zal5lakzpl6m71jxcy0ddd2f358hfzz8ac"
   },
   "stable": {
    "version": [
@@ -2194,15 +2194,15 @@
   "repo": "alan-platform/AlanForEmacs",
   "unstable": {
    "version": [
-    20210802,
-    1950
+    20210916,
+    1135
    ],
    "deps": [
     "flycheck",
     "s"
    ],
-   "commit": "9e66137860d05e9c8e1d70a087bfd9cb5ca5ec07",
-   "sha256": "1xnb2n77bj3ynrgrl13pwdjbbka9s6gwdskz99cjdky2m7z1xh0z"
+   "commit": "217ffe99e3acf7d545827605ec95434e392a9f5f",
+   "sha256": "09wd1k3hnf1hri8c9m27g8cnqka59szr2anfkkh35s52bynvpxf2"
   },
   "stable": {
    "version": [
@@ -2338,14 +2338,14 @@
   "repo": "cpitclaudel/alectryon",
   "unstable": {
    "version": [
-    20210817,
-    49
+    20210925,
+    414
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "59aac2167ca623358ddbb800abe5912194137f74",
-   "sha256": "17vn4hxkvd1nkn7gjjg867rjd5r0qsb7qlf2fh75pikk806x5sa8"
+   "commit": "955c616be9725c819fa6ef27cebe537c2e51bf56",
+   "sha256": "1qzqadliwlv33n6p5gma25yck1d83jjcpxriifbd8zg0rp3svwmm"
   },
   "stable": {
    "version": [
@@ -2542,14 +2542,14 @@
   "repo": "seagle0128/all-the-icons-ibuffer",
   "unstable": {
    "version": [
-    20210727,
-    808
+    20210927,
+    1407
    ],
    "deps": [
     "all-the-icons"
    ],
-   "commit": "165f1702f6f49f4fc2fb15534ede141102657aef",
-   "sha256": "0k985lg08dml5cpw9piqhwrh27bbxwqgsy4zcj4f40niaallk6fy"
+   "commit": "f689582a413ba5bb722067ea470829819e1f1131",
+   "sha256": "1r4v86jgp656cs1mxxsb30i1kwka29nzfri151bjrnbyy0z99qrg"
   },
   "stable": {
    "version": [
@@ -2604,15 +2604,15 @@
   "repo": "seagle0128/all-the-icons-ivy-rich",
   "unstable": {
    "version": [
-    20210823,
-    1544
+    20210927,
+    1411
    ],
    "deps": [
     "all-the-icons",
     "ivy-rich"
    ],
-   "commit": "09b887c01aeb33d715a1f8269f45c38594614d93",
-   "sha256": "0l6brqdqqgcijd2jfycy3i2n39bwcq7m12km8hg3kx4bv0zmn00g"
+   "commit": "8c0cd543c8d79cf223216b3f44ac3a4b0695c484",
+   "sha256": "0yhg39gg5w3gjhwfgz6v33ld0qyjj4v627ka9az97biz2xvvvrl1"
   },
   "stable": {
    "version": [
@@ -2678,8 +2678,8 @@
     20200723,
     1037
    ],
-   "commit": "4aba676d49b0705cb4431b7e7c733ef8eac7d5aa",
-   "sha256": "1z5b5ivn81hmvndd7ari07kj1bsp9ziyxcrgf7xq21g1dfsbq8cs"
+   "commit": "fb8550cb690b0ec954968afc7e8e953fd6859cdb",
+   "sha256": "1flw5msh1sda3ymkkg8xcgixpa5jgm2i1ligna5h501xbybnk1iz"
   },
   "stable": {
    "version": [
@@ -3204,11 +3204,11 @@
   "repo": "bastibe/annotate.el",
   "unstable": {
    "version": [
-    20210819,
-    1443
+    20210923,
+    1338
    ],
-   "commit": "4ae1d4f2a6b6d7e598285c6a43ae1785d44147e5",
-   "sha256": "0i1ldw5iz61p3sp8anihf3a16z56jqgznrwphgf0b1kl0sdsq6lq"
+   "commit": "c737b516b8058cbc0c6f2bf8f3431339be854217",
+   "sha256": "0v00n5gwkzg428rqrjbapx9vca4m7zaf33fz4qm7ah7plha6b0k2"
   },
   "stable": {
    "version": [
@@ -3246,8 +3246,8 @@
     20200914,
     644
    ],
-   "commit": "731f300deac14e10792a0bbf22c86cbe0c9c7e4b",
-   "sha256": "1fgqk0xvfxaqj737b62ngnqivd8fhp5pakwbh2zvvdl76frkbsmv"
+   "commit": "7f58030124fa99dfbf8db376659416f3ad8384de",
+   "sha256": "0hhc3n6z7p366rywn0zal5lakzpl6m71jxcy0ddd2f358hfzz8ac"
   },
   "stable": {
    "version": [
@@ -3567,11 +3567,11 @@
   "repo": "dieter-wilhelm/apdl-mode",
   "unstable": {
    "version": [
-    20210828,
-    1913
+    20210928,
+    1628
    ],
-   "commit": "f1d4bef95c3be736c15f0d9b41037ba02933acf1",
-   "sha256": "1a6s7zcz176845fp38n1ilpqkgzzpq3miwg7cpymrcdnp3kxvc0n"
+   "commit": "f7a6e278e11bc725b6e4d56c5cc166790fec4740",
+   "sha256": "1lvgd312kh58dhfr64ylzraa1g95lbis43sdi4vqz8b4ms0qkw2i"
   },
   "stable": {
    "version": [
@@ -3889,14 +3889,14 @@
   "repo": "stardiviner/arduino-mode",
   "unstable": {
    "version": [
-    20210527,
-    1341
+    20210907,
+    1455
    ],
    "deps": [
     "spinner"
    ],
-   "commit": "d7c87812c205bc01c8c8a7ab02f201b6138c7e57",
-   "sha256": "08hjyxz187hc07d0g8s7z7d3pa2z9f8lwdzramki95gm27q08n4y"
+   "commit": "6d2d1122924370ffa17ce337e3b02ecab79d861b",
+   "sha256": "039h4hkl7n9ypdwi8zqs10fcbvwh5c2qmlz86x66xlp0wamg827r"
   }
  },
  {
@@ -4220,8 +4220,8 @@
     20201026,
     339
    ],
-   "commit": "375488bed4f279cf56a5c60ff236b320d3bfa169",
-   "sha256": "1kms5dkxz5ppf2iw95p4mvnkssp2iwp483mn4x0xvv53lglnjlxw"
+   "commit": "781e07c6972591e4147edf81f6314f297cc4c0df",
+   "sha256": "0gzhf8004fz0a3zi9nihdgyhya01zihhcqfzr2wdp8a9rczlavrb"
   },
   "stable": {
    "version": [
@@ -4244,8 +4244,8 @@
     20210731,
     609
    ],
-   "commit": "e586473d49acbb16c092017e3e65bf8798c397dc",
-   "sha256": "0xpbxzv5rc3260bl3d54n7r3r14r1pkvwz48p2nl15hr2fzxaass"
+   "commit": "69780e11cfccbd05516b7c2724e02242e3d188d7",
+   "sha256": "0vp4hm4xgi7kq97b4gyzafs7sbyd9mjrzwnv8xwacib71jn74vnr"
   },
   "stable": {
    "version": [
@@ -4442,6 +4442,24 @@
    "sha256": "0lgfgvnaln5rhhwgcrzwrhbj0gz8sgaf6xxdl7njf3sa6bfgngsz"
   }
  },
+ {
+  "ename": "audacious",
+  "commit": "cae5fea61b0007626ec1a52783b58165e3bebd9f",
+  "sha256": "13gzvrwm48jxxr0mjammz64blsdb95lhv2hnwhwq2j5bzfy2bjy1",
+  "fetcher": "github",
+  "repo": "shishimaru/audacious.el",
+  "unstable": {
+   "version": [
+    20210917,
+    51
+   ],
+   "deps": [
+    "helm"
+   ],
+   "commit": "65c37f12a5c774a0ae434beee27ff7737006dd2f",
+   "sha256": "1pj3ryi1crnfvq3m8wyysb6pyvsp0x2wrvddlnpj031qk7xxdd6h"
+  }
+ },
  {
   "ename": "audio-notes-mode",
   "commit": "1e6aed365c42987d64d0cd9a8a6178339b1b39e8",
@@ -4527,8 +4545,8 @@
     "keytar",
     "s"
    ],
-   "commit": "ab6f89a412ae47d257352b26f9667c3c062a7328",
-   "sha256": "1ha0v6np9qwg7lqcj0srq0qljs6yx2rgdj0dzwk74mqlk1xb5lzv"
+   "commit": "30d8d0dac138eae9423c90d59f5bce2957c0de77",
+   "sha256": "17jaaxj0nk5iylgcqlwvj9xb9cjng9gba1j131vn4b8hvkm2ccb5"
   },
   "stable": {
    "version": [
@@ -4998,8 +5016,8 @@
    "deps": [
     "ht"
    ],
-   "commit": "3425ee2eac724d1d64170a8b9d23afc18f8951a9",
-   "sha256": "08m6wyfvy6i99q25nk6b7d1bvlfalvdlafh7ajglj6fnpdjmnk0h"
+   "commit": "9fb8243a1357afc118f67d3b7d5a6c2a441260ba",
+   "sha256": "0xzv0iim8ngds4c87za0kap0ffc5pymfkya9nn12y5ly30p05w3n"
   },
   "stable": {
    "version": [
@@ -5148,8 +5166,8 @@
     20210805,
     1344
    ],
-   "commit": "0967cc8e5aeaf7f6a36793e2d36717fd125647a8",
-   "sha256": "0y1hwwk2rijfpjkagn9c3rfvf350d8nas9g3lqgc7baq9jragizi"
+   "commit": "0f138b6e64d79d16ccdd0b74995d7e30aff9555a",
+   "sha256": "0a2inh57vipf24ahjp00lbb31v26z8gj1931pb5rxz6nry9app3n"
   },
   "stable": {
    "version": [
@@ -5353,11 +5371,11 @@
   "url": "https://git.sr.ht/~pkal/autocrypt",
   "unstable": {
    "version": [
-    20210720,
-    1810
+    20210917,
+    1556
    ],
-   "commit": "b2c8d431f89788d1e01d42c55e65612e6fc11b44",
-   "sha256": "05378j4pyxb9s8wpffmmrcn09inxjipiw1sy8jqgc5cslpd1jl3g"
+   "commit": "709dc5b3bf5963f527006cbd504e7d6d558562db",
+   "sha256": "0w9rm66d6dvb8qmpsfwxhmjgcpwmn3jkgsiq91qhphwqvmgl3vvy"
   }
  },
  {
@@ -5561,8 +5579,8 @@
     "avy",
     "embark"
    ],
-   "commit": "d21277a638827623ab84e9e6341312a2da5062ab",
-   "sha256": "12kl6a4y46vldxc25s7npm0748j4hj8g0vvnhfnxy8iq8q2m2i3j"
+   "commit": "1492aefc00abc3355bf04c2ed05f40ff2f523fcf",
+   "sha256": "1yira5lg4kgf94pd9w96k9vlj9lfcs5sz97li45wpiy1l6n0430d"
   },
   "stable": {
    "version": [
@@ -6791,8 +6809,8 @@
     20210715,
     1004
    ],
-   "commit": "eb389204f9dadd8a040a78e79a17732daca7e253",
-   "sha256": "1m3v51hnhrfxpqqalkx26d1x6v109w83w7h5mwfa64hmgpax9r7i"
+   "commit": "319c24d9aa46a66d43cf689134c7e1703288d251",
+   "sha256": "033kaj3pbfggm55dgb9xagfdzzmrybsmz7kr358az7233cl9qasm"
   },
   "stable": {
    "version": [
@@ -7035,15 +7053,15 @@
   "repo": "bdarcus/bibtex-actions",
   "unstable": {
    "version": [
-    20210903,
-    1125
+    20210926,
+    147
    ],
    "deps": [
     "bibtex-completion",
     "parsebib"
    ],
-   "commit": "3af0fd5f4255e8c6ffd104cdfa6ab56f522fecc6",
-   "sha256": "0x7q3rp92w2698pllnjbn1x7bai8jmnrk72f02i4wjkdm1jwb2jk"
+   "commit": "7f0781ec446b5ca653e10cabe1126c909a7d8ecc",
+   "sha256": "0fj6y0fbzd0fc728bk4nkhkaff6hc8fxjv38jb9ry5xb3h2rcqla"
   },
   "stable": {
    "version": [
@@ -7076,8 +7094,8 @@
     "parsebib",
     "s"
    ],
-   "commit": "12079bb09f203dda5cc2dd003bd60a6ad490f762",
-   "sha256": "11y1yif6z26cc502s72p310z9m6130p5kyqb2py74r3x0k0nc61s"
+   "commit": "bb47f355b0da8518aa3fb516019120c14c8747c9",
+   "sha256": "10y6k1jch43jykd8g8xi10k8wq98x2w2xap64smrhxvgp53y2765"
   },
   "stable": {
    "version": [
@@ -7929,16 +7947,16 @@
   "repo": "jyp/boon",
   "unstable": {
    "version": [
-    20210831,
-    1634
+    20210921,
+    1154
    ],
    "deps": [
     "dash",
     "expand-region",
     "multiple-cursors"
    ],
-   "commit": "05ccaad63d01688b86b7e44955815f97fc011ec1",
-   "sha256": "03fy4kwy6vka4w2hmfb6h68hxcm4gslknpdlxq4s8szww7a19cc8"
+   "commit": "ee88a9bbb3d39e2fa216984b6349a122a80e3c99",
+   "sha256": "0y28i8zqy6i93bajqldfwqwvlln75s81aadqq04sy6krc5nlfldy"
   },
   "stable": {
    "version": [
@@ -7969,8 +7987,8 @@
     "epkg",
     "magit"
    ],
-   "commit": "0ff7d7e469d75c26caed8d50ca80299cc4a77b88",
-   "sha256": "0jsk7dqminrx5l4npxv6ssyll07287ffzbpsim8d76phv279hdc9"
+   "commit": "541f384a08737294e90d5a526ff6a06a647aab16",
+   "sha256": "182zlkss87bari6f5mx8lzgvsk5hzgbv5j029h8i5lc23hkck5r5"
   },
   "stable": {
    "version": [
@@ -8514,27 +8532,27 @@
   "repo": "plandes/buffer-manage",
   "unstable": {
    "version": [
-    20201221,
-    122
+    20210914,
+    1251
    ],
    "deps": [
     "choice-program",
     "dash"
    ],
-   "commit": "800f22e024a2f364ac69d9efddd25ea0ac7c49c0",
-   "sha256": "04bpqd8rrg32y0z912d6x5bb55asp47vh6lnlwbs5ia0q53fqkgd"
+   "commit": "b903e97e47b463e08468011dc74689d61b2e52ce",
+   "sha256": "0fd1zzhvp2a7dvzm5vcywxx3iigcdz8vp7fw505mwc7hhbxv3gv0"
   },
   "stable": {
    "version": [
-    0,
-    12
+    1,
+    0
    ],
    "deps": [
     "choice-program",
     "dash"
    ],
-   "commit": "800f22e024a2f364ac69d9efddd25ea0ac7c49c0",
-   "sha256": "04bpqd8rrg32y0z912d6x5bb55asp47vh6lnlwbs5ia0q53fqkgd"
+   "commit": "b903e97e47b463e08468011dc74689d61b2e52ce",
+   "sha256": "0fd1zzhvp2a7dvzm5vcywxx3iigcdz8vp7fw505mwc7hhbxv3gv0"
   }
  },
  {
@@ -8569,20 +8587,21 @@
   "repo": "countvajhula/buffer-ring",
   "unstable": {
    "version": [
-    20210904,
-    211
+    20210927,
+    1513
    ],
    "deps": [
     "dynaring",
     "ht",
     "s"
    ],
-   "commit": "7bc51345993ee83dc721a1e00cd0b998782b16da",
-   "sha256": "1ybdpz8cqfklia0m23c4l0dk6ng8jadxdji7z4ms8nkb35y2ykbn"
+   "commit": "cd54616afa99cbc1feeafdaeb5e5761fc4bfa82d",
+   "sha256": "1hhyw0kd0cfhm5pyvkv2f7a12ylv18a268qsa08qnm1cq625p6qn"
   },
   "stable": {
    "version": [
     0,
+    3,
     2
    ],
    "deps": [
@@ -8590,8 +8609,8 @@
     "ht",
     "s"
    ],
-   "commit": "30572b4d8fff519c4996078a5ad743583fb22b0e",
-   "sha256": "1xg6kbjj4fccsr5awnh3ba9x33qznnala3kmnfwpmj94rd72whiy"
+   "commit": "cd54616afa99cbc1feeafdaeb5e5761fc4bfa82d",
+   "sha256": "1hhyw0kd0cfhm5pyvkv2f7a12ylv18a268qsa08qnm1cq625p6qn"
   }
  },
  {
@@ -8677,8 +8696,8 @@
     20200924,
     345
    ],
-   "commit": "a14568210e212a4dfb93898218c4df58ff204089",
-   "sha256": "0b7lc14sn88r3wf8yqnx41wr704fm8kd6nxbd4874jaw01yp8x63"
+   "commit": "db7ab16c98307855e7e258f215703a54911be22c",
+   "sha256": "05g1k43ilkfx9mxqmikkd8v6yv89lri5m4mr0prpq4yqb3xv0bx3"
   },
   "stable": {
    "version": [
@@ -8698,8 +8717,8 @@
   "repo": "alphapapa/bufler.el",
   "unstable": {
    "version": [
-    20210722,
-    1703
+    20210907,
+    1145
    ],
    "deps": [
     "dash",
@@ -8708,8 +8727,8 @@
     "map",
     "pretty-hydra"
    ],
-   "commit": "b951e621bc4a4bb07babf8b32dc318d91ae261c9",
-   "sha256": "14d2mcx6ppjzkpv63m7iir0j2dn549gkxr30bxx8qvc1v7r7r6wn"
+   "commit": "a68e0eb2719c67ab8a3ad56c4036364061d06004",
+   "sha256": "155g4p2yw88cpc8ydfzybc4r6ab2qwcmzdwkrrhnra4psimahjq6"
   },
   "stable": {
    "version": [
@@ -9044,28 +9063,28 @@
   "repo": "AshtonKem/Butler",
   "unstable": {
    "version": [
-    20150812,
-    8
+    20210928,
+    230
    ],
    "deps": [
     "deferred",
     "json"
    ],
-   "commit": "8ceb35737107572455cca9a61ff46b3ff78f1016",
-   "sha256": "0pp604r2gzzdpfajw920607pklwflk842difdyl4hy9w87fgc0jg"
+   "commit": "10943ccdf2030187b2f7bd97337d78acb7fd31c9",
+   "sha256": "028c5mqhxpq007s7c6rha47zzyj6nsf49mnh99b0mfg9d95s4057"
   },
   "stable": {
    "version": [
     0,
     2,
-    4
+    6
    ],
    "deps": [
     "deferred",
     "json"
    ],
-   "commit": "0e91e0f01ac9c09422f076a096ee567ee138e7a4",
-   "sha256": "1pii9dw4skq7nr4na6qxqasl36av8cwjp71bf1fgppqpcd9z8skj"
+   "commit": "454cb9d3980b9ac555f3f77e4e48056de07f051b",
+   "sha256": "1wsk5isza8xqr84w6haal95ssifz6j2lrr5phbsdc90jb9hicbff"
   }
  },
  {
@@ -9696,20 +9715,19 @@
   "repo": "ocaml/caml-mode",
   "unstable": {
    "version": [
-    20210825,
-    649
+    20210907,
+    2124
    ],
-   "commit": "3b6913ee6af31139bdee2c236ce2b3a10eabc74b",
-   "sha256": "0gsbhwymr2c3fy6mzrvk70q874r9yxf46vlkyljwp1srw095xi7x"
+   "commit": "2905a436e956c5bba16c4633a6e4c4fceefa6535",
+   "sha256": "0i1p4w9zkbvpcplhvkk8n8ymcp8i7cxn2j6can70rlwwbcnyvzjf"
   },
   "stable": {
    "version": [
     4,
-    7,
-    1
+    9
    ],
-   "commit": "9803cf37ac52bbfa5130fde0f228dc51c4590c2d",
-   "sha256": "13gz0s7bnjsnab7wn8mk0zva7756hf68izqp9agd8vqnm0c75nlp"
+   "commit": "2905a436e956c5bba16c4633a6e4c4fceefa6535",
+   "sha256": "0i1p4w9zkbvpcplhvkk8n8ymcp8i7cxn2j6can70rlwwbcnyvzjf"
   }
  },
  {
@@ -9757,17 +9775,17 @@
     20210707,
     2310
    ],
-   "commit": "7cce94fc97d042134e5c7f96a3b9a509340fae1f",
-   "sha256": "0rq26qic7w8gninvg7jdkxpn8jv0ih215bijai2vsd66ca1ic6w1"
+   "commit": "c8189ec3c27dacbd4a3288e682473010e377f593",
+   "sha256": "0753krbh42f625byzcl87lx3a7zjq5zzfrha5ihqyg96lny2jw9r"
   },
   "stable": {
    "version": [
     0,
     9,
-    0
+    1
    ],
-   "commit": "7f554a89784d3455970fe1edfb9f0044ac570aeb",
-   "sha256": "038i40apywn8sg95kwld4mg9p9m08izcw5xj7mwkmshycmqw65na"
+   "commit": "b49431c48d40490ef979247d308af63345376cee",
+   "sha256": "0cbiwkmd29abih8rjjm35dfkrkr8c6axbzq3fkryay6jyvpi42c5"
   }
  },
  {
@@ -9917,8 +9935,8 @@
   "repo": "cask/cask",
   "unstable": {
    "version": [
-    20210903,
-    1216
+    20210911,
+    1856
    ],
    "deps": [
     "ansi",
@@ -9929,8 +9947,8 @@
     "s",
     "shut-up"
    ],
-   "commit": "7b637efa35148dca5e6de10d0beba72168762f1c",
-   "sha256": "0sv08984k5lpcb56hs09pjwi54nzq232a6gwzikqxs2mylqdaic5"
+   "commit": "72464c1a0793fa066f3ecaf16dbb6ae2e3895534",
+   "sha256": "1k32xx8bxbqsmin2lwd5x7qzvbxhkaj1nd0bw63y6y3pzrmbnb8d"
   },
   "stable": {
    "version": [
@@ -10446,8 +10464,8 @@
     20171115,
     2108
    ],
-   "commit": "8c6b2b326ce7b454b31450d093776b9d0bfbcb19",
-   "sha256": "1pc5szlb06y27ivwgk76im72x0gq8gcn1p14gw0r3qx9krnj1vla"
+   "commit": "fe08fd5eb8b04d4298481f2a039fdcd6b1c52d85",
+   "sha256": "0mp4425i27z84cwn9j8rip255ss5hhmkz6kydw6rpmzjimvz2nvw"
   },
   "stable": {
    "version": [
@@ -11237,8 +11255,8 @@
   "repo": "clojure-emacs/cider",
   "unstable": {
    "version": [
-    20210902,
-    1412
+    20210927,
+    641
    ],
    "deps": [
     "clojure-mode",
@@ -11249,8 +11267,8 @@
     "sesman",
     "spinner"
    ],
-   "commit": "76dea32c7757949a708d27d1f8707782edad5650",
-   "sha256": "080kcbqiiikna4r6c9a1q0hnrlkpmzz4xixgrp54ld7nzp59ls48"
+   "commit": "cb41ed315e73988a3ec7e937ef63bac4821b7f2f",
+   "sha256": "0g6x6ba1v8fq539kfy3plnfk3ns72nvmiz1qixwfa88bphg88rhm"
   },
   "stable": {
    "version": [
@@ -11519,8 +11537,8 @@
   "repo": "andras-simonyi/citeproc-el",
   "unstable": {
    "version": [
-    20210904,
-    1235
+    20210910,
+    1836
    ],
    "deps": [
     "dash",
@@ -11531,8 +11549,8 @@
     "s",
     "string-inflection"
    ],
-   "commit": "7908e48a82dc615cc643d03e63107dcbf499caf8",
-   "sha256": "05900z5j1px6rnm1xby5krhz1j6rb4fqfhdzra31zs3zj063bq8j"
+   "commit": "91d7630de1ec61ff5d5e62c27d820207ec5bb1c6",
+   "sha256": "09jyhlkjbwbhmlvyv5gv0mnjfsvmj5j44r8bs5sp0ldnsrds0srd"
   },
   "stable": {
    "version": [
@@ -11598,20 +11616,19 @@
   "repo": "universal-ctags/citre",
   "unstable": {
    "version": [
-    20210902,
-    751
+    20210927,
+    1344
    ],
-   "commit": "09b618f73c47abebcd26c8fc8484a5816c36ab6f",
-   "sha256": "1ib748is5983fzgjpbdnki9x3s232gdw58af93jhw34kmakrlgac"
+   "commit": "76a22f014df9e0fe1c0932aefd7a76e2b7197c7d",
+   "sha256": "1w0xcdsn6kf2xgjc5cqmjrp3v2cxz7zaj0mvfj9mn1pc66h2b1vr"
   },
   "stable": {
    "version": [
     0,
-    1,
-    1
+    2
    ],
-   "commit": "b74147e2a166e27c7c6074ffeaa5f273d4f938bf",
-   "sha256": "04vpcn8x188kl43pra3y57n1kky1fm96q1ym8f8kq93qnbjz0b9x"
+   "commit": "32b79a94db62194d96e73064ab804b7efa920795",
+   "sha256": "10lryjy3771hs8lavh7818a5ia9ia1qwrhzfmgr5sb4c0gn36wcg"
   }
  },
  {
@@ -12364,26 +12381,26 @@
   "repo": "emacscollective/closql",
   "unstable": {
    "version": [
-    20210616,
-    1951
+    20210927,
+    2245
    ],
    "deps": [
     "emacsql-sqlite"
    ],
-   "commit": "e2687e7ff958a19e6e5d6552c4e0b7b33c424bab",
-   "sha256": "1ghqxnn39i032ibm5sbnv67r2dd2hgfnfpqbmb8wzg9wc6smnacq"
+   "commit": "15f906c393db1a0fb6577afc3cf59466531eafef",
+   "sha256": "1xa9rzyfm6bfskm2mfckd7jwmjwcraky7vsp7yyrnrqfksrl5na8"
   },
   "stable": {
    "version": [
     1,
-    0,
-    6
+    2,
+    0
    ],
    "deps": [
     "emacsql-sqlite"
    ],
-   "commit": "e2687e7ff958a19e6e5d6552c4e0b7b33c424bab",
-   "sha256": "1ghqxnn39i032ibm5sbnv67r2dd2hgfnfpqbmb8wzg9wc6smnacq"
+   "commit": "15f906c393db1a0fb6577afc3cf59466531eafef",
+   "sha256": "1xa9rzyfm6bfskm2mfckd7jwmjwcraky7vsp7yyrnrqfksrl5na8"
   }
  },
  {
@@ -12547,17 +12564,17 @@
     20210104,
     1831
    ],
-   "commit": "86ee38d75678d68bb1a79b9fa443b42723b09f23",
-   "sha256": "1lqkaar17d4jvabhfwir6s47a618a3bhh18m3xvv08ryjw0nc3d2"
+   "commit": "700f76299c40ba2c17841b69e480d13055743a0c",
+   "sha256": "1zabnvh3b6hvhx2nlid6lc6pl4cszlxvibpk87h7p936fa6s0z6z"
   },
   "stable": {
    "version": [
     3,
     21,
-    2
+    3
    ],
-   "commit": "31c5700d4322ecfa169db2fccf385d6eced4e737",
-   "sha256": "0vjrv831qjc0fkayd096nmb0l0q3aphbd8gp5c6xk1hckpgzgwl0"
+   "commit": "7612abd52f192a13848a4d74191633a008892449",
+   "sha256": "1sg0vishbwhyxvw9p8vaqbfyaqaybv4bdkb32448irgsi382jp7w"
   }
  },
  {
@@ -12652,8 +12669,8 @@
     20180304,
     1155
    ],
-   "commit": "634ace275697e188746ca22a30ff94380ec756be",
-   "sha256": "1mrydmzldgabkkdpmlwfrfb6iddj4by7scc14k9bak5y6hj6ix7l"
+   "commit": "88ef936373a5493183d49ec69ca541bcc749a109",
+   "sha256": "0mm9lj5mvidb69zq6a9daibdm4l6y4vw389hr5052qnj0qljb757"
   }
  },
  {
@@ -12709,11 +12726,11 @@
   "repo": "astoff/code-cells.el",
   "unstable": {
    "version": [
-    20210902,
-    740
+    20210925,
+    1531
    ],
-   "commit": "4e973e01220ad7a3e2d0d50a9c5192a9385e0ede",
-   "sha256": "0vqradjcflvajd5i069vlkynd6kyyfvmip39xr5bhrb4my07z1wb"
+   "commit": "031f726941994d4a98649631eceeebb44b515b1b",
+   "sha256": "1rdrzrflnvskv41jg92zl5l99m3rzh1a7gwm325bmmi5fvsgsndd"
   }
  },
  {
@@ -13054,11 +13071,11 @@
   "repo": "purcell/color-theme-sanityinc-tomorrow",
   "unstable": {
    "version": [
-    20210528,
-    2344
+    20210907,
+    1208
    ],
-   "commit": "c1a1091e39ecd69822e1494d8b6f0bbcb21eb9b1",
-   "sha256": "01afmfisii9cyri198s2g9rivkisfn6d3g40nyi0sgsx14jbyddz"
+   "commit": "e2857533627f3eda3e9e21de7f2a99b8634c1c15",
+   "sha256": "0hi1wg9v5ax71q14jk6mpp3mpfx2ma490l0kxdq2wkajkmh4apr1"
   },
   "stable": {
    "version": [
@@ -13163,8 +13180,8 @@
    "deps": [
     "s"
    ],
-   "commit": "e91006ba4a77b8ea8c4fe4085ba5676c97cf0315",
-   "sha256": "0icjcmfmwdwas59425baf2s3zw2iblidx6v3jy6k53y1ac5qn7iy"
+   "commit": "19bec333477f36e14acc9d00813e4bcc6201692f",
+   "sha256": "1wb7kig728dbggd2q24kgy6381gg2zpqdr9az5q3yg0326zns62y"
   },
   "stable": {
    "version": [
@@ -13498,11 +13515,11 @@
   "repo": "company-mode/company-mode",
   "unstable": {
    "version": [
-    20210826,
-    2148
+    20210926,
+    2358
    ],
-   "commit": "faf897296faed0b3342e1c325fc05727029ce7fe",
-   "sha256": "11qxc7gq97z9k1j63zrf4fh485qnapcz4qzjzyffwk8svl48gh0g"
+   "commit": "5c84da83e7b8289170d811ac164e10a4d548962c",
+   "sha256": "0glzpbs1gxkb27fhvyax2vbvspwzwi67a5iv0fchh3kdz3hvk8na"
   },
   "stable": {
    "version": [
@@ -13957,8 +13974,8 @@
     "emojify",
     "ht"
    ],
-   "commit": "cebfff07a21f885f87a692ec4d5e7f84468c6565",
-   "sha256": "1ishjn1biv9irm3ih96b0larsz6jq81lxd7jjkh4nqjs1207gcij"
+   "commit": "5cc4bd886c1fc373eb1642ab0f0ba33de4f5d3d2",
+   "sha256": "0d383561fb8nfgqns3j9s0sjwgqchwpil0gs4n4vw31yaphyy83l"
   },
   "stable": {
    "version": [
@@ -14053,16 +14070,16 @@
   "repo": "jcs-elpa/company-fuzzy",
   "unstable": {
    "version": [
-    20210716,
-    926
+    20210924,
+    1159
    ],
    "deps": [
     "company",
     "ht",
     "s"
    ],
-   "commit": "b4fd1c8d128ae345176f713dad2c04944a9cf27c",
-   "sha256": "1fhkc49xp4yfqry6a0w7bsz80c7v5kc60jzd3ran0yjr9q9yzx8i"
+   "commit": "371d32ae7b488f76905fe98f3063ae30a72010fd",
+   "sha256": "1r3l2z6lagfj5piibph3n9lsb8fl3w5l8q6qg9z4fqfqrl9xclxi"
   },
   "stable": {
    "version": [
@@ -14314,14 +14331,14 @@
   "repo": "debanjum/company-ledger",
   "unstable": {
    "version": [
-    20200726,
-    1825
+    20210910,
+    250
    ],
    "deps": [
     "company"
    ],
-   "commit": "9fe9e3b809d6d2bc13c601953f696f43b09ea296",
-   "sha256": "08cs8vd2vzpzk71wzcrghn48mzvbk6w2fzlb3if63klhfcfpngc8"
+   "commit": "c6911b7e39b29c0d5f2541392ff485b0f53fd366",
+   "sha256": "08g4f8w9lhfypy4m3vcfg8d8gqn7w2g8qjksl7bzcnwg2d0yqld8"
   }
  },
  {
@@ -14601,8 +14618,8 @@
     "cl-lib",
     "company"
    ],
-   "commit": "e29075f810af73f6bf7803eebf15d96bffee7154",
-   "sha256": "08vfdp7q6x5fk2nn5dl884cyysxrl2gw8f16g7wqvf7v24jmx71d"
+   "commit": "933805013e026991d29a7abfb425075d104aa1cf",
+   "sha256": "0qzb6wlh2hf0kp9n74m2q6hrf4rar62dfxfh8yj1rjx2brpi1qdq"
   },
   "stable": {
    "version": [
@@ -14856,8 +14873,8 @@
     "company-quickhelp",
     "popup"
    ],
-   "commit": "2e82273e206f78f015e67f799f51e3f3458d6d94",
-   "sha256": "0miylw8lhs4jgfa47mis6k68jm69jwbmpgms0dl9rnjgpmyvr133"
+   "commit": "40c2fc569bfc0613b8fac4b9d6242f6682f50827",
+   "sha256": "0kd2f1qhxmg1x9wlz1gqi5m772sk865csry6zm6xznlzbggc7h5a"
   },
   "stable": {
    "version": [
@@ -14963,8 +14980,8 @@
     "company",
     "rtags"
    ],
-   "commit": "3a057f127b931c683288f8731f05ba5e2aab4133",
-   "sha256": "1brf05grh0xdcjllaiixpjxmcg2j130gcrxkqm5v4ryb1w9fki7g"
+   "commit": "cdff9b47fc17710aad7815652490c3c620b5e792",
+   "sha256": "0mrb2dayd8ls56cjlp63315ai0ds09d4qsajgv5kks2gqqxbkrjb"
   },
   "stable": {
    "version": [
@@ -15411,14 +15428,14 @@
   "repo": "mkcms/compiler-explorer.el",
   "unstable": {
    "version": [
-    20210513,
-    409
+    20210916,
+    1316
    ],
    "deps": [
     "request"
    ],
-   "commit": "70cae42f0d624b6ce03b55c35ba9a6c2318a827d",
-   "sha256": "0k2249iyjrgghsp6yy7qrlc7n7m7b5vp44mda40d3058jv6ryxgi"
+   "commit": "9ea0cc78ac40f667dfaf9277758a22b9058ca434",
+   "sha256": "1b6cj5scc5n78kmdz9ch574ln91v9hj4svk6455crs8rpqgs7k47"
   },
   "stable": {
    "version": [
@@ -15728,11 +15745,11 @@
   "repo": "minad/consult",
   "unstable": {
    "version": [
-    20210905,
-    1657
+    20210919,
+    1618
    ],
-   "commit": "c89fd0a1299f8bd6a123427c6ce48239702dfe84",
-   "sha256": "0425syvnw592kwmci87lwqvgxf9bvl8v6cmzdf4g3kkhva2y0sym"
+   "commit": "6f07e1bdb2023871855b44f44153ad87af15a9ee",
+   "sha256": "07galc5zsrxa09s2q4wq11rp2qhpi76k1v65442abdsa0ljfvsrg"
   },
   "stable": {
    "version": [
@@ -15751,15 +15768,15 @@
   "repo": "karthink/consult-dir",
   "unstable": {
    "version": [
-    20210820,
-    339
+    20210917,
+    435
    ],
    "deps": [
     "consult",
     "project"
    ],
-   "commit": "e87362a89c91b33fa683f58ee05947ae4565fda3",
-   "sha256": "11zrwchwdzbrq97dvi2kk8ff1mic3nx8pl103w3i4c8h2w6a51nx"
+   "commit": "d3bb96abb5ccca29f4b04c6f623818386167a2b2",
+   "sha256": "1pqzc45g5db69nx5vq3qm48i47f3gjrdkq81pnh705vh4q7qgpky"
   }
  },
  {
@@ -15865,29 +15882,29 @@
   "repo": "gagbo/consult-lsp",
   "unstable": {
    "version": [
-    20210630,
-    1151
+    20210928,
+    1113
    ],
    "deps": [
     "consult",
     "f",
     "lsp-mode"
    ],
-   "commit": "e8a50f2c94f40c86934ca2eaff007f9c00586272",
-   "sha256": "1xkkybfdzr1xqhvc2bamp253icm75dz7bkdz6bv8xj8688p8vrm9"
+   "commit": "8ed43c6eaaf3ff8963861fa3234e81683be91e45",
+   "sha256": "03llb6dwwbl1p085kalgzxr480hzg4xppcw482diw515g8jp7zyr"
   },
   "stable": {
    "version": [
     0,
-    4
+    5
    ],
    "deps": [
     "consult",
     "f",
     "lsp-mode"
    ],
-   "commit": "e4a0b9403477fe90741ac84d0d2ac3729122b363",
-   "sha256": "00rrc17axn7pmvzy1q95nf0w036cx7fhxwhimamh9cmijkdsf5w5"
+   "commit": "eb5dae1f98dc1d4bdbdd374657e1a01b6cd2f066",
+   "sha256": "10x0mxhcz5mmgmw3y8xqcd5sg8m06h510w575dya1dvcf3aj9fzw"
   }
  },
  {
@@ -15898,27 +15915,27 @@
   "url": "https://codeberg.org/jao/consult-notmuch.git",
   "unstable": {
    "version": [
-    20210815,
-    1919
+    20210909,
+    101
    ],
    "deps": [
     "consult",
     "notmuch"
    ],
-   "commit": "5e5f42faaae3e0d372f103b9de276d1f7f1c18e0",
-   "sha256": "1q8ynrrii92x0wv6hm8zcy0nydshg6jqibm7a85vhbnanh161qx1"
+   "commit": "015642e88a48b1e3b4791a5badd8dbdfe6a6037e",
+   "sha256": "1nbyd21n3dfdikr2dv7bcb2rg2sar22dmirrlkd5bz0qniaqim4n"
   },
   "stable": {
    "version": [
     0,
-    4
+    5
    ],
    "deps": [
     "consult",
     "notmuch"
    ],
-   "commit": "a5133b9e1f19b6d51e51dd5c5e3a4f236ca29b57",
-   "sha256": "0x2lz2df1rjq3vdxvqqnxqxh257hq5iyx1w3yc85w7lmnb59gbvy"
+   "commit": "f978408fb4f7bae1b2d2913d71d7a816c18b78b6",
+   "sha256": "04ha4mysxvfz6yzbkgrl1mcwic1lwr1xx6gdy5rl6hn1wwnwam4p"
   }
  },
  {
@@ -16271,15 +16288,15 @@
   "repo": "abo-abo/swiper",
   "unstable": {
    "version": [
-    20210819,
-    1455
+    20210928,
+    949
    ],
    "deps": [
     "ivy",
     "swiper"
    ],
-   "commit": "6a8e5611f32cf7cc77c2c6974dc2d3a18f32d5a5",
-   "sha256": "0mwrvcnpl7cr8ynhx8ilmlbjqmggxccwa6w8k15j5i640chl19xh"
+   "commit": "5f49149073be755212b3e32853eeb3f4d0f972e6",
+   "sha256": "0255rzzmqg6cq7qcaiffzn52yqfkzg2ibr8z9kljzgfzbarn337h"
   },
   "stable": {
    "version": [
@@ -16447,8 +16464,8 @@
     "ht",
     "s"
    ],
-   "commit": "413047aedb20e85555785123dbd54eb8e91f6014",
-   "sha256": "02ni7lmm1mpxwha39cnbqjwzgdff55af1d9b05dkl0n01q9vglfg"
+   "commit": "378803ac0040c04762ff001ab1aca7d4325ecf22",
+   "sha256": "121cgrlwp7sigs26hvavgnbgmbz0fhv2cpagx73gm1vrnr306s45"
   },
   "stable": {
    "version": [
@@ -16473,14 +16490,14 @@
   "repo": "redguardtoo/counsel-etags",
   "unstable": {
    "version": [
-    20210725,
-    821
+    20210929,
+    836
    ],
    "deps": [
     "counsel"
    ],
-   "commit": "84fff26b0f207131c2e6669bd7f510eac43973aa",
-   "sha256": "07445bbr68q1pnwpj5bwqmml9ky1gq67g24zswv8fylnzjkhy9wc"
+   "commit": "eb6a1319f6dccc252e11ed9c79c064b970c52274",
+   "sha256": "15nl0b2dhjyd7icxqmwplwfjxjvx63w5iig64hhriqy6klipwlfv"
   },
   "stable": {
    "version": [
@@ -17451,8 +17468,8 @@
     20210826,
     421
    ],
-   "commit": "fe8a68e9849fc7617e0c870cacd6599b8a797638",
-   "sha256": "1pry7p51qc0q4jpcsi60nxb9q7pkkc2gh1340mvbk62jj5f4qbbj"
+   "commit": "4a5114abe76b1e3859fcfe0f5b35b53f57343d47",
+   "sha256": "0a50llp0n2jcr8zgkx7nn925xhwh3k1iiz67662xplfl5gmww4g1"
   },
   "stable": {
    "version": [
@@ -17697,11 +17714,11 @@
   "repo": "raxod502/ctrlf",
   "unstable": {
    "version": [
-    20210724,
-    126
+    20210912,
+    1913
    ],
-   "commit": "b78e129a8a4fabfebba8cdd5ef51278d0d57e0f4",
-   "sha256": "0j3rsax644x8753hginn0cd8sm86wf521p1rjqspdhgpi4dv0cdq"
+   "commit": "b8a7899faf9d37f1990dfefd9c6b2998c40d7fcc",
+   "sha256": "0y9vqkwf8v6135s4p6y7whqf3dpsj47alby4jq4jhvg28dxbjbhr"
   },
   "stable": {
    "version": [
@@ -18144,8 +18161,8 @@
     20190111,
     2150
    ],
-   "commit": "2b52df4d75d185f7ac8b4230529e7fc2428a3605",
-   "sha256": "0ykzj10pcn3yfwxl8ydl2vj6mvk5gbwzs2zzagsn3zv29y7wqj0a"
+   "commit": "cce3693f14060433fcf52e2ba034c1b77a26c9e5",
+   "sha256": "1m8ib0i216w7rbqlhk0fww3l88bw88z1vpglsab8yh8z4mz31908"
   },
   "stable": {
    "version": [
@@ -18296,11 +18313,11 @@
   "repo": "rails-to-cosmos/danneskjold-theme",
   "unstable": {
    "version": [
-    20210429,
-    657
+    20210921,
+    1255
    ],
-   "commit": "e4d1f2c76245fe9d0d07133a841e789d139df28d",
-   "sha256": "1ii3cgf4hlclwaraisxksv98mmhajx517i60p1cgd7vapznn2b6v"
+   "commit": "ab7ed176c523a21a194a202096b0efe10cc523b1",
+   "sha256": "0gz4hymbfb40zw23m2y8qnhz6zyz0mdi8znl4ws8mh0mak4yapx4"
   }
  },
  {
@@ -18352,8 +18369,8 @@
   "repo": "emacs-lsp/dap-mode",
   "unstable": {
    "version": [
-    20210904,
-    2033
+    20210928,
+    1349
    ],
    "deps": [
     "bui",
@@ -18365,8 +18382,8 @@
     "posframe",
     "s"
    ],
-   "commit": "3c4bb901bbcd4f8f58178075dc2422550a7f2834",
-   "sha256": "1zczmcv8562lachkvcwy6njn7zkgny08iznpmrx821wr8mh52wnn"
+   "commit": "85e52751eaffbe7f0e695ac615299c4026525a4a",
+   "sha256": "06kp9pn4wg1c8vlnkf75lg8nvw68v1qjlg93hg04gijqravdq68j"
   },
   "stable": {
    "version": [
@@ -18616,8 +18633,8 @@
     20210826,
     1149
    ],
-   "commit": "39d067b9fbb2db65fc7a6938bfb21489ad990cb4",
-   "sha256": "0z6f8y1m9amhg427iz1d4xcyr6n0kj5w7kmiz134p320ixsdnzd8"
+   "commit": "da167c51e9fd167a48d06c7c0ee8e3ac7abd9718",
+   "sha256": "14fwib33l32fmmjr03zyk9xynblrkggb1b47x2ihh6jfxq8i9qm1"
   },
   "stable": {
    "version": [
@@ -18692,8 +18709,8 @@
    "deps": [
     "dash"
    ],
-   "commit": "39d067b9fbb2db65fc7a6938bfb21489ad990cb4",
-   "sha256": "0z6f8y1m9amhg427iz1d4xcyr6n0kj5w7kmiz134p320ixsdnzd8"
+   "commit": "da167c51e9fd167a48d06c7c0ee8e3ac7abd9718",
+   "sha256": "14fwib33l32fmmjr03zyk9xynblrkggb1b47x2ihh6jfxq8i9qm1"
   },
   "stable": {
    "version": [
@@ -18716,11 +18733,11 @@
   "repo": "emacs-dashboard/emacs-dashboard",
   "unstable": {
    "version": [
-    20210827,
-    239
+    20210928,
+    656
    ],
-   "commit": "f7287f026103a44cf290fe737b6b9d841eddcaca",
-   "sha256": "184pa120is5jk71174bna61yii2pmdkj1m6r7v16pzvqg5zqbsgj"
+   "commit": "66bf051f9df70070315c920daaf7ad44a86a0386",
+   "sha256": "12h6prpci7nlzaplkpd7sl6012hs3wcrplbqb1k5rxs6ailnclx3"
   },
   "stable": {
    "version": [
@@ -18762,16 +18779,16 @@
   "repo": "emacs-dashboard/dashboard-ls",
   "unstable": {
    "version": [
-    20210108,
-    1857
+    20210927,
+    1042
    ],
    "deps": [
     "dashboard",
     "f",
     "s"
    ],
-   "commit": "947c8c99e9abb38852d895f8792258783e3c4e1d",
-   "sha256": "1iwm1kzjbvfamdzz79bkyq848z3wgr3cf2692dmfah58gy5wkb0z"
+   "commit": "2639eb0f20a7b62be4106f555d00862c161bebf0",
+   "sha256": "149a0lhdfqm8rv78yi5v3a6ndrf44m2zv4f3mphzalmq4wslvmww"
   },
   "stable": {
    "version": [
@@ -19237,6 +19254,30 @@
    "sha256": "1ns1ni6aalr541df3a0ylqy0gj68fcsxdfvm4m1ga5532kxnswnj"
   }
  },
+ {
+  "ename": "declutter",
+  "commit": "7cabeba75d08f570743c192e50cc4ee89fc18b48",
+  "sha256": "0vnfa61fxmwfqxs1q9k3jlwjlfy4q952msiqd12gi9dahkhv37wf",
+  "fetcher": "github",
+  "repo": "sanel/declutter",
+  "unstable": {
+   "version": [
+    20210904,
+    2039
+   ],
+   "commit": "e08195e2f5691ad0ec9090d7edf550608e13fcfa",
+   "sha256": "1hjdjd0nmknv8yppda89hsgkyvk52zcwz92cdxsng87rlp9hwddv"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    0
+   ],
+   "commit": "426760126ab2d8300059cc9d2d808b7eb4ce9c7c",
+   "sha256": "08wbil5ynpsjw8b8ld666zh9l2zc7cczwjakqv2nrpcb89hk12qw"
+  }
+ },
  {
   "ename": "dedicated",
   "commit": "5f2a50f62475639af011c99c6cc38928b74b3b0a",
@@ -19357,8 +19398,8 @@
     "s",
     "wiki-summary"
    ],
-   "commit": "1861c57e67315bcb1ff88f37184cf7e2d6167642",
-   "sha256": "104dfryn6ql2a4l7nd9x0984qpyxhn6kv0432h1lha5adb8g1h10"
+   "commit": "57a9c601e732c85b0b45550434b04d996c1b92a3",
+   "sha256": "14bm85a5im3m910gsmp220brqrlm4190zl9qbvqmp180c63j43yc"
   },
   "stable": {
    "version": [
@@ -19720,11 +19761,11 @@
   "repo": "astoff/devdocs.el",
   "unstable": {
    "version": [
-    20210904,
-    1759
+    20210919,
+    1042
    ],
-   "commit": "df9cec79ed6e7147a71fcad84835b928375047a7",
-   "sha256": "08zl01vchv6vdixqk021iwjvfbk125vh2ww59mr36cs8ibd887va"
+   "commit": "a3177fde9ed48c1b1bc0a17f0e08338dc3f67e37",
+   "sha256": "0x90kb5kmjdp8rhk92s6nq7mxxvw7yfc2xppp4yiiwh57h62kkcx"
   }
  },
  {
@@ -19937,11 +19978,11 @@
   "repo": "ideasman42/emacs-diff-at-point",
   "unstable": {
    "version": [
-    20201006,
-    1436
+    20210921,
+    603
    ],
-   "commit": "3fcf861f1f8b91d97000bda32345bc92df8e2d37",
-   "sha256": "0x0awnasdjkmmrm11dqs4spkx2j3prkiqrmf5w3lxp2v28i4m2qk"
+   "commit": "63951d8236163d86d5261b35d6c9a3f3f280e876",
+   "sha256": "1l1smrb2xmnz4cyimyvhq9hl406w364gkvqsk32b1q4jcvqhmdz4"
   }
  },
  {
@@ -19952,14 +19993,14 @@
   "repo": "dgutov/diff-hl",
   "unstable": {
    "version": [
-    20210831,
-    118
+    20210928,
+    139
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "a682de60187763128d2d0a85f1d168d89877691f",
-   "sha256": "1bcswy1mkpp0ly36l65amq4f8gyarm2gmzv8v8h6s96vg433nwkb"
+   "commit": "6b7ca8c310ec1c1a83990c8d1c013c68f61d9d51",
+   "sha256": "1iigna8p76v57hahw3qcsnkd86gqspfb738c74vj5chb1wgb48dw"
   },
   "stable": {
    "version": [
@@ -20265,8 +20306,8 @@
     20210715,
     1026
    ],
-   "commit": "fcc43f38431d4b16b2fd8d15e799488a7fb60966",
-   "sha256": "1r5a98viw7j2nfmhgf5v9whkya3h9s392drz764a9ivj2znc0qg5"
+   "commit": "2cb177f70e5dc2e9df45844d565280b79cfc68a5",
+   "sha256": "13km90jhjpmlxcw8gpmlzivy8mvqys418n9ca6sr08cj9sbnjsij"
   },
   "stable": {
    "version": [
@@ -21961,8 +22002,8 @@
   "repo": "Silex/docker.el",
   "unstable": {
    "version": [
-    20210829,
-    911
+    20210914,
+    1348
    ],
    "deps": [
     "dash",
@@ -21972,25 +22013,25 @@
     "tablist",
     "transient"
    ],
-   "commit": "f050d64c81575429c3c5562a1c8efddfb1ac22b4",
-   "sha256": "1izy99and0jm7dmmgv9zjy4586xzi15dpa789fl2yw6xc7609khy"
+   "commit": "4fc69969b11687896b6c71b099de5d4c12c1c685",
+   "sha256": "0s57dq04d97dvrbxzicyk5z9f1mn8gf9w4nbgrxd9dnjqz335173"
   },
   "stable": {
    "version": [
     1,
-    3,
+    4,
     0
    ],
    "deps": [
     "dash",
     "docker-tramp",
     "json-mode",
-    "magit-popup",
     "s",
-    "tablist"
+    "tablist",
+    "transient"
    ],
-   "commit": "e127a157f8d0d9ffd465075ecf6558f36d2d3b24",
-   "sha256": "1g8r1faqp0z0vqp9qrl8m84pa0v2ddvc91klphdkfmldwv7rfipw"
+   "commit": "4fc69969b11687896b6c71b099de5d4c12c1c685",
+   "sha256": "0s57dq04d97dvrbxzicyk5z9f1mn8gf9w4nbgrxd9dnjqz335173"
   }
  },
  {
@@ -22173,8 +22214,8 @@
    "deps": [
     "s"
    ],
-   "commit": "aa8c20d162d5e0b3a8677f2f4f3519ce6fdbe2e5",
-   "sha256": "1vlvxjfw7f3dsa69gg952fv68vswsh3wkxcwz4irwkk0pfcbyxbf"
+   "commit": "18266d097a760e0378414659969980bd67d36381",
+   "sha256": "1c2ckd5mvid4wsrl4pplgcrifm6x56a5qxf94g3h30sf84mcg1cx"
   },
   "stable": {
    "version": [
@@ -22197,11 +22238,11 @@
   "repo": "progfolio/doct",
   "unstable": {
    "version": [
-    20210825,
-    453
+    20210923,
+    1515
    ],
-   "commit": "c7c8687ae8a7f1230732eaebc89ea668b4f7a37d",
-   "sha256": "1cylpcjgd8v8kp93x5w1nal5m66bb8j44c7rsm6qwl099br3pa72"
+   "commit": "fe7ec7cf99608412073d2d68885577b9135a94ac",
+   "sha256": "1kjv2sh9pcmvciay1y6kp5k9lqm3mqm90qqlwh5g844bc5p7dgbh"
   }
  },
  {
@@ -22212,14 +22253,14 @@
   "repo": "alphapapa/dogears.el",
   "unstable": {
    "version": [
-    20210903,
-    514
+    20210913,
+    1259
    ],
    "deps": [
     "map"
    ],
-   "commit": "00dd88cc53d3a7d6ddeb3c6eea2c2a37d9b610d6",
-   "sha256": "196gh32l18laawqypc9l08pmqrs48lj5g4wj2m1vl4c13mff5giz"
+   "commit": "c05b69e504a538c9e00fbb0ea86934fafe191d0c",
+   "sha256": "12qvzd8wvryr2hnlv7l683148vxd1sry7s8y12xnysc7yz4dhsgv"
   }
  },
  {
@@ -22334,16 +22375,16 @@
   "repo": "seagle0128/doom-modeline",
   "unstable": {
    "version": [
-    20210823,
-    1606
+    20210925,
+    603
    ],
    "deps": [
     "all-the-icons",
     "dash",
     "shrink-path"
    ],
-   "commit": "16c654c1212e97a1441cac45fee2dc5cda022103",
-   "sha256": "1r75kbmzrr3m5rx8nwp0v2cs4aim6pr2p42i3774012q3hi333kv"
+   "commit": "ffedb34800db41f5e06e8a6f03698b56593c5024",
+   "sha256": "1gds3qgbi8xlsvfcqg9m7rk04qqcd2dgq1752dk20h447bhdv2hb"
   },
   "stable": {
    "version": [
@@ -22387,14 +22428,14 @@
   "repo": "hlissner/emacs-doom-themes",
   "unstable": {
    "version": [
-    20210731,
-    818
+    20210916,
+    2120
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "65fb964f36939cf412d03b3fe410618caf99c494",
-   "sha256": "0nrgy82l9jffsgd12kx6z2amc8z9d9i9clqc3gvdzx6g0nlnyfli"
+   "commit": "e716ddbb882a3a06744faa74decb2fea1569c921",
+   "sha256": "02gp36hbmxcadp4567mnsj29b2ql9favhdcr9sm4pyp9bszm75ns"
   },
   "stable": {
    "version": [
@@ -22638,11 +22679,11 @@
   "repo": "dracula/emacs",
   "unstable": {
    "version": [
-    20210730,
-    1158
+    20210922,
+    1038
    ],
-   "commit": "62c960dbfe9cadc72784878c1cff20389895e193",
-   "sha256": "0wks8jcdfbahlv98v41h5jv8slc0c9aqyza9s2lmyi9a0xglp6i7"
+   "commit": "943faeda66931dd275fe83d858945bd07abacc5a",
+   "sha256": "01k8i4g0vv7m2jgjmj3y2n1821965r4m1j3fra5v30pnljjl7zjb"
   },
   "stable": {
    "version": [
@@ -22880,8 +22921,8 @@
   "repo": "dtk01/dtk",
   "unstable": {
    "version": [
-    20210906,
-    46
+    20210926,
+    541
    ],
    "deps": [
     "cl-lib",
@@ -22889,8 +22930,8 @@
     "s",
     "seq"
    ],
-   "commit": "1e871c7675e7617ccd1bc7186a15ebe577dac46e",
-   "sha256": "0chaffjwbqlrbhf0if817d5ril7xhyzwf72ik3yldyrymwknnbfh"
+   "commit": "f6a94d86263041f9a172cb7df90e00d1ec44604a",
+   "sha256": "1q29lpza8rd209zh0n04ia6n359p372czkm57hhmvcd9cmi91fc8"
   }
  },
  {
@@ -23048,20 +23089,20 @@
   "repo": "ocaml/dune",
   "unstable": {
    "version": [
-    20210715,
-    548
+    20210909,
+    1010
    ],
-   "commit": "fd81ea25790c7134032f1d43df0fc84cbaea979d",
-   "sha256": "0qv1pybkx22m5vdf499sl7wrwx6c97wwdl1cxv4ld6cnsjbrx1r6"
+   "commit": "f3564db95e776f94d3cfcbb1f529f28c8c3b1197",
+   "sha256": "1qw14ga3c8gnkc5zdiwds3ny3s5rfd5wn8fz5lqzxdf9q91xgpzw"
   },
   "stable": {
    "version": [
-    2,
-    9,
-    0
+    3,
+    0,
+    -3
    ],
-   "commit": "641a95d2254ca7c51c97f07f2eed85b7a95db954",
-   "sha256": "01np4jy0f3czkpzkl38k9b4lsh41qk52ldaqxl98mgigyzhx4w0b"
+   "commit": "3cb82b394cb8e13b2e1be32c57aff321e563c6ff",
+   "sha256": "1c04qk2k3v1m0wp6scsqh0bq3wwkmazfr9apzqsdhw0pm83z4kx0"
   }
  },
  {
@@ -23231,11 +23272,11 @@
   "repo": "zellerin/dynamic-graphs",
   "unstable": {
    "version": [
-    20210430,
-    352
+    20210908,
+    2010
    ],
-   "commit": "f7239e381de56af5d6ff8e0d6ab31a78d3e3da58",
-   "sha256": "1v3p0ycm3yh8gvpbr96ml89470piam25qyhrwrkin228k17949br"
+   "commit": "64ca58dffecdecb636f7fe61c0c86e9c3c64d4dd",
+   "sha256": "15raac8fvsrlsca7vr4dakj4bh1zqc8fq61wkn6wh6pfyjm76r22"
   }
  },
  {
@@ -23285,20 +23326,19 @@
   "repo": "countvajhula/dynaring",
   "unstable": {
    "version": [
-    20210603,
-    2331
+    20210924,
+    2026
    ],
-   "commit": "d3cc361b70b5dc4542624ced9c326523939ca021",
-   "sha256": "02mz2dfqfycw64z2906f9dvl5x6qb53xbhkn3hf5205hcg58w5zh"
+   "commit": "76142cf100d9e611024638a761e62bd82af156cd",
+   "sha256": "1fsydk7pld2xpmmp1jnm8b3y7zdynibwicgmsfxpk11915y4fh6r"
   },
   "stable": {
    "version": [
     0,
-    2,
-    0
+    3
    ],
-   "commit": "d640a557e3e7197cebb56365ad3552ffda39b838",
-   "sha256": "1fd17xryl2pkdlalc9jgwdkgl2mgks83wh5s8wilvwb21y8g306l"
+   "commit": "c17de670bc5ab4cc866d470f44faf733351428d6",
+   "sha256": "02ffmssibnx78m352f6qr705cswyzz5lvgpryv9d7kjpbzvqya6k"
   }
  },
  {
@@ -23597,8 +23637,8 @@
     20210903,
     230
    ],
-   "commit": "16f262dbeec1e0b9f7f3a6a7cbafbed76e39d8d8",
-   "sha256": "0j359dvmgkwrwcx24ncg34sfyxmkharpsniszmd7gjl2cq8sjja2"
+   "commit": "0f24876223a358d2718383e9e4975a26cee55f9d",
+   "sha256": "0a6kvjb7f4wn4yn3w4vgq98wkl02fvscvh6j6f9l573h6hhxr204"
   }
  },
  {
@@ -23624,11 +23664,11 @@
   "repo": "cpitclaudel/easy-escape",
   "unstable": {
    "version": [
-    20161209,
-    1544
+    20210917,
+    1254
    ],
-   "commit": "a6449f22cb97160ee1c90121968de89e193268df",
-   "sha256": "1spbavcs4a3vn1ggdcgwgb2wvq4lbk74xyfagr4y5b5w2azlkh51"
+   "commit": "938497a21e65ba6b3ff8ec90e93a6d0ab18dc9b4",
+   "sha256": "0bqwn6cd7lrk7f8vgcvclryvlpxvl2bndsmwmbn0zxmvqkdba7l1"
   }
  },
  {
@@ -23639,15 +23679,16 @@
   "repo": "masasam/emacs-easy-hugo",
   "unstable": {
    "version": [
-    20210815,
-    2059
+    20210929,
+    239
    ],
    "deps": [
     "popup",
-    "request"
+    "request",
+    "transient"
    ],
-   "commit": "be19464f1e4487414a29650b7dc46e984d3f73cf",
-   "sha256": "1cdg98303b3k5am7lqyjffx4n09qr49v9fsip8w3p6m357ls7wqw"
+   "commit": "687bd2f8c6e5b056859764e25325c6ba676883f6",
+   "sha256": "1hgh0y6q46bwnlh4qwmrmm930c2xhmyz50dvfy5i0smgsgalc2dm"
   },
   "stable": {
    "version": [
@@ -23817,14 +23858,14 @@
   "repo": "joostkremers/ebib",
   "unstable": {
    "version": [
-    20210902,
-    2151
+    20210921,
+    1010
    ],
    "deps": [
     "parsebib"
    ],
-   "commit": "85da632406297f7289b9bdd3803684575cfae886",
-   "sha256": "0hbpchpmby54jp5xflj8ckdcpjj9chyhl6fkk7ng6l0rgzxi1z30"
+   "commit": "e312da65ff3f699e7bc7c1f7aab9ee8faaeb4801",
+   "sha256": "1v5ik5fyh2r71nqcrr1jxxcx2j4wy8w2ymsdk6ynyb7ngcfi2kja"
   },
   "stable": {
    "version": [
@@ -24797,17 +24838,17 @@
  },
  {
   "ename": "eide",
-  "commit": "4b0915b90f1e0832b5920bee860723473acae4dd",
-  "sha256": "0ir02p1qrkxsh6b2v2aagkxzzzbd8hysxhr5zpbp11gv6sw4harj",
+  "commit": "d952fa4c9b2ee754a14cea8aa818142f80f11eea",
+  "sha256": "0ylnjvyb598h6pq1x14ysbg5x9z773lvx2jlzrq6gwvfpjbzfb3q",
   "fetcher": "git",
-  "url": "https://forge.tedomum.net/hjuvi/eide.git",
+  "url": "https://forge.chapril.org/hjuvi/eide.git",
   "unstable": {
    "version": [
-    20200702,
-    2009
+    20210818,
+    2149
    ],
-   "commit": "b1dfdaf06b00409250135cb1000beac60c7f659b",
-   "sha256": "17wzffhqnd65c94qcxlwmb4qyw44kq39hvkqlwpxx8g4wj0lql3j"
+   "commit": "a547b8f46ed905f456ac37f4693279532cc1d886",
+   "sha256": "0xk7i9da9qglz924hfw14hk4l3lxjqrmlyv9i4ai610a06pnq7rk"
   },
   "stable": {
    "version": [
@@ -25808,26 +25849,26 @@
   "repo": "sp1ff/elfeed-score",
   "unstable": {
    "version": [
-    20210831,
-    1423
+    20210925,
+    2
    ],
    "deps": [
     "elfeed"
    ],
-   "commit": "2c8093e83491b9191115276e649dd87438726348",
-   "sha256": "1r77b5vj4klqww7q7flw8h5i9w6y36zv2n7hx36pp1sav6s3a4r9"
+   "commit": "52a00267ca5f382d9972f411491f38e96d31c6e4",
+   "sha256": "1idd7qn8hfcj04rm4v4g65wdmnv3nzh2g129hmx443nf4xbv0irb"
   },
   "stable": {
    "version": [
+    1,
     0,
-    8,
-    6
+    0
    ],
    "deps": [
     "elfeed"
    ],
-   "commit": "2c8093e83491b9191115276e649dd87438726348",
-   "sha256": "1r77b5vj4klqww7q7flw8h5i9w6y36zv2n7hx36pp1sav6s3a4r9"
+   "commit": "52a00267ca5f382d9972f411491f38e96d31c6e4",
+   "sha256": "1idd7qn8hfcj04rm4v4g65wdmnv3nzh2g129hmx443nf4xbv0irb"
   }
  },
  {
@@ -26488,26 +26529,20 @@
   "repo": "dochang/elpa-clone",
   "unstable": {
    "version": [
-    20191006,
-    1953
-   ],
-   "deps": [
-    "cl-lib"
+    20210916,
+    655
    ],
-   "commit": "827e2723b123618aaa32642d78c447cf2979a00a",
-   "sha256": "08psgia9vwwil16nymy0z12p823in3bxf9k7phjrmdicqqc01k42"
+   "commit": "2549b14e8688e9ee866e0ec9f1b6d9cbc97f462c",
+   "sha256": "1rjc64j7a786xna8xcfp1kxvx1y0jfqxajicbbyvcnhd17g6a7z9"
   },
   "stable": {
    "version": [
     0,
-    0,
-    9
-   ],
-   "deps": [
-    "cl-lib"
+    1,
+    1
    ],
-   "commit": "827e2723b123618aaa32642d78c447cf2979a00a",
-   "sha256": "08psgia9vwwil16nymy0z12p823in3bxf9k7phjrmdicqqc01k42"
+   "commit": "2549b14e8688e9ee866e0ec9f1b6d9cbc97f462c",
+   "sha256": "1rjc64j7a786xna8xcfp1kxvx1y0jfqxajicbbyvcnhd17g6a7z9"
   }
  },
  {
@@ -26560,11 +26595,11 @@
   "url": "https://thelambdalab.xyz/git/elpher.git",
   "unstable": {
    "version": [
-    20210823,
-    941
+    20210911,
+    2038
    ],
-   "commit": "0d65ffa3ab238529a11d5c1a5d2dea5a6c27e9b4",
-   "sha256": "1s6mh7a9r3s0b2nk019pdzzp646ny43mihjd68yq1m2yad7d6y5x"
+   "commit": "fbf5fbcd3e0d82c9d7de7d4db5166620dbb31791",
+   "sha256": "1dcjm1a8rpl00kfgpcp0mjmiwj7jjhl3rbajsc9slmkl4n242azs"
   },
   "stable": {
    "version": [
@@ -26912,11 +26947,11 @@
   "repo": "emacscollective/elx",
   "unstable": {
    "version": [
-    20210819,
-    2127
+    20210918,
+    1436
    ],
-   "commit": "5aa6369b58e72ef2348a5d6ca6bdf32299329c58",
-   "sha256": "056hb1mss84d4m7fb052c10bfmshf00x772rlpck671n83fi14li"
+   "commit": "a457a596401dc5caa9c9a2ebb627bd4af0607780",
+   "sha256": "0670dxmvy38rl3mh2gh2ab8hp4y7z90kg3w340mfgx50fbwbcfs4"
   },
   "stable": {
    "version": [
@@ -27009,6 +27044,40 @@
    "sha256": "1c84gxr1majqj4b59wgdy3lzm3ap66w9qsrnkx8hdbk9895ak81g"
   }
  },
+ {
+  "ename": "emacsql-libsqlite3",
+  "commit": "4e7ce4ac946c7b7e2c4feecd3b753ea163ecc435",
+  "sha256": "0cpniv5r9k38qapyzhzcjhb0hpv7i6jxqnxy6nwm7ml6nhrgkai9",
+  "fetcher": "github",
+  "repo": "emacscollective/emacsql-libsqlite3",
+  "unstable": {
+   "version": [
+    20210927,
+    2137
+   ],
+   "deps": [
+    "emacsql",
+    "emacsql-sqlite",
+    "sqlite"
+   ],
+   "commit": "d0fac65db8bd10abd845fa18c275d581219086d3",
+   "sha256": "00w1p1ax2xiv1m0p2wlrawyj98fwg69y2p2scqkd4ny1zydc7x73"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    0
+   ],
+   "deps": [
+    "emacsql",
+    "emacsql-sqlite",
+    "sqlite"
+   ],
+   "commit": "d0fac65db8bd10abd845fa18c275d581219086d3",
+   "sha256": "00w1p1ax2xiv1m0p2wlrawyj98fwg69y2p2scqkd4ny1zydc7x73"
+  }
+ },
  {
   "ename": "emacsql-mysql",
   "commit": "9cc47c05fb0d282531c9560252090586e9f6196e",
@@ -27233,11 +27302,11 @@
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20210905,
-    1435
+    20210918,
+    1609
    ],
-   "commit": "d21277a638827623ab84e9e6341312a2da5062ab",
-   "sha256": "12kl6a4y46vldxc25s7npm0748j4hj8g0vvnhfnxy8iq8q2m2i3j"
+   "commit": "1492aefc00abc3355bf04c2ed05f40ff2f523fcf",
+   "sha256": "1yira5lg4kgf94pd9w96k9vlj9lfcs5sz97li45wpiy1l6n0430d"
   },
   "stable": {
    "version": [
@@ -27263,8 +27332,8 @@
     "consult",
     "embark"
    ],
-   "commit": "d21277a638827623ab84e9e6341312a2da5062ab",
-   "sha256": "12kl6a4y46vldxc25s7npm0748j4hj8g0vvnhfnxy8iq8q2m2i3j"
+   "commit": "1492aefc00abc3355bf04c2ed05f40ff2f523fcf",
+   "sha256": "1yira5lg4kgf94pd9w96k9vlj9lfcs5sz97li45wpiy1l6n0430d"
   },
   "stable": {
    "version": [
@@ -27431,29 +27500,29 @@
   "url": "https://git.savannah.gnu.org/git/emms.git",
   "unstable": {
    "version": [
-    20210825,
-    1456
+    20210911,
+    2031
    ],
    "deps": [
     "cl-lib",
     "nadvice",
     "seq"
    ],
-   "commit": "b582a75d033e5a21090c854f58abeefdd238798f",
-   "sha256": "1gmgh9llriqgq8kjdffmyjw5gb9k385fbh258bf7n5yvgpd3bbsn"
+   "commit": "c42fab572846b1dd76d82c5293ccfb6ee2c45991",
+   "sha256": "1jb4di2v1fxjd7qw8mjwzqpr3j8jcbli4jx7236b7kmcid9zfds7"
   },
   "stable": {
    "version": [
     7,
-    6
+    7
    ],
    "deps": [
     "cl-lib",
     "nadvice",
     "seq"
    ],
-   "commit": "8b32529950e5a2e1dd7afed8757ff6bc923c95e2",
-   "sha256": "0pcs95nmdbxahwsqp1fz0m8pgwsxycvf7xixh40sfjgifvbq0a21"
+   "commit": "bc0d2ec1ba99409421d3f75aae315e10b5014b31",
+   "sha256": "13jwf5dxhj1ch2l4klxjy1h1by70lhx99bsjdx23pvr6di0srnj9"
   }
  },
  {
@@ -27724,8 +27793,8 @@
     "emojify",
     "request"
    ],
-   "commit": "f05ab06436e13b3578f3d4d183fcb1bc3a4eeab1",
-   "sha256": "01dnab8mqz03rdd3xcb48csx56cv2ik07sykyqscbiib5vcw5k5k"
+   "commit": "23a0cf469999854fa681d02e3122840864fd4c65",
+   "sha256": "1n3znp78hhbjna6w0raixd439nmy9m0sa38g4pd70kj5l0ci1848"
   },
   "stable": {
    "version": [
@@ -28182,14 +28251,14 @@
   "repo": "emacscollective/epkg",
   "unstable": {
    "version": [
-    20210806,
-    1315
+    20210927,
+    2133
    ],
    "deps": [
     "closql"
    ],
-   "commit": "23045743150f9a50ccc164a710c4d495820de803",
-   "sha256": "0v5v7iw9qyp8ckh9ana61r0fbhffbpsmhjr2yx88kc6ia59vn561"
+   "commit": "366b48e05d4e18eebd6c9d5285d0b0696a5a66bf",
+   "sha256": "0nidb5wyli3rda3yx47anh57mrfs6iw8hs1saq8zkqvja5nw3nmy"
   },
   "stable": {
    "version": [
@@ -28340,14 +28409,14 @@
   "repo": "emacsomancer/equake",
   "unstable": {
    "version": [
-    20210731,
-    2016
+    20210913,
+    145
    ],
    "deps": [
     "dash"
    ],
-   "commit": "f9d741baf42232125663c1d27e01ec04ab0ca85f",
-   "sha256": "0cxax1dgznzvfzwy00spqi609q93gxkabcy6jm6009029gmsdhdr"
+   "commit": "4d6ef75a4d91ded22caad220909518ccb67b7b87",
+   "sha256": "11xfr71y78idcn461p4pz7b0k01nhz15cyl97bjqq6ii5xhbhvdx"
   }
  },
  {
@@ -28837,8 +28906,8 @@
     20200914,
     644
    ],
-   "commit": "731f300deac14e10792a0bbf22c86cbe0c9c7e4b",
-   "sha256": "1fgqk0xvfxaqj737b62ngnqivd8fhp5pakwbh2zvvdl76frkbsmv"
+   "commit": "7f58030124fa99dfbf8db376659416f3ad8384de",
+   "sha256": "0hhc3n6z7p366rywn0zal5lakzpl6m71jxcy0ddd2f358hfzz8ac"
   },
   "stable": {
    "version": [
@@ -28861,17 +28930,16 @@
     20210315,
     1640
    ],
-   "commit": "2ef0ca21ddf75c28b6a1ca07d20c33cbdc24e853",
-   "sha256": "1dzj8frv80lx34chv94ksm83749l7f8195iy337vcpbvgpzf4arf"
+   "commit": "c730c47fa4d22507d6210f8da8e9e6070b20bac8",
+   "sha256": "1l6vj36x1qjfm5imwravw5maxm8m3avm3fkrlzxkzd3f6b44rask"
   },
   "stable": {
    "version": [
     24,
-    0,
-    6
+    1
    ],
-   "commit": "163593593441984f8446f513bdc7684ac5fe067e",
-   "sha256": "0z01hkzf2y6lz20s2vkn4q874lb6n6j00jkbgk4gg60rhrmq904z"
+   "commit": "1b0a9a039a1d078c8e4f25f3eaa765259b256ace",
+   "sha256": "1zxiqilnjrja2ihrsnpzlz2achkws1b7dnliw5qnzvz2sn9gf6fx"
   }
  },
  {
@@ -29417,11 +29485,11 @@
   "repo": "zwild/eshell-prompt-extras",
   "unstable": {
    "version": [
-    20201115,
-    440
+    20210925,
+    110
    ],
-   "commit": "d7d874ce3da3ae55a42f669aca723a8774c8292c",
-   "sha256": "1ahydmiffxn4mp76fmzax73fx1lws37nacnnxp1imxnvmk8f0zjp"
+   "commit": "c2078093323206b91a1b1f5786d79faa00b76be7",
+   "sha256": "1zchbl59jkay46w8rf2skza71al2xf9lqsssjd22s5h5vwkl64kn"
   },
   "stable": {
    "version": [
@@ -29723,11 +29791,11 @@
   "repo": "emacs-ess/ESS",
   "unstable": {
    "version": [
-    20210818,
-    843
+    20210924,
+    1606
    ],
-   "commit": "a7ce81bb768d7cc410885711cf99bad0f8941ac3",
-   "sha256": "0kz9diqb26ksrgnfqdcdgf48sqjapvfg6z1fjk9ib2q2si6nv0yx"
+   "commit": "b1d299c96e73dc892b0065c1617205dd4b9f8ab8",
+   "sha256": "0i2qbcnym942y9lcx5950pqbi5l9f3ihndvs84w2crr9d7s2v13d"
   },
   "stable": {
    "version": [
@@ -30520,15 +30588,15 @@
   "repo": "emacs-evil/evil-collection",
   "unstable": {
    "version": [
-    20210904,
-    830
+    20210926,
+    2019
    ],
    "deps": [
     "annalist",
     "evil"
    ],
-   "commit": "869d056dcab5eb9781824bcd591bf946969b8b41",
-   "sha256": "0vm5xncxvnys957pxq6ih6bz65v65aglpjavbf5lypycwjq55iqn"
+   "commit": "74f8c302ab626904de5beb26feaeef2ebff3d220",
+   "sha256": "05p7f3b3m20cr8j8i801a17jrj880xjfvjsf2pgk7yrils6snpak"
   },
   "stable": {
    "version": [
@@ -31086,26 +31154,26 @@
   "repo": "redguardtoo/evil-matchit",
   "unstable": {
    "version": [
-    20210819,
-    5
+    20210923,
+    931
    ],
    "deps": [
     "evil"
    ],
-   "commit": "24a95751f48fb64246de15278734e0179c9f622f",
-   "sha256": "0gdfnpzzy6y9626nqia7rs5l37bl31nndn1m71dnm0qns5cqfngk"
+   "commit": "9b228b097a863e9deef8033b11747597e055674b",
+   "sha256": "0cxv1bmbnir59k778dip5mkjyqhbh10pk9b4ayvwpgiz25dlp4ss"
   },
   "stable": {
    "version": [
     2,
-    3,
-    13
+    4,
+    1
    ],
    "deps": [
     "evil"
    ],
-   "commit": "80dc731ab736545541546ca64187e850bf0e39c8",
-   "sha256": "1j1p4z6ps58nbsh55l9h30gxbkrzwzkjpq7zl50q6yfc84z7byzk"
+   "commit": "9b228b097a863e9deef8033b11747597e055674b",
+   "sha256": "0cxv1bmbnir59k778dip5mkjyqhbh10pk9b4ayvwpgiz25dlp4ss"
   }
  },
  {
@@ -32038,15 +32106,15 @@
   "repo": "meain/evil-textobj-tree-sitter",
   "unstable": {
    "version": [
-    20210904,
-    1350
+    20210927,
+    630
    ],
    "deps": [
     "evil",
     "tree-sitter"
    ],
-   "commit": "a315a8832fc170c163be01c31b625b19641ce20a",
-   "sha256": "0msg9kpj4sajcszjamb8gqbi9hdhybsg1gdajprzg0p5z09sv863"
+   "commit": "84c292c69bb5edbbbe7b84d319ab7484a449988a",
+   "sha256": "09xh56zdlk4iyccah6wjy31hd5sjr8qjh641kig4mb0wgssggms6"
   }
  },
  {
@@ -32461,14 +32529,14 @@
   "repo": "purcell/exec-path-from-shell",
   "unstable": {
    "version": [
-    20201215,
-    33
+    20210914,
+    1247
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "bf4bdc8b8911e7a2c04e624b9a343164c3878282",
-   "sha256": "0b19lhidn2kvkc4aaa1x634y2biryq85di1iwxdh8070k4j2yw9s"
+   "commit": "0a07f5489c66f76249e6207362614b595b80c230",
+   "sha256": "081p104ma9b7nzhs42y6zn8r8vz5dp7kz6vp79xdyl42w9dqinww"
   },
   "stable": {
    "version": [
@@ -33223,14 +33291,14 @@
   "repo": "jrosdahl/fancy-dabbrev",
   "unstable": {
    "version": [
-    20210901,
-    637
+    20210909,
+    752
    ],
    "deps": [
     "popup"
    ],
-   "commit": "a2e8449e4ceda45adc5ab7b7d2225c2cc3765371",
-   "sha256": "165mv9v18fyyha4b27yhardb1k8i30qjchz1lgrfnzv15qv0d7yg"
+   "commit": "9435ad63c1c4756f574ae98d2d63ecf1189ec832",
+   "sha256": "1qnh6ykmwvwk06rpi8pcvql5zq9gpiz2xiyl3j2imhmx1jiw4xdz"
   }
  },
  {
@@ -33288,14 +33356,14 @@
   "repo": "condy0919/fanyi.el",
   "unstable": {
    "version": [
-    20210905,
-    1203
+    20210925,
+    1532
    ],
    "deps": [
     "s"
    ],
-   "commit": "352fc9ae3230e87470fcbb638d623169c2e582f9",
-   "sha256": "06w54klzl9781bxmxhx0vhj1yj6ym8i68fb1bry9yhy8r3qamyip"
+   "commit": "1b5c4337137a5ea1576e0389672b1c13e4d135bc",
+   "sha256": "1lyk5saw0skn4554z2199gybp5ckcwbhx95l6swwxwq0iq7xmilg"
   }
  },
  {
@@ -33635,11 +33703,11 @@
   "repo": "technomancy/fennel-mode",
   "unstable": {
    "version": [
-    20210817,
-    1612
+    20210926,
+    753
    ],
-   "commit": "47152970a98734723b5086b5c774f50da34c0488",
-   "sha256": "1p9fi5rrqlcx9gg5gljdndmi318x0z5zzxryi1kbqkkc8119kbsg"
+   "commit": "81a3be351ce35d57c648d7b1cf83fbf70600cfba",
+   "sha256": "0hfid4zi7c9hjszv8awmapvac5g2z4cwyvr34iaa7kmjyqljlw8r"
   },
   "stable": {
    "version": [
@@ -33681,8 +33749,8 @@
     "f",
     "s"
    ],
-   "commit": "142a7a5ecd79b4a3db7ce3dfdd0d87ceeedab468",
-   "sha256": "1lmfnc5nljghqapciaqrvmj177v3m1ybndf7mjj74d6n41gphwcj"
+   "commit": "3d524dd404862de1a40ec5834cc1b85137a1acd2",
+   "sha256": "1ds46hl7givwmw4zsz4nx7wg4n9xxmn1a806dxkjjqcp0cvhv4l5"
   },
   "stable": {
    "version": [
@@ -33792,8 +33860,8 @@
     "dash",
     "helm"
    ],
-   "commit": "f7dd8a310f5364f1e1549082ef231c3c27285e89",
-   "sha256": "1w1f924as6l0s9dkpjjk6bnkp29x52mf5pzzqxqsigp2r1z6k2lk"
+   "commit": "4d93a560f28a7f130800ac5a778f3e4da41a30e0",
+   "sha256": "10idrmgq58w3nbskhw9513kvza0by9dfdin8bh0r4kg99kvhrmdh"
   }
  },
  {
@@ -33853,8 +33921,8 @@
     20210707,
     354
    ],
-   "commit": "cad66696f334f70adf2b8bdf9910852c017dbdd0",
-   "sha256": "0jg7gppjf39qzwb44n1q7bikhqvxs5hr4yd403v7apf75z0hpc3m"
+   "commit": "562d6d5118097b4e62f20773fd90d600ab19fb61",
+   "sha256": "0v5irns6061qx0madrf2dc1ahkn4j90v8jpx16l69y9i98dh6n5k"
   },
   "stable": {
    "version": [
@@ -33976,20 +34044,20 @@
   "repo": "redguardtoo/find-file-in-project",
   "unstable": {
    "version": [
-    20210813,
-    657
+    20210924,
+    952
    ],
-   "commit": "f26f081f835165bfb05e247afbfbcbddf53236a5",
-   "sha256": "13vsmi02v1rv5h2m62s36dw21781nxsj9dj4hlaxfz2v5avmp00c"
+   "commit": "1d2f0b374460be798ba5c4854d3660e9b4d6d6f7",
+   "sha256": "1aqsgfbhc382h009hv3xqh5kq5x7y3smk1vc0vj3bwfg95fw6jdx"
   },
   "stable": {
    "version": [
     6,
     1,
-    1
+    2
    ],
-   "commit": "f26f081f835165bfb05e247afbfbcbddf53236a5",
-   "sha256": "13vsmi02v1rv5h2m62s36dw21781nxsj9dj4hlaxfz2v5avmp00c"
+   "commit": "52274e6001545bdf45c6477ba21bfaa8eca04755",
+   "sha256": "0v5c9cnwlbw6jj371swhd5bs8sb2zf6g5yjvhdsfnxly7g3dg636"
   }
  },
  {
@@ -34098,8 +34166,8 @@
   "repo": "LaurenceWarne/finito.el",
   "unstable": {
    "version": [
-    20210904,
-    1352
+    20210919,
+    929
    ],
    "deps": [
     "async",
@@ -34110,13 +34178,13 @@
     "s",
     "transient"
    ],
-   "commit": "0895002dfacdaab9010a35c190139384935cb4d0",
-   "sha256": "0cg6axjv41da3ryxq2vszhn8f7jslc8ipf8izh1h7ldg2li5kz9c"
+   "commit": "ae37ef3a81107b92623187443e764ce0b3d92a6f",
+   "sha256": "1n4qks5i75w07hrradai67chpbrz0wgck52ydylmjkkjwg2n1bp0"
   },
   "stable": {
    "version": [
     0,
-    2,
+    3,
     0
    ],
    "deps": [
@@ -34128,8 +34196,8 @@
     "s",
     "transient"
    ],
-   "commit": "bf720fec1fcd46664dce66a667ef77a1c80ef89a",
-   "sha256": "0q55ny88rpc2xrnkbpmifb9nnshjlx69mwf6kvxqryljvcjbk69y"
+   "commit": "b7cbb5fa672031cbc9d7de18797ecdd2df8e224f",
+   "sha256": "00rimqh2hmz9hzqq5piq0bn60rh820ym18r7irh6dv4vdk06zww8"
   }
  },
  {
@@ -34535,11 +34603,11 @@
   "repo": "seblemaguer/flatfluc-theme",
   "unstable": {
    "version": [
-    20200707,
-    630
+    20210908,
+    1423
    ],
-   "commit": "5a30b1cd344ac0d3c3bf9dab017805ab96897b54",
-   "sha256": "0vcinly3lrrkbihafgxcv084zn8fhw94wc8qjjq2lwcc1db7lfjc"
+   "commit": "33726cd072ad83c6943e1c3b83db2fff60f324ce",
+   "sha256": "1nai41dzpnmv63k75xnhc64vipb9nqyv3k75mp2g8csxz569ph2l"
   }
  },
  {
@@ -34634,27 +34702,27 @@
   "repo": "plandes/flex-compile",
   "unstable": {
    "version": [
-    20201218,
-    1549
+    20210914,
+    1255
    ],
    "deps": [
     "buffer-manage",
     "dash"
    ],
-   "commit": "bc1f0804f089686260b64d5e4dde80c0c9f6df21",
-   "sha256": "0l9dxh9578gsczhq944id0lacwdr4k7383d5i147v7c6l7s8d7sw"
+   "commit": "64f61ba1c113be38e4eae2a1fcee5596223c5d85",
+   "sha256": "143fzny0l5d8vci43nsgaq2a4ns1qmz01bd35c0s66gl62f02w74"
   },
   "stable": {
    "version": [
     0,
-    7
+    9
    ],
    "deps": [
     "buffer-manage",
     "dash"
    ],
-   "commit": "bc1f0804f089686260b64d5e4dde80c0c9f6df21",
-   "sha256": "0l9dxh9578gsczhq944id0lacwdr4k7383d5i147v7c6l7s8d7sw"
+   "commit": "64f61ba1c113be38e4eae2a1fcee5596223c5d85",
+   "sha256": "143fzny0l5d8vci43nsgaq2a4ns1qmz01bd35c0s66gl62f02w74"
   }
  },
  {
@@ -34848,11 +34916,11 @@
   "repo": "amake/flutter.el",
   "unstable": {
    "version": [
-    20210304,
-    1341
+    20210914,
+    17
    ],
-   "commit": "960b63576a13b7bd3495d0ad1883ed736873543b",
-   "sha256": "0l6k8ydrdbwms8va45jw88514ichj1qxbxkq8mfvvacb3rkb0gj0"
+   "commit": "81c524a43c46f4949ccde3b57e2a6ea359f712f4",
+   "sha256": "16j455iymwcnqh6zwwlk47x9jsdim4va9k4il3qqj8bwgjv30xmb"
   }
  },
  {
@@ -34870,8 +34938,8 @@
     "flutter",
     "flycheck"
    ],
-   "commit": "960b63576a13b7bd3495d0ad1883ed736873543b",
-   "sha256": "0l6k8ydrdbwms8va45jw88514ichj1qxbxkq8mfvvacb3rkb0gj0"
+   "commit": "81c524a43c46f4949ccde3b57e2a6ea359f712f4",
+   "sha256": "16j455iymwcnqh6zwwlk47x9jsdim4va9k4il3qqj8bwgjv30xmb"
   }
  },
  {
@@ -35907,8 +35975,8 @@
    "deps": [
     "flycheck"
    ],
-   "commit": "6e2bc77da6e2a8812246b4717d97b68675ed84f1",
-   "sha256": "02m22d9y152aj7aba736j5gxpniqr0rc2k8iyq9cgbgavfhbr3ac"
+   "commit": "8b68168db13df4e393d65ca8c0464019dcc45745",
+   "sha256": "1fiycjznzpv0gm41xx8xgqkzsjg04zgg6v4prlaqx4vfzh069a2k"
   },
   "stable": {
    "version": [
@@ -35986,8 +36054,8 @@
     "grammarly",
     "s"
    ],
-   "commit": "c4b3c5b4889ee719b6dd0800305f9be869cfd7ec",
-   "sha256": "0sb8fvkzhc1f1p28mmplj2ld97v8lkpwz4frf62hn3jg21fzj7pk"
+   "commit": "509641db723adff48781cfaef391f87e19d043a4",
+   "sha256": "1gqd21w8n2b4yfdi46qn0q01csglw5gr1f7l8maldxff10l11fyg"
   },
   "stable": {
    "version": [
@@ -36412,8 +36480,8 @@
    "deps": [
     "flycheck"
    ],
-   "commit": "c4a1dd0b23b8b25ba706eed48ae7d3e97bf4f349",
-   "sha256": "1zcp9brh9cygga0yflw4saf7bf503ll1l4nmhf79h039xm7p3rcz"
+   "commit": "4fcf88d131fd0e149a7f1c787c07f4e03ea24fe8",
+   "sha256": "0p1fmxgbpfh3bihpdaqd2dfsgi3s9x17nhb8439livfrjhqdhfhd"
   },
   "stable": {
    "version": [
@@ -36620,26 +36688,26 @@
   "repo": "GyazSquare/flycheck-objc-clang",
   "unstable": {
    "version": [
-    20201003,
-    1053
+    20210911,
+    1023
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "5e74a5a796e73fca7f3fd15986fefa56529b8e98",
-   "sha256": "11sdxlqwk4wa3pgbfyxjq100yra11iya61wnx6c01n2fxmf82iih"
+   "commit": "5a441a31e58de17da94f933277150be39198d98c",
+   "sha256": "05j5bngvf3vpabjv7gcm5qar73mr1dyba7z9g1x4i385dgm97f6z"
   },
   "stable": {
    "version": [
     4,
     0,
-    1
+    2
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "5efd0a929cefacbe1020fe1a80d27630a619a165",
-   "sha256": "10cqqy78jfsmqx6m8i0xfm9iwfjffaf1c29c8918bc9hw813gpaq"
+   "commit": "5a441a31e58de17da94f933277150be39198d98c",
+   "sha256": "05j5bngvf3vpabjv7gcm5qar73mr1dyba7z9g1x4i385dgm97f6z"
   }
  },
  {
@@ -36842,8 +36910,8 @@
    "deps": [
     "flycheck"
    ],
-   "commit": "ca00e018ecb9ebea4dde7f17eadb95d755ea88ab",
-   "sha256": "0j2klnv15v2gqnly5vgdrdrkccsza9mwz5c87i6qgnfawmnsh32d"
+   "commit": "3c303551cb9c317e49878cb860c6ed6d142d9613",
+   "sha256": "1mm558vjyjk5cxxwns69fh477ws02hhmh0ain46zp7qdz6h08nbk"
   },
   "stable": {
    "version": [
@@ -37152,8 +37220,8 @@
     "flycheck",
     "rtags"
    ],
-   "commit": "3a057f127b931c683288f8731f05ba5e2aab4133",
-   "sha256": "1brf05grh0xdcjllaiixpjxmcg2j130gcrxkqm5v4ryb1w9fki7g"
+   "commit": "cdff9b47fc17710aad7815652490c3c620b5e792",
+   "sha256": "0mrb2dayd8ls56cjlp63315ai0ds09d4qsajgv5kks2gqqxbkrjb"
   },
   "stable": {
    "version": [
@@ -37305,26 +37373,26 @@
   "repo": "GyazSquare/flycheck-swift3",
   "unstable": {
    "version": [
-    20201003,
-    916
+    20210910,
+    1244
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "f83b2bb7086e54beb2bd2df406a498927a7b2fba",
-   "sha256": "04rdc8jsb8gx2bhrf7rwpyrw4pw04638j574g6614f9h1whpw9jw"
+   "commit": "54193175c87a4c0bbf7ed16a3e76d6daff35c76f",
+   "sha256": "000fp4qzmc4kbjji03lxwafyvv32r4i7adf29j9s7v7dmdljpndl"
   },
   "stable": {
    "version": [
     3,
     1,
-    1
+    2
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "35119a559206fd62e87018c605d4f302300e831d",
-   "sha256": "1m7jay1fvi2zljjd0j1ghc1n1cqpz4l8vw94jfywz4l8w0c9xbkh"
+   "commit": "54193175c87a4c0bbf7ed16a3e76d6daff35c76f",
+   "sha256": "000fp4qzmc4kbjji03lxwafyvv32r4i7adf29j9s7v7dmdljpndl"
   }
  },
  {
@@ -37683,8 +37751,8 @@
    "deps": [
     "flymake"
    ],
-   "commit": "afd458daf88f475cfacdd22375635e43a5017564",
-   "sha256": "17fzs4r22nlf27xcdfj9qs337879xkk9hgq121dgxd93xy3n0ky7"
+   "commit": "0c9f3fa273cf1cea8fd64c2b3c20119e2d5c8f6e",
+   "sha256": "0vw21na55i7fxrls5b3frf2mml7nk8k6y39936r7gbnmn00dcmam"
   },
   "stable": {
    "version": [
@@ -37904,15 +37972,15 @@
   "repo": "emacs-grammarly/flymake-grammarly",
   "unstable": {
    "version": [
-    20210814,
-    1628
+    20210913,
+    1416
    ],
    "deps": [
     "grammarly",
     "s"
    ],
-   "commit": "28888bc8d1c795e1b2d798fb5c6cdcc16571c73e",
-   "sha256": "0vm10sx3w3y110s0qkdiabqnf5fvfjixgnq456rbh8v30y1wgrkc"
+   "commit": "3cdf30a6d45778640252c6ab563b53382fd4a4d3",
+   "sha256": "0hbjixzzgm0jmpp5xp3407n0rm0b1iah94kzj2mqk2xrg1qmbbbk"
   },
   "stable": {
    "version": [
@@ -38161,8 +38229,8 @@
    "deps": [
     "s"
    ],
-   "commit": "5c93f538978f2d272e5210b27f5255ee87b6b61f",
-   "sha256": "1awd69ns238ia27k2njlx65gkyscxzayyyx777rbmy6g259bndzq"
+   "commit": "cd6e5602e58bd9c03ec1c6a3b01c337d17ebf0fe",
+   "sha256": "1gjwxycbpvf3z332y5my6w57mjmqgs9mwfcfi0p3jdby18ykwyd2"
   },
   "stable": {
    "version": [
@@ -39286,8 +39354,8 @@
   "repo": "magit/forge",
   "unstable": {
    "version": [
-    20210906,
-    1234
+    20210928,
+    1925
    ],
    "deps": [
     "closql",
@@ -39300,8 +39368,8 @@
     "transient",
     "yaml"
    ],
-   "commit": "86e18914eac706928e66705418c765f34d077703",
-   "sha256": "01i8vb120vn8wmiscyjhk3zl7qk0zrnydkq4d282w9b5sqzrgjpp"
+   "commit": "f747447557cd33df2d2914f7fad564df4798ea2b",
+   "sha256": "1ab7b54wqmp779s7fwhbgdfha3sh2jr55xs1pnjrx60azkvllzq3"
   },
   "stable": {
    "version": [
@@ -39355,15 +39423,15 @@
   "repo": "lassik/emacs-format-all-the-code",
   "unstable": {
    "version": [
-    20210824,
-    1659
+    20210917,
+    651
    ],
    "deps": [
     "inheritenv",
     "language-id"
    ],
-   "commit": "06d4d9ee6dd79941d26798cc9754b9c9be87e932",
-   "sha256": "1bcqj4v5zrqs1ysvvnvar422c3xh1n5yvl1mg7rfwybd0l5pzc80"
+   "commit": "dfaf3e4a80d064f2a138b0a4b6a7e85263168fbf",
+   "sha256": "0l0cqcfr48wkihba6a6krh38z0xgmbd9vdgf0izx6vzdl6j0r2zb"
   },
   "stable": {
    "version": [
@@ -39983,16 +40051,16 @@
   "repo": "waymondo/frog-jump-buffer",
   "unstable": {
    "version": [
-    20210809,
-    1702
+    20210906,
+    1634
    ],
    "deps": [
     "avy",
     "dash",
     "frog-menu"
    ],
-   "commit": "bed6c483445017698a1ec27fc61edeffefc004b2",
-   "sha256": "0yriw08f9crl2basr1a06m73kln8qk1w0n1ljcr4zr6j7ya1fcdf"
+   "commit": "387fa2a61a9e4b50701aece19dd798361f51d366",
+   "sha256": "104nhnix34ymkkgdvxn612d1k4iy95swrmb5isknd48c5mys94gq"
   }
  },
  {
@@ -40863,14 +40931,14 @@
   "repo": "emacs-geiser/gauche",
   "unstable": {
    "version": [
-    20200802,
-    1300
+    20210911,
+    1041
    ],
    "deps": [
     "geiser"
    ],
-   "commit": "66e51430bded0f0e2037f474818a7bbaafb2906c",
-   "sha256": "1gsvl0r6r385lkv0z4gkxirz9as6k0ghmk402zsyz8gvdpl0f3jw"
+   "commit": "fd52cbaed9b0a0d0f10e87674b5747e5ee44ebc9",
+   "sha256": "1sv1a6lhxn8xhbgajz2knrblnaaryp3fz4yw19ggzdx4r30k278y"
   },
   "stable": {
    "version": [
@@ -40918,14 +40986,14 @@
   "repo": "emacs-geiser/kawa",
   "unstable": {
    "version": [
-    20210427,
-    1626
+    20210920,
+    1607
    ],
    "deps": [
     "geiser"
    ],
-   "commit": "3d999a33deedd62dae60f3f7cedfbdb715587ea7",
-   "sha256": "1i4ywb4ggq884p2lbpmp6y53l8ys5ajma7sk21zxi1jx28nb01nm"
+   "commit": "5896b19642923f74f718eb68d447560b2d26d797",
+   "sha256": "1vv8i3qqk8690p4cpklvy7g3alh5fb3v7h3b91dj1gardzf0vwpf"
   },
   "stable": {
    "version": [
@@ -41034,11 +41102,11 @@
   "url": "https://git.carcosa.net/jmcbray/gemini.el.git",
   "unstable": {
    "version": [
-    20210901,
-    1406
+    20210909,
+    1442
    ],
-   "commit": "0a02e97cc2ce2ddd97c7624187c7e7b6ab2e9fe7",
-   "sha256": "18vd78ya03d3x7aib2x7d3snripi7r5xrkyi7vm2xxzx91fan4rf"
+   "commit": "60bd07b3a1e532c950c132673777ceb635c9960d",
+   "sha256": "1dj6bmlrqkqvykasdav9f4jw8aykqj6c0jr09r9x4sb2w0pcd9ik"
   },
   "stable": {
    "version": [
@@ -41058,14 +41126,14 @@
   "repo": "noctuid/general.el",
   "unstable": {
    "version": [
-    20200516,
-    50
+    20210918,
+    1525
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "a0b17d207badf462311b2eef7c065b884462cb7c",
-   "sha256": "0wn5rk3gkimdklip392mnjrmkymgrb7q9skifi03cbpjam1anzvv"
+   "commit": "a78da8f74fddb84412b98b9a8c881af4dce7ab24",
+   "sha256": "11rx5i0fmigjydpm2w4gwgrsf74a4xa856i17i6056mw1sjsjwaq"
   }
  },
  {
@@ -41183,11 +41251,11 @@
   "repo": "matsuyoshi30/germanium-el",
   "unstable": {
    "version": [
-    20210821,
-    1813
+    20210912,
+    1407
    ],
-   "commit": "88a14826695b60ac218c2b3beadba0dbd89bcd60",
-   "sha256": "1h85zpli5ysbfx6j0ajmkyngmj1nq6qwkx94kl0risamz8lxvk7r"
+   "commit": "22e7aac319f45b45c884d504f060f27b2dae159f",
+   "sha256": "010sn05dpscj8nikr8hgvyybqdya6597kvh9a0ck1a4papqncbvm"
   }
  },
  {
@@ -41198,8 +41266,8 @@
   "repo": "thisch/gerrit.el",
   "unstable": {
    "version": [
-    20210620,
-    334
+    20210923,
+    1846
    ],
    "deps": [
     "dash",
@@ -41207,8 +41275,8 @@
     "magit",
     "s"
    ],
-   "commit": "ac555ccec74c48297bac0944a207e5b8aceac49e",
-   "sha256": "053gn6ja80810y4a2dayz3xy1bmzb7w06lvf87difa0nhm3mr54g"
+   "commit": "6c0321c4d0a73ff10212a5c254928fcada711081",
+   "sha256": "0b81ysgpvpsqgjpjdjphxbr0yjpdyq803smfg4bn6i6jw2y1ipmm"
   }
  },
  {
@@ -41466,15 +41534,15 @@
   "repo": "magit/ghub",
   "unstable": {
    "version": [
-    20210727,
-    1414
+    20210923,
+    2031
    ],
    "deps": [
     "let-alist",
     "treepy"
    ],
-   "commit": "00a77b79c28e22db1b151c3f7857073ccbeff726",
-   "sha256": "0qrp2n53fhvwr5ndnmfzh841g88hzmcgz3i54hbcqq1gj6vwqd7f"
+   "commit": "0f459abf32f18b772458a5f7458b4bfc2c680b28",
+   "sha256": "03417ddx12f1yxw8bfjgkq24yzs8kywxckgn34kw53qa8h6akspf"
   },
   "stable": {
    "version": [
@@ -41832,16 +41900,16 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20210806,
-    1607
+    20210920,
+    1355
    ],
    "deps": [
     "dash",
     "transient",
     "with-editor"
    ],
-   "commit": "d173de73e96e207d4ba3821e1d720c8d81f6bafb",
-   "sha256": "1yq077j2fvmgpji6arlliq00bcs08bhl877fsklhq6j0yif1vz9s"
+   "commit": "f53148a569191bdbfb78d76f28481b91c60cb846",
+   "sha256": "0nlw3p77d625dw7maaihs65x5dz0i7alnzyinjiw42kd1cvyxrgh"
   },
   "stable": {
    "version": [
@@ -41935,11 +42003,11 @@
   "repo": "emacsorphanage/git-gutter",
   "unstable": {
    "version": [
-    20210730,
-    429
+    20210928,
+    1629
    ],
-   "commit": "1003c8cbe2367482ad02422ace0a85a7d56d01d3",
-   "sha256": "1w2rlxn731jly7v8ks0w670i6351darkh75dvczic50116hfnwnv"
+   "commit": "f9892f0fd1ad881fb293c161b0aba81ac6e8a2e9",
+   "sha256": "1ymrmzrcjqqv8sdgi5lyl50nkzpqxfq3s721q31mpx79mkjciqip"
   },
   "stable": {
    "version": [
@@ -42958,15 +43026,15 @@
   "repo": "Kinneyzhang/gkroam",
   "unstable": {
    "version": [
-    20201204,
-    917
+    20210914,
+    1311
    ],
    "deps": [
     "company",
     "db"
    ],
-   "commit": "b40555f45a844b8fefc419cd43dc9bf63205a0b4",
-   "sha256": "072r4q03ddy4mkqqlvhsgjh6i5pcjkgzvpv8n7433qgxgdbyhwaa"
+   "commit": "a9c9034a8fa3c08ec3097ae40e227d400d766db9",
+   "sha256": "1fc8srqvygiv3h2hw31vy20ip6kbm2m1aq5imx01fw9qig7xfv47"
   },
   "stable": {
    "version": [
@@ -43249,11 +43317,11 @@
   "repo": "lokedhs/gnu-apl-mode",
   "unstable": {
    "version": [
-    20210904,
-    509
+    20210907,
+    223
    ],
-   "commit": "c1203e8ff655ba776ecdc49b3420aaed4bd37952",
-   "sha256": "1hicrnwn4z0q0v39qdhfwgailgy6fw433gvk70pm779npp2zv90s"
+   "commit": "f66273ba34a6f1d2bbb39bec9a6b4e38dc8d48f1",
+   "sha256": "1540z31hkz4mg9kkxkl7ii1pz1hy446j23r42la1qbchif6q0zpz"
   }
  },
  {
@@ -43389,11 +43457,11 @@
   "repo": "unhammer/gnus-recent",
   "unstable": {
    "version": [
-    20210604,
-    720
+    20210920,
+    902
    ],
-   "commit": "09b9e96f8e0ab006d9cfe8f5ab000ce7e50ef4de",
-   "sha256": "0qsnfiqcivy7czg2j7kdsifz7p5nid1zvw6zdnaihghzdxa1w1ia"
+   "commit": "dfa0e687601e78d6be82530413cb00edb1a39889",
+   "sha256": "021rq3qp3544abqzr8cdsblpqh8yh2ss3f9gsf5sifckz7127h0s"
   },
   "stable": {
    "version": [
@@ -44383,8 +44451,8 @@
     20180130,
     1736
    ],
-   "commit": "d88a5b7b59948d23977942ee62037e8912ff68ce",
-   "sha256": "1k29za2g3b10jy3nlkg09h5jn8d25w9yghrmz8cvm8zghxkqi2m7"
+   "commit": "9a6a5d3db386f1ebc6ad4a47a719cc92d2f34464",
+   "sha256": "103kz081y15jcajmkaqaxc57gx8v0aypa91ql8gjwjx5hapawhvx"
   }
  },
  {
@@ -44626,8 +44694,8 @@
     20210323,
     332
    ],
-   "commit": "1ed2df72f495784a2eccbe61de5f1b01b854fbea",
-   "sha256": "0hr6yhsr2x745i1q9sywvgr8xwvnpc05lr3zi84gci0frlab92d9"
+   "commit": "51a66148c31f0ee7fdcc7aa554ae42e9c4db876c",
+   "sha256": "1g5ccjlqrgwifnsxq995isd09h7dx182ii0gxb5536dp26cd0464"
   },
   "stable": {
    "version": [
@@ -44713,8 +44781,8 @@
     20210323,
     422
    ],
-   "commit": "4cef6cab89eab5906330412efee6a3d9564f6e14",
-   "sha256": "02hywgvy9d0mhan595jgc2x6vqy428hi9ha9zybiz1hl2394xila"
+   "commit": "0af704e85d3b15ecb8c45b2f48ed9a34a375a2fe",
+   "sha256": "05h7jzm31b139vsv1175ck0nk33wim63k01x42dn6ffmlgkvc8lc"
   },
   "stable": {
    "version": [
@@ -44743,8 +44811,8 @@
     "magit-popup",
     "s"
    ],
-   "commit": "e49ad93a11f6e0528d1dc2b6d6d4ec2a131636e0",
-   "sha256": "0hs2vk9fp860y2fldr6d85hlpizccj0v5a7bjmkirvfnk2w086mv"
+   "commit": "66669ef8d3089209f3295f0fba6df9a470e7ddbf",
+   "sha256": "02jcrbi8hal0nmvnjwq9rb7ax9r2f8z2z0ca2gkar2qpdia87hhn"
   },
   "stable": {
    "version": [
@@ -44978,8 +45046,8 @@
     "s",
     "websocket"
    ],
-   "commit": "46e802631a136cf356f5563005c9f9f5dedd09ed",
-   "sha256": "01vw411ngj325q1irhkx3fmf7g0mh99yrc72cxz3275mnc0dpdpj"
+   "commit": "e0ae37f23a34ff0b7959963314410f30d75dddb1",
+   "sha256": "0pjvlamld25rbphpnwjyvfscmk7im6qvj9cgy8gd8d7hlzch49cv"
   },
   "stable": {
    "version": [
@@ -45157,11 +45225,11 @@
   "repo": "davazp/graphql-mode",
   "unstable": {
    "version": [
-    20201001,
-    2113
+    20210912,
+    1544
    ],
-   "commit": "2371316a750b807de941184d49ca19d277ecadcd",
-   "sha256": "07k0r4khzx58m6bb13lsczlxakzipl9zxn68ymag4ibim5wf2j3n"
+   "commit": "1912bd08f558e4609f4dd30ba91181b6ce7f69d9",
+   "sha256": "0938cb40i5gs8sqksn2k1zpjm1g9a989dm7fb80dzm71r32y596n"
   }
  },
  {
@@ -45502,11 +45570,11 @@
   "repo": "rexim/gruber-darker-theme",
   "unstable": {
    "version": [
-    20200227,
-    2238
+    20210921,
+    1408
    ],
-   "commit": "7f95ce96079eb22b9214435ed25c5af98f60b482",
-   "sha256": "1zdqbjhcb8b1f4szzjmkzhpxcg17dqfp91882h95f1x9c2an5gdw"
+   "commit": "091515cee37e586f2028d1226f5ec40e2080f2f9",
+   "sha256": "0dp2c97rww8brpw933szfcgdvxaxnq748bs274favsq9ikm12708"
   },
   "stable": {
    "version": [
@@ -45890,11 +45958,11 @@
   "repo": "Overdr0ne/gumshoe",
   "unstable": {
    "version": [
-    20210812,
-    1631
+    20210923,
+    2359
    ],
-   "commit": "35a4b0f45437309a10e2c72e523012c2e2eded07",
-   "sha256": "16h691h1078m5gm1xqypiapr671i7phsc3kl196m8n3dqypwjj9m"
+   "commit": "b5c7121a4a6e67c7e90bb6d8363936e50876093f",
+   "sha256": "0iccr1sjkbaw4lb3dja9bgyix6gwknvbmkk7xdn3misphl0fvnk1"
   }
  },
  {
@@ -46085,8 +46153,8 @@
     20210226,
     1226
    ],
-   "commit": "cea521750eddb3a70ccd38789d12b09bbdc7e906",
-   "sha256": "0mc9v8az97kap11f8np55xkbrl4mbiy6jfg76jaagkdsfizqpx5a"
+   "commit": "ccfa75c0b3d67201cdf0f2324f311544ade498db",
+   "sha256": "0cssj9ql66l842kv5lnkp26cf5r21a0b71l3bypv671jxqsc5l2h"
   },
   "stable": {
    "version": [
@@ -46477,11 +46545,11 @@
   "repo": "haskell/haskell-mode",
   "unstable": {
    "version": [
-    20210816,
-    716
+    20210908,
+    1543
    ],
-   "commit": "333205066754348b3dd47c5ce834757dd1bbdf48",
-   "sha256": "1dd79bhvqcz2jwwki6q99815a99agadqk2dbbn7ib4s135xy4fyb"
+   "commit": "8402caa341d90b4236f5c0a802751f9023ccfbe7",
+   "sha256": "05pp38r8gb94w8gxnm3rkrawa7d73538lpz7lwccmlr83pvpl0cb"
   },
   "stable": {
    "version": [
@@ -46623,6 +46691,36 @@
    "sha256": "1j9cvy95wnmssg68y7hcjr0fh117ix1ypa0k7rxqn84na7hyhdpl"
   }
  },
+ {
+  "ename": "hass",
+  "commit": "d9f55bfa87d6fbaeafe713f8862369ea013a0c67",
+  "sha256": "1jmxngfjad8vqd6abgqhf2a8x3vysxfhwk4qs0c327qfazmd7vq3",
+  "fetcher": "github",
+  "repo": "purplg/hass",
+  "unstable": {
+   "version": [
+    20210913,
+    2051
+   ],
+   "deps": [
+    "request"
+   ],
+   "commit": "1a9d6dd6ce52938a5e5aa34d737ea5eab8f4c193",
+   "sha256": "0hs7qfd6ns7lsvcnh12z8yq171yhj2l4qj32m3xq9qrmimzdc9g9"
+  },
+  "stable": {
+   "version": [
+    1,
+    2,
+    1
+   ],
+   "deps": [
+    "request"
+   ],
+   "commit": "7b068b91f99ac37c36ad9785863bb2e626179a8b",
+   "sha256": "0w7q0394q52bxhmn1f72dmfrisg03y6j35hp0rsb2i7rqzv8fdkp"
+  }
+ },
  {
   "ename": "haste",
   "commit": "855ea20024b606314f8590129259747cac0bcc97",
@@ -46752,8 +46850,8 @@
     20200315,
     2129
    ],
-   "commit": "e12b1df2ca28d2b06c471cd709c038a2dc0bcdbd",
-   "sha256": "05j97g2l4rdx35a435xpdpq1ixgf9j94828fx4yhh4g60fjwwb82"
+   "commit": "e4d9eef631e8a386341ae8f94f7c2579586e65b5",
+   "sha256": "19xdag5qn3sgp30xdpannb9qa36jy6hl5n7pf866ir4l4lgpz6nx"
   },
   "stable": {
    "version": [
@@ -46811,16 +46909,16 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20210906,
-    651
+    20210922,
+    840
    ],
    "deps": [
     "async",
     "helm-core",
     "popup"
    ],
-   "commit": "3fe4076076eea8d244793b80a0274de0d685bd9d",
-   "sha256": "0kwa2aabbvkr5wyp339ajrkwn4rk6gwq52ly86fskyq0n7263n7b"
+   "commit": "06c60b663babdf64383e5dc28b99ac910e04e6c8",
+   "sha256": "0l6q6crc7x3729sp8mh6g3ampzrgcjg6kjwh7nkw994vd82vg4m2"
   },
   "stable": {
    "version": [
@@ -47113,8 +47211,8 @@
     "cl-lib",
     "helm"
    ],
-   "commit": "12079bb09f203dda5cc2dd003bd60a6ad490f762",
-   "sha256": "11y1yif6z26cc502s72p310z9m6130p5kyqb2py74r3x0k0nc61s"
+   "commit": "bb47f355b0da8518aa3fb516019120c14c8747c9",
+   "sha256": "10y6k1jch43jykd8g8xi10k8wq98x2w2xap64smrhxvgp53y2765"
   },
   "stable": {
    "version": [
@@ -47282,8 +47380,8 @@
     "bufler",
     "helm"
    ],
-   "commit": "b951e621bc4a4bb07babf8b32dc318d91ae261c9",
-   "sha256": "14d2mcx6ppjzkpv63m7iir0j2dn549gkxr30bxx8qvc1v7r7r6wn"
+   "commit": "a68e0eb2719c67ab8a3ad56c4036364061d06004",
+   "sha256": "155g4p2yw88cpc8ydfzybc4r6ab2qwcmzdwkrrhnra4psimahjq6"
   },
   "stable": {
    "version": [
@@ -47719,14 +47817,14 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20210906,
-    557
+    20210926,
+    757
    ],
    "deps": [
     "async"
    ],
-   "commit": "3fe4076076eea8d244793b80a0274de0d685bd9d",
-   "sha256": "0kwa2aabbvkr5wyp339ajrkwn4rk6gwq52ly86fskyq0n7263n7b"
+   "commit": "06c60b663babdf64383e5dc28b99ac910e04e6c8",
+   "sha256": "0l6q6crc7x3729sp8mh6g3ampzrgcjg6kjwh7nkw994vd82vg4m2"
   },
   "stable": {
    "version": [
@@ -48027,8 +48125,8 @@
     "dogears",
     "helm"
    ],
-   "commit": "00dd88cc53d3a7d6ddeb3c6eea2c2a37d9b610d6",
-   "sha256": "196gh32l18laawqypc9l08pmqrs48lj5g4wj2m1vl4c13mff5giz"
+   "commit": "c05b69e504a538c9e00fbb0ea86934fafe191d0c",
+   "sha256": "12qvzd8wvryr2hnlv7l683148vxd1sry7s8y12xnysc7yz4dhsgv"
   }
  },
  {
@@ -48283,8 +48381,8 @@
    "deps": [
     "helm"
    ],
-   "commit": "5d6366adc14c51570374320fa827b0772833a61e",
-   "sha256": "0nrkghnsn83ah0jqbv7fx2i90p1z37lfmh6kwgjkr2aq4ggrcklj"
+   "commit": "0828c3c8975b34394d6ac7b73940113020cd50ab",
+   "sha256": "0pmrypz9zbs3zc26brh3rl30jmzxxh1iyjdg2rvsx0630bdgkfw9"
   },
   "stable": {
    "version": [
@@ -48548,8 +48646,8 @@
     "flx",
     "helm"
    ],
-   "commit": "9d57e4802aacfc50efe4804e45ace16f6931635c",
-   "sha256": "1l2vjksmgp7djxfwp6lyg9vqbsx2snc8h3wnf9pf020p3h4ccy9v"
+   "commit": "8d44247fd3600fe3e5e7a64a1904ae6b11bcc9fe",
+   "sha256": "1k86gz89s16sxqyab3gc6lxafdxcddvwmmpgqbg9mn2c8imsl8hd"
   },
   "stable": {
    "version": [
@@ -49349,26 +49447,26 @@
   "repo": "emacs-helm/helm-ls-git",
   "unstable": {
    "version": [
-    20210906,
-    738
+    20210927,
+    710
    ],
    "deps": [
     "helm"
    ],
-   "commit": "178192296acd59c53d933dfa55e8a27b8ce802cb",
-   "sha256": "1wrnjzj53n78bll3jlqr7gwlx4x2awxh2zr34y9q02izlgvwwq4z"
+   "commit": "139f06f2cd03983da9ad509af5022b2fba0eff27",
+   "sha256": "0dc5kqza53i0gf2b78maflybczbmz5l34xnbxsy6z5h2a7l395fl"
   },
   "stable": {
    "version": [
     1,
     9,
-    1
+    2
    ],
    "deps": [
     "helm"
    ],
-   "commit": "7b7b6dc2554603ad98412927f84a803625069ab3",
-   "sha256": "1s748a5abj58hd7cwzfggfnnmyzhj04gpbqqwqmskn8xlsq5qcdi"
+   "commit": "563f664df4076ec214035c8c1f8cee47841565de",
+   "sha256": "07jgkc8csnc2hcg4csy07zy3wjbm4fbk4lqiy82rdlxp1vad25vi"
   }
  },
  {
@@ -49818,8 +49916,8 @@
   "repo": "alphapapa/org-ql",
   "unstable": {
    "version": [
-    20210608,
-    1556
+    20210922,
+    615
    ],
    "deps": [
     "dash",
@@ -49827,17 +49925,22 @@
     "org-ql",
     "s"
    ],
-   "commit": "94f9e6f3031b32cf5e2149beca7074807235dcb0",
-   "sha256": "022arhyyn8hbb1hzjkv4gl3dr8lz1gv0x4h70x0970bsbqlsa27w"
+   "commit": "31aeb0a2505acf8044c07824888ddec7f3e529c1",
+   "sha256": "1jfm4ahh58x3a3njigrbfzd86fnbyybbcgca2mgmxddcy6bszfp1"
   },
   "stable": {
    "version": [
     0,
-    5,
-    2
+    6
    ],
-   "commit": "d3b0ef2f5194452d88bf23ec31ebfef822c47c24",
-   "sha256": "0b3xxnbhnrz0263fnrrdbs3gif4pjkfws4mxkfqqpg0fc8azp2rx"
+   "deps": [
+    "dash",
+    "helm-org",
+    "org-ql",
+    "s"
+   ],
+   "commit": "31aeb0a2505acf8044c07824888ddec7f3e529c1",
+   "sha256": "1jfm4ahh58x3a3njigrbfzd86fnbyybbcgca2mgmxddcy6bszfp1"
   }
  },
  {
@@ -50580,8 +50683,8 @@
     "helm",
     "rtags"
    ],
-   "commit": "3a057f127b931c683288f8731f05ba5e2aab4133",
-   "sha256": "1brf05grh0xdcjllaiixpjxmcg2j130gcrxkqm5v4ryb1w9fki7g"
+   "commit": "cdff9b47fc17710aad7815652490c3c620b5e792",
+   "sha256": "0mrb2dayd8ls56cjlp63315ai0ds09d4qsajgv5kks2gqqxbkrjb"
   },
   "stable": {
    "version": [
@@ -50715,8 +50818,8 @@
     "s",
     "searcher"
    ],
-   "commit": "76a8de11e39da5c7a94066bcf3d515cdd23c6f63",
-   "sha256": "1698j6x0vbxfdpdknrzwihr4pwpl1914i3azarmngkh8wnhma26s"
+   "commit": "326b5777db284f1e24c4f94730834e4b1e2bb66c",
+   "sha256": "17dzzqgd3sn69g3idbrdbqw162rsa7s4fa15rh6jpyx42ylbgiba"
   },
   "stable": {
    "version": [
@@ -52467,11 +52570,11 @@
   "repo": "ideasman42/emacs-hl-block-mode",
   "unstable": {
    "version": [
-    20210617,
-    1324
+    20210926,
+    22
    ],
-   "commit": "0ea43d320219ba4e6b7b1be36a5c1533ac3edb42",
-   "sha256": "1hg18rm7lqs45gvv1rb5d3vqh6g9nmyf2wd2sichl06a2cn48n16"
+   "commit": "27e3ab4195c70cfb5983c8c56b369b887efd3144",
+   "sha256": "0g351ybkcr5xh9a6gl8i85j04yg6d06qm03nz00cp7h6h6aciqjp"
   }
  },
  {
@@ -52555,11 +52658,11 @@
   "repo": "tarsius/hl-todo",
   "unstable": {
    "version": [
-    20210828,
-    1225
+    20210909,
+    1114
    ],
-   "commit": "d13a0892645536b970ce130a01ebe5f62e04689f",
-   "sha256": "0fw0qwxrc05paq17vdhvvwlzwrl351js8wf4mc5crkhahry9608a"
+   "commit": "42f744ffb513cf2b95517144c64dbf3fc69f711a",
+   "sha256": "1f84d4wms8q2kcj5mb6ih6b5ni35fwqvckp2j3mcdznms759j7li"
   },
   "stable": {
    "version": [
@@ -52784,15 +52887,15 @@
   "repo": "dunn/homebrew-mode",
   "unstable": {
    "version": [
-    20210820,
-    1735
+    20210919,
+    331
    ],
    "deps": [
     "dash",
     "inf-ruby"
    ],
-   "commit": "78e20613674247a65483f89a7912111e3ce4b9b0",
-   "sha256": "0snclyby8y2k7ps1qrbb18sx3d8h3dkw0d81sg1kxhlwddpp6n8y"
+   "commit": "8c630c6f768b942a86a10750f720abc64a817cd0",
+   "sha256": "1n688qffn8nrr45hnq4mmxr8v1wccjim50206c1xw8mvd63hnzhc"
   },
   "stable": {
    "version": [
@@ -52896,11 +52999,11 @@
   "repo": "axelf4/hotfuzz",
   "unstable": {
    "version": [
-    20210731,
-    821
+    20210924,
+    936
    ],
-   "commit": "c09ee50c337a56114834b66ab3475985e3099d06",
-   "sha256": "1bl99zr75cbknvx1iilw7zjzzmpcv3h541jsz7cz8si1s4dcyhcq"
+   "commit": "e963cef1bf24b2da491c1aafd4260ee6ae3a766c",
+   "sha256": "1w51drd0zchgl5yxyg1a3rd0xkxf6cybfalzdz7cjprd8kmipmj5"
   }
  },
  {
@@ -52988,16 +53091,16 @@
   "repo": "thanhvg/emacs-howdoyou",
   "unstable": {
    "version": [
-    20210903,
-    201
+    20210909,
+    2000
    ],
    "deps": [
     "org",
     "promise",
     "request"
    ],
-   "commit": "61489045a1b1982d9bcd307fcc5bbd9195133c06",
-   "sha256": "0crzd0qyq751rlljs31vxblyvjcyjzfnj2x78rmqp7vj6hyr7xfg"
+   "commit": "a01971a7279c8a031de78513c004d7a09d293712",
+   "sha256": "05jmq05bjj0rfc6c69ykjrv6lavxpb21fnjny958if8hxzd7v1v8"
   }
  },
  {
@@ -53190,8 +53293,8 @@
     20200929,
     559
    ],
-   "commit": "97f885a550bed05f2fbdd933718313e6645a6ea1",
-   "sha256": "0b8wz43k64c2ca4kqjlp9zx97hafwmnjc38pa7lyip9yhhnhkkf5"
+   "commit": "ec85e68a4cba064d4caa593e1dec69b1b35b12dd",
+   "sha256": "143c4in1hykd3rnzrznri60aikmsm9fyhmmsx5gzapyr18lbw9wq"
   },
   "stable": {
    "version": [
@@ -54078,17 +54181,17 @@
  },
  {
   "ename": "idle-highlight-mode",
-  "commit": "cae2ac3513e371a256be0f1a7468e38e686c2487",
-  "sha256": "1i5ky61bq0dpk71yasfpjhsrv29mmp9nly9f5xxin7gz3x0f36fc",
-  "fetcher": "github",
-  "repo": "nonsequitur/idle-highlight-mode",
+  "commit": "43c7b0d74b482de5134de097e982934cd72c5f04",
+  "sha256": "1yrvvizw48lky06zjsx2n2w5cb2c5qz2kvcm9bpqyr5gp2w63pls",
+  "fetcher": "gitlab",
+  "repo": "ideasman42/emacs-idle-highlight-mode",
   "unstable": {
    "version": [
-    20120920,
-    1648
+    20210928,
+    2305
    ],
-   "commit": "c466f2a9e291f9da1167dc879577b2e1a7880482",
-   "sha256": "0x4w1ksrw7dicl84zpf4d4scg672dyan9g95jkn6zvri0lr8xciv"
+   "commit": "3d785f0f1d5a41ec70453c3000ba3a3e5f0f7dbb",
+   "sha256": "0nfn1k7d6czqp0gib2mf4x2lrsjvcw1n6d7d4si85f14f3jrphih"
   },
   "stable": {
    "version": [
@@ -54597,11 +54700,11 @@
   "repo": "jrosdahl/iflipb",
   "unstable": {
    "version": [
-    20210515,
-    829
+    20210907,
+    1717
    ],
-   "commit": "94f12bb6d2e03690562647b5fbb7b6672ac83e37",
-   "sha256": "1flpzvrnp3ilkal6xidmajipzhn9yzwkw8nwnl25bl9m4kjl129v"
+   "commit": "2854e73cebb463007b686a784b66242999c3366b",
+   "sha256": "0fyjdfv2pw7lkh3dgmp7cjlcpnsnn82ssfh19wngiskf3p405s1v"
   },
   "stable": {
    "version": [
@@ -54764,20 +54867,20 @@
   "repo": "tarsius/imake",
   "unstable": {
    "version": [
-    20210615,
-    1506
+    20210918,
+    2046
    ],
-   "commit": "b61b1582abe8f7a389883f48b7e5243abb010a69",
-   "sha256": "19nbas7kpbxksd0vqbvf8awzpnrmy97yxd616kcxcp86qk34mlwr"
+   "commit": "e69a09e7962afe81474aa6c88974a1e6add15624",
+   "sha256": "0953irnlzx0nl4iirpgf7llyld2n8yl1w9yjkh0lvlz1l9gcpvqy"
   },
   "stable": {
    "version": [
     1,
-    0,
-    3
+    1,
+    0
    ],
-   "commit": "100d62c7095743fadddfad5b9e0740ee386ba4cf",
-   "sha256": "0wpfl74v7xnvsk3ribxkfyy4p5p9j2wskrcf0naavqpgm6fc6jvr"
+   "commit": "e69a09e7962afe81474aa6c88974a1e6add15624",
+   "sha256": "0953irnlzx0nl4iirpgf7llyld2n8yl1w9yjkh0lvlz1l9gcpvqy"
   }
  },
  {
@@ -54954,20 +55057,20 @@
   "repo": "petergardfjall/emacs-immaterial-theme",
   "unstable": {
    "version": [
-    20210126,
-    1127
+    20210922,
+    1826
    ],
-   "commit": "c5684a17c78e6e05ea0bdb63e44373b064db935a",
-   "sha256": "09fw0bgqr7fhwhm7vgdd12iw9nbgn19qna7k6vv1ljsdfcmwg5s5"
+   "commit": "c3f35042264a734fb5cb105a81689c35e0622df0",
+   "sha256": "0r5q7i6rjxbi3vn2013261il1zk5si66b7x8npqmgrpd8bx8vvap"
   },
   "stable": {
    "version": [
     0,
     7,
-    0
+    1
    ],
-   "commit": "288b367ea0efccd5e98efbdf925591ffc989a654",
-   "sha256": "1y62yfg67lnbc89l6k4gw5fibahnlpn23g415a6zdk2vz89n6y0k"
+   "commit": "b2b625f690e207bab7b60a23585eba9c2831607a",
+   "sha256": "173mw87hbr1hk0k859liba7sybsxpmdv0d7d97iyy2khhmn7xkn6"
   }
  },
  {
@@ -55055,8 +55158,8 @@
    "deps": [
     "impatient-mode"
    ],
-   "commit": "bcb636dbef4630c5ae654642c6a637cceb588cac",
-   "sha256": "1nnmx7f256cll04wxwip3a1pll3rayiqx4ynirrm1ld97q8hdc3v"
+   "commit": "04ba1617d9f11105f7db01ce39b4c7746aa13974",
+   "sha256": "0pjr6bnd3vjqf3i64gyp9sqx81an9xc2sgawza33b8hmnwvgarmw"
   },
   "stable": {
    "version": [
@@ -55172,8 +55275,8 @@
     20210508,
     309
    ],
-   "commit": "bfacd60a4be68a89d150f0bf2a9fb8714591f6f5",
-   "sha256": "1dxdzvg6bpz0wgj2amqy7q9xl8xi7clsw10d9c86gbq87b9js681"
+   "commit": "ed99e867f81ef69854182b519db1b9141fcdb2a2",
+   "sha256": "04l6ws5fr19k7klpib5yz4zyqmf2aiywdm85kz5skhf196hm21g9"
   },
   "stable": {
    "version": [
@@ -55829,11 +55932,11 @@
   "repo": "ideasman42/emacs-inkpot-theme",
   "unstable": {
    "version": [
-    20210716,
-    58
+    20210916,
+    454
    ],
-   "commit": "c3683aa99c738eb46cf310ba23162dbb315a5ac5",
-   "sha256": "14k3n5kn9z2lqdhm00qy0hz8synnv28i17gn518ps4cyk298dmby"
+   "commit": "3c66d4a09a0dfa7275eae125dd00a5677f2fba5b",
+   "sha256": "0f9g9j3kbld208rvgby1636gmjy26hv5sd5nbnfd74hm56gfh2rv"
   }
  },
  {
@@ -56335,15 +56438,15 @@
   "repo": "Sarcasm/irony-mode",
   "unstable": {
    "version": [
-    20210321,
-    1750
+    20210605,
+    1018
    ],
    "deps": [
     "cl-lib",
     "json"
    ],
-   "commit": "ec6dce7ee16ffaa9a735204534aa4aa074d14487",
-   "sha256": "0pabzcr06jywa3n4bax8dxxkmb1ffq3cpw1jnxnqpx18h96pfar2"
+   "commit": "b9c64abf81e73860e39ecd82dfa00cca90b53d99",
+   "sha256": "1ilvfqn7hzrjjy2zrv08dbdnmgksdgsmrdcvx05s8704430ag0pb"
   },
   "stable": {
    "version": [
@@ -56425,8 +56528,8 @@
    "deps": [
     "f"
    ],
-   "commit": "796e4e9a2508120ae430f522115c7d174d912276",
-   "sha256": "0wlh2ph87qa3i3n7j2mvih428ih65gqj0bzqwqw123cfflcz6xy2"
+   "commit": "ac829919c144aef94232837a63ed19f029a90515",
+   "sha256": "0ykzjflb101jn7x6g902xn2bkpc6v3ymm79vwndkl01n172v23m3"
   },
   "stable": {
    "version": [
@@ -56658,11 +56761,11 @@
   "repo": "abo-abo/swiper",
   "unstable": {
    "version": [
-    20210903,
-    1814
+    20210928,
+    949
    ],
-   "commit": "6a8e5611f32cf7cc77c2c6974dc2d3a18f32d5a5",
-   "sha256": "0mwrvcnpl7cr8ynhx8ilmlbjqmggxccwa6w8k15j5i640chl19xh"
+   "commit": "5f49149073be755212b3e32853eeb3f4d0f972e6",
+   "sha256": "0255rzzmqg6cq7qcaiffzn52yqfkzg2ibr8z9kljzgfzbarn337h"
   },
   "stable": {
    "version": [
@@ -56689,8 +56792,8 @@
     "avy",
     "ivy"
    ],
-   "commit": "6a8e5611f32cf7cc77c2c6974dc2d3a18f32d5a5",
-   "sha256": "0mwrvcnpl7cr8ynhx8ilmlbjqmggxccwa6w8k15j5i640chl19xh"
+   "commit": "5f49149073be755212b3e32853eeb3f4d0f972e6",
+   "sha256": "0255rzzmqg6cq7qcaiffzn52yqfkzg2ibr8z9kljzgfzbarn337h"
   },
   "stable": {
    "version": [
@@ -56714,16 +56817,16 @@
   "repo": "tmalsburg/helm-bibtex",
   "unstable": {
    "version": [
-    20201014,
-    803
+    20210927,
+    1205
    ],
    "deps": [
     "bibtex-completion",
     "cl-lib",
-    "swiper"
+    "ivy"
    ],
-   "commit": "12079bb09f203dda5cc2dd003bd60a6ad490f762",
-   "sha256": "11y1yif6z26cc502s72p310z9m6130p5kyqb2py74r3x0k0nc61s"
+   "commit": "bb47f355b0da8518aa3fb516019120c14c8747c9",
+   "sha256": "10y6k1jch43jykd8g8xi10k8wq98x2w2xap64smrhxvgp53y2765"
   },
   "stable": {
    "version": [
@@ -56936,8 +57039,8 @@
     "ivy",
     "s"
    ],
-   "commit": "3ad203f6166f82c7a09ab4ad065fd40136915fb8",
-   "sha256": "07mdv0cnrjys0lcxamwpg5xl0g7wb0mgnzbkqyaik559avp5kq5a"
+   "commit": "368c0c2db6b2ff279a956b8075eaf9ba2c334234",
+   "sha256": "1q2k6118yip8vlpaf8jhygi23wvf7zy7s3bpv51jgfkw89a3vgxa"
   },
   "stable": {
    "version": [
@@ -57057,8 +57160,8 @@
     "hydra",
     "ivy"
    ],
-   "commit": "6a8e5611f32cf7cc77c2c6974dc2d3a18f32d5a5",
-   "sha256": "0mwrvcnpl7cr8ynhx8ilmlbjqmggxccwa6w8k15j5i640chl19xh"
+   "commit": "5f49149073be755212b3e32853eeb3f4d0f972e6",
+   "sha256": "0255rzzmqg6cq7qcaiffzn52yqfkzg2ibr8z9kljzgfzbarn337h"
   },
   "stable": {
    "version": [
@@ -57226,15 +57329,15 @@
   "repo": "tumashu/ivy-posframe",
   "unstable": {
    "version": [
-    20210609,
-    1053
+    20210922,
+    24
    ],
    "deps": [
     "ivy",
     "posframe"
    ],
-   "commit": "9c8382823392d5e64fb4879055e43ab4a029e62a",
-   "sha256": "1dqbgi12rd79jkrbyd59lrx9b5wi5a0k2xmf927c4mcqjfbvih2w"
+   "commit": "b4a522b7f81d49e7664f90a4f9ff1c2def08a3a9",
+   "sha256": "05rd1kylq0114mnw0rfj2k15pir9shgy19n1ih86i85h718z2z80"
   },
   "stable": {
    "version": [
@@ -57357,8 +57460,8 @@
     "ivy",
     "rtags"
    ],
-   "commit": "3a057f127b931c683288f8731f05ba5e2aab4133",
-   "sha256": "1brf05grh0xdcjllaiixpjxmcg2j130gcrxkqm5v4ryb1w9fki7g"
+   "commit": "cdff9b47fc17710aad7815652490c3c620b5e792",
+   "sha256": "0mrb2dayd8ls56cjlp63315ai0ds09d4qsajgv5kks2gqqxbkrjb"
   },
   "stable": {
    "version": [
@@ -57390,8 +57493,8 @@
     "s",
     "searcher"
    ],
-   "commit": "84faba3cd87374f54d5e27344d4812737375fbaa",
-   "sha256": "1lxiamv0960j1sfs9afqbdkp7mjkdbi1nw1nh5w8q3m9a44c1h89"
+   "commit": "0e8280ef40814eab1065d442146fe81ab1fc6149",
+   "sha256": "0cfhdmbrm41q3iwmrr0amhk3csrwxhqbisayjc5s01bf129rx7rf"
   },
   "stable": {
    "version": [
@@ -57670,11 +57773,11 @@
   "repo": "brianc/jade-mode",
   "unstable": {
    "version": [
-    20160525,
-    1441
+    20210908,
+    2121
    ],
-   "commit": "4dbde92542fc7ad61df38776980905a4721d642e",
-   "sha256": "0p6pfxbl98kkwa3lgx82h967w4p0wbd9s96gvs72d74ryan07ij1"
+   "commit": "111460b056838854e470a6383041a99f843b93ee",
+   "sha256": "1v6j0658dch5v0ddkkgw99194jlh28p5cjvkcp6cabwjb7s4pvim"
   },
   "stable": {
    "version": [
@@ -57718,11 +57821,11 @@
   "repo": "ALSchwalm/janet-mode",
   "unstable": {
    "version": [
-    20200509,
-    1651
+    20210924,
+    44
    ],
-   "commit": "2f5bcabcb6953e1ed1926ba6a2328c453e8b4ac7",
-   "sha256": "0qj0gpycv2f3z1dgz1a27bjn983hrr3ppvrp7csl34lagnmp89rz"
+   "commit": "9e3254a0249d720d5fa5603f1f8c3ed0612695af",
+   "sha256": "1c95znizd2xs84ggk70qy0lya8s6w83d0d2fl95iccj37r12m00y"
   }
  },
  {
@@ -58776,14 +58879,14 @@
   "repo": "mooz/js2-mode",
   "unstable": {
    "version": [
-    20210830,
-    12
+    20210906,
+    2337
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "b913961e410dbfdc52a80d62eb4cfe7a305b4e3e",
-   "sha256": "0xxb25a6vixzfxsndyy2mgwbpr4h5pm76fq9ibw7434yc8zjwmrj"
+   "commit": "e6a9059fc823a17496e1a5114652d92a9071a78f",
+   "sha256": "16i0i0dz6yk24ny66irlfh9xjllp7a78ccx95mrlpqcxsjkcqv62"
   },
   "stable": {
    "version": [
@@ -59249,14 +59352,14 @@
   "repo": "tpapp/julia-repl",
   "unstable": {
    "version": [
-    20210408,
-    639
+    20210913,
+    1256
    ],
    "deps": [
     "s"
    ],
-   "commit": "79e686e3ebf164bd39fc2ea5cf09d38d0e1d763a",
-   "sha256": "1dn1n726lp5m744s4qib6rgcp2an01qblj7ynams3drgca6j6076"
+   "commit": "3f888ecd30f613ed50f67c614be0b42b7546c693",
+   "sha256": "04baf40gqd1mzk7pvyq663ndg5byyq848r802j10zvggvacjwcbx"
   },
   "stable": {
    "version": [
@@ -59540,6 +59643,41 @@
    "sha256": "0i280w7nv6zdzpwsyc9njlz5n75awqgpmmh3wklzrfh7mh1vzp89"
   }
  },
+ {
+  "ename": "justl",
+  "commit": "5a74b3213ab362fd00a11409e046854ec832c827",
+  "sha256": "01s9szxr83mdjnzhjy0xr9fqk4vzv3spphq68jpzcj56njah6r9b",
+  "fetcher": "github",
+  "repo": "psibi/justl.el",
+  "unstable": {
+   "version": [
+    20210924,
+    1138
+   ],
+   "deps": [
+    "f",
+    "s",
+    "transient",
+    "xterm-color"
+   ],
+   "commit": "18604956b8f6ba58cba99470464c67f7b16ce329",
+   "sha256": "1d6y84gm5n9gkn7v9rhxhxsihabrdgx6mddam0pw75ka53q5s8wi"
+  },
+  "stable": {
+   "version": [
+    0,
+    3
+   ],
+   "deps": [
+    "f",
+    "s",
+    "transient",
+    "xterm-color"
+   ],
+   "commit": "db77f4ada0840dfb6080121f80249b11721ee779",
+   "sha256": "0250yayv136ypsy5gy814lv1schm1pza51lvsad7ayr3z1l812b3"
+  }
+ },
  {
   "ename": "jvm-mode",
   "commit": "7cdb7d7d7b955405eb6357277b5d049df8aa85ce",
@@ -59869,15 +60007,15 @@
   "repo": "ogdenwebb/emacs-kaolin-themes",
   "unstable": {
    "version": [
-    20210814,
-    1741
+    20210928,
+    958
    ],
    "deps": [
     "autothemer",
     "cl-lib"
    ],
-   "commit": "716aae7e64637e1a7fdeed8ef5b278512b8076f9",
-   "sha256": "0h7ipf2n9bbp6k1qda1g634gvjx2p3x2g4nkf8473iihk8960k1p"
+   "commit": "69b4695dd3bce88aa3352fc390ea6ef298b15f09",
+   "sha256": "0qiz078jf2p4j0arxvz0xlwaj9h9amvql06zfpfpsv6a3lkgh8gg"
   },
   "stable": {
    "version": [
@@ -60446,8 +60584,8 @@
     20210523,
     403
    ],
-   "commit": "075b05b6ed7fe1b9f4f22544bc26749243de6808",
-   "sha256": "01qwcr65qzz0ilzj9318hnz9hs3gdd722xpajmp8sa1520w9vhzm"
+   "commit": "c49bb51287f953ccc62e4f1afc12ca9bfeaa416c",
+   "sha256": "0xxgym0il50piqyyyywjma8ks328pzy0g743rnxkvsikinwzg6ly"
   },
   "stable": {
    "version": [
@@ -60492,6 +60630,30 @@
    "sha256": "0xq835xzywks4b4kaz5i0pp759i23kibs5gkvvxasw0dncqh7j5c"
   }
  },
+ {
+  "ename": "khalel",
+  "commit": "6860800b52e2c06ae339f5f65ace6a5e05ddcbbc",
+  "sha256": "1g5r1zz3x8w3azip72wrw0168n3fzkzgik3w094yapchrrv13cpq",
+  "fetcher": "gitlab",
+  "repo": "hperrey/khalel",
+  "unstable": {
+   "version": [
+    20210920,
+    1848
+   ],
+   "commit": "f51941f933bb3778cf2cea2f6736969d8de3ae06",
+   "sha256": "00bw21pjwfig7z91k57924dgh20aj6yhpfdhvk18pwx0yc34yw18"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    4
+   ],
+   "commit": "f51941f933bb3778cf2cea2f6736969d8de3ae06",
+   "sha256": "00bw21pjwfig7z91k57924dgh20aj6yhpfdhvk18pwx0yc34yw18"
+  }
+ },
  {
   "ename": "khardel",
   "commit": "d0dafe07d355f705b268b19460cf071ab878961f",
@@ -60678,8 +60840,8 @@
     20210318,
     2106
    ],
-   "commit": "92ff508dc17831a57a4bb900d7bc218b577e066e",
-   "sha256": "1gmkf00mka99griysazipph27xfx42s5jfrrcy3mxwmlzs6zgfd3"
+   "commit": "d526ade135ad19546c3870cae18873deb9be0039",
+   "sha256": "0jn793ngr998aaznws0axfkcraxbzqq55zxvqgycw9z5viacxf6k"
   },
   "stable": {
    "version": [
@@ -60699,14 +60861,14 @@
   "repo": "stardiviner/kiwix.el",
   "unstable": {
    "version": [
-    20210811,
-    31
+    20210909,
+    30
    ],
    "deps": [
     "request"
    ],
-   "commit": "7d6039fa5d5d7561f42c4c2a93c698468ed34e70",
-   "sha256": "0g99qkch22ws3d8qwp91v0mysjh295bag1ak3bdl8q7rl015p9ik"
+   "commit": "6191d43e184e29de868a82331495ced9c9cc9be0",
+   "sha256": "1a8rcrln36brdik5rki7dkrm1syl8my7sjsv960fw45pfr1pkb5s"
   },
   "stable": {
    "version": [
@@ -60865,11 +61027,11 @@
   "repo": "Emacs-Kotlin-Mode-Maintainers/kotlin-mode",
   "unstable": {
    "version": [
-    20210831,
-    1802
+    20210917,
+    1911
    ],
-   "commit": "876cc27dc105979a0b59782141785f8e172891e8",
-   "sha256": "1vyls3ilypxskhng96z1m8byripmbsghgfalsg4qnmn8lakaq68d"
+   "commit": "3e0c34087ba4965a8bf08d3f27325f0a1e631bfb",
+   "sha256": "15gxznanmcgjgcqlcazschxcwlsmd4rzivw0jb6pvz3m7zabd16r"
   }
  },
  {
@@ -60963,8 +61125,8 @@
   "repo": "abrochard/kubel",
   "unstable": {
    "version": [
-    20210623,
-    1316
+    20210927,
+    1601
    ],
    "deps": [
     "dash",
@@ -60972,8 +61134,8 @@
     "transient",
     "yaml-mode"
    ],
-   "commit": "801d4cc78cb59b3c39e9ea53d7f16ec3c9a6bb6b",
-   "sha256": "120pyq6njxvhjwjrsbrclxj9g4qsi9awm9pmvvy74z3qzxjkj7bl"
+   "commit": "e3fc9f2dd37f36433718f9ac8a835cb19c1d9afb",
+   "sha256": "1yjfm1aa9319bvl8rsaakknlfh7nhjrrizwhvhgvz6qnjfsr5ni9"
   },
   "stable": {
    "version": [
@@ -60998,15 +61160,15 @@
   "repo": "abrochard/kubel",
   "unstable": {
    "version": [
-    20201223,
-    1657
+    20210922,
+    2325
    ],
    "deps": [
     "evil",
     "kubel"
    ],
-   "commit": "801d4cc78cb59b3c39e9ea53d7f16ec3c9a6bb6b",
-   "sha256": "120pyq6njxvhjwjrsbrclxj9g4qsi9awm9pmvvy74z3qzxjkj7bl"
+   "commit": "e3fc9f2dd37f36433718f9ac8a835cb19c1d9afb",
+   "sha256": "1yjfm1aa9319bvl8rsaakknlfh7nhjrrizwhvhgvz6qnjfsr5ni9"
   },
   "stable": {
    "version": [
@@ -61029,8 +61191,8 @@
   "repo": "kubernetes-el/kubernetes-el",
   "unstable": {
    "version": [
-    20210830,
-    2219
+    20210914,
+    1158
    ],
    "deps": [
     "dash",
@@ -61039,8 +61201,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "6cd0e63d302197bed03f1ac74afcd92b6115c9f5",
-   "sha256": "02aqkfklm6zxclaw9gdip38qri10iwvnhy9xcby7f6x61m3x26j2"
+   "commit": "7a5ec79c51698123098af58dea2d10bf15c5a82f",
+   "sha256": "1imjar42hxyh6pl7dlszh7b6a6yfz3nrxb17l99ng8qw4db19i1d"
   },
   "stable": {
    "version": [
@@ -61074,8 +61236,8 @@
     "evil",
     "kubernetes"
    ],
-   "commit": "6cd0e63d302197bed03f1ac74afcd92b6115c9f5",
-   "sha256": "02aqkfklm6zxclaw9gdip38qri10iwvnhy9xcby7f6x61m3x26j2"
+   "commit": "7a5ec79c51698123098af58dea2d10bf15c5a82f",
+   "sha256": "1imjar42hxyh6pl7dlszh7b6a6yfz3nrxb17l99ng8qw4db19i1d"
   },
   "stable": {
    "version": [
@@ -61289,6 +61451,29 @@
    "sha256": "1r221fwfigr6fk4p3xh00wgw9wxm2gpzvj17jf5pgd7cvyspchsy"
   }
  },
+ {
+  "ename": "lacquer",
+  "commit": "c06360c9aeee408d144f756943a65cf465e41139",
+  "sha256": "1bi59x2l6xxayr4dqy2bpkfx4gd5sc9ban9dc2hykphvz560qmqn",
+  "fetcher": "github",
+  "repo": "dingansichKum0/lacquer",
+  "unstable": {
+   "version": [
+    20210928,
+    1043
+   ],
+   "commit": "53f78259023d7aa58045d63e74bab0279f2678fc",
+   "sha256": "0ds3lz9by4q8p06zpaad6qw7hr48la6vi3mk97sb66jvd06g18x4"
+  },
+  "stable": {
+   "version": [
+    1,
+    1
+   ],
+   "commit": "53f78259023d7aa58045d63e74bab0279f2678fc",
+   "sha256": "0ds3lz9by4q8p06zpaad6qw7hr48la6vi3mk97sb66jvd06g18x4"
+  }
+ },
  {
   "ename": "laguna-theme",
   "commit": "58566386032a017c26ab07c551e72fbe1c20117d",
@@ -61335,8 +61520,8 @@
     "highlight",
     "math-symbol-lists"
    ],
-   "commit": "4cf69db45aeeb01feb6b38c88b6aa2d01ae4da13",
-   "sha256": "1ihs24dqnbzj37y9zrwdwzwnr1xrxcs4qxm0z3d1bjalffai2x13"
+   "commit": "f7edfe41b3e71c1d3aaec8ec66f29e4ab9997ca1",
+   "sha256": "04c2hmik964lqfz7liinhx7i7gq76cfayyjy3hkqa7lgzkd9zdd5"
   }
  },
  {
@@ -61461,25 +61646,26 @@
   "repo": "lassik/emacs-language-id",
   "unstable": {
    "version": [
-    20210822,
-    412
+    20210916,
+    831
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "9efcd0f699bd7f1a55db7a62c8f1b547c6aeddb6",
-   "sha256": "1r2krv7a0gz5xpss17a15cdj004s0g4qrlqm4qascc1f5p9fgd9x"
+   "commit": "906fac7d91994d02120cfb5f547c1d06cea1ad69",
+   "sha256": "1rgf90z6rl5g348s49w39ng7avq2s9qwi7mmpfxi3hjaslazn1jl"
   },
   "stable": {
    "version": [
     0,
-    16
+    16,
+    1
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "9efcd0f699bd7f1a55db7a62c8f1b547c6aeddb6",
-   "sha256": "1r2krv7a0gz5xpss17a15cdj004s0g4qrlqm4qascc1f5p9fgd9x"
+   "commit": "906fac7d91994d02120cfb5f547c1d06cea1ad69",
+   "sha256": "1rgf90z6rl5g348s49w39ng7avq2s9qwi7mmpfxi3hjaslazn1jl"
   }
  },
  {
@@ -61845,8 +62031,8 @@
     20210611,
     1550
    ],
-   "commit": "a4fd520f5c31f54e0797155866e0b35df277664e",
-   "sha256": "0xy1zjr32xpj4kkl3rxshcz5x2qvkn1ciq4v61p6a7vfr3qmkiz2"
+   "commit": "0ccc52bb85592d09499a09768a61ecfeccbfdf1e",
+   "sha256": "0nwma6cvvlfyjxkrzi724brkx5s6k64n994nbwp7zaz6rqs1xmfd"
   },
   "stable": {
    "version": [
@@ -62057,11 +62243,11 @@
   "repo": "pfitaxel/learn-ocaml.el",
   "unstable": {
    "version": [
-    20210831,
-    1906
+    20210918,
+    1346
    ],
-   "commit": "db13769ffc821dbcf6daa37f9add46de21ed1a3f",
-   "sha256": "1xxhbgyki8nkkjnfzqxllrcfmqlj6sqgvwxvqz7v4j6m40c745m6"
+   "commit": "c368480d6b5d5b80d204e160cd1a5f0a98b3404f",
+   "sha256": "0ypazrmj7wq32ijm512q1k73ibi4avpyckab5s3ddh1zfa0yf2f0"
   }
  },
  {
@@ -62263,11 +62449,11 @@
   "repo": "mtenders/emacs-leo",
   "unstable": {
    "version": [
-    20201122,
-    2210
+    20210922,
+    1138
    ],
-   "commit": "b9d8f6705dcec4fcefd4209c18a043c355988c3a",
-   "sha256": "053w15s7lr5y4vay6057by15lymk4n18a8a6hac3a4jrjkzj2f8j"
+   "commit": "2ab30fe567412b4f4e69bc8014b8886d19b30f30",
+   "sha256": "1sjgp0yfa3ynrksrf33gc4qrhj7819lih2ax0sq83vd4gn2m6lcn"
   }
  },
  {
@@ -62654,8 +62840,8 @@
    "deps": [
     "request"
    ],
-   "commit": "bfd5ef11f26ba46c8e0894ea08ffec74cca72288",
-   "sha256": "1x02lwplyd41qaxy27np2fza818p0h62np6kd9sqqxkng4ahy97z"
+   "commit": "9d945eecb31c6be02bf0388c5c6883dfd1782bb9",
+   "sha256": "1f1ykbjrvz11i4sj1ff9hyl3kl65ll1c88gxgb66gmbxggqy5mja"
   },
   "stable": {
    "version": [
@@ -62696,17 +62882,17 @@
     20210303,
     1751
    ],
-   "commit": "edd5c702a7b94440bd76f7ef16ca58f028d06ef6",
-   "sha256": "1ahmrhm2ym4qv26cf6gvfnnkx3h311v4lwdna3bzv2mw3rzfrlq6"
+   "commit": "04fc9f1b106ab34e1a7cd7aa618682d09ecbe83e",
+   "sha256": "1lhxzhh72wysmnm3qigr7bfxa7bak074i4bdl49w7n229g90whkj"
   },
   "stable": {
    "version": [
     0,
-    24,
+    25,
     0
    ],
-   "commit": "c351737acfdd778b81a64065d8d20ebb10a006f0",
-   "sha256": "1ahmrhm2ym4qv26cf6gvfnnkx3h311v4lwdna3bzv2mw3rzfrlq6"
+   "commit": "5f32e8ef0fbebcb413fa1e8a3c5c15985b51cc42",
+   "sha256": "1lhxzhh72wysmnm3qigr7bfxa7bak074i4bdl49w7n229g90whkj"
   }
  },
  {
@@ -62724,8 +62910,8 @@
     "fringe-helper",
     "indicators"
    ],
-   "commit": "38ca45f01b31d5de07a4a5e43ec54c4644718dcf",
-   "sha256": "12qcrsjb9j9w7nqr28ff1gnk4icl134pgjvm9ph5psf6a6qd9d78"
+   "commit": "97494f705c0208ccc8dd51d8c0366cb2bd5f228e",
+   "sha256": "023kx8v7phaw3why3zkh1q7n6igqb0zgf37zkli6gi8y4spzlbns"
   },
   "stable": {
    "version": [
@@ -62857,14 +63043,14 @@
   "repo": "noctuid/link-hint.el",
   "unstable": {
    "version": [
-    20210727,
-    1302
+    20210926,
+    1333
    ],
    "deps": [
     "avy"
    ],
-   "commit": "d3c5bacc9c697c4cf8b14616c4199210f9267068",
-   "sha256": "1d25lf556c9idr0slzakcks93rcw032bp1hbbcqffrljqzapxz4x"
+   "commit": "4326da5617e5d04715538536b93c44a085f5dad1",
+   "sha256": "024cyywz38bpb9szqjnnc0pjrl7cxi7k59bbgpa740r7713qybs4"
   }
  },
  {
@@ -63061,8 +63247,8 @@
   "repo": "abo-abo/lispy",
   "unstable": {
    "version": [
-    20210906,
-    1503
+    20210914,
+    1209
    ],
    "deps": [
     "ace-window",
@@ -63071,8 +63257,8 @@
     "iedit",
     "zoutline"
    ],
-   "commit": "e5d0f949f76df23245e3904463c433d0908e9b7f",
-   "sha256": "05qagghksg1m7dd0dijw0xjzn1yqpfb6n7vr759injpa39lswcrh"
+   "commit": "9568ee1aa5ac12e0ed03b9904b77c7a5bc4bb2e2",
+   "sha256": "1ysprqpha2nxf3zak0lssls66asfl95qn58q90k57p1hpf0qbs06"
   },
   "stable": {
    "version": [
@@ -63218,22 +63404,20 @@
   "repo": "publicimageltd/lister",
   "unstable": {
    "version": [
-    20210812,
-    1729
+    20210927,
+    1452
    ],
-   "commit": "a8cc3c5d1f0f4b710e15e76477eae40a99a79ad7",
-   "sha256": "0n6xiyx9syxxq7867ir1nrm5bzjilrp7vcjch279754v238lgcpf"
+   "commit": "644536a48ea9dcca12a971184e02eeb6352305f2",
+   "sha256": "040jq7vjzmirf1dblvx1kaccbcm8883ihc46y0cdq951n5h7p0r5"
   },
   "stable": {
    "version": [
     0,
-    7
-   ],
-   "deps": [
-    "seq"
+    9,
+    1
    ],
-   "commit": "06eac24b6d229eb559eb7f8e6097614e647b4dab",
-   "sha256": "1mdmpm9iv0zfv64sjnfvx8pqm7vi8v053f2rpj7glkgm8nmms5lb"
+   "commit": "4c442c18ed5e4865393e72ffff16de9919b54456",
+   "sha256": "07h55vsfmpf4r1dggjn4a0xxpxahbj1amyfywbf21wx59p17aja8"
   }
  },
  {
@@ -63511,8 +63695,8 @@
     20210701,
     1955
    ],
-   "commit": "21fcb1a86167e93bf847d60f4f1b4e99eb2f1641",
-   "sha256": "0rl1cmlx1g07ncyksj1ydi5mvy58ax67jnzdfq6c3s5jlc93kxwd"
+   "commit": "f23aae022ecd85eb7a88f390dc37d34ec2ce7ceb",
+   "sha256": "0y5nl75y06m4jn63lwx7j2qjh012ix75hfmbvnpzscgqm54mm8c7"
   },
   "stable": {
    "version": [
@@ -63907,8 +64091,8 @@
     "ht",
     "s"
    ],
-   "commit": "497eb1fa71340a8d7758dd7c8115de05ab452129",
-   "sha256": "1c5psadb590wbcqab0bjdfdsfd3rninbahr42pbi8gvdg0ay9qws"
+   "commit": "904d90665fc67b5baba0357bf1ef2ac87e8cd43b",
+   "sha256": "1adqlm92skfndv4f6qpy3kas6mk23dy3b54f9i6b8pbw8g7p13rs"
   },
   "stable": {
    "version": [
@@ -64142,15 +64326,15 @@
   "repo": "okamsn/loopy",
   "unstable": {
    "version": [
-    20210906,
-    1614
+    20210923,
+    2332
    ],
    "deps": [
     "map",
     "seq"
    ],
-   "commit": "74840299407b23a75bd415903a2157e71e68bd7f",
-   "sha256": "0fl8wxv84h9y7vp4rgfa9qarsdhh42qmx7d8mpk3fqmgz8a6fm7m"
+   "commit": "57542718c108e959c1577a0ea6531badc8221d01",
+   "sha256": "1z68kjhbsm97w2alr5rkks9qx1yfka5igg57p1rmm1mncnkmv3k9"
   },
   "stable": {
    "version": [
@@ -64181,8 +64365,8 @@
     "dash",
     "loopy"
    ],
-   "commit": "74840299407b23a75bd415903a2157e71e68bd7f",
-   "sha256": "0fl8wxv84h9y7vp4rgfa9qarsdhh42qmx7d8mpk3fqmgz8a6fm7m"
+   "commit": "57542718c108e959c1577a0ea6531badc8221d01",
+   "sha256": "1z68kjhbsm97w2alr5rkks9qx1yfka5igg57p1rmm1mncnkmv3k9"
   },
   "stable": {
    "version": [
@@ -64363,8 +64547,8 @@
     "request",
     "s"
    ],
-   "commit": "bb7fe5d70a3d21813858d93f70fe807beba99688",
-   "sha256": "143afkkfm7dvhlpl77j98hbm5fk2jsrrkxkx1dpn17mj74ijq0ix"
+   "commit": "0a8d9468aeb414bc698566534389031837ba354d",
+   "sha256": "17vgbqyij0q0yms5sxk9f66cxzczfpxf8wykmsgpc7xac1igf7pm"
   },
   "stable": {
    "version": [
@@ -64461,8 +64645,8 @@
   "repo": "emacs-lsp/lsp-java",
   "unstable": {
    "version": [
-    20210806,
-    1842
+    20210928,
+    1353
    ],
    "deps": [
     "dap-mode",
@@ -64474,8 +64658,8 @@
     "request",
     "treemacs"
    ],
-   "commit": "2a7d27e899edf7ad221a546ed67711ef5487f3ec",
-   "sha256": "0w5rq9g3gr5miqkhbj400r7gazsxs4lf9906y7a3p2avr400h930"
+   "commit": "b3f2081158284c77665a0dd5e9f815535ff080b3",
+   "sha256": "0p3sydid77zbrqmkm1l9igbhbzyp9q4229dqgly8dbsgkmyfrl3h"
   },
   "stable": {
    "version": [
@@ -64616,30 +64800,30 @@
   "repo": "emacs-languagetool/lsp-ltex",
   "unstable": {
    "version": [
-    20210826,
-    1034
+    20210924,
+    1003
    ],
    "deps": [
     "f",
     "lsp-mode",
     "s"
    ],
-   "commit": "59ecc6db3bcf80568241be2d99bb7ef60c58e502",
-   "sha256": "0avl1ifkc106gaznpwli0gqwfbfsxj8zij3sc4vy2d00ppr4173r"
+   "commit": "16ba29ed600314e28b18eb1b3dd47d84035d5403",
+   "sha256": "132bnkgwayx91v33ic7rw9j59l24i6ndg6s65f2fvhy27vm6qcmj"
   },
   "stable": {
    "version": [
     0,
     2,
-    0
+    1
    ],
    "deps": [
     "f",
     "lsp-mode",
     "s"
    ],
-   "commit": "5d25bfdc80da46b4839289164d1c4c3699c8908f",
-   "sha256": "1xf1pxbgjql9badcb1wayzv7j117syh488y82m5q061nnpq4lz06"
+   "commit": "7ff60400f23efe4916778e7b21a238114e5cdba7",
+   "sha256": "0s7xi41di8gszn0fz04lpnv610xgydfr5hylp3z1dshba2kpkk1f"
   }
  },
  {
@@ -64650,8 +64834,8 @@
   "repo": "emacs-lsp/lsp-metals",
   "unstable": {
    "version": [
-    20210815,
-    929
+    20210914,
+    1821
    ],
    "deps": [
     "dap-mode",
@@ -64663,8 +64847,8 @@
     "scala-mode",
     "treemacs"
    ],
-   "commit": "ca927e5a837c4e613727c804a14d9c8d36ecfcdc",
-   "sha256": "0yz4z53iwrz7kz45fqsy3921badcszn6c8zwxsnzgw2qd191hwy1"
+   "commit": "695291761b2a3db734c3f53bb7fc4acfe0a5eb94",
+   "sha256": "0kg51yjrjrmsz78aj3ahbk2knrn8ccz4ccs894p8li6vz3gxm2fh"
   },
   "stable": {
    "version": [
@@ -64694,8 +64878,8 @@
   "repo": "emacs-lsp/lsp-mode",
   "unstable": {
    "version": [
-    20210905,
-    1124
+    20210927,
+    714
    ],
    "deps": [
     "dash",
@@ -64705,8 +64889,8 @@
     "markdown-mode",
     "spinner"
    ],
-   "commit": "d9c8ed3a932b568614d9bbf682271cf43bb8ec73",
-   "sha256": "0bj87sfadry03lsnlmy4d75za5a2q5p8i981pnz8gvhi154fhz93"
+   "commit": "1f1a97331da472627dd08bfe3e463cfbc5fa0f0a",
+   "sha256": "1m54fbx2adhav9hbip9jxpiq7bv56cqi1wbzf0720rv5bi1cnc04"
   },
   "stable": {
    "version": [
@@ -64974,14 +65158,14 @@
   "repo": "merrickluo/lsp-tailwindcss",
   "unstable": {
    "version": [
-    20210826,
-    1046
+    20210914,
+    605
    ],
    "deps": [
     "lsp-mode"
    ],
-   "commit": "5250c4305f2334796d65779c7b61442e17d7c69b",
-   "sha256": "10xlb3gqlsx9k716mmrvpwlsdn086vr0jiqakcj2f5vixpxj1sxy"
+   "commit": "bfcae3f53a500b712f503f5a16d25502a480a892",
+   "sha256": "1x7winhg20qz95ca4vxaaxqrxgjqg86wslkrl3p7yindw03xywih"
   },
   "stable": {
    "version": [
@@ -65003,8 +65187,8 @@
   "repo": "emacs-lsp/lsp-treemacs",
   "unstable": {
    "version": [
-    20210904,
-    2039
+    20210923,
+    2112
    ],
    "deps": [
     "dash",
@@ -65013,8 +65197,8 @@
     "lsp-mode",
     "treemacs"
    ],
-   "commit": "d82df44d632f331a46eaf1f7a37eb6b1ada0c69b",
-   "sha256": "05ivqa5900139jzjhwc3nggwznhm8564dz4ydcxym2ddd63571k0"
+   "commit": "7bf3d52bccb4a5fdce4fdde9ff61bc75161b97af",
+   "sha256": "0vbwam492y858cq1mrka9bn2i695c6rxvap8z92diklmaawdkg4p"
   },
   "stable": {
    "version": [
@@ -65281,8 +65465,8 @@
     "f",
     "request"
    ],
-   "commit": "4545f5c5609166198b5f6f2e12de7309d294b629",
-   "sha256": "135qiprw4r03s1cjkq2hr8i4a6p2aapiz07cw697mhkr3rvvvbam"
+   "commit": "f0212bea838f0c284ea97e051c9c6c63f1b527ff",
+   "sha256": "03mnj12b7y597p77066c979d0pbyz4a092vgjyb830dhihms2x5y"
   },
   "stable": {
    "version": [
@@ -65536,11 +65720,11 @@
   "repo": "roadrunner1776/magik",
   "unstable": {
    "version": [
-    20210903,
-    1345
+    20210907,
+    804
    ],
-   "commit": "d5da43b6a49b7b6a0b6b9ed19c13ac5a076b79b2",
-   "sha256": "15d4vzr4cww25ic6im9372nl43pdsn8bm9hnpyqjfg3c3axnfp4l"
+   "commit": "6fe271f371ccb06b599a782839030bb8dee8535f",
+   "sha256": "178whq47zs055srly8wzdai5p0d0s1n3p349kb5wx2d9c2lg0pnm"
   },
   "stable": {
    "version": [
@@ -65560,8 +65744,8 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20210906,
-    1023
+    20210928,
+    1325
    ],
    "deps": [
     "dash",
@@ -65570,8 +65754,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "d173de73e96e207d4ba3821e1d720c8d81f6bafb",
-   "sha256": "1yq077j2fvmgpji6arlliq00bcs08bhl877fsklhq6j0yif1vz9s"
+   "commit": "f53148a569191bdbfb78d76f28481b91c60cb846",
+   "sha256": "0nlw3p77d625dw7maaihs65x5dz0i7alnzyinjiw42kd1cvyxrgh"
   },
   "stable": {
    "version": [
@@ -65849,14 +66033,14 @@
   "repo": "magit/magit-imerge",
   "unstable": {
    "version": [
-    20210525,
-    2326
+    20210921,
+    257
    ],
    "deps": [
     "magit"
    ],
-   "commit": "cf3b4646aa0205e8d7f47e45165fe6403d6440f5",
-   "sha256": "1j96vg9kc03vxxq4r5a7v4di88pvbb5i01n8js06lgs9qzl097k7"
+   "commit": "bd548da8b0c982c346c5c3d11641b9602415ab74",
+   "sha256": "0i9mgnssa3982k0hin9kil6kj1xvjbwyhkm76pynlws0bxx786ih"
   },
   "stable": {
    "version": [
@@ -65879,28 +66063,28 @@
   "repo": "Ailrun/magit-lfs",
   "unstable": {
    "version": [
-    20190831,
-    118
+    20210918,
+    2000
    ],
    "deps": [
     "dash",
     "magit"
    ],
-   "commit": "75bf6d3310eae24889589a09e96a4a855e1a11c4",
-   "sha256": "0dy2p6wyp5xqx4jnh1sf3v47dv09k7vv3c9mhjapcr1jpbpqj87w"
+   "commit": "ee005580c1441cce4251734dd239c84d9e88639e",
+   "sha256": "1mv5rw65gn2rsk654q1ccp7hdg6jfap123b652cf9chwxy6c6nrk"
   },
   "stable": {
    "version": [
     0,
     4,
-    0
+    1
    ],
    "deps": [
     "dash",
     "magit"
    ],
-   "commit": "75bf6d3310eae24889589a09e96a4a855e1a11c4",
-   "sha256": "0dy2p6wyp5xqx4jnh1sf3v47dv09k7vv3c9mhjapcr1jpbpqj87w"
+   "commit": "ee005580c1441cce4251734dd239c84d9e88639e",
+   "sha256": "1mv5rw65gn2rsk654q1ccp7hdg6jfap123b652cf9chwxy6c6nrk"
   }
  },
  {
@@ -65918,8 +66102,8 @@
     "libgit",
     "magit"
    ],
-   "commit": "d173de73e96e207d4ba3821e1d720c8d81f6bafb",
-   "sha256": "1yq077j2fvmgpji6arlliq00bcs08bhl877fsklhq6j0yif1vz9s"
+   "commit": "f53148a569191bdbfb78d76f28481b91c60cb846",
+   "sha256": "0nlw3p77d625dw7maaihs65x5dz0i7alnzyinjiw42kd1cvyxrgh"
   },
   "stable": {
    "version": [
@@ -65994,14 +66178,14 @@
   "repo": "dickmao/magit-patch-changelog",
   "unstable": {
    "version": [
-    20210616,
-    1302
+    20210910,
+    1333
    ],
    "deps": [
     "magit"
    ],
-   "commit": "623d1a6a3bfa0f01bcaaffa13ad5ce5ae29cdb0a",
-   "sha256": "1dds83a6fcpakmhny5n3s4ibcvjba4p07pg8bpy37k32c704lw27"
+   "commit": "875f8ace4c38d1f6f2126ab0f038687c42f1ab2b",
+   "sha256": "1mbh5qshaiv5x6rlklzx9l3icccb9kn3rvbdaq1xbqbgfdpfhfwd"
   }
  },
  {
@@ -66086,8 +66270,8 @@
    "deps": [
     "dash"
    ],
-   "commit": "d173de73e96e207d4ba3821e1d720c8d81f6bafb",
-   "sha256": "1yq077j2fvmgpji6arlliq00bcs08bhl877fsklhq6j0yif1vz9s"
+   "commit": "f53148a569191bdbfb78d76f28481b91c60cb846",
+   "sha256": "0nlw3p77d625dw7maaihs65x5dz0i7alnzyinjiw42kd1cvyxrgh"
   },
   "stable": {
    "version": [
@@ -66705,8 +66889,8 @@
    "deps": [
     "manage-minor-mode"
    ],
-   "commit": "ae46a80e27dc42913620ad78d7a84ece12643bd7",
-   "sha256": "16ygsxk5raa6p767jp6g5hmgsghq0dpk102g526d770iim5s8nlb"
+   "commit": "22a00d919d56ae7b3c3bf3090cafacffaeb50d7e",
+   "sha256": "1pidsjdx1wdd02vmcl74ps622n9fyydbn8jpbrlbm6y6ffhy6rrz"
   },
   "stable": {
    "version": [
@@ -67005,8 +67189,8 @@
     20210904,
     733
    ],
-   "commit": "4810cac10355310ec76cd0946d0af92d595b3b81",
-   "sha256": "0yl98mk1qbgwk3qhnkq73njfkrb7hxydk66lax9r2900dnrifhlg"
+   "commit": "862ae8addd29bf6affca1a35fd0176cb0c1392da",
+   "sha256": "0dd0p04ip5wac7vcimlsm33l5nwswyf6riq2wzp3j5ppkr57x1s4"
   },
   "stable": {
    "version": [
@@ -67217,8 +67401,8 @@
     20200720,
     1034
    ],
-   "commit": "67d19ed3d74c335a6a0e4798c98841c940ec911f",
-   "sha256": "04dyb3nn5rdgic1m74sv9wzxkfxvszk3sj2fnixp41dj3pvwwdwb"
+   "commit": "5a63cff899eeb58abc3d0cdc6a0e5a6bbf13eaf6",
+   "sha256": "0g47ch2wnd25vc2g0mypkxdgjjkqznknk14qxxmmyf5ygp5f4ysg"
   },
   "stable": {
    "version": [
@@ -67345,15 +67529,15 @@
   "repo": "matsievskiysv/math-preview",
   "unstable": {
    "version": [
-    20210729,
-    1842
+    20210909,
+    1220
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "b6f54d7a53d2ed5c71fc9ab6d65da63103c799bc",
-   "sha256": "0hzchn5m5r0iv0im43paxbpd00fyv4m1rv53asp1fg2h27zg7xfz"
+   "commit": "90821e2993c8976e6a06f3bc2bf39aae6fbad016",
+   "sha256": "04hb48ncxvh3ia416iyy0x0wpvkhmpqg369565zgmhg9mvl3njmz"
   }
  },
  {
@@ -67517,26 +67701,20 @@
   "repo": "dochang/mb-url",
   "unstable": {
    "version": [
-    20191006,
-    1930
-   ],
-   "deps": [
-    "cl-lib"
+    20210917,
+    1715
    ],
-   "commit": "7230902e1f844e0a1388f741e9ae6260cda3de69",
-   "sha256": "09qsc4dl9ngl11i92bfslpl1b1i5ksnpkvfp2hhxn3hwfpgfh64s"
+   "commit": "ac82a66826a4b03533e7e995d83ed4f019b8968a",
+   "sha256": "1w6yc8k047ixrplm9n4cyq4h3ghafbsq7zzy3b2zlmdgkhjwh2wp"
   },
   "stable": {
    "version": [
     0,
-    5,
+    6,
     1
    ],
-   "deps": [
-    "cl-lib"
-   ],
-   "commit": "7230902e1f844e0a1388f741e9ae6260cda3de69",
-   "sha256": "09qsc4dl9ngl11i92bfslpl1b1i5ksnpkvfp2hhxn3hwfpgfh64s"
+   "commit": "ac82a66826a4b03533e7e995d83ed4f019b8968a",
+   "sha256": "1w6yc8k047ixrplm9n4cyq4h3ghafbsq7zzy3b2zlmdgkhjwh2wp"
   }
  },
  {
@@ -67923,16 +68101,16 @@
   "repo": "DogLooksGood/meow",
   "unstable": {
    "version": [
-    20210825,
-    1800
+    20210908,
+    1532
    ],
    "deps": [
     "cl-lib",
     "dash",
     "s"
    ],
-   "commit": "56f0365dca1dbb3e97a32cf3da65f817598731b2",
-   "sha256": "10qp7s84p0j9byrwsfwbr1vyvad8v5y28v8dv7x7mm05pkcr9vv1"
+   "commit": "3e58697695327d1ecf2a210af645e8f2db845c32",
+   "sha256": "0fl9fc7sibivna92ddnh6vv271qykkn9bw97nak1cnn9isi5hvn6"
   }
  },
  {
@@ -68162,8 +68340,8 @@
    "deps": [
     "magit"
    ],
-   "commit": "50dd3d92a1794f24b7e375b74e5199c63b54a2d8",
-   "sha256": "0l2wpapm0gng4jwicwi6w2sz71v4f2j99faakyh07acyvry1wdbi"
+   "commit": "40bc2e554fc1d0b6f0c403192c0a3ceaa019a78d",
+   "sha256": "0cmkiggrl42sjx31dwnzac32bs3q2ksmamkq1pjjl8fwshp4g8sv"
   }
  },
  {
@@ -68305,8 +68483,8 @@
     20210422,
     326
    ],
-   "commit": "543813e0acceb55653d876302a5d5741879fb717",
-   "sha256": "1w0pfz5dbhqglb5w3c2g4ww2c32nbsir8gqnsh69pa43h9q1msz1"
+   "commit": "68695ed0e012379556d57f9564ac5ad8cd68fbb8",
+   "sha256": "1qk9kshi4hyy0fni3gb383m0yvj4fmgidiab6vhnms5zgghj4kl7"
   },
   "stable": {
    "version": [
@@ -68397,8 +68575,8 @@
   "repo": "danielsz/meyvn-el",
   "unstable": {
    "version": [
-    20210606,
-    1501
+    20210927,
+    2356
    ],
    "deps": [
     "cider",
@@ -68408,8 +68586,8 @@
     "projectile",
     "s"
    ],
-   "commit": "ddba1d60d6729bbeeefd0f76dac4e6c20e848f67",
-   "sha256": "1c454baagnvbg79yia5vwk51n0fp031rz0xhgawk70lrfjbc8256"
+   "commit": "8573bd3d2a755cf1ac055036ecf5553f9bdb7444",
+   "sha256": "19bi5fplp8vg6c81dk2fhw345qh4ydw8gjjqcbhli18a29q2yrbm"
   },
   "stable": {
    "version": [
@@ -68428,11 +68606,11 @@
   "repo": "purpleidea/mgmt",
   "unstable": {
    "version": [
-    20190324,
-    1908
+    20210131,
+    2152
    ],
-   "commit": "6a7d904fae5014aabae8c91add220485108d485b",
-   "sha256": "0r0msrnbz9177cv1mlacsyd35k945nk2qaqm1f8ymgxa99zy124i"
+   "commit": "b9741e87bd2b343e7f26197f59fe58f20659f7ec",
+   "sha256": "14fsj44alspmqaga89fakdfwwp69qqj754iy5his7qfgx40gl1ir"
   },
   "stable": {
    "version": [
@@ -69035,8 +69213,8 @@
     20210601,
     2158
    ],
-   "commit": "cc19df172e2e20a76861ac75ead3616f2f7eb870",
-   "sha256": "10ca4q7j83kvk2rv5dghqs56lilkdxsq0zfz0ycvdk41r26cr10z"
+   "commit": "a9f2abd32f2517392a396d61e558bea3c887b5b6",
+   "sha256": "0affcw4vnk2jk7pn56alg4i1vmhf3db9dz0x06k4wl2jcm5cslzd"
   },
   "stable": {
    "version": [
@@ -69440,15 +69618,15 @@
   "repo": "damon-kwok/modern-sh",
   "unstable": {
    "version": [
-    20210716,
-    148
+    20210917,
+    748
    ],
    "deps": [
     "eval-in-repl",
     "hydra"
    ],
-   "commit": "8b11b67ac738cfd95babbcc7543467fd9190fc7e",
-   "sha256": "1y0y2fwyi1qi5k3nypdv51rfyf06f2q2c6ki5yz6bl82lhd0vb1l"
+   "commit": "1905cc0c5fe7a306abb4e862c36f00471ce9d0cf",
+   "sha256": "1xmv6wkbrra3prdm2s3c6hjw5fzp082w15mha60638i3rfmj6sm8"
   }
  },
  {
@@ -69498,11 +69676,11 @@
   "repo": "protesilaos/modus-themes",
   "unstable": {
    "version": [
-    20210906,
-    1104
+    20210928,
+    812
    ],
-   "commit": "a30b42395cdfd8759b71193e2f0804c8e54926ad",
-   "sha256": "12d6mg6nx7lirj0cb4r90rcnnzrlmk3165lcmcmxrjj6v7g523yr"
+   "commit": "2b27c14d792f08da6650c566cd3a58b9b3405be8",
+   "sha256": "0fkj5as1lx6q7n6iny9x5hhhswfgg9f5ky3d82832hrq5a1jc0mg"
   },
   "stable": {
    "version": [
@@ -70133,8 +70311,8 @@
     20210306,
     1053
    ],
-   "commit": "7e8beed3ddad4f8d1065cbab52f24c16d31f5898",
-   "sha256": "16ahy9myimsjg0csff5b6gpj4vvy1pz6y5rpvhwwg4c6id5wz1fi"
+   "commit": "10b69af9e93a062525924041ffc419b0f8779b73",
+   "sha256": "0962ckdzrywrb7yqajgik995p1rayrh41ya0mhlif0b6j570caz1"
   },
   "stable": {
    "version": [
@@ -70569,11 +70747,11 @@
   "repo": "Alexander-Miller/mu4e-column-faces",
   "unstable": {
    "version": [
-    20210812,
-    1721
+    20210927,
+    1759
    ],
-   "commit": "34b9b3cbe50eaf48a636f2e05a3496111429b265",
-   "sha256": "02hqz71ds2alb95y65iii6b9rj0r7a9ymib7yv5321ys25j5bqzl"
+   "commit": "b76a5989cafe88a263688488854187a015beef41",
+   "sha256": "06jd6pj5ngq5j5r6s7d7298jjfy1xkk0ribxrfsg6vpmd111brbf"
   },
   "stable": {
    "version": [
@@ -70814,14 +70992,14 @@
   "repo": "ReanGD/emacs-multi-compile",
   "unstable": {
    "version": [
-    20210620,
-    48
+    20210923,
+    233
    ],
    "deps": [
     "dash"
    ],
-   "commit": "65699ac6a2f787a07908466e1cbfe3333ace7532",
-   "sha256": "05h4rh5g8kqz8sl31r8800rkrcv9ir6jh6qr38qwj1zrcd77zk02"
+   "commit": "03ae81739e44b70903dcdaae86a5ccaecc73eb9b",
+   "sha256": "1qvlf7f1wjlai25a09fnir3gsida3zpnr8vfvv687lxvngf7r53r"
   }
  },
  {
@@ -70868,11 +71046,11 @@
   "url": "https://hg.osdn.net/view/multi-project/multi-project",
   "unstable": {
    "version": [
-    20210814,
-    1656
+    20210908,
+    1233
    ],
-   "commit": "151b4fc935b6f4b286249ce52d6473440fb8d1c5",
-   "sha256": "0jqfb7kdm5ajdxvy5fmrp240zjlrf8mzhv77hyvipg1yzkka99gb"
+   "commit": "e213d1f64e173b437a2981afc5d85f90aa40a03e",
+   "sha256": "1cpssylbfw3ir4dh14z5p4b7yfw4k2ky49i09jk2prq7swk0f6xm"
   }
  },
  {
@@ -71818,20 +71996,20 @@
   "repo": "rolandwalker/nav-flash",
   "unstable": {
    "version": [
-    20210711,
-    217
+    20210906,
+    1942
    ],
-   "commit": "55786c9582410a5637b5635fea022aae564205cd",
-   "sha256": "0pj92h241k17hvlx7x0nx2hnjg6vyz65sa4ghyqhwa7mdn0c12pi"
+   "commit": "2e31f32085757e1dfdd8ec78e9940fd1c88750de",
+   "sha256": "0wzk6nqky5zjpds9mmi1dcwn00d3044l7a0giawqycsa4zcybdlk"
   },
   "stable": {
    "version": [
     1,
     1,
-    0
+    2
    ],
-   "commit": "9054a0f9b51da9e5207672efc029ba265ba28f34",
-   "sha256": "119hy8rs83f17d6zizdaxn2ck3sylxbyz7adszbznjc8zrbaw0ic"
+   "commit": "2e31f32085757e1dfdd8ec78e9940fd1c88750de",
+   "sha256": "0wzk6nqky5zjpds9mmi1dcwn00d3044l7a0giawqycsa4zcybdlk"
   }
  },
  {
@@ -72271,6 +72449,21 @@
    "sha256": "1zzsfyqwj1k4zh30gl491ipavr9pp9djwjq3zz2q3xh7jys68w8r"
   }
  },
+ {
+  "ename": "newspeak-mode",
+  "commit": "79f89e772cae716a3e635e7b4588727e0647616c",
+  "sha256": "1xi3nv5zni52r9z8sbam8pc3l244pfm76d7hhfrvaxrvlyyq9dc5",
+  "fetcher": "github",
+  "repo": "danielsz/newspeak-mode",
+  "unstable": {
+   "version": [
+    20210913,
+    1029
+   ],
+   "commit": "4bfef8f834b021d65cf6f920b02c082a719a302f",
+   "sha256": "1ng024c5qw38p9qlmldh9r08wcvivs17vw2kl8y17z6d233xrgnw"
+  }
+ },
  {
   "ename": "nexus",
   "commit": "80d3665e9a31aa3098df456dbeb07043054e42f5",
@@ -72511,8 +72704,8 @@
     20181024,
     1439
    ],
-   "commit": "e90dfd3c7528b9c620eab29121a3591af7bf035e",
-   "sha256": "052shini6g1a5zjqqrwxvjk92c597qxfkar21pdzs4na0sij7szw"
+   "commit": "a280868e9c2c791a0d1529c7002786a117bd16fc",
+   "sha256": "0dldqdwb466h6n6cm4g5dsa6v2vjhmplk98h633q6ijxpr8n0h6i"
   },
   "stable": {
    "version": [
@@ -72792,8 +72985,8 @@
   "repo": "dickmao/nndiscourse",
   "unstable": {
    "version": [
-    20210820,
-    1503
+    20210926,
+    1845
    ],
    "deps": [
     "anaphora",
@@ -72801,8 +72994,8 @@
     "json-rpc",
     "rbenv"
    ],
-   "commit": "1b064aa49da9ab24fb36d208ec35a40c29d9e5b3",
-   "sha256": "0sp807drgl8hmxwhz12r0zr371x8x5f5amp2aap4b4irf665dd22"
+   "commit": "168b5ff1d8d8c39ac2db31e56fbab0927d557d7f",
+   "sha256": "1vka4i3hsgvwiwqh06xsdrlf50q7mjzyvc4gdk28705gaxnzqmiy"
   }
  },
  {
@@ -72813,16 +73006,16 @@
   "repo": "dickmao/nnhackernews",
   "unstable": {
    "version": [
-    20210729,
-    953
+    20210921,
+    1131
    ],
    "deps": [
     "anaphora",
     "dash",
     "request"
    ],
-   "commit": "3a2fc7da6c6cfaba15fabcf1f3c9cf57b016c362",
-   "sha256": "1z91i6kl0bpsk87rl0ysfm8wifb3a196r82bxb6wlk6lkxlqr8jq"
+   "commit": "4e584d4da81c400de145dbb7a58e63819cbaf340",
+   "sha256": "0z5bww7cmlri2hn3fz3yad0scbsnhhddi21f50cmhdghgn1iaw41"
   }
  },
  {
@@ -72848,8 +73041,8 @@
   "repo": "dickmao/nnreddit",
   "unstable": {
    "version": [
-    20210708,
-    43
+    20210912,
+    236
    ],
    "deps": [
     "anaphora",
@@ -72859,8 +73052,8 @@
     "s",
     "virtualenvwrapper"
    ],
-   "commit": "60bf11fdba8ff56b6b4b21f5f0c04953834d8a14",
-   "sha256": "1b6i4kwjb81s7x56g7xmkynryw8xzrpbbkfy03597ka0v0n8i717"
+   "commit": "cb22a8480e9688f16f3764953cebebe64df31ccf",
+   "sha256": "0qpy3xymzryncbiz4cay4bzmmarbs575dgh3db2iibaffwb4qb0x"
   }
  },
  {
@@ -72871,16 +73064,16 @@
   "repo": "dickmao/nntwitter",
   "unstable": {
    "version": [
-    20210104,
-    1423
+    20210911,
+    1751
    ],
    "deps": [
     "anaphora",
     "dash",
     "request"
    ],
-   "commit": "174eb3bdb1339872b62fe2bf0c27d9a3eb142d27",
-   "sha256": "089zsy7f69h6kj6rckn5big2bfdn6hgdwamacsgsb8fpsvmy3ai9"
+   "commit": "a802ef9b589dda41bcb5d6cfce2faf8948c20c8c",
+   "sha256": "0fcskdyapz59cvik117vzj7hyv8kvvp6kh0aing2bgndwvai4apg"
   }
  },
  {
@@ -73226,19 +73419,20 @@
   "url": "https://git.notmuchmail.org/git/notmuch",
   "unstable": {
    "version": [
-    20210830,
-    2334
+    20210920,
+    2339
    ],
-   "commit": "49aa44bb012e8c2412b5447119b78b61842740b8",
-   "sha256": "008f86pb2zn3xi9d862c2bz0yzavyrypf6bzc3q275il876x4c9z"
+   "commit": "81cbffa65f4a4bf46a7ed0985171e82db82beced",
+   "sha256": "1dswhkn3njgkx7v1fi1s9d5x9nhybzj0c4ybdqs2qfkznfyqs61q"
   },
   "stable": {
    "version": [
     0,
-    33
+    33,
+    1
    ],
-   "commit": "676fcd70ff5aa5d88943a5982a4187cc5699aa4b",
-   "sha256": "0wpczv0s0sbdd0p4qhhkw50f5pz5jpx41gaf4c7afc88lwgqr8lv"
+   "commit": "8e59438025c88ebd83a78cf12c06ff954d979e01",
+   "sha256": "0ksfvcm98bam6pkilmfiwl2aj0112vyj0g01nmp9cfqf6pvli7j7"
   }
  },
  {
@@ -75102,11 +75296,11 @@
   "repo": "ocaml-ppx/ocamlformat",
   "unstable": {
    "version": [
-    20210617,
-    1726
+    20210923,
+    1348
    ],
-   "commit": "b78f73f9c3a689be73dd6061f3898c8b998048cb",
-   "sha256": "0ma9ysizvnwlzb4d1dzfd8n5948gq6zy897526dwwfdj105fsmdi"
+   "commit": "4715402fe4e96a49096862a50e183f7a0b6acf35",
+   "sha256": "1h4m9wzyfmx66zj6qa6rmd9vqwry7g3cw0sq4yv3pzamgdd1smzl"
   },
   "stable": {
    "version": [
@@ -75299,26 +75493,26 @@
   "repo": "oer/oer-reveal",
   "unstable": {
    "version": [
-    20210827,
-    934
+    20210915,
+    1404
    ],
    "deps": [
     "org-re-reveal"
    ],
-   "commit": "7d29876e3385ad0477e95d9863b868e9d0aafcc7",
-   "sha256": "049k35xlv0ilpnjf1la452npv77f0sbx69pmzgkrcg85pql3az6k"
+   "commit": "af96d75e9a4248fe0a0fcc8d2c01fe10f274b75d",
+   "sha256": "0srjw62f9cg6hdq7ldp1yyc6b5gaadlw2fl10vhjwk3chqq0fcp9"
   },
   "stable": {
    "version": [
     3,
-    23,
+    24,
     0
    ],
    "deps": [
     "org-re-reveal"
    ],
-   "commit": "7d29876e3385ad0477e95d9863b868e9d0aafcc7",
-   "sha256": "049k35xlv0ilpnjf1la452npv77f0sbx69pmzgkrcg85pql3az6k"
+   "commit": "af96d75e9a4248fe0a0fcc8d2c01fe10f274b75d",
+   "sha256": "0srjw62f9cg6hdq7ldp1yyc6b5gaadlw2fl10vhjwk3chqq0fcp9"
   }
  },
  {
@@ -75724,16 +75918,16 @@
   "repo": "willghatch/emacs-on-parens",
   "unstable": {
    "version": [
-    20180202,
-    2241
+    20210928,
+    1913
    ],
    "deps": [
     "dash",
     "evil",
     "smartparens"
    ],
-   "commit": "7a41bc02bcffd265f8a69ed4b4e0df3c3009aaa4",
-   "sha256": "0pkc05plbjqfxrw54amlm6pzg9gcsz0nvqzprplr6rhh7ss419zn"
+   "commit": "b8ee8cea45c9b34820fcb951f522f13e3736d216",
+   "sha256": "1i7xhv2a22n6lq0n1pd494g1a5s7sv52i2gblg6s9h87dnb4r9l6"
   }
  },
  {
@@ -76046,11 +76240,11 @@
   "repo": "oantolin/orderless",
   "unstable": {
    "version": [
-    20210812,
-    2035
+    20210912,
+    1932
    ],
-   "commit": "1a7011ac9c476dbb083c5ead88462a5f520ef8aa",
-   "sha256": "0gmlxfn14gdb241ari4ix3wf9wxg2vpq2kg55h46fchs22wwqyal"
+   "commit": "62f71c34baca0b7d0adeab4a1c07d85ffcee80d9",
+   "sha256": "1spab90q4illpsajw0hcfz8s76c1gp8qpmc6zmv14slg1i9m5yri"
   },
   "stable": {
    "version": [
@@ -76151,15 +76345,15 @@
   "repo": "spegoraro/org-alert",
   "unstable": {
    "version": [
-    20210828,
-    1822
+    20210922,
+    125
    ],
    "deps": [
     "alert",
     "org"
    ],
-   "commit": "67b2e241d9eafcabcbd7de48cca031044ebc8221",
-   "sha256": "1bglyry80sbsj0x4w20ncvdsnn8lw7j2ry0rnfsb866fhq03zkrn"
+   "commit": "c039d0121d21e4558c0f5433135c839679b556d7",
+   "sha256": "0xalf5bbawnxm61askvldg2g93gvf6i1bpxqk55bglnl2cdq6g2i"
   },
   "stable": {
    "version": [
@@ -76587,14 +76781,14 @@
   "repo": "Chobbes/org-chef",
   "unstable": {
    "version": [
-    20210829,
-    2145
+    20210915,
+    1435
    ],
    "deps": [
     "org"
    ],
-   "commit": "a9acf45aaa174aacca248272fb30a5698b5163ae",
-   "sha256": "0wfq0gpv89sqdzi3acw9b4697lnnpjqvf11mjdlq69y20vfm1qsv"
+   "commit": "83f1cb5f4a011bedab15d2649dcf46f38f05eaca",
+   "sha256": "0ryy72d8k2753f4gxdchafln538vlrx4i1ldxijxjc8ll998q24x"
   }
  },
  {
@@ -77326,8 +77520,8 @@
   "repo": "Trevoke/org-gtd.el",
   "unstable": {
    "version": [
-    20201112,
-    253
+    20210920,
+    112
    ],
    "deps": [
     "f",
@@ -77335,14 +77529,14 @@
     "org-agenda-property",
     "org-edna"
    ],
-   "commit": "034edc545335ecc0da20b4f1bb4aa9f048454afe",
-   "sha256": "0yhnrz7kcq81842sv7zf58fqc6wiy4ckcjyqy8m6bn2z6rwpj655"
+   "commit": "2ec885871b0c76b4fb06d4ae6d84066ce515cd6e",
+   "sha256": "1bg4qjy47gg387dmjsg23hb6pw4mcf4gzvznk5bmm6mjpahz9532"
   },
   "stable": {
    "version": [
     1,
     0,
-    3
+    4
    ],
    "deps": [
     "f",
@@ -77350,8 +77544,8 @@
     "org-agenda-property",
     "org-edna"
    ],
-   "commit": "4716603f3719acd89a268fb907b91fd3d6af311a",
-   "sha256": "1sjdgdg0j8j7qd5scls9rbyk445bcmkf84iz4kgiyca7bb7rap57"
+   "commit": "2ec885871b0c76b4fb06d4ae6d84066ce515cd6e",
+   "sha256": "1bg4qjy47gg387dmjsg23hb6pw4mcf4gzvznk5bmm6mjpahz9532"
   }
  },
  {
@@ -77501,16 +77695,16 @@
   "repo": "ahungry/org-jira",
   "unstable": {
    "version": [
-    20210813,
-    1834
+    20210918,
+    1741
    ],
    "deps": [
     "cl-lib",
     "dash",
     "request"
    ],
-   "commit": "f64e5da352193d8e8bc4d9f5678c8e971265e6d1",
-   "sha256": "0wrnkpx7ypjfajbfq2dnqxaq18rlvl7fgajsk6a6fsb2sbhfkb97"
+   "commit": "f21e897865a35231b280a38bb33ed8dd44101615",
+   "sha256": "1yykxnz50wpg9b8997z5316sqq6j97y94izr33icd36y25mzhjwm"
   },
   "stable": {
    "version": [
@@ -77541,8 +77735,8 @@
    "deps": [
     "org"
    ],
-   "commit": "9757996ca058029800c4801fba315b1d1614dcb2",
-   "sha256": "1h7b165y4z2p7qqbndqh2jyw4fgq50hqxmj2xv24shbjyqg350dh"
+   "commit": "01efa117248622728d5aa88ab9b8c70c68b6d3eb",
+   "sha256": "1szy1v7m3qbj4w6hsq5pciapxxbpq4hrmmvr5fc9njcsasjw58ac"
   },
   "stable": {
    "version": [
@@ -77654,14 +77848,14 @@
   "repo": "stardiviner/org-link-beautify",
   "unstable": {
    "version": [
-    20210830,
-    1447
+    20210913,
+    1134
    ],
    "deps": [
     "all-the-icons"
    ],
-   "commit": "19deeb8f212791cf4698a7cd844df5b3e1b5952f",
-   "sha256": "0p3iy23nr2saznjz94j0f55qswzmr96x39awd9r8fpvpsm02j14m"
+   "commit": "cea63752b23c55b3a37ae56cf9938a166b056a3c",
+   "sha256": "0jwf5fd7zfmg726yxvd0028ljlk8hzg5zz54lg1ycrizkvg89w09"
   }
  },
  {
@@ -77826,16 +78020,16 @@
   "repo": "ndwarshuis/org-ml",
   "unstable": {
    "version": [
-    20210627,
-    1623
+    20210911,
+    2131
    ],
    "deps": [
     "dash",
     "org",
     "s"
    ],
-   "commit": "e14205312c54a1c97491c7f847d296b09f5f57b0",
-   "sha256": "030fsgdp8cg2h8mlxq6769l158pqcwnv4r3bl36lpjs950lv9pas"
+   "commit": "5d61f456b0a639e178d6ae4f210e28be5621a620",
+   "sha256": "1ca6wgjwslv3582fmsxna81mgryziw9v9zh1836sbp3yszqddday"
   },
   "stable": {
    "version": [
@@ -77848,8 +78042,8 @@
     "org",
     "s"
    ],
-   "commit": "4435cd5fc94c00f6e6054324a3e022ad0e37ae0f",
-   "sha256": "0vk9zv6zx7s1wryfhjwzmpj5asdlkn7zlwwvk9hvf5cv9injf1wx"
+   "commit": "0a96482452fc60170e3f5b8cf3a259b2b09c9ef5",
+   "sha256": "1ca6wgjwslv3582fmsxna81mgryziw9v9zh1836sbp3yszqddday"
   }
  },
  {
@@ -77870,6 +78064,37 @@
    "sha256": "0qdgs965ppihsz2ihyykdinr4n7nbb89d384z7kn985b17263lvn"
   }
  },
+ {
+  "ename": "org-movies",
+  "commit": "ea06dc48003ba3c4f8e70fef4738cdb306362198",
+  "sha256": "1l4vd091vqhcs7qgws762x4cdnalj1hiq31d6l740miskc8nb8hr",
+  "fetcher": "github",
+  "repo": "teeann/org-movies",
+  "unstable": {
+   "version": [
+    20210920,
+    101
+   ],
+   "deps": [
+    "org",
+    "request"
+   ],
+   "commit": "e96fecaffa2924de64a507aa31d2934e667ee1ea",
+   "sha256": "1h514knqys20nv9qknxdl5y6rgmyymyr42i07dar8hln9vj0ywqm"
+  },
+  "stable": {
+   "version": [
+    0,
+    1
+   ],
+   "deps": [
+    "org",
+    "request"
+   ],
+   "commit": "e96fecaffa2924de64a507aa31d2934e667ee1ea",
+   "sha256": "1h514knqys20nv9qknxdl5y6rgmyymyr42i07dar8hln9vj0ywqm"
+  }
+ },
  {
   "ename": "org-mru-clock",
   "commit": "b36bf1c1faa4d7e38254416a293e56af96214136",
@@ -77902,14 +78127,14 @@
   "repo": "jeremy-compostella/org-msg",
   "unstable": {
    "version": [
-    20210901,
-    1630
+    20210916,
+    1114
    ],
    "deps": [
     "htmlize"
    ],
-   "commit": "599e8b056c30e84d584aa54dd7c85339cdb9dc43",
-   "sha256": "07mjxzip1n3j8lksfq00mfy4s015n28wxiczczqvd6cdhgynshpg"
+   "commit": "77f5911b7d390a069104db20be86293506ffbff2",
+   "sha256": "08kv8639zdfr3fpzx4zpbgf40vjpa1xwkhxzz7vdpmjq19i3c28w"
   }
  },
  {
@@ -78059,8 +78284,8 @@
   "repo": "doppelc/org-notifications",
   "unstable": {
    "version": [
-    20210826,
-    1721
+    20210918,
+    1827
    ],
    "deps": [
     "alert",
@@ -78068,8 +78293,8 @@
     "seq",
     "sound-wav"
    ],
-   "commit": "04d648ab5f5f65b600a3af1c9e8ce4e07800d995",
-   "sha256": "0xi1shrm3a091fa8zv7nr1425f23z8cb1d6qb2xl1b772q9n7bkf"
+   "commit": "b8032f8adfbeb328962a5657c6dd173e64cc76e5",
+   "sha256": "0px7syqcz300mxcns1bm0yn3i9n2j5cx58lzjjqpp6v36xn6x4k8"
   }
  },
  {
@@ -78369,14 +78594,14 @@
   "repo": "jakebox/org-preview-html",
   "unstable": {
    "version": [
-    20210905,
-    1559
+    20210911,
+    1528
    ],
    "deps": [
     "org"
    ],
-   "commit": "04487392d977258351d06ff693a591d8e77617b7",
-   "sha256": "11f8ffwjllzqpqp0s0610cakh1j8028lvknibajqid4ljidm0mcj"
+   "commit": "5f7345e75d0fe71afb19fd30c841dff5bdd6d1ab",
+   "sha256": "13i6yqhizh86608hwlkc4ipsaxx44y79v40kpn007h8p1wl1ba7a"
   }
  },
  {
@@ -78481,8 +78706,8 @@
   "repo": "alphapapa/org-ql",
   "unstable": {
    "version": [
-    20210713,
-    233
+    20210922,
+    615
    ],
    "deps": [
     "dash",
@@ -78496,18 +78721,16 @@
     "transient",
     "ts"
    ],
-   "commit": "94f9e6f3031b32cf5e2149beca7074807235dcb0",
-   "sha256": "022arhyyn8hbb1hzjkv4gl3dr8lz1gv0x4h70x0970bsbqlsa27w"
+   "commit": "31aeb0a2505acf8044c07824888ddec7f3e529c1",
+   "sha256": "1jfm4ahh58x3a3njigrbfzd86fnbyybbcgca2mgmxddcy6bszfp1"
   },
   "stable": {
    "version": [
     0,
-    5,
-    2
+    6
    ],
    "deps": [
     "dash",
-    "dash-functional",
     "f",
     "map",
     "org",
@@ -78518,8 +78741,8 @@
     "transient",
     "ts"
    ],
-   "commit": "d3b0ef2f5194452d88bf23ec31ebfef822c47c24",
-   "sha256": "0b3xxnbhnrz0263fnrrdbs3gif4pjkfws4mxkfqqpg0fc8azp2rx"
+   "commit": "31aeb0a2505acf8044c07824888ddec7f3e529c1",
+   "sha256": "1jfm4ahh58x3a3njigrbfzd86fnbyybbcgca2mgmxddcy6bszfp1"
   }
  },
  {
@@ -78730,8 +78953,8 @@
   "repo": "jkitchin/org-ref",
   "unstable": {
    "version": [
-    20210823,
-    27
+    20210913,
+    1445
    ],
    "deps": [
     "bibtex-completion",
@@ -78746,8 +78969,8 @@
     "pdf-tools",
     "s"
    ],
-   "commit": "37b64e6cc1068c1b7ffe579851a345aa57772333",
-   "sha256": "0xd1qp8dfy8n8b2n3rsdzm8vrfl7dii142kw330s8jp3pavww1f6"
+   "commit": "8c503e61681a39cfb104793b35f2f7b801c6830f",
+   "sha256": "1pz4gwi8gwlbnxa003hk2k0arzic8700xsj0bhpnh2d0zarghcj0"
   },
   "stable": {
    "version": [
@@ -78772,6 +78995,25 @@
    "sha256": "0xd1qp8dfy8n8b2n3rsdzm8vrfl7dii142kw330s8jp3pavww1f6"
   }
  },
+ {
+  "ename": "org-ref-prettify",
+  "commit": "557733f8732fd48bd68990616190fa9b4dc3c657",
+  "sha256": "08bkrl973nawchnc35ixz3zvb4kdbibzmpv532p7n53qc8i2zqjx",
+  "fetcher": "github",
+  "repo": "alezost/org-ref-prettify.el",
+  "unstable": {
+   "version": [
+    20210920,
+    634
+   ],
+   "deps": [
+    "bibtex-completion",
+    "org-ref"
+   ],
+   "commit": "29e05416f102ceca50ac8b118a19a16f9fe7eb2f",
+   "sha256": "1215hrinfggvwz89i15lhpqraa3rhafnqx8iwvfzb0p9fyqfgwg5"
+  }
+ },
  {
   "ename": "org-repo-todo",
   "commit": "d17b602004628e17dae0f46f2b33be0afb05f729",
@@ -78875,8 +79117,8 @@
   "repo": "org-roam/org-roam",
   "unstable": {
    "version": [
-    20210901,
-    1143
+    20210926,
+    735
    ],
    "deps": [
     "dash",
@@ -78886,8 +79128,8 @@
     "magit-section",
     "org"
    ],
-   "commit": "1795039ab93ef19611dbb3fca21c4211c4e655a9",
-   "sha256": "1hrb4l7b31f9glrdhn30lldqkzbyw0rhw03d5ij49pygfma2qwl0"
+   "commit": "17d8e84ea57d4ca27dac999c661a03653cc92a80",
+   "sha256": "12vs81f3lf2j5nmia5xkqwkgs2sfyb0x220wzjc6sxvbmqvnyxsm"
   },
   "stable": {
    "version": [
@@ -78915,16 +79157,16 @@
   "repo": "org-roam/org-roam-bibtex",
   "unstable": {
    "version": [
-    20210903,
-    2120
+    20210928,
+    818
    ],
    "deps": [
     "bibtex-completion",
     "org-ref",
     "org-roam"
    ],
-   "commit": "9675eee4183301b16eb27776dae93e8c0b99eb07",
-   "sha256": "1n4nfs9ifzdmzj60adbam4qfw6vkm8z4yh5mp23gvi0j9wfx99s1"
+   "commit": "003bb093a283fb19ce592095500d11d864adf2cb",
+   "sha256": "0ygish2sgclbnlaaamzvmhg8z66g4f0ks3fb4zsfng05g4gfkywq"
   },
   "stable": {
    "version": [
@@ -78979,8 +79221,8 @@
     "s",
     "seq"
    ],
-   "commit": "db59e2e9d4230997cca4cbf3a5bb1a89fd38f87f",
-   "sha256": "1444qsf3fyygw0bpl805fqfyh2mygc821iy2i6cpfyaibrz0n6hj"
+   "commit": "f4c5e612d87d1ab96323b09cee1da859d9d74775",
+   "sha256": "0jbvrzigw0bjcm4lq7mmg97yh2kzchcmv4gwpmd6izgr1ajp2nir"
   },
   "stable": {
    "version": [
@@ -79061,19 +79303,18 @@
   "repo": "alphapapa/org-sidebar",
   "unstable": {
    "version": [
-    20201114,
-    507
+    20210912,
+    1321
    ],
    "deps": [
     "dash",
-    "dash-functional",
     "org",
     "org-ql",
     "org-super-agenda",
     "s"
    ],
-   "commit": "1b37069e47d1ea4745eacdf2dec2bdad756ee235",
-   "sha256": "0sf406dz4mkpaqaql3z8xs6jcksxasa5j7xkk79a9xnbanaxhzaq"
+   "commit": "288703b897449f5110c9c76e78eb9a928ffc0dcd",
+   "sha256": "0ama42nkc90mzwik516kfsh5rdx47yhaarcsqsknxh7xcrm2v0r1"
   },
   "stable": {
    "version": [
@@ -79125,16 +79366,17 @@
   "repo": "alhassy/org-special-block-extras",
   "unstable": {
    "version": [
-    20210806,
-    154
+    20210909,
+    2032
    ],
    "deps": [
     "dash",
+    "lf",
     "org",
     "s"
    ],
-   "commit": "8b7bbcb239cb08ca96a950cf59bb5e9617bee2cc",
-   "sha256": "11qni2i00ck0kh2x334gahhr4lhnh03mvn69bzvivnx8rlk6w1f7"
+   "commit": "1e9731dfd79b0605ee88c8cc891d4b5106c9e0f4",
+   "sha256": "0lp0gn7p5d0fkm3wy27xhj2q6snhl1ssqqhyl52hw06jhifamm8l"
   },
   "stable": {
    "version": [
@@ -79310,8 +79552,8 @@
   "repo": "alphapapa/org-super-agenda",
   "unstable": {
    "version": [
-    20201211,
-    918
+    20210928,
+    916
    ],
    "deps": [
     "dash",
@@ -79320,8 +79562,8 @@
     "s",
     "ts"
    ],
-   "commit": "a5557ea4f51571ee9def3cd9a1ab1c38f1a27af7",
-   "sha256": "1xbdkscg32pqpwzs50igdwkyi2k2mgi01wkqm7rc6bhrpgsk9gkw"
+   "commit": "fb5e2ef277bc811a3b061106c99e4c47b6b86f80",
+   "sha256": "1sjx5ahyjpxv5xkxaf1x0p64bjls8ralv9knf80w17nb87dk3p91"
   },
   "stable": {
    "version": [
@@ -79347,14 +79589,14 @@
   "repo": "integral-dw/org-superstar-mode",
   "unstable": {
    "version": [
-    20210216,
-    1925
+    20210915,
+    1934
    ],
    "deps": [
     "org"
    ],
-   "commit": "9d64c42e5029910153ec74cb9b5747b074281140",
-   "sha256": "12inin2p6pm6vbv3yc06fx343dsp0vp07fjb35w088akhikmqh2a"
+   "commit": "03be6c0a3081c46a59b108deb8479ee24a6d86c0",
+   "sha256": "0w97xqvbgh57227qq750b8rxlkkdd61j9frz7wc9f9x1mya305j2"
   },
   "stable": {
    "version": [
@@ -79730,11 +79972,11 @@
   "repo": "takaxp/org-tree-slide",
   "unstable": {
    "version": [
-    20210224,
-    1213
+    20210915,
+    335
    ],
-   "commit": "9d2ba1df456d8d7c6372c8c294dbe3ee81540b33",
-   "sha256": "145avv616k190wzirlrh7rljysfffhh3j37wr7p6sk13wayqc27h"
+   "commit": "571ff333084dad83a535becfc1fdd601ead2da02",
+   "sha256": "0k1lg3rc6x6alxhjwggh3fdlmpbx8qni8d6qakp6i1ba7459d0mj"
   },
   "stable": {
    "version": [
@@ -80050,8 +80292,8 @@
     "counsel",
     "org"
    ],
-   "commit": "748e14b5a0dc2200d10b946d0111bd286e2c1c71",
-   "sha256": "1s9nhqbw5jxkqsvy40dd80l5wjw1407vk9qmdfiva8hj0ymcigr6"
+   "commit": "85f9fbc0fdef6310647d9457e9a242826f387877",
+   "sha256": "1vdgjwab872kh009lminrrwkghl3ylswn54qad4ahwhmkdz2p5ra"
   },
   "stable": {
    "version": [
@@ -80075,8 +80317,8 @@
   "repo": "org2blog/org2blog",
   "unstable": {
    "version": [
-    20210422,
-    339
+    20210929,
+    17
    ],
    "deps": [
     "htmlize",
@@ -80084,8 +80326,8 @@
     "metaweblog",
     "xml-rpc"
    ],
-   "commit": "543813e0acceb55653d876302a5d5741879fb717",
-   "sha256": "1w0pfz5dbhqglb5w3c2g4ww2c32nbsir8gqnsh69pa43h9q1msz1"
+   "commit": "68695ed0e012379556d57f9564ac5ad8cd68fbb8",
+   "sha256": "1qk9kshi4hyy0fni3gb383m0yvj4fmgidiab6vhnms5zgghj4kl7"
   },
   "stable": {
    "version": [
@@ -80265,8 +80507,8 @@
     "ht",
     "s"
    ],
-   "commit": "cd931a01adb23dd473ca1abd22f45ac0a5661cac",
-   "sha256": "0cmr4dq90kvmscsm2jvvpdijbmqh0skra79cybcj4pdzafx79c8c"
+   "commit": "0a716d38268735b1df336161b3a7f3f8303539bb",
+   "sha256": "1nh51npi4j0g4kpshsipy9midi8n17qddfcv0isaizv6bm3z8aa4"
   },
   "stable": {
    "version": [
@@ -80463,20 +80705,19 @@
   "repo": "tgbugs/orgstrap",
   "unstable": {
    "version": [
-    20210722,
-    737
+    20210926,
+    2314
    ],
-   "commit": "3a6bd917c524c73542315f7c2b0d68161fd5c228",
-   "sha256": "0kjyg2vif12whfjdj7d4byjw9a4y6q9s40552v6i8b7f1yc7rz0k"
+   "commit": "b99455846908d007cf50ca1ef7093554dc3121a0",
+   "sha256": "1z4hva6dzqrkkabv1apqhic3d2r21dsf9m60blmbnhx6hbc5vgv3"
   },
   "stable": {
    "version": [
     1,
-    2,
-    7
+    3
    ],
-   "commit": "c63c1682de9a10c6d6946978c154f09bb6fa7284",
-   "sha256": "0vp4s8m1rg0q3pd8vdk8ys03dzsibglpkx30hfw10z847fbif85w"
+   "commit": "b99455846908d007cf50ca1ef7093554dc3121a0",
+   "sha256": "1z4hva6dzqrkkabv1apqhic3d2r21dsf9m60blmbnhx6hbc5vgv3"
   }
  },
  {
@@ -80487,11 +80728,11 @@
   "repo": "tbanel/orgaggregate",
   "unstable": {
    "version": [
-    20210830,
-    829
+    20210925,
+    1850
    ],
-   "commit": "5e826d36402f822c5981593cd106ce06420638a3",
-   "sha256": "0jhjm28ypqrvvxdpjqpvwrlsg0gbrnkz4hlfvivlf7wd58852r86"
+   "commit": "3ddf2fc2262ec7d1ae62aff251a70dcb26dd5f04",
+   "sha256": "09lj6kw1fz1hmrr703rx46d3zsp1kpdzavc3nv1q8x7ii9q0w9bw"
   }
  },
  {
@@ -81237,14 +81478,14 @@
   "repo": "yashi/org-asciidoc",
   "unstable": {
    "version": [
-    20181230,
-    620
+    20210919,
+    1844
    ],
    "deps": [
     "org"
    ],
-   "commit": "efb74df1179702e19ce531f84993ac5b5039075f",
-   "sha256": "0sxwbqk6sm8qfpbcxhclin21k6xx5286df57rr0m72xrqqpdsw1p"
+   "commit": "d60ac439278cec214882f92c47bc16e0f43ae98e",
+   "sha256": "1h5vjw4byhixl1vwgd13cy09z7zdh3mjrac4ffvc7xpzkmg4r0zm"
   }
  },
  {
@@ -81433,14 +81674,14 @@
   "repo": "kaushalmodi/ox-hugo",
   "unstable": {
    "version": [
-    20210727,
-    117
+    20210916,
+    1332
    ],
    "deps": [
     "org"
    ],
-   "commit": "6ec3d054ddadbca1f5effb961c1db583e377ca35",
-   "sha256": "1vhyq9hbvbny9lj0h8fw7xk2i0fxcwn3v8rhwh6fjns86m7zy0lj"
+   "commit": "f0357fa7449cc8baecee588dab7dcf9ea243f3b4",
+   "sha256": "0rxkdwcl75yn79sxxxprlj2594h2d8cclikqsz8m9pljmqx0wjnk"
   },
   "stable": {
    "version": [
@@ -81547,15 +81788,15 @@
   "repo": "jlumpe/ox-json",
   "unstable": {
    "version": [
-    20191225,
-    750
+    20210928,
+    347
    ],
    "deps": [
     "org",
     "s"
    ],
-   "commit": "11609b0a4125d1cc6a1149748eeddeeff4e5df63",
-   "sha256": "0kkv0g1dg0wyygi098667rip0778pd00xd6mafm4rgc6bdjhxz9i"
+   "commit": "4d2e0aa7f92d07e16cea2dd5e1d250a3f243c3cf",
+   "sha256": "1h5930953nnddg7ysr87m5r6gm517zbfi7jbc77hmrywgibqvpik"
   },
   "stable": {
    "version": [
@@ -81799,8 +82040,8 @@
    "deps": [
     "org"
    ],
-   "commit": "fe9148b670d144124d9697fcf5d0528f19025104",
-   "sha256": "034gkbc03z9jzj7ad34mmqgmvj4f14ap7iixh3zx4wp2ipw5xb7c"
+   "commit": "624dee4ee2300315eb1a32b17e8831ce6677fc72",
+   "sha256": "1n49iwrfzxx9ad399sm5q1phzlv5890i3vacxci6hpmi26bnqb89"
   }
  },
  {
@@ -81884,11 +82125,11 @@
   "repo": "dantecatalfamo/ox-ssh",
   "unstable": {
    "version": [
-    20201217,
-    317
+    20210917,
+    1517
    ],
-   "commit": "1b39849e3a315de95543eb3cf69c42fa33a8f5cd",
-   "sha256": "0hcm91fh3qcxp6n40363sxdk3hz87vsmbw032d7iwb2wmdfwh6b4"
+   "commit": "be3b39160da6ae37b1f1cd175ed854ac41d1cb63",
+   "sha256": "069qvxsxipgc7sh112ci2ynv406kj5vrsjgqhdhmnzkp6fhyhm9n"
   }
  },
  {
@@ -81899,14 +82140,14 @@
   "repo": "yashi/org-textile",
   "unstable": {
    "version": [
-    20180502,
-    947
+    20210919,
+    1738
    ],
    "deps": [
     "org"
    ],
-   "commit": "b179abaa6616604c6efe32cb509e62ad46e7374e",
-   "sha256": "1hwrnnrhrdp5cjn81wipzi5j8zr82kpwlvr6hna2cj2zr3r7a6m8"
+   "commit": "5f2f61f572c24d702e922845c11a4c3da38ab261",
+   "sha256": "17qf0346a5n1sy3cjzfx8r9kblrlfbnp8hy74y5fq2dczmhqrjrh"
   }
  },
  {
@@ -82699,15 +82940,15 @@
   "repo": "joostkremers/pandoc-mode",
   "unstable": {
    "version": [
-    20210819,
-    1141
+    20210910,
+    2043
    ],
    "deps": [
     "dash",
     "hydra"
    ],
-   "commit": "39167ff0e9293b4632cf162a32c9d0b6990a371d",
-   "sha256": "1rbn8vj1aazwzzzs79455qcd5w04l82xw4y00xn199mch95rim5d"
+   "commit": "bf01a14e99304653ae722226ea064c7d4b641774",
+   "sha256": "0g64fbcbw8pfq92drgixgplrljw954y9fyp9gjbmc5rq2dhpck4l"
   },
   "stable": {
    "version": [
@@ -83054,8 +83295,8 @@
    "deps": [
     "s"
    ],
-   "commit": "0c4c92283baa951469e75f632fdd08f0cb9fe6af",
-   "sha256": "1g34wkb3ca6wgjkgmzbhaak95bpdh1k49p5m00ajhg1rqicxwdzw"
+   "commit": "f648a43a4085ec2ab31979a5fb8830cb6407f090",
+   "sha256": "1ch039rmaz090y2cnhswh5v8ix0djywg46xffkqjdg01q3a6in4l"
   },
   "stable": {
    "version": [
@@ -83132,26 +83373,20 @@
   "repo": "clojure-emacs/parseclj",
   "unstable": {
    "version": [
-    20201012,
-    712
-   ],
-   "deps": [
-    "a"
+    20210928,
+    730
    ],
-   "commit": "1bb3800f8f2417b0b881f57448ccb4acd1fe5b8d",
-   "sha256": "0894vhyx1phq8mdynnnqflcgi2a54hi926f4dk8slawzx1cb9xxb"
+   "commit": "1c8f833b4c3b3487f5853321902b276ff3e84590",
+   "sha256": "0rn72iwsdlmixkrg97p3km0a85bxvx5lnvsnkrga3rv48lxxq7h9"
   },
   "stable": {
    "version": [
+    1,
     0,
-    2,
-    0
-   ],
-   "deps": [
-    "a"
+    2
    ],
-   "commit": "1bb3800f8f2417b0b881f57448ccb4acd1fe5b8d",
-   "sha256": "0894vhyx1phq8mdynnnqflcgi2a54hi926f4dk8slawzx1cb9xxb"
+   "commit": "1c8f833b4c3b3487f5853321902b276ff3e84590",
+   "sha256": "0rn72iwsdlmixkrg97p3km0a85bxvx5lnvsnkrga3rv48lxxq7h9"
   }
  },
  {
@@ -83162,28 +83397,28 @@
   "repo": "clojure-emacs/parseedn",
   "unstable": {
    "version": [
-    20210729,
-    1657
+    20210927,
+    706
    ],
    "deps": [
-    "a",
+    "map",
     "parseclj"
    ],
-   "commit": "7b9ca20b398ca0ca0e3005e84c16f23aab49b667",
-   "sha256": "0knv5m6w7v9zi94b6qi861r271l49pxzmwzp4nm595c33lxagqj2"
+   "commit": "e7ff673cd9b83f1add17f55d71894f66d0409802",
+   "sha256": "15rp708s46f86w8scd72pr7ikp87c69pzfybnslqbahw7s53lhpq"
   },
   "stable": {
    "version": [
+    1,
     0,
-    2,
     0
    ],
    "deps": [
-    "a",
+    "map",
     "parseclj"
    ],
-   "commit": "d25ebc5554c467b1501f1655204ed419e00ca720",
-   "sha256": "0271amhw63650rrzikcyqxa8sb42npnk7q3yrsay2v79wbqkdaw9"
+   "commit": "e7ff673cd9b83f1add17f55d71894f66d0409802",
+   "sha256": "15rp708s46f86w8scd72pr7ikp87c69pzfybnslqbahw7s53lhpq"
   }
  },
  {
@@ -83310,8 +83545,8 @@
     "s",
     "with-editor"
    ],
-   "commit": "3dd14690c7c81ac80e32e942cf5976732faf0fb3",
-   "sha256": "10015qvf98j4m26rprrvhbfj4dg4j5sg2c0ps7x94cjjxrph7kf6"
+   "commit": "04cd3023f48cd203f6c0193e57a427226e8b431c",
+   "sha256": "0r5irpzqpglf486zsl78wdwqhkgsqb24xg4zp2isjczs2gl0fi6m"
   },
   "stable": {
    "version": [
@@ -84261,25 +84496,25 @@
   "repo": "nex3/perspective-el",
   "unstable": {
    "version": [
-    20210821,
-    259
+    20210920,
+    345
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "1c257f35ccabaa807d3a79f6daed7b6a5872d27b",
-   "sha256": "0rgkajcw7fismqmww1r0yy84hnqripx5dwklf2mfm042whn9bqgf"
+   "commit": "acad4fb2cfe27feb0ecbe07e51c364bfa5ea4f47",
+   "sha256": "05mv85fn6vil8j8xizq0myd9hgy7h94cz89m6i0ia4qs2yf9c29g"
   },
   "stable": {
    "version": [
     2,
-    16
+    17
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "c052ab2ce23f969ad2b7853ba0b3cbd4a5954c47",
-   "sha256": "0hg4rj3v748f6k4fwa21g683vs3bfya0wg9r9xdg216kdhfdk5j7"
+   "commit": "53348cea0f46655c4c072da5984f6a652726df4f",
+   "sha256": "1nmz39pcaa969g1966ykblzrz6lr3ddb0ip465y5in1fj498as6y"
   }
  },
  {
@@ -84676,25 +84911,26 @@
   "repo": "OVYA/php-cs-fixer",
   "unstable": {
    "version": [
-    20210729,
-    1022
+    20210923,
+    718
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "cc9a3624dcdc72d748d91e3d7cdb8544a1d85a51",
-   "sha256": "1iiazmyzr6gxwsdpx687j0zp3s1zs0rk4kgv4hicl9mjda2f7dmz"
+   "commit": "7e12a1af5d65cd8a801eeb5564c6268a4e190c0c",
+   "sha256": "1i0jlszc5z59arwknclhi3vmwp0mf6jk18axisvh5xdqggiwpjqf"
   },
   "stable": {
    "version": [
     1,
-    0
+    0,
+    1
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "95eace9bc0ace128d5166e303c76df2b778c4ddb",
-   "sha256": "1pl6zw1m8n3ir48h58gaq2f474w9j20a6gk4r0cq5vgvzxx25f0h"
+   "commit": "ebf78243b468592f4fbeb714923ecc8709d33ae0",
+   "sha256": "0ik5va5q7gpz6kmaaiarh6wjaafal22qcimflfwizs3nbl49y9mx"
   }
  },
  {
@@ -86551,11 +86787,11 @@
   "repo": "polymode/polymode",
   "unstable": {
    "version": [
-    20210521,
-    1131
+    20210907,
+    807
    ],
-   "commit": "7d1f822f0833b43326cc9253dc8a3e267ad4b376",
-   "sha256": "15gyqf9vs3yxls8l830ik5rdhvd0wiybqpi0yxnfpd6g9pcajm6w"
+   "commit": "54888d6c15249503e1a66da7bd7761a9eda9b075",
+   "sha256": "0zxhxsil1p0nf4n75saz33d00xl7d4g528n7qj9xx84gq92g4fnb"
   },
   "stable": {
    "version": [
@@ -86676,8 +86912,8 @@
     "yafolding",
     "yasnippet"
    ],
-   "commit": "3c011744e81263dab6a4b20e96ad1d290ef9d320",
-   "sha256": "15ach67d9n8csbsabm6lhmhli9f397pjpf6vk1rn59bfqrhdakmn"
+   "commit": "d3b108338219ff275e4ed2c67a2c5f2ce334bb94",
+   "sha256": "0klpwchiaqrg9gclpbc4ya4kkf33bl6h7khp1b4pjx6zg28qk8ih"
   },
   "stable": {
    "version": [
@@ -86754,11 +86990,19 @@
   "repo": "karthink/popper",
   "unstable": {
    "version": [
-    20210610,
-    1945
+    20210917,
+    302
    ],
-   "commit": "4c51182f5f5dd7a1ffa69fb994ef5ef6f9592686",
-   "sha256": "028wfdi240r8xdz7j77fv29brk5ck6yhhh1vj9p58m4f4ff8r9ik"
+   "commit": "9b1cff1b571e90ad92f29f1c412afa91923535a7",
+   "sha256": "1apdj3wkvgsbiw98f6prna36j7h4lg243g92hkr3bz2bv4lld6dc"
+  },
+  "stable": {
+   "version": [
+    0,
+    4
+   ],
+   "commit": "cc7336c4e30fc9fef129ad82e59fcdef24f0b73d",
+   "sha256": "0qkxxdawwcjswfxnxmih5cgq7klp78l7vc82kj09a8qh400wzr5d"
   }
  },
  {
@@ -87365,15 +87609,15 @@
   "repo": "jscheid/prettier.el",
   "unstable": {
    "version": [
-    20210606,
-    1152
+    20210920,
+    1251
    ],
    "deps": [
     "iter2",
     "nvm"
    ],
-   "commit": "e38d21a885e234af9ea6b03f499c487175570571",
-   "sha256": "1c7n43xi1sjprqn0xhd1hfdr39ipqiw1r8w76qbm3xx04h9bccy8"
+   "commit": "da32141e78ae59023477d15d56b7a4fca632e5f5",
+   "sha256": "01q0kj6dkqbhy8khjl04a857mb6mpw5dwrhaf81d7jj4vjbldccy"
   },
   "stable": {
    "version": [
@@ -87780,8 +88024,8 @@
     20210715,
     1213
    ],
-   "commit": "e8c22beb14aff6d5661337feb6cebd7af3a3d454",
-   "sha256": "09zp7896ndmksk7mywdwhrh4bq951vj5lqjls7ncihifwlgcxa7w"
+   "commit": "4b059ff6ce8cc2ca817247fcc251994bee2090e4",
+   "sha256": "0jn8drn49ab15a7j0584hihzyw66zyq5zv7wwbipnwwkqrd4cagk"
   },
   "stable": {
    "version": [
@@ -87945,11 +88189,11 @@
   "repo": "bbatsov/projectile",
   "unstable": {
    "version": [
-    20210905,
-    629
+    20210913,
+    1840
    ],
-   "commit": "6516a9ce574a9cd8903d0148fe06fa49f954972d",
-   "sha256": "0pgrpdgpx7c55csrznhydfpsx5mfi8dy2g7p5mkhz7xmrqqw9ipl"
+   "commit": "ca89722f947710221d18c1b8e27b2a5811da176e",
+   "sha256": "0jgnb88bfnsg40y0hawhzz9hz173sw4s7sd7hbq1pskwbcswadc9"
   },
   "stable": {
    "version": [
@@ -88352,11 +88596,11 @@
   "repo": "ProofGeneral/PG",
   "unstable": {
    "version": [
-    20210820,
-    2321
+    20210918,
+    2238
    ],
-   "commit": "51696277a4dc30acd61e9ebb400d99934955e450",
-   "sha256": "1y9bnylzml5ijczac210cs3fpy3qdx01c1wqghdvnr3a1p71w71r"
+   "commit": "38ae8fdf23f37af71b8a4f9717ba48c52653db63",
+   "sha256": "1x5d0rki2lsyg85srldwg34jaiq14l1nw58bab74n7xhp426pvyw"
   },
   "stable": {
    "version": [
@@ -88459,19 +88703,17 @@
     20200619,
     1742
    ],
-   "commit": "10d0faef6de038960ec825c003c85581800fba1c",
-   "sha256": "1lynx4vj7w8mlf9mbwz5gwxfvr6iqp99sj89zr88bz5vynl6l43j"
+   "commit": "b83d5919ce6d9e0a8cd0dcd5a9b95eeb7678bfd3",
+   "sha256": "1xp4qcphhkhys08l25w227q5cpcnlcqby03bph0n1jppgy2hb1my"
   },
   "stable": {
    "version": [
     3,
     18,
-    0,
-    -1,
-    2
+    0
    ],
-   "commit": "32461877b77f61ed8926b1f12641cbe7ea7af713",
-   "sha256": "0kyg8j3f94n2f2qfsgdijyqmaxp0hq9mzj9ss3dm5kg4skgdq8pk"
+   "commit": "89b14b1d16eba4d44af43256fc45b24a6a348557",
+   "sha256": "0nhjw4m4dm6wqwwsi0b18js5wbh3ibrpsq195g6mk9cx54fx097f"
   }
  },
  {
@@ -88614,15 +88856,15 @@
   "repo": "thierryvolpiatto/psession",
   "unstable": {
    "version": [
-    20210203,
-    828
+    20210921,
+    1158
    ],
    "deps": [
     "async",
     "cl-lib"
    ],
-   "commit": "ed53362af4dfc813505c30ca40227072df16fdfc",
-   "sha256": "0crq5ynhqi6lbq471nskcnjplyj6i80rxl3z00iyisc9184r7wwb"
+   "commit": "ae7ce9de253d1b3a8dba5fa4df2c42f8f5db5757",
+   "sha256": "0005iwl8f5qp09fvx5lir1mhxxaqn1zsgnfiwm59wik5z1jpxzpv"
   },
   "stable": {
    "version": [
@@ -88738,8 +88980,8 @@
   "repo": "fvdbeek/emacs-pubmed",
   "unstable": {
    "version": [
-    20200618,
-    2203
+    20210927,
+    1933
    ],
    "deps": [
     "deferred",
@@ -88747,13 +88989,14 @@
     "s",
     "unidecode"
    ],
-   "commit": "88aeb71ed4354af0b58354636ee6a9485887213d",
-   "sha256": "154lkpipi5wgcwx4j9w6h3zysciw7hblf03an2irr9xgdhs7xs7q"
+   "commit": "e1ac5433daf966cf7c5e9178b037191e1eb3e4bd",
+   "sha256": "0ylsn36zmrn8mds2z74vbyv7sd4699a4wicg4shrf2gd5bbsi72g"
   },
   "stable": {
    "version": [
     0,
-    5
+    5,
+    2
    ],
    "deps": [
     "deferred",
@@ -88761,8 +89004,8 @@
     "s",
     "unidecode"
    ],
-   "commit": "d781870e2f57e40110e07768289ab81d8554f122",
-   "sha256": "154lkpipi5wgcwx4j9w6h3zysciw7hblf03an2irr9xgdhs7xs7q"
+   "commit": "e1ac5433daf966cf7c5e9178b037191e1eb3e4bd",
+   "sha256": "0ylsn36zmrn8mds2z74vbyv7sd4699a4wicg4shrf2gd5bbsi72g"
   }
  },
  {
@@ -88872,11 +89115,11 @@
   "repo": "AmaiKinono/puni",
   "unstable": {
    "version": [
-    20210824,
-    1555
+    20210928,
+    703
    ],
-   "commit": "3a3272c881945f0dfb4467f7f053d0853f612186",
-   "sha256": "1m2z4sif8558qyjzp33kfbjr1laz3nh79qbpzbnykk0j73q5zb9z"
+   "commit": "a076d32f281d2984c6072461d034688c41eae3c1",
+   "sha256": "106qvdspwahyahd4my5wby02ffykbwb04ahlqcrbdapw6aflnv19"
   }
  },
  {
@@ -88946,11 +89189,11 @@
   "repo": "gnuvince/purp",
   "unstable": {
    "version": [
-    20190629,
-    1829
+    20210912,
+    1940
    ],
-   "commit": "f821a7c30452d970ccb0ee08b68d56603860e31d",
-   "sha256": "170k5xkbqr0dbwcwhy75k88qjlnkw6l2ipaqlbr1hdnw17vp2qy9"
+   "commit": "8d3510e1ed995b8323cd5205626ddde6386a76ca",
+   "sha256": "0b3xpiwrbwsc5fmh6k2kj1wxhp3xl4dablxwap07q0kcnp3q47d1"
   }
  },
  {
@@ -89330,8 +89573,8 @@
   "repo": "dwcoates/pygn-mode",
   "unstable": {
    "version": [
-    20210828,
-    1848
+    20210922,
+    1338
    ],
    "deps": [
     "ivy",
@@ -89340,8 +89583,8 @@
     "tree-sitter-langs",
     "uci-mode"
    ],
-   "commit": "bbc532a85b7a5555cbf1f0b4cd91214cf9fa6751",
-   "sha256": "01c52vl8ynlj6awlqja461q75hz9d87l84phgdfsfngs6grvayzf"
+   "commit": "fed7b84350aab3aba27b0fca2ee53e4094307f7b",
+   "sha256": "1spkxz5ryq4gjqi37d2ci099ww2y1jzk8qv5vl1rzqnhb663hxkr"
   },
   "stable": {
    "version": [
@@ -89536,17 +89779,17 @@
     20210411,
     1931
    ],
-   "commit": "97f7933d9838853cfff901db37545b9b8478296e",
-   "sha256": "1zjp3h8k6a16b03zn7k1s0lar83ps9ndqqsgbnsn06h29gfzl3h6"
+   "commit": "20304a6cfb0dedec8ca7878822b8db1fd3cc71cc",
+   "sha256": "023m59d9rq47dvv17w1bihjcvpq4shmjmk5s6wivc04gq7v5igrl"
   },
   "stable": {
    "version": [
     2,
-    10,
-    2
+    11,
+    1
    ],
-   "commit": "591a23adcfdd2fe20b8cfdb9e4e07772c8f454f8",
-   "sha256": "06xrv79ns4bsk819iqrhjcb36k925yl2zi93l6sv7r228y0y8jl6"
+   "commit": "d98e6e8adcdc5ebcd9c863f630e748cdba639b0a",
+   "sha256": "08kc9139v1sd0vhna0rqikyds0xq8hxv0j9707n2i1nbv2z6xhsv"
   }
  },
  {
@@ -89817,11 +90060,11 @@
   "repo": "python-mode-devs/python-mode",
   "unstable": {
    "version": [
-    20210809,
-    1849
+    20210928,
+    841
    ],
-   "commit": "f43ab088af83ec20c5a70acc3559980c94ed2910",
-   "sha256": "0bflpbjv5j9q15qhm9q0yaaw0sfncx3dw5najvsj2rhiw5i47xx3"
+   "commit": "479b4051c4c3e7b2e938064bb3e73af41ea94af3",
+   "sha256": "1029l2b2ijym7fhh5vmxwzjz1wa35xhcvvk61fz2cchparphza2d"
   },
   "stable": {
    "version": [
@@ -90025,6 +90268,29 @@
    "sha256": "1sncsvzjfgmhp4m8w5jd4y51k24n2jfpgvrkd64wlhhzbj3wb947"
   }
  },
+ {
+  "ename": "qrencode",
+  "commit": "f92852347c03b1e5c225c72a5df16fe5a1614c21",
+  "sha256": "031x3pl71dh9838l9k3w77xi730q2zvaq1k1ci7r8bq6nb7wjf12",
+  "fetcher": "github",
+  "repo": "ruediger/qrencode-el",
+  "unstable": {
+   "version": [
+    20210927,
+    2212
+   ],
+   "commit": "ccdc9366fe490f8bbdf7cab7d52d9daeb717a492",
+   "sha256": "0yjmrnb4srari7sz301k5rxmmwbnymw628ps8d3ipw6zvr9acviy"
+  },
+  "stable": {
+   "version": [
+    1,
+    0
+   ],
+   "commit": "1e99f16ff78720111009eccaad2d00603c41ae49",
+   "sha256": "0729846bybh23bpy4sqn19n6l3ahg9lpc7rw9sakcigdfny7109l"
+  }
+ },
  {
   "ename": "qt-pro-mode",
   "commit": "e9af710be77ccde8ffa5f22168d2c8a06b73dd6a",
@@ -90438,15 +90704,15 @@
   "repo": "greghendershott/racket-mode",
   "unstable": {
    "version": [
-    20210831,
-    2045
+    20210916,
+    1812
    ],
    "deps": [
     "faceup",
     "pos-tip"
    ],
-   "commit": "a879a8d67b062c9aa0c6e60602eedba80a2069c5",
-   "sha256": "1cf104yb8qbq6dwjk0kplz2snpb565mnpirjdsrhi0hrndd6ryh9"
+   "commit": "4dbf807eb640536467f737b7eaf0029749273789",
+   "sha256": "0mvsdy5v3fwjfmbq0jqhj0phbb83f7ai6ddx190dyjl7z2x854zp"
   }
  },
  {
@@ -90635,14 +90901,11 @@
   "repo": "Raku/raku-mode",
   "unstable": {
    "version": [
-    20210412,
-    2342
-   ],
-   "deps": [
-    "pkg-info"
+    20210927,
+    1227
    ],
-   "commit": "7496ad3a03bed613c259405ec8839ae02950fdb1",
-   "sha256": "002pkw4wx6l64c1apg6n1psq4ckp9129yj3xqkjp68ji5nz2l3bw"
+   "commit": "4ee9045eeb90f7831d7c0ee2e4adfcd957f712be",
+   "sha256": "0z8yclpb67x0k7x4ai13wvpc6w6s9z6kkib6a1lm4jpp4gyyraqw"
   },
   "stable": {
    "version": [
@@ -92397,8 +92660,8 @@
     20210816,
     200
    ],
-   "commit": "2b68b3ca543f1dfbebb43a44f20601c3947bd729",
-   "sha256": "0b8h93jac2rn0zpm50zmjdz0klhhvhyw1apgpngvzfvq4agx457s"
+   "commit": "68003b3f859724de621d0e5a8b0aae51ce708d1e",
+   "sha256": "1xqxrr2law67zm68gxylxrhivashzl8prq21kl01hs4a4q87slja"
   },
   "stable": {
    "version": [
@@ -92425,8 +92688,8 @@
     "deferred",
     "request"
    ],
-   "commit": "2b68b3ca543f1dfbebb43a44f20601c3947bd729",
-   "sha256": "0b8h93jac2rn0zpm50zmjdz0klhhvhyw1apgpngvzfvq4agx457s"
+   "commit": "68003b3f859724de621d0e5a8b0aae51ce708d1e",
+   "sha256": "1xqxrr2law67zm68gxylxrhivashzl8prq21kl01hs4a4q87slja"
   },
   "stable": {
    "version": [
@@ -92569,11 +92832,11 @@
   "repo": "pashky/restclient.el",
   "unstable": {
    "version": [
-    20210813,
-    841
+    20210923,
+    2234
    ],
-   "commit": "176d9cb6552f04d98c33e29fc673862bdf3bca03",
-   "sha256": "108znxclz80rgymx1kmw107afay6sr0042yfyy207b5ki36vghl1"
+   "commit": "94d2e8421fa14d0e3307d70e1d1e2db9d43b2f95",
+   "sha256": "0c9z6316pdi30w63a4zqn3b84ciqgxfi7mal6rd3micxg6qpv27c"
   }
  },
  {
@@ -92591,8 +92854,8 @@
     "helm",
     "restclient"
    ],
-   "commit": "176d9cb6552f04d98c33e29fc673862bdf3bca03",
-   "sha256": "108znxclz80rgymx1kmw107afay6sr0042yfyy207b5ki36vghl1"
+   "commit": "94d2e8421fa14d0e3307d70e1d1e2db9d43b2f95",
+   "sha256": "0c9z6316pdi30w63a4zqn3b84ciqgxfi7mal6rd3micxg6qpv27c"
   }
  },
  {
@@ -92677,8 +92940,8 @@
     "f",
     "s"
    ],
-   "commit": "eaf177324482d0eadf0e97a892a156c2d503f245",
-   "sha256": "18krcfbjvm9g67846dn3q7a2y4z3figirk3pvdsdb0fv425j11zr"
+   "commit": "ef244995476620a133da5f94a7a1f79aabe5aade",
+   "sha256": "1ki0f7kmg791nhqjyqbwl3vj370isw1bdxy7xpsqvywzdmvmr3np"
   },
   "stable": {
    "version": [
@@ -92845,15 +93108,15 @@
   "repo": "dajva/rg.el",
   "unstable": {
    "version": [
-    20210625,
-    939
+    20210912,
+    1227
    ],
    "deps": [
     "transient",
     "wgrep"
    ],
-   "commit": "0fa6d33d2f3123aecd0b0dbc5fa3d884edf10a92",
-   "sha256": "17f11znjyfnxs5y0zafcx9aa055wkw3igzk9gy0cipnyp42yb4v7"
+   "commit": "fa7293df75e1a3f2fb26add6bc96058000e6fbe3",
+   "sha256": "0a9xhfs1knxxqilpbpw3li8vipg248nqhpqq5d6sqqn7gfz4zmjb"
   },
   "stable": {
    "version": [
@@ -93225,11 +93488,11 @@
   "repo": "jgkamat/rmsbolt",
   "unstable": {
    "version": [
-    20210824,
-    110
+    20210920,
+    1617
    ],
-   "commit": "9b1a5abbdf461e6d4bfee50f71e3c85d00da1c0c",
-   "sha256": "1lmddhaabxq8kzyb54d944xwmdkcb9a6s4gi5wn3dp7sld7yvn4a"
+   "commit": "54bdd5090e0e3ae907d3f9075eb3a3fab0ba497a",
+   "sha256": "0i11kmqnbb201x9gmai279lni7csgq6isi1klpzch2c6y6pw01n0"
   }
  },
  {
@@ -93240,14 +93503,14 @@
   "repo": "dgutov/robe",
   "unstable": {
    "version": [
-    20210818,
-    2338
+    20210906,
+    2250
    ],
    "deps": [
     "inf-ruby"
    ],
-   "commit": "9e3805c5c7fadcba0da31a59985a8daeeb8a7b0d",
-   "sha256": "1bmp317cacl5hmmr5rm7jimxw4k0ggrz80c0vfygb5fx02s5jy0w"
+   "commit": "fd972e912d0c6c310acb2d057da1be1149937d0e",
+   "sha256": "015mciv5d9dap7h0gnjm93fr4jx46dsm1rkp84x8kflmw747g1yk"
   },
   "stable": {
    "version": [
@@ -93479,6 +93742,24 @@
    "sha256": "0hrn5n7aaymwimk511kjij44vqaxbmhly1gwmlmsrnbvvma7f2mp"
   }
  },
+ {
+  "ename": "rsync-mode",
+  "commit": "3571304cfc14998f72c39067dfbbe879721332d3",
+  "sha256": "10mqm2dmmpl9sz8r5x9qzipbbj8smk40iim2ai2xb9y11854i6wk",
+  "fetcher": "github",
+  "repo": "r-zip/rsync-mode",
+  "unstable": {
+   "version": [
+    20210911,
+    0
+   ],
+   "deps": [
+    "spinner"
+   ],
+   "commit": "2bc76aa8c2d82bb08ef70e23813a653d66bf3195",
+   "sha256": "0yy0d5pwy61ybrpblljk4z9qwyii0jcgxgv1y6sckai2qr5dia2x"
+  }
+ },
  {
   "ename": "rtags",
   "commit": "3dea16daf0d72188c8b4043534f0833fe9b04e07",
@@ -93490,8 +93771,8 @@
     20210313,
     1541
    ],
-   "commit": "3a057f127b931c683288f8731f05ba5e2aab4133",
-   "sha256": "1brf05grh0xdcjllaiixpjxmcg2j130gcrxkqm5v4ryb1w9fki7g"
+   "commit": "cdff9b47fc17710aad7815652490c3c620b5e792",
+   "sha256": "0mrb2dayd8ls56cjlp63315ai0ds09d4qsajgv5kks2gqqxbkrjb"
   },
   "stable": {
    "version": [
@@ -93516,8 +93797,8 @@
    "deps": [
     "rtags"
    ],
-   "commit": "3a057f127b931c683288f8731f05ba5e2aab4133",
-   "sha256": "1brf05grh0xdcjllaiixpjxmcg2j130gcrxkqm5v4ryb1w9fki7g"
+   "commit": "cdff9b47fc17710aad7815652490c3c620b5e792",
+   "sha256": "0mrb2dayd8ls56cjlp63315ai0ds09d4qsajgv5kks2gqqxbkrjb"
   },
   "stable": {
    "version": [
@@ -94503,8 +94784,8 @@
    "deps": [
     "cider"
    ],
-   "commit": "c813d94ee8d0a85dd33d0c5dbae832c24cf37e4f",
-   "sha256": "0r0c6h7nikb4181a06bs88sqnqa68jw2f550q2zz34khl7zpr2s6"
+   "commit": "614d44b4abb49d0cc3fdd40580d30b9d572d34b2",
+   "sha256": "03wh1kr9yhcagympbd7h3qgrs7qlycd68b0a6nswva48hdc4ay89"
   },
   "stable": {
    "version": [
@@ -94554,8 +94835,8 @@
     20200830,
     301
    ],
-   "commit": "f673cf6ab9d13e376d5c71230a693a6b88730e76",
-   "sha256": "0paflmwafmhk2lcsh74vixids7xkmgacnzn0pm1i7jhkp3a4mn1d"
+   "commit": "ea97f85951c162358d1fa95536d45df32895b440",
+   "sha256": "12qc3bqpw4h5mddv9n2pvjn9j0301mr730zbzqhnnc511i1mav4z"
   }
  },
  {
@@ -95144,8 +95425,8 @@
     "dash",
     "f"
    ],
-   "commit": "46eefd5b3f4a6f24b2f88c8aa18cce0abb32edb1",
-   "sha256": "0fi04v84gp74xr84sh7blbc5s93xxb6apsrdh8zlc9dvwkkh5gza"
+   "commit": "137c5791fb5a307192138a6d7c62340253bb4521",
+   "sha256": "0i6k8nlvacnpfq9cj42crs2h6iqgsfnkm73f8dhc8nn9lyz6chf4"
   },
   "stable": {
    "version": [
@@ -95622,11 +95903,11 @@
   "repo": "brannala/sequed",
   "unstable": {
    "version": [
-    20210417,
-    28
+    20210908,
+    651
    ],
-   "commit": "b28e20bf3e0ec7c56c705632e38ab842083d9c49",
-   "sha256": "09bw3kjr32z8hlhrczl8i3h4yavdcmfx6bk7qxsyhn1f0vmskh03"
+   "commit": "c78ef34da948576290978d876b776c21f8832136",
+   "sha256": "1g11hkh3n74f7asgxjpq8isbvghwd82n6rjpjzcvrrwmkrgkhxam"
   }
  },
  {
@@ -96442,11 +96723,11 @@
   "repo": "emacs-w3m/emacs-w3m",
   "unstable": {
    "version": [
-    20210825,
-    707
+    20210924,
+    445
    ],
-   "commit": "ef34cf7f806a726a53fcffa183280a325defbc54",
-   "sha256": "0mga7i1n0s4m2iqqyw7lg0qcdhcfvvfrg3rwqgds3ssmvf096lz6"
+   "commit": "690e394a9c401f4fc69506d700d959e675ac5b6c",
+   "sha256": "09j42178p7cnyw7f9r302aj4q2nvqmcyln15zza56nxfszcbwdnq"
   }
  },
  {
@@ -96521,8 +96802,8 @@
     20210715,
     1227
    ],
-   "commit": "28dc1d6faf21efbc49436b4458821a2d46e38ffe",
-   "sha256": "002vyik2nyqcvrf6d0qfbxc9bs95bc74crmyn9havlr50bw52wlc"
+   "commit": "83b9465a3081436df69afc03f9a4f1debdf57882",
+   "sha256": "1qy7ld64qcj4i8c0v6ddp88287gkm2rn6s696bwfgch7ddviya0q"
   },
   "stable": {
    "version": [
@@ -96895,11 +97176,11 @@
   "repo": "ideasman42/emacs-sidecar-locals",
   "unstable": {
    "version": [
-    20210829,
-    2323
+    20210907,
+    1213
    ],
-   "commit": "bc41cab4b1765e48096006465c95f62f66fcaf2b",
-   "sha256": "18i7c0knhl8gvwr1hhlnnfl08sh9h48f7vl31cw8jrx817kzgf2y"
+   "commit": "ea4f25355ca071c7dd2a636dc841008f4c6b622b",
+   "sha256": "0c6kr5a13x478h4jnkiwavp7jfdjdkp4mq2sgr9ac5a2y3fvra9w"
   }
  },
  {
@@ -97114,8 +97395,8 @@
    "deps": [
     "cl-lib"
    ],
-   "commit": "2281065d00ff8f78a03c1a66fc168fdb198f3d89",
-   "sha256": "19x12bw75sizc8b04i930zv5f5jypvmhw45frb0z79m7rw41pbs4"
+   "commit": "7eec13672c2b6d0226d56de8b8b1e12a1f78aa57",
+   "sha256": "03mxy2f4i8pjmb1d9s6llaa4pmzrsigxaf1srfdwzc8ccaj1qi5n"
   }
  },
  {
@@ -98978,26 +99259,26 @@
   "repo": "hlissner/emacs-solaire-mode",
   "unstable": {
    "version": [
-    20210711,
-    2145
+    20210927,
+    1622
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "030964f7c62696c8cfb29125df6e7649d2bf9aeb",
-   "sha256": "01c1lkr21y0cd6gixzd38mql89k70jn049jr0xhazgz16cnw1g7j"
+   "commit": "46408f4a105e216c3c2d88659b8b28601d37d80e",
+   "sha256": "0wq5ckwx3wv4c4l8f9hz3ak6v5wy4lg5yh8xlsgn1h1x6yf8afpp"
   },
   "stable": {
    "version": [
     2,
     0,
-    2
+    3
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "030964f7c62696c8cfb29125df6e7649d2bf9aeb",
-   "sha256": "01c1lkr21y0cd6gixzd38mql89k70jn049jr0xhazgz16cnw1g7j"
+   "commit": "46408f4a105e216c3c2d88659b8b28601d37d80e",
+   "sha256": "0wq5ckwx3wv4c4l8f9hz3ak6v5wy4lg5yh8xlsgn1h1x6yf8afpp"
   }
  },
  {
@@ -99093,20 +99374,20 @@
   "repo": "cstby/solo-jazz-emacs-theme",
   "unstable": {
    "version": [
-    20201106,
-    1640
+    20210924,
+    7
    ],
-   "commit": "3a2d1a0b404ba7c765526a1b76e0f1148ed8d0f2",
-   "sha256": "00fs6ylz29p7fsqvc7jgdbbsakkkvf27w3cxg0rlja87m7628khs"
+   "commit": "f7b9ff800cef2c17ecaad9556fca2bfd4b6cc13d",
+   "sha256": "109r3fsxl1m7cf95h264ncnz91dmlhq6i15lavvg4j7fj3rmh768"
   },
   "stable": {
    "version": [
     0,
-    6,
+    7,
     0
    ],
-   "commit": "16a943f8ea86e0dbf737a8c1e779b3002e6e140b",
-   "sha256": "0crfnpxh32lg2f3crv92j81ylc0h15hkhgbyg708wzlv2bjrxibh"
+   "commit": "82e9ab129d9c2949a4d91b81c2235295a8d83cd9",
+   "sha256": "0v3zhjx685ppngb01pd1p2iplafwvy9j60z1hgdrixdm2pji3f8d"
   }
  },
  {
@@ -99569,11 +99850,11 @@
   "repo": "nashamri/spacemacs-theme",
   "unstable": {
    "version": [
-    20210706,
-    1210
+    20210924,
+    1220
    ],
-   "commit": "dfe06629f8211ccd9933fc0d457019401ecbe594",
-   "sha256": "1apa6bp3lxs6jia37k079yd3qx79wclzh02bf66xpsqkwc2xg5fr"
+   "commit": "e5ed346b9c31f0b43eb359614efd9aa439e1d18d",
+   "sha256": "1d9554sbyg7y2a07dn2v4y8wms60kr1lpdgy4mq7wgm5kxzi8v85"
   }
  },
  {
@@ -99820,11 +100101,11 @@
   "repo": "ideasman42/emacs-spell-fu",
   "unstable": {
    "version": [
-    20210814,
-    748
+    20210927,
+    234
    ],
-   "commit": "10823ae58f88874aff2a6a35f2da75c8503e726e",
-   "sha256": "0s7d1fgjk6cc27y37qlqfcjrrpqa0fxagr92qxzcn0mp2lb7pnhc"
+   "commit": "e193c114c69f99ca23458597f16dcd421616fe35",
+   "sha256": "1zgidr6sh5rad494qcplfmfc7i3zvid50j7q7x44ibcisvprfkmd"
   }
  },
  {
@@ -100836,16 +101117,16 @@
     20200606,
     1308
    ],
-   "commit": "ed1651792509ddbd1e139a884d26e6cd818160cb",
-   "sha256": "1kk5f1i3dl86svvnl845ya2vgc0xhhfp1lgns2bl6glpf5qy8bxb"
+   "commit": "689689adb35f984f9fd833a6b92d4bf50ac565b3",
+   "sha256": "1iighf4kx2azakrqjf4s08nnsafzp6bh66d15qd68k5z1lkgljsl"
   },
   "stable": {
    "version": [
     1,
-    1
+    3
    ],
-   "commit": "68f949852ab7f0e8bb52c6a6fc2ece2a74ded824",
-   "sha256": "09d69q9m4k4pwhl2k5r7d7lqd4cj0qf22cys94zjkrsyw5gggd36"
+   "commit": "05900351a9ec7b774931a2a59c15c9f0b6d443f6",
+   "sha256": "0wa3ba7afnbb1h08n9xr0cqsg93rx0qd9jv8a34mmpp0lpijmjw6"
   }
  },
  {
@@ -100886,11 +101167,11 @@
   "repo": "motform/stimmung-themes",
   "unstable": {
    "version": [
-    20210610,
-    1256
+    20210920,
+    1345
    ],
-   "commit": "e69b7532ceb27126fb9516c9a8aff652b032088a",
-   "sha256": "1jcqcf34d55r1z786gpkj7jwap646izk498pn2dia7skiwwljx5b"
+   "commit": "caf1c099ee5da59c6686af99c36eb846ebb7a610",
+   "sha256": "112l5g5s71r8krbcx03xgm18v5lm3r4dz10a3qss27s2m6a1y8i5"
   }
  },
  {
@@ -100953,11 +101234,20 @@
   "repo": "fosskers/streak",
   "unstable": {
    "version": [
-    20210901,
-    1646
+    20210917,
+    4
    ],
-   "commit": "ac05a0d74ceaccff15f1f7128fbb976be53db549",
-   "sha256": "0wffyf382d2mgs4asfbljvlzz3sr1mrs0analkj1ywqblv0z8xhh"
+   "commit": "70e31b43cf7d1e1e390dc718702591cfc9ef5431",
+   "sha256": "0vpsr8ss2cr2q80g3db2rvjc1v4p64fqkl6247r6yp73x5iasadp"
+  },
+  "stable": {
+   "version": [
+    2,
+    1,
+    0
+   ],
+   "commit": "79058bac46f5c510a1d1dc007e4963a955a3621c",
+   "sha256": "0fcgxi1sk80w3rdb6rrhwc3p0pdrg5pd9c11qwymbd74ikz5w7q2"
   }
  },
  {
@@ -101034,20 +101324,20 @@
   "repo": "akicho8/string-inflection",
   "unstable": {
    "version": [
-    20210729,
-    658
+    20210918,
+    419
    ],
-   "commit": "73b9a35e80e09ba744f2c364db4291f2d6f0a17a",
-   "sha256": "0g4lm384380q03pdspqzv8rb2gppb77m354r0xzw71340w8xh3hd"
+   "commit": "fd7926ac17293e9124b31f706a4e8f38f6a9b855",
+   "sha256": "0wskrp3v5gi3b3s9471ijkdncnfd888qd50c72rv2p8846174paj"
   },
   "stable": {
    "version": [
     1,
     0,
-    14
+    16
    ],
-   "commit": "73b9a35e80e09ba744f2c364db4291f2d6f0a17a",
-   "sha256": "0g4lm384380q03pdspqzv8rb2gppb77m354r0xzw71340w8xh3hd"
+   "commit": "fd7926ac17293e9124b31f706a4e8f38f6a9b855",
+   "sha256": "0wskrp3v5gi3b3s9471ijkdncnfd888qd50c72rv2p8846174paj"
   }
  },
  {
@@ -101197,14 +101487,11 @@
   "repo": "brianc/jade-mode",
   "unstable": {
    "version": [
-    20150313,
-    1512
-   ],
-   "deps": [
-    "sws-mode"
+    20210908,
+    2121
    ],
-   "commit": "4dbde92542fc7ad61df38776980905a4721d642e",
-   "sha256": "0p6pfxbl98kkwa3lgx82h967w4p0wbd9s96gvs72d74ryan07ij1"
+   "commit": "111460b056838854e470a6383041a99f843b93ee",
+   "sha256": "1v6j0658dch5v0ddkkgw99194jlh28p5cjvkcp6cabwjb7s4pvim"
   },
   "stable": {
    "version": [
@@ -101341,14 +101628,14 @@
   "url": "https://git.sr.ht/~amk/subsonic.el",
   "unstable": {
    "version": [
-    20210902,
-    2047
+    20210909,
+    1003
    ],
    "deps": [
     "transient"
    ],
-   "commit": "5740a2b96c827c499f3ac506f98ec5f9ed31ea37",
-   "sha256": "0qr96a86zj6kipix6p831hj0nkcyj3kvaggyy2zsmvhx7wjavadf"
+   "commit": "a4eb0da98a3909d301a7c07ae2e64197f8db22a0",
+   "sha256": "1pwy3h7k8y8hwb2dhpcx22sc5qzyk22r6hvvs4yd2gyjd4lw77vi"
   },
   "stable": {
    "version": [
@@ -101904,26 +102191,26 @@
   "repo": "swift-emacs/swift-mode",
   "unstable": {
    "version": [
-    20210810,
-    757
+    20210925,
+    430
    ],
    "deps": [
     "seq"
    ],
-   "commit": "800efe2910e0a8517ac720c8bd0e0714fef142eb",
-   "sha256": "10b475axhqdqighfisnq505m2lk66bpcq1qgry0fd6iq4m8jkia6"
+   "commit": "4ec7c7328d0f09bf323c8be2db3be248bf30827a",
+   "sha256": "12sjfyy04ffm7pggd51xal89p4vkh3b9kppvx5vjpq7cx8dalkb0"
   },
   "stable": {
    "version": [
     8,
-    3,
+    4,
     0
    ],
    "deps": [
     "seq"
    ],
-   "commit": "1b47a09f1c0e15c543e0551e7f1e643f437e7711",
-   "sha256": "1f12rmsxzjz0ixrzvi37gj6kqkjp08mym0qvnxdmqiackagxp2rq"
+   "commit": "4ec7c7328d0f09bf323c8be2db3be248bf30827a",
+   "sha256": "12sjfyy04ffm7pggd51xal89p4vkh3b9kppvx5vjpq7cx8dalkb0"
   }
  },
  {
@@ -101988,14 +102275,14 @@
   "repo": "abo-abo/swiper",
   "unstable": {
    "version": [
-    20210521,
-    1319
+    20210919,
+    1221
    ],
    "deps": [
     "ivy"
    ],
-   "commit": "6a8e5611f32cf7cc77c2c6974dc2d3a18f32d5a5",
-   "sha256": "0mwrvcnpl7cr8ynhx8ilmlbjqmggxccwa6w8k15j5i640chl19xh"
+   "commit": "5f49149073be755212b3e32853eeb3f4d0f972e6",
+   "sha256": "0255rzzmqg6cq7qcaiffzn52yqfkzg2ibr8z9kljzgfzbarn337h"
   },
   "stable": {
    "version": [
@@ -102146,11 +102433,11 @@
   "repo": "brianc/jade-mode",
   "unstable": {
    "version": [
-    20150317,
-    1945
+    20210908,
+    2121
    ],
-   "commit": "4dbde92542fc7ad61df38776980905a4721d642e",
-   "sha256": "0p6pfxbl98kkwa3lgx82h967w4p0wbd9s96gvs72d74ryan07ij1"
+   "commit": "111460b056838854e470a6383041a99f843b93ee",
+   "sha256": "1v6j0658dch5v0ddkkgw99194jlh28p5cjvkcp6cabwjb7s4pvim"
   },
   "stable": {
    "version": [
@@ -102235,16 +102522,16 @@
   "repo": "bgwines/symbol-navigation-hydra",
   "unstable": {
    "version": [
-    20201223,
-    2054
+    20210928,
+    2346
    ],
    "deps": [
     "auto-highlight-symbol",
     "hydra",
     "multiple-cursors"
    ],
-   "commit": "ed65cd9c22550e59f723d7fc36ecc313aedc83da",
-   "sha256": "19a5l2g5j58rfyws78jdnfd4g3dbc5chhq59xps7kghbzm0nmvvv"
+   "commit": "ffffb0a73e85a3619bef01fc3fcacd144c031118",
+   "sha256": "1s0wwz37kggl8vsny4g0wq6m77kpivgbb59wbqzlyh44iym9f081"
   }
  },
  {
@@ -102325,8 +102612,8 @@
   "repo": "countvajhula/symex.el",
   "unstable": {
    "version": [
-    20210829,
-    2036
+    20210928,
+    1519
    ],
    "deps": [
     "evil",
@@ -102338,8 +102625,8 @@
     "seq",
     "undo-tree"
    ],
-   "commit": "cd80cfbff832b64de65fc4ecb50a53956dac760f",
-   "sha256": "1nh6fncm46lml9df9vlj3s21qxai43fgsvl3b8mzr7rp3c0f40l5"
+   "commit": "edb171e575c454b77bd7e0842236ba5f095d8c30",
+   "sha256": "1jgq0k8id3df6qbgxxxgffv5237f5rz85ckcd50yhdmzpa2ss5wr"
   },
   "stable": {
    "version": [
@@ -102572,16 +102859,16 @@
   "repo": "vapniks/syslog-mode",
   "unstable": {
    "version": [
-    20210906,
-    1438
+    20210910,
+    1952
    ],
    "deps": [
     "hide-lines",
     "hsluv",
     "ov"
    ],
-   "commit": "f0d25da654d0666c6084fcb0d075326e13ec06c0",
-   "sha256": "1baa9n85vq77xha89j09n32zmwppgrwxg3z30vrbbjqaiwlb6nr3"
+   "commit": "072664784dae41a573a9de8d178bf577b7526b82",
+   "sha256": "04ddpn6il6mh1f992x3fxl6yljryghi51q4845lx08cbc74wnfz0"
   },
   "stable": {
    "version": [
@@ -103202,15 +103489,15 @@
   "repo": "zevlg/telega.el",
   "unstable": {
    "version": [
-    20210903,
-    2313
+    20210924,
+    1550
    ],
    "deps": [
     "rainbow-identifiers",
     "visual-fill-column"
    ],
-   "commit": "5450160db7ab7661ec2519d53bb26429ea90a1fe",
-   "sha256": "1yzqlnw1vmbk2dn790ljirp253k4h5j12r0pm2zpp4iachl1z2kw"
+   "commit": "5cb57beb4caea2c50418808aff35f6632eb73847",
+   "sha256": "0h53ni59xm9qbhyl2fr9vmwnw6xk8aic9jcybn8jsfdxax46s3mm"
   },
   "stable": {
    "version": [
@@ -103305,14 +103592,14 @@
   "repo": "lassik/emacs-teletext-yle",
   "unstable": {
    "version": [
-    20201019,
-    756
+    20210927,
+    825
    ],
    "deps": [
     "teletext"
    ],
-   "commit": "c5ba744191eb35b6877863b31bc00e6e9a264927",
-   "sha256": "11rck07k0fz1rflzwb8b9h7kc7xsgq6q8nhxfnb0pswd58dnrxiv"
+   "commit": "9c8f4b503923c4ec688e2dcc9dff62d71bc55933",
+   "sha256": "0j0qd75nz0b97pg7x58cf6cxanmwkbyam6raq6zwdlvllwmsq6qd"
   }
  },
  {
@@ -103801,11 +104088,11 @@
   "repo": "TxGVNN/terraform-doc",
   "unstable": {
    "version": [
-    20210514,
-    737
+    20210927,
+    416
    ],
-   "commit": "5d35efbf2c1619d9385ef00ed74e9de1ea7cf32d",
-   "sha256": "11df5606hiqgglxi6xrrljwh70h2wgkib447ggvs2r3f2jayilr4"
+   "commit": "16ee53bdfd15498434100db8976efa0884d9644a",
+   "sha256": "09529irjqzasma0f7is7a7ralmmwj0rpdmjn60bkny62cr5x8j7x"
   },
   "stable": {
    "version": [
@@ -103994,11 +104281,11 @@
   "repo": "juba/textile-mode",
   "unstable": {
    "version": [
-    20170304,
-    1716
+    20210912,
+    906
    ],
-   "commit": "c37aaab809503df008209390e31e19abf4e23630",
-   "sha256": "16543im5iymc5hfcix1lglbvpq4v0441vb7sk58nbnffqba83yzy"
+   "commit": "a49d9bf42166584cca395a92311e9d0a199efc46",
+   "sha256": "0b7vbqy2ryp5c0jz7gb5ddpa3mlqmkd7jlf94hdb0d0ffapspqsv"
   }
  },
  {
@@ -104293,18 +104580,18 @@
     20200212,
     1903
    ],
-   "commit": "3569010b61baefb4324d4b28f1ae60799283a4b5",
-   "sha256": "10y5h8qfcbgxnihnm61ab9xs74128jni5gha9k3m7afa5wg8j84b"
+   "commit": "8d2ff653bb2e73769141402bc6cabe79b5e68a65",
+   "sha256": "1jw3rpj4nfwmabfab5qqjv02gp2qf4lljhby9x215w97mwl8jd3i"
   },
   "stable": {
    "version": [
     2021,
-    8,
-    30,
+    9,
+    27,
     0
    ],
-   "commit": "9dabbd58640cfe95ddb7f30d497693f4ba6d9f01",
-   "sha256": "0mw7vhs78m0zk7mz8icd6zr4bzsjn82jcdgrb13bw76xw6i88161"
+   "commit": "5bb1655b47d8510f1ba9362fccd56e834d6a14dc",
+   "sha256": "15cl4x2i04qbnjvd1z1x4sqrrd2z7vk13r9yqqhnalm5pfz3bqky"
   }
  },
  {
@@ -104360,8 +104647,8 @@
    "deps": [
     "haskell-mode"
    ],
-   "commit": "638a1079a0ba8cd757bc74f99a58d5724b3314f5",
-   "sha256": "1ki0i9f1fvvhkac1ivd7smg5c3vnbdrfyxr6v9q4fms4mczj4jc9"
+   "commit": "7d282b3e82cc1dff07a97047f1e10ab764087b2b",
+   "sha256": "04qm39gn3xicyrxz797ia9rh988bqcqki0dhn7q4rkyak6diskjd"
   },
   "stable": {
    "version": [
@@ -104394,8 +104681,8 @@
     "s",
     "typescript-mode"
    ],
-   "commit": "1e376e3e9798206ea3e42a5c037a7c00aa64ee00",
-   "sha256": "1g5q70j55qbvsl5ix9hsbmf5xllph1ch27miln7j3y5mi56k0lq9"
+   "commit": "296c0e0e3a134c35df468fe870a877b35dcca3c6",
+   "sha256": "0sxjwdczlrbsqjbxsim89c7p9inwzvxxk67i9q57lpn45lzz4mrc"
   },
   "stable": {
    "version": [
@@ -104422,11 +104709,11 @@
   "repo": "emiliotorres/tikz",
   "unstable": {
    "version": [
-    20200728,
-    913
+    20210927,
+    1704
    ],
-   "commit": "f1495516657da6dc2296ffb6c38a3bb4acf118ad",
-   "sha256": "0w9xff7y6zhb28b1cfbbam9gy7dp11i96yb4rn4lj8h2yry89293"
+   "commit": "f9ea0793affa34be29e1861bfa559fd248b7d22e",
+   "sha256": "03jcj6vkb8i7jqfwyiix5achq5bgwvjz97w2pwr46v3hbrf4r62q"
   }
  },
  {
@@ -104609,19 +104896,19 @@
   "repo": "aimebertrand/timu-spacegrey-theme",
   "unstable": {
    "version": [
-    20210828,
-    2241
+    20210925,
+    1118
    ],
-   "commit": "07fa0c6287612693a4d9b571d6a9a72e498e41c2",
-   "sha256": "0fswhfn0qjpb94dlbl3rivgkbz3vdly4hk5hgl017zgj3nfb06vn"
+   "commit": "ed7f90d74d87e629dded6bfe0de2d04a856c5d61",
+   "sha256": "0lfj2ncygp7fzxcw1kswh75zhx5cdkdyrpd7ms4dfk8j8h7ra09j"
   },
   "stable": {
    "version": [
     1,
-    5
+    6
    ],
-   "commit": "f3243f0d27988eb4c29215dbe07d35f37031114f",
-   "sha256": "0wpam6kjg53j00g4k4ar0zhf0v0nbpp00klk0cbpv06yr4lvswpc"
+   "commit": "acb033ab8e3f4ab7899daa7a7fc0d67187b0554e",
+   "sha256": "0lfj2ncygp7fzxcw1kswh75zhx5cdkdyrpd7ms4dfk8j8h7ra09j"
   }
  },
  {
@@ -104728,14 +105015,11 @@
   "repo": "kuanyui/tldr.el",
   "unstable": {
    "version": [
-    20200330,
-    1025
-   ],
-   "deps": [
-    "request"
+    20210921,
+    1715
    ],
-   "commit": "d59405bd72f3379417b9e73f06e8848b43cb021d",
-   "sha256": "19yb4cxcaif73yvf62d4891l5rvp8ynhxl0f2wc9lvssg0lpx5y0"
+   "commit": "d3fd2a809a266c005915026799121c78e8b358f0",
+   "sha256": "0jbyz1anxq2ql8351v97dw9l70akys7mvh5m8q35nska2sgbzkax"
   }
  },
  {
@@ -104819,16 +105103,16 @@
   "repo": "abrochard/emacs-todoist",
   "unstable": {
    "version": [
-    20210905,
-    2024
+    20210922,
+    2254
    ],
    "deps": [
     "dash",
     "org",
     "transient"
    ],
-   "commit": "cd934e50d6a226c8718957877aedc4d2d947ac59",
-   "sha256": "12v9alrkvzwihkldn2wbn3xc3yc408kmp155j9pn9vjy53fypvg1"
+   "commit": "3662c323f02e89d48c206103b43a185b930220e7",
+   "sha256": "02wwsaj7vc5vs8xij6kzgqqdwigy0qcvridbp8zsjmhy2rgq4w3w"
   }
  },
  {
@@ -105381,11 +105665,11 @@
   "repo": "magit/transient",
   "unstable": {
    "version": [
-    20210819,
-    2118
+    20210920,
+    1038
    ],
-   "commit": "65f4eac82c564204d20df0a606dc2fcaa72cc41e",
-   "sha256": "1avxr5xdx8awzj63r97a505xd32d49qwjszbjzd0yfs3i5y243li"
+   "commit": "7c67773735dea5a0c41ad8afb69fdafb62c46c7c",
+   "sha256": "098pfyrkpkj3dqh5pq6dzgphpnh2m7jw5yxxc07f3aqip8nkh3b9"
   },
   "stable": {
    "version": [
@@ -105514,8 +105798,8 @@
     20200910,
     1636
    ],
-   "commit": "d2651b913a6ec615e6285712833566a79dca7247",
-   "sha256": "0pw401npbahlii6x37c6mi66ghd16mv04d6y0d1nirflvg4nfl8a"
+   "commit": "a31c7aae9d48edfcd10ccefc7b513214d6ddfb29",
+   "sha256": "0c7q250bkhjrqb8nzbciggngywbh5rkvbpzay8pcqnb04phxxvax"
   },
   "stable": {
    "version": [
@@ -105622,32 +105906,31 @@
  },
  {
   "ename": "tree-sitter",
-  "commit": "315cccbfb1a9aadb546a5b62de5c3b681108ba6c",
-  "sha256": "1y7y8qrzc4nr31rh9gi8y3qpgb33jfl8aj8lmbagw5b7pc3v5f11",
+  "commit": "cb5169a41c3284f1fe1887cd2d32f9e98e34fbe0",
+  "sha256": "1n08rsf1cmxsrpld9j78a8smzckcpg006za93h464gfqls4y2kl2",
   "fetcher": "github",
   "repo": "emacs-tree-sitter/elisp-tree-sitter",
   "unstable": {
    "version": [
-    20210904,
-    216
+    20210912,
+    1211
    ],
    "deps": [
     "tsc"
    ],
-   "commit": "dbab35d5fc2fd5cb6ba08f31478446706e65282f",
-   "sha256": "0jv31399968ig4yys4jvkjzpkj1kszskil9aiba6hc0p6sips91f"
+   "commit": "2acca5c8d2e3dc66d4d0a99831b33140b5a5f973",
+   "sha256": "00qlrjh3my8w96lvxx3bfx8pshr58irzmrnvr8qrkwzyv3hs0rbl"
   },
   "stable": {
    "version": [
     0,
-    15,
-    1
+    15
    ],
    "deps": [
     "tsc"
    ],
-   "commit": "3a600d769bd5da95bf46bec58893934370c6c04f",
-   "sha256": "15y0wjnck8rbfhl0xrl71ci7clbcp11lhqil5l8ykprsdjv0c2as"
+   "commit": "2acca5c8d2e3dc66d4d0a99831b33140b5a5f973",
+   "sha256": "00qlrjh3my8w96lvxx3bfx8pshr58irzmrnvr8qrkwzyv3hs0rbl"
   }
  },
  {
@@ -105683,32 +105966,31 @@
  },
  {
   "ename": "tree-sitter-langs",
-  "commit": "4163e6e43626c5149be06b95ec2e6de55acb85cc",
-  "sha256": "1bkjd5h817dw5zkbfb1dn4yg6cy29m9g0d650ap5ldi2y605zz5v",
+  "commit": "cb5169a41c3284f1fe1887cd2d32f9e98e34fbe0",
+  "sha256": "0dqz421vwbgmp83nib9jigwi0rayb9hqsralwhj0139w6jkvxmmb",
   "fetcher": "github",
   "repo": "emacs-tree-sitter/tree-sitter-langs",
   "unstable": {
    "version": [
-    20210831,
-    1555
+    20210918,
+    1621
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "ef42920bb573b40e64b35e43968dac355f87e959",
-   "sha256": "03257nqxz11g4qivmq2h7gs98ssrmpvdyaghrfxpaizagbk7clmd"
+   "commit": "2b845a70080c0edd66f13200b9dc8d6d0c3f42ce",
+   "sha256": "0w3jzy4n445nrbcj7i46nbg7jk81gjqjs6zahsjnal8dhyjqaymi"
   },
   "stable": {
    "version": [
     0,
-    10,
-    4
+    10
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "95c8d2869926014351ffb932ad6749f5dfaff033",
-   "sha256": "19rjnqsx7xi4g5dj32nb4x7xlxmbhagrm652khfn1chlwd7z94la"
+   "commit": "28e98d52e8516d73cce76e7ce5c6294a9728bb56",
+   "sha256": "1zy1wjw6ixpl5mw8f3drp47w256xbbzgxrgs2kpgj0w7wif10yjc"
   }
  },
  {
@@ -105755,8 +106037,8 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20210906,
-    1653
+    20210927,
+    1735
    ],
    "deps": [
     "ace-window",
@@ -105768,26 +106050,26 @@
     "pfuture",
     "s"
    ],
-   "commit": "90088cee342fe3418b4b6435094e51ff78f37efc",
-   "sha256": "09h9ryxb840nbw6ph8wiak4ila5h5whm5sh1fj56fzh164vp7ih4"
+   "commit": "747c51fc22475f1576c79c417b09f29503cc8c27",
+   "sha256": "14vvil3056vnw6lppc0a77vi20hpysjq7cz881j9v60lvl6ym30j"
   },
   "stable": {
    "version": [
     2,
-    8
+    9
    ],
    "deps": [
     "ace-window",
+    "cfrs",
     "cl-lib",
     "dash",
-    "f",
     "ht",
     "hydra",
     "pfuture",
     "s"
    ],
-   "commit": "16b0819c6f27f45fe0495a29eeff5f01bd765b04",
-   "sha256": "0m083g3pg0n4ymi1w0jx34awr7cqbm4r561adij9kklblxsz7sc2"
+   "commit": "8a726dc2047163ba6fcb1cb9fde3fe9238021362",
+   "sha256": "141mgd742grvs94mnr62w1fiwmlhkq8b2131dh4mqrdjgcrd1kl8"
   }
  },
  {
@@ -105805,8 +106087,20 @@
     "all-the-icons",
     "treemacs"
    ],
-   "commit": "90088cee342fe3418b4b6435094e51ff78f37efc",
-   "sha256": "09h9ryxb840nbw6ph8wiak4ila5h5whm5sh1fj56fzh164vp7ih4"
+   "commit": "747c51fc22475f1576c79c417b09f29503cc8c27",
+   "sha256": "14vvil3056vnw6lppc0a77vi20hpysjq7cz881j9v60lvl6ym30j"
+  },
+  "stable": {
+   "version": [
+    2,
+    9
+   ],
+   "deps": [
+    "all-the-icons",
+    "treemacs"
+   ],
+   "commit": "8a726dc2047163ba6fcb1cb9fde3fe9238021362",
+   "sha256": "141mgd742grvs94mnr62w1fiwmlhkq8b2131dh4mqrdjgcrd1kl8"
   }
  },
  {
@@ -105817,27 +106111,27 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20210821,
-    1041
+    20210927,
+    1735
    ],
    "deps": [
     "evil",
     "treemacs"
    ],
-   "commit": "90088cee342fe3418b4b6435094e51ff78f37efc",
-   "sha256": "09h9ryxb840nbw6ph8wiak4ila5h5whm5sh1fj56fzh164vp7ih4"
+   "commit": "747c51fc22475f1576c79c417b09f29503cc8c27",
+   "sha256": "14vvil3056vnw6lppc0a77vi20hpysjq7cz881j9v60lvl6ym30j"
   },
   "stable": {
    "version": [
     2,
-    8
+    9
    ],
    "deps": [
     "evil",
     "treemacs"
    ],
-   "commit": "16b0819c6f27f45fe0495a29eeff5f01bd765b04",
-   "sha256": "0m083g3pg0n4ymi1w0jx34awr7cqbm4r561adij9kklblxsz7sc2"
+   "commit": "8a726dc2047163ba6fcb1cb9fde3fe9238021362",
+   "sha256": "141mgd742grvs94mnr62w1fiwmlhkq8b2131dh4mqrdjgcrd1kl8"
   }
  },
  {
@@ -105854,20 +106148,19 @@
    "deps": [
     "treemacs"
    ],
-   "commit": "90088cee342fe3418b4b6435094e51ff78f37efc",
-   "sha256": "09h9ryxb840nbw6ph8wiak4ila5h5whm5sh1fj56fzh164vp7ih4"
+   "commit": "747c51fc22475f1576c79c417b09f29503cc8c27",
+   "sha256": "14vvil3056vnw6lppc0a77vi20hpysjq7cz881j9v60lvl6ym30j"
   },
   "stable": {
    "version": [
     2,
-    8
+    9
    ],
    "deps": [
-    "cl-lib",
     "treemacs"
    ],
-   "commit": "16b0819c6f27f45fe0495a29eeff5f01bd765b04",
-   "sha256": "0m083g3pg0n4ymi1w0jx34awr7cqbm4r561adij9kklblxsz7sc2"
+   "commit": "8a726dc2047163ba6fcb1cb9fde3fe9238021362",
+   "sha256": "141mgd742grvs94mnr62w1fiwmlhkq8b2131dh4mqrdjgcrd1kl8"
   }
  },
  {
@@ -105886,21 +106179,21 @@
     "pfuture",
     "treemacs"
    ],
-   "commit": "90088cee342fe3418b4b6435094e51ff78f37efc",
-   "sha256": "09h9ryxb840nbw6ph8wiak4ila5h5whm5sh1fj56fzh164vp7ih4"
+   "commit": "747c51fc22475f1576c79c417b09f29503cc8c27",
+   "sha256": "14vvil3056vnw6lppc0a77vi20hpysjq7cz881j9v60lvl6ym30j"
   },
   "stable": {
    "version": [
     2,
-    8
+    9
    ],
    "deps": [
     "magit",
     "pfuture",
     "treemacs"
    ],
-   "commit": "16b0819c6f27f45fe0495a29eeff5f01bd765b04",
-   "sha256": "0m083g3pg0n4ymi1w0jx34awr7cqbm4r561adij9kklblxsz7sc2"
+   "commit": "8a726dc2047163ba6fcb1cb9fde3fe9238021362",
+   "sha256": "141mgd742grvs94mnr62w1fiwmlhkq8b2131dh4mqrdjgcrd1kl8"
   }
  },
  {
@@ -105919,21 +106212,21 @@
     "persp-mode",
     "treemacs"
    ],
-   "commit": "90088cee342fe3418b4b6435094e51ff78f37efc",
-   "sha256": "09h9ryxb840nbw6ph8wiak4ila5h5whm5sh1fj56fzh164vp7ih4"
+   "commit": "747c51fc22475f1576c79c417b09f29503cc8c27",
+   "sha256": "14vvil3056vnw6lppc0a77vi20hpysjq7cz881j9v60lvl6ym30j"
   },
   "stable": {
    "version": [
     2,
-    8
+    9
    ],
    "deps": [
     "dash",
     "persp-mode",
     "treemacs"
    ],
-   "commit": "16b0819c6f27f45fe0495a29eeff5f01bd765b04",
-   "sha256": "0m083g3pg0n4ymi1w0jx34awr7cqbm4r561adij9kklblxsz7sc2"
+   "commit": "8a726dc2047163ba6fcb1cb9fde3fe9238021362",
+   "sha256": "141mgd742grvs94mnr62w1fiwmlhkq8b2131dh4mqrdjgcrd1kl8"
   }
  },
  {
@@ -105952,8 +106245,21 @@
     "perspective",
     "treemacs"
    ],
-   "commit": "90088cee342fe3418b4b6435094e51ff78f37efc",
-   "sha256": "09h9ryxb840nbw6ph8wiak4ila5h5whm5sh1fj56fzh164vp7ih4"
+   "commit": "747c51fc22475f1576c79c417b09f29503cc8c27",
+   "sha256": "14vvil3056vnw6lppc0a77vi20hpysjq7cz881j9v60lvl6ym30j"
+  },
+  "stable": {
+   "version": [
+    2,
+    9
+   ],
+   "deps": [
+    "dash",
+    "perspective",
+    "treemacs"
+   ],
+   "commit": "8a726dc2047163ba6fcb1cb9fde3fe9238021362",
+   "sha256": "141mgd742grvs94mnr62w1fiwmlhkq8b2131dh4mqrdjgcrd1kl8"
   }
  },
  {
@@ -105971,20 +106277,20 @@
     "projectile",
     "treemacs"
    ],
-   "commit": "90088cee342fe3418b4b6435094e51ff78f37efc",
-   "sha256": "09h9ryxb840nbw6ph8wiak4ila5h5whm5sh1fj56fzh164vp7ih4"
+   "commit": "747c51fc22475f1576c79c417b09f29503cc8c27",
+   "sha256": "14vvil3056vnw6lppc0a77vi20hpysjq7cz881j9v60lvl6ym30j"
   },
   "stable": {
    "version": [
     2,
-    8
+    9
    ],
    "deps": [
     "projectile",
     "treemacs"
    ],
-   "commit": "16b0819c6f27f45fe0495a29eeff5f01bd765b04",
-   "sha256": "0m083g3pg0n4ymi1w0jx34awr7cqbm4r561adij9kklblxsz7sc2"
+   "commit": "8a726dc2047163ba6fcb1cb9fde3fe9238021362",
+   "sha256": "141mgd742grvs94mnr62w1fiwmlhkq8b2131dh4mqrdjgcrd1kl8"
   }
  },
  {
@@ -106221,26 +106527,25 @@
  },
  {
   "ename": "tsc",
-  "commit": "c44eceafdfe3dd4a98010a8dcac2e9e3ddaeae4c",
-  "sha256": "1gwavabszakqvvyw8yrr17dng7k9w27g8dsaf5zwihp8j46wim27",
+  "commit": "cb5169a41c3284f1fe1887cd2d32f9e98e34fbe0",
+  "sha256": "0di9v57sn2b6dvgf7id409drk9ir65brv2mdigk54gra8801fk64",
   "fetcher": "github",
   "repo": "emacs-tree-sitter/elisp-tree-sitter",
   "unstable": {
    "version": [
-    20210825,
-    1402
+    20210912,
+    1211
    ],
-   "commit": "dbab35d5fc2fd5cb6ba08f31478446706e65282f",
-   "sha256": "0jv31399968ig4yys4jvkjzpkj1kszskil9aiba6hc0p6sips91f"
+   "commit": "2acca5c8d2e3dc66d4d0a99831b33140b5a5f973",
+   "sha256": "00qlrjh3my8w96lvxx3bfx8pshr58irzmrnvr8qrkwzyv3hs0rbl"
   },
   "stable": {
    "version": [
     0,
-    15,
-    1
+    15
    ],
-   "commit": "3a600d769bd5da95bf46bec58893934370c6c04f",
-   "sha256": "15y0wjnck8rbfhl0xrl71ci7clbcp11lhqil5l8ykprsdjv0c2as"
+   "commit": "2acca5c8d2e3dc66d4d0a99831b33140b5a5f973",
+   "sha256": "00qlrjh3my8w96lvxx3bfx8pshr58irzmrnvr8qrkwzyv3hs0rbl"
   }
  },
  {
@@ -106310,14 +106615,14 @@
   "repo": "ocaml/tuareg",
   "unstable": {
    "version": [
-    20210904,
-    917
+    20210913,
+    1031
    ],
    "deps": [
     "caml"
    ],
-   "commit": "eb0bff8d7bdf229322aa28ff0a8f44ba5e162202",
-   "sha256": "1y2dpc2hndqwk8gc6lp6f1c4px3kak514hk120sjxpb3133g3ivf"
+   "commit": "00faf47a7c65e4cdcf040f38add1c6a08cd2ee2f",
+   "sha256": "1rjz11q9ww5bvmfp2jri0nlrv9aiw7qzl80wlkmkcv7lv3qmvblb"
   },
   "stable": {
    "version": [
@@ -106574,11 +106879,11 @@
   "repo": "emacs-typescript/typescript.el",
   "unstable": {
    "version": [
-    20210830,
-    1858
+    20210921,
+    1849
    ],
-   "commit": "2a58631230fe2d176352af262a0efdecc21f90ac",
-   "sha256": "0fjgw71sgyrygzk9s6hfrqky06lqfwzz75bjxkxhb7yl5mdj8ccv"
+   "commit": "c9b22f5f338c4efa138a79d551c4cc4a9e9e7826",
+   "sha256": "0gvh52ms1kg8bjdgnq94fhnvg0h75vp5b97h9g2gcc6kys0r3qbj"
   },
   "stable": {
    "version": [
@@ -106824,6 +107129,36 @@
    "sha256": "15nspdkjwbvxbqxlhmpsbhdf1zij9zd2z2xxhkmvdyjy89w0hyzp"
   }
  },
+ {
+  "ename": "ue",
+  "commit": "dc9ec7c99477746b1bddc97231a8f5ee37322d11",
+  "sha256": "0ig2zapbd5iw3nd6rmxy2dnn1wq3ipf54rygwz28z5l3fs6wr0fr",
+  "fetcher": "gitlab",
+  "repo": "unrealemacs/ue.el",
+  "unstable": {
+   "version": [
+    20210928,
+    1227
+   ],
+   "deps": [
+    "projectile"
+   ],
+   "commit": "c34ffb97e2c082b4608d387f3e51e85a716a00dc",
+   "sha256": "0m7nm3icl8x17bci1269dv1j5sp7nljyamjr3nb47iqcb18plilz"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    6
+   ],
+   "deps": [
+    "projectile"
+   ],
+   "commit": "c34ffb97e2c082b4608d387f3e51e85a716a00dc",
+   "sha256": "0m7nm3icl8x17bci1269dv1j5sp7nljyamjr3nb47iqcb18plilz"
+  }
+ },
  {
   "ename": "uimage",
   "commit": "346cb25abdfdd539d121a9f34bce75b2fc5a16be",
@@ -106969,8 +107304,8 @@
     20200719,
     618
    ],
-   "commit": "741ab716ada8e71a94a9dae3daa4236298d29bd7",
-   "sha256": "1ibjwmvx4p7kchxlnfpqxj4p3k99nwxwhzk4m2b1yyswpiad2k0z"
+   "commit": "fa821425572cc75fbc7b990c800d4659dd893a4e",
+   "sha256": "0k9b5lv9nkfjk8r1kmcal7b4jsgiglpgfwzhfczc61lj4q9i9zq7"
   },
   "stable": {
    "version": [
@@ -107091,8 +107426,8 @@
     20210106,
     220
    ],
-   "commit": "eef1614c79eb259cb782437a25680246793a924d",
-   "sha256": "0vx0sv8595lbx8x23ly3dg6zb73skp4cxi8l6m2h4l4v8fs6r0fl"
+   "commit": "3bd4c8d3df15fb54a79f97e26177819fc0ebf877",
+   "sha256": "1dwy1pcvsqdxi7zrfgh3k9g2h9dnc3yyaqabmin5h3abs6mivb7v"
   },
   "stable": {
    "version": [
@@ -107234,8 +107569,8 @@
     "persistent-soft",
     "ucs-utils"
    ],
-   "commit": "e3942fe40b418bfb2dc4e73633e09195437fef01",
-   "sha256": "1vyldpmbi92yqzj0v7wbxma86f3cla0jhxbmq8jzl94pqy6q98jc"
+   "commit": "47f2397ade28eba621baa865fd69e4efb71407a5",
+   "sha256": "1c9byhlkzjvijhl7izwxfp4z6dwism4np4m8705i23ccrpf039jw"
   },
   "stable": {
    "version": [
@@ -107892,8 +108227,8 @@
    "deps": [
     "s"
    ],
-   "commit": "aa6e271e8efc3a93caaaa740245d126d24e778ab",
-   "sha256": "0a8qb7wyi5pkg7g0x7imzzxryz55dr8msiila9j9skq6jlmn84hl"
+   "commit": "c9d72f638367e58631099c39ed4851eed5622a1e",
+   "sha256": "1f9g3g7p32iq8i48v26v95i8ryn7v8w68lv57lrm1c8x5r9cyw56"
   },
   "stable": {
    "version": [
@@ -108250,11 +108585,11 @@
   "repo": "venks1/emacs-fossil",
   "unstable": {
    "version": [
-    20210124,
-    812
+    20210928,
+    737
    ],
-   "commit": "5d66231e25f34aaedb4befa0fcd80a9c30d7e607",
-   "sha256": "01r8j7a8b3icfgyxpgxh3pimzwig0xbhmggahzllgn96w5fafgpv"
+   "commit": "7815c30d739a01e1100961abb3f2b93e0ea9920f",
+   "sha256": "0j33cmnl9ka2r7ahf84dkj6y2lf8m455986y7rms1d62ih9fq6ds"
   }
  },
  {
@@ -108434,16 +108769,16 @@
   "repo": "justbur/emacs-vdiff-magit",
   "unstable": {
    "version": [
-    20210614,
-    1630
+    20210908,
+    135
    ],
    "deps": [
     "magit",
     "transient",
     "vdiff"
    ],
-   "commit": "fa62a260411387702dd4cc4791075c737519001f",
-   "sha256": "04n47g3ffnh3bjq5575b6l046cpy7dixksfjy8pzsgh9ah1h37lz"
+   "commit": "d3a39c3f8cb7ad9a6a769ce45f633b613b067490",
+   "sha256": "0ci5zsmd4r7z8h7g19ddd29y09lja0ikkm9rp8d2whxi9fz37dha"
   },
   "stable": {
    "version": [
@@ -109025,11 +109360,11 @@
   "repo": "thanhvg/emacs-virtual-comment",
   "unstable": {
    "version": [
-    20210210,
-    255
+    20210928,
+    758
    ],
-   "commit": "dadf36158c7ff89291bea4695999860cca2d094e",
-   "sha256": "10vnw6p5zg3azn1hf74014497qyxbxh6rr27lba45nrnxiz6wfmp"
+   "commit": "24271e081be3bb9ebcb41e27e1dad9623a837205",
+   "sha256": "1np4mbw1fry8ja74vy3hjs9fx301c7k8zq3h4a9i7jbnkvzh9iyi"
   }
  },
  {
@@ -109128,8 +109463,8 @@
     20210419,
     857
    ],
-   "commit": "6fa9e7912af412533aec0da8b8f62c227f9f3f54",
-   "sha256": "1wfww6bqdphv871in80fc84ml8gkl04il6w51z2ycx99km8b723l"
+   "commit": "bd78372bd3d8f3e90508e1eb0c9d1a53948dcc2b",
+   "sha256": "18ynnvz7an3bg33pd4fhkk0y85j2v48bgxny163ya6nbk0xp074s"
   },
   "stable": {
    "version": [
@@ -109356,8 +109691,8 @@
     20210627,
     2121
    ],
-   "commit": "28398f1059f88e7e242f39cfa0ff8213cdaefc42",
-   "sha256": "0ln5idsmj7x0b769g7bj9wk0bjr826kq4bryw206dxxnz06s3wcs"
+   "commit": "fc9766b4d772df7006998f3d863e9469498cfdc3",
+   "sha256": "1ssjwmv0f24zx0hp1rhicgza1s3pfcr6b04kf2n00zdyn37gwfvn"
   },
   "stable": {
    "version": [
@@ -109379,8 +109714,8 @@
     20210627,
     2121
    ],
-   "commit": "500d35f051fca07459abd163d5692c853a49329f",
-   "sha256": "1k5akiim0c0qiv10np5yzdndz8p499qhzhhrp1i8dz36gbp5x8ll"
+   "commit": "1211f09ec83f3f375b2e38e4d704bd102bf3f6e3",
+   "sha256": "18ciz8rvx5n4hqqbr4y7vjkjzyq8dc2393yxfi6rhp3hkdld043p"
   },
   "stable": {
    "version": [
@@ -109414,11 +109749,11 @@
   "repo": "ianyepan/vscode-dark-plus-emacs-theme",
   "unstable": {
    "version": [
-    20210720,
-    1218
+    20210925,
+    1940
    ],
-   "commit": "aadf603bccb51addfcbd1ee4f684f720d56df56f",
-   "sha256": "0zskaz2np8x6wz3zrkqw5bhmwzyq8llvqq5sbwjzlgdl2xph876f"
+   "commit": "b6ab14278cc0aaac13fb7cb3a12e73985a781cb7",
+   "sha256": "1f24cd9isxhlr1rdbk3inhc2rx9n090wx35fs47nxicicz8hncas"
   },
   "stable": {
    "version": [
@@ -109453,11 +109788,11 @@
   "repo": "akermu/emacs-libvterm",
   "unstable": {
    "version": [
-    20210905,
-    903
+    20210908,
+    640
    ],
-   "commit": "db9f47f62391e9ac02fff6f0c63528bd8e5658de",
-   "sha256": "19fvxyqcrhim6p06krsh4zaqkl49vcdpkd6i9xqldsmm4lzmcqj8"
+   "commit": "2681120b770573044832ba8c22ccbac192e1a294",
+   "sha256": "173qhfj5h4xd8rrf4avzknp24hzl0nlxs783pr7900d980cpbygr"
   }
  },
  {
@@ -109596,16 +109931,16 @@
   "repo": "d12frosted/vulpea",
   "unstable": {
    "version": [
-    20210821,
-    1625
+    20210924,
+    535
    ],
    "deps": [
     "org",
     "org-roam",
     "s"
    ],
-   "commit": "bc0abbc81917edf130476db7007184c015768d05",
-   "sha256": "0wjpvspyg6h0692gy9vfz42wcwsr599y53b8mfkjmnbdkbdwy1i0"
+   "commit": "fd2acf7b8e11dd9c38f9adf862b76db5545a9d51",
+   "sha256": "1hx7732q6mdb9q0dqpyiy1mvjgcc2hb6bkavy50rlbl6jmh5ra5m"
   },
   "stable": {
    "version": [
@@ -109675,10 +110010,12 @@
   },
   "stable": {
    "version": [
-    20201005
+    0,
+    0,
+    1
    ],
-   "commit": "34ba004717ecb9d46c3fc20162005261cffb0bcd",
-   "sha256": "1n9bbc8s8ls9idjbh1f2nsf4cb829qpdbdq0iws56xqyd8sxsss4"
+   "commit": "1dbdc056f507172857195b5e14b7550c565018bc",
+   "sha256": "0wy9yvbb3a6j797z19ja3mkc0kcp0gprka3pzn865frdkd4bq29s"
   }
  },
  {
@@ -109689,11 +110026,11 @@
   "repo": "emacs-w3m/emacs-w3m",
   "unstable": {
    "version": [
-    20210906,
-    347
+    20210923,
+    2248
    ],
-   "commit": "ef34cf7f806a726a53fcffa183280a325defbc54",
-   "sha256": "0mga7i1n0s4m2iqqyw7lg0qcdhcfvvfrg3rwqgds3ssmvf096lz6"
+   "commit": "690e394a9c401f4fc69506d700d959e675ac5b6c",
+   "sha256": "09j42178p7cnyw7f9r302aj4q2nvqmcyln15zza56nxfszcbwdnq"
   }
  },
  {
@@ -109784,8 +110121,8 @@
     20210903,
     1619
    ],
-   "commit": "8fa54f3cf7921e961e46d20e1afc51eec8286003",
-   "sha256": "196y13zjbp4j1fjsgcaqri9bplzj5445g8i8l4plv4ff9nkyyc2p"
+   "commit": "627e94389fe754da9802a8c93e4a3d1a1831967b",
+   "sha256": "0i0a9imkpz0aq4r340vd2li22m1wnv7p83s4bcaihl1z8axfa611"
   }
  },
  {
@@ -110337,26 +110674,26 @@
   "repo": "emacs-love/weblorg",
   "unstable": {
    "version": [
-    20210906,
-    1254
+    20210919,
+    1547
    ],
    "deps": [
     "templatel"
    ],
-   "commit": "e49a901223b9f5db390adf01e3928f134aa66f25",
-   "sha256": "1h1k54p5sfd5bxqg40w62nprii28g0pjkfy0ayf0vyxsyhdj6d9y"
+   "commit": "0f8ec7e9065b2962c93209ee30b46f91843e2815",
+   "sha256": "0jiq879m74ysl0gb9wh1qmxyxi79nhnr2b1slq33mwf98r1nzcbg"
   },
   "stable": {
    "version": [
     0,
     1,
-    1
+    2
    ],
    "deps": [
     "templatel"
    ],
-   "commit": "3c860c7b52ccee2f8d0b96e8a9e65e9695eb6e0a",
-   "sha256": "1lia9g9dpmn7l7valyw7mvh7ipy2nanhjbd60gha1k4p4ypx3sla"
+   "commit": "0f8ec7e9065b2962c93209ee30b46f91843e2815",
+   "sha256": "0jiq879m74ysl0gb9wh1qmxyxi79nhnr2b1slq33mwf98r1nzcbg"
   }
  },
  {
@@ -111450,11 +111787,11 @@
   "repo": "magit/with-editor",
   "unstable": {
    "version": [
-    20210524,
-    1654
+    20210928,
+    1826
    ],
-   "commit": "5519b6a67ecd66865b4fdd5447425eee900c54f4",
-   "sha256": "1bmvkrfnjzrf0ch2mh75cv784mzs64i4f44l91xysapjqv46lfqn"
+   "commit": "5272a3c7af183eddf59cbcd7cc82203755b61300",
+   "sha256": "00n8yqkhnbwb7vf00j7n54cm0ay28z638c0l05svkqsnbcl70v21"
   },
   "stable": {
    "version": [
@@ -111576,26 +111913,26 @@
   "repo": "10sr/with-venv-el",
   "unstable": {
    "version": [
-    20200125,
-    1620
+    20210925,
+    2336
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "51ba19ac75a2796d494587b3b20ce51d4eb178a5",
-   "sha256": "1nbw88727spdgivrafjnlzbda81nnd1xprqdgmy6h2xfvki23zzb"
+   "commit": "773192d892ec0341e023d8b5e80639f8eb79f2a5",
+   "sha256": "0dh412qj2v4mz6mcjgkiacdcl8pbh2lgyinm70j3dr7qdsbadw97"
   },
   "stable": {
    "version": [
     0,
     0,
-    1
+    2
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "d12341b93420f4acd7a277ed0cd4a54767bc5bd6",
-   "sha256": "0knv2ybf4sbn31zyg9ms44mxvmvg7b51krq320g8fpcpa1bq28s6"
+   "commit": "c34979519278a6e17312e8c47a19eb7bc94e5002",
+   "sha256": "1wwj5pyhb3vxrpyqxrmfayjkyamf0v84jq6bb7j2kl90aa8b2m90"
   }
  },
  {
@@ -111770,8 +112107,8 @@
   "repo": "abo-abo/worf",
   "unstable": {
    "version": [
-    20210826,
-    1000
+    20210913,
+    1123
    ],
    "deps": [
     "ace-link",
@@ -111779,8 +112116,8 @@
     "swiper",
     "zoutline"
    ],
-   "commit": "aab516cd0cae65796cce89b29691e95d18bec3ef",
-   "sha256": "1kiy00r01h05p5i2g0z5kv9dhk3hcbfhjc3gibcx7bspsjsnmn7q"
+   "commit": "238b7c89229e4b56b36e81f06a2a49488940212a",
+   "sha256": "06qlkxkdq316habdxvhyyrf6d25i9pdxwjc4dmk3l83sg61rlg79"
   },
   "stable": {
    "version": [
@@ -111954,14 +112291,14 @@
   "repo": "joostkremers/writeroom-mode",
   "unstable": {
    "version": [
-    20201229,
-    2242
+    20210927,
+    1301
    ],
    "deps": [
     "visual-fill-column"
    ],
-   "commit": "b648b340172ce4e44307375697e190bc723203e0",
-   "sha256": "03dq65wsfwf4xdl6rj5zpk72gwzwydfdapfz8gh797jn2mp1dqnk"
+   "commit": "eac1da790f316f357ed76ed67fbb790d6a4d126a",
+   "sha256": "01yrz25aymzwkcj5yzs8pmswsg0jgzbynbp9hmjnf3sqlgmang62"
   },
   "stable": {
    "version": [
@@ -112060,11 +112397,11 @@
   "repo": "redguardtoo/wucuo",
   "unstable": {
    "version": [
-    20210316,
-    156
+    20210915,
+    1113
    ],
-   "commit": "986c9d96ff898d346b453422e8e312f7976e6089",
-   "sha256": "17wls9mn097kwpcg9f4dxa6is0yshxgmjh2z1pk1nwfd8mdpczvg"
+   "commit": "cf4cfbcdc8e756986b927224a42a9006d070f36a",
+   "sha256": "1ach6c5y54gcfgq1nmgla7lri8mi7nja8a85slws4zxvl4b6802w"
   },
   "stable": {
    "version": [
@@ -112199,11 +112536,11 @@
   "repo": "xahlee/xah-css-mode",
   "unstable": {
    "version": [
-    20210905,
-    1756
+    20210925,
+    1643
    ],
-   "commit": "b1316dbf6b8b381a6d9149e1b09c645b748cab78",
-   "sha256": "1jwgw5s1midak6f15d7azvqa48nljmdbn36sjcm39xfq55m9rfj6"
+   "commit": "0e834f351733fcae07e1cbd1a47d6330f17a8d74",
+   "sha256": "1gs5iynyljvjcwxjgvm7xj4zjk5ca59bpxgm016lmxkmdnr68fy5"
   }
  },
  {
@@ -112214,11 +112551,11 @@
   "repo": "xahlee/xah-elisp-mode",
   "unstable": {
    "version": [
-    20210904,
-    716
+    20210925,
+    1645
    ],
-   "commit": "2c39feb58415d5163e821bf83d0fa2b6d1a235c6",
-   "sha256": "062mxc8zbhjing13anx3hd4wnj0702r6ppwbj6glbrvvrjx44ly8"
+   "commit": "e07a32c338391d61a24a4171a910147eee028805",
+   "sha256": "1qrnawjrdv6qv6mfa2qx1ah9wb2hknwkyz87jkkfad7g6vnfcmqg"
   }
  },
  {
@@ -112229,11 +112566,11 @@
   "repo": "xahlee/xah-find",
   "unstable": {
    "version": [
-    20210902,
-    518
+    20210925,
+    1648
    ],
-   "commit": "a4cb60fb893b62d39ebeb79e5c322d1192c7cf4b",
-   "sha256": "051m6697fxkff7jh8nhzxl9dh6vjw75ndgfz1cf743i79gdgj8nk"
+   "commit": "4ac27d806b17d646cb46167da30b8163d31d5073",
+   "sha256": "1zww1ycn14jajav9cx71yxn4sdc1hbba9wis8f449ij03cvpbl7y"
   }
  },
  {
@@ -112244,11 +112581,11 @@
   "repo": "xahlee/xah-fly-keys",
   "unstable": {
    "version": [
-    20210828,
-    1914
+    20210919,
+    1355
    ],
-   "commit": "0258ce1969ea4766a2b1a89d3c091cc96ea7ae16",
-   "sha256": "1vfnx4p2361pzr3lf4bj09xqbp93g1s7a7fjmgfz4f7agaph77zj"
+   "commit": "de9df16b79ec7e2caa81d7d53c8312a54bd52100",
+   "sha256": "13n4h58nqlxyfjwz4lq32lig73imvq4jk87w72j8cin5hgvnsv30"
   }
  },
  {
@@ -112259,11 +112596,11 @@
   "repo": "xahlee/xah-get-thing-or-selection",
   "unstable": {
    "version": [
-    20210828,
-    1913
+    20210909,
+    1528
    ],
-   "commit": "849683fa055afc982af4811f89998281ffe99315",
-   "sha256": "0zcjb8glb28q1vskyp4mwqpysx1nphyciw8jszfhxqgsbr7nq3fv"
+   "commit": "9610142c9edbeb312f3c510af9e3ccfa85fb0014",
+   "sha256": "036gk93hkllhwl76y284c8nk39r6m1yfsjaj8wbmhgmqz4yidyqi"
   }
  },
  {
@@ -112274,11 +112611,11 @@
   "repo": "xahlee/lookup-word-on-internet",
   "unstable": {
    "version": [
-    20210902,
-    519
+    20210925,
+    1653
    ],
-   "commit": "a8ef9b5597ab176015c185a9da435b2d5e5d5b71",
-   "sha256": "0hsy7y1vdc8warh4h0yanckm5b0jh6kpmwhyh035j7xvkg6lzf4w"
+   "commit": "d99cce539d82cb4f0e10b7c02b5500561b13ff09",
+   "sha256": "07mlhsxhb3l3xawlvzx76jy4z6q52znjapmpj47w8hllnaibmhmy"
   }
  },
  {
@@ -113220,11 +113557,11 @@
   "repo": "JorisE/yapfify",
   "unstable": {
    "version": [
-    20200406,
-    830
+    20210914,
+    634
    ],
-   "commit": "3df4e8ce65f55fd69479b3417525ce83a2b00b45",
-   "sha256": "13q84a4q5bv56r9dhi84jqbkx7dc1bvi42s01ahh8vmdvg4h39d3"
+   "commit": "c9347e3b1dec5fc8d34883e206fcdc8500d22368",
+   "sha256": "0gkz4f0yfpfchh78v1c0plbjafag23y18gcg8a8rc5s21nqqhkj4"
   },
   "stable": {
    "version": [
@@ -113392,25 +113729,25 @@
   "repo": "AndreaCrotti/yasnippet-snippets",
   "unstable": {
    "version": [
-    20210808,
-    1851
+    20210910,
+    1959
    ],
    "deps": [
     "yasnippet"
    ],
-   "commit": "8bf33e9e54de0dca1728221b0dda6789d99b7930",
-   "sha256": "1gz4q8knyss9bsz5s5vywi4qvazgwg8ryh7byxkrmbrxibvc9d18"
+   "commit": "f50b4c16ca2a73fd04ebd301f0bf2f5ab6107d88",
+   "sha256": "0iglhbwnx2pk2p05ym43fh3p4vwd77kch6f8aw63jz77ia05cba4"
   },
   "stable": {
    "version": [
-    0,
-    24
+    1,
+    0
    ],
    "deps": [
     "yasnippet"
    ],
-   "commit": "be823d7e1a1a46454d60a9f3dabb16b68b5dd853",
-   "sha256": "0ak0drxlg3m2v4ya5chpgl82rcl7ic2nmnybhpw1qk51mcmv643y"
+   "commit": "c0ef1e8cfd05ef77b9240f3d9e8f0798bbcf9a58",
+   "sha256": "0m78jxhjyf4212ig2ncxr6bhhd6yx4c3nc8x4ylamzq21x4fl21r"
   }
  },
  {
@@ -114091,15 +114428,15 @@
   "repo": "EFLS/zetteldeft",
   "unstable": {
    "version": [
-    20210819,
-    1048
+    20210919,
+    1306
    ],
    "deps": [
     "ace-window",
     "deft"
    ],
-   "commit": "910a6607e172ae20347d74e651d29ebedc58ea06",
-   "sha256": "1cccj3y7a353b2b8gvbbs2ami1g3a7961j3dwmcar9lc0yrh3hys"
+   "commit": "f4f227a9cdb69cf06fd3715e40ddf17a069063f1",
+   "sha256": "0baydmll48m0z2pk8gw5z5ki9b04mc7xjxw8ljaz58ph7ik1dpi0"
   },
   "stable": {
    "version": [
@@ -114127,8 +114464,8 @@
    "deps": [
     "s"
    ],
-   "commit": "748e14b5a0dc2200d10b946d0111bd286e2c1c71",
-   "sha256": "1s9nhqbw5jxkqsvy40dd80l5wjw1407vk9qmdfiva8hj0ymcigr6"
+   "commit": "85f9fbc0fdef6310647d9457e9a242826f387877",
+   "sha256": "1vdgjwab872kh009lminrrwkghl3ylswn54qad4ahwhmkdz2p5ra"
   },
   "stable": {
    "version": [
@@ -114605,11 +114942,11 @@
   "repo": "abo-abo/zoutline",
   "unstable": {
    "version": [
-    20210901,
-    1100
+    20210913,
+    1117
    ],
-   "commit": "3c0b5072a2f19a35d92dde6377ae7c1ac0d3bfe7",
-   "sha256": "0ickivsq8zn0b50mqfa94c63id3fki94wd1w9br84dbd6kjiy1s7"
+   "commit": "d678b0ea805dd18c18746455c70ea68e51422c1d",
+   "sha256": "134c9ibk920nnhmgnvkr97zwgxy7a41kqj14dkrzxmw9lhxnmz20"
   },
   "stable": {
    "version": [
