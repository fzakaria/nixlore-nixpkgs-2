From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] melpa-packages 2021-09-06
Date: Tue, 07 Sep 2021 03:09:23 +0000
Message-ID: <136953.patch.474298bb9b17@nixpkgs.nixlore.dev>
In-Reply-To: <136953@nixpkgs.nixlore.dev>
References: <136953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136953/commits/474298bb9b17051b37e3cec86b932a5cc24282c0
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/recipes-archive-melpa.json | 2531 +++++++++--------
 1 file changed, 1339 insertions(+), 1192 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index 2d2044ded8d4..2b89f5466d56 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -213,11 +213,11 @@
   "repo": "ymarco/auto-activating-snippets",
   "unstable": {
    "version": [
-    20210605,
-    1143
+    20210903,
+    1912
    ],
-   "commit": "118ed7fc948b6d91eea727df35a1639521bf5fdb",
-   "sha256": "0qnsyvvb0knarvd4lvnzazf8y756iwx435zswym5lwsw5v847l8d"
+   "commit": "1699bec4d244a1f62af29fe4eb8b79b6d2fccf7d",
+   "sha256": "1mr0qpw7cfy1hwd2fxki01570cw8n0ix1ix27s3yzc2r8cqv6cri"
   },
   "stable": {
    "version": [
@@ -1051,15 +1051,15 @@
    "version": [
     2,
     4,
-    1
+    2
    ],
    "deps": [
     "ac-php-core",
     "auto-complete",
     "yasnippet"
    ],
-   "commit": "9770c95bf2df93d9cb0f200723b03b3d9a480640",
-   "sha256": "188z1i209z61nwfcgffgp90rdcsnl75izxpqv4x1vbaay5fvg33f"
+   "commit": "e29075f810af73f6bf7803eebf15d96bffee7154",
+   "sha256": "08vfdp7q6x5fk2nn5dl884cyysxrl2gw8f16g7wqvf7v24jmx71d"
   }
  },
  {
@@ -1088,7 +1088,7 @@
    "version": [
     2,
     4,
-    1
+    2
    ],
    "deps": [
     "dash",
@@ -1098,8 +1098,8 @@
     "s",
     "xcscope"
    ],
-   "commit": "9770c95bf2df93d9cb0f200723b03b3d9a480640",
-   "sha256": "188z1i209z61nwfcgffgp90rdcsnl75izxpqv4x1vbaay5fvg33f"
+   "commit": "e29075f810af73f6bf7803eebf15d96bffee7154",
+   "sha256": "08vfdp7q6x5fk2nn5dl884cyysxrl2gw8f16g7wqvf7v24jmx71d"
   }
  },
  {
@@ -1296,11 +1296,11 @@
   "repo": "tam17aki/ace-isearch",
   "unstable": {
    "version": [
-    20200912,
-    754
+    20210830,
+    746
    ],
-   "commit": "422aaa50b6452c2399682782cbf23168ed4357c6",
-   "sha256": "1gx106znzb6wq72yixq3z8arj1hhh215yy3324shvjwgqkyc3xi8"
+   "commit": "8439136206a42e41ef95af923e0dc3bbd4fa306c",
+   "sha256": "00mqd02l3fx5jicjwm27xwmr98l3f8v08q4jfxdzh1cjqpi8c5pp"
   },
   "stable": {
    "version": [
@@ -1489,15 +1489,15 @@
   "repo": "cute-jumper/ace-pinyin",
   "unstable": {
    "version": [
-    20210806,
-    316
+    20210827,
+    355
    ],
    "deps": [
     "avy",
     "pinyinlib"
    ],
-   "commit": "4dc565807a9b74ba637122f746d1614c60f92af8",
-   "sha256": "1q1s2xwa4wb0h3r255j9wy37yzim6fa1kl42gnxlg5zwgcb2la9w"
+   "commit": "47662c0b05775ba353464b44c0f1a037c85e746e",
+   "sha256": "0qidfljvjqwyi5xvgr6hli45k1d4w8g5zn2mssyv9xzrslcigdzv"
   },
   "stable": {
    "version": [
@@ -1955,15 +1955,15 @@
   "repo": "agda/agda",
   "unstable": {
    "version": [
-    20210809,
-    721
+    20210903,
+    1114
    ],
    "deps": [
     "annotation",
     "eri"
    ],
-   "commit": "2bab72d99ae3330cbf3a94450a647158838a1d1b",
-   "sha256": "1xb1rawj2hl12xmpn9xk2zw69wpvx2ssd3wj4k32dhgi2vcg2rck"
+   "commit": "731f300deac14e10792a0bbf22c86cbe0c9c7e4b",
+   "sha256": "1fgqk0xvfxaqj737b62ngnqivd8fhp5pakwbh2zvvdl76frkbsmv"
   },
   "stable": {
    "version": [
@@ -2344,8 +2344,8 @@
    "deps": [
     "flycheck"
    ],
-   "commit": "95a31c4232e71047a64956976622969df9226381",
-   "sha256": "09rhs337cnb24blf9qcxc3hgg8s9h4rsyiwpnkqd2by4kkhdyign"
+   "commit": "59aac2167ca623358ddbb800abe5912194137f74",
+   "sha256": "17vn4hxkvd1nkn7gjjg867rjd5r0qsb7qlf2fh75pikk806x5sa8"
   },
   "stable": {
    "version": [
@@ -2452,11 +2452,11 @@
   "repo": "domtronn/all-the-icons.el",
   "unstable": {
    "version": [
-    20210817,
-    2252
+    20210831,
+    1317
    ],
-   "commit": "b43d2b32f6de83c0dc7792a957f64e8444e59beb",
-   "sha256": "066kldj7wz6s1qdvkxifv2zx0wimxncgh11r0pchfrji4b0h6pyh"
+   "commit": "c0d288a41faea2ecb7e8dd947486764a2ee17ec9",
+   "sha256": "1r1905irz9rh05qzmzk1cbdnk4667ax8wm71r1prv8dnx8nq05kp"
   },
   "stable": {
    "version": [
@@ -3246,8 +3246,8 @@
     20200914,
     644
    ],
-   "commit": "2bab72d99ae3330cbf3a94450a647158838a1d1b",
-   "sha256": "1xb1rawj2hl12xmpn9xk2zw69wpvx2ssd3wj4k32dhgi2vcg2rck"
+   "commit": "731f300deac14e10792a0bbf22c86cbe0c9c7e4b",
+   "sha256": "1fgqk0xvfxaqj737b62ngnqivd8fhp5pakwbh2zvvdl76frkbsmv"
   },
   "stable": {
    "version": [
@@ -3567,11 +3567,11 @@
   "repo": "dieter-wilhelm/apdl-mode",
   "unstable": {
    "version": [
-    20210819,
-    2136
+    20210828,
+    1913
    ],
-   "commit": "9e80feb61a173d776495f8a36545b966acac21f2",
-   "sha256": "00wihhzn779rqmhb41n1f2wd69cfcqq5z86l5hmcyx7lhn0nykyj"
+   "commit": "f1d4bef95c3be736c15f0d9b41037ba02933acf1",
+   "sha256": "1a6s7zcz176845fp38n1ilpqkgzzpq3miwg7cpymrcdnp3kxvc0n"
   },
   "stable": {
    "version": [
@@ -4133,8 +4133,8 @@
     20210823,
     528
    ],
-   "commit": "d834cd90fe6f1d87dab86b637d23958241cadac3",
-   "sha256": "00n9w9qh84fp60swcpccimch4lq0rcwqm7aqjym5hqmkc1ncz2bp"
+   "commit": "5d365ffc6a2c2041657eaa5d762c395ea748c8d7",
+   "sha256": "0fn2dyj43ag7abh7x2m4qcn7ij1kp65d3vqlkcri780fv4wp7mc4"
   },
   "stable": {
    "version": [
@@ -5561,8 +5561,8 @@
     "avy",
     "embark"
    ],
-   "commit": "ca517fdabd182b0b905d0ef0cb380facb6697670",
-   "sha256": "1pb6rarb86x9bl064jqick3d7znl0a7ibx27yx30nivi5plrkb3j"
+   "commit": "d21277a638827623ab84e9e6341312a2da5062ab",
+   "sha256": "12kl6a4y46vldxc25s7npm0748j4hj8g0vvnhfnxy8iq8q2m2i3j"
   },
   "stable": {
    "version": [
@@ -6711,38 +6711,6 @@
    "sha256": "0dgwh3z1ni619kxpdxv8r2k0jhgj5h6ssxp6l8s26mhpmy1bkm6c"
   }
  },
- {
-  "ename": "bento",
-  "commit": "aad104fd26adb419c5da1e3472807244794e8949",
-  "sha256": "0a7yaikvaxxk8wmr7f9darpwb4r17rkzxcxaagfypn8n5kswddj4",
-  "fetcher": "github",
-  "repo": "returntocorp/bento-emacs",
-  "unstable": {
-   "version": [
-    20191024,
-    2123
-   ],
-   "deps": [
-    "f",
-    "flycheck"
-   ],
-   "commit": "31546a03475fc2b3ffd3159fe1beda55f7762224",
-   "sha256": "0ny0bably9h4ak2fr01z4a80mp9kjalzhw232a92n8dvmz4b7mq7"
-  },
-  "stable": {
-   "version": [
-    0,
-    1,
-    0
-   ],
-   "deps": [
-    "f",
-    "flycheck"
-   ],
-   "commit": "116839c7d50342e62a2832715ba850d8bf04362e",
-   "sha256": "0gxqy2l1a4pddh4pdci2nyflmv76rhl8wx3zmh5j0aqk5ahh1ln5"
-  }
- },
  {
   "ename": "berrys-theme",
   "commit": "d7043d5fcdf995a6278c8a92aa451ce4b58694b3",
@@ -7067,15 +7035,15 @@
   "repo": "bdarcus/bibtex-actions",
   "unstable": {
    "version": [
-    20210825,
-    1743
+    20210903,
+    1125
    ],
    "deps": [
     "bibtex-completion",
     "parsebib"
    ],
-   "commit": "f4d9af720d3854ce0e746312061372ae30e2cc97",
-   "sha256": "0lynllvkyy9svi9c5gsqs5vyp0fgyq43a83drf67x0x14lfhdr1a"
+   "commit": "3af0fd5f4255e8c6ffd104cdfa6ab56f522fecc6",
+   "sha256": "0x7q3rp92w2698pllnjbn1x7bai8jmnrk72f02i4wjkdm1jwb2jk"
   },
   "stable": {
    "version": [
@@ -7961,30 +7929,29 @@
   "repo": "jyp/boon",
   "unstable": {
    "version": [
-    20210518,
-    1244
+    20210831,
+    1634
    ],
    "deps": [
     "dash",
     "expand-region",
-    "multiple-cursors",
-    "pcre2el"
+    "multiple-cursors"
    ],
-   "commit": "db1cbdcdfb3ea246d0d0090534d998f7c9c19f4f",
-   "sha256": "1saij86j2br814lp7yl4qpy2kaywdxlv08wxph464npx1rykykk3"
+   "commit": "05ccaad63d01688b86b7e44955815f97fc011ec1",
+   "sha256": "03fy4kwy6vka4w2hmfb6h68hxcm4gslknpdlxq4s8szww7a19cc8"
   },
   "stable": {
    "version": [
     1,
-    1
+    2
    ],
    "deps": [
     "dash",
     "expand-region",
     "multiple-cursors"
    ],
-   "commit": "270ae67b3136ac355d2aed5b4690ae28edaf7c29",
-   "sha256": "1ss9bjs34q41pa0g0nbdzd8fwpjcbd2239rdlx5aykfv9v0b8j77"
+   "commit": "d31550b3336d706b57df0e43bedf3e95a615ce0d",
+   "sha256": "18il2licf8pgfcrpx2bk55gpf8f537kb9cxqz83jldkhiyry74il"
   }
  },
  {
@@ -8002,8 +7969,8 @@
     "epkg",
     "magit"
    ],
-   "commit": "018d5334b4c9af297799f0644e09946a13d55edd",
-   "sha256": "03h5cgsk3wxpw6g946ia0dbzazlbpip93zhirjh7vxcqp4wwyvcf"
+   "commit": "0ff7d7e469d75c26caed8d50ca80299cc4a77b88",
+   "sha256": "0jsk7dqminrx5l4npxv6ssyll07287ffzbpsim8d76phv279hdc9"
   },
   "stable": {
    "version": [
@@ -8602,16 +8569,16 @@
   "repo": "countvajhula/buffer-ring",
   "unstable": {
    "version": [
-    20210707,
-    1745
+    20210904,
+    211
    ],
    "deps": [
     "dynaring",
     "ht",
     "s"
    ],
-   "commit": "25c44a39742b21122e1e2adf1f6c5828148cd3ee",
-   "sha256": "130304bmlz46z6g56bsr745zfb8mxw5kzkslb8vdz7hvcp75wfc4"
+   "commit": "7bc51345993ee83dc721a1e00cd0b998782b16da",
+   "sha256": "1ybdpz8cqfklia0m23c4l0dk6ng8jadxdji7z4ms8nkb35y2ykbn"
   },
   "stable": {
    "version": [
@@ -9790,8 +9757,8 @@
     20210707,
     2310
    ],
-   "commit": "86ae7e69e2d07d5dfe9eac66c2b359d098c682a3",
-   "sha256": "0kvadcjrrj60p3ijbz6f51f2ziapig06zzmkycaahailhf9v1s0b"
+   "commit": "7cce94fc97d042134e5c7f96a3b9a509340fae1f",
+   "sha256": "0rq26qic7w8gninvg7jdkxpn8jv0ih215bijai2vsd66ca1ic6w1"
   },
   "stable": {
    "version": [
@@ -9950,8 +9917,8 @@
   "repo": "cask/cask",
   "unstable": {
    "version": [
-    20210801,
-    1509
+    20210903,
+    1216
    ],
    "deps": [
     "ansi",
@@ -9962,8 +9929,8 @@
     "s",
     "shut-up"
    ],
-   "commit": "09c3851c118d2e850314e7f3b9efa786932a145b",
-   "sha256": "1fdnphlg9ip9cwvl1cxjhvlvgd9hxd5c466r79hrzq81vzn076cg"
+   "commit": "7b637efa35148dca5e6de10d0beba72168762f1c",
+   "sha256": "0sv08984k5lpcb56hs09pjwi54nzq232a6gwzikqxs2mylqdaic5"
   },
   "stable": {
    "version": [
@@ -10351,8 +10318,8 @@
     "cl-lib",
     "powerline"
    ],
-   "commit": "9c7c936e4e1de6f4f4095d70e43c9ae738d05086",
-   "sha256": "0h0v3yiz9qis99l83x588b94va13jzanfwacmgvq29ygp0a87n65"
+   "commit": "8b4249c40581368faf7bb8e06f86b9eee199c3c6",
+   "sha256": "185q3iplgycmq6zyyjn3aqq1gylvbb7r8zd1q9km2xl1fzg94jxi"
   },
   "stable": {
    "version": [
@@ -10479,8 +10446,8 @@
     20171115,
     2108
    ],
-   "commit": "90bf324af47e6c607a4d7312a1c69701c2b180fb",
-   "sha256": "0s3sdvv3r93bz62sk7bk6bdrj5gx6qb9mqd7fd1gkcrryhwb05np"
+   "commit": "8c6b2b326ce7b454b31450d093776b9d0bfbcb19",
+   "sha256": "1pc5szlb06y27ivwgk76im72x0gq8gcn1p14gw0r3qx9krnj1vla"
   },
   "stable": {
    "version": [
@@ -11126,16 +11093,16 @@
   "url": "https://tildegit.org/contrapunctus/chronometrist.git",
   "unstable": {
    "version": [
-    20210707,
-    2147
+    20210905,
+    1942
    ],
    "deps": [
     "dash",
     "seq",
     "ts"
    ],
-   "commit": "524ba9592fc7095209e380392915b376f75bec00",
-   "sha256": "07fclq7dllz4nsrx51j4vrds1ciylxhkp9g945vc7xk6bi8syl4d"
+   "commit": "d673f00e5a43f8ac276b89c85622dcdf4cbd8148",
+   "sha256": "0cppwh15wb4kkhmqpi5cndvvyqlb6jjfj634cxlhkkvwbr0rmnjv"
   },
   "stable": {
    "version": [
@@ -11192,14 +11159,14 @@
   "url": "https://tildegit.org/contrapunctus/chronometrist.git",
   "unstable": {
    "version": [
-    20210617,
-    1707
+    20210904,
+    1359
    ],
    "deps": [
     "chronometrist"
    ],
-   "commit": "524ba9592fc7095209e380392915b376f75bec00",
-   "sha256": "07fclq7dllz4nsrx51j4vrds1ciylxhkp9g945vc7xk6bi8syl4d"
+   "commit": "d673f00e5a43f8ac276b89c85622dcdf4cbd8148",
+   "sha256": "0cppwh15wb4kkhmqpi5cndvvyqlb6jjfj634cxlhkkvwbr0rmnjv"
   },
   "stable": {
    "version": [
@@ -11270,8 +11237,8 @@
   "repo": "clojure-emacs/cider",
   "unstable": {
    "version": [
-    20210825,
-    1937
+    20210902,
+    1412
    ],
    "deps": [
     "clojure-mode",
@@ -11282,8 +11249,8 @@
     "sesman",
     "spinner"
    ],
-   "commit": "fd5232d03f62c2304daebbdbdf99f6ad860fa702",
-   "sha256": "1aj289145kza226xlg2zqi8m9wfrpr05xx6b6dvv1g9508jhxvw6"
+   "commit": "76dea32c7757949a708d27d1f8707782edad5650",
+   "sha256": "080kcbqiiikna4r6c9a1q0hnrlkpmzz4xixgrp54ld7nzp59ls48"
   },
   "stable": {
    "version": [
@@ -11552,8 +11519,8 @@
   "repo": "andras-simonyi/citeproc-el",
   "unstable": {
    "version": [
-    20210822,
-    1949
+    20210904,
+    1235
    ],
    "deps": [
     "dash",
@@ -11564,8 +11531,8 @@
     "s",
     "string-inflection"
    ],
-   "commit": "299e52b2dda37960d609efa78c40e255001d163a",
-   "sha256": "0dqnyff2vfncw3ais2ml7k7lsdsrwjvw3kpynw9mb5si88sxh24b"
+   "commit": "7908e48a82dc615cc643d03e63107dcbf499caf8",
+   "sha256": "05900z5j1px6rnm1xby5krhz1j6rb4fqfhdzra31zs3zj063bq8j"
   },
   "stable": {
    "version": [
@@ -11631,11 +11598,11 @@
   "repo": "universal-ctags/citre",
   "unstable": {
    "version": [
-    20210823,
-    1603
+    20210902,
+    751
    ],
-   "commit": "9a0dcc5dad0b0796c8febba1470db49b3e845f2b",
-   "sha256": "13zl0bxnxqm6cq71lj02d906mpmmd1xpwji3d23fvy80nkxzrm86"
+   "commit": "09b618f73c47abebcd26c8fc8484a5816c36ab6f",
+   "sha256": "1ib748is5983fzgjpbdnki9x3s232gdw58af93jhw34kmakrlgac"
   },
   "stable": {
    "version": [
@@ -11649,25 +11616,25 @@
  },
  {
   "ename": "cl-format",
-  "commit": "855ea20024b606314f8590129259747cac0bcc97",
-  "sha256": "09jwy0fgaz2f04dvcdns6w859s6izvrkp8ib4lws3x8kx8z918fy",
-  "fetcher": "github",
-  "repo": "alvinfrancis/cl-format",
+  "commit": "f62ceac846a4fb4ff380a799fb3aa7e52a097025",
+  "sha256": "14xpzp8jiaqdqybkijcm78gq298n32qf4lglq0i23sqfj68yw87j",
+  "fetcher": "gitlab",
+  "repo": "akater/elisp-cl-format",
   "unstable": {
    "version": [
-    20210824,
-    2016
+    20210831,
+    530
    ],
-   "commit": "a391d7696bea972ad9a968426e712feddc284ef4",
-   "sha256": "191jkjka1pv2ssggk138gni38ckbndjlk344px3r1p0mnv3gmfaq"
+   "commit": "ad1a4fb6bc91e65ea90bcf6792cc5a1be5380f9d",
+   "sha256": "10z53j111wvgy0fbnxm3mpc9an75dblvy5zkq9733vjliycbbgv4"
   },
   "stable": {
    "version": [
     1,
-    1
+    2
    ],
-   "commit": "4380cb8009c47cc6d9098b383082b93b1aefa460",
-   "sha256": "108s96viral3s62a77jfgvjam08hdk97frfmxjg3xpp2ifccjs7h"
+   "commit": "ad1a4fb6bc91e65ea90bcf6792cc5a1be5380f9d",
+   "sha256": "10z53j111wvgy0fbnxm3mpc9an75dblvy5zkq9733vjliycbbgv4"
   }
  },
  {
@@ -12580,8 +12547,8 @@
     20210104,
     1831
    ],
-   "commit": "e0a34750f8b7a014d021fbde0e860de5a5073473",
-   "sha256": "16nmp6arjdgd9s1jj2cnj5dak0sf5ass2w894d6xdqhk9mz8g1gi"
+   "commit": "86ee38d75678d68bb1a79b9fa443b42723b09f23",
+   "sha256": "1lqkaar17d4jvabhfwir6s47a618a3bhh18m3xvv08ryjw0nc3d2"
   },
   "stable": {
    "version": [
@@ -12742,11 +12709,11 @@
   "repo": "astoff/code-cells.el",
   "unstable": {
    "version": [
-    20210612,
-    755
+    20210902,
+    740
    ],
-   "commit": "1bd650391a6fe84eb267f2534a0750ea1b5549f4",
-   "sha256": "0r0gp0i0mkfw035qrhpbjw3vdlyiffc5b9zmsmq93wcqvn459154"
+   "commit": "4e973e01220ad7a3e2d0d50a9c5192a9385e0ede",
+   "sha256": "0vqradjcflvajd5i069vlkynd6kyyfvmip39xr5bhrb4my07z1wb"
   }
  },
  {
@@ -12921,24 +12888,6 @@
    "sha256": "0xnrh6v4s2s3fgvw0v9fl48dlk4r2p6axp7xf41gzb1ai81yczhv"
   }
  },
- {
-  "ename": "colemak-evil",
-  "commit": "0f0750a3f9537782ee61d6e56c51ce7b86def12e",
-  "sha256": "1bfzs5px1k6g3cnwjdaq2m78bbnfy3lxhjzkcch7zdv3nyacwl5z",
-  "fetcher": "github",
-  "repo": "patbl/colemak-evil",
-  "unstable": {
-   "version": [
-    20200326,
-    2359
-   ],
-   "deps": [
-    "evil"
-   ],
-   "commit": "981bdcb1a48c6d9139493abe7e25fabe126e43c3",
-   "sha256": "0dqyqaqr71z4mipb4g5jxdw96lzb108fd5w4wi27023hfll3j1hc"
-  }
- },
  {
   "ename": "colonoscopy-theme",
   "commit": "641d1959bd31598fcdacd39a3d1bb077dcccfa5c",
@@ -13501,14 +13450,14 @@
   "repo": "ddoherty03/commify",
   "unstable": {
    "version": [
-    20200921,
-    2002
+    20210904,
+    1106
    ],
    "deps": [
     "s"
    ],
-   "commit": "b1c1a06e488208ef653e0d86c97b746fd6d2bbc2",
-   "sha256": "1q843ay7zkci2xdavia6wkj06acn83a198ykpxl0xbl5wihdd6w2"
+   "commit": "d6656bd3a909917a51ba033a11d4ab5f5fe55f83",
+   "sha256": "1zbk2nc1qnryapsj68hlqmkn0ab7llzpmnls6y3s2656lxcn2b0k"
   }
  },
  {
@@ -13549,11 +13498,11 @@
   "repo": "company-mode/company-mode",
   "unstable": {
    "version": [
-    20210825,
-    1508
+    20210826,
+    2148
    ],
-   "commit": "c7234a9df0b1a624ae0633d3a7d08f92109ff85a",
-   "sha256": "0i5xvi21gmqk2abpll761cz6g0g2i7s2gy63hvi2y3ac611fww2z"
+   "commit": "faf897296faed0b3342e1c325fc05727029ce7fe",
+   "sha256": "11qxc7gq97z9k1j63zrf4fh485qnapcz4qzjzyffwk8svl48gh0g"
   },
   "stable": {
    "version": [
@@ -14659,15 +14608,15 @@
    "version": [
     2,
     4,
-    1
+    2
    ],
    "deps": [
     "ac-php-core",
     "cl-lib",
     "company"
    ],
-   "commit": "9770c95bf2df93d9cb0f200723b03b3d9a480640",
-   "sha256": "188z1i209z61nwfcgffgp90rdcsnl75izxpqv4x1vbaay5fvg33f"
+   "commit": "e29075f810af73f6bf7803eebf15d96bffee7154",
+   "sha256": "08vfdp7q6x5fk2nn5dl884cyysxrl2gw8f16g7wqvf7v24jmx71d"
   }
  },
  {
@@ -15779,11 +15728,11 @@
   "repo": "minad/consult",
   "unstable": {
    "version": [
-    20210818,
-    1128
+    20210905,
+    1657
    ],
-   "commit": "105a1ac50169382368a36ed53d7af908d02ffa07",
-   "sha256": "01kx3zg858bqyajglamxn319qabycnabzj73kl4x7sd55p2yi179"
+   "commit": "c89fd0a1299f8bd6a123427c6ce48239702dfe84",
+   "sha256": "0425syvnw592kwmci87lwqvgxf9bvl8v6cmzdf4g3kkhva2y0sym"
   },
   "stable": {
    "version": [
@@ -15821,15 +15770,15 @@
   "repo": "mohkale/consult-eglot",
   "unstable": {
    "version": [
-    20210822,
-    1829
+    20210905,
+    1830
    ],
    "deps": [
     "consult",
     "eglot"
    ],
-   "commit": "a6aeb6fa078cc7ea6537793868f606b55ac63088",
-   "sha256": "11cwz2259i6fj4xckcvx8q8h3sgwxddjkddgiv7406d88m6ma72m"
+   "commit": "28a09cc839a9010df1a00a55528697ab34e1b259",
+   "sha256": "0vfr9cj2xzkpias7p25bl1yjbykg1lpphmn4a3p3sdmyh32zjy2s"
   },
   "stable": {
    "version": [
@@ -16329,8 +16278,8 @@
     "ivy",
     "swiper"
    ],
-   "commit": "7cdde66c95d5205287e88010bc7a3a978c931db0",
-   "sha256": "0pvgh4krym43vcyiq4bsjl63gg795jlqh6kaa6llsv1awvywfqww"
+   "commit": "6a8e5611f32cf7cc77c2c6974dc2d3a18f32d5a5",
+   "sha256": "0mwrvcnpl7cr8ynhx8ilmlbjqmggxccwa6w8k15j5i640chl19xh"
   },
   "stable": {
    "version": [
@@ -17499,20 +17448,20 @@
   "repo": "emacs-csharp/csharp-mode",
   "unstable": {
    "version": [
-    20210821,
-    1939
+    20210826,
+    421
    ],
-   "commit": "45fee1a8ae2595a57ecdfbd7ba708c488652173f",
-   "sha256": "0nl3jsrp7b280h8mw54gcxc8jbn4jgbsp5qc05d41k20akfskwx8"
+   "commit": "fe8a68e9849fc7617e0c870cacd6599b8a797638",
+   "sha256": "1pry7p51qc0q4jpcsi60nxb9q7pkkc2gh1340mvbk62jj5f4qbbj"
   },
   "stable": {
    "version": [
     1,
     0,
-    1
+    2
    ],
-   "commit": "45fee1a8ae2595a57ecdfbd7ba708c488652173f",
-   "sha256": "0nl3jsrp7b280h8mw54gcxc8jbn4jgbsp5qc05d41k20akfskwx8"
+   "commit": "723a4ab2581b11f84d23f421faa06103864d2bc8",
+   "sha256": "1gdr1y8q93xr5vlx6jj95js6rmmsspq2bn870igbaijwwsn0sf7g"
   }
  },
  {
@@ -18195,8 +18144,8 @@
     20190111,
     2150
    ],
-   "commit": "8af0271186cc642436306274564986888d5e64c8",
-   "sha256": "0mffl15acpqv3n2hi73nav8jidr74lbps5mhl8vg5c6h3qm2y54l"
+   "commit": "2b52df4d75d185f7ac8b4230529e7fc2428a3605",
+   "sha256": "0ykzj10pcn3yfwxl8ydl2vj6mvk5gbwzs2zzagsn3zv29y7wqj0a"
   },
   "stable": {
    "version": [
@@ -18403,8 +18352,8 @@
   "repo": "emacs-lsp/dap-mode",
   "unstable": {
    "version": [
-    20210812,
-    619
+    20210904,
+    2033
    ],
    "deps": [
     "bui",
@@ -18416,26 +18365,26 @@
     "posframe",
     "s"
    ],
-   "commit": "8ec7e98986ea46e3c36b7ecbdf9a6562c90c7632",
-   "sha256": "01lh0yy3zi87cjma2m1wch0ks45b0v6d05anxqsrpn4bladp8plg"
+   "commit": "3c4bb901bbcd4f8f58178075dc2422550a7f2834",
+   "sha256": "1zczmcv8562lachkvcwy6njn7zkgny08iznpmrx821wr8mh52wnn"
   },
   "stable": {
    "version": [
     0,
-    6
+    7
    ],
    "deps": [
     "bui",
     "dash",
-    "dash-functional",
     "f",
+    "ht",
     "lsp-mode",
     "lsp-treemacs",
     "posframe",
     "s"
    ],
-   "commit": "35db94e81c592246675f300aaca4a70966b8a5fc",
-   "sha256": "1d4hdydfk86d4slibigyhwng8wx3vzyap8hp5iv0h7wr6868m4iv"
+   "commit": "3c4bb901bbcd4f8f58178075dc2422550a7f2834",
+   "sha256": "1zczmcv8562lachkvcwy6njn7zkgny08iznpmrx821wr8mh52wnn"
   }
  },
  {
@@ -18604,26 +18553,20 @@
   "repo": "bradyt/dart-mode",
   "unstable": {
    "version": [
-    20210301,
+    20210830,
     0
    ],
-   "commit": "43975c92080e307c4bc14a4773a61195d2062fd9",
-   "sha256": "0zpjrq3cra6q6pd52skm11wj0j75v8cnamv504hlq4rgd87vkz2p"
+   "commit": "3bac14200f9f8f8fcebc383087572da5c3823c34",
+   "sha256": "1vql8m4nj0brmv58b6lkbhykik8n6j4i7d3nylcls78y7ihc2cz8"
   },
   "stable": {
    "version": [
     1,
     0,
-    5
-   ],
-   "deps": [
-    "cl-lib",
-    "dash",
-    "flycheck",
-    "s"
+    7
    ],
-   "commit": "d414a5faf22f7fafbb0a8208b88cecd6324704bf",
-   "sha256": "1qmdlwjmmqyyb65sqvfpygifai5m0llc815vp0jqwp8ldd8ls172"
+   "commit": "3bac14200f9f8f8fcebc383087572da5c3823c34",
+   "sha256": "1vql8m4nj0brmv58b6lkbhykik8n6j4i7d3nylcls78y7ihc2cz8"
   }
  },
  {
@@ -18670,20 +18613,20 @@
   "repo": "magnars/dash.el",
   "unstable": {
    "version": [
-    20210708,
-    2009
+    20210826,
+    1149
    ],
-   "commit": "2675596b9ac1c4b9d47b93e227f06f8ec6755ec6",
-   "sha256": "0wycrcl79mv253vzf2y92qz9i52mi5xa82f9i4rgnqa02f2m633h"
+   "commit": "39d067b9fbb2db65fc7a6938bfb21489ad990cb4",
+   "sha256": "0z6f8y1m9amhg427iz1d4xcyr6n0kj5w7kmiz134p320ixsdnzd8"
   },
   "stable": {
    "version": [
     2,
     19,
-    0
+    1
    ],
-   "commit": "2675596b9ac1c4b9d47b93e227f06f8ec6755ec6",
-   "sha256": "0wycrcl79mv253vzf2y92qz9i52mi5xa82f9i4rgnqa02f2m633h"
+   "commit": "39d067b9fbb2db65fc7a6938bfb21489ad990cb4",
+   "sha256": "0z6f8y1m9amhg427iz1d4xcyr6n0kj5w7kmiz134p320ixsdnzd8"
   }
  },
  {
@@ -18724,15 +18667,15 @@
   "repo": "dash-docs-el/dash-docs",
   "unstable": {
    "version": [
-    20200516,
-    1943
+    20210830,
+    926
    ],
    "deps": [
     "async",
     "cl-lib"
    ],
-   "commit": "dafc8fc9f1ddb2e4e39e0b8d066c42d5d7ce8d06",
-   "sha256": "0n6d3mm43gj16v8kjjradcfik93wb89dsqnfcbskb28bvcamafid"
+   "commit": "29848b6b347ac520f7646c200ed2ec36cea3feda",
+   "sha256": "06yp1p0ir67vb2rpva6wvk3vyfxzl0bmrixikawwk6l2bph2z1x3"
   }
  },
  {
@@ -18749,20 +18692,20 @@
    "deps": [
     "dash"
    ],
-   "commit": "2675596b9ac1c4b9d47b93e227f06f8ec6755ec6",
-   "sha256": "0wycrcl79mv253vzf2y92qz9i52mi5xa82f9i4rgnqa02f2m633h"
+   "commit": "39d067b9fbb2db65fc7a6938bfb21489ad990cb4",
+   "sha256": "0z6f8y1m9amhg427iz1d4xcyr6n0kj5w7kmiz134p320ixsdnzd8"
   },
   "stable": {
    "version": [
     2,
     19,
-    0
+    1
    ],
    "deps": [
     "dash"
    ],
-   "commit": "2675596b9ac1c4b9d47b93e227f06f8ec6755ec6",
-   "sha256": "0wycrcl79mv253vzf2y92qz9i52mi5xa82f9i4rgnqa02f2m633h"
+   "commit": "39d067b9fbb2db65fc7a6938bfb21489ad990cb4",
+   "sha256": "0z6f8y1m9amhg427iz1d4xcyr6n0kj5w7kmiz134p320ixsdnzd8"
   }
  },
  {
@@ -18773,11 +18716,11 @@
   "repo": "emacs-dashboard/emacs-dashboard",
   "unstable": {
    "version": [
-    20210815,
-    445
+    20210827,
+    239
    ],
-   "commit": "3926b1b756fb0be5f84776f578a05d31a244d5d4",
-   "sha256": "146bddpj6w70i1579bh3qdx0lphyfq2zhlhal5mmbcalrd6c785h"
+   "commit": "f7287f026103a44cf290fe737b6b9d841eddcaca",
+   "sha256": "184pa120is5jk71174bna61yii2pmdkj1m6r7v16pzvqg5zqbsgj"
   },
   "stable": {
    "version": [
@@ -19159,16 +19102,16 @@
   "repo": "Wilfred/deadgrep",
   "unstable": {
    "version": [
-    20210510,
-    416
+    20210830,
+    656
    ],
    "deps": [
     "dash",
     "s",
     "spinner"
    ],
-   "commit": "341331918cc83b6cabf7ae91e8dba5b0de57b285",
-   "sha256": "15x0v6s67wz7bql5z57xy2wbklc8b6nb166yswdzfdvrv5301ri1"
+   "commit": "4ec21e644ef482a913c64f068ec8d602eedac1c6",
+   "sha256": "1ipjdwnf6c9qdwg4klkf6g06jj4lgap75ms5yq6a0gg2075d84jk"
   },
   "stable": {
    "version": [
@@ -19777,11 +19720,11 @@
   "repo": "astoff/devdocs.el",
   "unstable": {
    "version": [
-    20210818,
-    1622
+    20210904,
+    1759
    ],
-   "commit": "19f897f03296fba882a7697d438f0e13529718ad",
-   "sha256": "0vygmqb7xwlmsl9in0qxnfrl0gjkjaxxg9xnxg55y55k1sf4wlbc"
+   "commit": "df9cec79ed6e7147a71fcad84835b928375047a7",
+   "sha256": "08zl01vchv6vdixqk021iwjvfbk125vh2ww59mr36cs8ibd887va"
   }
  },
  {
@@ -20009,14 +19952,14 @@
   "repo": "dgutov/diff-hl",
   "unstable": {
    "version": [
-    20210811,
-    28
+    20210831,
+    118
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "dbd46bf23c2efc466a640a7e398ca39a51c1145e",
-   "sha256": "003ks20f0n1w5h8vzsqknzbddrfih036is6q1n43zgqdnh3mlzld"
+   "commit": "a682de60187763128d2d0a85f1d168d89877691f",
+   "sha256": "1bcswy1mkpp0ly36l65amq4f8gyarm2gmzv8v8h6s96vg433nwkb"
   },
   "stable": {
    "version": [
@@ -22018,8 +21961,8 @@
   "repo": "Silex/docker.el",
   "unstable": {
    "version": [
-    20210804,
-    1308
+    20210829,
+    911
    ],
    "deps": [
     "dash",
@@ -22029,8 +21972,8 @@
     "tablist",
     "transient"
    ],
-   "commit": "a13ff981746fc69b0b0607e55346ef85207d6ea7",
-   "sha256": "12b1ha8rk8fs3234qvpbc0sp7qa6lbfpf78fvrv7yb1213kxs133"
+   "commit": "f050d64c81575429c3c5562a1c8efddfb1ac22b4",
+   "sha256": "1izy99and0jm7dmmgv9zjy4586xzi15dpa789fl2yw6xc7609khy"
   },
   "stable": {
    "version": [
@@ -22163,19 +22106,19 @@
   "repo": "spotify/dockerfile-mode",
   "unstable": {
    "version": [
-    20210404,
-    2224
+    20210828,
+    1805
    ],
-   "commit": "ad06a41259ff2961d603bf23a3a8fbd22dde2161",
-   "sha256": "0p6byqjfzlq3g5ql77zghljj9vmnm9q2ffkjls1rv6q5rdj7p8c1"
+   "commit": "628315e2e4ab2f269548126444234caa057b2c75",
+   "sha256": "09pd8mfa45fy95mdg52fsafj3d1d5l52rskmw6q5np59dyzwch1b"
   },
   "stable": {
    "version": [
     1,
-    4
+    5
    ],
-   "commit": "ed1d04c89cd8b53963f2dcae7cb3a46967e0abbf",
-   "sha256": "1ypkihd9si769r6k0lfrv8jq8mjv4gyhiwyi820sayfppvma5rj0"
+   "commit": "628315e2e4ab2f269548126444234caa057b2c75",
+   "sha256": "09pd8mfa45fy95mdg52fsafj3d1d5l52rskmw6q5np59dyzwch1b"
   }
  },
  {
@@ -22269,14 +22212,14 @@
   "repo": "alphapapa/dogears.el",
   "unstable": {
    "version": [
-    20210819,
-    59
+    20210903,
+    514
    ],
    "deps": [
     "map"
    ],
-   "commit": "c0fa3f6318c660234e77b108f8486dfc39869071",
-   "sha256": "0bafs58xrlwk2f8swykwhvs1wilvbm2593gjmvdrwhy4hwg0n6f2"
+   "commit": "00dd88cc53d3a7d6ddeb3c6eea2c2a37d9b610d6",
+   "sha256": "196gh32l18laawqypc9l08pmqrs48lj5g4wj2m1vl4c13mff5giz"
   }
  },
  {
@@ -22425,15 +22368,15 @@
   "repo": "elken/doom-modeline-now-playing",
   "unstable": {
    "version": [
-    20210202,
-    1948
+    20210831,
+    1442
    ],
    "deps": [
     "async",
     "doom-modeline"
    ],
-   "commit": "bed9e4da626ede148c7d362188b2e7729e2a8a4f",
-   "sha256": "1rz50wyinj9nmz37wam4rsdi5igmvdfp6pwn3rmzqsrdp3j81smv"
+   "commit": "ef9158dfdf32e8eb789b69e7394d0bddaa68f42c",
+   "sha256": "1namv6qfmf5xxwbhsl5887cp41y8krr7g9vf3dzvi5n924ixlm2l"
   }
  },
  {
@@ -22937,8 +22880,8 @@
   "repo": "dtk01/dtk",
   "unstable": {
    "version": [
-    20210227,
-    2121
+    20210906,
+    46
    ],
    "deps": [
     "cl-lib",
@@ -22946,8 +22889,8 @@
     "s",
     "seq"
    ],
-   "commit": "2a2a635e2b1d8243a41df0450e45fc8c75c6674b",
-   "sha256": "0kd8lkvaxqaz4ns8mwyczbbjyi68r3gicngnrichwlbl27am1zvm"
+   "commit": "1e871c7675e7617ccd1bc7186a15ebe577dac46e",
+   "sha256": "0chaffjwbqlrbhf0if817d5ril7xhyzwf72ik3yldyrymwknnbfh"
   }
  },
  {
@@ -23108,8 +23051,8 @@
     20210715,
     548
    ],
-   "commit": "d6e490c24dfb4607080b6a41930bb9d378bc2a43",
-   "sha256": "1kq8griallh81wkn91j6kr0gi9y417gakhhfrzzby5gi998lijyb"
+   "commit": "fd81ea25790c7134032f1d43df0fc84cbaea979d",
+   "sha256": "0qv1pybkx22m5vdf499sl7wrwx6c97wwdl1cxv4ld6cnsjbrx1r6"
   },
   "stable": {
    "version": [
@@ -23643,6 +23586,21 @@
    "sha256": "0n1vlzvq5mv7z1yffjjqm9ixd3r0cljr60kg55l9pj9kp72a4iv8"
   }
  },
+ {
+  "ename": "earthfile-mode",
+  "commit": "3df5031b52e919ace5b07c588eec343ed35cb416",
+  "sha256": "1gcdbfzd0v5rs6wfssh8dgby9rmgyar2zqphh2whjvzqp95axh5g",
+  "fetcher": "github",
+  "repo": "earthly/earthly-emacs",
+  "unstable": {
+   "version": [
+    20210903,
+    230
+   ],
+   "commit": "16f262dbeec1e0b9f7f3a6a7cbafbed76e39d8d8",
+   "sha256": "0j359dvmgkwrwcx24ncg34sfyxmkharpsniszmd7gjl2cq8sjja2"
+  }
+ },
  {
   "ename": "easy-after-load",
   "commit": "384ffc463cc6edb4806f8da68bd251e662718e65",
@@ -23859,14 +23817,14 @@
   "repo": "joostkremers/ebib",
   "unstable": {
    "version": [
-    20210809,
-    1349
+    20210902,
+    2151
    ],
    "deps": [
     "parsebib"
    ],
-   "commit": "831ffcca35601e169c0778035688c5d17d138b58",
-   "sha256": "04kw0akp35r2ibrcav4kaf34d1xs8pckjiygv7h1nqpv6dmrgfq7"
+   "commit": "85da632406297f7289b9bdd3803684575cfae886",
+   "sha256": "0hbpchpmby54jp5xflj8ckdcpjj9chyhl6fkk7ng6l0rgzxi1z30"
   },
   "stable": {
    "version": [
@@ -24348,15 +24306,15 @@
   "repo": "editorconfig/editorconfig-emacs",
   "unstable": {
    "version": [
-    20210813,
-    1301
+    20210830,
+    1025
    ],
    "deps": [
     "cl-lib",
     "nadvice"
    ],
-   "commit": "375418d1d63f6ec780876593181b6d39054919da",
-   "sha256": "1lqxgc24gr67yhi64i9v4w2dcjhpx99jg1kr25gr2byqkkdldkz0"
+   "commit": "2ab86dc9a8ed7a669ca348252d4af46522b5c411",
+   "sha256": "1ii93vw55vqik765sm79gvlhlnp9xgqzml2ibwwkrfgz7gip9i0m"
   },
   "stable": {
    "version": [
@@ -24723,8 +24681,8 @@
   "repo": "joaotavora/eglot",
   "unstable": {
    "version": [
-    20210817,
-    912
+    20210905,
+    1905
    ],
    "deps": [
     "eldoc",
@@ -24733,8 +24691,8 @@
     "project",
     "xref"
    ],
-   "commit": "a697084d8dfe29783985f298d38863ea5d59c632",
-   "sha256": "10x0jnhdn7565nkp134jmadcdgq36436rvd5zbc8187hc9j90396"
+   "commit": "c17bdf6c98d6bf0f1a85f1175556e1038654402f",
+   "sha256": "10liic4skqd5qr1zw18k0kx50i2m5pa90vc4yypli5c6bpadsyq4"
   },
   "stable": {
    "version": [
@@ -25045,8 +25003,8 @@
     20210613,
     1418
    ],
-   "commit": "ec47ecf257bf010cf1f3061e2061c26f78e61540",
-   "sha256": "0l7z9dn5gpscvpizj0pvqcn36jhjcr7s1xr4x6fg72alw2bg71dk"
+   "commit": "b5a5a405d04f61ec9c5fcb19357a50a4b9e36a25",
+   "sha256": "1w6ps78saxdvx64a2y1vvzn11mvb6bw9657zfin0yibh2s91hqrk"
   },
   "stable": {
    "version": [
@@ -25560,14 +25518,14 @@
   "repo": "davidshepherd7/electric-operator",
   "unstable": {
    "version": [
-    20210320,
-    1511
+    20210906,
+    1235
    ],
    "deps": [
     "dash"
    ],
-   "commit": "ecc59d313dd9ddfc4d6a2a3c7a9374aaf214e653",
-   "sha256": "0qy8s0vqaxkksplasang3n9bqnq7q43lfyd0jl39nynlrg8avhpc"
+   "commit": "14def81d88bf4344a335e68007324e3f3ef5c435",
+   "sha256": "1p4kpxq8fvdcs5za79c4pzw1g8108kyfl9rcybs0g75fjxk1f2jb"
   },
   "stable": {
    "version": [
@@ -25850,26 +25808,26 @@
   "repo": "sp1ff/elfeed-score",
   "unstable": {
    "version": [
-    20210805,
-    1535
+    20210831,
+    1423
    ],
    "deps": [
     "elfeed"
    ],
-   "commit": "53d4154c7d993ea5424535b3f0c4e9e75388e36e",
-   "sha256": "0ffv2adqnnyvwc6axxi1j32l36q35iddmcazpczh2js2hzp2gw51"
+   "commit": "2c8093e83491b9191115276e649dd87438726348",
+   "sha256": "1r77b5vj4klqww7q7flw8h5i9w6y36zv2n7hx36pp1sav6s3a4r9"
   },
   "stable": {
    "version": [
     0,
     8,
-    4
+    6
    ],
    "deps": [
     "elfeed"
    ],
-   "commit": "1842f26d7ab520acbc6f491bc8e064af67be7a6b",
-   "sha256": "1whf7nxfpb003wk9v15ib4xy1a7dfygdkg7jf3ly5z5l81607ap8"
+   "commit": "2c8093e83491b9191115276e649dd87438726348",
+   "sha256": "1r77b5vj4klqww7q7flw8h5i9w6y36zv2n7hx36pp1sav6s3a4r9"
   }
  },
  {
@@ -25927,14 +25885,14 @@
   "repo": "TobiasZawada/elgrep",
   "unstable": {
    "version": [
-    20210205,
-    733
+    20210829,
+    1619
    ],
    "deps": [
     "async"
    ],
-   "commit": "b627cc0f307161e580e9450ad5334687b9406a16",
-   "sha256": "17nbjr5dll5n0m52p3isw8gkkza5iqxlhamhv7x61vjd8w72gl3d"
+   "commit": "ed1ddf377447a82d643b46f3a72cbf5ecb21fb4b",
+   "sha256": "0na0s42ifv260mbv1djn7yqalcsyahsgyqrqf8lvxc1qbiisrzxv"
   },
   "stable": {
    "version": [
@@ -26406,20 +26364,20 @@
   "repo": "sp1ff/elmpd",
   "unstable": {
    "version": [
-    20201107,
-    428
+    20210904,
+    7
    ],
-   "commit": "0d0456f2b9bfffbe452b6d94b9cd8798c52fc80e",
-   "sha256": "00qkkjd397y0mlank1hwqvfhp4m53rs5jpd8gfcyjl53ka9dg587"
+   "commit": "c9e413fcb6c526c86e1a64d45c7ea94aceca4e6e",
+   "sha256": "1vxdavimnd34ivkx40xnnr472b94yz5l12g9xi4i21p1x0kqqhwp"
   },
   "stable": {
    "version": [
     0,
-    1,
-    8
+    2,
+    3
    ],
-   "commit": "1356343300140a77f462e690045584c85bd05c94",
-   "sha256": "0iwmn54v78fgch6cx9qp3cpdfqifqs6g36203xwqmkb4kgvwsg7m"
+   "commit": "4b42a90610fdb05ac1a2811da5acd55493715795",
+   "sha256": "1nj310mnckf5mpqici67jzdydbby50la6g6vq7qdaji0c98c335b"
   }
  },
  {
@@ -27275,11 +27233,11 @@
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20210823,
-    1719
+    20210905,
+    1435
    ],
-   "commit": "ca517fdabd182b0b905d0ef0cb380facb6697670",
-   "sha256": "1pb6rarb86x9bl064jqick3d7znl0a7ibx27yx30nivi5plrkb3j"
+   "commit": "d21277a638827623ab84e9e6341312a2da5062ab",
+   "sha256": "12kl6a4y46vldxc25s7npm0748j4hj8g0vvnhfnxy8iq8q2m2i3j"
   },
   "stable": {
    "version": [
@@ -27298,15 +27256,15 @@
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20210816,
-    1819
+    20210829,
+    1334
    ],
    "deps": [
     "consult",
     "embark"
    ],
-   "commit": "ca517fdabd182b0b905d0ef0cb380facb6697670",
-   "sha256": "1pb6rarb86x9bl064jqick3d7znl0a7ibx27yx30nivi5plrkb3j"
+   "commit": "d21277a638827623ab84e9e6341312a2da5062ab",
+   "sha256": "12kl6a4y46vldxc25s7npm0748j4hj8g0vvnhfnxy8iq8q2m2i3j"
   },
   "stable": {
    "version": [
@@ -28388,8 +28346,8 @@
    "deps": [
     "dash"
    ],
-   "commit": "831fcaced262a9dd650bc80241c8214d57de4cdc",
-   "sha256": "1rgkczdz4ppi0h87vbx10h574xfqn1ba09j3cswhvkxm6w1hram4"
+   "commit": "f9d741baf42232125663c1d27e01ec04ab0ca85f",
+   "sha256": "0cxax1dgznzvfzwy00spqi609q93gxkabcy6jm6009029gmsdhdr"
   }
  },
  {
@@ -28879,8 +28837,8 @@
     20200914,
     644
    ],
-   "commit": "2bab72d99ae3330cbf3a94450a647158838a1d1b",
-   "sha256": "1xb1rawj2hl12xmpn9xk2zw69wpvx2ssd3wj4k32dhgi2vcg2rck"
+   "commit": "731f300deac14e10792a0bbf22c86cbe0c9c7e4b",
+   "sha256": "1fgqk0xvfxaqj737b62ngnqivd8fhp5pakwbh2zvvdl76frkbsmv"
   },
   "stable": {
    "version": [
@@ -28903,17 +28861,17 @@
     20210315,
     1640
    ],
-   "commit": "988e8112a6db6f5e16380df30f1aa52b1b233662",
-   "sha256": "0j3b9cd2hzf2i8lzi2xy39bj2q2fqgcsrsim4viknqsv6awqw04y"
+   "commit": "2ef0ca21ddf75c28b6a1ca07d20c33cbdc24e853",
+   "sha256": "1dzj8frv80lx34chv94ksm83749l7f8195iy337vcpbvgpzf4arf"
   },
   "stable": {
    "version": [
     24,
     0,
-    5
+    6
    ],
-   "commit": "a29aeb16660f2a91aaa24c474d57c6ee7754ee0a",
-   "sha256": "153kg6351yrkilr4gwg1jh7ifxpz9ar664mz7vdax9sy31q9i771"
+   "commit": "163593593441984f8446f513bdc7684ac5fe067e",
+   "sha256": "0z01hkzf2y6lz20s2vkn4q874lb6n6j00jkbgk4gg60rhrmq904z"
   }
  },
  {
@@ -29219,14 +29177,14 @@
   "repo": "dieggsy/esh-autosuggest",
   "unstable": {
    "version": [
-    20210224,
-    2242
+    20210906,
+    1446
    ],
    "deps": [
     "company"
    ],
-   "commit": "30203fc7b8b63a489f34f74ca8b041bf61f4358f",
-   "sha256": "0w34m9va83grw5j566i5sdgkz475fhf3hibx9p1m0a92p1mg9v8s"
+   "commit": "bf676b137d35553debe32ff134dbec25f3978ae7",
+   "sha256": "1m255pgi2zlkjrjr3l8gk76qc5543qnaxqrwgcpb2z9gq51ivfw2"
   },
   "stable": {
    "version": [
@@ -30360,15 +30318,15 @@
   "repo": "emacs-evil/evil",
   "unstable": {
    "version": [
-    20210810,
-    844
+    20210902,
+    2016
    ],
    "deps": [
     "cl-lib",
     "goto-chg"
    ],
-   "commit": "dceb73603d397f7e42a541976d8ec0711248d38c",
-   "sha256": "1jwah95cnlgsdqkk56d0jhshcxydz5w3x5dsxnxckipddrs3ncfm"
+   "commit": "82e5becae21b7768ffbb4728bce83dab8751d610",
+   "sha256": "1jkijmfr5bvvp7yl3rdyg9yqp2za855hiymbrpy0cvqljddjs0zv"
   },
   "stable": {
    "version": [
@@ -30562,15 +30520,15 @@
   "repo": "emacs-evil/evil-collection",
   "unstable": {
    "version": [
-    20210823,
-    2212
+    20210904,
+    830
    ],
    "deps": [
     "annalist",
     "evil"
    ],
-   "commit": "0a836facbc1f917c863699eea3eaecc78ac81686",
-   "sha256": "0zrg4yj62vfpkffz0219ibwqi1yyadj9aaa6qlyz8z6bjg0d7vjz"
+   "commit": "869d056dcab5eb9781824bcd591bf946969b8b41",
+   "sha256": "0vm5xncxvnys957pxq6ih6bz65v65aglpjavbf5lypycwjq55iqn"
   },
   "stable": {
    "version": [
@@ -31888,8 +31846,8 @@
    "deps": [
     "evil"
    ],
-   "commit": "dceb73603d397f7e42a541976d8ec0711248d38c",
-   "sha256": "1jwah95cnlgsdqkk56d0jhshcxydz5w3x5dsxnxckipddrs3ncfm"
+   "commit": "82e5becae21b7768ffbb4728bce83dab8751d610",
+   "sha256": "1jkijmfr5bvvp7yl3rdyg9yqp2za855hiymbrpy0cvqljddjs0zv"
   },
   "stable": {
    "version": [
@@ -32073,22 +32031,22 @@
   }
  },
  {
-  "ename": "evil-textobj-treesitter",
-  "commit": "949eb5d82e26e37685c3155b22b329e387f0fd59",
-  "sha256": "1mxx6fcj7k1k9gnjgcs316x92jdicsrx6l584vkzx09h7fz2p4da",
+  "ename": "evil-textobj-tree-sitter",
+  "commit": "fcddf8865ace77c50846d55ac77c615bd8f3af63",
+  "sha256": "1zns7rr449m186h8br4xv77n26qjdq4whc2nyil8lmkhixr3q4ny",
   "fetcher": "github",
-  "repo": "meain/evil-textobj-treesitter",
+  "repo": "meain/evil-textobj-tree-sitter",
   "unstable": {
    "version": [
-    20210816,
-    355
+    20210904,
+    1350
    ],
    "deps": [
     "evil",
     "tree-sitter"
    ],
-   "commit": "461195b882b2179a0e6f8efcd37835ab2a0ed5e2",
-   "sha256": "1yndxnxx842mhfjqs39i5wz1khm1sha2dr1nhzhi60mz4ywyqyl3"
+   "commit": "a315a8832fc170c163be01c31b625b19641ce20a",
+   "sha256": "0msg9kpj4sajcszjamb8gqbi9hdhybsg1gdajprzg0p5z09sv863"
   }
  },
  {
@@ -33214,21 +33172,6 @@
    "sha256": "0slvrgw508388il24wlx9g0bf32anpk6rbhmb2r99anq2vhn4b4g"
   }
  },
- {
-  "ename": "fakespace",
-  "commit": "778dbe1fd1d2ecebb499ad66bc950e586f231c52",
-  "sha256": "09dsmrqax4wfcw8fd5jf07bjxm5dizpc2qvjkqwg74j2n352wv27",
-  "fetcher": "github",
-  "repo": "skeeto/elisp-fakespace",
-  "unstable": {
-   "version": [
-    20120818,
-    6
-   ],
-   "commit": "d1bd1f4b14b2690d7a67f9a52622ec51ed84813a",
-   "sha256": "11fm0h9rily5731s137mgv8rdbfqi99s6f36bgr0arwbq3f2j3fs"
-  }
- },
  {
   "ename": "fakir",
   "commit": "d0a8abd5fd77a14b957f53b5bc8474403cc1e18f",
@@ -33280,14 +33223,14 @@
   "repo": "jrosdahl/fancy-dabbrev",
   "unstable": {
    "version": [
-    20210823,
-    1838
+    20210901,
+    637
    ],
    "deps": [
     "popup"
    ],
-   "commit": "f3b05ad56688f2ca13db053e090a1273cf2deed0",
-   "sha256": "1hj15wi9jxwjamz345jssx9gd4m9cbdisvmq7mg5vhk89k4h0mvd"
+   "commit": "a2e8449e4ceda45adc5ab7b7d2225c2cc3765371",
+   "sha256": "165mv9v18fyyha4b27yhardb1k8i30qjchz1lgrfnzv15qv0d7yg"
   }
  },
  {
@@ -33345,14 +33288,14 @@
   "repo": "condy0919/fanyi.el",
   "unstable": {
    "version": [
-    20210820,
-    423
+    20210905,
+    1203
    ],
    "deps": [
     "s"
    ],
-   "commit": "5f4fd0dbee514bada012ab3ecc9c767b8910828e",
-   "sha256": "1lzmhn0bn6qjyq441bp39gq4wd1xvrcygzrfm6v6srywb6s34dm1"
+   "commit": "352fc9ae3230e87470fcbb638d623169c2e582f9",
+   "sha256": "06w54klzl9781bxmxhx0vhj1yj6ym8i68fb1bry9yhy8r3qamyip"
   }
  },
  {
@@ -34147,6 +34090,48 @@
    "sha256": "1mx05zfdrkwb50l7f0iycsqw23b1gxzacfnssclb42xdjxxmyhdj"
   }
  },
+ {
+  "ename": "finito",
+  "commit": "4b6af066aedc1cc3116d6efe2aeb9ffa375edaae",
+  "sha256": "0451nqkz7riqaz5apzxn2ff0mr3484srx9y54hj9vpdmmvp1bfd0",
+  "fetcher": "github",
+  "repo": "LaurenceWarne/finito.el",
+  "unstable": {
+   "version": [
+    20210904,
+    1352
+   ],
+   "deps": [
+    "async",
+    "dash",
+    "f",
+    "graphql",
+    "request",
+    "s",
+    "transient"
+   ],
+   "commit": "0895002dfacdaab9010a35c190139384935cb4d0",
+   "sha256": "0cg6axjv41da3ryxq2vszhn8f7jslc8ipf8izh1h7ldg2li5kz9c"
+  },
+  "stable": {
+   "version": [
+    0,
+    2,
+    0
+   ],
+   "deps": [
+    "async",
+    "dash",
+    "f",
+    "graphql",
+    "request",
+    "s",
+    "transient"
+   ],
+   "commit": "bf720fec1fcd46664dce66a667ef77a1c80ef89a",
+   "sha256": "0q55ny88rpc2xrnkbpmifb9nnshjlx69mwf6kvxqryljvcjbk69y"
+  }
+ },
  {
   "ename": "fiplr",
   "commit": "7fabdb05de9b8ec18a3a566f99688b50443b6b44",
@@ -34208,39 +34193,6 @@
    "sha256": "1vrpnv7555mbsksflgdkg7hc65fjcyzvzv2261y043rlh2qrn0sy"
   }
  },
- {
-  "ename": "firefox-controller",
-  "commit": "70a69c20f8dcf73c878f2172dcc9f1796fdc0408",
-  "sha256": "03y96b3l75w9al8ylijnlb8pcfkwddyfnh8xwig1b6k08zxfgal6",
-  "fetcher": "github",
-  "repo": "cute-jumper/emacs-firefox-controller",
-  "unstable": {
-   "version": [
-    20160320,
-    1847
-   ],
-   "deps": [
-    "cl-lib",
-    "moz",
-    "popwin"
-   ],
-   "commit": "a8af8cbf70afaf6b89a26d6ac69af8e92afc181f",
-   "sha256": "0icgl88pwizwzkdqsxbwhnc6pdyqsfd7wgjnkvg3206i7hcqwpsp"
-  },
-  "stable": {
-   "version": [
-    2,
-    1
-   ],
-   "deps": [
-    "cl-lib",
-    "moz",
-    "popwin"
-   ],
-   "commit": "a8af8cbf70afaf6b89a26d6ac69af8e92afc181f",
-   "sha256": "0icgl88pwizwzkdqsxbwhnc6pdyqsfd7wgjnkvg3206i7hcqwpsp"
-  }
- },
  {
   "ename": "fireplace",
   "commit": "4c1ac52c1cfe7ccf46092c2d299ebbffdc1b7609",
@@ -36090,8 +36042,8 @@
   "repo": "flycheck/flycheck-haskell",
   "unstable": {
    "version": [
-    20200927,
-    1603
+    20210829,
+    1143
    ],
    "deps": [
     "dash",
@@ -36100,8 +36052,8 @@
     "let-alist",
     "seq"
    ],
-   "commit": "f04842252babd37c0ac60e069272a3477b538332",
-   "sha256": "1icvbc3f8mfpm1p4s7qcvkl5q5p021jjinmbc5js46xgsl3bjkr6"
+   "commit": "16b748c033e30216259fa8c9c23616db36750a58",
+   "sha256": "08agklr9mw4rxr5mq9c5ynhqsjp5knc7571rnr19iziq33r8srl9"
   },
   "stable": {
    "version": [
@@ -39334,8 +39286,8 @@
   "repo": "magit/forge",
   "unstable": {
    "version": [
-    20210822,
-    840
+    20210906,
+    1234
    ],
    "deps": [
     "closql",
@@ -39348,8 +39300,8 @@
     "transient",
     "yaml"
    ],
-   "commit": "a3e6f8aab16a8213cd389fe79d8c02300d26cab7",
-   "sha256": "0n6p63kfibpz4161wb2f6516ncv3h9algxlgdgrd5lsnn0ympr26"
+   "commit": "86e18914eac706928e66705418c765f34d077703",
+   "sha256": "01i8vb120vn8wmiscyjhk3zl7qk0zrnydkq4d282w9b5sqzrgjpp"
   },
   "stable": {
    "version": [
@@ -39488,11 +39440,11 @@
   "repo": "larsbrinkhoff/forth-mode",
   "unstable": {
    "version": [
-    20210123,
-    900
+    20210829,
+    1824
    ],
-   "commit": "f44fa6481ffe2b4321d462c3fab78a858f2a8ae9",
-   "sha256": "08p9ddxs3ya7an2p485wrw5ywimbgnqrihriyc4aaq963zpssk2c"
+   "commit": "38d5152011ee67e0cff9d4a5ddfb1f908e5be013",
+   "sha256": "09irbi8z1p2006abl4fnkyfj3c16nzzf55wqighlc2ri2v8bbisb"
   }
  },
  {
@@ -39554,8 +39506,8 @@
    "deps": [
     "seq"
    ],
-   "commit": "7de7159a58e0594c0120d66af78f65264f61ea5f",
-   "sha256": "0y7dd6qq4b95scj7fay4zzhkf0g0x89npylc4v1hz59b1yyylfqy"
+   "commit": "60f4dc4f02a8ea222abcd51556163e7861f0fbe8",
+   "sha256": "09i4ilwgrnw8ymlzd4rzwnbhwz0c7axrlr2pn0nmzp3v60lhxnl2"
   },
   "stable": {
    "version": [
@@ -40391,11 +40343,11 @@
   "repo": "10sr/fuzzy-finder-el",
   "unstable": {
    "version": [
-    20200909,
-    907
+    20210906,
+    217
    ],
-   "commit": "c19235a35db076eebb5ad31fb42daf6520620f6d",
-   "sha256": "0nwbvgj2z15g88d9mgbc408xhsf3wx8r1ky70cgn7kqfv4wvd25n"
+   "commit": "915a281fc8e50df84dcc205f9357e8314d60fa54",
+   "sha256": "15b6nbkv8xpvin8i1443s1mnpag5p33asgwpxijrmwp3xm2xkyl6"
   },
   "stable": {
    "version": [
@@ -40507,11 +40459,11 @@
   "repo": "bling/fzf.el",
   "unstable": {
    "version": [
-    20210619,
-    1421
+    20210826,
+    140
    ],
-   "commit": "c975001725e4b7f58dd9379a64c170f07734af59",
-   "sha256": "01d303vbn7vvhl1g1wpmpy90h5vaj3yimzgmhnmswc2qc2s3cnhq"
+   "commit": "e045e7ede6a3d5f792cd11efe5e83cf60d8081bb",
+   "sha256": "0y4abgwcb28dpnzqcl2dylymnkg1v91nrnpsrly0dp8bf0aiafrq"
   },
   "stable": {
    "version": [
@@ -40695,14 +40647,14 @@
   "repo": "ahungry/geben",
   "unstable": {
    "version": [
-    20170801,
-    1251
+    20210830,
+    422
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "ec3f5e9376cf1ea5615990bd8c212543d57f033b",
-   "sha256": "0860nnarbm76jp40v7p5d2wdnq12p03paiw17g3h5p27wnaj611d"
+   "commit": "d3706387ed25b3037338572f3968b4cc2d8825a0",
+   "sha256": "05kvg13mknn4xgzik637kgg5qa7qhz3626v2ny2p86lga1pzm3yq"
   },
   "stable": {
    "version": [
@@ -40775,8 +40727,8 @@
     20210808,
     16
    ],
-   "commit": "77d4c3a91c0acdb16cefa8a3e0efac3435aebdc0",
-   "sha256": "07g1zlf9kmfish2wa6m376xba0nv6n4spw8wbmr90a56xj0qpswc"
+   "commit": "327ff01e5b9c6e019fdd0cb710a4c19082249345",
+   "sha256": "0vis470dhk7adpxr335wq33jv1035sd3vj1cxdq3jsx8biqas4c1"
   },
   "stable": {
    "version": [
@@ -41082,11 +41034,11 @@
   "url": "https://git.carcosa.net/jmcbray/gemini.el.git",
   "unstable": {
    "version": [
-    20210611,
-    1833
+    20210901,
+    1406
    ],
-   "commit": "97e096ab2400bbe3c0f6d19fb49bd952f2f14e03",
-   "sha256": "1l092mhpv8dg00ln4yv040kmha7556klm5bqfdvc9ysjnfiwprkd"
+   "commit": "0a02e97cc2ce2ddd97c7624187c7e7b6ab2e9fe7",
+   "sha256": "18vd78ya03d3x7aib2x7d3snripi7r5xrkyi7vm2xxzx91fan4rf"
   },
   "stable": {
    "version": [
@@ -41223,6 +41175,21 @@
    "sha256": "0344w4sbd6wlgl13j163v0hzjw9nwhvpr5s7658xsdd90wp4i701"
   }
  },
+ {
+  "ename": "germanium",
+  "commit": "6cc59833eeabaa1bb4347f158e8794683dc3a15e",
+  "sha256": "0g5lqdgnv720l0s41ql5jx3gvzckw0fhgdmn3f46hckwpvvhrmah",
+  "fetcher": "github",
+  "repo": "matsuyoshi30/germanium-el",
+  "unstable": {
+   "version": [
+    20210821,
+    1813
+   ],
+   "commit": "88a14826695b60ac218c2b3beadba0dbd89bcd60",
+   "sha256": "1h85zpli5ysbfx6j0ajmkyngmj1nq6qwkx94kl0risamz8lxvk7r"
+  }
+ },
  {
   "ename": "gerrit",
   "commit": "3b966a2476cf10234686e49d808bcbabe0686891",
@@ -41873,8 +41840,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "5a0cf9aaa9acf53c68c0fe98883c081aa5e29dd3",
-   "sha256": "16ihqh9aqjgjs14p5i17bw0wrcc1kpzvj62fn7bk8almdy6ph4dn"
+   "commit": "d173de73e96e207d4ba3821e1d720c8d81f6bafb",
+   "sha256": "1yq077j2fvmgpji6arlliq00bcs08bhl877fsklhq6j0yif1vz9s"
   },
   "stable": {
    "version": [
@@ -42085,30 +42052,30 @@
   "repo": "akirak/git-identity.el",
   "unstable": {
    "version": [
-    20210730,
-    1037
+    20210905,
+    1208
    ],
    "deps": [
     "dash",
     "f",
     "hydra"
    ],
-   "commit": "07f0846fcc92b6c2fdd61db8aa959effd0e23d9d",
-   "sha256": "1bk1cvll02348d7dwq6dzdm0ykbxf63p16jq8j07q148qm07yf0h"
+   "commit": "e2620767694d8cd2860b632c47fbe92e20a9ef14",
+   "sha256": "1wyfszd9jzg6c7lbl2rw7xpbr6fr4rj70h0jyqnwz081j9w92bb1"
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
     "dash",
     "f",
     "hydra"
    ],
-   "commit": "d5b8dcfc9f93aecfcd9c6fb212742c165d48173f",
-   "sha256": "1dblc0vlnkm1b16pgi40yr21wh45larb7818l9q8p9nbpxcjinh2"
+   "commit": "e2620767694d8cd2860b632c47fbe92e20a9ef14",
+   "sha256": "1wyfszd9jzg6c7lbl2rw7xpbr6fr4rj70h0jyqnwz081j9w92bb1"
   }
  },
  {
@@ -43282,11 +43249,11 @@
   "repo": "lokedhs/gnu-apl-mode",
   "unstable": {
    "version": [
-    20200108,
-    1633
+    20210904,
+    509
    ],
-   "commit": "7f84eb307e9765fadcd1e0a9201ae562724ef1c9",
-   "sha256": "0aqlgsl19p2vlagdvahxxhqdcvmr8g7wlziwjvm2pina3lqfw4wc"
+   "commit": "c1203e8ff655ba776ecdc49b3420aaed4bd37952",
+   "sha256": "1hicrnwn4z0q0v39qdhfwgailgy6fw433gvk70pm779npp2zv90s"
   }
  },
  {
@@ -44776,8 +44743,8 @@
     "magit-popup",
     "s"
    ],
-   "commit": "ec5a4a7c63275875655d0fb57962ccefd68d39e5",
-   "sha256": "0zmam6s2vpdl88qd3h863gzy25m0g6bkmzrgib00807sj2i42704"
+   "commit": "e49ad93a11f6e0528d1dc2b6d6d4ec2a131636e0",
+   "sha256": "0hs2vk9fp860y2fldr6d85hlpizccj0v5a7bjmkirvfnk2w086mv"
   },
   "stable": {
    "version": [
@@ -44951,16 +44918,16 @@
     20160504,
     911
    ],
-   "commit": "99eaf70720e4a6337fbd5acb68ae45cc1779bdc4",
-   "sha256": "1jpfyqnqd8nj0g8xbiw4ar2qzxx3pvhwibr6hdzhyy9mmc4yzdgk"
+   "commit": "84f89b68ec8f79bce0b3f5b29af155a85124e3a6",
+   "sha256": "1pfaan0chvxpvf1zp3inpx47smm7rb22q4cklhw27n70cqh6qix5"
   },
   "stable": {
    "version": [
     2,
-    0
+    1
    ],
-   "commit": "d7b362e6186d263ec3eefc141dbb5b27a8773f24",
-   "sha256": "0c1d4cbnlny8gpcd20zr1wxx6ggf28jgh7sgd5r1skpsvjpbfqx2"
+   "commit": "99eaf70720e4a6337fbd5acb68ae45cc1779bdc4",
+   "sha256": "1jpfyqnqd8nj0g8xbiw4ar2qzxx3pvhwibr6hdzhyy9mmc4yzdgk"
   }
  },
  {
@@ -45504,26 +45471,27 @@
   "repo": "Groovy-Emacs-Modes/groovy-emacs-modes",
   "unstable": {
    "version": [
-    20210510,
-    317
+    20210831,
+    1601
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "99eaf70720e4a6337fbd5acb68ae45cc1779bdc4",
-   "sha256": "1jpfyqnqd8nj0g8xbiw4ar2qzxx3pvhwibr6hdzhyy9mmc4yzdgk"
+   "commit": "84f89b68ec8f79bce0b3f5b29af155a85124e3a6",
+   "sha256": "1pfaan0chvxpvf1zp3inpx47smm7rb22q4cklhw27n70cqh6qix5"
   },
   "stable": {
    "version": [
     2,
-    0
+    1
    ],
    "deps": [
+    "dash",
     "s"
    ],
-   "commit": "d7b362e6186d263ec3eefc141dbb5b27a8773f24",
-   "sha256": "0c1d4cbnlny8gpcd20zr1wxx6ggf28jgh7sgd5r1skpsvjpbfqx2"
+   "commit": "99eaf70720e4a6337fbd5acb68ae45cc1779bdc4",
+   "sha256": "1jpfyqnqd8nj0g8xbiw4ar2qzxx3pvhwibr6hdzhyy9mmc4yzdgk"
   }
  },
  {
@@ -46061,25 +46029,25 @@
   "repo": "hhvm/hack-mode",
   "unstable": {
    "version": [
-    20210519,
-    108
+    20210901,
+    2129
    ],
    "deps": [
     "s"
    ],
-   "commit": "f9315be69954b95b6a3ceaa37f31a88f8369a59f",
-   "sha256": "060cp88snnp9059b382nkfbj8b5p5wm360vjrcrpny08d0dfj7pj"
+   "commit": "4c1c2b093970b92f8589b061759288c0deb228c9",
+   "sha256": "1lyp42d6j623v78sw9k5awj6188wgbsmpbj1izknisp0cnih90av"
   },
   "stable": {
    "version": [
     1,
-    1
+    2
    ],
    "deps": [
     "s"
    ],
-   "commit": "4e50d9f46b044c0d885af3a486bf6275c121f29e",
-   "sha256": "1s06m8bam7wlhqw0gbc443lfrz51mj05pzvbmjzqadqn4240v4jw"
+   "commit": "28b6d43bbd8bb81f101ea4e95be2e40260c02ae8",
+   "sha256": "0vcv66413i93mi1w7jszkxb47dfjw1ngdwysjlpw5wzl8xkwrcm1"
   }
  },
  {
@@ -46843,16 +46811,16 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20210822,
-    1700
+    20210906,
+    651
    ],
    "deps": [
     "async",
     "helm-core",
     "popup"
    ],
-   "commit": "64b8def85cab9550db0cff3eebaec09d80793a8c",
-   "sha256": "0bv0mb2dmw84jgmjr79r60276xcxw5lszw3k4a70d1fshmsc0sds"
+   "commit": "3fe4076076eea8d244793b80a0274de0d685bd9d",
+   "sha256": "0kwa2aabbvkr5wyp339ajrkwn4rk6gwq52ly86fskyq0n7263n7b"
   },
   "stable": {
    "version": [
@@ -47751,14 +47719,14 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20210822,
-    952
+    20210906,
+    557
    ],
    "deps": [
     "async"
    ],
-   "commit": "64b8def85cab9550db0cff3eebaec09d80793a8c",
-   "sha256": "0bv0mb2dmw84jgmjr79r60276xcxw5lszw3k4a70d1fshmsc0sds"
+   "commit": "3fe4076076eea8d244793b80a0274de0d685bd9d",
+   "sha256": "0kwa2aabbvkr5wyp339ajrkwn4rk6gwq52ly86fskyq0n7263n7b"
   },
   "stable": {
    "version": [
@@ -48059,8 +48027,8 @@
     "dogears",
     "helm"
    ],
-   "commit": "c0fa3f6318c660234e77b108f8486dfc39869071",
-   "sha256": "0bafs58xrlwk2f8swykwhvs1wilvbm2593gjmvdrwhy4hwg0n6f2"
+   "commit": "00dd88cc53d3a7d6ddeb3c6eea2c2a37d9b610d6",
+   "sha256": "196gh32l18laawqypc9l08pmqrs48lj5g4wj2m1vl4c13mff5giz"
   }
  },
  {
@@ -49381,14 +49349,14 @@
   "repo": "emacs-helm/helm-ls-git",
   "unstable": {
    "version": [
-    20210729,
-    911
+    20210906,
+    738
    ],
    "deps": [
     "helm"
    ],
-   "commit": "d861fb407d72470db41ac458447b92c6d9b00206",
-   "sha256": "13hxglh5w70w5y7x4r7rqpa7npj4lfrajjjic8vizn71752cndkg"
+   "commit": "178192296acd59c53d933dfa55e8a27b8ce802cb",
+   "sha256": "1wrnjzj53n78bll3jlqr7gwlx4x2awxh2zr34y9q02izlgvwwq4z"
   },
   "stable": {
    "version": [
@@ -51518,14 +51486,14 @@
   "repo": "duncanburke/help-find",
   "unstable": {
    "version": [
-    20210822,
-    1704
+    20210826,
+    928
    ],
    "deps": [
     "dash"
    ],
-   "commit": "b1d15676c5bc348821256ffa5aaea308f6f28ad4",
-   "sha256": "0pz6wxw0p4d5zfz2mb9f7mg6k25iqhik428yia3n77ra80jx8ncr"
+   "commit": "576d6505b9e42f50f121b1a6a675f17f03a04406",
+   "sha256": "064asvq6hfmrh3fnkm8dnarwmdgfm8f97mjng1bkf13wmnzglhck"
   }
  },
  {
@@ -52587,11 +52555,11 @@
   "repo": "tarsius/hl-todo",
   "unstable": {
    "version": [
-    20210615,
-    1505
+    20210828,
+    1225
    ],
-   "commit": "5ac0076cfeaea57f7c7a59d9d41a34c1bdc4b22e",
-   "sha256": "1h3h62rglgwir3jfy6wq9hkwlx6z28cs9dz8jv8xgpk1jsj89whw"
+   "commit": "d13a0892645536b970ce130a01ebe5f62e04689f",
+   "sha256": "0fw0qwxrc05paq17vdhvvwlzwrl351js8wf4mc5crkhahry9608a"
   },
   "stable": {
    "version": [
@@ -52981,8 +52949,8 @@
    "deps": [
     "dash"
    ],
-   "commit": "c9c0593b2bffd6a494f570d707fe8d4e97718da4",
-   "sha256": "16baysl5qpcl48gd64g7sq0bpdhjw21az7r7w21gfj12s2njqydf"
+   "commit": "d0f03552c30e31193d3dcce7e927ce24b207cbf6",
+   "sha256": "0ynf26gaj7n6cg0vgykq80hg21lxlwffwcssk9ppin0rqmc74m06"
   },
   "stable": {
    "version": [
@@ -53020,16 +52988,16 @@
   "repo": "thanhvg/emacs-howdoyou",
   "unstable": {
    "version": [
-    20210816,
-    507
+    20210903,
+    201
    ],
    "deps": [
     "org",
     "promise",
     "request"
    ],
-   "commit": "4f3d70009c1368174355ca7a5eb1259f18ec5f34",
-   "sha256": "0j8i6c21jzdc88bvdsbshxgv62wvl95kham5w6kfkrlj0ld8i8yg"
+   "commit": "61489045a1b1982d9bcd307fcc5bbd9195133c06",
+   "sha256": "0crzd0qyq751rlljs31vxblyvjcyjzfnj2x78rmqp7vj6hyr7xfg"
   }
  },
  {
@@ -53346,11 +53314,11 @@
   "repo": "pnor/huecycle",
   "unstable": {
    "version": [
-    20210706,
-    205
+    20210830,
+    340
    ],
-   "commit": "c343b2085dea11b820d4da6c6183e1102ec08698",
-   "sha256": "1bdhm9j2dammw5dzr8gh4wg5pkl7c706jqdwd43my7zsn2ipar24"
+   "commit": "a05e32351dcff3e61b5f15800556adfe1939c112",
+   "sha256": "1qnid40hmz3yw5jr1i9xr91d57hjh90s98js48nk6m0sjbkkbb4r"
   },
   "stable": {
    "version": [
@@ -56233,14 +56201,14 @@
   "repo": "dotemacs/ipcalc.el",
   "unstable": {
    "version": [
-    20200809,
-    1444
+    20210903,
+    958
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "58b2b6c90af93ae46c5445b33ee4d1ef4bac1efb",
-   "sha256": "0v6ahhixp57p94m0sagidvq95m45bf4lfwszjzsn7a2wcrvap7r9"
+   "commit": "8d5af5b8e075f204c1e265174c96587886831996",
+   "sha256": "0a7rw26ibhmlnf9jjs6kf610k566mqzjvbd9rlmpwpi8awlfflky"
   }
  },
  {
@@ -56690,11 +56658,11 @@
   "repo": "abo-abo/swiper",
   "unstable": {
    "version": [
-    20210730,
-    1743
+    20210903,
+    1814
    ],
-   "commit": "7cdde66c95d5205287e88010bc7a3a978c931db0",
-   "sha256": "0pvgh4krym43vcyiq4bsjl63gg795jlqh6kaa6llsv1awvywfqww"
+   "commit": "6a8e5611f32cf7cc77c2c6974dc2d3a18f32d5a5",
+   "sha256": "0mwrvcnpl7cr8ynhx8ilmlbjqmggxccwa6w8k15j5i640chl19xh"
   },
   "stable": {
    "version": [
@@ -56721,8 +56689,8 @@
     "avy",
     "ivy"
    ],
-   "commit": "7cdde66c95d5205287e88010bc7a3a978c931db0",
-   "sha256": "0pvgh4krym43vcyiq4bsjl63gg795jlqh6kaa6llsv1awvywfqww"
+   "commit": "6a8e5611f32cf7cc77c2c6974dc2d3a18f32d5a5",
+   "sha256": "0mwrvcnpl7cr8ynhx8ilmlbjqmggxccwa6w8k15j5i640chl19xh"
   },
   "stable": {
    "version": [
@@ -57089,8 +57057,8 @@
     "hydra",
     "ivy"
    ],
-   "commit": "7cdde66c95d5205287e88010bc7a3a978c931db0",
-   "sha256": "0pvgh4krym43vcyiq4bsjl63gg795jlqh6kaa6llsv1awvywfqww"
+   "commit": "6a8e5611f32cf7cc77c2c6974dc2d3a18f32d5a5",
+   "sha256": "0mwrvcnpl7cr8ynhx8ilmlbjqmggxccwa6w8k15j5i640chl19xh"
   },
   "stable": {
    "version": [
@@ -58257,8 +58225,8 @@
     20210615,
     41
    ],
-   "commit": "d7660096e7d49f9b2ebc8924c0f5b39c5ffa8c86",
-   "sha256": "1sw1cgykq9i6wdjjlqlw6jrdxnic615k96lbqyir84fizn55qcja"
+   "commit": "73aebe62e8adf8e737c9a94361cce45063d05ae4",
+   "sha256": "1zagxpz598ssn88mch1mzc2aqa7sx29q7y1ifw4mrglsicgrxlv7"
   }
  },
  {
@@ -58559,8 +58527,8 @@
     20200604,
     833
    ],
-   "commit": "42ad0a99f0114233e2cb317585cb9af494d18a2f",
-   "sha256": "1n4w45yv1k7979j42dahhp9356p9bmk6ldybqa0z65k9gz4abkxl"
+   "commit": "1af31ba701cf844f938f840ed78867c9a28174b6",
+   "sha256": "0zxqvy1vya0f0yrfp622hhf400cm5ygwl7mjdj5scwfk2y852xw1"
   },
   "stable": {
    "version": [
@@ -58808,14 +58776,14 @@
   "repo": "mooz/js2-mode",
   "unstable": {
    "version": [
-    20210712,
-    202
+    20210830,
+    12
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "6f313c9566d9c8453a91c5ccaa25760978cb9f6d",
-   "sha256": "09fxg0ljv2g9rv7n67km7q64w49fcl0gngm68m252nyvk2x28b08"
+   "commit": "b913961e410dbfdc52a80d62eb4cfe7a305b4e3e",
+   "sha256": "0xxb25a6vixzfxsndyy2mgwbpr4h5pm76fq9ibw7434yc8zjwmrj"
   },
   "stable": {
    "version": [
@@ -59258,11 +59226,11 @@
   "repo": "JuliaEditorSupport/julia-emacs",
   "unstable": {
    "version": [
-    20210824,
-    747
+    20210904,
+    908
    ],
-   "commit": "a1ba9a03a4b18a0d9536753efee623ab7afca596",
-   "sha256": "0czmvm7nm91n9kg5cv6rc5wcw6vwyqfq2fr8lrm4dfzrwvf99204"
+   "commit": "06f6fdb94cdd88db7bb40b8f511a386605711408",
+   "sha256": "0153zh3vl6qmaw40v0b2kf81x6wfyxwgmc9iwvz4rximra9xxmyg"
   },
   "stable": {
    "version": [
@@ -59840,8 +59808,8 @@
     20170418,
     810
    ],
-   "commit": "dd11d722b20ae720f29b8aa93a3b1cad87650b33",
-   "sha256": "07g0spi9jf48vap76f9rgl61sg3jqy03qdxnmchzwlia8wvcsscb"
+   "commit": "fcf0173ce0144e59de97ba8a7808192620e5f8f4",
+   "sha256": "1a2s19h4xgss8849lv5yl6g28hazz8k9vgzxyns2wzwc85pnbrhr"
   }
  },
  {
@@ -60710,8 +60678,8 @@
     20210318,
     2106
    ],
-   "commit": "49ef9ff24bf8f545243a30b1e49192d73c1b41f7",
-   "sha256": "0hs4d5fw1ic8vvzqiq7skb8ag2rdshmz71m2swl38s1bkhnbjbac"
+   "commit": "92ff508dc17831a57a4bb900d7bc218b577e066e",
+   "sha256": "1gmkf00mka99griysazipph27xfx42s5jfrrcy3mxwmlzs6zgfd3"
   },
   "stable": {
    "version": [
@@ -60897,11 +60865,11 @@
   "repo": "Emacs-Kotlin-Mode-Maintainers/kotlin-mode",
   "unstable": {
    "version": [
-    20200925,
-    1541
+    20210831,
+    1802
    ],
-   "commit": "0e4bafb31d1fc2a0a420a521c2723d5526646c0b",
-   "sha256": "09inpgwmnnqaakyn4r4xs8kax8b89dw94kvl521x6d43h9zl5i70"
+   "commit": "876cc27dc105979a0b59782141785f8e172891e8",
+   "sha256": "1vyls3ilypxskhng96z1m8byripmbsghgfalsg4qnmn8lakaq68d"
   }
  },
  {
@@ -61061,8 +61029,8 @@
   "repo": "kubernetes-el/kubernetes-el",
   "unstable": {
    "version": [
-    20210825,
-    1458
+    20210830,
+    2219
    ],
    "deps": [
     "dash",
@@ -61071,22 +61039,24 @@
     "transient",
     "with-editor"
    ],
-   "commit": "96d9a6f1ab673a014fa9d84763ab6568ef2b9849",
-   "sha256": "06smpnwv5jj335fx2acgh28dlpa2h631l9qwmd3gi47q5x6yyshq"
+   "commit": "6cd0e63d302197bed03f1ac74afcd92b6115c9f5",
+   "sha256": "02aqkfklm6zxclaw9gdip38qri10iwvnhy9xcby7f6x61m3x26j2"
   },
   "stable": {
    "version": [
     0,
-    15,
+    17,
     0
    ],
    "deps": [
     "dash",
-    "magit",
-    "magit-popup"
+    "magit-popup",
+    "magit-section",
+    "transient",
+    "with-editor"
    ],
-   "commit": "ea81874f0490cea310b09c57718aa0e5c83d578b",
-   "sha256": "13kra8y8laqk949phxwlw5q0lmv4yc9knql12srdys1hyvhczwx3"
+   "commit": "da188a441079b91a66a3fce9bf200e880bc82abd",
+   "sha256": "0xxxiqqn8n2a2fa49fijpbg2j7cc92s7vj70dz6hiw0782ql2078"
   }
  },
  {
@@ -61097,28 +61067,28 @@
   "repo": "kubernetes-el/kubernetes-el",
   "unstable": {
    "version": [
-    20210825,
-    258
+    20210830,
+    2219
    ],
    "deps": [
     "evil",
     "kubernetes"
    ],
-   "commit": "96d9a6f1ab673a014fa9d84763ab6568ef2b9849",
-   "sha256": "06smpnwv5jj335fx2acgh28dlpa2h631l9qwmd3gi47q5x6yyshq"
+   "commit": "6cd0e63d302197bed03f1ac74afcd92b6115c9f5",
+   "sha256": "02aqkfklm6zxclaw9gdip38qri10iwvnhy9xcby7f6x61m3x26j2"
   },
   "stable": {
    "version": [
     0,
-    15,
+    17,
     0
    ],
    "deps": [
     "evil",
     "kubernetes"
    ],
-   "commit": "ea81874f0490cea310b09c57718aa0e5c83d578b",
-   "sha256": "13kra8y8laqk949phxwlw5q0lmv4yc9knql12srdys1hyvhczwx3"
+   "commit": "da188a441079b91a66a3fce9bf200e880bc82abd",
+   "sha256": "0xxxiqqn8n2a2fa49fijpbg2j7cc92s7vj70dz6hiw0782ql2078"
   }
  },
  {
@@ -61129,14 +61099,14 @@
   "repo": "abrochard/kubernetes-helm",
   "unstable": {
    "version": [
-    20190201,
-    320
+    20210902,
+    2232
    ],
    "deps": [
     "yaml-mode"
    ],
-   "commit": "bdf9280899b5efab6d55ffd96bad716c5f8e75bc",
-   "sha256": "05fsxknp2jpmchvz49hpvh8xvkwl70ksar6ccjqrp7nqcn7cvz2j"
+   "commit": "95cf92600436f67bd7bfe650763e68635f5ecc8e",
+   "sha256": "0k1kk472yianf5sn05hxqfpza5yxm9lmr917wmw3mca17758hsgm"
   }
  },
  {
@@ -61255,16 +61225,16 @@
   "repo": "tecosaur/LaTeX-auto-activating-snippets",
   "unstable": {
    "version": [
-    20210819,
-    1935
+    20210826,
+    1017
    ],
    "deps": [
     "aas",
     "auctex",
     "yasnippet"
    ],
-   "commit": "af78f6a6eec6f2f1096ed9b72fc0570458365423",
-   "sha256": "1aw534hw7s0iijsyzzf4k496xjrx983whxvy13n7yqdmzqp728fz"
+   "commit": "a992e92bf80f5d9e401f916a9e74acce05af4a8e",
+   "sha256": "0di6p1wapm714vd8d85d1wwzlh68ikfjw3qpjninbmjrzw2bwqp4"
   },
   "stable": {
    "version": [
@@ -62087,11 +62057,11 @@
   "repo": "pfitaxel/learn-ocaml.el",
   "unstable": {
    "version": [
-    20210820,
-    2243
+    20210831,
+    1906
    ],
-   "commit": "bcc48c818e34d518a0513e9d2c26fd92b3989c27",
-   "sha256": "1bv57ymdfs848347ckcl0c7jxdjzs12hpg7mcdih04yrlbvxrhq1"
+   "commit": "db13769ffc821dbcf6daa37f9add46de21ed1a3f",
+   "sha256": "1xxhbgyki8nkkjnfzqxllrcfmqlj6sqgvwxvqz7v4j6m40c745m6"
   }
  },
  {
@@ -62541,11 +62511,11 @@
   "repo": "merrickluo/liberime",
   "unstable": {
    "version": [
-    20210526,
-    623
+    20210906,
+    626
    ],
-   "commit": "4a6da0f6ab9b43651f3fcc73412e3480b9403caa",
-   "sha256": "04ag7icqqdhz40fi91fx4bxx8j6vw2774gw1fbppbks3sasimyy0"
+   "commit": "8291e22cd0990a99cb2f88ca67a9065a157f39af",
+   "sha256": "1zr34fsh4l4apdm1jpd9c8863wji5f0g8nwvzgf7bfi6q58bcwzn"
   },
   "stable": {
    "version": [
@@ -62619,14 +62589,14 @@
   "repo": "jumper047/librera-sync",
   "unstable": {
    "version": [
-    20210810,
-    529
+    20210827,
+    2300
    ],
    "deps": [
     "f"
    ],
-   "commit": "b36ab4f3d8c9df1ed28d78b7d517e90195c97244",
-   "sha256": "0qmpk52j4fq5rp2kmsm9z8i97x6p458h2xvb53kv03r69ncxc595"
+   "commit": "b6b97adc08c26b1595249e1c129793100f4ca26e",
+   "sha256": "0795vbq794clynxcpqrzjsk8d3qisk71bpambcrbiwikpg051fv3"
   }
  },
  {
@@ -62726,17 +62696,17 @@
     20210303,
     1751
    ],
-   "commit": "c66377f83a7b178b6e6d8bef5c844420c47ecbdd",
-   "sha256": "083a97h9ir3qqc39z7dg03k75rg3knza1lzarp6fagxbxl25cprg"
+   "commit": "edd5c702a7b94440bd76f7ef16ca58f028d06ef6",
+   "sha256": "1ahmrhm2ym4qv26cf6gvfnnkx3h311v4lwdna3bzv2mw3rzfrlq6"
   },
   "stable": {
    "version": [
     0,
-    23,
+    24,
     0
    ],
-   "commit": "f3a1d941a08443d034a6c2e090b82ca5c28bdd86",
-   "sha256": "083a97h9ir3qqc39z7dg03k75rg3knza1lzarp6fagxbxl25cprg"
+   "commit": "c351737acfdd778b81a64065d8d20ebb10a006f0",
+   "sha256": "1ahmrhm2ym4qv26cf6gvfnnkx3h311v4lwdna3bzv2mw3rzfrlq6"
   }
  },
  {
@@ -62782,8 +62752,8 @@
     20180219,
     1024
    ],
-   "commit": "a52bd2bce9d6fb73dc7fe1e867e3ea804b5abd07",
-   "sha256": "18fl0f3j6bfv85pjcf0fggd0k6l6gxwvi19jrp3slzf0mhrlxd8k"
+   "commit": "7f51793fa6c037a90a90e47b433cc8a773a3b552",
+   "sha256": "0wd493d678587zc10y6hjlmjiacmj3xzw20zzfnvg2qr5nlqpl2g"
   },
   "stable": {
    "version": [
@@ -63014,8 +62984,8 @@
     20210215,
     2206
    ],
-   "commit": "2b719baf0ccba79e28fcb3c2633c4849d976ac23",
-   "sha256": "0rxqam6cgi404m8n45mw73j3jdd2gb3iwpmyyixbv3cxfb7y1b0l"
+   "commit": "7330f08dd85ee715096f3596df516877894c6c2f",
+   "sha256": "1hlqairbjlrcbzb4r5fjm80znr9hdgny3vgm27dwwxxa340m0r6i"
   },
   "stable": {
    "version": [
@@ -63091,8 +63061,8 @@
   "repo": "abo-abo/lispy",
   "unstable": {
    "version": [
-    20210809,
-    1001
+    20210906,
+    1503
    ],
    "deps": [
     "ace-window",
@@ -63101,8 +63071,8 @@
     "iedit",
     "zoutline"
    ],
-   "commit": "5ef2e8967f1015e3936ee7a5bf3d3c4b93d5c3a7",
-   "sha256": "0a5gj6sa49lbn753r6b3xvxxjy2f2c2jv53y79g7mqgr7w6dcx40"
+   "commit": "e5d0f949f76df23245e3904463c433d0908e9b7f",
+   "sha256": "05qagghksg1m7dd0dijw0xjzn1yqpfb6n7vr759injpa39lswcrh"
   },
   "stable": {
    "version": [
@@ -64151,8 +64121,8 @@
     20210825,
     1323
    ],
-   "commit": "9127dd0876567c8db306793e9c5e8151b9ab392c",
-   "sha256": "00mvvxrbz0qd73a5jqdlfd1s1mxkw63lcyy5mklp5amfrznwp6m6"
+   "commit": "71f0b40cdcffdbae84214d3d82c0a8aae154a69f",
+   "sha256": "19s5617vx5xm932anyplwcjld0p589lplkvsi4p2g69ximjlmih1"
   },
   "stable": {
    "version": [
@@ -64172,14 +64142,28 @@
   "repo": "okamsn/loopy",
   "unstable": {
    "version": [
-    20210811,
-    244
+    20210906,
+    1614
    ],
    "deps": [
-    "map"
+    "map",
+    "seq"
    ],
-   "commit": "c37b669a12337fa04c3dad96bd52e9ae961f14e8",
-   "sha256": "038440d1ki353nkkiphp46z19y9n8q3l4f4fw01wgi21mdai2y7w"
+   "commit": "74840299407b23a75bd415903a2157e71e68bd7f",
+   "sha256": "0fl8wxv84h9y7vp4rgfa9qarsdhh42qmx7d8mpk3fqmgz8a6fm7m"
+  },
+  "stable": {
+   "version": [
+    0,
+    9,
+    1
+   ],
+   "deps": [
+    "map",
+    "seq"
+   ],
+   "commit": "f75f906397fb95a20ecdb61589d02712de0264fb",
+   "sha256": "02za26xsivayqmdbs2fy36vp1jvlvr5zanb19ayglbpakmg8ply2"
   }
  },
  {
@@ -64190,15 +64174,28 @@
   "repo": "okamsn/loopy",
   "unstable": {
    "version": [
-    20210810,
-    307
+    20210906,
+    1539
+   ],
+   "deps": [
+    "dash",
+    "loopy"
+   ],
+   "commit": "74840299407b23a75bd415903a2157e71e68bd7f",
+   "sha256": "0fl8wxv84h9y7vp4rgfa9qarsdhh42qmx7d8mpk3fqmgz8a6fm7m"
+  },
+  "stable": {
+   "version": [
+    0,
+    9,
+    1
    ],
    "deps": [
     "dash",
     "loopy"
    ],
-   "commit": "c37b669a12337fa04c3dad96bd52e9ae961f14e8",
-   "sha256": "038440d1ki353nkkiphp46z19y9n8q3l4f4fw01wgi21mdai2y7w"
+   "commit": "f75f906397fb95a20ecdb61589d02712de0264fb",
+   "sha256": "02za26xsivayqmdbs2fy36vp1jvlvr5zanb19ayglbpakmg8ply2"
   }
  },
  {
@@ -64265,8 +64262,8 @@
   "repo": "emacs-lsp/lsp-dart",
   "unstable": {
    "version": [
-    20210819,
-    106
+    20210829,
+    27
    ],
    "deps": [
     "dap-mode",
@@ -64274,17 +64271,16 @@
     "dash",
     "f",
     "lsp-mode",
-    "lsp-treemacs",
-    "pkg-info"
+    "lsp-treemacs"
    ],
-   "commit": "ac52f45742fa5862611b3af04ac679076f100144",
-   "sha256": "13h2qmhlva5i64n2ybgar71mxnrvxzybh6gwb8xv02zjbbdy9im7"
+   "commit": "64fb5d93038483abab59751200749ad81698a845",
+   "sha256": "19b1y5fd0ik3s96qzma4ym3m2x1720x9z0hjpxx61s4y8wgngnyy"
   },
   "stable": {
    "version": [
     1,
-    19,
-    2
+    20,
+    0
    ],
    "deps": [
     "dap-mode",
@@ -64292,11 +64288,10 @@
     "dash",
     "f",
     "lsp-mode",
-    "lsp-treemacs",
-    "pkg-info"
+    "lsp-treemacs"
    ],
-   "commit": "ac52f45742fa5862611b3af04ac679076f100144",
-   "sha256": "13h2qmhlva5i64n2ybgar71mxnrvxzybh6gwb8xv02zjbbdy9im7"
+   "commit": "1a839dcdedac47c90b4f82f456fea0a7cacf2940",
+   "sha256": "0m1bccpamxvasimdg6pq28lnbwy2v2xnzjradbl93x7c2drsvnik"
   }
  },
  {
@@ -64433,29 +64428,29 @@
   "repo": "emacs-lsp/lsp-ivy",
   "unstable": {
    "version": [
-    20210518,
-    2034
+    20210904,
+    2043
    ],
    "deps": [
     "dash",
     "ivy",
     "lsp-mode"
    ],
-   "commit": "bccd86028e669f5a1cad78364775fe7a0741ff93",
-   "sha256": "0c1vpriamxnlb8hfnp4cfdkwd4y4gq6zdvhb93gvlf4mh3qmjcd6"
+   "commit": "3e87441a625d65ced5a208a0b0442d573596ffa3",
+   "sha256": "0nb9ypa8hyx7i38rbywh8hn2i5f9l2l567hvdr9767fk279yr97n"
   },
   "stable": {
    "version": [
     0,
-    4
+    5
    ],
    "deps": [
     "dash",
     "ivy",
     "lsp-mode"
    ],
-   "commit": "4cdb739fc2bc47f7d4dcad824f9240c70c4cb37d",
-   "sha256": "08dpn0vcfdwwysijwdpnnj91m69yw0q464i0wmp51zpj3dyd4kb1"
+   "commit": "3e87441a625d65ced5a208a0b0442d573596ffa3",
+   "sha256": "0nb9ypa8hyx7i38rbywh8hn2i5f9l2l567hvdr9767fk279yr97n"
   }
  },
  {
@@ -64566,8 +64561,8 @@
     "julia-mode",
     "lsp-mode"
    ],
-   "commit": "d4a7a27d6ac7c6831b4f493dd89f82fa0c75bdf5",
-   "sha256": "1rkf2ibjilf023fv68ql4bray8bdnl2biq5zmn1qk5pdp988iq4j"
+   "commit": "809da95c05fe668acbae5a35e03082d9b9577728",
+   "sha256": "1v3f9hwbnd4vji6say5k9110ac4qbc3gd7hb62pvsbfa7vqd06gi"
   },
   "stable": {
    "version": [
@@ -64621,27 +64616,30 @@
   "repo": "emacs-languagetool/lsp-ltex",
   "unstable": {
    "version": [
-    20210813,
-    916
+    20210826,
+    1034
    ],
    "deps": [
     "f",
-    "lsp-mode"
+    "lsp-mode",
+    "s"
    ],
-   "commit": "d9148a65961432b6ea8a4cd20c225f8c188e6dbe",
-   "sha256": "0v5q51jxkxmm6pipvq9jf2s33mnrf8679ymx5fg51pk1hv0svcih"
+   "commit": "59ecc6db3bcf80568241be2d99bb7ef60c58e502",
+   "sha256": "0avl1ifkc106gaznpwli0gqwfbfsxj8zij3sc4vy2d00ppr4173r"
   },
   "stable": {
    "version": [
     0,
-    1,
+    2,
     0
    ],
    "deps": [
-    "lsp-mode"
+    "f",
+    "lsp-mode",
+    "s"
    ],
-   "commit": "5546970c7949d498947e4b6a281707feb2aee928",
-   "sha256": "0s7v43jmpbjjxvfp9s51kc5d9mk3kf5mwvc4iwbvrzpi0ar4vfdy"
+   "commit": "5d25bfdc80da46b4839289164d1c4c3699c8908f",
+   "sha256": "1xf1pxbgjql9badcb1wayzv7j117syh488y82m5q061nnpq4lz06"
   }
  },
  {
@@ -64696,8 +64694,8 @@
   "repo": "emacs-lsp/lsp-mode",
   "unstable": {
    "version": [
-    20210825,
-    1531
+    20210905,
+    1124
    ],
    "deps": [
     "dash",
@@ -64707,26 +64705,25 @@
     "markdown-mode",
     "spinner"
    ],
-   "commit": "0b4bfd43474b5e317e617834261a2b528e3f8ed4",
-   "sha256": "1flzknh7mls1fg4w72iv36k77lrpkaysxdd0z922xqsg6x48znb9"
+   "commit": "d9c8ed3a932b568614d9bbf682271cf43bb8ec73",
+   "sha256": "0bj87sfadry03lsnlmy4d75za5a2q5p8i981pnz8gvhi154fhz93"
   },
   "stable": {
    "version": [
-    7,
+    8,
     0,
-    1
+    0
    ],
    "deps": [
     "dash",
-    "dash-functional",
     "f",
     "ht",
     "lv",
     "markdown-mode",
     "spinner"
    ],
-   "commit": "4db1151dbf1fe84769433d841e90803448b0b354",
-   "sha256": "1z8zm7qr21hvhl6rnbznv2l9drh1pp5y4zkjrx5ac4x77b8i4aaz"
+   "commit": "5e0524cc9a4e21c4fe5b35153ad33e7b8a4f9117",
+   "sha256": "1a6jc9sxf9b8fj9h8xlv5k546bkzsy8j5nj19cfama389z0bzcsl"
   }
  },
  {
@@ -64959,14 +64956,14 @@
   "repo": "emacs-lsp/lsp-sourcekit",
   "unstable": {
    "version": [
-    20210404,
-    1624
+    20210905,
+    2017
    ],
    "deps": [
     "lsp-mode"
    ],
-   "commit": "ae4aa8705cc3a27ed86f1e7ee04d5c8f0522d8c0",
-   "sha256": "0q3dji9qy0aj7ai43xjcpb4hy6kvscrpr8r5cb9137g34zc0pd9x"
+   "commit": "97ff36b228a61e69734c7180f33cc6951b1a600f",
+   "sha256": "1pal3mga7nwfcvri1cffsjgcbbhk7wd1icd622qspqgq0zkfs8jd"
   }
  },
  {
@@ -64977,14 +64974,25 @@
   "repo": "merrickluo/lsp-tailwindcss",
   "unstable": {
    "version": [
-    20210605,
-    315
+    20210826,
+    1046
+   ],
+   "deps": [
+    "lsp-mode"
+   ],
+   "commit": "5250c4305f2334796d65779c7b61442e17d7c69b",
+   "sha256": "10xlb3gqlsx9k716mmrvpwlsdn086vr0jiqakcj2f5vixpxj1sxy"
+  },
+  "stable": {
+   "version": [
+    0,
+    2
    ],
    "deps": [
     "lsp-mode"
    ],
-   "commit": "77ebadcb7decd953c069b421a7ab18188295e4b6",
-   "sha256": "0s34djc945zbzykazrd7k8gizbfws3xp8rjdbnplg4996k1c71n1"
+   "commit": "5250c4305f2334796d65779c7b61442e17d7c69b",
+   "sha256": "10xlb3gqlsx9k716mmrvpwlsdn086vr0jiqakcj2f5vixpxj1sxy"
   }
  },
  {
@@ -64995,8 +65003,8 @@
   "repo": "emacs-lsp/lsp-treemacs",
   "unstable": {
    "version": [
-    20210618,
-    1722
+    20210904,
+    2039
    ],
    "deps": [
     "dash",
@@ -65005,24 +65013,23 @@
     "lsp-mode",
     "treemacs"
    ],
-   "commit": "905cc74726438cf06d8ad7cabb2efae75aeb2359",
-   "sha256": "0kh8yn80x1fgpcvrgj9bqmlhpnkxqsy57w8m06gws8lhlnrh4yk9"
+   "commit": "d82df44d632f331a46eaf1f7a37eb6b1ada0c69b",
+   "sha256": "05ivqa5900139jzjhwc3nggwznhm8564dz4ydcxym2ddd63571k0"
   },
   "stable": {
    "version": [
     0,
-    3
+    4
    ],
    "deps": [
     "dash",
-    "dash-functional",
     "f",
     "ht",
     "lsp-mode",
     "treemacs"
    ],
-   "commit": "08e256c45d2e95b510a98a8b88b0531e8785e519",
-   "sha256": "1z9cb7i546pbzvxii6lsj31jq8m70xrzscphl5z71vh93sydyhkb"
+   "commit": "d82df44d632f331a46eaf1f7a37eb6b1ada0c69b",
+   "sha256": "05ivqa5900139jzjhwc3nggwznhm8564dz4ydcxym2ddd63571k0"
   }
  },
  {
@@ -65033,31 +65040,30 @@
   "repo": "emacs-lsp/lsp-ui",
   "unstable": {
    "version": [
-    20210820,
-    1331
+    20210904,
+    2037
    ],
    "deps": [
     "dash",
     "lsp-mode",
     "markdown-mode"
    ],
-   "commit": "5d643fbb0c4ef5fc4ee93d9894bf68388095160a",
-   "sha256": "0005kcj9kr76d5cgviyyfjm9mm13ncra08p8s903b50sm2hsxpp8"
+   "commit": "b625f3cb5e88559ab99bec58f7a14272edb296bc",
+   "sha256": "00yirx6qzlb8fv8rd53zaw93nw72z3br40rb16scdqj1v20qsp47"
   },
   "stable": {
    "version": [
-    7,
+    8,
     0,
-    1
+    0
    ],
    "deps": [
     "dash",
-    "dash-functional",
     "lsp-mode",
     "markdown-mode"
    ],
-   "commit": "449f3a6b80a60d88c4ed300e69d64eb8e875f1c7",
-   "sha256": "09dmhhxmfjnzdc5kygwsjf8nwqlnq9rbgrca679s2wy93miqj7vc"
+   "commit": "b625f3cb5e88559ab99bec58f7a14272edb296bc",
+   "sha256": "00yirx6qzlb8fv8rd53zaw93nw72z3br40rb16scdqj1v20qsp47"
   }
  },
  {
@@ -65259,6 +65265,40 @@
    "sha256": "0926avnlxi8qkr1faplk1aj4lji0ixa4lv81badi5zsmpyyrwmm7"
   }
  },
+ {
+  "ename": "lyrics-fetcher",
+  "commit": "56073782eb8ef6a9e1391c03473b245be2aff0df",
+  "sha256": "1hji68ig1zldry6xrs2p62pcmfa5px9381ic84zhs02c0hsh1piv",
+  "fetcher": "github",
+  "repo": "SqrtMinusOne/lyrics-fetcher.el",
+  "unstable": {
+   "version": [
+    20210828,
+    813
+   ],
+   "deps": [
+    "emms",
+    "f",
+    "request"
+   ],
+   "commit": "4545f5c5609166198b5f6f2e12de7309d294b629",
+   "sha256": "135qiprw4r03s1cjkq2hr8i4a6p2aapiz07cw697mhkr3rvvvbam"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    4
+   ],
+   "deps": [
+    "emms",
+    "f",
+    "request"
+   ],
+   "commit": "4545f5c5609166198b5f6f2e12de7309d294b629",
+   "sha256": "135qiprw4r03s1cjkq2hr8i4a6p2aapiz07cw697mhkr3rvvvbam"
+  }
+ },
  {
   "ename": "m-buffer",
   "commit": "c34d02682e87c9978a3583bd903dcac5da5b41d5",
@@ -65496,11 +65536,11 @@
   "repo": "roadrunner1776/magik",
   "unstable": {
    "version": [
-    20210728,
-    1354
+    20210903,
+    1345
    ],
-   "commit": "d221002128b7954fb5705c37b974223514a9c4f0",
-   "sha256": "0h04i2xif8iqlrp85kp3p34snzhfcgqcf65asd1qblh0qlhp37gn"
+   "commit": "d5da43b6a49b7b6a0b6b9ed19c13ac5a076b79b2",
+   "sha256": "15d4vzr4cww25ic6im9372nl43pdsn8bm9hnpyqjfg3c3axnfp4l"
   },
   "stable": {
    "version": [
@@ -65520,8 +65560,8 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20210822,
-    529
+    20210906,
+    1023
    ],
    "deps": [
     "dash",
@@ -65530,8 +65570,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "5a0cf9aaa9acf53c68c0fe98883c081aa5e29dd3",
-   "sha256": "16ihqh9aqjgjs14p5i17bw0wrcc1kpzvj62fn7bk8almdy6ph4dn"
+   "commit": "d173de73e96e207d4ba3821e1d720c8d81f6bafb",
+   "sha256": "1yq077j2fvmgpji6arlliq00bcs08bhl877fsklhq6j0yif1vz9s"
   },
   "stable": {
    "version": [
@@ -65710,15 +65750,15 @@
   "repo": "emacsorphanage/magit-gerrit",
   "unstable": {
    "version": [
-    20210817,
-    1949
+    20210831,
+    1453
    ],
    "deps": [
     "magit",
     "transient"
    ],
-   "commit": "45ed8559171a6392d305f6626d0a8228341f88b2",
-   "sha256": "0ghcxhi7zwk44lyckbs8n4g7ip9ab8n5bgv45r3xv49snnv5glpx"
+   "commit": "9104713f6ea918e9faaf25f2cc182c65029db936",
+   "sha256": "0sasd9q8a3cisys979djdzidxiwcf6n612gajhrhd6fpssdc3rr1"
   },
   "stable": {
    "version": [
@@ -65878,8 +65918,8 @@
     "libgit",
     "magit"
    ],
-   "commit": "5a0cf9aaa9acf53c68c0fe98883c081aa5e29dd3",
-   "sha256": "16ihqh9aqjgjs14p5i17bw0wrcc1kpzvj62fn7bk8almdy6ph4dn"
+   "commit": "d173de73e96e207d4ba3821e1d720c8d81f6bafb",
+   "sha256": "1yq077j2fvmgpji6arlliq00bcs08bhl877fsklhq6j0yif1vz9s"
   },
   "stable": {
    "version": [
@@ -66040,14 +66080,14 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20210819,
-    1119
+    20210829,
+    1849
    ],
    "deps": [
     "dash"
    ],
-   "commit": "5a0cf9aaa9acf53c68c0fe98883c081aa5e29dd3",
-   "sha256": "16ihqh9aqjgjs14p5i17bw0wrcc1kpzvj62fn7bk8almdy6ph4dn"
+   "commit": "d173de73e96e207d4ba3821e1d720c8d81f6bafb",
+   "sha256": "1yq077j2fvmgpji6arlliq00bcs08bhl877fsklhq6j0yif1vz9s"
   },
   "stable": {
    "version": [
@@ -66842,11 +66882,11 @@
   "repo": "minad/marginalia",
   "unstable": {
    "version": [
-    20210823,
-    1004
+    20210905,
+    1700
    ],
-   "commit": "207eb405706f5415dd0daf490925648fd058cc42",
-   "sha256": "0sgb4682kz6qyrj4il551yvcz7kbnblh8yxbysjw4psn3aayyam0"
+   "commit": "cb1d3ba604dda17d8d44e7355ad76a1651830a30",
+   "sha256": "1lvw0vvb7zmpxlvrvzis6j558n00rlg9jkcnnhzsqqjwfvglhqp8"
   },
   "stable": {
    "version": [
@@ -66962,11 +67002,11 @@
   "repo": "jrblevin/markdown-mode",
   "unstable": {
    "version": [
-    20210819,
-    57
+    20210904,
+    733
    ],
-   "commit": "0839d0709e116584bd070305e4a0d28bd03bc547",
-   "sha256": "04xsls7lffvhxif9c5z3ycq80yf0l31z9znmj9m3z132k7rz3bs4"
+   "commit": "4810cac10355310ec76cd0946d0af92d595b3b81",
+   "sha256": "0yl98mk1qbgwk3qhnkq73njfkrb7hxydk66lax9r2900dnrifhlg"
   },
   "stable": {
    "version": [
@@ -67036,16 +67076,16 @@
   "repo": "ardumont/markdown-toc",
   "unstable": {
    "version": [
-    20210629,
-    931
+    20210905,
+    738
    ],
    "deps": [
     "dash",
     "markdown-mode",
     "s"
    ],
-   "commit": "f78cba9b5761c91058fed3a781bd3fed7f996e1f",
-   "sha256": "12dddxa14ppa7gaayify67w4sc6ncbc68wdg4madfqj7s71lnm45"
+   "commit": "3d724e518a897343b5ede0b976d6fb46c46bcc01",
+   "sha256": "01l48njg0x7gkssvw9nv3yq97866r945izbggx9y3z5ckr1w4hlc"
   },
   "stable": {
    "version": [
@@ -67282,11 +67322,11 @@
   "repo": "cpaulik/emacs-material-theme",
   "unstable": {
    "version": [
-    20201224,
-    916
+    20210904,
+    1226
    ],
-   "commit": "67a496c937542f6ee7c4a2164d23f0296ef3a645",
-   "sha256": "14n0s4yn76b7a0qifabp1lp9g0zq82xwahz1wb5wfyfc3d0px9ck"
+   "commit": "6823009bc92f82aa3a90e27e1009f7da8e87b648",
+   "sha256": "1c0z2dxfwzgl71xwli3dmyn96xadm5wnhnp5inv5f01mp7iwhf8a"
   },
   "stable": {
    "version": [
@@ -67906,8 +67946,8 @@
     20210720,
     950
    ],
-   "commit": "5ca4857302c2d2d329fd01d0db6a22fa5922b42a",
-   "sha256": "1007z1dr45b588sifb77a7q5g6l0q8mxr4p5scbrbb9f75cpsy9g"
+   "commit": "e4791e22986993c36c3f5c91e8dff93494cc232e",
+   "sha256": "16hkwzsw3igb9ybcjmbmxhrhgy78m8465fv3vys7w3783w6bzkxx"
   },
   "stable": {
    "version": [
@@ -67936,8 +67976,8 @@
     "auto-complete",
     "merlin"
    ],
-   "commit": "5ca4857302c2d2d329fd01d0db6a22fa5922b42a",
-   "sha256": "1007z1dr45b588sifb77a7q5g6l0q8mxr4p5scbrbb9f75cpsy9g"
+   "commit": "e4791e22986993c36c3f5c91e8dff93494cc232e",
+   "sha256": "16hkwzsw3igb9ybcjmbmxhrhgy78m8465fv3vys7w3783w6bzkxx"
   },
   "stable": {
    "version": [
@@ -67970,8 +68010,8 @@
     "company",
     "merlin"
    ],
-   "commit": "5ca4857302c2d2d329fd01d0db6a22fa5922b42a",
-   "sha256": "1007z1dr45b588sifb77a7q5g6l0q8mxr4p5scbrbb9f75cpsy9g"
+   "commit": "e4791e22986993c36c3f5c91e8dff93494cc232e",
+   "sha256": "16hkwzsw3igb9ybcjmbmxhrhgy78m8465fv3vys7w3783w6bzkxx"
   },
   "stable": {
    "version": [
@@ -68033,8 +68073,8 @@
     "iedit",
     "merlin"
    ],
-   "commit": "5ca4857302c2d2d329fd01d0db6a22fa5922b42a",
-   "sha256": "1007z1dr45b588sifb77a7q5g6l0q8mxr4p5scbrbb9f75cpsy9g"
+   "commit": "e4791e22986993c36c3f5c91e8dff93494cc232e",
+   "sha256": "16hkwzsw3igb9ybcjmbmxhrhgy78m8465fv3vys7w3783w6bzkxx"
   },
   "stable": {
    "version": [
@@ -68108,6 +68148,24 @@
    "sha256": "0wpj3ich8wisq0jy304fngj0nkkvdqzfkfcx0s8ib6l04v29ypa5"
   }
  },
+ {
+  "ename": "message-view-patch",
+  "commit": "93cf8649172e3b4d552e20f4ea27c439a891dfbd",
+  "sha256": "1vik1hkv30a379c9lyjw032iing54ykq9pkqyy5zkwk92dkr5mhm",
+  "fetcher": "github",
+  "repo": "seanfarley/message-view-patch",
+  "unstable": {
+   "version": [
+    20210904,
+    2227
+   ],
+   "deps": [
+    "magit"
+   ],
+   "commit": "50dd3d92a1794f24b7e375b74e5199c63b54a2d8",
+   "sha256": "0l2wpapm0gng4jwicwi6w2sz71v4f2j99faakyh07acyvry1wdbi"
+  }
+ },
  {
   "ename": "messages-are-flowing",
   "commit": "855ea20024b606314f8590129259747cac0bcc97",
@@ -68580,8 +68638,8 @@
     20210710,
     1941
    ],
-   "commit": "b07faabfec1b5ba545dc1cb961545cc1e9d78db0",
-   "sha256": "0b7znsgvycfx2brk782mi0n8i779n1r7pqwfq7s256rgi4fcyzap"
+   "commit": "57a049b9e1ea4a9b65e82fc10c8c7e70a042f636",
+   "sha256": "0bhsicy4van5xml8s9if2q7b36fbnzqg7kbg41zknf7nyhzl8pxi"
   }
  },
  {
@@ -68691,6 +68749,21 @@
    "sha256": "07nbn2pwlp33kr136xsm6lzddhjs538xkz0fbays89psblmy4kwj"
   }
  },
+ {
+  "ename": "minibuffer-modifier-keys",
+  "commit": "589d2ad3a1d509eda5ba0b04025b6472e8e7cd0b",
+  "sha256": "0ijniq92bfsbk68y6g9l9f4aykwydm990mjy5lhkr1dwpn8z7fpy",
+  "fetcher": "github",
+  "repo": "SpringHan/minibuffer-modifier-keys",
+  "unstable": {
+   "version": [
+    20210823,
+    713
+   ],
+   "commit": "38da548225f51ca7bca22d3e9b0de78e3b9e6cdd",
+   "sha256": "14xv0v1j1p67hlccw9a137d7hi62pwzllirdx5ixnd2lc7xfg402"
+  }
+ },
  {
   "ename": "miniedit",
   "commit": "5f2a50f62475639af011c99c6cc38928b74b3b0a",
@@ -69425,11 +69498,11 @@
   "repo": "protesilaos/modus-themes",
   "unstable": {
    "version": [
-    20210804,
-    1453
+    20210906,
+    1104
    ],
-   "commit": "52532a1ac2f3b707e79ba67ada8bf36846e45048",
-   "sha256": "1y12c9xjs6liwgwbfvy5w8sm9kn6ww8imqgkji8nncpjy3vp81vs"
+   "commit": "a30b42395cdfd8759b71193e2f0804c8e54926ad",
+   "sha256": "12d6mg6nx7lirj0cb4r90rcnnzrlmk3165lcmcmxrjj6v7g523yr"
   },
   "stable": {
    "version": [
@@ -69724,11 +69797,11 @@
   "repo": "jessieh/mood-line",
   "unstable": {
    "version": [
-    20200722,
-    2327
+    20210903,
+    1142
    ],
-   "commit": "64cbd61c3d9ebf8eb7e1b6366279e32382405f90",
-   "sha256": "0fh9j9fkgl433nykfzjnzap5labi4sdndfk1nv4f904ij69pmvxb"
+   "commit": "34a1304edeb5a71ab22132bef8b4251f41cd1cda",
+   "sha256": "1xzyij1knr0z5mihakq17mnhh994jd035g48xvq7qgk4f0r09pih"
   },
   "stable": {
    "version": [
@@ -69977,24 +70050,6 @@
    "sha256": "17570labnwdnwca2cg4ga0mrrm00n0h3wlxry823k5yn3k93rnj1"
   }
  },
- {
-  "ename": "mouse-slider-mode",
-  "commit": "8fa747999bb928c3836400a43d8ab63939381673",
-  "sha256": "0aqxjm78k7i8c59w6mw9wsfw3rail1pg40ac1dbcjkm62fjbh5hy",
-  "fetcher": "github",
-  "repo": "skeeto/mouse-slider-mode",
-  "unstable": {
-   "version": [
-    20161021,
-    1914
-   ],
-   "deps": [
-    "cl-lib"
-   ],
-   "commit": "b3c19cd231edecce76787c5a9bbe5e4046d91f88",
-   "sha256": "1qkbrwicp3gaknnmfrajf1qdyhj5s0c09cx62869rp2721p8rqaw"
-  }
- },
  {
   "ename": "move-dup",
   "commit": "3ea1f7f015a366192492981ff75672fc363c6c18",
@@ -70067,59 +70122,6 @@
    "sha256": "1k3b018xq2qqq30v0ik13imy9c84241kyavj5ascxhywx956v18g"
   }
  },
- {
-  "ename": "moz",
-  "commit": "6839c5e52364fb32f6d8a351e5c2f21fbd6669a1",
-  "sha256": "0ar2xgsi7csjj6fgiamrjwjc58j942dm32j3f3lz21yn2c4pnyxi",
-  "fetcher": "github",
-  "repo": "bard/mozrepl",
-  "unstable": {
-   "version": [
-    20150805,
-    1706
-   ],
-   "commit": "ab3e79914445039ceb62f7f2dc342358fec3492e",
-   "sha256": "1c7dsip5wmlf7x2hziwil5n3igvpnh17d7yg8lsg001y5sjl3mjv"
-  },
-  "stable": {
-   "version": [
-    1,
-    1,
-    0
-   ],
-   "commit": "646208b67e6c9c56d188db1eba999846d518935f",
-   "sha256": "13bf5jn1kgqg59j5czlzvajq2fw1rz4h5jqfc7x8w1a067nymf2c"
-  }
- },
- {
-  "ename": "moz-controller",
-  "commit": "fcc20337594a76a547f696adece121ae592c6917",
-  "sha256": "18gca1csl9dfi9995mky8cbgi3xzf1if8pzdjiz5404gzcqk0rfd",
-  "fetcher": "github",
-  "repo": "RenWenshan/emacs-moz-controller",
-  "unstable": {
-   "version": [
-    20151209,
-    206
-   ],
-   "deps": [
-    "moz"
-   ],
-   "commit": "46f665c03574fa922de767fc29795e0db4a7c5c6",
-   "sha256": "0fssn33ld6xhjlwg1dbrjg8sa0pjmglq0dw792yrmvm4fj0zjph8"
-  },
-  "stable": {
-   "version": [
-    1,
-    0
-   ],
-   "deps": [
-    "moz"
-   ],
-   "commit": "42fd842039620de7fb122f7e4ffc1ab802ee97c5",
-   "sha256": "1w1i1clkjg9mj1g4i2y3xw3hyj8s7h9gr04qgyb9c1q8vh11z8d0"
-  }
- },
  {
   "ename": "mozc",
   "commit": "30fef77e1d7194ee3c3c1d4775c349a4a9f6af2c",
@@ -70131,8 +70133,8 @@
     20210306,
     1053
    ],
-   "commit": "fed70bc909ef2a67d907d1ac89bbcd042d277da5",
-   "sha256": "05jw43ajq404dq62kykw9ryh5kl0lhl9alxyqq3gixpyds3r2205"
+   "commit": "7e8beed3ddad4f8d1065cbab52f24c16d31f5898",
+   "sha256": "16ahy9myimsjg0csff5b6gpj4vvy1pz6y5rpvhwwg4c6id5wz1fi"
   },
   "stable": {
    "version": [
@@ -70289,26 +70291,26 @@
   "repo": "sp1ff/mpdmacs",
   "unstable": {
    "version": [
-    20201118,
-    350
+    20210904,
+    35
    ],
    "deps": [
     "elmpd"
    ],
-   "commit": "174ffbc1e8ef31339867e3d9b29fe8468b636a7c",
-   "sha256": "0djpvhgvbijk40p3131nrf87nrsfd02lm1gc4i65l6sl66xxszv8"
+   "commit": "334b066dc5bb82d9ccb6cc30d63afed0f7610fe8",
+   "sha256": "0pkw79sccsvx845xgd2a2rql6ic7jkzki90xj268czvcgvfy4kn1"
   },
   "stable": {
    "version": [
     0,
     2,
-    0
+    2
    ],
    "deps": [
     "elmpd"
    ],
-   "commit": "b81d9464c04bd42509b62d4a3c23f50aed728fc3",
-   "sha256": "0kjhkj77x25cvx27gqwpsfn64cf9bi5hv0a2sqp8xzzxaxz2l2hd"
+   "commit": "66031a8993a2a704bdfaa9c63ec590dd0c5a2eea",
+   "sha256": "0n4b1klaf1jwd8bj9gqjy5p9yabgkgj9zai1cmsbnb4174h0719q"
   }
  },
  {
@@ -71414,11 +71416,14 @@
   "repo": "myTerminal/myterminal-controls",
   "unstable": {
    "version": [
-    20190426,
-    421
+    20210904,
+    516
    ],
-   "commit": "733cdd7ab4f172b6dca09720fc5ae7dbc248c822",
-   "sha256": "1z89d3dx77c4v1zz4ngn689ay6m2x04jznnbc6bdqsaanz9znwlz"
+   "deps": [
+    "cl-lib"
+   ],
+   "commit": "c635868e13ee898ec77925d98b36421640e22aa4",
+   "sha256": "1y7kkb12m94z8ypnfc02xsbsv30lm6qbk3cri1fd63wjshv7wil2"
   },
   "stable": {
    "version": [
@@ -72274,11 +72279,11 @@
   "repo": "juergenhoetzel/emacs-nexus",
   "unstable": {
    "version": [
-    20140114,
-    1305
+    20210903,
+    1743
    ],
-   "commit": "c46f499951b90839aa8683779fe43d8f01672a60",
-   "sha256": "1xnx6v49i6abzbhq4fl4bp9d0pp9gby40splpcj211xsb8yiry27"
+   "commit": "9603fd3d8ef34d4b3dcad3292c4ac743500d4946",
+   "sha256": "07bp6vb2d4sf0csnrc52xiib3lzxpd0mzlpjbikpcn17xjm6xjcb"
   }
  },
  {
@@ -72488,11 +72493,11 @@
   "repo": "m-cat/nimbus-theme",
   "unstable": {
    "version": [
-    20210318,
-    1654
+    20210830,
+    1619
    ],
-   "commit": "7e9ad5a617a26641988445503e235c68fa21b611",
-   "sha256": "1wy06kphgljlcnl55qx5g8hzcv9bnfrrp22pfsxpyawlrmmgxp1j"
+   "commit": "09085ce2b1b7a7c1c9986e6e86b7cf94610fbfb0",
+   "sha256": "0aw2pqqfnwcbyh3b8q0lbwl27ilc1w281v78ha9316bvrydhkrdm"
   }
  },
  {
@@ -72605,14 +72610,14 @@
   "repo": "NixOS/nix-mode",
   "unstable": {
    "version": [
-    20210809,
-    1724
+    20210830,
+    1610
    ],
    "deps": [
-    "f"
+    "magit-section"
    ],
-   "commit": "56748ac556d0406cc6c574f7347fe37decd8381e",
-   "sha256": "1lgakfj8dar3517rl6k6vxjijkdywq05wg7fjjmnv3a0h8ppjjz4"
+   "commit": "8e20de5ba7061d810b08df5557b1fdb60c94b639",
+   "sha256": "18kh6sb8rn391krg5a2xsk03am6ni739pw2ash81asnh112zsxzi"
   },
   "stable": {
    "version": [
@@ -73221,20 +73226,19 @@
   "url": "https://git.notmuchmail.org/git/notmuch",
   "unstable": {
    "version": [
-    20210822,
-    1412
+    20210830,
+    2334
    ],
-   "commit": "84347ffcad24b48390c622e5a96c31c97c094daa",
-   "sha256": "1zn9j0sc49g7gj1fx2n1lvgcixcvjcc3kg9jlvzwniygqnncwcw2"
+   "commit": "49aa44bb012e8c2412b5447119b78b61842740b8",
+   "sha256": "008f86pb2zn3xi9d862c2bz0yzavyrypf6bzc3q275il876x4c9z"
   },
   "stable": {
    "version": [
     0,
-    32,
-    3
+    33
    ],
-   "commit": "3f30ee65efec7c35e56af36eaa49af5c2e220d8f",
-   "sha256": "005nc800cr7f32w7vdpr1bqh65ffflsm8ss6x010i5c79ndfli4n"
+   "commit": "676fcd70ff5aa5d88943a5982a4187cc5699aa4b",
+   "sha256": "0wpczv0s0sbdd0p4qhhkw50f5pz5jpx41gaf4c7afc88lwgqr8lv"
   }
  },
  {
@@ -73830,16 +73834,16 @@
   "repo": "rejeep/nvm.el",
   "unstable": {
    "version": [
-    20210217,
-    744
+    20210826,
+    1000
    ],
    "deps": [
     "dash",
     "f",
     "s"
    ],
-   "commit": "6f47fac1bc42526a7474488f560d064c08f8dd6e",
-   "sha256": "01rfgxkahpx17q8k72hxibysysv8pgx6bfy5gbc6finm3f7ak6ia"
+   "commit": "c214762fd6f539ec3e1fd8198cefbdb4b428b19c",
+   "sha256": "0xcb2k98ka7lks7k0mk9inmjpyz03v8aq64a24pj635xp54x3iah"
   },
   "stable": {
    "version": [
@@ -75101,8 +75105,8 @@
     20210617,
     1726
    ],
-   "commit": "25ac57f10acae37f21ab3b0959d8c9b3125c4e3e",
-   "sha256": "0c4cvny8anx4p1i136vl881g6dsy0mrd02xzbgv860g9ix5nzvsx"
+   "commit": "b78f73f9c3a689be73dd6061f3898c8b998048cb",
+   "sha256": "0ma9ysizvnwlzb4d1dzfd8n5948gq6zy897526dwwfdj105fsmdi"
   },
   "stable": {
    "version": [
@@ -75295,26 +75299,26 @@
   "repo": "oer/oer-reveal",
   "unstable": {
    "version": [
-    20210819,
-    850
+    20210827,
+    934
    ],
    "deps": [
     "org-re-reveal"
    ],
-   "commit": "aa1db964a25f99df945c308fba983de6f044aa8e",
-   "sha256": "05b3sc2kmmqc82ahky09ilkf6gj2alanpki7ixfa06lydhfg5iby"
+   "commit": "7d29876e3385ad0477e95d9863b868e9d0aafcc7",
+   "sha256": "049k35xlv0ilpnjf1la452npv77f0sbx69pmzgkrcg85pql3az6k"
   },
   "stable": {
    "version": [
     3,
-    21,
-    2
+    23,
+    0
    ],
    "deps": [
     "org-re-reveal"
    ],
-   "commit": "aa1db964a25f99df945c308fba983de6f044aa8e",
-   "sha256": "05b3sc2kmmqc82ahky09ilkf6gj2alanpki7ixfa06lydhfg5iby"
+   "commit": "7d29876e3385ad0477e95d9863b868e9d0aafcc7",
+   "sha256": "049k35xlv0ilpnjf1la452npv77f0sbx69pmzgkrcg85pql3az6k"
   }
  },
  {
@@ -75451,20 +75455,20 @@
   "repo": "rnkn/olivetti",
   "unstable": {
    "version": [
-    20210823,
-    1054
+    20210902,
+    1202
    ],
-   "commit": "08611268bb19509ec087ec416f4a7f76ebae0518",
-   "sha256": "0nx16w2d1wrqa5cgpbwqfy2al49b9nx2pr9zygiz5qa8jdlzw86l"
+   "commit": "95479d5178fc5017060c963a45de0d2095c00e0f",
+   "sha256": "0bliylh02lcga84jysf1jr80bgrn8m7cy4n047fr06cjqdqr4sp4"
   },
   "stable": {
    "version": [
     2,
     0,
-    2
+    3
    ],
-   "commit": "08611268bb19509ec087ec416f4a7f76ebae0518",
-   "sha256": "0nx16w2d1wrqa5cgpbwqfy2al49b9nx2pr9zygiz5qa8jdlzw86l"
+   "commit": "bfb221845c2e26f923ab80fdcd8f80b70b6adee1",
+   "sha256": "0qhv4ah9bn1mjvivgxp7z1gf91d0cdr2ma5cy5xaja97ispa4l3z"
   }
  },
  {
@@ -76024,14 +76028,14 @@
   "repo": "abo-abo/orca",
   "unstable": {
    "version": [
-    20210809,
-    1401
+    20210828,
+    1639
    ],
    "deps": [
     "zoutline"
    ],
-   "commit": "1eaf09e31d440f781ba87d0aaa4defa5568a8f48",
-   "sha256": "0nh3aivgjzcb8vqbwdvvhkk0lww3x1ry52ac8h9cw2k9hdr37ks1"
+   "commit": "47c03af0c1df2b679d800f3708d675a4c2a3e722",
+   "sha256": "0dah1wb9fyixwza8h2bc2vzps4zd9y9g97yhrm2vjvddabzsyq3a"
   }
  },
  {
@@ -76147,16 +76151,15 @@
   "repo": "spegoraro/org-alert",
   "unstable": {
    "version": [
-    20180524,
-    133
+    20210828,
+    1822
    ],
    "deps": [
     "alert",
-    "dash",
-    "s"
+    "org"
    ],
-   "commit": "f87bff4acbd839acb4d2245b56b2c3d21f950911",
-   "sha256": "05xhp1ggpcgd48vcrxf9l43aasxfjw1ypgzpq3gp7031x83m9rr6"
+   "commit": "67b2e241d9eafcabcbd7de48cca031044ebc8221",
+   "sha256": "1bglyry80sbsj0x4w20ncvdsnn8lw7j2ry0rnfsb866fhq03zkrn"
   },
   "stable": {
    "version": [
@@ -76584,14 +76587,14 @@
   "repo": "Chobbes/org-chef",
   "unstable": {
    "version": [
-    20210508,
-    110
+    20210829,
+    2145
    ],
    "deps": [
     "org"
    ],
-   "commit": "a97232b4706869ecae16a1352487a99bc3cf97af",
-   "sha256": "1j4zjp0w7f17y0vddi39fj13iga0pfh5bgi66lwwghb18w0isgng"
+   "commit": "a9acf45aaa174aacca248272fb30a5698b5163ae",
+   "sha256": "0wfq0gpv89sqdzi3acw9b4697lnnpjqvf11mjdlq69y20vfm1qsv"
   }
  },
  {
@@ -77151,11 +77154,11 @@
   "repo": "harrybournis/org-fancy-priorities",
   "unstable": {
    "version": [
-    20210427,
-    900
+    20210830,
+    1657
    ],
-   "commit": "44532ab8c25eb2c0028eecca7acd9e8ea8e2ff30",
-   "sha256": "1cvlyq5p505vx9gcqgvhj7qan1qhq859c2fv7a44kfs0093cb9fz"
+   "commit": "7f677c6c14ecf05eab8e0efbfe7f1b00ae68eb1d",
+   "sha256": "1sd7ndr1f07r4832kfi88q9il9v6slzghs1nc1aa81g7y8gb1q8l"
   }
  },
  {
@@ -77506,8 +77509,8 @@
     "dash",
     "request"
    ],
-   "commit": "9de4310c3e853f76aa47bc5bf2dc404d4cf3226b",
-   "sha256": "1vd49wxdj8r228xk9hpqig1f68m0iv5rsrj24ya4rdlf3z4671p4"
+   "commit": "f64e5da352193d8e8bc4d9f5678c8e971265e6d1",
+   "sha256": "0wrnkpx7ypjfajbfq2dnqxaq18rlvl7fgajsk6a6fsb2sbhfkb97"
   },
   "stable": {
    "version": [
@@ -77651,14 +77654,14 @@
   "repo": "stardiviner/org-link-beautify",
   "unstable": {
    "version": [
-    20210822,
-    322
+    20210830,
+    1447
    ],
    "deps": [
     "all-the-icons"
    ],
-   "commit": "c26ea28e6093d23621b9ec20e811986f604c192e",
-   "sha256": "05zjjsmavpj7klb814xyd58nszladc9wfkybzr8pqfk304bdv0yx"
+   "commit": "19deeb8f212791cf4698a7cd844df5b3e1b5952f",
+   "sha256": "0p3iy23nr2saznjz94j0f55qswzmr96x39awd9r8fpvpsm02j14m"
   }
  },
  {
@@ -77780,20 +77783,20 @@
   "repo": "org-mime/org-mime",
   "unstable": {
    "version": [
-    20210821,
-    341
+    20210901,
+    244
    ],
-   "commit": "21692f16ce436d9d2a546230f1e124beec0be7ee",
-   "sha256": "0gvir8c8b2m5z784ml5h957f7mxgp3vn7v91p6igaq5bjf5xcfpp"
+   "commit": "23cc52bb539c898de228fc438cd24ed10213bea3",
+   "sha256": "1g32chan6rhlp3kvzd2lvf104i3p37q1sm0d89pq6sya0ia2as1n"
   },
   "stable": {
    "version": [
     0,
     2,
-    2
+    3
    ],
-   "commit": "21692f16ce436d9d2a546230f1e124beec0be7ee",
-   "sha256": "0gvir8c8b2m5z784ml5h957f7mxgp3vn7v91p6igaq5bjf5xcfpp"
+   "commit": "23cc52bb539c898de228fc438cd24ed10213bea3",
+   "sha256": "1g32chan6rhlp3kvzd2lvf104i3p37q1sm0d89pq6sya0ia2as1n"
   }
  },
  {
@@ -77899,14 +77902,14 @@
   "repo": "jeremy-compostella/org-msg",
   "unstable": {
    "version": [
-    20210729,
-    2144
+    20210901,
+    1630
    ],
    "deps": [
     "htmlize"
    ],
-   "commit": "eb01f60b1ddc132f616d2c1f4038c23f42fc3847",
-   "sha256": "01xhhq0r36hkfhhacvwm7nwajvl7j8v3qbpn1xhi3vyy3zabhpzp"
+   "commit": "599e8b056c30e84d584aa54dd7c85339cdb9dc43",
+   "sha256": "07mjxzip1n3j8lksfq00mfy4s015n28wxiczczqvd6cdhgynshpg"
   }
  },
  {
@@ -78056,8 +78059,8 @@
   "repo": "doppelc/org-notifications",
   "unstable": {
    "version": [
-    20210310,
-    1149
+    20210826,
+    1721
    ],
    "deps": [
     "alert",
@@ -78065,8 +78068,8 @@
     "seq",
     "sound-wav"
    ],
-   "commit": "41a8a6b57e11a5b676b03925d473066655364808",
-   "sha256": "1fb4jm1zhfllzzrdbasgp1r3ggjs3xa4pfd5papi6mfcz9ypxqsh"
+   "commit": "04d648ab5f5f65b600a3af1c9e8ce4e07800d995",
+   "sha256": "0xi1shrm3a091fa8zv7nr1425f23z8cb1d6qb2xl1b772q9n7bkf"
   }
  },
  {
@@ -78360,20 +78363,20 @@
  },
  {
   "ename": "org-preview-html",
-  "commit": "855ea20024b606314f8590129259747cac0bcc97",
-  "sha256": "1dnr046mk5ngmic2yqcmrnn7pzrrx3sg22rk2pc3vgdxs8bhvhf9",
+  "commit": "cf5b192e7d31850f979d48b7c79dcc6a34bdd923",
+  "sha256": "0slqn2vp01lyg003icx9h31z560pwhcsqjhg7jv7jdl008saacyc",
   "fetcher": "github",
-  "repo": "lujun9972/org-preview-html",
+  "repo": "jakebox/org-preview-html",
   "unstable": {
    "version": [
-    20210623,
-    1523
+    20210905,
+    1559
    ],
    "deps": [
     "org"
    ],
-   "commit": "3fe7dd85b8a7dc4ead7495095a3abaad28e2f809",
-   "sha256": "1vih94z3k8qz2vkzvcqbxpipijsxyfn2kvimylfwjrfbkrmvigsp"
+   "commit": "04487392d977258351d06ff693a591d8e77617b7",
+   "sha256": "11f8ffwjllzqpqp0s0610cakh1j8028lvknibajqid4ljidm0mcj"
   }
  },
  {
@@ -78872,8 +78875,8 @@
   "repo": "org-roam/org-roam",
   "unstable": {
    "version": [
-    20210825,
-    1600
+    20210901,
+    1143
    ],
    "deps": [
     "dash",
@@ -78883,8 +78886,8 @@
     "magit-section",
     "org"
    ],
-   "commit": "74a6fd598a03d8d981c21267e9aa25e73d125bcd",
-   "sha256": "0mm3d8zbnamscnbqmdkqqsj6qy30j83gqdlgwacw1r8n1ncwx8sa"
+   "commit": "1795039ab93ef19611dbb3fca21c4211c4e655a9",
+   "sha256": "1hrb4l7b31f9glrdhn30lldqkzbyw0rhw03d5ij49pygfma2qwl0"
   },
   "stable": {
    "version": [
@@ -78912,16 +78915,16 @@
   "repo": "org-roam/org-roam-bibtex",
   "unstable": {
    "version": [
-    20210810,
-    1626
+    20210903,
+    2120
    ],
    "deps": [
     "bibtex-completion",
     "org-ref",
     "org-roam"
    ],
-   "commit": "c13a05b2c855ba1516241d8a1de33bf2c689d6e4",
-   "sha256": "0m1mr0c6wmiw54qiqz6dm74l1cn0khywndyqfdmss3l52sipzc9x"
+   "commit": "9675eee4183301b16eb27776dae93e8c0b99eb07",
+   "sha256": "1n4nfs9ifzdmzj60adbam4qfw6vkm8z4yh5mp23gvi0j9wfx99s1"
   },
   "stable": {
    "version": [
@@ -79829,8 +79832,8 @@
     "request-deferred",
     "s"
    ],
-   "commit": "9c1c94dff1a46631669023286078b887d077c305",
-   "sha256": "0s3amkc193b3csffa6gqi6kyr7x6fmc3sviirqwnygjfl42788ck"
+   "commit": "fc63ed580101e6160edfb6f43215fb3200ce1ea7",
+   "sha256": "1kg3q8bhyydmd9jb41kyg8xcn5dbwpy2y0fnq7avkaypdn1q27w0"
   },
   "stable": {
    "version": [
@@ -80032,6 +80035,38 @@
    "sha256": "05kd8d0687dlmy8a4qvxa3bdcsvxd10hxkl5i4654w88pg07qm8g"
   }
  },
+ {
+  "ename": "org-zettelkasten",
+  "commit": "ed12df24029a4154fe55588f3e8ca0670af3f5f3",
+  "sha256": "1fhjbg3jjcinnja96fzcsxnjxg0x4vnsw84g1q63c325sv4xv2mw",
+  "fetcher": "github",
+  "repo": "ymherklotz/emacs-zettelkasten",
+  "unstable": {
+   "version": [
+    20210830,
+    1025
+   ],
+   "deps": [
+    "counsel",
+    "org"
+   ],
+   "commit": "748e14b5a0dc2200d10b946d0111bd286e2c1c71",
+   "sha256": "1s9nhqbw5jxkqsvy40dd80l5wjw1407vk9qmdfiva8hj0ymcigr6"
+  },
+  "stable": {
+   "version": [
+    0,
+    3,
+    0
+   ],
+   "deps": [
+    "counsel",
+    "org"
+   ],
+   "commit": "dd4feae2111357d99dcde1919c1d72523cc5b68c",
+   "sha256": "16hqk9hdfmbjmhb6bb0xk6silgx85ji0q1dpncwgida6958rq79r"
+  }
+ },
  {
   "ename": "org2blog",
   "commit": "08b47bf72bff18efb3281509fd9f1688d8bb0349",
@@ -80130,15 +80165,15 @@
   "repo": "ardumont/org2jekyll",
   "unstable": {
    "version": [
-    20210220,
-    1845
+    20210829,
+    1113
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "e469373e0c656cec475c145037be1902d2622f09",
-   "sha256": "1pqrvrs54ggm2hr7b7m9n4wglbmakw0q9651mwxylz6bwm66kcc1"
+   "commit": "a228ebcf408de7096e5cd3a62b14087432e0afb1",
+   "sha256": "146xp2jsk7a973g0dn8in1sad6lp1ks7s5ma6jld4h26anprvj1g"
   },
   "stable": {
    "version": [
@@ -80431,8 +80466,8 @@
     20210722,
     737
    ],
-   "commit": "6bb7deaea9ca01137e7cbd74ff23559e6a4d85e7",
-   "sha256": "0kq5fa3dkz6a8y8zyf588032hlmpvjl7mn7y6m2mjsamf7fxnh3h"
+   "commit": "3a6bd917c524c73542315f7c2b0d68161fd5c228",
+   "sha256": "0kjyg2vif12whfjdj7d4byjw9a4y6q9s40552v6i8b7f1yc7rz0k"
   },
   "stable": {
    "version": [
@@ -80452,11 +80487,11 @@
   "repo": "tbanel/orgaggregate",
   "unstable": {
    "version": [
-    20210819,
-    1739
+    20210830,
+    829
    ],
-   "commit": "141577373600e7be16a5b67284165f54e8743505",
-   "sha256": "0nhaigi53nygw0fvmj335sd2kin3rlhh501sx4asdvdlhm28n2hr"
+   "commit": "5e826d36402f822c5981593cd106ce06420638a3",
+   "sha256": "0jhjm28ypqrvvxdpjqpvwrlsg0gbrnkz4hlfvivlf7wd58852r86"
   }
  },
  {
@@ -80482,14 +80517,14 @@
   "repo": "tbanel/orgtbljoin",
   "unstable": {
    "version": [
-    20210225,
-    923
+    20210828,
+    715
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "f411d38de5e36f65336a37e43cfe9a5125b6543a",
-   "sha256": "05m6xq1c3cc2vpwfgknjx6rad8lr2hd6prbziq04qxp8x8qcs3sj"
+   "commit": "f09ba7fd304b36773a337323a0749cc681ce5049",
+   "sha256": "0li0zks7n8kj30z2a71xyaa6qpp5kgrrikrz1562cymp5r3ddbxv"
   }
  },
  {
@@ -80591,20 +80626,20 @@
   "repo": "cmchittom/orthodox-christian-new-calendar-holidays",
   "unstable": {
    "version": [
-    20210507,
-    1619
+    20210830,
+    1657
    ],
-   "commit": "c0ba49bb01d037ce8800aa04db06f454ef043cb6",
-   "sha256": "07ck6slz0z484lywdymh719pfmxhvfsb1cvk2bdbrx4xq89sqwq6"
+   "commit": "6869024ecd45eefd0ec648979c6a59d7c79770e0",
+   "sha256": "1hw76k90bgvbdispcgmfbskhnk7cjai0bv75nmmk2b6kcj9hmx97"
   },
   "stable": {
    "version": [
     1,
     3,
-    2
+    3
    ],
-   "commit": "c0ba49bb01d037ce8800aa04db06f454ef043cb6",
-   "sha256": "07ck6slz0z484lywdymh719pfmxhvfsb1cvk2bdbrx4xq89sqwq6"
+   "commit": "6869024ecd45eefd0ec648979c6a59d7c79770e0",
+   "sha256": "1hw76k90bgvbdispcgmfbskhnk7cjai0bv75nmmk2b6kcj9hmx97"
   }
  },
  {
@@ -81714,14 +81749,11 @@
   "repo": "0x60df/ox-qmd",
   "unstable": {
    "version": [
-    20210529,
-    1012
-   ],
-   "deps": [
-    "org"
+    20210826,
+    1425
    ],
-   "commit": "7e69c04626f8d35756f3b049bd7836fb751f7734",
-   "sha256": "14hdjkyyh4714vsc4amkdfhdda94gpaz7hy702ygmyfx0il1v92a"
+   "commit": "ccabf6bd79ed87dd3bd57993321ee6d93c1818be",
+   "sha256": "0hww5b2d0yc8g9hhk4sqsnr091nbrmpna1v5yc6pn1g24rngh3dk"
   }
  },
  {
@@ -81761,14 +81793,14 @@
   "repo": "yjwen/org-reveal",
   "unstable": {
    "version": [
-    20210815,
-    907
+    20210902,
+    1452
    ],
    "deps": [
     "org"
    ],
-   "commit": "8eae719acc18592a916715e74984e9222bb6d5fa",
-   "sha256": "12r4s8xkmyiyv8pcf0zy2jh2dp582rx41pggnfh44cd27skafd30"
+   "commit": "fe9148b670d144124d9697fcf5d0528f19025104",
+   "sha256": "034gkbc03z9jzj7ad34mmqgmvj4f14ap7iixh3zx4wp2ipw5xb7c"
   }
  },
  {
@@ -84691,8 +84723,8 @@
     20210808,
     1745
    ],
-   "commit": "8212f415fc5de2dedfc74d797b3951b2cbfb6f58",
-   "sha256": "1r9arl0v33rqgvi98xz63pf56kb7d8j1j1p74ky89g5zk8zzivd3"
+   "commit": "535aec81739e8e766e0420fda616efc8846f2911",
+   "sha256": "1z4fds5priq8dsr8gm845ykk8blghm5kz5sspnpzclgk3prwkx26"
   },
   "stable": {
    "version": [
@@ -86492,6 +86524,25 @@
    "sha256": "0bihvkkq4v7wadwbsrgi7a0zmhqn2lp76pnq7vwwsvs1rm36pbvy"
   }
  },
+ {
+  "ename": "polybar-sesman",
+  "commit": "15e30c5c96f94c4ae05c25af45a2f08a9c0520af",
+  "sha256": "0rm3mjwgp7i7hbwx8qw8snaipa7yl1haffr91rd9d31yc5pd170f",
+  "fetcher": "github",
+  "repo": "markgdawson/polybar-sesman.el",
+  "unstable": {
+   "version": [
+    20210901,
+    1336
+   ],
+   "deps": [
+    "dash",
+    "sesman"
+   ],
+   "commit": "5175b8d641aad9576519717f69f858621892d5c7",
+   "sha256": "101ymzis94sdlhk173my108g2s3fpi4ibc514isizfxvb4cn9gs9"
+  }
+ },
  {
   "ename": "polymode",
   "commit": "3058351c4500fdcbe7f40b4c96ac8d6de9bbeb1d",
@@ -87894,11 +87945,11 @@
   "repo": "bbatsov/projectile",
   "unstable": {
    "version": [
-    20210825,
-    649
+    20210905,
+    629
    ],
-   "commit": "db5748ea4a6428136769e7e50c6d0a12aa7acd8f",
-   "sha256": "0zfvv7iyb0n61hd3q1jk0bldpfwhw49kd61c5wd44g437vr7jm6x"
+   "commit": "6516a9ce574a9cd8903d0148fe06fa49f954972d",
+   "sha256": "0pgrpdgpx7c55csrznhydfpsx5mfi8dy2g7p5mkhz7xmrqqw9ipl"
   },
   "stable": {
    "version": [
@@ -88304,8 +88355,8 @@
     20210820,
     2321
    ],
-   "commit": "f84e634c99d0c6bad17e8840baf7b6173563188f",
-   "sha256": "07gr1czqh23kz0nw29vdg60vrc5yj9p4rymlplb6xbkq91lncnrd"
+   "commit": "51696277a4dc30acd61e9ebb400d99934955e450",
+   "sha256": "1y9bnylzml5ijczac210cs3fpy3qdx01c1wqghdvnr3a1p71w71r"
   },
   "stable": {
    "version": [
@@ -88408,8 +88459,8 @@
     20200619,
     1742
    ],
-   "commit": "38f6e15e77a4e33a669d5d37efd87edfa15c7c04",
-   "sha256": "1n6xp8yk7vkvgigy46ybvzd3a9597c6qg0zyc9bbhqk93vhwxqkk"
+   "commit": "10d0faef6de038960ec825c003c85581800fba1c",
+   "sha256": "1lynx4vj7w8mlf9mbwz5gwxfvr6iqp99sj89zr88bz5vynl6l43j"
   },
   "stable": {
    "version": [
@@ -88417,10 +88468,10 @@
     18,
     0,
     -1,
-    1
+    2
    ],
-   "commit": "1a1710b19de57c6f68ebe599a6a22de2392e6018",
-   "sha256": "0v006kvgmy1m4fpkg15pa1pdf1c2xwn4vbr952jrk1z24sfyljdy"
+   "commit": "32461877b77f61ed8926b1f12641cbe7ea7af713",
+   "sha256": "0kyg8j3f94n2f2qfsgdijyqmaxp0hq9mzj9ss3dm5kg4skgdq8pk"
   }
  },
  {
@@ -88813,6 +88864,21 @@
    "sha256": "012lv7hrwlhvins81vw3yjkhdwbpi6g1dx55i101qyrpzv5ifngm"
   }
  },
+ {
+  "ename": "puni",
+  "commit": "546f7f793fb95657f67a61070b20e11d73342dad",
+  "sha256": "05h7hjl5sfj6ki7ndpz1mh0hsc7l86vaskmp8r1l5xxnq5sig0cd",
+  "fetcher": "github",
+  "repo": "AmaiKinono/puni",
+  "unstable": {
+   "version": [
+    20210824,
+    1555
+   ],
+   "commit": "3a3272c881945f0dfb4467f7f053d0853f612186",
+   "sha256": "1m2z4sif8558qyjzp33kfbjr1laz3nh79qbpzbnykk0j73q5zb9z"
+  }
+ },
  {
   "ename": "punpun-theme",
   "commit": "20b2cc78b41a26e434b984943681fea774fd3c50",
@@ -89264,8 +89330,8 @@
   "repo": "dwcoates/pygn-mode",
   "unstable": {
    "version": [
-    20210824,
-    1323
+    20210828,
+    1848
    ],
    "deps": [
     "ivy",
@@ -89274,8 +89340,8 @@
     "tree-sitter-langs",
     "uci-mode"
    ],
-   "commit": "f3d6b5c6c8f74d7c54808759f71ff26c91c0b7e6",
-   "sha256": "1v5gisi22d2syb5vd9plydncjlz3hqyx9fhzamxjcmpybdzss80m"
+   "commit": "bbc532a85b7a5555cbf1f0b4cd91214cf9fa6751",
+   "sha256": "01c52vl8ynlj6awlqja461q75hz9d87l84phgdfsfngs6grvayzf"
   },
   "stable": {
    "version": [
@@ -89391,14 +89457,14 @@
   "repo": "tumashu/pyim-wbdict",
   "unstable": {
    "version": [
-    20210719,
-    38
+    20210902,
+    1714
    ],
    "deps": [
     "pyim"
    ],
-   "commit": "4812f93ee00196b8fee9f434aa5cd77fabcf90d1",
-   "sha256": "1wvzgyf3mq3wy0sdnx5jhscr5x28pgbvw8dmfyn18741xnsn26fb"
+   "commit": "4db1ca7fee75bd3aa394d620e5af2f42b3caf3c4",
+   "sha256": "141rzf15334r4sdqy791n3kspad8jcz4iig55mvcqabii4bqx9p1"
   },
   "stable": {
    "version": [
@@ -89470,8 +89536,8 @@
     20210411,
     1931
    ],
-   "commit": "23488352bc0dbdfa519abb527af3d676244b7106",
-   "sha256": "0gfig5fnmsvqbfcxd973v31zhvrdldma9grxliy83p7jzphs5kgp"
+   "commit": "97f7933d9838853cfff901db37545b9b8478296e",
+   "sha256": "1zjp3h8k6a16b03zn7k1s0lar83ps9ndqqsgbnsn06h29gfzl3h6"
   },
   "stable": {
    "version": [
@@ -90210,11 +90276,11 @@
   "repo": "emacsorphanage/quickrun",
   "unstable": {
    "version": [
-    20210330,
-    654
+    20210904,
+    1553
    ],
-   "commit": "35e91f4b6cfbb8dd2adea4d8cf53ae76db7d00d9",
-   "sha256": "15xlcnimaaqgchjcs5jv8g3l36fga7zp11fj901x9nziwwis4jx1"
+   "commit": "78317951cd3db986d811de616b7035559831749b",
+   "sha256": "0z7zpsmhfhnzvf1vqpsj5wsnlxmyxgc1z6599xsbvl30fw589y1r"
   },
   "stable": {
    "version": [
@@ -90372,15 +90438,15 @@
   "repo": "greghendershott/racket-mode",
   "unstable": {
    "version": [
-    20210727,
-    1545
+    20210831,
+    2045
    ],
    "deps": [
     "faceup",
     "pos-tip"
    ],
-   "commit": "ef9a3fed943495ec2b0c8258f8e00307d6434b17",
-   "sha256": "0rkhkhpjpnp4h3c60ms9637737sfz6nfjlvlgvw0wfa51bvmzimd"
+   "commit": "a879a8d67b062c9aa0c6e60602eedba80a2069c5",
+   "sha256": "1cf104yb8qbq6dwjk0kplz2snpb565mnpirjdsrhi0hrndd6ryh9"
   }
  },
  {
@@ -90955,21 +91021,6 @@
    "sha256": "0ky81w36dn6c69x4v4b46j8ixqqws9dc8adi4q19149xkiijx1kl"
   }
  },
- {
-  "ename": "rdp",
-  "commit": "e2dd8ef80d344c9801f7d0a26b0e3ea33a53bf89",
-  "sha256": "0lj3idwv4fxz8pi8mnxkbhwhzaa1gs6ib4nzly3fc6yiix9ampkz",
-  "fetcher": "github",
-  "repo": "skeeto/rdp",
-  "unstable": {
-   "version": [
-    20120929,
-    154
-   ],
-   "commit": "b620192afada04aec33b38cc130fef0765f41ca9",
-   "sha256": "08l96bhghmnckar4i6afj9csqglasmpmby1r7j38ic9bp37z2yqd"
-  }
- },
  {
   "ename": "rdxmk",
   "commit": "db54339795e0519f154328e54d47a7a0c80afc71",
@@ -91409,19 +91460,19 @@
   "repo": "nickdrozd/reazon",
   "unstable": {
    "version": [
-    20210815,
-    1519
+    20210831,
+    1208
    ],
-   "commit": "1bfce512612eb679d06356b5c070e6f8743fd0dc",
-   "sha256": "1059dqsj19k7yb2lw2vy1s6pdhbl0l4vmsfd2lscwsa6kw42kjp0"
+   "commit": "d697c0dfe38ac7483e453e8ce8056acf95c89ba2",
+   "sha256": "12s2h4wd7cz9x078698wwjjpy874rk8cm2d17p6ksb10y3cmrqsn"
   },
   "stable": {
    "version": [
     0,
-    3
+    4
    ],
-   "commit": "020be6467a83957adcbdcb192b61f2c76a94079b",
-   "sha256": "18la2g0srybr10vm1dajgbxi67j1l0cs08mr696hxb6m558yxdv5"
+   "commit": "d697c0dfe38ac7483e453e8ce8056acf95c89ba2",
+   "sha256": "12s2h4wd7cz9x078698wwjjpy874rk8cm2d17p6ksb10y3cmrqsn"
   }
  },
  {
@@ -91856,11 +91907,11 @@
   "repo": "purcell/emacs-reformatter",
   "unstable": {
    "version": [
-    20210510,
-    522
+    20210831,
+    1405
    ],
-   "commit": "e02a9ea94287f4195edeeab3033e017a56872f5b",
-   "sha256": "1dlm24gjplfdx3cv2j6jslwgfryh0mvcyccljrwq8rzw8svgs8ac"
+   "commit": "b57f5d480003ab7b0880e0059dcc51747fb2e088",
+   "sha256": "16ajp4p26aaswxcxpqgh43p3dk699gab1xc3l3aj7x1sjf3ag3zq"
   },
   "stable": {
    "version": [
@@ -92450,11 +92501,11 @@
   "repo": "jjlee/rescript-mode",
   "unstable": {
    "version": [
-    20210506,
-    2101
+    20210902,
+    2140
    ],
-   "commit": "964a62f907bf786cec6a60719d17244b2958ac62",
-   "sha256": "16r1bp6dv6s1k8pkxpf1wpk2rh7qd059z97naik60qa26rdwpa4w"
+   "commit": "b9a151168aa5feeedc823640e4d3863e03eef8cc",
+   "sha256": "11pn3c61lj3n4nf6h21kmp5j5qs9jfn1s45pnn4i8mc7m1kdznw6"
   }
  },
  {
@@ -93999,8 +94050,8 @@
   "repo": "brotzeit/rustic",
   "unstable": {
    "version": [
-    20210805,
-    1755
+    20210830,
+    1944
    ],
    "deps": [
     "dash",
@@ -94013,8 +94064,8 @@
     "spinner",
     "xterm-color"
    ],
-   "commit": "1941f52d34e7e4752e1e465e5636b21ef7ad42b9",
-   "sha256": "16vis13axbk9d4pnr7588wx527hsr6kcbjxnppc23wpd54j7sgh2"
+   "commit": "804ebfe0295a6bf37870e06f84a8d35f55c9f1a6",
+   "sha256": "0ya7l8yfbax74lrwvcr3lxaffb238m3yk8y37msvsk1pvwcjfkr7"
   }
  },
  {
@@ -94503,8 +94554,8 @@
     20200830,
     301
    ],
-   "commit": "4a02387d997b0b4d20b24e9a17a68270692219ad",
-   "sha256": "1k2382v1srcx7qc4rqxghqd87lx7c6jrls7wxgqq1warvklxfx87"
+   "commit": "f673cf6ab9d13e376d5c71230a693a6b88730e76",
+   "sha256": "0paflmwafmhk2lcsh74vixids7xkmgacnzn0pm1i7jhkp3a4mn1d"
   }
  },
  {
@@ -95003,11 +95054,20 @@
   "repo": "t-e-r-m/sculpture-themes",
   "unstable": {
    "version": [
-    20210530,
-    624
+    20210828,
+    1634
+   ],
+   "commit": "cce59d2bcc48d622f3978c583108cf853f21789c",
+   "sha256": "0f8aqq026j0wxkgs0p3yjq3r1jd30lk79199wrdk58x9120pp6z6"
+  },
+  "stable": {
+   "version": [
+    1,
+    2,
+    2
    ],
-   "commit": "1da2b3501f3732b4a58d28b502e356226a43a96f",
-   "sha256": "198rjkyv876h7mbs73h8dq4lx5xhl66p7xrpvb23v0vk4vw0q5vz"
+   "commit": "57fb0022daf5ca753dc77ee9178267c710c318db",
+   "sha256": "01xw04v22dh60w49i8h72wa2hvhwpqgriv0chy90m8vmn2fz40wz"
   }
  },
  {
@@ -95530,15 +95590,15 @@
   "repo": "twlz0ne/separedit.el",
   "unstable": {
    "version": [
-    20210630,
-    1805
+    20210823,
+    321
    ],
    "deps": [
     "dash",
     "edit-indirect"
    ],
-   "commit": "4fbbd85c0f809593f6d26edf1388ff059f77e82f",
-   "sha256": "0jyz0cz1c6bimkd48iv09lgmzgbb63v5dybcgrjcmcg630c8yh87"
+   "commit": "721ff6abea500d11a23d9c70c522c5010b1939aa",
+   "sha256": "0fd8dibzzdp07ljw0qp0z6qflf67bs11ain2h1kv2qsz0scbsc3x"
   },
   "stable": {
    "version": [
@@ -95735,11 +95795,11 @@
   "repo": "vspinu/sesman",
   "unstable": {
    "version": [
-    20190909,
-    1754
+    20210901,
+    1134
    ],
-   "commit": "edee869c209c016e5f0c5cbb8abb9f3ccd2d1e05",
-   "sha256": "16d4kkfmrzc4d0smk9m759mv11bvicixrvwh1za7c6avscg9lym2"
+   "commit": "e0f555f963c9f02f8e4a50e06fc353eb4c15ee77",
+   "sha256": "1xczx6yavpqjx6sjhfnaw7ls5rh54zq8m7y4jidgx4rdz8y28b0a"
   },
   "stable": {
    "version": [
@@ -95783,14 +95843,14 @@
   "url": "https://codeberg.org/FelipeLema/session-async.el.git",
   "unstable": {
    "version": [
-    20210817,
-    2218
+    20210902,
+    1533
    ],
    "deps": [
     "jsonrpc"
    ],
-   "commit": "e2ff39bdd60da67214d07900582b1049f74d03fc",
-   "sha256": "0b05smmgcxn5144wcsxlhi4bpliv9ffk21m02fh3l32mc5h24b30"
+   "commit": "32a36841fbb3c864776a3a1ac08bb94d44ca10b3",
+   "sha256": "1r5b05dvyayj1165w5n7vshkgh3nvfga6xv61bdpvrfpy2xs6y6b"
   }
  },
  {
@@ -96385,8 +96445,8 @@
     20210825,
     707
    ],
-   "commit": "d7166799bd93cf90f77cb9e4c59cb691bb3a1b8c",
-   "sha256": "1ins9lykfycv5nrm4lz66cfm2ny6mc338pblyw6jbxmnx7q300xv"
+   "commit": "ef34cf7f806a726a53fcffa183280a325defbc54",
+   "sha256": "0mga7i1n0s4m2iqqyw7lg0qcdhcfvvfrg3rwqgds3ssmvf096lz6"
   }
  },
  {
@@ -96572,15 +96632,15 @@
   "repo": "chenyanming/shrface",
   "unstable": {
    "version": [
-    20210506,
-    358
+    20210829,
+    1013
    ],
    "deps": [
     "language-detection",
     "org"
    ],
-   "commit": "935cfc793c7380732915c88302c06271d9fc5cee",
-   "sha256": "0i4qsz59598cd707fm7cjqvczwa6fmgi6fjyknn2wm58hh3yjldi"
+   "commit": "b8a23e097b25d6c7754f9aaf4de89259f8a0b17d",
+   "sha256": "0krd112xglcvkgjl0dj6z4h9gwzh99avh10hlp4idcsm8b7hgdc9"
   },
   "stable": {
    "version": [
@@ -96827,6 +96887,21 @@
    "sha256": "0jsfa5dfs0kl9c7pjxi1niq1mknsxnqm9gs18l0lb9ipbzb949sr"
   }
  },
+ {
+  "ename": "sidecar-locals",
+  "commit": "223bf20a37b48516b6ec9886c67660151ab37da6",
+  "sha256": "1lw4s749ril3mfbjdvns2myd5d8jf5dhzyywmk18bp7wb5cnmjbg",
+  "fetcher": "gitlab",
+  "repo": "ideasman42/emacs-sidecar-locals",
+  "unstable": {
+   "version": [
+    20210829,
+    2323
+   ],
+   "commit": "bc41cab4b1765e48096006465c95f62f66fcaf2b",
+   "sha256": "18i7c0knhl8gvwr1hhlnnfl08sh9h48f7vl31cw8jrx817kzgf2y"
+  }
+ },
  {
   "ename": "sift",
   "commit": "855ea20024b606314f8590129259747cac0bcc97",
@@ -97240,11 +97315,11 @@
   "repo": "dawranliou/sketch-themes",
   "unstable": {
    "version": [
-    20210719,
-    2212
+    20210826,
+    1816
    ],
-   "commit": "8c4b4ef49fbb059ad00ab9fb76f22c2cdd780e7c",
-   "sha256": "0lvjdcsx3gvg7lk22l5c8jmdqk9s38figlr5zcbbk7fgjpf4q0p2"
+   "commit": "50fd9fe9caf24f42dc481560e1f41addc3a06dbb",
+   "sha256": "0j26a9q271cd8b6vcxs6iyn3a3xz210lgyszxb39715x8lvwhvvy"
   },
   "stable": {
    "version": [
@@ -98207,15 +98282,15 @@
   "repo": "Fuco1/smartparens",
   "unstable": {
    "version": [
-    20210817,
-    1912
+    20210904,
+    1621
    ],
    "deps": [
     "cl-lib",
     "dash"
    ],
-   "commit": "22794b5b3773504610127c5f011629402dfec20c",
-   "sha256": "14b65bfsh4fglm65cvzgp412na8ykqkcwaqg84hvw6j6lqrvpg6v"
+   "commit": "2834c66c4f09778d0c57e99886c329188eed591a",
+   "sha256": "0zy5jamid6qkx8rml9ccqv85f2sr10j1rp3j77acggkf6zf3c096"
   },
   "stable": {
    "version": [
@@ -98719,15 +98794,15 @@
   "repo": "SpringHan/sniem",
   "unstable": {
    "version": [
-    20210825,
-    1510
+    20210826,
+    832
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "212e7c1492a9d208ece2a85e64bd352e9cd53c89",
-   "sha256": "13afcxy5vs38xzx2mi5xpszwiabyc5hiwq1r9vy6jx6pgsb7pkhc"
+   "commit": "4d921b6e9c98fa208578b2b409e627580d1ab8c2",
+   "sha256": "0bh9brzqsvm6dj961smp4592bgjrhhq600qbqbgps8rnbbcjnl3r"
   }
  },
  {
@@ -98933,11 +99008,11 @@
   "repo": "bbatsov/solarized-emacs",
   "unstable": {
    "version": [
-    20210823,
-    609
+    20210827,
+    859
    ],
-   "commit": "48158887c0a605b7cc1ffdbeb937f182b299f4db",
-   "sha256": "1l9ylidix4l8979d4wzvd9fpsxvjxb6nii09s1g90rsli4av8ps2"
+   "commit": "874694ed8569ae98959262cfb0c66a6528a60367",
+   "sha256": "1j6728229rrpamh4nn2v5mmlbb111i6ar7zh0g9d922k7vqr2nam"
   },
   "stable": {
    "version": [
@@ -100333,11 +100408,11 @@
   "repo": "srfi-explorations/emacs-srfi",
   "unstable": {
    "version": [
-    20210825,
-    1823
+    20210902,
+    626
    ],
-   "commit": "a6bbe36afa229b88aa5b406b9ef6e6393d9b2d5d",
-   "sha256": "102fhdhr3xa9jvdl5i715p07x0lgd3wxkhkh3li91p7gncxhrvyd"
+   "commit": "021239f0e2bcc60257b72916db9cdd110588ec28",
+   "sha256": "0v79z2d9l824j6chsviffdsfb4m9w93kgwcwdaksdb5rsfmryigp"
   },
   "stable": {
    "version": [
@@ -100617,8 +100692,8 @@
     20210810,
     1814
    ],
-   "commit": "c78a04c5cf00320c0e1e6646295e20425537bf9e",
-   "sha256": "01ifxzzrn31d1gaq7yr88dciwylhy5q6lz4kvwkq6smqmvp3x80w"
+   "commit": "aa5bac257ebefd91f4b5dd787a835407bddd6fb2",
+   "sha256": "1zpvbsrmcz9zhlchfsbsfbi3g9z1wxhkhbpg2zp2dpk4czqy76lk"
   }
  },
  {
@@ -100761,8 +100836,8 @@
     20200606,
     1308
    ],
-   "commit": "c9761ab0439ed1430b635c97cbf7fae7d3019a15",
-   "sha256": "07g40r27s7qv68qzrplsvjdkrli7jibmak1a7fnbhsgngq9q9ily"
+   "commit": "ed1651792509ddbd1e139a884d26e6cd818160cb",
+   "sha256": "1kk5f1i3dl86svvnl845ya2vgc0xhhfp1lgns2bl6glpf5qy8bxb"
   },
   "stable": {
    "version": [
@@ -100870,12 +100945,27 @@
    "sha256": "1jd930nc2g562n4cqq1ppl2d8dq7bxkr3fh9f0gjms7bcm106kz9"
   }
  },
+ {
+  "ename": "streak",
+  "commit": "deb209280c77f135fc2f2544c35220160c516f72",
+  "sha256": "0941kfch25qn2579zjbcrhp6s92p3sh447hzswa53w8yz95hgjy5",
+  "fetcher": "github",
+  "repo": "fosskers/streak",
+  "unstable": {
+   "version": [
+    20210901,
+    1646
+   ],
+   "commit": "ac05a0d74ceaccff15f1f7128fbb976be53db549",
+   "sha256": "0wffyf382d2mgs4asfbljvlzz3sr1mrs0analkj1ywqblv0z8xhh"
+  }
+ },
  {
   "ename": "streamlink",
-  "commit": "e6674aefa0082fc5754c888538e447037f3618f8",
-  "sha256": "17r4dkpap72yz62nk9pr3l48qgpm5hidffmdfnbx7bwl07wzk6cb",
+  "commit": "9d776fb6dfb17d55235b6d7fefed894756fde794",
+  "sha256": "1zz05mhp48i3q3ai0925b7sbrriyfqrr73bngiargydx3753kizv",
   "fetcher": "github",
-  "repo": "benediktbroich/streamlink",
+  "repo": "BenediktBroich/streamlink",
   "unstable": {
    "version": [
     20210811,
@@ -101251,14 +101341,26 @@
   "url": "https://git.sr.ht/~amk/subsonic.el",
   "unstable": {
    "version": [
-    20210808,
-    1328
+    20210902,
+    2047
    ],
    "deps": [
     "transient"
    ],
-   "commit": "42c2e0b5b81c78741c069c8cfdb9e5d494157dc8",
-   "sha256": "08q6sccdkad4y3vv9h8bxkdn66dc4b2wxzhf7z87i70v7bw1xnwa"
+   "commit": "5740a2b96c827c499f3ac506f98ec5f9ed31ea37",
+   "sha256": "0qr96a86zj6kipix6p831hj0nkcyj3kvaggyy2zsmvhx7wjavadf"
+  },
+  "stable": {
+   "version": [
+    0,
+    2,
+    0
+   ],
+   "deps": [
+    "transient"
+   ],
+   "commit": "5740a2b96c827c499f3ac506f98ec5f9ed31ea37",
+   "sha256": "0qr96a86zj6kipix6p831hj0nkcyj3kvaggyy2zsmvhx7wjavadf"
   }
  },
  {
@@ -101892,8 +101994,8 @@
    "deps": [
     "ivy"
    ],
-   "commit": "7cdde66c95d5205287e88010bc7a3a978c931db0",
-   "sha256": "0pvgh4krym43vcyiq4bsjl63gg795jlqh6kaa6llsv1awvywfqww"
+   "commit": "6a8e5611f32cf7cc77c2c6974dc2d3a18f32d5a5",
+   "sha256": "0mwrvcnpl7cr8ynhx8ilmlbjqmggxccwa6w8k15j5i640chl19xh"
   },
   "stable": {
    "version": [
@@ -102153,14 +102255,14 @@
   "repo": "wolray/symbol-overlay",
   "unstable": {
    "version": [
-    20210422,
-    2110
+    20210906,
+    614
    ],
    "deps": [
     "seq"
    ],
-   "commit": "4231a36e39b7393d639e9cdef19f311d780deeab",
-   "sha256": "0q2x39s3g5kmjf5q47qpqcnzdscnj112dfd7qqb2z0iq0sh2nbrd"
+   "commit": "8629a4ddbe95d42c39ce817d724877deb1984ba1",
+   "sha256": "1g8zi7qky5vfrl2c2wvdcr0mrm8xkkxl3cbhrkh95bhq1vypz5p8"
   },
   "stable": {
    "version": [
@@ -102223,8 +102325,8 @@
   "repo": "countvajhula/symex.el",
   "unstable": {
    "version": [
-    20210820,
-    2202
+    20210829,
+    2036
    ],
    "deps": [
     "evil",
@@ -102236,8 +102338,8 @@
     "seq",
     "undo-tree"
    ],
-   "commit": "4561214b453e551253e9a273ef57c84c12c7cd8b",
-   "sha256": "1adzvdp54l1d6awcbfrbqx41kh40lqk5009h1gpj315l3zq3vhpx"
+   "commit": "cd80cfbff832b64de65fc4ecb50a53956dac760f",
+   "sha256": "1nh6fncm46lml9df9vlj3s21qxai43fgsvl3b8mzr7rp3c0f40l5"
   },
   "stable": {
    "version": [
@@ -102470,16 +102572,16 @@
   "repo": "vapniks/syslog-mode",
   "unstable": {
    "version": [
-    20210825,
-    116
+    20210906,
+    1438
    ],
    "deps": [
     "hide-lines",
     "hsluv",
     "ov"
    ],
-   "commit": "7773a8488db88424e5e86cf4268c9bbe0b94085a",
-   "sha256": "0cph14cc3dzv3dp8aq6ifs3m92rq8jr4b2rpdjgc8pbcjrs9hvyb"
+   "commit": "f0d25da654d0666c6084fcb0d075326e13ec06c0",
+   "sha256": "1baa9n85vq77xha89j09n32zmwppgrwxg3z30vrbbjqaiwlb6nr3"
   },
   "stable": {
    "version": [
@@ -102912,8 +103014,8 @@
     20210415,
     1322
    ],
-   "commit": "daf9920a8ecb230045f4b07834b3a6f45676f1ce",
-   "sha256": "0lh90x5hqxm3pyqiy4qb10nxs5ga7w4hc7k6xkax41yhi41bgd58"
+   "commit": "5eacb6c1c879038c4448c10b3df9a73d95a48fc3",
+   "sha256": "0k7y7lxdgj73mmrs228l7m9b9fdzjjw8knqzwhkvqb5bb93ii6fm"
   },
   "stable": {
    "version": [
@@ -103100,15 +103202,15 @@
   "repo": "zevlg/telega.el",
   "unstable": {
    "version": [
-    20210825,
-    2144
+    20210903,
+    2313
    ],
    "deps": [
     "rainbow-identifiers",
     "visual-fill-column"
    ],
-   "commit": "08d652fd85fdb799e5b68caddc64bbbdcb08205b",
-   "sha256": "1f5vhxw34qbgxc99zz7m3lml18xw59qdrgdfmxa79nxfrqczabcd"
+   "commit": "5450160db7ab7661ec2519d53bb26429ea90a1fe",
+   "sha256": "1yzqlnw1vmbk2dn790ljirp253k4h5j12r0pm2zpp4iachl1z2kw"
   },
   "stable": {
    "version": [
@@ -103239,11 +103341,11 @@
   "repo": "clarete/templatel",
   "unstable": {
    "version": [
-    20210802,
-    249
+    20210902,
+    228
    ],
-   "commit": "23c9bce8c1e3866e7cdbe9a69777648e13707357",
-   "sha256": "0rn8d0zn3dlqfvr5m5v687bw96mnv02v6ngq5jvljgykyawh3h58"
+   "commit": "e1ccb88cdc4b482b078276960f810b82ba3b7847",
+   "sha256": "0wy53y7p6i0m9az0ca4zqrqfq40cgn202pilsawdy8rlpj9y619p"
   },
   "stable": {
    "version": [
@@ -104048,14 +104150,14 @@
   "repo": "myTerminal/theme-looper",
   "unstable": {
    "version": [
-    20210727,
-    249
+    20210827,
+    424
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "32ca76dfa8100a2069ca735e28e19ae87c74f956",
-   "sha256": "184n2r33d99wmzrnscpl0rqqivmvm17k60gfbrw5yjppq5fl55m3"
+   "commit": "e6e8efd740df0b68db89805ba72492818dba61ab",
+   "sha256": "1cy1s9iyv2c4c2kld42aricar4s5d0irdhsqb8rsbbriif50vpvd"
   },
   "stable": {
    "version": [
@@ -104191,18 +104293,18 @@
     20200212,
     1903
    ],
-   "commit": "876f7c33782aaac147e88d9063fd286f7a8a46e1",
-   "sha256": "1b2kfqkr9ss9lb5133zpp8sz9w7c77mydv1lvb56fi03lms94a5r"
+   "commit": "3569010b61baefb4324d4b28f1ae60799283a4b5",
+   "sha256": "10y5h8qfcbgxnihnm61ab9xs74128jni5gha9k3m7afa5wg8j84b"
   },
   "stable": {
    "version": [
     2021,
     8,
-    23,
+    30,
     0
    ],
-   "commit": "a70658fff6a7cc01e323dd7a4a5b7305906796cc",
-   "sha256": "04r195apvbp4b0nk4j45pxhyl5dl6hr7x35zji548v0q8dgiv5lm"
+   "commit": "9dabbd58640cfe95ddb7f30d497693f4ba6d9f01",
+   "sha256": "0mw7vhs78m0zk7mz8icd6zr4bzsjn82jcdgrb13bw76xw6i88161"
   }
  },
  {
@@ -104258,8 +104360,8 @@
    "deps": [
     "haskell-mode"
    ],
-   "commit": "7142775c2039cae4cde9bdd6f68b3e0cbae2de9d",
-   "sha256": "02913lhc08kwx4m0x6hm40bg1yym449y160bndmpfv4n19d92z44"
+   "commit": "638a1079a0ba8cd757bc74f99a58d5724b3314f5",
+   "sha256": "1ki0i9f1fvvhkac1ivd7smg5c3vnbdrfyxr6v9q4fms4mczj4jc9"
   },
   "stable": {
    "version": [
@@ -104507,11 +104609,11 @@
   "repo": "aimebertrand/timu-spacegrey-theme",
   "unstable": {
    "version": [
-    20210819,
+    20210828,
     2241
    ],
-   "commit": "facb4da1a2ee333a3c66f56009c8dec8e9652dab",
-   "sha256": "0wpam6kjg53j00g4k4ar0zhf0v0nbpp00klk0cbpv06yr4lvswpc"
+   "commit": "07fa0c6287612693a4d9b571d6a9a72e498e41c2",
+   "sha256": "0fswhfn0qjpb94dlbl3rivgkbz3vdly4hk5hgl017zgj3nfb06vn"
   },
   "stable": {
    "version": [
@@ -104717,16 +104819,16 @@
   "repo": "abrochard/emacs-todoist",
   "unstable": {
    "version": [
-    20200517,
-    1825
+    20210905,
+    2024
    ],
    "deps": [
     "dash",
     "org",
     "transient"
    ],
-   "commit": "b3f003603111b7e31b94c354cf4c83c8208c01c3",
-   "sha256": "0srk3chc45fl6zjwymzqwmxm22w9pcjxg7968c7fkvbqr21wk6p7"
+   "commit": "cd934e50d6a226c8718957877aedc4d2d947ac59",
+   "sha256": "12v9alrkvzwihkldn2wbn3xc3yc408kmp155j9pn9vjy53fypvg1"
   }
  },
  {
@@ -104930,6 +105032,21 @@
    "sha256": "05pg1qddsl0m4r73smrxpcvyiwa18d9jl6i8nfanlydwmmjqblb9"
   }
  },
+ {
+  "ename": "topsy",
+  "commit": "89d455ee48c4567e098bb733396fa2729bec58c6",
+  "sha256": "0nxgfixly4rnvn83kz8lgc7pjdvzhm0px2w711zkx9rp55d5g86z",
+  "fetcher": "github",
+  "repo": "alphapapa/topsy.el",
+  "unstable": {
+   "version": [
+    20210831,
+    133
+   ],
+   "commit": "8ae0976dfdbe4461c33ed44cf1dedc2c903b0bb0",
+   "sha256": "032i1prl2v5w4l37zjlqam7063s56nk61nj5l3ypmxp98yz9nrq8"
+  }
+ },
  {
   "ename": "tornado-template-mode",
   "commit": "f329baae028fd17618824128f312a49aa0a0807e",
@@ -105511,14 +105628,14 @@
   "repo": "emacs-tree-sitter/elisp-tree-sitter",
   "unstable": {
    "version": [
-    20210811,
-    1609
+    20210904,
+    216
    ],
    "deps": [
     "tsc"
    ],
-   "commit": "a0f259c024fa15587d225e1d5440d71109d7e3f3",
-   "sha256": "1x2p7x7f71kxvayvlg418vr6pa36044fla58saknb9p651hy9rjh"
+   "commit": "dbab35d5fc2fd5cb6ba08f31478446706e65282f",
+   "sha256": "0jv31399968ig4yys4jvkjzpkj1kszskil9aiba6hc0p6sips91f"
   },
   "stable": {
    "version": [
@@ -105572,14 +105689,14 @@
   "repo": "emacs-tree-sitter/tree-sitter-langs",
   "unstable": {
    "version": [
-    20210825,
-    1205
+    20210831,
+    1555
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "81adcdc06a9700ecf9659171da275b1c9dcfdfb6",
-   "sha256": "0k067rkzdnxs5h5yf5l7pppbnwc0x6c41d97kygi1z03124s77s6"
+   "commit": "ef42920bb573b40e64b35e43968dac355f87e959",
+   "sha256": "03257nqxz11g4qivmq2h7gs98ssrmpvdyaghrfxpaizagbk7clmd"
   },
   "stable": {
    "version": [
@@ -105638,8 +105755,8 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20210823,
-    1524
+    20210906,
+    1653
    ],
    "deps": [
     "ace-window",
@@ -105651,8 +105768,8 @@
     "pfuture",
     "s"
    ],
-   "commit": "f30a2151aec195026bd55affc05259b629fd9006",
-   "sha256": "0qndkwfnqjdkddhrs0gzn9rg2a7fwwrrnya0iz2hjvxpmcdxr37c"
+   "commit": "90088cee342fe3418b4b6435094e51ff78f37efc",
+   "sha256": "09h9ryxb840nbw6ph8wiak4ila5h5whm5sh1fj56fzh164vp7ih4"
   },
   "stable": {
    "version": [
@@ -105688,8 +105805,8 @@
     "all-the-icons",
     "treemacs"
    ],
-   "commit": "f30a2151aec195026bd55affc05259b629fd9006",
-   "sha256": "0qndkwfnqjdkddhrs0gzn9rg2a7fwwrrnya0iz2hjvxpmcdxr37c"
+   "commit": "90088cee342fe3418b4b6435094e51ff78f37efc",
+   "sha256": "09h9ryxb840nbw6ph8wiak4ila5h5whm5sh1fj56fzh164vp7ih4"
   }
  },
  {
@@ -105707,8 +105824,8 @@
     "evil",
     "treemacs"
    ],
-   "commit": "f30a2151aec195026bd55affc05259b629fd9006",
-   "sha256": "0qndkwfnqjdkddhrs0gzn9rg2a7fwwrrnya0iz2hjvxpmcdxr37c"
+   "commit": "90088cee342fe3418b4b6435094e51ff78f37efc",
+   "sha256": "09h9ryxb840nbw6ph8wiak4ila5h5whm5sh1fj56fzh164vp7ih4"
   },
   "stable": {
    "version": [
@@ -105737,8 +105854,8 @@
    "deps": [
     "treemacs"
    ],
-   "commit": "f30a2151aec195026bd55affc05259b629fd9006",
-   "sha256": "0qndkwfnqjdkddhrs0gzn9rg2a7fwwrrnya0iz2hjvxpmcdxr37c"
+   "commit": "90088cee342fe3418b4b6435094e51ff78f37efc",
+   "sha256": "09h9ryxb840nbw6ph8wiak4ila5h5whm5sh1fj56fzh164vp7ih4"
   },
   "stable": {
    "version": [
@@ -105761,16 +105878,16 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20210107,
-    1251
+    20210906,
+    1653
    ],
    "deps": [
     "magit",
     "pfuture",
     "treemacs"
    ],
-   "commit": "f30a2151aec195026bd55affc05259b629fd9006",
-   "sha256": "0qndkwfnqjdkddhrs0gzn9rg2a7fwwrrnya0iz2hjvxpmcdxr37c"
+   "commit": "90088cee342fe3418b4b6435094e51ff78f37efc",
+   "sha256": "09h9ryxb840nbw6ph8wiak4ila5h5whm5sh1fj56fzh164vp7ih4"
   },
   "stable": {
    "version": [
@@ -105802,8 +105919,8 @@
     "persp-mode",
     "treemacs"
    ],
-   "commit": "f30a2151aec195026bd55affc05259b629fd9006",
-   "sha256": "0qndkwfnqjdkddhrs0gzn9rg2a7fwwrrnya0iz2hjvxpmcdxr37c"
+   "commit": "90088cee342fe3418b4b6435094e51ff78f37efc",
+   "sha256": "09h9ryxb840nbw6ph8wiak4ila5h5whm5sh1fj56fzh164vp7ih4"
   },
   "stable": {
    "version": [
@@ -105835,8 +105952,8 @@
     "perspective",
     "treemacs"
    ],
-   "commit": "f30a2151aec195026bd55affc05259b629fd9006",
-   "sha256": "0qndkwfnqjdkddhrs0gzn9rg2a7fwwrrnya0iz2hjvxpmcdxr37c"
+   "commit": "90088cee342fe3418b4b6435094e51ff78f37efc",
+   "sha256": "09h9ryxb840nbw6ph8wiak4ila5h5whm5sh1fj56fzh164vp7ih4"
   }
  },
  {
@@ -105854,8 +105971,8 @@
     "projectile",
     "treemacs"
    ],
-   "commit": "f30a2151aec195026bd55affc05259b629fd9006",
-   "sha256": "0qndkwfnqjdkddhrs0gzn9rg2a7fwwrrnya0iz2hjvxpmcdxr37c"
+   "commit": "90088cee342fe3418b4b6435094e51ff78f37efc",
+   "sha256": "09h9ryxb840nbw6ph8wiak4ila5h5whm5sh1fj56fzh164vp7ih4"
   },
   "stable": {
    "version": [
@@ -106113,8 +106230,8 @@
     20210825,
     1402
    ],
-   "commit": "a0f259c024fa15587d225e1d5440d71109d7e3f3",
-   "sha256": "1x2p7x7f71kxvayvlg418vr6pa36044fla58saknb9p651hy9rjh"
+   "commit": "dbab35d5fc2fd5cb6ba08f31478446706e65282f",
+   "sha256": "0jv31399968ig4yys4jvkjzpkj1kszskil9aiba6hc0p6sips91f"
   },
   "stable": {
    "version": [
@@ -106193,14 +106310,14 @@
   "repo": "ocaml/tuareg",
   "unstable": {
    "version": [
-    20210825,
-    1946
+    20210904,
+    917
    ],
    "deps": [
     "caml"
    ],
-   "commit": "d2b38f0249e3db467e9708985571f06ae191edbb",
-   "sha256": "1gaind3zfj1adl6dhk5yrx2fajqhxb8ch38vk66077s81qqzzw7k"
+   "commit": "eb0bff8d7bdf229322aa28ff0a8f44ba5e162202",
+   "sha256": "1y2dpc2hndqwk8gc6lp6f1c4px3kak514hk120sjxpb3133g3ivf"
   },
   "stable": {
    "version": [
@@ -106457,19 +106574,19 @@
   "repo": "emacs-typescript/typescript.el",
   "unstable": {
    "version": [
-    20201002,
-    1109
+    20210830,
+    1858
    ],
-   "commit": "b369d7d2518fa11760ac3908a383405350cd51d2",
-   "sha256": "186bpvqxx87kp3857mq0mzn1ddsvzmpijix810k6bdz8522x7zdw"
+   "commit": "2a58631230fe2d176352af262a0efdecc21f90ac",
+   "sha256": "0fjgw71sgyrygzk9s6hfrqky06lqfwzz75bjxkxhb7yl5mdj8ccv"
   },
   "stable": {
    "version": [
     0,
-    3
+    4
    ],
-   "commit": "7a5c74d88e3c5513cc4431a837003736f905a75e",
-   "sha256": "002f1xfhq43fjaqliwrgxspryfahpa82va5dw3p8kwil2xwvc6mh"
+   "commit": "b369d7d2518fa11760ac3908a383405350cd51d2",
+   "sha256": "186bpvqxx87kp3857mq0mzn1ddsvzmpijix810k6bdz8522x7zdw"
   }
  },
  {
@@ -109336,11 +109453,11 @@
   "repo": "akermu/emacs-libvterm",
   "unstable": {
    "version": [
-    20210824,
-    1453
+    20210905,
+    903
    ],
-   "commit": "9e5a208d8871293a23a2734591fac97a584a41c2",
-   "sha256": "13r9zxivgml610d0hk9cagpyv982596knad6jwq48cpncckwxrvl"
+   "commit": "db9f47f62391e9ac02fff6f0c63528bd8e5658de",
+   "sha256": "19fvxyqcrhim6p06krsh4zaqkl49vcdpkd6i9xqldsmm4lzmcqj8"
   }
  },
  {
@@ -109351,14 +109468,14 @@
   "repo": "jixiuf/vterm-toggle",
   "unstable": {
    "version": [
-    20210629,
-    927
+    20210902,
+    828
    ],
    "deps": [
     "vterm"
    ],
-   "commit": "2258eb19e8bde75f79505c4306f3476bcedce56c",
-   "sha256": "0k5hmn2wnag6hirnk2ch3xviymbxha5pcb3p1j1lj2likbhwizw8"
+   "commit": "ea0bfeaa200d9ed02b51bbbd83222657b02637e7",
+   "sha256": "0bwgzpf2wyzdj9smwys06zx4yha72pw50wzdh4zld45ph40pb6qw"
   }
  },
  {
@@ -109572,11 +109689,11 @@
   "repo": "emacs-w3m/emacs-w3m",
   "unstable": {
    "version": [
-    20210817,
-    327
+    20210906,
+    347
    ],
-   "commit": "d7166799bd93cf90f77cb9e4c59cb691bb3a1b8c",
-   "sha256": "1ins9lykfycv5nrm4lz66cfm2ny6mc338pblyw6jbxmnx7q300xv"
+   "commit": "ef34cf7f806a726a53fcffa183280a325defbc54",
+   "sha256": "0mga7i1n0s4m2iqqyw7lg0qcdhcfvvfrg3rwqgds3ssmvf096lz6"
   }
  },
  {
@@ -109664,11 +109781,11 @@
   "repo": "darkstego/wakib-keys",
   "unstable": {
    "version": [
-    20201001,
-    1448
+    20210903,
+    1619
    ],
-   "commit": "b803fcaef31539e070a08202b9039bbeb29e8f66",
-   "sha256": "1bjl9h8p63334dxbbcdz6rmmskslrlbbvakhklzica9al7gr92w5"
+   "commit": "8fa54f3cf7921e961e46d20e1afc51eec8286003",
+   "sha256": "196y13zjbp4j1fjsgcaqri9bplzj5445g8i8l4plv4ff9nkyyc2p"
   }
  },
  {
@@ -110043,11 +110160,11 @@
   "repo": "fxbois/web-mode",
   "unstable": {
    "version": [
-    20210131,
-    1758
+    20210902,
+    1615
    ],
-   "commit": "8ef47935d638902ba35a557cae5edd6ab6ab1346",
-   "sha256": "1csskh7wyyjjpn81if2ss29vaz8vqzszb9yg99ffkgkyx2fr57y1"
+   "commit": "61f057a6baeba6b3595e412ba79b3080dca17dcc",
+   "sha256": "0qmsczsx867h97yqifn9rv5d3gsy7mgwjl9radbf63wfdd89zgcb"
   },
   "stable": {
    "version": [
@@ -110220,14 +110337,14 @@
   "repo": "emacs-love/weblorg",
   "unstable": {
    "version": [
-    20210822,
-    1937
+    20210906,
+    1254
    ],
    "deps": [
     "templatel"
    ],
-   "commit": "cc095820669c7c2e77b06a86a887ecec70ae4853",
-   "sha256": "0ma5shksdha84yf18ay7a6ss4aacjh94827a5wmyv9bc5za5yvq1"
+   "commit": "e49a901223b9f5db390adf01e3928f134aa66f25",
+   "sha256": "1h1k54p5sfd5bxqg40w62nprii28g0pjkfy0ayf0vyxsyhdj6d9y"
   },
   "stable": {
    "version": [
@@ -111653,8 +111770,8 @@
   "repo": "abo-abo/worf",
   "unstable": {
    "version": [
-    20210809,
-    1409
+    20210826,
+    1000
    ],
    "deps": [
     "ace-link",
@@ -111662,8 +111779,8 @@
     "swiper",
     "zoutline"
    ],
-   "commit": "e31759db6aae8a951c0843a4c855bccb626348c4",
-   "sha256": "1aziil5gmiyk0qb89ydc7h72zdyr2n71z3ybrqji9ypx3vrrdwdx"
+   "commit": "aab516cd0cae65796cce89b29691e95d18bec3ef",
+   "sha256": "1kiy00r01h05p5i2g0z5kv9dhk3hcbfhjc3gibcx7bspsjsnmn7q"
   },
   "stable": {
    "version": [
@@ -112082,11 +112199,11 @@
   "repo": "xahlee/xah-css-mode",
   "unstable": {
    "version": [
-    20210824,
-    120
+    20210905,
+    1756
    ],
-   "commit": "20737b65529ca185db663e709cca412e8d03cb1e",
-   "sha256": "0621vah5xm5zz6mhlgjlbqiccpbq4nssckm3wyqmw30mk2zr29mb"
+   "commit": "b1316dbf6b8b381a6d9149e1b09c645b748cab78",
+   "sha256": "1jwgw5s1midak6f15d7azvqa48nljmdbn36sjcm39xfq55m9rfj6"
   }
  },
  {
@@ -112097,11 +112214,11 @@
   "repo": "xahlee/xah-elisp-mode",
   "unstable": {
    "version": [
-    20210824,
-    730
+    20210904,
+    716
    ],
-   "commit": "4bd7858dadff5c5320f169ebabde379e29bb7559",
-   "sha256": "0ygqzyc398asczryyr4qz5sljzz0a4l87l1vys32vv49g4z1szih"
+   "commit": "2c39feb58415d5163e821bf83d0fa2b6d1a235c6",
+   "sha256": "062mxc8zbhjing13anx3hd4wnj0702r6ppwbj6glbrvvrjx44ly8"
   }
  },
  {
@@ -112112,11 +112229,11 @@
   "repo": "xahlee/xah-find",
   "unstable": {
    "version": [
-    20210815,
-    201
+    20210902,
+    518
    ],
-   "commit": "88e390e1f7ccee30cd4d5ac112acdf9b4c72780d",
-   "sha256": "1rhivz291580s0wn0syqhhaqdv7p3df0a7vk8zmx6485nm1hy4mh"
+   "commit": "a4cb60fb893b62d39ebeb79e5c322d1192c7cf4b",
+   "sha256": "051m6697fxkff7jh8nhzxl9dh6vjw75ndgfz1cf743i79gdgj8nk"
   }
  },
  {
@@ -112127,11 +112244,11 @@
   "repo": "xahlee/xah-fly-keys",
   "unstable": {
    "version": [
-    20210823,
-    302
+    20210828,
+    1914
    ],
-   "commit": "c5a510db6aa15de78c809490571a5b2e9d765202",
-   "sha256": "05xzhrbn3y0wkan6cpk290cvb5gn4gdjkh64s0q466hbybm4lnj5"
+   "commit": "0258ce1969ea4766a2b1a89d3c091cc96ea7ae16",
+   "sha256": "1vfnx4p2361pzr3lf4bj09xqbp93g1s7a7fjmgfz4f7agaph77zj"
   }
  },
  {
@@ -112142,11 +112259,11 @@
   "repo": "xahlee/xah-get-thing-or-selection",
   "unstable": {
    "version": [
-    20210813,
-    834
+    20210828,
+    1913
    ],
-   "commit": "ba818dc7fd90b49b780709be5266733ede86a556",
-   "sha256": "15bjib9n7qakdc70x4xdjaw1q1rm9yz8k55l24mfm848fz62bq30"
+   "commit": "849683fa055afc982af4811f89998281ffe99315",
+   "sha256": "0zcjb8glb28q1vskyp4mwqpysx1nphyciw8jszfhxqgsbr7nq3fv"
   }
  },
  {
@@ -112157,11 +112274,11 @@
   "repo": "xahlee/lookup-word-on-internet",
   "unstable": {
    "version": [
-    20210801,
-    102
+    20210902,
+    519
    ],
-   "commit": "d69eb2b66eff70ef311967bf774195bf3331cfff",
-   "sha256": "12ssjraw8ymphkiyvzpnmh90k9m2sskvklkjcl2ni7qmjc5774v7"
+   "commit": "a8ef9b5597ab176015c185a9da435b2d5e5d5b71",
+   "sha256": "0hsy7y1vdc8warh4h0yanckm5b0jh6kpmwhyh035j7xvkg6lzf4w"
   }
  },
  {
@@ -112172,11 +112289,11 @@
   "repo": "xahlee/xah-math-input",
   "unstable": {
    "version": [
-    20210815,
-    211
+    20210901,
+    207
    ],
-   "commit": "1685bb8652c28a32c6d55fe61bbf4b5cb3f3dcca",
-   "sha256": "11akmsmynrbzadyw502czrvaw0mly06mzlj4zg5adgvy52mpb0ip"
+   "commit": "e7aefa49d6335cac5c08c7aeb4f4837e2706ae9d",
+   "sha256": "0rkrz324l0gr1lm4nbwzlfl5cs8xh6dr2hh00shbkjby9fshy8b1"
   }
  },
  {
@@ -112202,11 +112319,11 @@
   "repo": "xahlee/xah-replace-pairs",
   "unstable": {
    "version": [
-    20210815,
-    207
+    20210906,
+    1001
    ],
-   "commit": "b5e4f9ebc9e17916e736af9935bf4e17032edde9",
-   "sha256": "1dy3y27xyprmxymnm43d7vsmsfhdrr1nbbdpvfflqxs9q6hll2xn"
+   "commit": "2ae97f13ced5a25881c7d7bca1804259403c1f80",
+   "sha256": "0akyld9fpzw5smgqnqsv7cbqpqah262y2cwpka1di4wdmz8sijdb"
   }
  },
  {
@@ -112522,19 +112639,19 @@
   "repo": "ndw/xmlunicode",
   "unstable": {
    "version": [
-    20210717,
-    1246
+    20210829,
+    1631
    ],
-   "commit": "7e4c71c30f0d5214c45d4d4d48b149029ddb6b77",
-   "sha256": "0gc9fg95ihqz7lkn3vxc0qaslbxbj5jkhm2ddh41c3v9ym79mblp"
+   "commit": "6e91a39114ae6ec98b26c9670db916a02c721b1f",
+   "sha256": "07qkp4igbsdxffcm1hlprf0jgvq1mc714q85pbpby5kfir9f2lbd"
   },
   "stable": {
    "version": [
     1,
-    24
+    25
    ],
-   "commit": "7e4c71c30f0d5214c45d4d4d48b149029ddb6b77",
-   "sha256": "0gc9fg95ihqz7lkn3vxc0qaslbxbj5jkhm2ddh41c3v9ym79mblp"
+   "commit": "6e91a39114ae6ec98b26c9670db916a02c721b1f",
+   "sha256": "07qkp4igbsdxffcm1hlprf0jgvq1mc714q85pbpby5kfir9f2lbd"
   }
  },
  {
@@ -113996,6 +114113,36 @@
    "sha256": "0y709x03har1sm30vbja3k3vw4p1nfck5zii7cigl4vg0scpcri6"
   }
  },
+ {
+  "ename": "zettelkasten",
+  "commit": "ed12df24029a4154fe55588f3e8ca0670af3f5f3",
+  "sha256": "07gbkpanzs4rk066gg3nm95mfv3ng1f0si17mv2qax2dfx5k0lzd",
+  "fetcher": "github",
+  "repo": "ymherklotz/emacs-zettelkasten",
+  "unstable": {
+   "version": [
+    20210830,
+    1025
+   ],
+   "deps": [
+    "s"
+   ],
+   "commit": "748e14b5a0dc2200d10b946d0111bd286e2c1c71",
+   "sha256": "1s9nhqbw5jxkqsvy40dd80l5wjw1407vk9qmdfiva8hj0ymcigr6"
+  },
+  "stable": {
+   "version": [
+    0,
+    3,
+    0
+   ],
+   "deps": [
+    "s"
+   ],
+   "commit": "dd4feae2111357d99dcde1919c1d72523cc5b68c",
+   "sha256": "16hqk9hdfmbjmhb6bb0xk6silgx85ji0q1dpncwgida6958rq79r"
+  }
+ },
  {
   "ename": "zetz-mode",
   "commit": "ad2add185cf31a92ca1fcd3a9efcbcdb0aa9e583",
@@ -114036,11 +114183,11 @@
   "repo": "ziglang/zig-mode",
   "unstable": {
    "version": [
-    20210605,
-    513
+    20210831,
+    719
    ],
-   "commit": "acf3ee8bbf6b7e49dbfaa8bc82a4c1b9b1f2b531",
-   "sha256": "0wc65hr9y1yvyb5ywswiwhk8jjxswzd0qzr92b7pkfwghmf0z1yp"
+   "commit": "aba01b6199b7697692e5e9217f602477dd5ebd9b",
+   "sha256": "1qlvsm4736wr3gw54jvjq3yilf3d7564yydhid4ka1wswvl3sbq3"
   }
  },
  {
@@ -114458,11 +114605,11 @@
   "repo": "abo-abo/zoutline",
   "unstable": {
    "version": [
-    20190520,
-    1819
+    20210901,
+    1100
    ],
-   "commit": "63756846f8540b6faf89d885438186e4fe1c7d8a",
-   "sha256": "1w0zh6vs7klgivq5r030a82mcfg1zwic4x3fimyiqyg5n8p67hyx"
+   "commit": "3c0b5072a2f19a35d92dde6377ae7c1ac0d3bfe7",
+   "sha256": "0ickivsq8zn0b50mqfa94c63id3fki94wd1w9br84dbd6kjiy1s7"
   },
   "stable": {
    "version": [
