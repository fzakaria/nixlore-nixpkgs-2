From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] recipes-archive-melpa.json: updated 2022-03-26
Date: Sun, 27 Mar 2022 02:17:37 +0000
Message-ID: <165904.patch.7ee717161e3c@nixpkgs.nixlore.dev>
In-Reply-To: <165904@nixpkgs.nixlore.dev>
References: <165904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165904/commits/7ee717161e3c2e6d0d846584832c0e9f4e5502ca
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/recipes-archive-melpa.json | 1601 +++++++++--------
 1 file changed, 874 insertions(+), 727 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index 8cab450cb2e4..1de739b5645c 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -2489,11 +2489,11 @@
   "repo": "domtronn/all-the-icons.el",
   "unstable": {
    "version": [
-    20220316,
-    1339
+    20220325,
+    1238
    ],
-   "commit": "a040a01ef50bef5bfd1b82f0141221f334310b1d",
-   "sha256": "070z380816r1adbcz6jzhkqbxnycynrydpx4bdn6gpir0arjjm8h"
+   "commit": "65c496d3d1d1298345beb9845840067bffb2ffd8",
+   "sha256": "05n68r1f9g0xhffv8da5142c1771ma0lbwh44fqiraw80zjp5ybi"
   },
   "stable": {
    "version": [
@@ -2585,8 +2585,8 @@
    "deps": [
     "all-the-icons"
    ],
-   "commit": "b494b329400dafac5d41ec90d505120559ee589e",
-   "sha256": "1sf4nx2pq9jlkxbd9gp40hzmar9c6a7fwr4dp04nkh5xkqp69hqp"
+   "commit": "66317e945dc63b7947b99162d8c482ffe936ff96",
+   "sha256": "0wdlcgr11yq0f8ld8fkks51fbf63d8ddm2firga0402g5gs8ybqc"
   },
   "stable": {
    "version": [
@@ -2641,15 +2641,15 @@
   "repo": "seagle0128/all-the-icons-ivy-rich",
   "unstable": {
    "version": [
-    20220311,
-    311
+    20220324,
+    317
    ],
    "deps": [
     "all-the-icons",
     "ivy-rich"
    ],
-   "commit": "42dead856fe4647fdc18bc5a8b64440f03026525",
-   "sha256": "167hwik7mjlvq502r0kx8hcrpizcyv532g5j3jayp5rvv2x6zwki"
+   "commit": "498ea281656569593b8fe4b47162447767daf408",
+   "sha256": "1zpqvzg76i5k48a2qvafls7fg3y0lrwfk9im0zhngczjy5gadldq"
   },
   "stable": {
    "version": [
@@ -3271,8 +3271,8 @@
     20200914,
     644
    ],
-   "commit": "2816605bfdc24c93d8801016d31beeed7608ad02",
-   "sha256": "0bq2hdfy86l4yby9nrf84rz521n6y0axfyvl4sw8fg5dpmx062yp"
+   "commit": "724723ed0a6b179398f4105f5eb5ea088d1bac4a",
+   "sha256": "0qzg5qhf3p4ifspbz6l1yj4fl6sdgbi74kprql20sx9y58dyhamd"
   },
   "stable": {
    "version": [
@@ -3627,8 +3627,8 @@
     20220114,
     2329
    ],
-   "commit": "75074a2f11e29aeca376b3004270a93ce44e59de",
-   "sha256": "07ngvm540x86fy07bg4pp5fm5f3qwqpmq5qk209gf4s7wqgign33"
+   "commit": "9ed3c9d72ada133426a40bac6f4a719706d99532",
+   "sha256": "1zg1yk6g7kx22vxg74srzkxgw4880lwf6aifxgz058v3fhk0zgks"
   },
   "stable": {
    "version": [
@@ -3784,11 +3784,11 @@
   "repo": "waymondo/apropospriate-theme",
   "unstable": {
    "version": [
-    20220114,
-    1444
+    20220323,
+    1703
    ],
-   "commit": "1761bf480cd62859e452ca492b69f09024bb308a",
-   "sha256": "1vhms80pdw46a16l9cjrh8sfyxwwrr8r28qpx1gkzh4bjqyszphx"
+   "commit": "7bcabbbbef2cb1dd12917f248402565b557d8f60",
+   "sha256": "1frlcjd82g0m3aj3wi45gv5gzqy16frj7as22v4c07b78xg1mzks"
   },
   "stable": {
    "version": [
@@ -5088,11 +5088,11 @@
   "repo": "LionyxML/auto-dark-emacs",
   "unstable": {
    "version": [
-    20220318,
-    2356
+    20220320,
+    1703
    ],
-   "commit": "fd07fbdff1d5e370b1714dde882e1ed37dca9936",
-   "sha256": "10r586w7p3x7axvxmf8qpjfi3mhccahgq2yk6w665j4hj917k5sr"
+   "commit": "c5dd3afa6771f4777db9e427f21bfcbe4883abaf",
+   "sha256": "0r4i664kybzzfmpn9w7pi1czjivq6kk1yqdym30c6kvdq1kv73d3"
   }
  },
  {
@@ -5710,8 +5710,8 @@
     "avy",
     "embark"
    ],
-   "commit": "5a74f42bd0031b28ee30b64fcb24717ceae8a030",
-   "sha256": "15g9mm1k4c0qbf9y3fcgsmkxzi4wh3hi6nb62rim2ackxw9f4ndp"
+   "commit": "b80d96ce0ab79e73829322e46c6d7493eb2b8c34",
+   "sha256": "1jsynjl0y7w0jqxqlibg8m4rwzv9lxj443m6dlac6zncz8plnizp"
   },
   "stable": {
    "version": [
@@ -8159,8 +8159,8 @@
     "epkg",
     "magit"
    ],
-   "commit": "ee4491481955eb49de07693b58e00a5ff5908d0b",
-   "sha256": "1p13q43l9da48vpwgjwirwvwqwlmksgvq4w6n77sy6akx2xywgzv"
+   "commit": "378089e179e439a4999e14a410868743694cb911",
+   "sha256": "07wygkg94m5xr0r4yfcvcxdy3a9mh7pxfg3gzvy8dka6cax7fj25"
   },
   "stable": {
    "version": [
@@ -8651,11 +8651,11 @@
   "repo": "astoff/buffer-env",
   "unstable": {
    "version": [
-    20220316,
-    2046
+    20220325,
+    1659
    ],
-   "commit": "d5fbf1d173da54fd8609b2ea10832d871021feec",
-   "sha256": "02azqjsanpzhzby0sscnnv9jddimmqvl08ijir7172x2n3fws2dk"
+   "commit": "ba1c9d24d3f1ba58445cbf1f762ba6859b66f6bf",
+   "sha256": "0davkvlyqj78i6njhkjyrv4l7qnscysimssbwjsnl4lbk7c1z85k"
   }
  },
  {
@@ -9252,11 +9252,11 @@
   "repo": "jorgenschaefer/emacs-buttercup",
   "unstable": {
    "version": [
-    20220309,
-    2311
+    20220321,
+    1903
    ],
-   "commit": "09459403f54783ddff9337010d9536da25ca7818",
-   "sha256": "1aaa0a8x1347xhnxsifwrzqk1inhgb6wljvqyibvhy22ap38bxm6"
+   "commit": "c365dae776f823aa7489bcf0f750ca748fefdb28",
+   "sha256": "1p7c6p33nk23jywwd9b7c7062chr8x0bjffgall9rxsyqczdqzxx"
   },
   "stable": {
    "version": [
@@ -10648,8 +10648,8 @@
     20171115,
     2108
    ],
-   "commit": "9bc6e3d8398112532b14d0c192f19a4046c6baed",
-   "sha256": "1rk05zqzd0z88pyyks49zc6vnqvigq5nacdmjx1j4dx2jkwxax8p"
+   "commit": "6bbfdf3109f044191750ac893aadbfc0d1b2fb0e",
+   "sha256": "0mz18pj1phxpjp54w4l7xcrm3lzp9jick4fws1wy8mk4566qiixm"
   },
   "stable": {
    "version": [
@@ -11319,16 +11319,16 @@
   "url": "https://tildegit.org/contrapunctus/chronometrist.git",
   "unstable": {
    "version": [
-    20220224,
-    1017
+    20220326,
+    1439
    ],
    "deps": [
     "dash",
     "seq",
     "ts"
    ],
-   "commit": "7cf2c86afd8f6fb6235320ac9f7ebd76153d8bc6",
-   "sha256": "1gw69ps98bc28kwfqi6m9v4im71jla410ici5cyhfyk67m3dvgbb"
+   "commit": "3f52469f31f0bc23dd63d0b3c29bc2040dfcd98a",
+   "sha256": "1mjvn02dwhnwq6x1llnlpxzvpfkl753mbs68dahd520fvyjglnrq"
   },
   "stable": {
    "version": [
@@ -11372,14 +11372,14 @@
   "url": "https://tildegit.org/contrapunctus/chronometrist.git",
   "unstable": {
    "version": [
-    20220225,
-    950
+    20220326,
+    1439
    ],
    "deps": [
     "chronometrist"
    ],
-   "commit": "7cf2c86afd8f6fb6235320ac9f7ebd76153d8bc6",
-   "sha256": "1gw69ps98bc28kwfqi6m9v4im71jla410ici5cyhfyk67m3dvgbb"
+   "commit": "3f52469f31f0bc23dd63d0b3c29bc2040dfcd98a",
+   "sha256": "1mjvn02dwhnwq6x1llnlpxzvpfkl753mbs68dahd520fvyjglnrq"
   },
   "stable": {
    "version": [
@@ -11402,15 +11402,15 @@
   "url": "https://tildegit.org/contrapunctus/chronometrist.git",
   "unstable": {
    "version": [
-    20220215,
-    1904
+    20220321,
+    349
    ],
    "deps": [
     "chronometrist",
     "spark"
    ],
-   "commit": "7cf2c86afd8f6fb6235320ac9f7ebd76153d8bc6",
-   "sha256": "1gw69ps98bc28kwfqi6m9v4im71jla410ici5cyhfyk67m3dvgbb"
+   "commit": "3f52469f31f0bc23dd63d0b3c29bc2040dfcd98a",
+   "sha256": "1mjvn02dwhnwq6x1llnlpxzvpfkl753mbs68dahd520fvyjglnrq"
   },
   "stable": {
    "version": [
@@ -11482,8 +11482,8 @@
   "repo": "clojure-emacs/cider",
   "unstable": {
    "version": [
-    20220309,
-    618
+    20220324,
+    542
    ],
    "deps": [
     "clojure-mode",
@@ -11493,8 +11493,8 @@
     "sesman",
     "spinner"
    ],
-   "commit": "1e27eba570d265bc27317dc2a8f8c98d8b5414e0",
-   "sha256": "1zx918pkdiihj7s5x9pqy946q9bbjv774z3dkvkrnvj0xv1x34n6"
+   "commit": "36277802a47b0dbc9c1fd60f60908963c59c58d6",
+   "sha256": "0z05paq62aq520n3nqc089pyx58yn670r80cda896syqs7qrxpq9"
   },
   "stable": {
    "version": [
@@ -11714,14 +11714,14 @@
   "repo": "emacs-circe/circe",
   "unstable": {
    "version": [
-    20210717,
-    1041
+    20220320,
+    1811
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "77e16de3b9fbaa0417b56a9acc70a9bca17c4ad0",
-   "sha256": "1ww04kfz4kkbhrbd78r4dpylhayb5hl72qcjv8wm0mhgfwmbb358"
+   "commit": "e4c5bb69e6f1338239bdbf66baf57bb610828b2e",
+   "sha256": "05ddgcgqribdwbph7qkz5r24h1xsbrnhlg4yqgnyyw5kfxayapzj"
   },
   "stable": {
    "version": [
@@ -11792,8 +11792,8 @@
   "repo": "bdarcus/citar",
   "unstable": {
    "version": [
-    20220309,
-    1552
+    20220324,
+    1539
    ],
    "deps": [
     "citeproc",
@@ -11801,8 +11801,8 @@
     "parsebib",
     "s"
    ],
-   "commit": "02323c6f9bad12aa3a53f6f6b9d7f714ddf6e773",
-   "sha256": "0izwc82qvssfkjlcp36dg773ggd2fdlflap83fgzyhldlnmf3k6c"
+   "commit": "e97e33128051b5311d640492a3dfaf8dd7cdfcfd",
+   "sha256": "0yyb3gq140cl4dxlaagm8rwxf4cvv51g20sv5d3xfkhbkymbqjf6"
   },
   "stable": {
    "version": [
@@ -11905,11 +11905,11 @@
   "repo": "universal-ctags/citre",
   "unstable": {
    "version": [
-    20220130,
-    538
+    20220324,
+    1741
    ],
-   "commit": "d7b6428da289c2f63a7a97f4eaba5b76616a09ce",
-   "sha256": "0kg64va0iqjzwswzs4z9sx278w20c35pg4ysp9x198z0575lvpid"
+   "commit": "8b51e58819e0a4b65c15f01177d1a154d9a9d153",
+   "sha256": "0yrcqypj1paszp2iwv0c67bh7vy1p3fj9n4h1ghn1y0pcqgbccb9"
   },
   "stable": {
    "version": [
@@ -12868,11 +12868,11 @@
   "url": "https://gitlab.kitware.com/cmake/cmake.git",
   "unstable": {
    "version": [
-    20210104,
-    1831
+    20220322,
+    1258
    ],
-   "commit": "c8a3c544443e81e01de6a41ba84abb3efcb509e0",
-   "sha256": "0rv1hv4d45s1zigd4ayfp6lwf7wz01jyl5hj9q8jvyfzh0wamixv"
+   "commit": "843d1d198d15f65781d71118573461fb03a3101c",
+   "sha256": "000ls9briydjr5akwm7zcia3ir9l9i7xwgn06qp3wl5j9wgasbh2"
   },
   "stable": {
    "version": [
@@ -12880,10 +12880,10 @@
     23,
     0,
     -1,
-    4
+    5
    ],
-   "commit": "66ba460810afdc0e0f65c20b1bc057a204acc82c",
-   "sha256": "1qyddyxpdmyshzsax7gk8mgkjij5pnvnifd0239s4pr009x4pjyb"
+   "commit": "18b02cc127730e3b007c2b56c6e115d476f0d5e0",
+   "sha256": "0qglzmmy4kyylz5fxg25mhwg01d5x5dpblh4zm3vyvmydbrdik7r"
   }
  },
  {
@@ -13082,8 +13082,8 @@
     "markdown-mode",
     "uuidgen"
    ],
-   "commit": "3af92f0259378c2b2c31f7f03bd677fa1017b3a3",
-   "sha256": "03dqnm50v0ga7d0m8j6f5k73p933b4cjn818cn1qfgjlxbawa8ah"
+   "commit": "6a10610826990e62c99486e30c0b3ef5869559e3",
+   "sha256": "0zajjm560vyjryr9yclda0j6f13w44mqzh1rz7kqxfl5sp6sv53m"
   },
   "stable": {
    "version": [
@@ -13870,11 +13870,11 @@
   "repo": "company-mode/company-mode",
   "unstable": {
    "version": [
-    20220310,
-    2313
+    20220326,
+    48
    ],
-   "commit": "18a662082948b5aa9bea6b4ad752e027fc12aeb5",
-   "sha256": "0a53an8q2vgcsfvbcz3cnhpvzkc3ah79vhq16y9yd78x1zdc5wb2"
+   "commit": "783287526a791590bea4f9a23992c2bfebdb4c8d",
+   "sha256": "1cxr4dc0yfnccjk3l3sc15ys0pzff0r133msq59nzk6r48ba9p0q"
   },
   "stable": {
    "version": [
@@ -14424,16 +14424,16 @@
   "repo": "jcs-elpa/company-fuzzy",
   "unstable": {
    "version": [
-    20220222,
-    613
+    20220325,
+    1206
    ],
    "deps": [
     "company",
     "ht",
     "s"
    ],
-   "commit": "36e9af842f5d6910a6235eab6c7f815466454e0a",
-   "sha256": "0207n6jx2fr8k16pp39pxy67n3sycs670i4azwbhri2i4z9mx0ms"
+   "commit": "4fd30469d50a5d49e035a02a29c6acf5fb72a494",
+   "sha256": "1qqdma87jvmybd0af5ls86v2k62586ijqkymg99w6dxvlsd8wj6w"
   },
   "stable": {
    "version": [
@@ -15135,8 +15135,8 @@
     "company",
     "prescient"
    ],
-   "commit": "3dbcef387502d309d130a518a18d48cd2f0e15b7",
-   "sha256": "024l7s0b6apbzanw3cnhjypxnxfinfb5b3nhaabrc138m5pis8j5"
+   "commit": "c5295a9eecbd2935bb57684a4422638e03bf738c",
+   "sha256": "1wfmynbqaqvrkjdncx0wmqxz6v8zlfmqlh5l3h6876jin97i5fbv"
   },
   "stable": {
    "version": [
@@ -16077,11 +16077,11 @@
   "repo": "minad/consult",
   "unstable": {
    "version": [
-    20220308,
-    1010
+    20220319,
+    2221
    ],
-   "commit": "800824601b610016066991d6e2dde198d4b0ad8f",
-   "sha256": "1mravx5aapy8bcgk6nvi1jvb5jgl7jsn7pd7br7v7fqadcp225m6"
+   "commit": "47c4f405efdf4692c6b7e1dd2098573db9aeae6c",
+   "sha256": "1nph35a4q2a4sbsmh9hcxvwcr4pfshnmrc8ahk4qn825a7iny70w"
   },
   "stable": {
    "version": [
@@ -16263,16 +16263,16 @@
   "repo": "gagbo/consult-lsp",
   "unstable": {
    "version": [
-    20220109,
-    937
+    20220320,
+    1125
    ],
    "deps": [
     "consult",
     "f",
     "lsp-mode"
    ],
-   "commit": "f4f195046b97be5ce0406e0723921b3393d9442e",
-   "sha256": "094i7g10m8702sxvgis46wnx492fq2kfv641a7255qs51l3y2r49"
+   "commit": "0dfc9d55876d4cf7c32f8a663fe6343927f78052",
+   "sha256": "15w586gp8x4d52wlf4b6lcmgsidav8slqr97yrj1jfhyri2sryx9"
   },
   "stable": {
    "version": [
@@ -17262,8 +17262,8 @@
     "counsel",
     "projectile"
    ],
-   "commit": "e30150792a96968f55f34638cbfe63eaa30839cc",
-   "sha256": "1vp39r5njfzchkqv9g0w77whazp070anh9gmbkp3z4n3xxbik27f"
+   "commit": "40d1e1d4bb70acb00fddd6f4df9778bf2c52734b",
+   "sha256": "1qgm0c9s6lwwjqm137sicy9pl045rik24gy6g1imizr2s9r2b57c"
   },
   "stable": {
    "version": [
@@ -17512,8 +17512,8 @@
     20210510,
     1540
    ],
-   "commit": "d8a72a311c6875f1aef6a30b3d23a1b02df75941",
-   "sha256": "0sczdlhpqs0pgka426ngvvcf01c6lvgk2aykajc5b2zgxywkfg40"
+   "commit": "683c23afa2a37272be54de822ad19f4e11dd86ba",
+   "sha256": "08sffa51f4p2la199hf6zb2r2hyvrpdcd2q6q4sig3gmyk75qlbm"
   }
  },
  {
@@ -18261,8 +18261,8 @@
     20220130,
     2307
    ],
-   "commit": "38b5e94bf718eeea0b880a78ed52926dec89fea9",
-   "sha256": "0yc89vfca2q9bii4145wkyb5g4nil3n14b8af08npjhmb2i85aw1"
+   "commit": "56021fd53efd775d91db2730e4ab4d5c157c513f",
+   "sha256": "093ximdpb9bzrnayc47is6i6jya8s5jkq7f8njnqd07hh5bm3l20"
   },
   "stable": {
    "version": [
@@ -18723,8 +18723,8 @@
     20211111,
     1407
    ],
-   "commit": "518cbac89898a1b8c3390c82104c1b250a60a259",
-   "sha256": "1z130p4ckrp5lshdfw8k979wyj4ch2n654sffbixhcf4fk0xbfb0"
+   "commit": "d85cbf676dd7bec80fbfc23d038575a21859ac87",
+   "sha256": "16ix9zxwmr0m8c6p61dddwmgs95jv942pr9alz9az7dw71d0flac"
   },
   "stable": {
    "version": [
@@ -18931,8 +18931,8 @@
   "repo": "emacs-lsp/dap-mode",
   "unstable": {
    "version": [
-    20220226,
-    1848
+    20220325,
+    1144
    ],
    "deps": [
     "bui",
@@ -18944,8 +18944,8 @@
     "posframe",
     "s"
    ],
-   "commit": "6933fca0b53ea5d2d65a0545e5a4ae6424d32e9b",
-   "sha256": "1m99z72qmq4ghaiv5s9bqzx4aj1wj4r1d233h6a92hw7kdd9hj0l"
+   "commit": "f918c0580bd17105cbe50aa701a2375abca5a6ab",
+   "sha256": "12wnvj6bnz9xx9skzqjmldn9ak0pxm46b2g7ishj7q810fg5hzws"
   },
   "stable": {
    "version": [
@@ -19295,11 +19295,11 @@
   "repo": "emacs-dashboard/emacs-dashboard",
   "unstable": {
    "version": [
-    20220307,
-    1807
+    20220326,
+    725
    ],
-   "commit": "d40ceaff2d26f7213eb21f6a39e58c72642ad737",
-   "sha256": "1fiwnld8cxc98f3syss21wqw1vxf1z8fkxrkcmvp6xsydhx23z7p"
+   "commit": "1d3fce6e8e8605f770f2b23184b055029128c477",
+   "sha256": "0kylaqz16xmc22xainarnwn31rlanw3ycapdxga0hgyg972p1z45"
   },
   "stable": {
    "version": [
@@ -19341,14 +19341,14 @@
   "repo": "emacs-dashboard/dashboard-ls",
   "unstable": {
    "version": [
-    20220117,
-    1607
+    20220326,
+    628
    ],
    "deps": [
     "dashboard"
    ],
-   "commit": "08b621b78f193471025c02e4cde348010db754d9",
-   "sha256": "0fpzk5la94dppxvnf5klvglhy2qvza3yxfkdpm1k1sn282pc1230"
+   "commit": "73d280e029dfb68c2666dbc20130300439b170b7",
+   "sha256": "1rsv008hfk8v8wkhfqhhpyf5k7hhhh0aisa36ram6a3y5gwj0ac5"
   },
   "stable": {
    "version": [
@@ -19779,11 +19779,11 @@
   "repo": "lifelike/decide-mode",
   "unstable": {
    "version": [
-    20211127,
-    2248
+    20220319,
+    1927
    ],
-   "commit": "668fa559b95b50f140e73f26a21fad559c1ffa77",
-   "sha256": "1wbiy8lda6p888qf4ak8j02cp42h25y17xnz5bq5p032xgq731n0"
+   "commit": "b4feee9d5ad32c7b73ab3e1da5cfcdab532754c2",
+   "sha256": "0xwflq1k4x2br5dw8fhqbz6zq4hbwvknrnzd2c2b1l68l4y7rs3j"
   },
   "stable": {
    "version": [
@@ -20110,26 +20110,20 @@
   "repo": "sawyerjgardner/demap.el",
   "unstable": {
    "version": [
-    20220317,
-    829
-   ],
-   "deps": [
-    "dash"
+    20220322,
+    2309
    ],
-   "commit": "cb119fa912699a7697b958a467e21f655b95a741",
-   "sha256": "027fyjmxjdskamn3js1jsyiqbrkk9c4qp79fnrf3p73xnci9570m"
+   "commit": "c42ec4752544f80ca7c172ff65e705a56089bc96",
+   "sha256": "0nh0g7a6svwwp3hinc8c3x3ln76z8hgzddc4lx4z0dzzj6bwakz7"
   },
   "stable": {
    "version": [
     1,
-    3,
+    4,
     0
    ],
-   "deps": [
-    "dash"
-   ],
-   "commit": "cb119fa912699a7697b958a467e21f655b95a741",
-   "sha256": "027fyjmxjdskamn3js1jsyiqbrkk9c4qp79fnrf3p73xnci9570m"
+   "commit": "c42ec4752544f80ca7c172ff65e705a56089bc96",
+   "sha256": "0nh0g7a6svwwp3hinc8c3x3ln76z8hgzddc4lx4z0dzzj6bwakz7"
   }
  },
  {
@@ -20350,11 +20344,11 @@
   "repo": "astoff/devdocs.el",
   "unstable": {
    "version": [
-    20220226,
-    925
+    20220326,
+    943
    ],
-   "commit": "cdc1a7cc3f05235883ffb098fe1c5a8963ed06e2",
-   "sha256": "1r84yimb8dc1i6ybc2vngvv38ypfnjwrbp93n13h9ij2p9dmxl8p"
+   "commit": "be6cdf690a49d5bb39da7ea29c10cec660f7c60a",
+   "sha256": "0wq220bv7k2aqqsfc83akg6ygrwshn5haaqibpzgr05n8w4264v6"
   }
  },
  {
@@ -20567,11 +20561,11 @@
   "repo": "ideasman42/emacs-diff-ansi",
   "unstable": {
    "version": [
-    20220211,
-    548
+    20220323,
+    106
    ],
-   "commit": "6ced92510df2c121e577189fa838dbf84303a0a9",
-   "sha256": "0mdyb2mlckcwphm6yaapdw6m2w2br0yfsvi6maw422mnm6nvjlwh"
+   "commit": "39b39a7265c59e413ff32f1fccebe4dc1a7a966e",
+   "sha256": "1kw2fvkfydyc8fbwqf4r88qgzrl85qzypjwzklkpwsawdpp6vzs2"
   }
  },
  {
@@ -20705,11 +20699,11 @@
   "repo": "mgalgs/diffview-mode",
   "unstable": {
    "version": [
-    20150929,
-    511
+    20220322,
+    2334
    ],
-   "commit": "031b70913e755c5e55222680f80185032a7d1728",
-   "sha256": "0diw887x4q7kbgdvxbbnxdw51z33kqwxw3v9m45fczxbywyi4cxf"
+   "commit": "af2251a01f532efa819d236802cb3d942befe5a1",
+   "sha256": "1x4xgq964rxx6ngxclsvkil3g1rplrwd1dl3hy2613kacd1n5pjn"
   },
   "stable": {
    "version": [
@@ -21984,20 +21978,20 @@
   "repo": "alexluigit/dirvish",
   "unstable": {
    "version": [
-    20220318,
-    1804
+    20220325,
+    1418
    ],
-   "commit": "5170e712fecb5b6ef1e537fda3994373f230ff8b",
-   "sha256": "1syz893g4cvlz3138f7yyazsq4rd9dblwlgckhmwiajl16hl164d"
+   "commit": "7d26d98df1a7af0266261e0e666a890a86a52bd0",
+   "sha256": "1yw1y5kdhs2213bvsmd65yhw3h2c7dzb70977bjd0pa083xddr0p"
   },
   "stable": {
    "version": [
     1,
-    0,
+    2,
     0
    ],
-   "commit": "f010dc7a081a61588c220fb815f023544f444493",
-   "sha256": "0nbbj23ha9v03rqxxc6y030cvnyadk9258x287623gvy2s5p3bv0"
+   "commit": "f03db6106adc61e050ea242dcfbd3fcae71dee23",
+   "sha256": "1aniq3lylc2fmw3snsjmbpzzgjspryjfq6vsc10daihnihnff0qg"
   }
  },
  {
@@ -22322,14 +22316,14 @@
   "repo": "unhammer/dix",
   "unstable": {
    "version": [
-    20220105,
-    1017
+    20220323,
+    1046
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "a2d924725380aca4d61df4a70825fc4b76185938",
-   "sha256": "1cg565l7iviis7888in7bf3v59b2a67jb552yshq6yb4d63v0b6f"
+   "commit": "5230c18456ab034f2fb69acdbef62c1abae6a8cf",
+   "sha256": "161ykw5p6wxy3dlx7f6zxg1cwl8hh411b7clzc5zhdpmq1wnqy0b"
   },
   "stable": {
    "version": [
@@ -22359,8 +22353,8 @@
     "dix",
     "evil"
    ],
-   "commit": "a2d924725380aca4d61df4a70825fc4b76185938",
-   "sha256": "1cg565l7iviis7888in7bf3v59b2a67jb552yshq6yb4d63v0b6f"
+   "commit": "5230c18456ab034f2fb69acdbef62c1abae6a8cf",
+   "sha256": "161ykw5p6wxy3dlx7f6zxg1cwl8hh411b7clzc5zhdpmq1wnqy0b"
   },
   "stable": {
    "version": [
@@ -22700,8 +22694,8 @@
   "repo": "Silex/docker.el",
   "unstable": {
    "version": [
-    20220315,
-    715
+    20220320,
+    1935
    ],
    "deps": [
     "aio",
@@ -22712,8 +22706,8 @@
     "tablist",
     "transient"
    ],
-   "commit": "674bfb7e24da3f9d0fe926945dd0625e2c15e50a",
-   "sha256": "1fzlxqff0a4bw3l6vdki4fdw107wd0vp0l6asaqz9kkgv9wlffq0"
+   "commit": "fbd896e3138f497b89a128d17b6f5e0e5286515b",
+   "sha256": "0d430ignd6yw117srysc8bxghlq0h8k533pl8k882q0mfgpnaqhw"
   },
   "stable": {
    "version": [
@@ -22871,8 +22865,8 @@
   "repo": "r0man/docopt.el",
   "unstable": {
    "version": [
-    20201211,
-    1008
+    20220319,
+    1912
    ],
    "deps": [
     "dash",
@@ -22881,14 +22875,14 @@
     "s",
     "transient"
    ],
-   "commit": "2e49c2f4e9ee023d2a143086463bac47db914846",
-   "sha256": "0vkmgfgw8qica21hcqila62ivqxshkay2r2dyy4dxxj3xypk3083"
+   "commit": "a7f5b4a8b1a43552067ce27bce6080a509c92cff",
+   "sha256": "0dr0m5rrk0vhz1sq3d28pxijlkj030ckxc5mhqv3jpq2xfjwd2gv"
   },
   "stable": {
    "version": [
     0,
     1,
-    1
+    2
    ],
    "deps": [
     "dash",
@@ -22897,8 +22891,8 @@
     "s",
     "transient"
    ],
-   "commit": "6e1105347decbf9b4b848d952858455f9b145c56",
-   "sha256": "0vkmgfgw8qica21hcqila62ivqxshkay2r2dyy4dxxj3xypk3083"
+   "commit": "a7f5b4a8b1a43552067ce27bce6080a509c92cff",
+   "sha256": "0dr0m5rrk0vhz1sq3d28pxijlkj030ckxc5mhqv3jpq2xfjwd2gv"
   }
  },
  {
@@ -22915,8 +22909,8 @@
    "deps": [
     "s"
    ],
-   "commit": "80f534767abf5d9037935bee90653f7bf0b064e6",
-   "sha256": "028s158fpfg9grdmsf1kw13gq6wl2bfshlp2ax8i8vk33gxw7sx2"
+   "commit": "6267907a6b57c32b430b481fe129a6cae8792784",
+   "sha256": "1blgf4jw5crd4daidcnj5hv57hzvhqwhfsgxvxb8rlzaapk751wc"
   },
   "stable": {
    "version": [
@@ -23076,30 +23070,30 @@
   "repo": "seagle0128/doom-modeline",
   "unstable": {
    "version": [
-    20220313,
-    524
+    20220325,
+    554
    ],
    "deps": [
     "all-the-icons",
     "dash",
     "shrink-path"
    ],
-   "commit": "b95340d24a37ac8b76b7934ff9508ff58f577a96",
-   "sha256": "12f03mpm7iqas25h8miqzd3jpf16flk5kiw3yhmqb6lpinaxijg8"
+   "commit": "edf18b93cceb5cf00e1006d0034663ef4d9fdc11",
+   "sha256": "0l0lb3in80p9hgqqbrjrnbcjb2vqxw4qxgxl42vz6kvx77fk77j7"
   },
   "stable": {
    "version": [
     3,
     2,
-    1
+    2
    ],
    "deps": [
     "all-the-icons",
     "dash",
     "shrink-path"
    ],
-   "commit": "b59802efba1215bb861621deba0030cfda2796ed",
-   "sha256": "1ji15n2rdp7bjg5iq9im6c4m12k24kqp85i3n1m9npihrb4arh54"
+   "commit": "1ecf8fcd779c3ef7472f532e0f7843b3ad9682c7",
+   "sha256": "08zvi1a6hiii3sw8fk0x26jv7vgzy04aal8zvcbwaaczl063vark"
   }
  },
  {
@@ -23607,11 +23601,11 @@
   "repo": "niklaseklund/dtache",
   "unstable": {
    "version": [
-    20220209,
-    1903
+    20220320,
+    1338
    ],
-   "commit": "9b39e9ebbfd19bae1b0b30e98b574f0e8a952bec",
-   "sha256": "0jx228qzqmw3ncrjqdd6jhphl6j58iyg7knmk6favbsnr3nl2y54"
+   "commit": "e7d143df8a8f88cbbe0fa023cd1fc30219598d88",
+   "sha256": "02bpghhjcgfgcrlkvsrj652ki558pf9q5vj6j056lalfhcrckpvd"
   },
   "stable": {
    "version": [
@@ -23815,8 +23809,8 @@
     20210909,
     1010
    ],
-   "commit": "9b8c6cb907d3516014450317304e4ef92853b04a",
-   "sha256": "1cv856hh3wqzsvw8qbbvm57j7dapldz73h8af5n7dv65gjrvkydg"
+   "commit": "33d625d08bcf596a6c309d791a2cab70f2b8abce",
+   "sha256": "1pak38z3bq35b21lz3wm0jvhjznffhi7i6h9nvs1qcf9s7frw2b6"
   },
   "stable": {
    "version": [
@@ -25473,8 +25467,8 @@
   "repo": "joaotavora/eglot",
   "unstable": {
    "version": [
-    20220318,
-    1054
+    20220324,
+    1606
    ],
    "deps": [
     "eldoc",
@@ -25484,8 +25478,8 @@
     "seq",
     "xref"
    ],
-   "commit": "f77518711507810b779d87190d0ca0183fc02e10",
-   "sha256": "0jab7f92blc4gh5bpg1vcc42ly5m29zgl7ffymssypk32vbig0sd"
+   "commit": "03fc783c4b701fc8c19096b7167b73bd5d8f63a8",
+   "sha256": "1w2j3rrbgh1mffhzbjgm3hcvijmfdcfp06pkgnacfi9dydwcap62"
   },
   "stable": {
    "version": [
@@ -25654,8 +25648,8 @@
   "repo": "millejoh/emacs-ipython-notebook",
   "unstable": {
    "version": [
-    20211225,
-    1355
+    20220324,
+    204
    ],
    "deps": [
     "anaphora",
@@ -25666,8 +25660,8 @@
     "websocket",
     "with-editor"
    ],
-   "commit": "6063cee7fb0bdefa22fb05e4b17e58631f8187d6",
-   "sha256": "0kfl8jv9lkp92c811r1qdw1xw23pd8ga2v9j7bizx9hvvnh8nc7j"
+   "commit": "e04e1e19c63667e6847ae6341ab7fc7488f5eb8c",
+   "sha256": "16f1ka02n06li4griyrviv9bwzvj4s5fk7i2kqa5mkg0gibxmawc"
   }
  },
  {
@@ -25911,8 +25905,8 @@
     20220115,
     34
    ],
-   "commit": "abe86793f0684a51ed895c43775a964a6900504e",
-   "sha256": "01ixs3rksm4y66q27d69nkj87k1l214fkixkh6yr5rv3xfd7jr5b"
+   "commit": "83bd1378ce4a920ce708e15f1d2caafe30d41a79",
+   "sha256": "1xpk4c3m5d89n2v2xfn55mj2qv60pb0rpx8ghbcsdyd04ir1llp6"
   },
   "stable": {
    "version": [
@@ -25938,8 +25932,8 @@
     "hercules",
     "org-ql"
    ],
-   "commit": "99f4d9d38b8e6a5b3f32bd4f6a3c7f68c2523dd9",
-   "sha256": "1lf74clkv1iq14xd07ar0k1nl7ws5111d6lh8yqn34c80gbj10hn"
+   "commit": "dd7edc12568902561c8939e389626b3f0c7f6312",
+   "sha256": "0zc6d58plwnmmf0k0dgklfaya5k6ai6gmabpjl5n16r50x39jafs"
   }
  },
  {
@@ -25957,8 +25951,8 @@
     "el-secretario",
     "elfeed"
    ],
-   "commit": "99f4d9d38b8e6a5b3f32bd4f6a3c7f68c2523dd9",
-   "sha256": "1lf74clkv1iq14xd07ar0k1nl7ws5111d6lh8yqn34c80gbj10hn"
+   "commit": "dd7edc12568902561c8939e389626b3f0c7f6312",
+   "sha256": "0zc6d58plwnmmf0k0dgklfaya5k6ai6gmabpjl5n16r50x39jafs"
   }
  },
  {
@@ -25976,8 +25970,8 @@
     "el-secretario",
     "org-ql"
    ],
-   "commit": "99f4d9d38b8e6a5b3f32bd4f6a3c7f68c2523dd9",
-   "sha256": "1lf74clkv1iq14xd07ar0k1nl7ws5111d6lh8yqn34c80gbj10hn"
+   "commit": "dd7edc12568902561c8939e389626b3f0c7f6312",
+   "sha256": "0zc6d58plwnmmf0k0dgklfaya5k6ai6gmabpjl5n16r50x39jafs"
   }
  },
  {
@@ -25995,8 +25989,8 @@
     "el-secretario",
     "notmuch"
    ],
-   "commit": "99f4d9d38b8e6a5b3f32bd4f6a3c7f68c2523dd9",
-   "sha256": "1lf74clkv1iq14xd07ar0k1nl7ws5111d6lh8yqn34c80gbj10hn"
+   "commit": "dd7edc12568902561c8939e389626b3f0c7f6312",
+   "sha256": "0zc6d58plwnmmf0k0dgklfaya5k6ai6gmabpjl5n16r50x39jafs"
   }
  },
  {
@@ -26015,8 +26009,8 @@
     "el-secretario",
     "org-ql"
    ],
-   "commit": "99f4d9d38b8e6a5b3f32bd4f6a3c7f68c2523dd9",
-   "sha256": "1lf74clkv1iq14xd07ar0k1nl7ws5111d6lh8yqn34c80gbj10hn"
+   "commit": "dd7edc12568902561c8939e389626b3f0c7f6312",
+   "sha256": "0zc6d58plwnmmf0k0dgklfaya5k6ai6gmabpjl5n16r50x39jafs"
   }
  },
  {
@@ -26627,8 +26621,8 @@
    "deps": [
     "elfeed"
    ],
-   "commit": "b143f8453aed2053e8fc6f05cef6233797408546",
-   "sha256": "1yvr3fg5dx0z6h7jbv3fvn5ccw5grpcaj2ynp7zri5y388g160ql"
+   "commit": "26ff3573efce3cb66c8814854a2983a69683af09",
+   "sha256": "0wqv4r1s7py81cx4jcih0s6gqrg9xb8ycfkky32x0h64vq906c0y"
   }
  },
  {
@@ -27481,11 +27475,11 @@
   "repo": "twlz0ne/elpl",
   "unstable": {
    "version": [
-    20200821,
-    1052
+    20220314,
+    1353
    ],
-   "commit": "ca6a6237681c641d5137d58e52f884dec0da6349",
-   "sha256": "0nh300bn5wc753dpyi5p8ihgm173h07mg04fryz5w173xxqqhj8c"
+   "commit": "32eaec0fc7d20b8acbd4d459bfb8f8b72d75bb66",
+   "sha256": "1ggb7kx29pg6jph0xrkg00ybqasbak9bld2z2pl0vh1a61bv8vm4"
   }
  },
  {
@@ -27496,8 +27490,8 @@
   "repo": "jorgenschaefer/elpy",
   "unstable": {
    "version": [
-    20220318,
-    2201
+    20220322,
+    41
    ],
    "deps": [
     "company",
@@ -27506,8 +27500,8 @@
     "s",
     "yasnippet"
    ],
-   "commit": "d3df7021adab256eec679b833256352753c07b88",
-   "sha256": "0wjpj7ddyb6krpqglp4fp4vgys2j7aca22hzfn4sbhjb8mrqvmns"
+   "commit": "1746e7009000b7635c0ea6f1559018143aa61642",
+   "sha256": "120xzzaa8jxls3lri6d53zq6gafnkc6d9mlg09an334kkmh8k2fc"
   },
   "stable": {
    "version": [
@@ -27810,20 +27804,20 @@
   "repo": "emacscollective/elx",
   "unstable": {
    "version": [
-    20210918,
-    1436
+    20220321,
+    1200
    ],
-   "commit": "a457a596401dc5caa9c9a2ebb627bd4af0607780",
-   "sha256": "0670dxmvy38rl3mh2gh2ab8hp4y7z90kg3w340mfgx50fbwbcfs4"
+   "commit": "fb5fe4e017d5a10a9ae4c9e17d6a9c8ac656530a",
+   "sha256": "1rhrvn9vmb00makvg2gdaaakg76wpsl7spn402hyzgg7jhmqhfgs"
   },
   "stable": {
    "version": [
     1,
     5,
-    0
+    1
    ],
-   "commit": "a457a596401dc5caa9c9a2ebb627bd4af0607780",
-   "sha256": "0670dxmvy38rl3mh2gh2ab8hp4y7z90kg3w340mfgx50fbwbcfs4"
+   "commit": "fb5fe4e017d5a10a9ae4c9e17d6a9c8ac656530a",
+   "sha256": "1rhrvn9vmb00makvg2gdaaakg76wpsl7spn402hyzgg7jhmqhfgs"
   }
  },
  {
@@ -28162,11 +28156,11 @@
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20220314,
-    2324
+    20220326,
+    56
    ],
-   "commit": "5a74f42bd0031b28ee30b64fcb24717ceae8a030",
-   "sha256": "15g9mm1k4c0qbf9y3fcgsmkxzi4wh3hi6nb62rim2ackxw9f4ndp"
+   "commit": "b80d96ce0ab79e73829322e46c6d7493eb2b8c34",
+   "sha256": "1jsynjl0y7w0jqxqlibg8m4rwzv9lxj443m6dlac6zncz8plnizp"
   },
   "stable": {
    "version": [
@@ -28185,15 +28179,15 @@
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20220309,
-    1530
+    20220321,
+    239
    ],
    "deps": [
     "consult",
     "embark"
    ],
-   "commit": "5a74f42bd0031b28ee30b64fcb24717ceae8a030",
-   "sha256": "15g9mm1k4c0qbf9y3fcgsmkxzi4wh3hi6nb62rim2ackxw9f4ndp"
+   "commit": "b80d96ce0ab79e73829322e46c6d7493eb2b8c34",
+   "sha256": "1jsynjl0y7w0jqxqlibg8m4rwzv9lxj443m6dlac6zncz8plnizp"
   },
   "stable": {
    "version": [
@@ -29097,8 +29091,8 @@
    "deps": [
     "closql"
    ],
-   "commit": "4bb8a13a43e30798e27c80174169ff955bf2b631",
-   "sha256": "10arkzdqdc1kzizhxa4n28fjmaamz8gdnn1lf79327p7qi3cz7np"
+   "commit": "475bfb19e293edcdbeb23d30b2e4954ca7ab8f39",
+   "sha256": "0f4p5xrlsfmsn61xvh3mx9y84bklsyjz6jgkdajiyd7wrmhlyjzf"
   },
   "stable": {
    "version": [
@@ -29758,8 +29752,8 @@
     20200914,
     644
    ],
-   "commit": "2816605bfdc24c93d8801016d31beeed7608ad02",
-   "sha256": "0bq2hdfy86l4yby9nrf84rz521n6y0axfyvl4sw8fg5dpmx062yp"
+   "commit": "724723ed0a6b179398f4105f5eb5ea088d1bac4a",
+   "sha256": "0qzg5qhf3p4ifspbz6l1yj4fl6sdgbi74kprql20sx9y58dyhamd"
   },
   "stable": {
    "version": [
@@ -29783,18 +29777,18 @@
     20220215,
     1844
    ],
-   "commit": "e3deb7168cc89e391a18b77d6e09abb7c2a13f00",
-   "sha256": "1jz15kzbk74bbnmb58jdzrq24ajzfd0lqzwy32krcx6971vx8s49"
+   "commit": "510b025db164ec18e49117d070f4e08ebe8f4da1",
+   "sha256": "1wliqzp5nw07qxmy9024i2dmbidn9216niz09299q9z447raisp3"
   },
   "stable": {
    "version": [
     25,
     0,
     -1,
-    1
+    2
    ],
-   "commit": "3c68ceea1f93119bed871866c690fbf5a95048c1",
-   "sha256": "0i45r682i93b71jjhixq450lpkl6kbm8gi4f73g22k88w1lj1rmq"
+   "commit": "85d0a8366e64f8272e332a63a2cba59afa3f7eb9",
+   "sha256": "0nln44fd5kxjsgr0k95xn46jshp035s66rna7gb0lsm2iggcfwy8"
   }
  },
  {
@@ -30316,26 +30310,26 @@
   "repo": "Phundrak/eshell-info-banner.el",
   "unstable": {
    "version": [
-    20220114,
-    1021
+    20220326,
+    933
    ],
    "deps": [
     "s"
    ],
-   "commit": "247d8bf4dd93d796c41c0f60947cc77b73b99e83",
-   "sha256": "02xni607801764pwnhj0g3mvl1pg5mr0kvg6mbgxxwjpjcv6cndf"
+   "commit": "9c17e92f0229c9002e071842a88396c3f2439d72",
+   "sha256": "08kqqlvia3hzl9yq5yia92a27rk3fsahdizlf7rpywkmj5aix43l"
   },
   "stable": {
    "version": [
     0,
     8,
-    6
+    7
    ],
    "deps": [
     "s"
    ],
-   "commit": "d4033120c1259c454aaba21eb1c297b0507b34d4",
-   "sha256": "0f1zgbgzfc6djr3h5lkw9z614wcr5sfz77lfya31brpbiqpvqz6d"
+   "commit": "9c17e92f0229c9002e071842a88396c3f2439d72",
+   "sha256": "08kqqlvia3hzl9yq5yia92a27rk3fsahdizlf7rpywkmj5aix43l"
   }
  },
  {
@@ -33020,15 +33014,15 @@
   "repo": "meain/evil-textobj-tree-sitter",
   "unstable": {
    "version": [
-    20220306,
-    711
+    20220325,
+    1401
    ],
    "deps": [
     "evil",
     "tree-sitter"
    ],
-   "commit": "f3b3e9554e5ecae55200454804e183e268b4a6fc",
-   "sha256": "0aiy0bkffnq5g7a7ay4jwkp7whx211ybnrh590vl5bd9mnasmxxj"
+   "commit": "d488792ee1ceadf3ae4a8b7b93ca3a88d36111cc",
+   "sha256": "0mwxv0al1i8vplsh2bl8y5vl9zga6zlz6f8mjbbm6gvcnzpbz5ff"
   }
  },
  {
@@ -33057,8 +33051,8 @@
   "repo": "ethan-leba/tree-edit",
   "unstable": {
    "version": [
-    20220317,
-    29
+    20220319,
+    1652
    ],
    "deps": [
     "avy",
@@ -33067,8 +33061,8 @@
     "tree-edit",
     "tree-sitter"
    ],
-   "commit": "5961b738e30be007cb0fe984a76e406e0854c006",
-   "sha256": "17lfs5qqm2gjj40s3r6j1438zvrcfbsz6bxwn9z6flz6idj7ca0n"
+   "commit": "63816d614e6e2112c2f26e65afd7440f022ba2ad",
+   "sha256": "1c0s9hsm5wisikgxzskmnkin0r2vs9yc5yhgkjrsrvaiiv05g9ip"
   }
  },
  {
@@ -37203,14 +37197,14 @@
   "repo": "DamienCassou/flycheck-hledger",
   "unstable": {
    "version": [
-    20210119,
-    1000
+    20220323,
+    726
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "0eeaa707b74f96761404daa2f807fbd7af904b75",
-   "sha256": "15xwnxvda3kj81q2rm8cz2qj17l9cwjqak4y6v02cv37nax0jmfh"
+   "commit": "87b275b9b3d476b5f458e85e760f3f7fa3e66775",
+   "sha256": "0l4xqrjzz2spld624zsnnx7bqsiyqhfd3wixcjh7rjshiaf5vhb5"
   },
   "stable": {
    "version": [
@@ -39330,6 +39324,30 @@
    "sha256": "1f4nigl65g1g5w15ddf33ypk2b07xph964pkdq1bw81451vmvzhn"
   }
  },
+ {
+  "ename": "flymake-markdownlint",
+  "commit": "0cdb9c33a827d870da79a63d3c0b923fb5b02073",
+  "sha256": "1myfk8pk02svr6506ccgs4qhcgq89jhyf91hpwvf1jfc1icr1ph6",
+  "fetcher": "github",
+  "repo": "shaohme/flymake-markdownlint",
+  "unstable": {
+   "version": [
+    20220320,
+    1208
+   ],
+   "commit": "59e3520668d9394c573e07b7980a2d48d9f6086c",
+   "sha256": "1d51gfk0yw9hxr3i48v7b7g3zh2pdwlygxy2gdcjcy4a4ih1014s"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    3
+   ],
+   "commit": "59e3520668d9394c573e07b7980a2d48d9f6086c",
+   "sha256": "1d51gfk0yw9hxr3i48v7b7g3zh2pdwlygxy2gdcjcy4a4ih1014s"
+  }
+ },
  {
   "ename": "flymake-nasm",
   "commit": "003b8973f810f771da88e30b4aa7457967f21364",
@@ -40484,8 +40502,8 @@
   "repo": "magit/forge",
   "unstable": {
    "version": [
-    20220318,
-    2335
+    20220326,
+    908
    ],
    "deps": [
     "closql",
@@ -40498,8 +40516,8 @@
     "transient",
     "yaml"
    ],
-   "commit": "de8856738f5c5d5b77349709c42329c1e23c0da5",
-   "sha256": "16bchyf9dnax0cd0v45scyw7jwmmdaxaam9ss04gn8grw5drjdvr"
+   "commit": "2aaf4462e868acf6eca95e5ca2c3693c3f059c2b",
+   "sha256": "16d3zcjwxhy18jhgcznwx643v9fc93yxb6fxgkasrzb0dlxrhhwq"
   },
   "stable": {
    "version": [
@@ -40554,15 +40572,15 @@
   "repo": "lassik/emacs-format-all-the-code",
   "unstable": {
    "version": [
-    20211119,
-    1042
+    20220322,
+    1003
    ],
    "deps": [
     "inheritenv",
     "language-id"
    ],
-   "commit": "6200b91d9151b3177a676d30edd948266292bcc1",
-   "sha256": "1d3mqajajr1jqkv4rnc3iwfdpipv9lk14hw4g7y8sli17l286k16"
+   "commit": "eb2a7fa6da15d23b57921218a36ac67d523e81f1",
+   "sha256": "1lf719fifgaci4hirz1bdnf918ijmkp017ynmlg1gq0lfx7ay7gj"
   },
   "stable": {
    "version": [
@@ -41323,8 +41341,8 @@
    "deps": [
     "cl-lib"
    ],
-   "commit": "1945b8f54cd62c7d6dd811586ee21bf43d6794a6",
-   "sha256": "1ladvdxi6bbjy5lspvmb0yl8vjnl0j8fq5jrn5wnfwwq3q9fb07p"
+   "commit": "cd194eebbf3bfc8ab795b41f99613faae342df34",
+   "sha256": "1qj9wvggyakp0v1yyr2fkj13ddgjj67g0fad2yk1xma44d454xfm"
   },
   "stable": {
    "version": [
@@ -41923,28 +41941,28 @@
   "repo": "emacs-geiser/geiser",
   "unstable": {
    "version": [
-    20220315,
-    2208
+    20220324,
+    51
    ],
    "deps": [
     "project",
     "transient"
    ],
-   "commit": "b0ce078b86ea8d52a2608af4217ae80d9bf0cfab",
-   "sha256": "1lvnk71fb4qkh8a7h7spsdhmc9nnj1lwgp9wr3c2fgzjqsl62kgr"
+   "commit": "cbfab92584072ba0e1c4119612a8438db61ecbf6",
+   "sha256": "1gxa5ba5n7k169klg3zyrl8ywyljmcp006x2fql3s7awz0c98rw0"
   },
   "stable": {
    "version": [
     0,
     23,
-    1
+    2
    ],
    "deps": [
     "project",
     "transient"
    ],
-   "commit": "b0ce078b86ea8d52a2608af4217ae80d9bf0cfab",
-   "sha256": "1lvnk71fb4qkh8a7h7spsdhmc9nnj1lwgp9wr3c2fgzjqsl62kgr"
+   "commit": "bc0dde310492de733f9ec528d7aeddd57093d05e",
+   "sha256": "1gxa5ba5n7k169klg3zyrl8ywyljmcp006x2fql3s7awz0c98rw0"
   }
  },
  {
@@ -42098,25 +42116,26 @@
   "repo": "emacs-geiser/guile",
   "unstable": {
    "version": [
-    20220316,
-    2111
+    20220323,
+    2352
    ],
    "deps": [
     "geiser"
    ],
-   "commit": "aa48110d69b018f03dbff0aa9e830111fef71da4",
-   "sha256": "1v9f90smnk41nz1pjy5mwz199y8p4qar3llgaryzxr7s4wg2v9wi"
+   "commit": "c641fcc50b6b86ca95743122b5206cdcd475f96e",
+   "sha256": "18m5ldj4r4c2hxgvv5b4azl90r8az1kn5f3s913h971asyv4wx06"
   },
   "stable": {
    "version": [
     0,
-    23
+    23,
+    2
    ],
    "deps": [
     "geiser"
    ],
-   "commit": "aa48110d69b018f03dbff0aa9e830111fef71da4",
-   "sha256": "1v9f90smnk41nz1pjy5mwz199y8p4qar3llgaryzxr7s4wg2v9wi"
+   "commit": "c641fcc50b6b86ca95743122b5206cdcd475f96e",
+   "sha256": "18m5ldj4r4c2hxgvv5b4azl90r8az1kn5f3s913h971asyv4wx06"
   }
  },
  {
@@ -42417,16 +42436,16 @@
   "repo": "thisch/gerrit.el",
   "unstable": {
    "version": [
-    20220208,
-    2103
+    20220323,
+    1105
    ],
    "deps": [
     "dash",
     "magit",
     "s"
    ],
-   "commit": "bd0349236baacfdcdf82cb33c9ba45f451b9b255",
-   "sha256": "1ng68lc1z0rs23qprbwi8j1kj1162k0ckj4i9k6kff671i4f7lkm"
+   "commit": "b7603d14f3869e1fba6265bd8255469a47be7357",
+   "sha256": "1hshq5bv3cmd04mkq8lckk9cnmjlhb4l34wapgpqrsyhfnz18zxw"
   }
  },
  {
@@ -42717,28 +42736,28 @@
   "repo": "magit/ghub",
   "unstable": {
    "version": [
-    20220310,
-    1436
+    20220325,
+    1028
    ],
    "deps": [
     "let-alist",
     "treepy"
    ],
-   "commit": "bd6e02b884368f26aeef9fd67107809f355c2c3d",
-   "sha256": "0qaz0p7178xd4rs5wxw01804dhnzg9c0dbxlvddm66s6l31baij5"
+   "commit": "fdf2e5bb9ba34216d6a76444c1889863db447b29",
+   "sha256": "03c1934gck19gmhmy1cv3m2fma7f9pxi9l7p1pcz7iy1x6cyi6bm"
   },
   "stable": {
    "version": [
     3,
     5,
-    5
+    6
    ],
    "deps": [
     "let-alist",
     "treepy"
    ],
-   "commit": "6662865449a4c68c03e3a8257aee0ae5318b0fbd",
-   "sha256": "1px27nh4cr3r16qmvig72jdirjzllvm2m4dzm59kfznhg3rf7vj0"
+   "commit": "2e1cf8c1410be8b1d5a81bff1cfac70a3f621b92",
+   "sha256": "1pw1rjrvvanlcxv3rb64s2p646zfaipp7h7v8djlrrnlgy6mwbqd"
   }
  },
  {
@@ -43090,8 +43109,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "0b3b18452cf7b72e067451a453c55c44cf1d8c89",
-   "sha256": "0g8p4pjvijrkwj4x9wqkjqr63l92nfz6cbfxlw67xjlfilclmjlj"
+   "commit": "b1702991eec2c068d282fc2f1bd665726a14e10d",
+   "sha256": "0gyvbhwm5x7wgm4cdp3v0h8vv5vkw066fmwsvlvgyqqppkq5pqz3"
   },
   "stable": {
    "version": [
@@ -43510,14 +43529,14 @@
   "repo": "pidu/git-timemachine",
   "unstable": {
    "version": [
-    20210528,
-    908
+    20220324,
+    1057
    ],
    "deps": [
     "transient"
    ],
-   "commit": "3381797bcbf906b18dff654a2361032d2d01b4a3",
-   "sha256": "05pyjhi26charkjy0mhvigd72rvb4s1s8imycfynf0fmjy7f7n7x"
+   "commit": "ca09684e94767cc0b2339b77b778b4de4f9d104f",
+   "sha256": "13zs30sr8fkxar883va9xbfcl27m7jf02g63rq09gccjfw670r7z"
   },
   "stable": {
    "version": [
@@ -43773,16 +43792,30 @@
   "repo": "akirak/github-linguist.el",
   "unstable": {
    "version": [
-    20220311,
-    827
+    20220324,
+    548
+   ],
+   "deps": [
+    "async",
+    "map",
+    "project"
+   ],
+   "commit": "6e3fc58a465e6726dcba6da038f959028c62223b",
+   "sha256": "1zli3xzp44c61jrg0fn7h39ianxjp2r24sswm3i99hnx052pp8fp"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    1
    ],
    "deps": [
     "async",
     "map",
     "project"
    ],
-   "commit": "3f3f5c93f80ec664d7ffadbeb9d30bd4c2741fa4",
-   "sha256": "10sw9i6r07f5d23qdsy2yk2a29mvzcsrlhnbv8wk1iw8691pkd69"
+   "commit": "6e3fc58a465e6726dcba6da038f959028c62223b",
+   "sha256": "1zli3xzp44c61jrg0fn7h39ianxjp2r24sswm3i99hnx052pp8fp"
   }
  },
  {
@@ -44210,15 +44243,15 @@
   "repo": "Kinneyzhang/gkroam",
   "unstable": {
    "version": [
-    20210914,
-    1311
+    20220326,
+    521
    ],
    "deps": [
     "company",
     "db"
    ],
-   "commit": "a9c9034a8fa3c08ec3097ae40e227d400d766db9",
-   "sha256": "1fc8srqvygiv3h2hw31vy20ip6kbm2m1aq5imx01fw9qig7xfv47"
+   "commit": "38f517ac2894b16e6cf983b93ee96762fffa152a",
+   "sha256": "1ag1cpyljid237ki91zq68chyaalskibadz7af3abaa00d4lvf9v"
   },
   "stable": {
    "version": [
@@ -44534,8 +44567,8 @@
     20220102,
     1637
    ],
-   "commit": "d1a6a606dcb389a7c91a6b0d9fb995434df561be",
-   "sha256": "1p1nbgr4ffpp7plllsimshjr9ykcz27afz6fq1xqpnbslryi0bag"
+   "commit": "57be3c7addec31e226a5a27aa553e996f9c684e3",
+   "sha256": "04w11gsg91mvr2bpa70rip8rn6ir9wmgpj6078hlx4dhx0fj7c00"
   },
   "stable": {
    "version": [
@@ -44656,11 +44689,11 @@
   "repo": "unhammer/gnus-recent",
   "unstable": {
    "version": [
-    20210920,
-    902
+    20220324,
+    2011
    ],
-   "commit": "dfa0e687601e78d6be82530413cb00edb1a39889",
-   "sha256": "021rq3qp3544abqzr8cdsblpqh8yh2ss3f9gsf5sifckz7127h0s"
+   "commit": "a0ace8ea6e62a6b79a18149fbd560c6948a8103b",
+   "sha256": "0z1ad57kb0xbm8568cs6wwsgv9zbzs0skjvc12y83j5say3gwlgy"
   },
   "stable": {
    "version": [
@@ -45376,11 +45409,11 @@
   "repo": "lorniu/go-translate",
   "unstable": {
    "version": [
-    20220130,
-    138
+    20220321,
+    210
    ],
-   "commit": "b6a5842fdd08872d9243375c46cd549f1399e5b8",
-   "sha256": "1570b0v4dr745hwvw20byzhkhn4cr1v2g0n3zalh4j8wq1qkb0cw"
+   "commit": "2616a4c2e26827ecba0f2576d26b01a63546b452",
+   "sha256": "00bs8alcd2hj4c2yz1m6h1h0zddy9vicmhvipz5q1lsmnbaamwmr"
   },
   "stable": {
    "version": [
@@ -45991,8 +46024,8 @@
     "magit-popup",
     "s"
    ],
-   "commit": "4cce99f9ab081fd98e4e39733b0bfe2269c83de1",
-   "sha256": "0vlxzywqnp4wl12kv6i07ipxl8ba3cvi3mx35d88g2q4hs8jzvs0"
+   "commit": "fcb4f7ccee1a01bd759c3d4e7331d40c61a1feca",
+   "sha256": "1qdlmj8gpsc5365kplm0wif93y8bwfnya47y013nqjk748ins8vv"
   },
   "stable": {
    "version": [
@@ -46636,11 +46669,11 @@
   "repo": "seagle0128/grip-mode",
   "unstable": {
    "version": [
-    20220311,
-    1034
+    20220323,
+    1519
    ],
-   "commit": "d49af7a21a1f81d809566755085679bbc7d794a5",
-   "sha256": "08n9bv5dxygkk8yxm58sha5ds6bcg3zhw4fradwcxs7pcdjlpabi"
+   "commit": "3b06e0f594efc5d835eb30a4b89ad951e7b4d7a1",
+   "sha256": "026r6wh0plpwb6ag05ysfhcsw7l4001xwb7wqw1xchxh7jhvpmdy"
   },
   "stable": {
    "version": [
@@ -47744,11 +47777,11 @@
   "repo": "haskell/haskell-mode",
   "unstable": {
    "version": [
-    20220312,
-    1521
+    20220324,
+    1803
    ],
-   "commit": "5750f74d892ecc8f34ad8c73e75f78bfb3a86303",
-   "sha256": "1ivizlymkz4ciyyyd8l6y0cdrj72qbymagzmqivq8gxak9wyh71p"
+   "commit": "b1505b727b1fb8ae352e59dc90ec6dd05369ce32",
+   "sha256": "1a2znlg42jg5v2ml1n6a5chrh4365kppfrrd2y6f8rk4x6jwr6mx"
   },
   "stable": {
    "version": [
@@ -48054,29 +48087,28 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20220313,
-    937
+    20220319,
+    1850
    ],
    "deps": [
     "helm-core",
     "popup"
    ],
-   "commit": "46008f69fded4fe7e3cba942a8c7ce91a3cf1187",
-   "sha256": "1447v3f2r0qyd0hkqcl1mp7xm82d31bdf0h2r3km7gf9sfvlhfl9"
+   "commit": "5e035c9193bf1e1d4bb709794a154957544dcfc7",
+   "sha256": "1my6c87ia7h99dbbbw1yxcmgacwss1j36rf3swn3k2ab6k34hsf4"
   },
   "stable": {
    "version": [
     3,
     8,
-    4
+    5
    ],
    "deps": [
-    "async",
     "helm-core",
     "popup"
    ],
-   "commit": "08c4ad8e80394c8bc2c0d50429bce765f03826db",
-   "sha256": "0kfw83jz44b30v5rzvrx4ish62rkvacxd4s64xmf18h2342nrzi0"
+   "commit": "5e035c9193bf1e1d4bb709794a154957544dcfc7",
+   "sha256": "1my6c87ia7h99dbbbw1yxcmgacwss1j36rf3swn3k2ab6k34hsf4"
   }
  },
  {
@@ -48961,26 +48993,26 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20220217,
-    812
+    20220319,
+    1850
    ],
    "deps": [
     "async"
    ],
-   "commit": "46008f69fded4fe7e3cba942a8c7ce91a3cf1187",
-   "sha256": "1447v3f2r0qyd0hkqcl1mp7xm82d31bdf0h2r3km7gf9sfvlhfl9"
+   "commit": "5e035c9193bf1e1d4bb709794a154957544dcfc7",
+   "sha256": "1my6c87ia7h99dbbbw1yxcmgacwss1j36rf3swn3k2ab6k34hsf4"
   },
   "stable": {
    "version": [
     3,
     8,
-    4
+    5
    ],
    "deps": [
     "async"
    ],
-   "commit": "08c4ad8e80394c8bc2c0d50429bce765f03826db",
-   "sha256": "0kfw83jz44b30v5rzvrx4ish62rkvacxd4s64xmf18h2342nrzi0"
+   "commit": "5e035c9193bf1e1d4bb709794a154957544dcfc7",
+   "sha256": "1my6c87ia7h99dbbbw1yxcmgacwss1j36rf3swn3k2ab6k34hsf4"
   }
  },
  {
@@ -49144,14 +49176,14 @@
   "repo": "emacs-helm/helm-dictionary",
   "unstable": {
    "version": [
-    20201006,
-    1511
+    20220319,
+    955
    ],
    "deps": [
     "helm"
    ],
-   "commit": "b316a1d55e58645d59a84d33851d46fab3cd54b5",
-   "sha256": "0rggi6jd5f6dp50d08k9xba470drlhg9qa5a0y3cy4y2nlq0y7rn"
+   "commit": "69f1e5bf03d67c9e5cb0065e702e8c311ac9d3db",
+   "sha256": "0haq758rxayl4qwyxm44w7mq1s5g0gpfxspd0q9c546qvws4kwrr"
   }
  },
  {
@@ -49199,8 +49231,8 @@
     "cl-lib",
     "helm"
    ],
-   "commit": "281523f9fc46cf00fafd670ba5cd16552a607212",
-   "sha256": "1bqavj5ljr350dckyf39i9plkb0rbhyd17ka94n2g6daapgpq0x6"
+   "commit": "06654656d3ad502742056d9030dd59e0da984764",
+   "sha256": "17647v4wqia35x90ph47cv76mr5c1vym1p61jmrmasdp0cm06bv3"
   },
   "stable": {
    "version": [
@@ -53809,11 +53841,11 @@
   "repo": "ideasman42/emacs-hl-prog-extra",
   "unstable": {
    "version": [
-    20220211,
-    548
+    20220324,
+    16
    ],
-   "commit": "aaa9cd5085c13cbbfa41648ca4134a1699e64d5e",
-   "sha256": "1pbhyskam5jklglrqmzqdfzs5vgh8qykp3ihr9q4rsmh2wypxy4g"
+   "commit": "3312497ddfc7b7bc0e773ae98fc02477a4b0c7a0",
+   "sha256": "1n436z6dg7c1vw6sl5bswny059d2629yx9cvlkf076xg8dmlhwdv"
   }
  },
  {
@@ -53846,20 +53878,20 @@
   "repo": "tarsius/hl-todo",
   "unstable": {
    "version": [
-    20220317,
-    2321
+    20220323,
+    1714
    ],
-   "commit": "e0ba3e1829aedece7fd54a3c53d4d94376c3e707",
-   "sha256": "1p008l5va3fzdg3yzsz5bd9hc1p5nqa74rryl88d7qyxaq1bxm80"
+   "commit": "c0f0555a6b9f3818f29e6394db0b45d6d5675edf",
+   "sha256": "15sndz0dd8aasg23yp298rlrw17pn73irzn048fmvri8wl8951hv"
   },
   "stable": {
    "version": [
     3,
-    3,
-    0
+    4,
+    1
    ],
-   "commit": "57378bd4511887a815725a7850e1ff2c6e9fda16",
-   "sha256": "0bdwdp8d0g7n0kv6l4h7alya3z6fsfi618dzw5x8f2az3r87yg8y"
+   "commit": "c0f0555a6b9f3818f29e6394db0b45d6d5675edf",
+   "sha256": "15sndz0dd8aasg23yp298rlrw17pn73irzn048fmvri8wl8951hv"
   }
  },
  {
@@ -55044,11 +55076,11 @@
   "repo": "muffinmad/emacs-ibuffer-project",
   "unstable": {
    "version": [
-    20210205,
-    1940
+    20220321,
+    1312
    ],
-   "commit": "2483d2dbd715c4bd892d1fbc968a17a01888cb2d",
-   "sha256": "165g2lsg8apdpn7i36h0x5j80clpjpf3d1d1l8g8ahf5280flcfw"
+   "commit": "bfc0ec1f27b02b8ab816dcfd9073e5d78dae1aed",
+   "sha256": "0x25xzlvqgpf2s00595vbgyk322h74n46x2dbcp2v3158b0cj86c"
   },
   "stable": {
    "version": [
@@ -57105,11 +57137,11 @@
   "repo": "ideasman42/emacs-inkpot-theme",
   "unstable": {
    "version": [
-    20220211,
-    548
+    20220326,
+    733
    ],
-   "commit": "eb3f6deac945e536cdc8ddc09f6021fdbaa645eb",
-   "sha256": "1s0srxvcwv1myba22z0phkrs7da7cn22mgp6m6d01v5zgj03924m"
+   "commit": "a8d0d2ecd4855ba91e21d0481b02dff3755f8afd",
+   "sha256": "0qz91mzfp8ywk9ngaw60q0nczxykanl5sbgf42v9xfgm6fys8yal"
   }
  },
  {
@@ -58524,8 +58556,8 @@
     "ivy",
     "prescient"
    ],
-   "commit": "3dbcef387502d309d130a518a18d48cd2f0e15b7",
-   "sha256": "024l7s0b6apbzanw3cnhjypxnxfinfb5b3nhaabrc138m5pis8j5"
+   "commit": "c5295a9eecbd2935bb57684a4422638e03bf738c",
+   "sha256": "1wfmynbqaqvrkjdncx0wmqxz6v8zlfmqlh5l3h6876jin97i5fbv"
   },
   "stable": {
    "version": [
@@ -60590,8 +60622,8 @@
   "repo": "gcv/julia-snail",
   "unstable": {
    "version": [
-    20220313,
-    633
+    20220325,
+    2038
    ],
    "deps": [
     "dash",
@@ -60600,8 +60632,8 @@
     "spinner",
     "vterm"
    ],
-   "commit": "388c4c9ff915dfd5ded6906b62b76f97d59ada94",
-   "sha256": "1wpaspl09zrj27hw1d4mk935cdhn2cs8jrg53vx7smfppip3ddb3"
+   "commit": "80a2def11e444d8ba2b640d0ea76720cfefccb65",
+   "sha256": "1k5wqlxgijz73qscbdnkaia3ffw55x08xyqmfppvqv1w4gdvr0ya"
   },
   "stable": {
    "version": [
@@ -62108,11 +62140,11 @@
   "repo": "vifon/kmacro-x.el",
   "unstable": {
    "version": [
-    20220317,
-    307
+    20220323,
+    2215
    ],
-   "commit": "f9df322d0c894129ac96e9a4fba03077957157be",
-   "sha256": "10gvrj5qsi6nvldl4rnxxqbwr92b2y53gsx8lk67ljrcq70vqgd1"
+   "commit": "429abd82c97031948b7681197551bb77708bd174",
+   "sha256": "07yxqcq84hlj3h3b66cwlmmk4cfnwb7pfr5lqvgaxywvziv2hqng"
   }
  },
  {
@@ -62551,6 +62583,15 @@
    ],
    "commit": "910e8fa56a0cfe89dae888522f9fec4045d017fb",
    "sha256": "0pghi50ffzlp7igvq81dmrbrwyj9ivl5kkxm47hff7qgb9rvx8n1"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    0
+   ],
+   "commit": "910e8fa56a0cfe89dae888522f9fec4045d017fb",
+   "sha256": "0pghi50ffzlp7igvq81dmrbrwyj9ivl5kkxm47hff7qgb9rvx8n1"
   }
  },
  {
@@ -62693,11 +62734,11 @@
   "repo": "dingansichKum0/lacquer",
   "unstable": {
    "version": [
-    20211005,
-    1517
+    20220321,
+    720
    ],
-   "commit": "3ef4c22982119674861ed61e3302ac3e0f05be2b",
-   "sha256": "0m05qyy0w5k9ycb2ywv222cy99brw2d1gmcan6b4311r04fv9k70"
+   "commit": "0d7d09f7fe22fb0241e91228ce44568ed3e3e798",
+   "sha256": "1xfh4yi5r96vfy0zmr09lkvgzf7v82cs03y3jvflpz75acmbiryh"
   },
   "stable": {
    "version": [
@@ -62894,26 +62935,19 @@
   "repo": "lassik/emacs-language-id",
   "unstable": {
    "version": [
-    20210916,
-    831
-   ],
-   "deps": [
-    "cl-lib"
+    20220321,
+    638
    ],
-   "commit": "906fac7d91994d02120cfb5f547c1d06cea1ad69",
-   "sha256": "1rgf90z6rl5g348s49w39ng7avq2s9qwi7mmpfxi3hjaslazn1jl"
+   "commit": "46a44793a2ac73c7b70f8b4c11818423aa1582e3",
+   "sha256": "0i3qww2lc7kcvw27iwwvi871k81s8jc2rbfbpcnrsy3cnrxx7smd"
   },
   "stable": {
    "version": [
     0,
-    16,
-    1
-   ],
-   "deps": [
-    "cl-lib"
+    18
    ],
-   "commit": "906fac7d91994d02120cfb5f547c1d06cea1ad69",
-   "sha256": "1rgf90z6rl5g348s49w39ng7avq2s9qwi7mmpfxi3hjaslazn1jl"
+   "commit": "c945568a2e40e8d7e9738a534ce54e9ff59779c6",
+   "sha256": "0ny0sicma48snzyhh6xv1zv4vc87mmf4jyacpky3i6mk6gdwxfl8"
   }
  },
  {
@@ -64121,8 +64155,8 @@
     20220209,
     755
    ],
-   "commit": "ce20b1a708224cc01dc267f3f7b76b04b0ee9548",
-   "sha256": "0h81778qq5j18gq8vyynb4x41zczvvprvvnis0xjl1mhpi5z2l72"
+   "commit": "618d98641a4fc1c55d07de72c12754b85da27910",
+   "sha256": "1kvkbj4rpvilxl6w119xh7x9w8xdw4cgnw7gd3vl50krzj9s1ajz"
   },
   "stable": {
    "version": [
@@ -64285,14 +64319,14 @@
   "repo": "noctuid/link-hint.el",
   "unstable": {
    "version": [
-    20211224,
-    1358
+    20220320,
+    1727
    ],
    "deps": [
     "avy"
    ],
-   "commit": "676dac6621e321b33a8d396fa27dd0ea619d21e3",
-   "sha256": "1g9w2ymihs649cck3vm0pb4591jzsyf2b2jfpyrwcxipqw30rj63"
+   "commit": "44e98956e04dfa8e440951c6cc6cefb9e64f1658",
+   "sha256": "0fhs1ha2j4k1pkfhyvc3x2mp9r3xl7slj6y4hqfzgllmhzmr93g0"
   }
  },
  {
@@ -64861,11 +64895,11 @@
   "repo": "jingtaozf/literate-elisp",
   "unstable": {
    "version": [
-    20220103,
-    717
+    20220322,
+    133
    ],
-   "commit": "b17645f2dfdf8d6b945123cafc253b1fc71f336b",
-   "sha256": "1gqk2klypf4r6yx5lvlpsiwn9fb5w3lqm99rq1bkx0iq1qm5aa85"
+   "commit": "dc4f9d64a8483aa6e394178087c589cdefc571e2",
+   "sha256": "08hhp74s56h9k3hlfqky68aiv4qy79gnci46r5nh4mbkrybsijnq"
   },
   "stable": {
    "version": [
@@ -64991,8 +65025,8 @@
     20220208,
     308
    ],
-   "commit": "38864c22bf68c7a8975d1d5b2ba4881f75ac2442",
-   "sha256": "0lwnsxpggp5rwn7z55sgq1ibwzkb61avpna74q3gfjq2ncfx03jr"
+   "commit": "d3c813f90083ee1a146b3e2d96c8bc47b9e7ff7b",
+   "sha256": "18kak48a6zs065xx7q47kqs9hx5n0lbr0a2pvlh1wxhncnh8vgpj"
   },
   "stable": {
    "version": [
@@ -65753,8 +65787,8 @@
     "lsp-mode",
     "lsp-treemacs"
    ],
-   "commit": "01b58674842197eb565fdbaa723e9e536ae6d6ab",
-   "sha256": "1damw69qmgrw7rbsgk7mkni1isgargg17y68s7c4r5x0hg42wksy"
+   "commit": "fda433671f38874f0ebe66c43c64fec14af3f492",
+   "sha256": "1zszzw0a58s1clsvhvqxymivrw2x6p96cxx9pygr8is8f9353hpg"
   },
   "stable": {
    "version": [
@@ -65943,8 +65977,8 @@
   "repo": "emacs-lsp/lsp-java",
   "unstable": {
    "version": [
-    20211124,
-    605
+    20220325,
+    547
    ],
    "deps": [
     "dap-mode",
@@ -65956,8 +65990,8 @@
     "request",
     "treemacs"
    ],
-   "commit": "ce03cb6574566e334c3ce5735458cc3ec1989486",
-   "sha256": "0z18b7xn9rgrs8w485bzw93g1nimfp0616d9xlrj0wc4k1i8vyd4"
+   "commit": "0968038b9aea52ef3bf499e597cf3800d913c059",
+   "sha256": "1rpssrv1avbfq47h23qiymzhzddcxgs77diwq3mavqkxkqrkj3vz"
   },
   "stable": {
    "version": [
@@ -66174,8 +66208,8 @@
   "repo": "emacs-lsp/lsp-mode",
   "unstable": {
    "version": [
-    20220318,
-    1246
+    20220325,
+    1415
    ],
    "deps": [
     "dash",
@@ -66185,8 +66219,8 @@
     "markdown-mode",
     "spinner"
    ],
-   "commit": "c6482c1bbfa366a1fc52c32c03164ac77f297022",
-   "sha256": "0nxjjl7hcbf7br919rkl4q5zixy7r75s08ag98mksbwrfr2mmgm1"
+   "commit": "95a5270ff783af063392286e8f45cf338c5a9765",
+   "sha256": "1sbww4m1pm5n0y3gzsqdggv39ic39gy0l15va5m26pvz9ffd7367"
   },
   "stable": {
    "version": [
@@ -66341,8 +66375,8 @@
     "ht",
     "lsp-mode"
    ],
-   "commit": "d428dbcf1802fbe147271c8dc74b073bd9cd7403",
-   "sha256": "0y31dajhd6jfla4h137k78clvwsfj1pdmgd61ni83yl6ackpvm8c"
+   "commit": "fa6698a6e33880feb16d264172aa665d14cb8a6f",
+   "sha256": "10y3gsc4wawh4rjv25dr10wb65wmwmrz1wnf5qsaglq2c5svhxhy"
   }
  },
  {
@@ -66359,8 +66393,8 @@
    "deps": [
     "lsp-mode"
    ],
-   "commit": "abf4d89ecf2fa0871130df5fce6065b7cf0a2721",
-   "sha256": "1cad09y36bf97mhgg7xncf4m856ys8n7zlbsgag5h5rja1ha71nl"
+   "commit": "ab052be5c4347e909dbfeecc83d43b9d75ccedda",
+   "sha256": "1bdlkqkqssz56kskff2pm2bkdb0bscfbqbd1vk3li20036c5dq05"
   },
   "stable": {
    "version": [
@@ -66633,11 +66667,11 @@
   "repo": "hawk/lux",
   "unstable": {
    "version": [
-    20210607,
-    1130
+    20220121,
+    913
    ],
-   "commit": "d158bb78029705a6ee848f8e00c09ba1f3575564",
-   "sha256": "1dkx6xas7dg07pgk4h3f7cdr6hmccw00qv3fi8l2vj462nd7cr5w"
+   "commit": "4304c89b3c9cccb256655b7d1058d7619e926dc7",
+   "sha256": "1fynv13wv13dzl7s84x6b4sav1im3rhrzds38w4vl1nx2jvgiya4"
   }
  },
  {
@@ -67040,8 +67074,8 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20220318,
-    1627
+    20220326,
+    946
    ],
    "deps": [
     "dash",
@@ -67050,8 +67084,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "0b3b18452cf7b72e067451a453c55c44cf1d8c89",
-   "sha256": "0g8p4pjvijrkwj4x9wqkjqr63l92nfz6cbfxlw67xjlfilclmjlj"
+   "commit": "b1702991eec2c068d282fc2f1bd665726a14e10d",
+   "sha256": "0gyvbhwm5x7wgm4cdp3v0h8vv5vkw066fmwsvlvgyqqppkq5pqz3"
   },
   "stable": {
    "version": [
@@ -67416,8 +67450,8 @@
     "libgit",
     "magit"
    ],
-   "commit": "0b3b18452cf7b72e067451a453c55c44cf1d8c89",
-   "sha256": "0g8p4pjvijrkwj4x9wqkjqr63l92nfz6cbfxlw67xjlfilclmjlj"
+   "commit": "b1702991eec2c068d282fc2f1bd665726a14e10d",
+   "sha256": "0gyvbhwm5x7wgm4cdp3v0h8vv5vkw066fmwsvlvgyqqppkq5pqz3"
   },
   "stable": {
    "version": [
@@ -67565,14 +67599,14 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20220311,
-    1044
+    20220325,
+    1720
    ],
    "deps": [
     "dash"
    ],
-   "commit": "0b3b18452cf7b72e067451a453c55c44cf1d8c89",
-   "sha256": "0g8p4pjvijrkwj4x9wqkjqr63l92nfz6cbfxlw67xjlfilclmjlj"
+   "commit": "b1702991eec2c068d282fc2f1bd665726a14e10d",
+   "sha256": "0gyvbhwm5x7wgm4cdp3v0h8vv5vkw066fmwsvlvgyqqppkq5pqz3"
   },
   "stable": {
    "version": [
@@ -67665,8 +67699,8 @@
   "repo": "alphapapa/magit-todos",
   "unstable": {
    "version": [
-    20210811,
-    459
+    20220326,
+    519
    ],
    "deps": [
     "async",
@@ -67678,8 +67712,8 @@
     "s",
     "transient"
    ],
-   "commit": "12a7b80dc421804450f01a3f23e39dfb618c8bbd",
-   "sha256": "08z33zy50b8rmkzdvlf5555r87dmx7ng49kpm12ja46m7mycclcp"
+   "commit": "67fd80c2f10aec4d5b2a24b5d3d53c08cc1f05dc",
+   "sha256": "00hs3a9hpxmwsrd8xxwn9cpxk69x5ghmxq205aqpr7mjigcg7n2d"
   },
   "stable": {
    "version": [
@@ -69381,11 +69415,11 @@
   "repo": "meow-edit/meow",
   "unstable": {
    "version": [
-    20220313,
-    809
+    20220321,
+    2047
    ],
-   "commit": "57656a69d3c29ddb0d18697491f80674e1097eaf",
-   "sha256": "11iz95lm25vpdc3plpm3h1zlmfmfz08xlman8iqk5fa13636v7hj"
+   "commit": "979acca991cdada7438f360ef0fec573b20f4f96",
+   "sha256": "0m46nil2bbmks6d9zg18246xfwjyghdfsim5fvfhxq39amw5rp9j"
   },
   "stable": {
    "version": [
@@ -70953,11 +70987,11 @@
   "repo": "protesilaos/modus-themes",
   "unstable": {
    "version": [
-    20220316,
-    1159
+    20220325,
+    617
    ],
-   "commit": "87508b4c21343cac910040705fe14f84d2c70d70",
-   "sha256": "1xliizsbdg6hqkyf0fvl03mg95qspzpcsgvnj54cpc8vbyj9xafd"
+   "commit": "03f7046dff86c5342af778ad3f9850af7e950aed",
+   "sha256": "1ab0s4jqav3l66zzgxpx9gr6p0s3d6rhd98jkh3i3hba7qqsjn7x"
   },
   "stable": {
    "version": [
@@ -71406,11 +71440,11 @@
   "repo": "Melchizedek6809/morgentau-theme",
   "unstable": {
    "version": [
-    20220228,
-    2214
+    20220319,
+    1049
    ],
-   "commit": "1efa7fa43f408660fa49a927ff03763354aed5f6",
-   "sha256": "0kl87pgy3zmz2aav80y07lm21rjwlrm2x0hb14mgq412rci287hd"
+   "commit": "a8da5640b4a9b72a3136901d0a1a03071d9fcb00",
+   "sha256": "1ksfw4slhbwsvydb3qvdwlb5nh47zv420akrssavw7527c657rkj"
   }
  },
  {
@@ -71603,8 +71637,8 @@
     20210306,
     1053
    ],
-   "commit": "140ccd7ed9ceb6ce7eebf3b4024f2e78b12bdfa6",
-   "sha256": "111fgfmzdrhin68a0vsr0bf84930af1cscsjc9sc91h2a54lyz6d"
+   "commit": "1b950579e8a422ef3aaaa1e183db330a448f18e5",
+   "sha256": "1gay1s7kgpkml9bk6s9a2srp19g64m57q2cc6r42h89z128wgh0k"
   },
   "stable": {
    "version": [
@@ -71999,22 +72033,22 @@
  },
  {
   "ename": "mu4e-alert",
-  "commit": "855ea20024b606314f8590129259747cac0bcc97",
-  "sha256": "0b74ky51nx75vcrrbabr5cj2cx4yax5kgaq479hjp5yc5mq2q46r",
+  "commit": "9f978bdf14e60dd049a8a0a59b3ef94b17bc1f3a",
+  "sha256": "0jnm0xfw0lnmkl3kcddkkdl11xk55bs7g6mzarcgl44j8mlbwizq",
   "fetcher": "github",
-  "repo": "iqbalansari/mu4e-alert",
+  "repo": "xzz53/mu4e-alert",
   "unstable": {
    "version": [
-    20190418,
-    558
+    20220320,
+    1917
    ],
    "deps": [
     "alert",
     "ht",
     "s"
    ],
-   "commit": "91f0657c5b245a9de57aa38391221fb5d141d9bd",
-   "sha256": "0qr5ww2xj8dibglh175qcq4bdgzs8lylv28hkbijykjshr3pkzn9"
+   "commit": "cfd8bf3edab29ba7babb7cbe75c67aeb15a8a386",
+   "sha256": "1wgfs61x2m9prjnmc0019km177p9ayzyhxxf8py97fckxn2hkwlz"
   },
   "stable": {
    "version": [
@@ -74011,8 +74045,8 @@
     20181024,
     1439
    ],
-   "commit": "f0fd305a5772fe06be9627ddcdcf2950449900b9",
-   "sha256": "0pl0l9dhmiav2x8qbsi52ph7cskq3z43zmgq5jn0bn6dqwzmxizd"
+   "commit": "25cdbae0ee1270a5c8dd6ba67696e29ad8076919",
+   "sha256": "1fwqvjg39l7321ykph3fd8dmkdy4q381jlg1jwr7ynmm285rfs9j"
   },
   "stable": {
    "version": [
@@ -74420,13 +74454,13 @@
    "version": [
     1,
     2,
-    6
+    7
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "e0f8daa7c374cd91d9c4e89cbdda6e0e7fe24317",
-   "sha256": "1098wm46gi15pzh065fpxfjf8lr7jf2sg48yy9yzdi0dwdyz6l4c"
+   "commit": "13414b7a294fa6f35bbeb535cdcab6b256e39da7",
+   "sha256": "1grc5fk7ng4d6i8fwfpm3cb2b19s9sbdjbdn8ybchk7cj45kkl24"
   }
  },
  {
@@ -74753,8 +74787,8 @@
     20220226,
     1200
    ],
-   "commit": "7167b7556cccbb16ec83144a2f2a095b91a6ba02",
-   "sha256": "1i6cmaa530s45sawmfsabr8vvqlnk64bifill070jfzpgilxj7bp"
+   "commit": "8ed6a172b35708428f84f30af44fa81c12852e43",
+   "sha256": "1gknm711bfyvl7mrd0an1rjlw584vrxj8j922wy60j9mrka1wmgz"
   },
   "stable": {
    "version": [
@@ -74922,15 +74956,15 @@
   "url": "https://depp.brause.cc/nov.el.git",
   "unstable": {
    "version": [
-    20220218,
-    1230
+    20220320,
+    1009
    ],
    "deps": [
     "dash",
     "esxml"
    ],
-   "commit": "0a166007f6430564360c31b5c68fca45a0c610d2",
-   "sha256": "0zgycw1bf0f1hf5apl1pmzviw4kizgpfd2gb36fpwky83a4r38xl"
+   "commit": "b6ea69a83fef6c4f547da3a4551ebed2cfe436a7",
+   "sha256": "1jxqwn8ybb61y59p7302ac9ph65xlqyrk8nqmswrr2czm1px7zjb"
   },
   "stable": {
    "version": [
@@ -75266,11 +75300,11 @@
   "repo": "enricoflor/numbex",
   "unstable": {
    "version": [
-    20220206,
-    251
+    20220323,
+    2011
    ],
-   "commit": "21fb1d4c998c914a91302fd5dec85fc803393917",
-   "sha256": "146ln9wbmk9j62klh6yi4b7hfijnnfayr660hvjzyvd4jj0lr8wa"
+   "commit": "c1db2846cf7448307500fec718fab7a02b179c8b",
+   "sha256": "0kssw66g4hy5xs8map2vn3vygjhawp9jl0wx7nmjaaz8vagv8zca"
   }
  },
  {
@@ -75655,6 +75689,21 @@
    "sha256": "0284v3km41427q7dr0wmvf3zhbsgzj0j2r9zny0g3n85qvyk0rgd"
   }
  },
+ {
+  "ename": "ob-compile",
+  "commit": "7769e68ef350b3379e0523fe938b5c5ec270f8cb",
+  "sha256": "1kld4rcq2cwlllyf8wbp64yd7fsyarrxc28j4wh13942s34sh1zq",
+  "fetcher": "github",
+  "repo": "TxGVNN/ob-compile",
+  "unstable": {
+   "version": [
+    20220320,
+    1343
+   ],
+   "commit": "cbfad24503491ba2bb0fff7454c339e655968c90",
+   "sha256": "01jmyvan8f5p4v8yyafyvv6j6fm01y184b3y6wxfk4c80m2zh86f"
+  }
+ },
  {
   "ename": "ob-crystal",
   "commit": "b9a7d43199a83ab6f672aaa69ef4e158c868f180",
@@ -76194,6 +76243,21 @@
    "sha256": "1r99h49931xgqkw8hjyfw3agv8q9d87dkqnap973j4yjq36ddcw8"
   }
  },
+ {
+  "ename": "ob-powershell",
+  "commit": "3490006379a8aaa3d6bd8d28b115475d3e2164f1",
+  "sha256": "0k7l2s2181mwz20sskgk3dxhxid861c7b9hmk2pgknb6dizi00hk",
+  "fetcher": "github",
+  "repo": "MoisMoshev/ob-powershell",
+  "unstable": {
+   "version": [
+    20220314,
+    1359
+   ],
+   "commit": "f351429590ed68b26a9c8f9847066ca4205e524b",
+   "sha256": "1lk3xikq4j5nw0z1mj1wq9p1i39zbjhznw0fn7s0wk0as7kd4nkn"
+  }
+ },
  {
   "ename": "ob-prolog",
   "commit": "fb87868cd74325f0a4a38c5542c264501000951d",
@@ -76722,8 +76786,8 @@
     20220307,
     1315
    ],
-   "commit": "5f9a76290089a5f80b5103879941ebe4a6c35350",
-   "sha256": "07py859hqci15d7llmjfn2kbdwpy9f2qdzlmnbpv1lvg0272w736"
+   "commit": "f490dbb90052516e532b7cc2f4e6bce149e1cfb3",
+   "sha256": "141rd4a80vvf4hmlnfzprjg6hzgjs6g09rpy0wzxi1jsz7f0xc9j"
   },
   "stable": {
    "version": [
@@ -76916,26 +76980,26 @@
   "repo": "oer/oer-reveal",
   "unstable": {
    "version": [
-    20220117,
-    1434
+    20220321,
+    1632
    ],
    "deps": [
     "org-re-reveal"
    ],
-   "commit": "e8c43c843f97eb9fc4ffeb1e7758935a314d1cfe",
-   "sha256": "0baa27f60l4351h6m054hmzk48y838a5cppw0qp7bacbzv9d9qq6"
+   "commit": "8ac1829bbe3458a100ef7de1195a9714b59db98b",
+   "sha256": "0f75k0vvikvzlkd6yr7wl53lh167njfwd0hkfp8mkxfzls36rwxk"
   },
   "stable": {
    "version": [
     4,
-    1,
-    2
+    3,
+    0
    ],
    "deps": [
     "org-re-reveal"
    ],
-   "commit": "e8c43c843f97eb9fc4ffeb1e7758935a314d1cfe",
-   "sha256": "0baa27f60l4351h6m054hmzk48y838a5cppw0qp7bacbzv9d9qq6"
+   "commit": "8ac1829bbe3458a100ef7de1195a9714b59db98b",
+   "sha256": "0f75k0vvikvzlkd6yr7wl53lh167njfwd0hkfp8mkxfzls36rwxk"
   }
  },
  {
@@ -78874,8 +78938,8 @@
   "repo": "kidd/org-gcal.el",
   "unstable": {
    "version": [
-    20220222,
-    1915
+    20220324,
+    1852
    ],
    "deps": [
     "alert",
@@ -78884,8 +78948,8 @@
     "request",
     "request-deferred"
    ],
-   "commit": "47cb514f1c70015536d15b34779897e931f45e8d",
-   "sha256": "0il8v92gwqmhkmc64g3qcy43xl3q424j0ig40hrykmibkqa4rgmy"
+   "commit": "554c48fb57dc46877202028019197b0699961ca0",
+   "sha256": "1l48dgzwwh230l5kxd17jdmjwhbkaqzmj95znxzhs9jrfm7jixyb"
   },
   "stable": {
    "version": [
@@ -79385,14 +79449,14 @@
   "url": "https://repo.or.cz/org-link-beautify.git",
   "unstable": {
    "version": [
-    20220210,
-    1409
+    20220321,
+    145
    ],
    "deps": [
     "all-the-icons"
    ],
-   "commit": "e8be9d886b5a9467244ed906ebb48089d9406aa2",
-   "sha256": "0rivgwi1570ybzz136q02kijv6cjbqx8ncwm71kas0gvcp6i73py"
+   "commit": "75a0f3bc427b9449f6f7ae3b2ac67e16e24153bd",
+   "sha256": "0p33n195xl6pgvyf7z47mq48fh8ihkq7wx70z1vn9js3xvig2ahm"
   }
  },
  {
@@ -79609,11 +79673,11 @@
   "repo": "minad/org-modern",
   "unstable": {
    "version": [
-    20220311,
-    1629
+    20220325,
+    1506
    ],
-   "commit": "0b7fc3742000431390a2de6be159f547dc4bd436",
-   "sha256": "17qj6zchfkx31y4hfg356z4fhqnk9b34yjfqpim3xd9qk0hkld4l"
+   "commit": "dc19304f409259d1b258c51cedd2d362e0ff9b98",
+   "sha256": "1b0cis1n786c4lkrsi71ak2wv21mhgbfk3q2pp6qiqhddah0l1cg"
   },
   "stable": {
    "version": [
@@ -79666,8 +79730,8 @@
     20211029,
     1147
    ],
-   "commit": "454d317bf772a616cb76cf2212f111c7977016a2",
-   "sha256": "1bib2ch2grb7qlyhc7aq82ca1i16nqi8h84nfvlwgx45al8r3k4l"
+   "commit": "a74322f0cfd6e52151f9bb8d4f90833330f69120",
+   "sha256": "18kjj1125rbr6mppj9wamwlgi5hvv8h6p4c8z3bckl80y5f7r8rl"
   },
   "stable": {
    "version": [
@@ -79811,8 +79875,8 @@
   "repo": "fuxialexander/org-pdftools",
   "unstable": {
    "version": [
-    20210118,
-    1611
+    20220320,
+    300
    ],
    "deps": [
     "org",
@@ -79820,8 +79884,8 @@
     "org-pdftools",
     "pdf-tools"
    ],
-   "commit": "a5b61bca3f8c91b0859bb0df1a929f9a31a57b99",
-   "sha256": "18iy03hc7jb7qsfj25f6hmrwli6fyjbf14c1p5bhp5gwk49rm9p1"
+   "commit": "967f48fb5038bba32915ee9da8dc4e8b10ba3376",
+   "sha256": "0f47ww8r00b7lb1msybnmnqdhm9i2vwz5lrz9m9bn6gbh97mzhn8"
   }
  },
  {
@@ -79994,16 +80058,16 @@
   "repo": "fuxialexander/org-pdftools",
   "unstable": {
    "version": [
-    20210118,
-    1611
+    20220320,
+    301
    ],
    "deps": [
     "org",
     "org-noter",
     "pdf-tools"
    ],
-   "commit": "a5b61bca3f8c91b0859bb0df1a929f9a31a57b99",
-   "sha256": "18iy03hc7jb7qsfj25f6hmrwli6fyjbf14c1p5bhp5gwk49rm9p1"
+   "commit": "967f48fb5038bba32915ee9da8dc4e8b10ba3376",
+   "sha256": "0f47ww8r00b7lb1msybnmnqdhm9i2vwz5lrz9m9bn6gbh97mzhn8"
   }
  },
  {
@@ -80698,8 +80762,8 @@
   "repo": "org-roam/org-roam",
   "unstable": {
    "version": [
-    20220315,
-    637
+    20220319,
+    1902
    ],
    "deps": [
     "dash",
@@ -80708,8 +80772,8 @@
     "magit-section",
     "org"
    ],
-   "commit": "3782e88d50f83c5b9fbb4b10df71df3f37e27156",
-   "sha256": "0c5vxz423lz386dxa9nqyf396jmyb36q79paxf27is1dhq1vwd5w"
+   "commit": "d71675fb479d11da3ae597bb13bc1c96256ff0b0",
+   "sha256": "056gkk7fxla2rm8lzzig1rq8brhznciifdn0pqfxwwyvpa6sy1i5"
   },
   "stable": {
    "version": [
@@ -80794,8 +80858,8 @@
     "simple-httpd",
     "websocket"
    ],
-   "commit": "1eb9abd4fccc7be767c5df1e158e2d17982f8193",
-   "sha256": "16ld8ky0z3fi2bx79h3vrppvhgkhv62k5fymfcif7z0xmcv688kh"
+   "commit": "9474a254390b1e42488a1801fed5826b32a8030b",
+   "sha256": "0v54vxh95izch74wz2dl2dkdqicbvshra55l6qvd4xl5qmfhpjdc"
   }
  },
  {
@@ -80806,11 +80870,11 @@
   "repo": "LionyxML/ros",
   "unstable": {
    "version": [
-    20220307,
-    2308
+    20220320,
+    1705
    ],
-   "commit": "bf3c4a3a41ad960ef5d9ae062a20664834e926e9",
-   "sha256": "1l7h6f2ins9hgxd5yqb608hca5212x6crxwsmyy6025n0rq4yqmd"
+   "commit": "70e0f33ee027ca1dce68351ad14a9e47a452fc17",
+   "sha256": "0qjfb2fllzkh1d0jprxdsvg6fcrrhc7wc2lg0kffp5vwmfv7m3db"
   }
  },
  {
@@ -80987,17 +81051,20 @@
   "repo": "alhassy/org-special-block-extras",
   "unstable": {
    "version": [
-    20210909,
-    2032
+    20220326,
+    1432
    ],
    "deps": [
+    "dad-joke",
     "dash",
     "lf",
+    "lolcat",
     "org",
-    "s"
+    "s",
+    "seq"
    ],
-   "commit": "1e9731dfd79b0605ee88c8cc891d4b5106c9e0f4",
-   "sha256": "0lp0gn7p5d0fkm3wy27xhj2q6snhl1ssqqhyl52hw06jhifamm8l"
+   "commit": "2e397dac372ff75ea6ee6eed9ae3a0540a082af8",
+   "sha256": "0i838ph9p92vfirf6q145m22nydzrans2ss6aj80m4g0b2mprq2z"
   },
   "stable": {
    "version": [
@@ -81057,27 +81124,26 @@
   "repo": "akirak/org-starter",
   "unstable": {
    "version": [
-    20220218,
-    743
+    20220326,
+    1106
    ],
    "deps": [
     "dash"
    ],
-   "commit": "1d7aeee94667d9277ca5452ff44ebca67888d244",
-   "sha256": "0qn653fml01m1pyw8gpn7xmbbrk3yvg83q39pxjwsr8rib27jwgp"
+   "commit": "cd9c5c0402de941299d1c8901f26a8f24d755022",
+   "sha256": "07z17r2ny9m4cddr87v636vgvcfgv1j5qkvhckms0xnfh9wcs9j3"
   },
   "stable": {
    "version": [
     0,
     2,
-    9,
-    1
+    10
    ],
    "deps": [
     "dash"
    ],
-   "commit": "338650e8fd4cb02aad68939f4baa3269b73b233c",
-   "sha256": "1fh2ryli8xyvnndjhk3miynkmd5xrdinlqybkcglwd6v48yd7c5c"
+   "commit": "cd9c5c0402de941299d1c8901f26a8f24d755022",
+   "sha256": "07z17r2ny9m4cddr87v636vgvcfgv1j5qkvhckms0xnfh9wcs9j3"
   }
  },
  {
@@ -81095,22 +81161,21 @@
     "org-starter",
     "swiper"
    ],
-   "commit": "1d7aeee94667d9277ca5452ff44ebca67888d244",
-   "sha256": "0qn653fml01m1pyw8gpn7xmbbrk3yvg83q39pxjwsr8rib27jwgp"
+   "commit": "cd9c5c0402de941299d1c8901f26a8f24d755022",
+   "sha256": "07z17r2ny9m4cddr87v636vgvcfgv1j5qkvhckms0xnfh9wcs9j3"
   },
   "stable": {
    "version": [
     0,
     2,
-    9,
-    1
+    10
    ],
    "deps": [
     "org-starter",
     "swiper"
    ],
-   "commit": "338650e8fd4cb02aad68939f4baa3269b73b233c",
-   "sha256": "1fh2ryli8xyvnndjhk3miynkmd5xrdinlqybkcglwd6v48yd7c5c"
+   "commit": "cd9c5c0402de941299d1c8901f26a8f24d755022",
+   "sha256": "07z17r2ny9m4cddr87v636vgvcfgv1j5qkvhckms0xnfh9wcs9j3"
   }
  },
  {
@@ -81284,6 +81349,21 @@
    "sha256": "1ggn4y6sczl08mzbnzgjixgl685c71wqqffmng4gl67fs6wr6lrv"
   }
  },
+ {
+  "ename": "org-table-color",
+  "commit": "06a6b1a123be2e653a09ed297a777b955ecd235f",
+  "sha256": "0hb40k9dly4kj15b4bin10szm1rvfl6dx638a29fv4cv3h90yqqj",
+  "fetcher": "github",
+  "repo": "fosskers/org-table-color",
+  "unstable": {
+   "version": [
+    20220311,
+    1927
+   ],
+   "commit": "2022f301ef323953c3a0e087a1b601da85e06da1",
+   "sha256": "18bbsi79i0xf8kzzbpr6v4sh150m1qip7m74ighbb9as3kx07r0f"
+  }
+ },
  {
   "ename": "org-table-comment",
   "commit": "2c1f08c41969bc8a7104fb914564b4f6cab667e2",
@@ -82583,11 +82663,11 @@
   "repo": "minad/osm",
   "unstable": {
    "version": [
-    20220318,
-    1151
+    20220325,
+    2356
    ],
-   "commit": "cd3f8e0d05ab453f9dee2527448a53c8a0e5a1cc",
-   "sha256": "03nw3iv7jyhv5cnjaz56jhxxzlqas55i927b8q5xb4qc8bwclm19"
+   "commit": "881b1c969fcf3dae5c020ce520e5a16f8f2b6f18",
+   "sha256": "06ryshf804m6npygf8546kxg1xsjsl52kgbzr147h2ay5kq90q06"
   },
   "stable": {
    "version": [
@@ -82962,15 +83042,15 @@
   "repo": "alphapapa/outshine",
   "unstable": {
    "version": [
-    20191112,
-    1414
+    20220326,
+    540
    ],
    "deps": [
     "cl-lib",
     "outorg"
    ],
-   "commit": "9334b555aaf1426a9e405a57b80809a1615627b3",
-   "sha256": "11r6advraz5rkrxr25mj0wpfgzxcvn5gzppsc7ma51zqfmijg7dk"
+   "commit": "bf1eed10dd7a89b63d0fc014944033db397c1e23",
+   "sha256": "19ni7j84361if3kyap1jf2xj0w3myp9iiz52gjcmbgk1g1g9ycdc"
   },
   "stable": {
    "version": [
@@ -83356,14 +83436,14 @@
   "repo": "kaushalmodi/ox-hugo",
   "unstable": {
    "version": [
-    20220318,
-    2004
+    20220322,
+    137
    ],
    "deps": [
     "org"
    ],
-   "commit": "917bab6cfc05d8c64e299d10f499f69cfd055b08",
-   "sha256": "1bqdmyaz1jj9xcq1ik8f91g6gbkb91rypwikqzmlk11dgp7fw8qi"
+   "commit": "d04f41af6d128ccb9421c9bcd83b5fb12d14f440",
+   "sha256": "0qqaqykcm3pzc8a3ap4jnspn2p1034f6qhv6xyf43iqy8nhvrl03"
   },
   "stable": {
    "version": [
@@ -83857,11 +83937,20 @@
   "repo": "jjuliano/org-simple-timeline",
   "unstable": {
    "version": [
-    20210118,
-    536
+    20220321,
+    2115
+   ],
+   "commit": "b28bd4ccd5fa114c0f51b9766f0b9be7fe05fdd8",
+   "sha256": "0l71bhbgs2g0gbfl8lf6p2hnnyma26qk67q59x935hkgjbb4vx1z"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    0
    ],
-   "commit": "edb2cdf36db88d233d4103df91357579f4b7650a",
-   "sha256": "0pcskv3pv6208pb4dx5gchvl1n38maxysihllac4b8avsjha9gc6"
+   "commit": "b28bd4ccd5fa114c0f51b9766f0b9be7fe05fdd8",
+   "sha256": "0l71bhbgs2g0gbfl8lf6p2hnnyma26qk67q59x935hkgjbb4vx1z"
   }
  },
  {
@@ -84470,8 +84559,8 @@
   "repo": "r0man/paimon.el",
   "unstable": {
    "version": [
-    20220304,
-    1110
+    20220325,
+    1032
    ],
    "deps": [
     "aio",
@@ -84483,14 +84572,14 @@
     "request",
     "transient"
    ],
-   "commit": "38e6f128dc0a84ba805089808aff9942584db56a",
-   "sha256": "1dqagd4856dfy8m6ajb66rl9nlr4dyrkpznpkrm5p8xdbkryhb3v"
+   "commit": "8e28efe96a171b04b1fd83f763ca26e939dd44ed",
+   "sha256": "1d3bcy1wb7wsw6qqihwdy835z32pibz9d8ia8xcarzcg5c983is8"
   },
   "stable": {
    "version": [
     0,
     1,
-    2
+    3
    ],
    "deps": [
     "aio",
@@ -84502,8 +84591,8 @@
     "request",
     "transient"
    ],
-   "commit": "38e6f128dc0a84ba805089808aff9942584db56a",
-   "sha256": "1dqagd4856dfy8m6ajb66rl9nlr4dyrkpznpkrm5p8xdbkryhb3v"
+   "commit": "b29ccfcedefd03cc05d98cd06a5935ecf4bd6917",
+   "sha256": "1wd1z2l0jyx20y2h95w6ybjabjn613m09gmrp6bj13ry4355sfvs"
   }
  },
  {
@@ -85020,8 +85109,8 @@
    "deps": [
     "s"
    ],
-   "commit": "aeeaad3fc5ad98906fcb34ed9b5b33e780b24cc4",
-   "sha256": "0iwpl5chrq81p1hyz8l9q8w17a15c781vljl39ywr50rwj0f6rl4"
+   "commit": "c6330d9fc28fe92c83415c2a56e675a6e04841fa",
+   "sha256": "1bgpbc38f37ja6xsny7q28wwvg0m6hs34zgqk3q39zadq595q6iy"
   },
   "stable": {
    "version": [
@@ -85321,20 +85410,20 @@
  },
  {
   "ename": "password-vault",
-  "commit": "71ad3fa96afa18b5002faf9272732c7d09826493",
+  "commit": "1a054aba2409fb8ae12a634952f3d1336a14eb70",
   "sha256": "17i556xwq6yaxv9v18l1abcpbaz6hygsa4vf4b68fc98vcy7396a",
   "fetcher": "github",
   "repo": "PuercoPop/password-vault",
   "unstable": {
    "version": [
-    20160126,
-    1820
+    20220321,
+    1521
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "dc56e6c2f5da66f1ab63736cecf08fb2c6c2b30f",
-   "sha256": "0921xwg3d3345hiqz4c1iyqwvfyg8rv0wggcnig7xh9qivspag4c"
+   "commit": "763750e2fbdd3bc96dfd256215b5e49394b7bef3",
+   "sha256": "0zwnk5ljack42f3nmjwrhsx7f7cr52r3w5y414c5bg9yk3y47dda"
   }
  },
  {
@@ -86215,14 +86304,14 @@
   "repo": "nex3/perspective-el",
   "unstable": {
    "version": [
-    20220313,
-    716
+    20220320,
+    437
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "14cbdb5460d7ee728d397aace280702866eb880e",
-   "sha256": "05w69p7qimnidiv08qbcj8pj7y24qj3cs6118m363pprri4yw2pf"
+   "commit": "d3afc52ed098b713b6607943bd1ee0ef899db267",
+   "sha256": "0bbpmrjyz0zfgbfhf340axnx93ln39ml58frpqiiablz9n1xvj0j"
   },
   "stable": {
    "version": [
@@ -88073,14 +88162,14 @@
   "repo": "wailo/emacs-poet",
   "unstable": {
    "version": [
-    20190124,
-    654
+    20190403,
+    708
    ],
    "deps": [
     "request"
    ],
-   "commit": "32382057b3e4b8a02ec5ac3190dbe4b93d058741",
-   "sha256": "1p8x7g3hg6yw51c67kznvldrvwnp67l9b6drnmck8glwx0nxb6zr"
+   "commit": "38a9635cab4799224153f89ff47cf1b060fb3939",
+   "sha256": "1h8svmh2pmg822jpag33ahmhpvdc77fbxxn205kx8p3vk362vbvi"
   }
  },
  {
@@ -88534,11 +88623,11 @@
   "repo": "polymode/polymode",
   "unstable": {
    "version": [
-    20220225,
-    1521
+    20220322,
+    824
    ],
-   "commit": "8ba56f841cbbee102e4fd00dff0f88646907bd09",
-   "sha256": "0vz52wagbpjg3c2br3cl9zhciq74c1is81crkrxbcdwsms1bwhiw"
+   "commit": "2094c92403fe395dfb2b8b2521da1012a966e9ab",
+   "sha256": "0fgg6vw81cqp4ixm9iwh9r1dw6l4pimpdxjcvvpmfff6ia4pqqws"
   },
   "stable": {
    "version": [
@@ -89357,8 +89446,8 @@
     20211228,
     417
    ],
-   "commit": "3dbcef387502d309d130a518a18d48cd2f0e15b7",
-   "sha256": "024l7s0b6apbzanw3cnhjypxnxfinfb5b3nhaabrc138m5pis8j5"
+   "commit": "c5295a9eecbd2935bb57684a4422638e03bf738c",
+   "sha256": "1wfmynbqaqvrkjdncx0wmqxz6v8zlfmqlh5l3h6876jin97i5fbv"
   },
   "stable": {
    "version": [
@@ -89461,6 +89550,36 @@
    "sha256": "0hj4fv3fgc60i6jrsx4a81s5c9fsxxafhhs3q2q1dypsscjci9ph"
   }
  },
+ {
+  "ename": "prettier-rc",
+  "commit": "9511d2926f50ac20b9c5b99c14cf2d51e377c981",
+  "sha256": "0gkyws3pmnswc07yzvr39w439f5pcwfja0sg4460shkrmqqcwv8b",
+  "fetcher": "github",
+  "repo": "jjuliano/prettier-rc-emacs",
+  "unstable": {
+   "version": [
+    20220321,
+    1516
+   ],
+   "deps": [
+    "prettier-js"
+   ],
+   "commit": "f2aa1a7469d62a11479a3abb826c8fb96dd00082",
+   "sha256": "1rlfh2c680nl2bbv82mp4y6k6cp7qwp2axi0v998zb62ymw6p1bv"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    0
+   ],
+   "deps": [
+    "prettier-js"
+   ],
+   "commit": "eaef4cd76094c7351a2da508b4bc3b25966d0da6",
+   "sha256": "1ylaikaqpd4f1p8ir5y271dy6xv8jvdzs7ail5ac0lxk3m8gl4ki"
+  }
+ },
  {
   "ename": "prettify-greek",
   "commit": "23c8f10205187babb17e3abc3dc40eb1938e6640",
@@ -90050,8 +90169,8 @@
     20220313,
     1334
    ],
-   "commit": "3c07cca10713e8212442143b6999a96ca32b68ac",
-   "sha256": "01i0m3vdp119icak56yqqcg5zh4j8pgrcanfz9jrgfnyyffar6f3"
+   "commit": "20df208385ce7b80207602c9931e31094eca85fb",
+   "sha256": "15nnmnapyclk6v69l2l0vhy5k5x682l0kj9nj454nmdqqh4lmkwy"
   },
   "stable": {
    "version": [
@@ -90552,19 +90671,17 @@
     20220303,
     1716
    ],
-   "commit": "46c3651c315cf77f1bcf5ad662074f04f095a04a",
-   "sha256": "0rfcbk445rvickv3ylwhg60lyi7d5snrr38sd4c5k8dv3nnfqxib"
+   "commit": "b5a35bcc7e4cc4ff00eb105449b300fca3a8b0d2",
+   "sha256": "1gydvww2n64gsa2nyi5150jwsgxg0mdpxr3h9kpzdd4rqxab07z7"
   },
   "stable": {
    "version": [
     3,
     20,
-    0,
-    -1,
-    2
+    0
    ],
-   "commit": "854d86bb0922e08ab51eca4dbfd4717d86eb9a58",
-   "sha256": "0raqjx24rr4vzmgxjp72q0c0qgq2xnl1kf5wsg7g2sk7g294lshq"
+   "commit": "bc799d78f81115940eec953e2937245c70e3e6e4",
+   "sha256": "0qnr8dp0cc2sfhacgjws1kc3s5c1xvbcrn5pi83p0axj0kdhjdbm"
   }
  },
  {
@@ -90707,15 +90824,15 @@
   "repo": "thierryvolpiatto/psession",
   "unstable": {
    "version": [
-    20211228,
-    839
+    20220318,
+    1129
    ],
    "deps": [
     "async",
     "cl-lib"
    ],
-   "commit": "97f6fb308fcb007e53c7277fb4603a6faef99c79",
-   "sha256": "0k2myrd1ar2nlgnavsvbawiff7x27fr72921xnzp7rwnl07klyji"
+   "commit": "328c64804c4c9e15b373c7ba3bc82bfdfb27971a",
+   "sha256": "1mmn5qmjn77jh0zjfgl6w87yxxq116cb7rj3an0svmaabqsmwpjj"
   },
   "stable": {
    "version": [
@@ -91645,17 +91762,17 @@
     20210411,
     1931
    ],
-   "commit": "9baa5b228a3c111a42edef026615f3d9584c63df",
-   "sha256": "0m4a96ghrxbi2bryngs4hvsa5qhjzlv66319cfx4zm49zc4rz0yc"
+   "commit": "556304eb1e54c67940d0f9d0497ffa368b50a22a",
+   "sha256": "0j6vwjw83wyhalwzic94pimjvjwsxyyz6mh6zsic44hc80ycnrj0"
   },
   "stable": {
    "version": [
     2,
-    12,
-    2
+    13,
+    1
    ],
-   "commit": "eec287fae66f8fc514d5daa9caee46fd0e0cb6d9",
-   "sha256": "0spmy7j1vvh55shzgma80q61y0d1cj45dcgslb4g5w3y602miq5i"
+   "commit": "0e1ca11ac65cbe5a65437518fca1e25f1ad0e48e",
+   "sha256": "049mfnlwan1qq0awnxriw29v285ly4d3r8a8xgxhzpwg3k2z3sdn"
   }
  },
  {
@@ -92675,11 +92792,11 @@
   "repo": "greghendershott/racket-mode",
   "unstable": {
    "version": [
-    20220310,
-    1610
+    20220325,
+    1342
    ],
-   "commit": "e321d8ecfb1bc94c3772ef4d20df0ddf9c9c9d76",
-   "sha256": "0bnzfr2kz877bpin2xjg53c70npq772lp773ikrvhlj5zvwwk1i7"
+   "commit": "c1774ad168bd0857cf695ad39ae4d61cd668f6d9",
+   "sha256": "1rksxymhadsj6zikhbn68j9iq0b01m9ajdddkk4kbaczh35vwyx5"
   }
  },
  {
@@ -94167,8 +94284,8 @@
     20181121,
     21
    ],
-   "commit": "49783bd5d83c1d1989838b5ecf4a240bcc994243",
-   "sha256": "163kj0hmvn7vgd86q0dhz3zimkiqabzylyvchnzaqc2y1mp4qhfk"
+   "commit": "ae76658873a647eb43d8cf84365a9d68e9a3273c",
+   "sha256": "1nqpiy0aw43acrrg8aa1sd0880ilychysk2r2c7kwk5dbnip3f29"
   }
  },
  {
@@ -94811,8 +94928,8 @@
     20210902,
     2140
    ],
-   "commit": "4bd88e4e835af2f9f7c0b65cf4488570126d4fef",
-   "sha256": "0k1h53kc2xmh5kc461rlac81mam8srkasc1jfb52a6qbscj3lspd"
+   "commit": "9c32dc6fcd05c72177ec1659c33f3b834233b890",
+   "sha256": "0vpxk1hmic9r1z7z2yxh1pff2m7zlvrh3j27bdcc0q3xnbzkmh7m"
   }
  },
  {
@@ -95155,28 +95272,28 @@
   "repo": "dajva/rg.el",
   "unstable": {
    "version": [
-    20220317,
-    1540
+    20220319,
+    1216
    ],
    "deps": [
     "transient",
     "wgrep"
    ],
-   "commit": "82105c6ae75af1587884baeaf3668becd9eb5802",
-   "sha256": "1pnr461nwhi8zv88bba13mb9m8rxg5nwkvd3rl8c2dzxyw6dzaq2"
+   "commit": "5673681708685cce34521a1af48609b00a642b15",
+   "sha256": "0b1lq45vsn6fylwn1wmmfwc8mzwg4mgmj0kfqic039yagf9rvnpv"
   },
   "stable": {
    "version": [
     2,
-    1,
+    2,
     0
    ],
    "deps": [
     "transient",
     "wgrep"
    ],
-   "commit": "0fa6d33d2f3123aecd0b0dbc5fa3d884edf10a92",
-   "sha256": "17f11znjyfnxs5y0zafcx9aa055wkw3igzk9gy0cipnyp42yb4v7"
+   "commit": "77a709626609e7069f457e1b1885b76ebb98a354",
+   "sha256": "0a16g9phyy6c6vn5zfkpcpi90ixbx1ivp4wapwg189v77k2810by"
   }
  },
  {
@@ -95559,11 +95676,11 @@
   "repo": "jgkamat/rmsbolt",
   "unstable": {
    "version": [
-    20210920,
-    1617
+    20220325,
+    1526
    ],
-   "commit": "54bdd5090e0e3ae907d3f9075eb3a3fab0ba497a",
-   "sha256": "0i11kmqnbb201x9gmai279lni7csgq6isi1klpzch2c6y6pw01n0"
+   "commit": "2e1ff0653e5355a2214e735f0ada287071457c6a",
+   "sha256": "1ra2q2wnman6zdfmky296r8h73zhjwkika8r3czjx5nsg24464vi"
   }
  },
  {
@@ -96464,8 +96581,8 @@
   "repo": "brotzeit/rustic",
   "unstable": {
    "version": [
-    20220301,
-    1958
+    20220323,
+    1159
    ],
    "deps": [
     "dash",
@@ -96479,8 +96596,8 @@
     "spinner",
     "xterm-color"
    ],
-   "commit": "f4b5c288af2a9833a104bc54850ddabe3996b8be",
-   "sha256": "0mj94i701k1bdyafvhkl6k8c9sfa50ry9rqnby6i1qk5albxza14"
+   "commit": "6eec9713876d698510ee3715698fd42c1571e307",
+   "sha256": "17lcys2sm56c8bnj9vjs9mz6liir8cnybax0fxgcrjgfp38wxc48"
   },
   "stable": {
    "version": [
@@ -96989,8 +97106,8 @@
     20200830,
     301
    ],
-   "commit": "a6392b3ec6ae2a0390612137f840ca083698929d",
-   "sha256": "1s598w6zs65jz31w354i734if8bnp377k9b54i1rhmgjkr2p6j2r"
+   "commit": "e34e756d264800b701c07414ceffd9dd768cdf84",
+   "sha256": "0v6njsp1g7m0qjss4rhmbnrg8yccxyk7dy477cbpdijxw3fdi2yv"
   }
  },
  {
@@ -97183,19 +97300,19 @@
   "repo": "ieure/scratch-el",
   "unstable": {
    "version": [
-    20190314,
-    614
+    20220319,
+    1705
    ],
-   "commit": "4813d82b39a451f2a6d5b730cd7ec49a9bdabcca",
-   "sha256": "0yiwq2gc4gdgfhaagpawhb7yrzc4fsnyb10w5d0q4whv64cj8555"
+   "commit": "f000648c9663833a76a8de9b1e78c99a9d698e48",
+   "sha256": "174d8ancnkgb7q62196kd6nrfib6rnwxw4visgbk1c6yd1w8kray"
   },
   "stable": {
    "version": [
     1,
-    3
+    4
    ],
-   "commit": "4813d82b39a451f2a6d5b730cd7ec49a9bdabcca",
-   "sha256": "0yiwq2gc4gdgfhaagpawhb7yrzc4fsnyb10w5d0q4whv64cj8555"
+   "commit": "f000648c9663833a76a8de9b1e78c99a9d698e48",
+   "sha256": "174d8ancnkgb7q62196kd6nrfib6rnwxw4visgbk1c6yd1w8kray"
   }
  },
  {
@@ -97786,11 +97903,11 @@
   "repo": "raxod502/selectrum",
   "unstable": {
    "version": [
-    20220305,
-    2142
+    20220323,
+    10
    ],
-   "commit": "a1ecc916f190728b574340754f4c1d8cbe37b829",
-   "sha256": "1mz8vmswfv0mp5b7cpmj46dik16wxmpa2a0cq87kjp1f8d4m9crn"
+   "commit": "7da932eeb89f1aa8060a73ddd040f95bbb127343",
+   "sha256": "14hplki838svbjpasmm9ik8c5xm0ji2xxrp61cq82dc6r0axg5w9"
   },
   "stable": {
    "version": [
@@ -97816,8 +97933,8 @@
     "prescient",
     "selectrum"
    ],
-   "commit": "3dbcef387502d309d130a518a18d48cd2f0e15b7",
-   "sha256": "024l7s0b6apbzanw3cnhjypxnxfinfb5b3nhaabrc138m5pis8j5"
+   "commit": "c5295a9eecbd2935bb57684a4422638e03bf738c",
+   "sha256": "1wfmynbqaqvrkjdncx0wmqxz6v8zlfmqlh5l3h6876jin97i5fbv"
   },
   "stable": {
    "version": [
@@ -98510,14 +98627,14 @@
   "repo": "sebasmonia/sharper",
   "unstable": {
    "version": [
-    20220314,
-    1527
+    20220321,
+    422
    ],
    "deps": [
     "transient"
    ],
-   "commit": "c3406576ab855daa2e7084000f9797db59251e42",
-   "sha256": "0jl7jg844a0cjd5s0x0mpl2if2svhaac3hvc1vxzamdwan7qvqx2"
+   "commit": "96edd4a1dbc267afdff0cb97298d1b05b7c2080c",
+   "sha256": "0pprbp9n43g1ijap96fjiz6sckplryi198gci0ywpyglx6illllg"
   }
  },
  {
@@ -98729,11 +98846,11 @@
   "repo": "Overdr0ne/shelldon",
   "unstable": {
    "version": [
-    20211118,
-    1811
+    20220325,
+    1305
    ],
-   "commit": "df8ab901c7f47c760879e5ccc26ee0b5195946c2",
-   "sha256": "1xkv0c2hzjccn73wl8x789cqwckbvkwgp80x8fagwswvg6ngzdcx"
+   "commit": "8d073ce580e7782ed863fc6e19dc33b4f73c0d79",
+   "sha256": "07ka7nd1apyjdf9cljs4zbcyv0bfbn1z4arhq2m2kdinjqpr6mbq"
   }
  },
  {
@@ -98790,11 +98907,11 @@
   "repo": "redguardtoo/shenshou",
   "unstable": {
    "version": [
-    20211103,
-    1010
+    20220324,
+    1137
    ],
-   "commit": "5b9a400cafbf4778cdb4ab26f7718f8cb0c84705",
-   "sha256": "143b5np4d8vmpdyw1pzxl6xgh6pzfp0phhli0j4wsly83ivcf7w2"
+   "commit": "bc16a637edaaca831a5147b6f479ba1dbdc02454",
+   "sha256": "0mli3h3i511vq8g69b2y8hq9591bv5yjblvx7cnh1nrjpb4flak0"
   },
   "stable": {
    "version": [
@@ -101536,11 +101653,11 @@
   "repo": "bbatsov/solarized-emacs",
   "unstable": {
    "version": [
-    20211114,
-    807
+    20220324,
+    445
    ],
-   "commit": "f34a171ff0e39549972edf533120f0b556f0b5ad",
-   "sha256": "07zxrf4xbh85d4sfxch6mcjgd6ga4a079k5fwqdm72pmi07659hf"
+   "commit": "86e5f94ea033c8b2a21084774063a493b62a4e81",
+   "sha256": "17z6cj8ids88xj2i6zs1s0mxs0fhn3gr7g5nhhy8s8khnzmyy2vj"
   },
   "stable": {
    "version": [
@@ -102210,11 +102327,11 @@
   "repo": "condy0919/spdx.el",
   "unstable": {
    "version": [
-    20220318,
+    20220325,
     106
    ],
-   "commit": "251b9e7e5ba3a92ea26c3d676b9e76f8c42b2654",
-   "sha256": "1smrz3zh4cq2f344gm7l2jww5c0lkf9pinw6dvpcsl9sasqkxz0m"
+   "commit": "914df7fa483825d813e7aaeb9dffce629aae2a52",
+   "sha256": "0ccw0wmc5kx9x31x0ycw74ngh6zdkjqm10my9ypfc97rfv2q6bh1"
   }
  },
  {
@@ -102924,11 +103041,11 @@
   "repo": "srfi-explorations/emacs-srfi",
   "unstable": {
    "version": [
-    20220202,
-    2241
+    20220321,
+    2152
    ],
-   "commit": "48318da86b2b214106c3e6248c7865407aeebcd4",
-   "sha256": "111h20gp0ns2c4cj9rh2bqlp4mksv1w4ybli64fnm300jci1p2lg"
+   "commit": "5efe17755c04dedb62033c1c53eda3c28c3a5f65",
+   "sha256": "0yxjzp1wxyggjk15d84b0399z5d5xspphdsy4m8r52aqcfxaqnd6"
   },
   "stable": {
    "version": [
@@ -103212,6 +103329,21 @@
    "sha256": "1zpvbsrmcz9zhlchfsbsfbi3g9z1wxhkhbpg2zp2dpk4czqy76lk"
   }
  },
+ {
+  "ename": "starlit-theme",
+  "commit": "4b695ee03d16e9253674cedaef785c2545113b67",
+  "sha256": "02qb70fgnp7r35hz2g53rpc792rh568ddxgxxsbfw5jg9f429z9x",
+  "fetcher": "github",
+  "repo": "SFTtech/starlit-emacs",
+  "unstable": {
+   "version": [
+    20220325,
+    1418
+   ],
+   "commit": "9a76710497482110f5cba6e86aea66d94f5dbb50",
+   "sha256": "16nswflx3ccqkc64ijy4wvq0qqikijqh5dvj0j2ylf8bydnv4xqb"
+  }
+ },
  {
   "ename": "start-menu",
   "commit": "88d965f6789d3f5ba3856cbf10edbc46e37b12ae",
@@ -103402,11 +103534,11 @@
   "repo": "motform/stimmung-themes",
   "unstable": {
    "version": [
-    20220315,
-    1458
+    20220326,
+    1241
    ],
-   "commit": "ab9debd7ebbf1d8d1575c81743a8dab508338e5e",
-   "sha256": "0n20pqhy8c429mfsyx7gr01v3y6zzx92acmryxa6wqa295ndj6nl"
+   "commit": "659d5814c5f9b21b159778ffab30aa9d8fb2cb96",
+   "sha256": "0skvns8x15cffwmv904sfgqz5rh4kv84aflwk547p7j1fcz8pja2"
   }
  },
  {
@@ -104847,8 +104979,8 @@
   "repo": "countvajhula/symex.el",
   "unstable": {
    "version": [
-    20220221,
-    252
+    20220323,
+    1808
    ],
    "deps": [
     "evil",
@@ -104860,8 +104992,8 @@
     "seq",
     "undo-tree"
    ],
-   "commit": "520682d49e4e0684d6ee45cfa8d3157e830778b8",
-   "sha256": "01kfqwh7dkrq4dmdaxf5z6f3hj144d34nhfnjsq204mbnq37mdph"
+   "commit": "8ab435c2866869977c92ad64c3706f626acfb4d3",
+   "sha256": "1jc9a27cpdldigyna3spdmx7ad0pcxfgl27xk1ikh74cbvry0ir4"
   },
   "stable": {
    "version": [
@@ -105742,15 +105874,15 @@
   "repo": "zevlg/telega.el",
   "unstable": {
    "version": [
-    20220306,
-    2111
+    20220319,
+    955
    ],
    "deps": [
     "rainbow-identifiers",
     "visual-fill-column"
    ],
-   "commit": "4641f953b1183cd2e2be28d8e91374c0eb04aac2",
-   "sha256": "0wjivff90zffjw2j7mmcvxm00006vcg09nlvizjmv5r6lcxiyqb2"
+   "commit": "500b7b42d81b77920f40a2f461dff7b6367e8326",
+   "sha256": "1j7gdc5ib1f63lw1cmbv937yx46mzmvh8r8h47z3m2pdx3drfsc0"
   },
   "stable": {
    "version": [
@@ -105866,8 +105998,8 @@
     20220310,
     2211
    ],
-   "commit": "a725dfc5bcd21423ebc108cd4d5d92fb33becded",
-   "sha256": "0rvz4g88403qf5vril946a1v6qvazfn3pqv1ch6k1vh5c9xyavak"
+   "commit": "56ee3bf1462efeb40caf7008ac93a3ea25866453",
+   "sha256": "1rd2w6j8yrv1d7fcxj39lgqdms2r6wsm4szqcd3fya216cmblyqd"
   },
   "stable": {
    "version": [
@@ -106886,18 +107018,18 @@
     20200212,
     1903
    ],
-   "commit": "b1367a39b4e0e09ca290e0d05df2f4a9057b842b",
-   "sha256": "0wcig0mcppw3r68rjhlj3jjlnvac2y1z4kw2kllmy6rbmqx0irgq"
+   "commit": "9cdad0dbf6fdc6078b3c04c3941fd4e87fe40d2c",
+   "sha256": "1irfw968wsryry9sf9bs3n1854wa6m2xprb2pkk7wgj0z1701mx8"
   },
   "stable": {
    "version": [
     2022,
     3,
-    14,
+    21,
     0
    ],
-   "commit": "c2a1b07220f1d5548e83d23f378e179dc7da5b99",
-   "sha256": "1l599j13s5z0spbpi2fza3fgm8499s32r2y7kqxj5lp1dhwgiix4"
+   "commit": "5e4ce0994de546bc7e17a0ba588518cabd01f303",
+   "sha256": "1fj5zgpwvw6ybs72f09r3zf72glwjg4930mggwpl3ki1fql81g6w"
   }
  },
  {
@@ -107669,11 +107801,11 @@
   "repo": "trevorpogue/topspace",
   "unstable": {
    "version": [
-    20220317,
-    1843
+    20220323,
+    2050
    ],
-   "commit": "97c69d912e36b7f7c2cca8c510be6019f45a9351",
-   "sha256": "16wm1h0978js0fiwqnmxb8hd1pph2w0ylqq7wzwhi7w9d7gc11d7"
+   "commit": "1daae45343622c65fdfc9abe456020fd17e9168d",
+   "sha256": "1gwv7r6xaxkpnd7nyyj1v6xh4pd8lrnh3crlbf2d1sz49c5rf1zd"
   },
   "stable": {
    "version": [
@@ -107945,8 +108077,8 @@
     20210713,
     1609
    ],
-   "commit": "77e16de3b9fbaa0417b56a9acc70a9bca17c4ad0",
-   "sha256": "1ww04kfz4kkbhrbd78r4dpylhayb5hl72qcjv8wm0mhgfwmbb358"
+   "commit": "e4c5bb69e6f1338239bdbf66baf57bb610828b2e",
+   "sha256": "05ddgcgqribdwbph7qkz5r24h1xsbrnhlg4yqgnyyw5kfxayapzj"
   },
   "stable": {
    "version": [
@@ -108049,11 +108181,11 @@
   "repo": "magit/transient",
   "unstable": {
    "version": [
-    20220314,
-    1605
+    20220325,
+    1619
    ],
-   "commit": "017eb7b3cb631bb432066539c459bfa96afa0543",
-   "sha256": "05389csxv8ggs2gksdv42adddjdjxfhrf3ip9ip1w8ya8n6wh9qr"
+   "commit": "270eff1c7cc910dfe9882e97df608627028eaa40",
+   "sha256": "197j1jih73vjd3awycbiyfkj1fxmizaqs8h3id0kd1gyyjq4anck"
   },
   "stable": {
    "version": [
@@ -108293,8 +108425,8 @@
   "repo": "ethan-leba/tree-edit",
   "unstable": {
    "version": [
-    20220317,
-    29
+    20220319,
+    1652
    ],
    "deps": [
     "dash",
@@ -108304,8 +108436,8 @@
     "tree-sitter-langs",
     "tsc"
    ],
-   "commit": "5961b738e30be007cb0fe984a76e406e0854c006",
-   "sha256": "17lfs5qqm2gjj40s3r6j1438zvrcfbsz6bxwn9z6flz6idj7ca0n"
+   "commit": "63816d614e6e2112c2f26e65afd7440f022ba2ad",
+   "sha256": "1c0s9hsm5wisikgxzskmnkin0r2vs9yc5yhgkjrsrvaiiv05g9ip"
   }
  },
  {
@@ -108392,26 +108524,26 @@
   "repo": "emacs-tree-sitter/tree-sitter-langs",
   "unstable": {
    "version": [
-    20220212,
-    641
+    20220319,
+    356
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "599570cd2a6d1b43a109634896b5c52121e155e3",
-   "sha256": "1sgpsjd3037pbvwk7lgw70gb4j0fyqikv4lwxwa6l5dwnqvqxgq6"
+   "commit": "f4effc81fcac3592bce7072619a0e17043412cf4",
+   "sha256": "01bzlhnz7n781gp9d48973gxkcc95rscjs0c24am73505srl38jz"
   },
   "stable": {
    "version": [
     0,
     11,
-    3
+    4
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "599570cd2a6d1b43a109634896b5c52121e155e3",
-   "sha256": "1sgpsjd3037pbvwk7lgw70gb4j0fyqikv4lwxwa6l5dwnqvqxgq6"
+   "commit": "f4effc81fcac3592bce7072619a0e17043412cf4",
+   "sha256": "01bzlhnz7n781gp9d48973gxkcc95rscjs0c24am73505srl38jz"
   }
  },
  {
@@ -109809,11 +109941,11 @@
   "repo": "ideasman42/emacs-undo-fu-session",
   "unstable": {
    "version": [
-    20220211,
-    548
+    20220326,
+    622
    ],
-   "commit": "d4f078abcbeea614ac2b32808c9cadf460a61e2e",
-   "sha256": "02b95pasbgr82g2ii225ixfd39w2y7jncxwmvm7ix2pw77g9mc7v"
+   "commit": "7bbc89a42f6bb4abcd4513488bd45784cf4041e4",
+   "sha256": "1is1ywsr78k9fil44psb8hqhm8b2a8hmv1pf6a8h04hwv3svpf3q"
   }
  },
  {
@@ -110790,6 +110922,21 @@
    "sha256": "1nzf7cllyvx7kwdzpf0nl3g5a8mn6qgifa60aw68h0sx9a80xp01"
   }
  },
+ {
+  "ename": "uwu-theme",
+  "commit": "32b645e4304be3340c29e466f9b082a4e4855631",
+  "sha256": "1iq7rm53ds6yqrdj1drjy26dxdcsh29bz5ab7200yx1fjn114qzl",
+  "fetcher": "github",
+  "repo": "kborling/uwu-theme",
+  "unstable": {
+   "version": [
+    20220324,
+    1828
+   ],
+   "commit": "a40f96f35cd6dafe0fc98bd19c9783f6b265173c",
+   "sha256": "1ppar0fz98xsbdl9yvh3rk09i1zk9170n4j7rlnvj3a9gnp9bdvq"
+  }
+ },
  {
   "ename": "v-mode",
   "commit": "247cab604cf0ef6078f5b0f5887526bcbbcefb70",
@@ -112144,11 +112291,11 @@
   "repo": "emacs-vs/vs-dark-theme",
   "unstable": {
    "version": [
-    20220214,
-    1401
+    20220319,
+    1730
    ],
-   "commit": "ac33dc2a4a7c017d2baf03a66c69d8e5c983420e",
-   "sha256": "1v397idaxzmc8g3a9fjba8xsxhhsdsz589vs6k8v60p7v8j1ivrl"
+   "commit": "94021437d4dded5039e75c236b4a230d9fbdf7d6",
+   "sha256": "09q43zpx010jmwiz3wbsfwy4kmfz23z1xy7ka7a9nymd97kjnq9p"
   },
   "stable": {
    "version": [
@@ -112167,11 +112314,11 @@
   "repo": "emacs-vs/vs-light-theme",
   "unstable": {
    "version": [
-    20220214,
-    1401
+    20220319,
+    1729
    ],
-   "commit": "a1a9dd9f3d6ba2352afaf920c911eaf6b2e7e0c1",
-   "sha256": "033rgvxas97858969nbg8xzzsx3p2x4a425wk9jvbbhl8aw8xf3d"
+   "commit": "a1a6708419944c95fd36bdc8f8771fb8746a698b",
+   "sha256": "04jccdrsx5r7q067sfyx5qcamlb3df1lx2v04zc436v7cxmj9s9z"
   },
   "stable": {
    "version": [
@@ -112205,11 +112352,11 @@
   "repo": "ianyepan/vscode-dark-plus-emacs-theme",
   "unstable": {
    "version": [
-    20220217,
-    350
+    20220320,
+    530
    ],
-   "commit": "612646c3e707f9665bdbd034a6c2e17cb2645c3a",
-   "sha256": "0m6vwvrsl4dnw42pd3fi2s513jjlq8km7gzks8c6jch7lydwxabk"
+   "commit": "cec18a9d816fef372a4e70f6ad1e16a42aa93b06",
+   "sha256": "1byssa2rv2j9s3m10v7ihi1avqkjc5wqj62393wkp85k73z9v3dq"
   },
   "stable": {
    "version": [
@@ -112986,11 +113133,11 @@
   "repo": "fxbois/web-mode",
   "unstable": {
    "version": [
-    20220227,
-    1557
+    20220319,
+    653
    ],
-   "commit": "f70277774a725e177774cc81ecbd228792cd6656",
-   "sha256": "1kqjq0b0yfhnqxhmzsz7cw01da95nmakc1qjr8jk1m7hwljl3p4b"
+   "commit": "efa853e5cfff8e0bcacbda9d1c6696b33da91b03",
+   "sha256": "1hpdr9r1wvvh44iqkv1lcfnjlvn16yrsgdq2ald2p6sxh9hkvn66"
   },
   "stable": {
    "version": [
@@ -113850,15 +113997,15 @@
   "repo": "progfolio/wikinforg",
   "unstable": {
    "version": [
-    20211210,
-    2116
+    20220322,
+    946
    ],
    "deps": [
     "org",
     "wikinfo"
    ],
-   "commit": "62842806fee863eb43c3015c3d86f5a7f0bf858f",
-   "sha256": "1rzxswfzg8lpwn1r7lq08rz7mrbrs5vr587phh60l26qpz6960c2"
+   "commit": "9a5bfe36d59dc845b8da1951bed327f3a9071534",
+   "sha256": "16vcqf6f44jbyr5plkppd9s3p7i920nv2pvcqazc4g954h6582nl"
   }
  },
  {
@@ -114273,8 +114420,8 @@
     20220318,
     1640
    ],
-   "commit": "495a545178bc43adf96dc0dd7dd0546e56127d7c",
-   "sha256": "0dcqim83x73m0gag3gca7cdqn6vjq2gfdvyhlmfvzg2n4153wr0i"
+   "commit": "e8569e027ff5c9bef8d9ff0734e3293e1c0574a2",
+   "sha256": "1q5c46kinh0s3pyms64nbzzbzgfq5a29qjzw4khsh0b73p8245gf"
   },
   "stable": {
    "version": [
@@ -116914,11 +117061,11 @@
   "repo": "localauthor/zk",
   "unstable": {
    "version": [
-    20220317,
-    1147
+    20220321,
+    2050
    ],
-   "commit": "527ca510d073bcda7746c754935346f531c60b4b",
-   "sha256": "1zvhd1fk2p9n3gn8bbqsv3lcgc2bmhd6hf0pp4a8z0wv5nkv1235"
+   "commit": "4c6426e5e26e6a4d375442660d4f78aaea1691f7",
+   "sha256": "056xx1xlq9hwfjbympkl517544n1gfs605q0c7jkixh2vs6ipydr"
   }
  },
  {
@@ -116935,8 +117082,8 @@
    "deps": [
     "zk"
    ],
-   "commit": "527ca510d073bcda7746c754935346f531c60b4b",
-   "sha256": "1zvhd1fk2p9n3gn8bbqsv3lcgc2bmhd6hf0pp4a8z0wv5nkv1235"
+   "commit": "4c6426e5e26e6a4d375442660d4f78aaea1691f7",
+   "sha256": "056xx1xlq9hwfjbympkl517544n1gfs605q0c7jkixh2vs6ipydr"
   }
  },
  {
