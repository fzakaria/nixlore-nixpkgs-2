From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] melpa-packages 2021-08-25
Date: Thu, 26 Aug 2021 02:23:31 +0000
Message-ID: <135734.patch.5f951eca648e@nixpkgs.nixlore.dev>
In-Reply-To: <135734@nixpkgs.nixlore.dev>
References: <135734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135734/commits/5f951eca648e2b6187839997a117a4a35646b4dd
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/recipes-archive-melpa.json | 3842 ++++++++++-------
 1 file changed, 2189 insertions(+), 1653 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index 3d5880c039ee..2d2044ded8d4 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -1044,8 +1044,8 @@
     "auto-complete",
     "yasnippet"
    ],
-   "commit": "8a0dc9888de87ea3aace06628bff52ed32f3ca2b",
-   "sha256": "1xcsm72by6jiqr9y9fyk70nshsj5dj494faz9734m67fmxq45pfj"
+   "commit": "e29075f810af73f6bf7803eebf15d96bffee7154",
+   "sha256": "08vfdp7q6x5fk2nn5dl884cyysxrl2gw8f16g7wqvf7v24jmx71d"
   },
   "stable": {
    "version": [
@@ -1070,8 +1070,8 @@
   "repo": "xcwen/ac-php",
   "unstable": {
    "version": [
-    20210617,
-    949
+    20210820,
+    1000
    ],
    "deps": [
     "dash",
@@ -1081,8 +1081,8 @@
     "s",
     "xcscope"
    ],
-   "commit": "8a0dc9888de87ea3aace06628bff52ed32f3ca2b",
-   "sha256": "1xcsm72by6jiqr9y9fyk70nshsj5dj494faz9734m67fmxq45pfj"
+   "commit": "e29075f810af73f6bf7803eebf15d96bffee7154",
+   "sha256": "08vfdp7q6x5fk2nn5dl884cyysxrl2gw8f16g7wqvf7v24jmx71d"
   },
   "stable": {
    "version": [
@@ -1489,15 +1489,15 @@
   "repo": "cute-jumper/ace-pinyin",
   "unstable": {
    "version": [
-    20190917,
-    318
+    20210806,
+    316
    ],
    "deps": [
     "avy",
     "pinyinlib"
    ],
-   "commit": "8b2e9335b02486730ea4ceee790130cc5328f9ea",
-   "sha256": "1p2h4bva0v8yad075is1zkhn69x78ddwa8ncdfm0zzysddw5w8bq"
+   "commit": "4dc565807a9b74ba637122f746d1614c60f92af8",
+   "sha256": "1q1s2xwa4wb0h3r255j9wy37yzim6fa1kl42gnxlg5zwgcb2la9w"
   },
   "stable": {
    "version": [
@@ -1528,8 +1528,8 @@
    "deps": [
     "avy-menu"
    ],
-   "commit": "594a305704be8ca0ef79a12b787bdb59bc6077c0",
-   "sha256": "1ykpb4l29iw5bxmip9cn6irgiak2hwb79kg1k5m32wc9p6b4kbjf"
+   "commit": "bc3524eaa28b21725287b59b903c03624cbd5316",
+   "sha256": "1d5mkkdd67kkas7vl2dc98lm2dlgx10mb35zfdnz2rzcygi5brs7"
   },
   "stable": {
    "version": [
@@ -1878,14 +1878,25 @@
   "repo": "minad/affe",
   "unstable": {
    "version": [
-    20210603,
-    1139
+    20210812,
+    1934
    ],
    "deps": [
     "consult"
    ],
-   "commit": "dee51350e1d7d3cfbfb12069dea9246454a3df31",
-   "sha256": "1dpzwwbkwxmkh430hk3w9p6z1rwns5znzbar071h95gi7phyhm2x"
+   "commit": "cc63708913fc5d16073bcb96f483c2e207151032",
+   "sha256": "10764rcakd5v9x2xz0cbv8wnvd1b5m9cwjb75gvbgnhfaxqnxb8n"
+  },
+  "stable": {
+   "version": [
+    0,
+    2
+   ],
+   "deps": [
+    "consult"
+   ],
+   "commit": "be08c4ec49681474cbebaf0957568f27e42c4b3c",
+   "sha256": "0lpqpy33bmsh84ib1i278sr8ldn8y9ydqdikch1xi56via4ic2x2"
   }
  },
  {
@@ -1944,15 +1955,15 @@
   "repo": "agda/agda",
   "unstable": {
    "version": [
-    20210619,
-    545
+    20210809,
+    721
    ],
    "deps": [
     "annotation",
     "eri"
    ],
-   "commit": "c1c20b8d29838b4e0708b768d98e2edce933d15d",
-   "sha256": "1rscm80nrgr1c00vcp683rvc42wdll08jc3s2srvaxw3iadd03ln"
+   "commit": "2bab72d99ae3330cbf3a94450a647158838a1d1b",
+   "sha256": "1xb1rawj2hl12xmpn9xk2zw69wpvx2ssd3wj4k32dhgi2vcg2rck"
   },
   "stable": {
    "version": [
@@ -2182,16 +2193,16 @@
   "fetcher": "github",
   "repo": "alan-platform/AlanForEmacs",
   "unstable": {
-  "version": [
-    20210728,
-    1427
+   "version": [
+    20210802,
+    1950
    ],
    "deps": [
     "flycheck",
     "s"
    ],
-   "commit": "6e2005441af34fe54872c00ed793f6084f25c3f8",
-   "sha256": "0fqbjklfglgiy838j37p0v0rcvzj48vps8zsn0bmnabnd5vsrc3b"
+   "commit": "9e66137860d05e9c8e1d70a087bfd9cb5ca5ec07",
+   "sha256": "1xnb2n77bj3ynrgrl13pwdjbbka9s6gwdskz99cjdky2m7z1xh0z"
   },
   "stable": {
    "version": [
@@ -2327,26 +2338,26 @@
   "repo": "cpitclaudel/alectryon",
   "unstable": {
    "version": [
-    20210722,
-    1554
+    20210817,
+    49
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "8089607dc118827e832d4bd524b3c0f0f56e8cdd",
-   "sha256": "1im0k28skb9skxxfkh279j91xjfc4c7qnmwc8l6sgazhglj5rqs6"
+   "commit": "95a31c4232e71047a64956976622969df9226381",
+   "sha256": "09rhs337cnb24blf9qcxc3hgg8s9h4rsyiwpnkqd2by4kkhdyign"
   },
   "stable": {
    "version": [
     1,
-    2,
+    3,
     1
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "7b7041fd58c2b1893e4b65b18045880ecc7a1c73",
-   "sha256": "1lvhzi6fxnmpcr7xac6ri3904cqbp016ivziih3nfchdzznmzljj"
+   "commit": "ef9b4d4653c95388b9e0b242bc24fea9922cfcbb",
+   "sha256": "0w6p5qy3cdlngrn1nv79gbgv97idkpxmw47xfcw8fn615wa5j9q4"
   }
  },
  {
@@ -2441,11 +2452,11 @@
   "repo": "domtronn/all-the-icons.el",
   "unstable": {
    "version": [
-    20210728,
-    2330
+    20210817,
+    2252
    ],
-   "commit": "e01eeb40858f971e45c014726a14c75556d8cc8f",
-   "sha256": "0psyfmajz2rsi5asv07514zd7vlwzk42hff4dcbmycyf7s998ifn"
+   "commit": "b43d2b32f6de83c0dc7792a957f64e8444e59beb",
+   "sha256": "066kldj7wz6s1qdvkxifv2zx0wimxncgh11r0pchfrji4b0h6pyh"
   },
   "stable": {
    "version": [
@@ -2457,6 +2468,24 @@
    "sha256": "0lwgvgnqf7vihglm0c5bwsxbl4x7f641289cji5s7jwy2dbsqk7g"
   }
  },
+ {
+  "ename": "all-the-icons-completion",
+  "commit": "966b1292537834b4b3582a2c093ff810c44cbcc6",
+  "sha256": "0wn542h8rymb8g86zn6si5dvars4d9h3kwv1b1w00jl44kxsii8n",
+  "fetcher": "github",
+  "repo": "iyefrat/all-the-icons-completion",
+  "unstable": {
+   "version": [
+    20210728,
+    2119
+   ],
+   "deps": [
+    "all-the-icons"
+   ],
+   "commit": "96500418541b7376cd0b3e4583b9509c0dd92b27",
+   "sha256": "0sn5jxmhdpnnjn8x99vc9m9d31kw9alkkdr0xc345aa0ssjlkf6f"
+  }
+ },
  {
   "ename": "all-the-icons-dired",
   "commit": "26f650e465b22a0afdb77318aebfcfbdb832c9ce",
@@ -2519,8 +2548,8 @@
    "deps": [
     "all-the-icons"
    ],
-   "commit": "c1c0606a793b71c8c1efc3c55dfcc22182214f24",
-   "sha256": "0p0icyj9084q7gm3bjknxgxd6g36sgy3b1kpxlm3fmh93j0v6l32"
+   "commit": "165f1702f6f49f4fc2fb15534ede141102657aef",
+   "sha256": "0k985lg08dml5cpw9piqhwrh27bbxwqgsy4zcj4f40niaallk6fy"
   },
   "stable": {
    "version": [
@@ -2575,28 +2604,28 @@
   "repo": "seagle0128/all-the-icons-ivy-rich",
   "unstable": {
    "version": [
-    20210727,
-    757
+    20210823,
+    1544
    ],
    "deps": [
     "all-the-icons",
     "ivy-rich"
    ],
-   "commit": "2a4baba0343d1e4dcabc29e5ccca596fd032ac90",
-   "sha256": "1fy86vkn5j0v9brkfzfjrwr1zrp792i7pxywlrflahcbxd8v68pp"
+   "commit": "09b887c01aeb33d715a1f8269f45c38594614d93",
+   "sha256": "0l6brqdqqgcijd2jfycy3i2n39bwcq7m12km8hg3kx4bv0zmn00g"
   },
   "stable": {
    "version": [
     1,
     6,
-    2
+    3
    ],
    "deps": [
     "all-the-icons",
     "ivy-rich"
    ],
-   "commit": "07b8c5271719afa6a4c598c2a19f4a096ca6efe8",
-   "sha256": "1blr46w08s9f3wrcarqds09is9akdsq8faghshby5fnk9s5srkq3"
+   "commit": "66824c6468cbe256d7e5012f516f6840b5ab1de9",
+   "sha256": "19i7gnkwa7v6balx1qhd68rl1bxghl2fy442ymcaxl3yykc2hx9d"
   }
  },
  {
@@ -3175,11 +3204,11 @@
   "repo": "bastibe/annotate.el",
   "unstable": {
    "version": [
-    20210620,
-    751
+    20210819,
+    1443
    ],
-   "commit": "9aba6305fef54f32b085a56ce2b843b3d8194ac2",
-   "sha256": "1n2pgvc4fw8r22ck2r3jmkrrh1vlwv1r35ljy5g3b95zjh11w7g4"
+   "commit": "4ae1d4f2a6b6d7e598285c6a43ae1785d44147e5",
+   "sha256": "0i1ldw5iz61p3sp8anihf3a16z56jqgznrwphgf0b1kl0sdsq6lq"
   },
   "stable": {
    "version": [
@@ -3217,8 +3246,8 @@
     20200914,
     644
    ],
-   "commit": "c1c20b8d29838b4e0708b768d98e2edce933d15d",
-   "sha256": "1rscm80nrgr1c00vcp683rvc42wdll08jc3s2srvaxw3iadd03ln"
+   "commit": "2bab72d99ae3330cbf3a94450a647158838a1d1b",
+   "sha256": "1xb1rawj2hl12xmpn9xk2zw69wpvx2ssd3wj4k32dhgi2vcg2rck"
   },
   "stable": {
    "version": [
@@ -3538,11 +3567,11 @@
   "repo": "dieter-wilhelm/apdl-mode",
   "unstable": {
    "version": [
-    20210423,
-    1115
+    20210819,
+    2136
    ],
-   "commit": "5e9de43494cc307a3b43b0eebf774c03670a4582",
-   "sha256": "00lz9mcxcmlgnnbc05b49arxa2fcckjhsxdcqi66v66zn9h8kr13"
+   "commit": "9e80feb61a173d776495f8a36545b966acac21f2",
+   "sha256": "00wihhzn779rqmhb41n1f2wd69cfcqq5z86l5hmcyx7lhn0nykyj"
   },
   "stable": {
    "version": [
@@ -3668,11 +3697,11 @@
   "repo": "emacsorphanage/applescript-mode",
   "unstable": {
    "version": [
-    20210223,
-    1539
+    20210802,
+    1715
    ],
-   "commit": "267a1453f58a6a6577a1d5752c876fdaa2896a6d",
-   "sha256": "0l5nfj5wz9cjpl9906w8q3p6ciwr6imf4nqh8i2s4dzip4n9w6nl"
+   "commit": "00c141bbff46c89a96598b605dee05dd1d89f624",
+   "sha256": "1d3ssyp90k26282p46c91wj1bvqxpvghcsicp14bnh78llwninvc"
   },
   "stable": {
    "version": [
@@ -3714,11 +3743,11 @@
   "repo": "waymondo/apropospriate-theme",
   "unstable": {
    "version": [
-    20210514,
-    1710
+    20210809,
+    1934
    ],
-   "commit": "b17a8ce0686848ffd7c6d20aa66bf2e97b7ce3e5",
-   "sha256": "0lba49k05kvx63yxcc3nqmiy2bbp7cl81zfap346kwgwss9fbgx5"
+   "commit": "e84255cf485004b6b2cb37ce9e0be62fd6512f8b",
+   "sha256": "06rcf08f8qm068ck2mxqbg03vkr0hf5nnsbzpwmn7i6qqw23x6jd"
   },
   "stable": {
    "version": [
@@ -4101,11 +4130,11 @@
   "repo": "jwiegley/emacs-async",
   "unstable": {
    "version": [
-    20210501,
-    1527
+    20210823,
+    528
    ],
-   "commit": "9a8cd0c3d5c120bfa03187c54dba6e33f6e3ca19",
-   "sha256": "1s2gdilaf38m2dg6nm4kcz5n4n455a9127pl4cbz9lg7mp3l2pg5"
+   "commit": "d834cd90fe6f1d87dab86b637d23958241cadac3",
+   "sha256": "00n9w9qh84fp60swcpccimch4lq0rcwqm7aqjym5hqmkc1ncz2bp"
   },
   "stable": {
    "version": [
@@ -4212,11 +4241,11 @@
   "repo": "jcs-elpa/atl-markup",
   "unstable": {
    "version": [
-    20200810,
-    845
+    20210731,
+    609
    ],
-   "commit": "67b67de68f3d878f98c96ea7e340344aed6e6e46",
-   "sha256": "0qg04bn50s2chnwk7krdfkhq6y944fbgbwxs507qgmg4n0iyzkln"
+   "commit": "e586473d49acbb16c092017e3e65bf8798c397dc",
+   "sha256": "0xpbxzv5rc3260bl3d54n7r3r14r1pkvwz48p2nl15hr2fzxaass"
   },
   "stable": {
    "version": [
@@ -4604,14 +4633,14 @@
   "repo": "emacscollective/auto-compile",
   "unstable": {
    "version": [
-    20210728,
-    2054
+    20210820,
+    1353
    ],
    "deps": [
     "packed"
    ],
-   "commit": "504863340fa82cf8aca785ad1f2a541be598c3d6",
-   "sha256": "0d1z6k4gcx9yxvvsi9m3pz0nfbql1f2vs29ccjcdycaxlq04k7ls"
+   "commit": "ff21de70f3523afa2976d1e787e2febefeba2653",
+   "sha256": "1pwj7zc870vxvgbq7vzz924b6a0jhx0fkn0igkgz2piiyic627b6"
   },
   "stable": {
    "version": [
@@ -5116,11 +5145,11 @@
   "repo": "jcs-elpa/auto-rename-tag",
   "unstable": {
    "version": [
-    20210629,
-    1537
+    20210805,
+    1344
    ],
-   "commit": "9511446c4359100d0b6433579e663852bf8f36ef",
-   "sha256": "0gkkgkqvs7sq5s43srzzi8s5xm4pj53x9lifg79cad15a6i9a8sc"
+   "commit": "0967cc8e5aeaf7f6a36793e2d36717fd125647a8",
+   "sha256": "0y1hwwk2rijfpjkagn9c3rfvf350d8nas9g3lqgc7baq9jragizi"
   },
   "stable": {
    "version": [
@@ -5532,8 +5561,8 @@
     "avy",
     "embark"
    ],
-   "commit": "4f969299a4726058fae8773bd9c4fb7c58371c86",
-   "sha256": "1mfhqv66j45mqs90i5jywxw8cv5v1df42s4q5svx9f75jjwrn8l7"
+   "commit": "ca517fdabd182b0b905d0ef0cb380facb6697670",
+   "sha256": "1pb6rarb86x9bl064jqick3d7znl0a7ibx27yx30nivi5plrkb3j"
   },
   "stable": {
    "version": [
@@ -5582,8 +5611,8 @@
    "deps": [
     "avy"
    ],
-   "commit": "2c5e0c08d6cb27c213a8eda5c7033e3ff2aa9661",
-   "sha256": "11sa9a5vh546dpnxmrhxps77c225vkrfqsb6qlsnli2kmp5cxj48"
+   "commit": "18bb320f395b7e412f7e377cf4c46d205d4b4e1a",
+   "sha256": "0p96kxyq1pk9cnwxis80vr6xnklcg2n8gp7pj8z41kz1i2fn960m"
   },
   "stable": {
    "version": [
@@ -5720,8 +5749,8 @@
   "repo": "cniles/axe",
   "unstable": {
    "version": [
-    20201113,
-    2237
+    20210816,
+    1530
    ],
    "deps": [
     "dash",
@@ -5731,8 +5760,8 @@
     "s",
     "xmlgen"
    ],
-   "commit": "f6fb37f6035605755be41d018ca8b70caa2bc75a",
-   "sha256": "10sb1a5r3ip1p7rckc2lzxbc5wv1fa3r10jqrsaz5y218rx3c2j6"
+   "commit": "eb4a5b3b06c3cbed521e2c0e0985941c367f4e74",
+   "sha256": "125bqkakk0k6cs0bmhc46xba3if6zl0k7f8l4d07dbnzdinijc8x"
   }
  },
  {
@@ -6094,11 +6123,11 @@
   "repo": "belak/base16-emacs",
   "unstable": {
    "version": [
-    20210710,
-    1645
+    20210805,
+    1401
    ],
-   "commit": "7f1db3df9bb6f4a3c9f4d3c10b9a6cf231752547",
-   "sha256": "0ycxj4lmmkbpmb8yizys25rdh0zrmw4sbgj19wb6zp2d30xk32qf"
+   "commit": "9836cc26c2f8ed9d809feee2bfd8c082cfdbd033",
+   "sha256": "146fmjkib6d05xyz88yc903w8wla19f0vy3f91yr4qj7ab74frxf"
   },
   "stable": {
    "version": [
@@ -6117,11 +6146,11 @@
   "repo": "szermatt/emacs-bash-completion",
   "unstable": {
    "version": [
-    20210615,
-    1601
+    20210821,
+    1941
    ],
-   "commit": "d9c97b741db389ceb127b0f0180b2087cb24d0ef",
-   "sha256": "15m7gbwq1lmca2rlfb2ik86ibmvjnj58yajbp5d23xn03qqd6x6c"
+   "commit": "c5eaeed156ab906190c662d491269230967104b1",
+   "sha256": "0r221iirqsbz13s76r68i496izbirrvcw8ql3wsh205zmxa3jqg1"
   },
   "stable": {
    "version": [
@@ -6312,11 +6341,11 @@
   "repo": "bazelbuild/emacs-bazel-mode",
   "unstable": {
    "version": [
-    20210715,
-    2325
+    20210804,
+    1431
    ],
-   "commit": "3b0a3a2200cd93497563812d4026c4d67b13e91a",
-   "sha256": "0pgn1j6fpj2qjns2zvzaswk5l65mkd6sxs08l6z0q2926gb7dpx9"
+   "commit": "c4292f69c3bf4faa8393438489a3820c1d52b6ee",
+   "sha256": "0pk8j1vang644rpy8ch126lnxjpj5hz0qyy511q43q5fnx9fi30d"
   }
  },
  {
@@ -7038,14 +7067,15 @@
   "repo": "bdarcus/bibtex-actions",
   "unstable": {
    "version": [
-    20210727,
-    1208
+    20210825,
+    1743
    ],
    "deps": [
-    "bibtex-completion"
+    "bibtex-completion",
+    "parsebib"
    ],
-   "commit": "a2569ef74b40ed6b6459ed1b1b19e12282b426d0",
-   "sha256": "02yvr60ri07igfq8c0v2a0hybqzkvnacqp34jv1y4dhd5igbhfdc"
+   "commit": "f4d9af720d3854ce0e746312061372ae30e2cc97",
+   "sha256": "0lynllvkyy9svi9c5gsqs5vyp0fgyq43a83drf67x0x14lfhdr1a"
   },
   "stable": {
    "version": [
@@ -7965,15 +7995,15 @@
   "repo": "emacscollective/borg",
   "unstable": {
    "version": [
-    20210618,
-    2112
+    20210812,
+    1005
    ],
    "deps": [
     "epkg",
     "magit"
    ],
-   "commit": "6ea061f30065493e206132ff3f7a2d8febb859d0",
-   "sha256": "0m7c512r789pbx2qgzx1zgbr2w4y6ma8l7zhvslji57hzhcvj10y"
+   "commit": "018d5334b4c9af297799f0644e09946a13d55edd",
+   "sha256": "03h5cgsk3wxpw6g946ia0dbzazlbpip93zhirjh7vxcqp4wwyvcf"
   },
   "stable": {
    "version": [
@@ -9699,11 +9729,11 @@
   "repo": "ocaml/caml-mode",
   "unstable": {
    "version": [
-    20190413,
-    1205
+    20210825,
+    649
    ],
-   "commit": "38ebde12d3d529e6ef8078967997d32226e69e82",
-   "sha256": "13gz0s7bnjsnab7wn8mk0zva7756hf68izqp9agd8vqnm0c75nlp"
+   "commit": "3b6913ee6af31139bdee2c236ce2b3a10eabc74b",
+   "sha256": "0gsbhwymr2c3fy6mzrvk70q874r9yxf46vlkyljwp1srw095xi7x"
   },
   "stable": {
    "version": [
@@ -9760,17 +9790,17 @@
     20210707,
     2310
    ],
-   "commit": "c4c70235ebbfc1733789f07f084c2d071679feee",
-   "sha256": "063gfjlay5fdgd19q363np9p5s24hxrwvxbxahkjjfn40mnb6nqi"
+   "commit": "86ae7e69e2d07d5dfe9eac66c2b359d098c682a3",
+   "sha256": "0kvadcjrrj60p3ijbz6f51f2ziapig06zzmkycaahailhf9v1s0b"
   },
   "stable": {
    "version": [
     0,
-    8,
+    9,
     0
    ],
-   "commit": "57a4ca5af5a7f55b768a9d9d6655250bffb1257f",
-   "sha256": "0z7p9687bdvhddgyb6b3j0c3bngynnyvc8z6yp4hhynvrlvsmy5d"
+   "commit": "7f554a89784d3455970fe1edfb9f0044ac570aeb",
+   "sha256": "038i40apywn8sg95kwld4mg9p9m08izcw5xj7mwkmshycmqw65na"
   }
  },
  {
@@ -9811,14 +9841,14 @@
   "repo": "kwrooijen/cargo.el",
   "unstable": {
    "version": [
-    20210615,
-    1543
+    20210813,
+    721
    ],
    "deps": [
     "markdown-mode"
    ],
-   "commit": "1dd9771853b4327ed161232b65520c13ffe3c0c6",
-   "sha256": "12pwlww471s6n4vy367m3z8gscxpapi7q6sz5siyis9vjwz3ql2y"
+   "commit": "794f902bb84437afcc5d677d4a7a996c1f98359b",
+   "sha256": "0df3ldjwrk0kdyv417k1aq4nph749cgip48af56pq7rcffccdyk2"
   },
   "stable": {
    "version": [
@@ -9920,8 +9950,8 @@
   "repo": "cask/cask",
   "unstable": {
    "version": [
-    20210621,
-    1830
+    20210801,
+    1509
    ],
    "deps": [
     "ansi",
@@ -9932,8 +9962,8 @@
     "s",
     "shut-up"
    ],
-   "commit": "9fbc15dfe8b0739082e7bbff65f226dfe74ac9dd",
-   "sha256": "16pc37b6qaaar8gb4b6rzx7bwdj1lamg34a0nlqw6bkp0wzv1d4v"
+   "commit": "09c3851c118d2e850314e7f3b9efa786932a145b",
+   "sha256": "1fdnphlg9ip9cwvl1cxjhvlvgd9hxd5c466r79hrzq81vzn076cg"
   },
   "stable": {
    "version": [
@@ -10112,11 +10142,11 @@
   "repo": "xuchunyang/cc-cedict.el",
   "unstable": {
    "version": [
-    20200705,
-    443
+    20210814,
+    819
    ],
-   "commit": "6bb9481e48b889503626b4e3cb7cfec8d14cbf4b",
-   "sha256": "0nxq8p7hafpl1xq9daf5lcyk8ragdgnwsfxxd2d0rnzmyflgw5wi"
+   "commit": "03fbe7d1589d36f627ef9fe7b86f9fe6f623cbb3",
+   "sha256": "0lp5n3ar1k0scn8xzjylp7mgzf637ibbzai039n72z68nx2drilk"
   }
  },
  {
@@ -10191,11 +10221,11 @@
   "repo": "cdominik/cdlatex",
   "unstable": {
    "version": [
-    20210621,
-    654
+    20210804,
+    452
    ],
-   "commit": "614a8d94f67cdc1eeef8371f7b6b90aef8a78158",
-   "sha256": "1i9la8rh1sgvnk1kwd180x3daaglh3xzlbbfirnjsiqn3yyl9flk"
+   "commit": "f215b70c5cb02bbc43f5a7d5c8e5e3460ff82428",
+   "sha256": "0gf4xjzf3afcg88cvjmxq87pqci8s8y2av4phbh3bgd00myjmhfw"
   },
   "stable": {
    "version": [
@@ -10449,8 +10479,8 @@
     20171115,
     2108
    ],
-   "commit": "d33da533194106a0a30dc4a22f11acbd2846cfba",
-   "sha256": "0q89wmfa4pi2a3vs9qcy27dharxlqpxm9b4lpxbjzii9f08fad0x"
+   "commit": "90bf324af47e6c607a4d7312a1c69701c2b180fb",
+   "sha256": "0s3sdvv3r93bz62sk7bk6bdrj5gx6qb9mqd7fd1gkcrryhwb05np"
   },
   "stable": {
    "version": [
@@ -10683,8 +10713,8 @@
    "deps": [
     "avy-menu"
    ],
-   "commit": "d77c4d64fc8acc386a0fb9727d346c838e75f011",
-   "sha256": "11hls33r3lq46griyvpfnwkgwfwa4adfjzd03hcx2dn5ji0x0yxb"
+   "commit": "16e9ce0380a7661c6dae9ccec1172fe4757df682",
+   "sha256": "0cbs6lpljldz62vy2qqb3bdp3yarx84qpnmayyyah128snb9ic8v"
   },
   "stable": {
    "version": [
@@ -11240,8 +11270,8 @@
   "repo": "clojure-emacs/cider",
   "unstable": {
    "version": [
-    20210729,
-    521
+    20210825,
+    1937
    ],
    "deps": [
     "clojure-mode",
@@ -11252,8 +11282,8 @@
     "sesman",
     "spinner"
    ],
-   "commit": "52ad2bc4ebadf6692d9c2d5cfcae467e149beea6",
-   "sha256": "15vr53diq6q8sj9cnb3w8smxx6jlxp0ps4vjqk24yv1lgycfq0ng"
+   "commit": "fd5232d03f62c2304daebbdbdf99f6ad860fa702",
+   "sha256": "1aj289145kza226xlg2zqi8m9wfrpr05xx6b6dvv1g9508jhxvw6"
   },
   "stable": {
    "version": [
@@ -11522,36 +11552,37 @@
   "repo": "andras-simonyi/citeproc-el",
   "unstable": {
    "version": [
-    20210727,
-    1320
+    20210822,
+    1949
    ],
    "deps": [
     "dash",
     "f",
     "org",
+    "parsebib",
     "queue",
     "s",
     "string-inflection"
    ],
-   "commit": "ad453630ced1fd1aa1f760b96da1cd702c77aaa9",
-   "sha256": "1v7k1psvj1n90y5nb8cflapfzn5hf75hxsfdmy4ppliw97b5bq9d"
+   "commit": "299e52b2dda37960d609efa78c40e255001d163a",
+   "sha256": "0dqnyff2vfncw3ais2ml7k7lsdsrwjvw3kpynw9mb5si88sxh24b"
   },
   "stable": {
    "version": [
     0,
-    1,
-    2
+    9
    ],
    "deps": [
     "dash",
     "f",
     "org",
+    "parsebib",
     "queue",
     "s",
     "string-inflection"
    ],
-   "commit": "80b395b8a0c7fc92290f0d1bfd1b5520ffd415fd",
-   "sha256": "1b918gjzds9jzs0ywfr41wd069l234pshpa9rn8srkzlpj5lac4d"
+   "commit": "15034f1706cc9eb0ef97dfeeb7884da2a43b88a9",
+   "sha256": "1m5j1abyk68f3d1v781yrx2xkg42vyfgfckbj2yk2lgk6d7rz0p1"
   }
  },
  {
@@ -11572,8 +11603,8 @@
     "org",
     "org-ref"
    ],
-   "commit": "22a759c4f0ec80075014dcc594baa4d1b470d995",
-   "sha256": "1j7jdc2as87zycbfhz2nav97dqnx3xnq321dbjswmidg5fbhsr7q"
+   "commit": "0fb4c96f48b3055a59a397af24d3f1a82cf77b66",
+   "sha256": "1n69016gds7kmf3253w36i40rf26g3qvgac7n0z67im9jvjfa6a7"
   },
   "stable": {
    "version": [
@@ -11600,20 +11631,20 @@
   "repo": "universal-ctags/citre",
   "unstable": {
    "version": [
-    20210728,
-    125
+    20210823,
+    1603
    ],
-   "commit": "5c5958e467e4da7a8578039643d5036b3395e3d6",
-   "sha256": "1fal5cbj1wbji4ail1b8k9bc3c8mps7m68j7lk2086x67l1il9di"
+   "commit": "9a0dcc5dad0b0796c8febba1470db49b3e845f2b",
+   "sha256": "13zl0bxnxqm6cq71lj02d906mpmmd1xpwji3d23fvy80nkxzrm86"
   },
   "stable": {
    "version": [
     0,
     1,
-    0
+    1
    ],
-   "commit": "dcb5ec12d077c9a8f1c165a0868f98098494f78c",
-   "sha256": "1mf0d9avyhz83kb5fz2flwwn1knrbgrs0245q0layda9bya5i5yk"
+   "commit": "b74147e2a166e27c7c6074ffeaa5f273d4f938bf",
+   "sha256": "04vpcn8x188kl43pra3y57n1kky1fm96q1ym8f8kq93qnbjz0b9x"
   }
  },
  {
@@ -11624,11 +11655,11 @@
   "repo": "alvinfrancis/cl-format",
   "unstable": {
    "version": [
-    20160413,
-    45
+    20210824,
+    2016
    ],
-   "commit": "4380cb8009c47cc6d9098b383082b93b1aefa460",
-   "sha256": "108s96viral3s62a77jfgvjam08hdk97frfmxjg3xpp2ifccjs7h"
+   "commit": "a391d7696bea972ad9a968426e712feddc284ef4",
+   "sha256": "191jkjka1pv2ssggk138gni38ckbndjlk344px3r1p0mnv3gmfaq"
   },
   "stable": {
    "version": [
@@ -11855,26 +11886,20 @@
   "repo": "redguardtoo/cliphist",
   "unstable": {
    "version": [
-    20210426,
-    245
-   ],
-   "deps": [
-    "ivy"
+    20210813,
+    750
    ],
-   "commit": "0d02d72fb63453ff5623b26234a63f66090da7ac",
-   "sha256": "033z367nmfh6mc1k8kv2m3xsxjw44hnvgiai2n7fp4h9jdv5j8h8"
+   "commit": "a794c95e2f70a9b042af7bd07e2483fde75f2a2e",
+   "sha256": "0rbgg6vrvsmjlgwq0v450g41qx4gx9ixx4j30aa4i78ryxz4d76r"
   },
   "stable": {
    "version": [
     0,
-    5,
-    7
-   ],
-   "deps": [
-    "ivy"
+    6,
+    2
    ],
-   "commit": "1ef50459fa6044c4d571cec0009368948bcf5fc5",
-   "sha256": "0xba2gxwy1y8zl9nvga186873icvwfi0yan3qbw2vdkpzry5ifhk"
+   "commit": "a794c95e2f70a9b042af7bd07e2483fde75f2a2e",
+   "sha256": "0rbgg6vrvsmjlgwq0v450g41qx4gx9ixx4j30aa4i78ryxz4d76r"
   }
  },
  {
@@ -12222,11 +12247,11 @@
   "repo": "clojure-emacs/clojure-mode",
   "unstable": {
    "version": [
-    20210706,
-    1318
+    20210821,
+    2010
    ],
-   "commit": "ba59133b8ebdd98fdd282d21514dc718d600568a",
-   "sha256": "0lynpgkrl7vn12zfdhknsv94i3myamzlqwi9wd8fh06q9i0a81cz"
+   "commit": "e1dc7caee76d117a366f8b8b1c2da7e6400636a8",
+   "sha256": "101fallqv90dgjdiq24hc63yw2a3df12y5cclcg9p4hk8rinc80x"
   },
   "stable": {
    "version": [
@@ -12252,8 +12277,8 @@
    "deps": [
     "clojure-mode"
    ],
-   "commit": "ba59133b8ebdd98fdd282d21514dc718d600568a",
-   "sha256": "0lynpgkrl7vn12zfdhknsv94i3myamzlqwi9wd8fh06q9i0a81cz"
+   "commit": "e1dc7caee76d117a366f8b8b1c2da7e6400636a8",
+   "sha256": "101fallqv90dgjdiq24hc63yw2a3df12y5cclcg9p4hk8rinc80x"
   },
   "stable": {
    "version": [
@@ -12555,17 +12580,17 @@
     20210104,
     1831
    ],
-   "commit": "9251205512c49bbdda5d82f48126dc5b8e79d70f",
-   "sha256": "0jkkb213w1zngask7n542rj8idjxvzbxy51pgydhas57m6xng4af"
+   "commit": "e0a34750f8b7a014d021fbde0e860de5a5073473",
+   "sha256": "16nmp6arjdgd9s1jj2cnj5dak0sf5ass2w894d6xdqhk9mz8g1gi"
   },
   "stable": {
    "version": [
     3,
     21,
-    1
+    2
    ],
-   "commit": "f7cf69e34a1607e8ea2b6d10fef6a6058377c24e",
-   "sha256": "18gwkb8p9086qg4acfbs74891nzh5wqs3id6iv5zqwc76kvcb4y7"
+   "commit": "31c5700d4322ecfa169db2fccf385d6eced4e737",
+   "sha256": "0vjrv831qjc0fkayd096nmb0l0q3aphbd8gp5c6xk1hckpgzgwl0"
   }
  },
  {
@@ -13524,11 +13549,11 @@
   "repo": "company-mode/company-mode",
   "unstable": {
    "version": [
-    20210721,
-    2003
+    20210825,
+    1508
    ],
-   "commit": "7b731e7d435d8782c5095f6f269704a5e21eccad",
-   "sha256": "1av9ln4nhkjqd6x6v43yjnzp07kx1qhzcxjni343x4npix6p41xm"
+   "commit": "c7234a9df0b1a624ae0633d3a7d08f92109ff85a",
+   "sha256": "0i5xvi21gmqk2abpll761cz6g0g2i7s2gy63hvi2y3ac611fww2z"
   },
   "stable": {
    "version": [
@@ -14411,15 +14436,15 @@
   "repo": "vspinu/company-math",
   "unstable": {
    "version": [
-    20200131,
-    2337
+    20210731,
+    2019
    ],
    "deps": [
     "company",
     "math-symbol-lists"
    ],
-   "commit": "a796053590012e6a15c8b527b521ffc15d137bd0",
-   "sha256": "1y1fw926insgdl7ib9ynxjrxf3p6wfjkfxvf5vgdca7267cvcll1"
+   "commit": "45778f5731c97a21a83e3b965cbde42018709afd",
+   "sha256": "0s3jnslsd2licgav26s0nawwhhs4yrmz9chl0ghkngplichnp9mk"
   },
   "stable": {
    "version": [
@@ -14450,8 +14475,8 @@
     "maxima",
     "seq"
    ],
-   "commit": "74e10d5dedb16f74efc28299c98dd7db9a4392d6",
-   "sha256": "1r04mbn33y515b9fwr2x9rcbkvriz753dc0rasb8ca59klp1p5cv"
+   "commit": "ce5fd160c193e387d9e2bacdba4065c4b4262cb1",
+   "sha256": "18bjr4n1m1y76kh0pp6ci7ywklrmw611ka3avrj23lb0wwrljf86"
   },
   "stable": {
    "version": [
@@ -14600,15 +14625,15 @@
   "repo": "xenodium/company-org-block",
   "unstable": {
    "version": [
-    20210623,
-    731
+    20210825,
+    2107
    ],
    "deps": [
     "company",
     "org"
    ],
-   "commit": "4fd9a9c673225196e211bb3ced411d0ef9ff2f88",
-   "sha256": "1nsgkamrq54vm88imdyhl4326fxl9hvkfp0prckgjcg2r37pkxar"
+   "commit": "115af0a3625f4669358eca568466d468cacc78bd",
+   "sha256": "13kdwi4d1pvba6wv9yn1s0dl4cnq61zwf3j647d1s5ybqlrw5f4r"
   }
  },
  {
@@ -14627,8 +14652,8 @@
     "cl-lib",
     "company"
    ],
-   "commit": "8a0dc9888de87ea3aace06628bff52ed32f3ca2b",
-   "sha256": "1xcsm72by6jiqr9y9fyk70nshsj5dj494faz9734m67fmxq45pfj"
+   "commit": "e29075f810af73f6bf7803eebf15d96bffee7154",
+   "sha256": "08vfdp7q6x5fk2nn5dl884cyysxrl2gw8f16g7wqvf7v24jmx71d"
   },
   "stable": {
    "version": [
@@ -15590,8 +15615,8 @@
   "repo": "necaris/conda.el",
   "unstable": {
    "version": [
-    20210409,
-    37
+    20210818,
+    103
    ],
    "deps": [
     "dash",
@@ -15599,8 +15624,8 @@
     "pythonic",
     "s"
    ],
-   "commit": "6db0720b6dc8880d7d6e7dc2953b4769ca6bbf71",
-   "sha256": "1p44pnjy9gyjhnqg986ab5qv4dm1cfz3mr7n6r4kvy0xkilk8ikx"
+   "commit": "4de6eccda5ffa1a15c6f2695d93234047a127d88",
+   "sha256": "1mk8511zx429970k5l4mqjazr883mnz63hzk9h9jb17fvhv38d3i"
   },
   "stable": {
    "version": [
@@ -15754,19 +15779,70 @@
   "repo": "minad/consult",
   "unstable": {
    "version": [
-    20210729,
-    844
+    20210818,
+    1128
    ],
-   "commit": "ebed71d554a5eda6914de6519cd30b867e9dbc28",
-   "sha256": "1bk9h3yh4r7l0jsmas83sa0hvzsbj8zvracf081jdhi7vl27p9zq"
+   "commit": "105a1ac50169382368a36ed53d7af908d02ffa07",
+   "sha256": "01kx3zg858bqyajglamxn319qabycnabzj73kl4x7sd55p2yi179"
   },
   "stable": {
    "version": [
     0,
-    9
+    11
+   ],
+   "commit": "105a1ac50169382368a36ed53d7af908d02ffa07",
+   "sha256": "01kx3zg858bqyajglamxn319qabycnabzj73kl4x7sd55p2yi179"
+  }
+ },
+ {
+  "ename": "consult-dir",
+  "commit": "461a4fc1ea3fcfac1a10e8004d7a917b14a0b771",
+  "sha256": "13fnx3ryrb7p220haa7nj9227aqvxggjdrxznfsacyjb1skpl6r1",
+  "fetcher": "github",
+  "repo": "karthink/consult-dir",
+  "unstable": {
+   "version": [
+    20210820,
+    339
+   ],
+   "deps": [
+    "consult",
+    "project"
    ],
-   "commit": "ee58941308d83a717728f056ea753e80f68cfbc0",
-   "sha256": "0iy6lrqbpi4lv7141rdawpn278rxinfxspwb81n04azyxrk28vlw"
+   "commit": "e87362a89c91b33fa683f58ee05947ae4565fda3",
+   "sha256": "11zrwchwdzbrq97dvi2kk8ff1mic3nx8pl103w3i4c8h2w6a51nx"
+  }
+ },
+ {
+  "ename": "consult-eglot",
+  "commit": "ac5f82428f771a5642312a970ec31dd196139dc7",
+  "sha256": "06pfr848irdgqppksxc4xsa5icj6m8naggpmd0mzlc3dlz0f9lkq",
+  "fetcher": "github",
+  "repo": "mohkale/consult-eglot",
+  "unstable": {
+   "version": [
+    20210822,
+    1829
+   ],
+   "deps": [
+    "consult",
+    "eglot"
+   ],
+   "commit": "a6aeb6fa078cc7ea6537793868f606b55ac63088",
+   "sha256": "11cwz2259i6fj4xckcvx8q8h3sgwxddjkddgiv7406d88m6ma72m"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    0
+   ],
+   "deps": [
+    "consult",
+    "eglot"
+   ],
+   "commit": "2d0e08e92bccc5ed247d4e9244c5c9ee69207e2c",
+   "sha256": "01bjgabrw7kq6xy6m3b4assn7g5paq74m253pxrjzqa86rqh44sx"
   }
  },
  {
@@ -15873,27 +15949,27 @@
   "url": "https://codeberg.org/jao/consult-notmuch.git",
   "unstable": {
    "version": [
-    20210725,
-    2113
+    20210815,
+    1919
    ],
    "deps": [
     "consult",
     "notmuch"
    ],
-   "commit": "62462df58ecd888ae8a3a8421078227acdfd36d1",
-   "sha256": "0z4ayx6xh9x9rqj1shm4kw4q1xw99xncisd0c4m9g5qbn4mq6yas"
+   "commit": "5e5f42faaae3e0d372f103b9de276d1f7f1c18e0",
+   "sha256": "1q8ynrrii92x0wv6hm8zcy0nydshg6jqibm7a85vhbnanh161qx1"
   },
   "stable": {
    "version": [
     0,
-    3
+    4
    ],
    "deps": [
     "consult",
     "notmuch"
    ],
-   "commit": "9e65c421cf54ca12234acad727818fa0fe60fa3e",
-   "sha256": "19flyh3v1xm2zswzjkvjbijvpbq5r8isafza4fd0yicvqbjyklhx"
+   "commit": "a5133b9e1f19b6d51e51dd5c5e3a4f236ca29b57",
+   "sha256": "0x2lz2df1rjq3vdxvqqnxqxh257hq5iyx1w3yc85w7lmnb59gbvy"
   }
  },
  {
@@ -15904,14 +15980,14 @@
   "url": "https://codeberg.org/jao/consult-recoll.git",
   "unstable": {
    "version": [
-    20210620,
-    1955
+    20210807,
+    1613
    ],
    "deps": [
     "consult"
    ],
-   "commit": "7b54edb8ac011015ccb43c9d6193e455b4405425",
-   "sha256": "1qz0r36nv5d52g9i4g9lcrp9gh1kf16q8lgjwgxxqi0qrq2h99z0"
+   "commit": "fe7a09b99d1497a30e11a2f86b6415adde00788a",
+   "sha256": "1bqmr686ncn46fbbq000mpbqrhf76sc9npbyg85053rhnwjdkk84"
   }
  },
  {
@@ -16246,15 +16322,15 @@
   "repo": "abo-abo/swiper",
   "unstable": {
    "version": [
-    20210509,
-    830
+    20210819,
+    1455
    ],
    "deps": [
     "ivy",
     "swiper"
    ],
-   "commit": "031d4d051da1d8fd20f0f46e8df66c426bf3174c",
-   "sha256": "16hsnh0l51vayr7a8h4y9h63pw0w5kzsdwhk90bypf2fpjgqdx94"
+   "commit": "7cdde66c95d5205287e88010bc7a3a978c931db0",
+   "sha256": "0pvgh4krym43vcyiq4bsjl63gg795jlqh6kaa6llsv1awvywfqww"
   },
   "stable": {
    "version": [
@@ -16414,16 +16490,16 @@
   "repo": "tyler-dodge/counsel-edit-mode",
   "unstable": {
    "version": [
-    20210103,
-    1508
+    20210824,
+    1504
    ],
    "deps": [
     "counsel",
     "ht",
     "s"
    ],
-   "commit": "82234306562f47ec50db212888dbcf21ef0b70f8",
-   "sha256": "0jfl33npvw6rqk734ml87bfvnjrsgzim0z397j1bg7klva60j7q6"
+   "commit": "413047aedb20e85555785123dbd54eb8e91f6014",
+   "sha256": "02ni7lmm1mpxwha39cnbqjwzgdff55af1d9b05dkl0n01q9vglfg"
   },
   "stable": {
    "version": [
@@ -17312,26 +17388,26 @@
   "repo": "bbatsov/crux",
   "unstable": {
    "version": [
-    20210309,
-    838
+    20210811,
+    436
    ],
    "deps": [
     "seq"
    ],
-   "commit": "20c07848049716a0e1aa2560e23b5f4149f2a74f",
-   "sha256": "0v65zy9f5wsq9vpibfccyyv6ww4fwgyx3vc38vz83j0c5b2c9r6n"
+   "commit": "6bfd212a7f7ae32e455802fde1f9e3f4fba932a0",
+   "sha256": "01727k1fxiq1v2q6slp23gc98yqhflp6dcy3yr0yn9ibqx3pi93q"
   },
   "stable": {
    "version": [
     0,
-    3,
+    4,
     0
    ],
    "deps": [
     "seq"
    ],
-   "commit": "5b3c8155a9e9fe6f189645d175976026a2dc7b8d",
-   "sha256": "0809pb8626i6z1dics3i1cs30p4qd8bzqcgr20lx9k3yq2abq2k7"
+   "commit": "3445e7e027592c50505c5237ed1484715d2a3892",
+   "sha256": "1h28chpyq61k72qh749r5kqq1y70wx3xw9c3zyfzmy750wlw6nyj"
   }
  },
  {
@@ -17423,20 +17499,20 @@
   "repo": "emacs-csharp/csharp-mode",
   "unstable": {
    "version": [
-    20210727,
-    1254
+    20210821,
+    1939
    ],
-   "commit": "27cd2e8da1f374fd9db121826bf78484b0e4079e",
-   "sha256": "1qrcxyn9n2xn4k2is8q8brvicncc9x78gq3sl8xw00smww3i3rdj"
+   "commit": "45fee1a8ae2595a57ecdfbd7ba708c488652173f",
+   "sha256": "0nl3jsrp7b280h8mw54gcxc8jbn4jgbsp5qc05d41k20akfskwx8"
   },
   "stable": {
    "version": [
+    1,
     0,
-    12,
-    0
+    1
    ],
-   "commit": "69fe52b5908e1b29b2765d7e01cd6a8f0fc16332",
-   "sha256": "1x40xm9d5sbxbnyxl12ppkzlgxzyn0bjg2vmc139jpkazmmw7r7k"
+   "commit": "45fee1a8ae2595a57ecdfbd7ba708c488652173f",
+   "sha256": "0nl3jsrp7b280h8mw54gcxc8jbn4jgbsp5qc05d41k20akfskwx8"
   }
  },
  {
@@ -18077,11 +18153,11 @@
   "repo": "mrkkrp/cyphejor",
   "unstable": {
    "version": [
-    20210319,
-    1423
+    20210816,
+    1607
    ],
-   "commit": "cf580995f891e339a9485ba91d6cb81a2abd61e4",
-   "sha256": "1k0zwgr80figw0xkni2ih87bi566q3j4009dhicq4ldv2lyaybl9"
+   "commit": "576d237a46be79449a22e3a7912a3464d7b0c233",
+   "sha256": "1jlyfzqmysbp83nhgldlri86mpsg9ch4amwdjm8li597w9g08fd0"
   },
   "stable": {
    "version": [
@@ -18119,8 +18195,8 @@
     20190111,
     2150
    ],
-   "commit": "0574dbceef7b8ee16a9cc94091c3629dfa23133d",
-   "sha256": "1gnwy0pdxwwwicp46w9g9mcsnz070wb7hjvrj33nilsv796m3kss"
+   "commit": "8af0271186cc642436306274564986888d5e64c8",
+   "sha256": "0mffl15acpqv3n2hi73nav8jidr74lbps5mhl8vg5c6h3qm2y54l"
   },
   "stable": {
    "version": [
@@ -18327,8 +18403,8 @@
   "repo": "emacs-lsp/dap-mode",
   "unstable": {
    "version": [
-    20210720,
-    448
+    20210812,
+    619
    ],
    "deps": [
     "bui",
@@ -18340,8 +18416,8 @@
     "posframe",
     "s"
    ],
-   "commit": "d472a6c937cf519434e718e873c195f5d1e80f19",
-   "sha256": "17az0rvcy84iahlfdn246marjn4kgrif4gnv0h1zf4sdznk2aijh"
+   "commit": "8ec7e98986ea46e3c36b7ecbdf9a6562c90c7632",
+   "sha256": "01lh0yy3zi87cjma2m1wch0ks45b0v6d05anxqsrpn4bladp8plg"
   },
   "stable": {
    "version": [
@@ -18697,11 +18773,11 @@
   "repo": "emacs-dashboard/emacs-dashboard",
   "unstable": {
    "version": [
-    20210718,
-    940
+    20210815,
+    445
    ],
-   "commit": "67573ceb3db5bc7a5192311c6cac044cb29f61a7",
-   "sha256": "1ljcym1gwibldsp656a4h9x4hn36ywavqan7h8gk2grr5716cpx2"
+   "commit": "3926b1b756fb0be5f84776f578a05d31a244d5d4",
+   "sha256": "146bddpj6w70i1579bh3qdx0lphyfq2zhlhal5mmbcalrd6c785h"
   },
   "stable": {
    "version": [
@@ -19091,8 +19167,8 @@
     "s",
     "spinner"
    ],
-   "commit": "83e7812cda2673884b3d4d218757c7489f817fbb",
-   "sha256": "1fiwr55s4aq38kyai9k77lb7j0kk53bcrrhd8sw0yqb65a1n363i"
+   "commit": "341331918cc83b6cabf7ae91e8dba5b0de57b285",
+   "sha256": "15x0v6s67wz7bql5z57xy2wbklc8b6nb166yswdzfdvrv5301ri1"
   },
   "stable": {
    "version": [
@@ -19462,14 +19538,14 @@
   "repo": "liblit/demangle-mode",
   "unstable": {
    "version": [
-    20200926,
-    2014
+    20210822,
+    2210
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "aaef0bd77a3ea9ce9132e9a53ac021b0f5d33e12",
-   "sha256": "0pz49zn81bwszcaq24x9p3kkybrl47xl3ndj5xalg4ifw7nw0ygb"
+   "commit": "04f545adab066708d6151f13da65aaf519f8ac4e",
+   "sha256": "0jkw3n7fp0fd1pmaxszncx2lvb5g3hszsm2n6axbvy8waqxydz2w"
   },
   "stable": {
    "version": [
@@ -19701,11 +19777,11 @@
   "repo": "astoff/devdocs.el",
   "unstable": {
    "version": [
-    20210625,
-    1617
+    20210818,
+    1622
    ],
-   "commit": "f7c57d1878d78f076e2a2ef1c97129dc8aa4da15",
-   "sha256": "0fgyv5g23by8gddaai6q7dwv0f87fam91avpd0fx8klckyz3i5ww"
+   "commit": "19f897f03296fba882a7697d438f0e13529718ad",
+   "sha256": "0vygmqb7xwlmsl9in0qxnfrl0gjkjaxxg9xnxg55y55k1sf4wlbc"
   }
  },
  {
@@ -19716,11 +19792,11 @@
   "repo": "blahgeek/emacs-devdocs-browser",
   "unstable": {
    "version": [
-    20210703,
-    306
+    20210815,
+    1600
    ],
-   "commit": "f8572f208d58b2122df63ffef87fdd5112d83233",
-   "sha256": "10ywfkkczi6hzcz4hnjqxr77708hi22hgrvrykmwrh4lsfxl0iyq"
+   "commit": "4d81e4db165671ba3e7326dec72f950b26df4dde",
+   "sha256": "0jfrsqvlfv1xh8ss0c9pk4b5dffrxq8i3vp08ckigbdbk31fsvmx"
   }
  },
  {
@@ -19933,14 +20009,14 @@
   "repo": "dgutov/diff-hl",
   "unstable": {
    "version": [
-    20210716,
-    241
+    20210811,
+    28
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "d225def4a473a16ac994124e063695ef9cef3308",
-   "sha256": "1wizqf5qj0bxx9b5d0j726in1alqv0wy508y5ivaw7hcyggkg9i7"
+   "commit": "dbd46bf23c2efc466a640a7e398ca39a51c1145e",
+   "sha256": "003ks20f0n1w5h8vzsqknzbddrfih036is6q1n43zgqdnh3mlzld"
   },
   "stable": {
    "version": [
@@ -20686,11 +20762,11 @@
   "repo": "thomp/dired-launch",
   "unstable": {
    "version": [
-    20210510,
-    2137
+    20210818,
+    2257
    ],
-   "commit": "757c82e888d80e5746ccb8654ba58389fa7dc0eb",
-   "sha256": "0la6xgl3lr5pjs3x5y0l1g66cjdilnw6m0h526chgq140265yg3l"
+   "commit": "d54f661c8b3477f342c6c3b3c6c9a500cde595a9",
+   "sha256": "1p7pvl8fp043cv9b0gzbrilnk0k54s7jana39xyvb1zrch99zx2s"
   }
  },
  {
@@ -20913,15 +20989,15 @@
   "repo": "stsquad/dired-rsync",
   "unstable": {
    "version": [
-    20201224,
-    2214
+    20210806,
+    850
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "fb0f161ac3cce1b224f52547f5bc7e1dcd283191",
-   "sha256": "0c92cqdsllly2dqrgfa9x8nmdyia1p9gkzyaf4427m1wd08dnfra"
+   "commit": "7940d9154d0a908693999b0e1ea351a6d365c93d",
+   "sha256": "0fhbpy9y89jm03hjqp317h0aj9iasbdan0h829rhjhga11x8rw2y"
   },
   "stable": {
    "version": [
@@ -21064,15 +21140,15 @@
   "repo": "ShuguangSun/dired-view-data",
   "unstable": {
    "version": [
-    20210724,
-    1015
+    20210810,
+    1533
    ],
    "deps": [
     "ess",
     "ess-view-data"
    ],
-   "commit": "92dc267bcaac1b6258ad595488bf10b88882b5ae",
-   "sha256": "00zzcrhjkc3f0wfda3a843wk0ajkhyi8qi4jy0lax4myc0i8mpsk"
+   "commit": "75d5f961926392feb408049d416ed5c4c2213f07",
+   "sha256": "19ygbq9gibl0pj9663r77w3y00wpw7dpr1zh983w5nj57fa0im3p"
   },
   "stable": {
    "version": [
@@ -21942,8 +22018,8 @@
   "repo": "Silex/docker.el",
   "unstable": {
    "version": [
-    20210624,
-    1359
+    20210804,
+    1308
    ],
    "deps": [
     "dash",
@@ -21953,8 +22029,8 @@
     "tablist",
     "transient"
    ],
-   "commit": "9bcefbe54dbed4d364286fe65a87872e763ff7dc",
-   "sha256": "184dsvaa60b4j6w8s6146x81l5d2a6hkxjqp69gwiixpyjyvcj6n"
+   "commit": "a13ff981746fc69b0b0607e55346ef85207d6ea7",
+   "sha256": "12b1ha8rk8fs3234qvpbc0sp7qa6lbfpf78fvrv7yb1213kxs133"
   },
   "stable": {
    "version": [
@@ -22148,14 +22224,14 @@
   "repo": "jcs-elpa/docstr",
   "unstable": {
    "version": [
-    20210417,
-    1315
+    20210801,
+    643
    ],
    "deps": [
     "s"
    ],
-   "commit": "5b80126a71662a4bcd3dff7cfbcf70954610092e",
-   "sha256": "0ywm29gfqfb8dhv3mwwb8fx1vl363gkhba9vdkx0w3r2wvh17l80"
+   "commit": "aa8c20d162d5e0b3a8677f2f4f3519ce6fdbe2e5",
+   "sha256": "1vlvxjfw7f3dsa69gg952fv68vswsh3wkxcwz4irwkk0pfcbyxbf"
   },
   "stable": {
    "version": [
@@ -22178,11 +22254,29 @@
   "repo": "progfolio/doct",
   "unstable": {
    "version": [
-    20210329,
-    2337
+    20210825,
+    453
+   ],
+   "commit": "c7c8687ae8a7f1230732eaebc89ea668b4f7a37d",
+   "sha256": "1cylpcjgd8v8kp93x5w1nal5m66bb8j44c7rsm6qwl099br3pa72"
+  }
+ },
+ {
+  "ename": "dogears",
+  "commit": "2a551c7b122dbaca845a0bc0a86137b37521c59e",
+  "sha256": "04p2ild2kniji0q8gr1c24qwzrvmwbkkrkzpgxs3y8hxa1gb9ync",
+  "fetcher": "github",
+  "repo": "alphapapa/dogears.el",
+  "unstable": {
+   "version": [
+    20210819,
+    59
+   ],
+   "deps": [
+    "map"
    ],
-   "commit": "67fc46c8a68989b932bce879fbaa62c6a2456a1f",
-   "sha256": "0ax7lhfk98vmlf5ll7jdm0lb0axckvhji461aa3whccwjgbinif8"
+   "commit": "c0fa3f6318c660234e77b108f8486dfc39869071",
+   "sha256": "0bafs58xrlwk2f8swykwhvs1wilvbm2593gjmvdrwhy4hwg0n6f2"
   }
  },
  {
@@ -22297,16 +22391,16 @@
   "repo": "seagle0128/doom-modeline",
   "unstable": {
    "version": [
-    20210721,
-    1833
+    20210823,
+    1606
    ],
    "deps": [
     "all-the-icons",
     "dash",
     "shrink-path"
    ],
-   "commit": "8cbb0457f3f35b3a1615eef176785aacdf5afe97",
-   "sha256": "1hxs2vdp0qvjcn32yrxxbqq3vgjb68fx0fqsqhh5x3cgvabcim0j"
+   "commit": "16c654c1212e97a1441cac45fee2dc5cda022103",
+   "sha256": "1r75kbmzrr3m5rx8nwp0v2cs4aim6pr2p42i3774012q3hi333kv"
   },
   "stable": {
    "version": [
@@ -22350,14 +22444,14 @@
   "repo": "hlissner/emacs-doom-themes",
   "unstable": {
    "version": [
-    20210728,
-    2333
+    20210731,
+    818
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "9e2680b9188ebd58c490598684bb7545ba01950d",
-   "sha256": "1yricwp9xndkqask5gg4frg5axmjn2g65z8bbazg9gixvsj4gbbq"
+   "commit": "65fb964f36939cf412d03b3fe410618caf99c494",
+   "sha256": "0nrgy82l9jffsgd12kx6z2amc8z9d9i9clqc3gvdzx6g0nlnyfli"
   },
   "stable": {
    "version": [
@@ -22601,11 +22695,11 @@
   "repo": "dracula/emacs",
   "unstable": {
    "version": [
-    20210627,
-    1011
+    20210730,
+    1158
    ],
-   "commit": "99ef8ef438e8e11a4486a20c353508b5e20d010e",
-   "sha256": "0hrqbggmfizl7wcwjcnpgs7ykns6iqwai51mqv61k7m2m37slf6k"
+   "commit": "62c960dbfe9cadc72784878c1cff20389895e193",
+   "sha256": "0wks8jcdfbahlv98v41h5jv8slc0c9aqyza9s2lmyi9a0xglp6i7"
   },
   "stable": {
    "version": [
@@ -23014,8 +23108,8 @@
     20210715,
     548
    ],
-   "commit": "d1e683b1489ff830d61566876a94b1da35bc2aaa",
-   "sha256": "0yi88xd0h3mbggjhay66pz7j55hjvqln7cs0av2na9d5mf70asrb"
+   "commit": "d6e490c24dfb4607080b6a41930bb9d378bc2a43",
+   "sha256": "1kq8griallh81wkn91j6kr0gi9y417gakhhfrzzby5gi998lijyb"
   },
   "stable": {
    "version": [
@@ -23533,20 +23627,20 @@
   "repo": "redguardtoo/eacl",
   "unstable": {
    "version": [
-    20201112,
-    820
+    20210801,
+    843
    ],
-   "commit": "527df13dcfb11f7a059ca9e8e4d31ab79423d896",
-   "sha256": "0ylmd42z0lczliafwhw0ga80y7j1njdypzmfkmnblhlxyiwjxwxk"
+   "commit": "e7e4be6d2590a9e433817f6ce7420d44f0095235",
+   "sha256": "14sy7abn8aq5daw7jzfjf21zrcxqni7arzgsr0ns5vr8yjc4m7y0"
   },
   "stable": {
    "version": [
     2,
-    0,
-    4
+    1,
+    0
    ],
-   "commit": "85a76fa17ebd304392ec9b1dd87d223fdd8fa09f",
-   "sha256": "0fxb2lv4cqdjxarqhzjgfc43sncc1c6m96n0aflm8l4gdmm090kq"
+   "commit": "478abf3c72176b8887035921270e254202ff9a0f",
+   "sha256": "0n1vlzvq5mv7z1yffjjqm9ixd3r0cljr60kg55l9pj9kp72a4iv8"
   }
  },
  {
@@ -23587,15 +23681,15 @@
   "repo": "masasam/emacs-easy-hugo",
   "unstable": {
    "version": [
-    20210726,
-    2034
+    20210815,
+    2059
    ],
    "deps": [
     "popup",
     "request"
    ],
-   "commit": "279d242d66dd48f7a59405167dff332a569f4c1d",
-   "sha256": "0cvzq29299lsh6rq4sxmz2fdsnapbv4iqrx2bnsvld9dpm01m6j6"
+   "commit": "be19464f1e4487414a29650b7dc46e984d3f73cf",
+   "sha256": "1cdg98303b3k5am7lqyjffx4n09qr49v9fsip8w3p6m357ls7wqw"
   },
   "stable": {
    "version": [
@@ -23765,26 +23859,26 @@
   "repo": "joostkremers/ebib",
   "unstable": {
    "version": [
-    20210607,
-    2206
+    20210809,
+    1349
    ],
    "deps": [
     "parsebib"
    ],
-   "commit": "7e49d7e1eaeca755c0086a81967673eb5b45d175",
-   "sha256": "0n6p460nmy6h6sc29j1nmhb6zcbbk7qczab6pz96hyxp1cj9g5gy"
+   "commit": "831ffcca35601e169c0778035688c5d17d138b58",
+   "sha256": "04kw0akp35r2ibrcav4kaf34d1xs8pckjiygv7h1nqpv6dmrgfq7"
   },
   "stable": {
    "version": [
     2,
     32,
-    1
+    2
    ],
    "deps": [
     "parsebib"
    ],
-   "commit": "3142de8d64789c611e553667cac3bb84428d004c",
-   "sha256": "1xgpdw0sxl2c9dn6x6fk0rqpqlqxsjlj0vyag611blj600br7dqr"
+   "commit": "831ffcca35601e169c0778035688c5d17d138b58",
+   "sha256": "04kw0akp35r2ibrcav4kaf34d1xs8pckjiygv7h1nqpv6dmrgfq7"
   }
  },
  {
@@ -24254,27 +24348,28 @@
   "repo": "editorconfig/editorconfig-emacs",
   "unstable": {
    "version": [
-    20210407,
-    407
+    20210813,
+    1301
    ],
    "deps": [
     "cl-lib",
     "nadvice"
    ],
-   "commit": "e10fa22b1304c5801b026c10cc5d65a97ccc0a48",
-   "sha256": "15a0269qbymkvbqgdmv5d4pb7bhw1cplbwra4ydhgwnvwv5c5q9v"
+   "commit": "375418d1d63f6ec780876593181b6d39054919da",
+   "sha256": "1lqxgc24gr67yhi64i9v4w2dcjhpx99jg1kr25gr2byqkkdldkz0"
   },
   "stable": {
    "version": [
     0,
     8,
-    1
+    2
    ],
    "deps": [
-    "cl-lib"
+    "cl-lib",
+    "nadvice"
    ],
-   "commit": "0b65d5316bcab4d76b5823ea6ecf8f5880f460d2",
-   "sha256": "1djlhkap7zddknzvjsjz0agpfsms1ih05zcpg1bikid2vs4gddyr"
+   "commit": "375418d1d63f6ec780876593181b6d39054919da",
+   "sha256": "1lqxgc24gr67yhi64i9v4w2dcjhpx99jg1kr25gr2byqkkdldkz0"
   }
  },
  {
@@ -24465,6 +24560,21 @@
    "sha256": "0l8w5f4bkqzb8pglvh516q91s6lvc1s1lfilxc9h881vl3934y7l"
   }
  },
+ {
+  "ename": "efar",
+  "commit": "9616dbf81e8cc089d4816f2f652f6913989379be",
+  "sha256": "1fnibs05dl9q29icblsykacsw48fj3ivxza784z4sj01v49n39xz",
+  "fetcher": "github",
+  "repo": "suntsov/efar",
+  "unstable": {
+   "version": [
+    20210604,
+    503
+   ],
+   "commit": "afc19e212a6f1227b5747b42407226b8222f92c5",
+   "sha256": "04ld4sk52hm6w4bqlsfd5b1633nb7waf0cmm6rpkgidnzlwv4fxm"
+  }
+ },
  {
   "ename": "efire",
   "commit": "4150455d424326667390f72f6edd22b274d9fa01",
@@ -24613,8 +24723,8 @@
   "repo": "joaotavora/eglot",
   "unstable": {
    "version": [
-    20210721,
-    2323
+    20210817,
+    912
    ],
    "deps": [
     "eldoc",
@@ -24623,8 +24733,8 @@
     "project",
     "xref"
    ],
-   "commit": "194b178ef41ccd3d937983f3829d44a546bb24d6",
-   "sha256": "12pmqq3l08p1vggbhccpg9bh0n78qrdmk5q30a1d4jrfkifcfbr0"
+   "commit": "a697084d8dfe29783985f298d38863ea5d59c632",
+   "sha256": "10x0jnhdn7565nkp134jmadcdgq36436rvd5zbc8187hc9j90396"
   },
   "stable": {
    "version": [
@@ -24658,8 +24768,8 @@
     "fsharp-mode",
     "jsonrpc"
    ],
-   "commit": "93b1fbc31d73286a18640a36fc2be87d1736e0f2",
-   "sha256": "0lq1izdlrkwp5xiqjp71adi12jy0xj3fsmn6fg2sv0451bwxghra"
+   "commit": "c90d762c0692cc43032291d37b8ca3201c3d49bd",
+   "sha256": "1zavk5aykd04143jqsyygnlxn4n86qvjcg267h9kiihsr8wh108r"
   },
   "stable": {
    "version": [
@@ -24774,8 +24884,8 @@
   "repo": "millejoh/emacs-ipython-notebook",
   "unstable": {
    "version": [
-    20210723,
-    1958
+    20210809,
+    2101
    ],
    "deps": [
     "anaphora",
@@ -24786,8 +24896,8 @@
     "websocket",
     "with-editor"
    ],
-   "commit": "983ee612f81c1f976bc1ebce2bfe574a825ba9ed",
-   "sha256": "1hfsbw5fgxbxma7smzmdc7qa4f9affrgs19xxk3dk0p659789lip"
+   "commit": "0600c286bd7b0812f4908d7df1be279b6b65923f",
+   "sha256": "0cwqngw05fg8rs6vz65wzji6h4fv2smp7xlh1xjbw03nrrz41bc2"
   },
   "stable": {
    "version": [
@@ -24935,8 +25045,8 @@
     20210613,
     1418
    ],
-   "commit": "463f5e985fc53300f87ab7eb054d1738fc6ac93b",
-   "sha256": "122xbfag9ykvcwq549r3aglrdip1nk68abgqlzhm5mqfpqi0l8a8"
+   "commit": "ec47ecf257bf010cf1f3061e2061c26f78e61540",
+   "sha256": "0l7z9dn5gpscvpizj0pvqcn36jhjcr7s1xr4x6fg72alw2bg71dk"
   },
   "stable": {
    "version": [
@@ -25586,8 +25696,8 @@
     20210606,
     1130
    ],
-   "commit": "243add9e74003cd5718f33482b7bb8b4fe140fb5",
-   "sha256": "1lw8g9narlygqd7ypgbyvm4n12qxigzywglsjw6yjcry70p00kl3"
+   "commit": "162d7d545ed41c27967d108c04aa31f5a61c8e16",
+   "sha256": "0v49l289wiral01pvgm30wyv79h5d3ly3i05dmcw1q93g4z4l56d"
   },
   "stable": {
    "version": [
@@ -25740,26 +25850,26 @@
   "repo": "sp1ff/elfeed-score",
   "unstable": {
    "version": [
-    20210605,
-    2212
+    20210805,
+    1535
    ],
    "deps": [
     "elfeed"
    ],
-   "commit": "dd4a0ceded6200fe2367a2de7b0e45d7fb5b4909",
-   "sha256": "17hf6b5db4d0cm1996z4sl00y4c8gl3rga97xxp2bmwbhdr7kaxw"
+   "commit": "53d4154c7d993ea5424535b3f0c4e9e75388e36e",
+   "sha256": "0ffv2adqnnyvwc6axxi1j32l36q35iddmcazpczh2js2hzp2gw51"
   },
   "stable": {
    "version": [
     0,
-    7,
-    9
+    8,
+    4
    ],
    "deps": [
     "elfeed"
    ],
-   "commit": "dd4a0ceded6200fe2367a2de7b0e45d7fb5b4909",
-   "sha256": "17hf6b5db4d0cm1996z4sl00y4c8gl3rga97xxp2bmwbhdr7kaxw"
+   "commit": "1842f26d7ab520acbc6f491bc8e064af67be7a6b",
+   "sha256": "1whf7nxfpb003wk9v15ib4xy1a7dfygdkg7jf3ly5z5l81607ap8"
   }
  },
  {
@@ -25777,8 +25887,8 @@
     "elfeed",
     "simple-httpd"
    ],
-   "commit": "243add9e74003cd5718f33482b7bb8b4fe140fb5",
-   "sha256": "1lw8g9narlygqd7ypgbyvm4n12qxigzywglsjw6yjcry70p00kl3"
+   "commit": "162d7d545ed41c27967d108c04aa31f5a61c8e16",
+   "sha256": "0v49l289wiral01pvgm30wyv79h5d3ly3i05dmcw1q93g4z4l56d"
   },
   "stable": {
    "version": [
@@ -26492,20 +26602,20 @@
   "url": "https://thelambdalab.xyz/git/elpher.git",
   "unstable": {
    "version": [
-    20210729,
-    1123
+    20210823,
+    941
    ],
-   "commit": "2cdf02e99dbd2d7f765c08ad2f8477b4ea07d5f7",
-   "sha256": "19gsy0q8qddsm7mcf8ijkw2f92cqg7q32x7yhqblmmwbqa7zcsjf"
+   "commit": "0d65ffa3ab238529a11d5c1a5d2dea5a6c27e9b4",
+   "sha256": "1s6mh7a9r3s0b2nk019pdzzp646ny43mihjd68yq1m2yad7d6y5x"
   },
   "stable": {
    "version": [
     3,
-    1,
-    0
+    2,
+    2
    ],
-   "commit": "8c20802c5f2262440dadbdca60b7901d09ca022f",
-   "sha256": "0a6qfm7x4nbfanjv33h1zgcwnywd77qbc4adya5kx8lndcn0669l"
+   "commit": "7b52709ddf798fe53db3855eef52ca8862e7700d",
+   "sha256": "0fzqm5gpadqzsl71r1bq72ki8dw8125v4nmhdd3b4rz9jy1rqm2g"
   }
  },
  {
@@ -26844,11 +26954,11 @@
   "repo": "emacscollective/elx",
   "unstable": {
    "version": [
-    20210615,
-    1503
+    20210819,
+    2127
    ],
-   "commit": "ef6dfa8e598b2761d0a481526e98e254123a20f6",
-   "sha256": "0p7c2mnwz85klliy1af96knkdja6q9k9j11r0hfka7g4fak0qi6d"
+   "commit": "5aa6369b58e72ef2348a5d6ca6bdf32299329c58",
+   "sha256": "056hb1mss84d4m7fb052c10bfmshf00x772rlpck671n83fi14li"
   },
   "stable": {
    "version": [
@@ -26874,8 +26984,8 @@
    "deps": [
     "cl-lib"
    ],
-   "commit": "64ba2e3f3096f48928f7be06ed690069b96add22",
-   "sha256": "1cjzrckbxcl1ahhnnk78778yxsrhwb725cwjbx6i8y6jxwbddpqj"
+   "commit": "da88fa2d04e37397c519e8b1181163f06a350e2f",
+   "sha256": "02g42xccwbhgq0wf4v2sd3khyvvsvigixxjb2rdqw70h4j1k8mya"
   }
  },
  {
@@ -27165,11 +27275,11 @@
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20210729,
-    1843
+    20210823,
+    1719
    ],
-   "commit": "4f969299a4726058fae8773bd9c4fb7c58371c86",
-   "sha256": "1mfhqv66j45mqs90i5jywxw8cv5v1df42s4q5svx9f75jjwrn8l7"
+   "commit": "ca517fdabd182b0b905d0ef0cb380facb6697670",
+   "sha256": "1pb6rarb86x9bl064jqick3d7znl0a7ibx27yx30nivi5plrkb3j"
   },
   "stable": {
    "version": [
@@ -27188,15 +27298,15 @@
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20210729,
-    1543
+    20210816,
+    1819
    ],
    "deps": [
     "consult",
     "embark"
    ],
-   "commit": "4f969299a4726058fae8773bd9c4fb7c58371c86",
-   "sha256": "1mfhqv66j45mqs90i5jywxw8cv5v1df42s4q5svx9f75jjwrn8l7"
+   "commit": "ca517fdabd182b0b905d0ef0cb380facb6697670",
+   "sha256": "1pb6rarb86x9bl064jqick3d7znl0a7ibx27yx30nivi5plrkb3j"
   },
   "stable": {
    "version": [
@@ -27339,11 +27449,11 @@
   "repo": "smihica/emmet-mode",
   "unstable": {
    "version": [
-    20180613,
-    341
+    20210820,
+    1124
    ],
-   "commit": "1acb821e0142136344ccf40c1e5fb664d7db2e70",
-   "sha256": "1p25h191bm0h5b3w5apg7wks51k7pb7h4dlww4jbl9ri4d33fzcl"
+   "commit": "6b2e554f7fd27f732810f4b14ea01e3c54b7b3da",
+   "sha256": "0ymd865b73m402cd4nc64n2wy0qn17aal69rc8vnc7cxyilc9v1c"
   },
   "stable": {
    "version": [
@@ -27363,29 +27473,29 @@
   "url": "https://git.savannah.gnu.org/git/emms.git",
   "unstable": {
    "version": [
-    20210726,
-    1926
+    20210825,
+    1456
    ],
    "deps": [
     "cl-lib",
     "nadvice",
     "seq"
    ],
-   "commit": "a0e26c1a143778f7378ec8a053725726e1e6aeef",
-   "sha256": "0j1jjwavdl3q33rn6zx9z3ka87d9fihd9s5bhrgw3x4fvgv8gikg"
+   "commit": "b582a75d033e5a21090c854f58abeefdd238798f",
+   "sha256": "1gmgh9llriqgq8kjdffmyjw5gb9k385fbh258bf7n5yvgpd3bbsn"
   },
   "stable": {
    "version": [
     7,
-    5
+    6
    ],
    "deps": [
     "cl-lib",
     "nadvice",
     "seq"
    ],
-   "commit": "144c49ac2931b6e57e265cc6139b7c9718f1297e",
-   "sha256": "0j9qh781zr348qx49zvr59rdpmh4204fqx9sm3mfh3kg6kbc7v8x"
+   "commit": "8b32529950e5a2e1dd7afed8757ff6bc923c95e2",
+   "sha256": "0pcs95nmdbxahwsqp1fz0m8pgwsxycvf7xixh40sfjgifvbq0a21"
   }
  },
  {
@@ -27982,13 +28092,14 @@
   "stable": {
    "version": [
     0,
-    2
+    4
    ],
    "deps": [
+    "inheritenv",
     "seq"
    ],
-   "commit": "d1b991f19a4c4781e73bbc3badd368727fae942c",
-   "sha256": "0ssf9i6iym2rb530k2w5aj392qa73i6p5y0vwrs5qhkv9lagqq7p"
+   "commit": "8a9a142cf9d35e62a70d9d100a946f78fe0b066a",
+   "sha256": "0nqqx4qlw75lmbn0v927sg3xyjkk86ihw1q3rdbbn59va41grds4"
   }
  },
  {
@@ -28113,14 +28224,14 @@
   "repo": "emacscollective/epkg",
   "unstable": {
    "version": [
-    20210616,
-    2229
+    20210806,
+    1315
    ],
    "deps": [
     "closql"
    ],
-   "commit": "44b7b2519f84056ee94a6c4ce21fce146532174c",
-   "sha256": "0z9sz9ydfjzhawh4qip41h3vid1lslaf0h14hkjz9kx8fkrzib8a"
+   "commit": "23045743150f9a50ccc164a710c4d495820de803",
+   "sha256": "0v5v7iw9qyp8ckh9ana61r0fbhffbpsmhjr2yx88kc6ia59vn561"
   },
   "stable": {
    "version": [
@@ -28135,6 +28246,24 @@
    "sha256": "0z9sz9ydfjzhawh4qip41h3vid1lslaf0h14hkjz9kx8fkrzib8a"
   }
  },
+ {
+  "ename": "epkg-marginalia",
+  "commit": "c29882cf057db2895a8ef680f9aea32f6bab1f64",
+  "sha256": "11s2giwhl21irg0h39n2p4r8f33ldc5ydmh5g49kzlqlz6cgmrrg",
+  "fetcher": "github",
+  "repo": "emacscollective/epkg-marginalia",
+  "unstable": {
+   "version": [
+    20210802,
+    1740
+   ],
+   "deps": [
+    "epkg"
+   ],
+   "commit": "0879f5b2cf87fff17dcfb74009d289d6a89c9816",
+   "sha256": "11sbf363qy3i87hppv4admqd2sy0kwpvjgih51hn3rbimbswkwab"
+  }
+ },
  {
   "ename": "epl",
   "commit": "9c6cf24e86d8865bd2e4b405466118de1894851f",
@@ -28253,14 +28382,14 @@
   "repo": "emacsomancer/equake",
   "unstable": {
    "version": [
-    20200824,
-    1549
+    20210731,
+    2016
    ],
    "deps": [
     "dash"
    ],
-   "commit": "b0a5e334a7ccf69b837656c8a91c2e9e254e4c76",
-   "sha256": "1m6p148pcgcfywqzgc0v5wyf1k4knz7kwidf76qhvcff8z9fd5j5"
+   "commit": "831fcaced262a9dd650bc80241c8214d57de4cdc",
+   "sha256": "1rgkczdz4ppi0h87vbx10h574xfqn1ba09j3cswhvkxm6w1hram4"
   }
  },
  {
@@ -28384,11 +28513,11 @@
   "repo": "alexmurray/erc-matterircd",
   "unstable": {
    "version": [
-    20210720,
-    412
+    20210804,
+    504
    ],
-   "commit": "caafa1a62a76c2132d8b0872d57684f877608408",
-   "sha256": "0cba6wawwjmidpv1mccmrn2cr5xkyyj44aildifvyqay7nhldp3d"
+   "commit": "e3a59267c044474f9ca066d36517e9a3d872759c",
+   "sha256": "1iqyyhaz8zypgj9ij8ivqym0xry10zzyi8qf16fzg2ppxl47bc5i"
   }
  },
  {
@@ -28750,8 +28879,8 @@
     20200914,
     644
    ],
-   "commit": "c1c20b8d29838b4e0708b768d98e2edce933d15d",
-   "sha256": "1rscm80nrgr1c00vcp683rvc42wdll08jc3s2srvaxw3iadd03ln"
+   "commit": "2bab72d99ae3330cbf3a94450a647158838a1d1b",
+   "sha256": "1xb1rawj2hl12xmpn9xk2zw69wpvx2ssd3wj4k32dhgi2vcg2rck"
   },
   "stable": {
    "version": [
@@ -28774,17 +28903,17 @@
     20210315,
     1640
    ],
-   "commit": "4a12f98146fb5f0484ae04b6bf1e469c3d882e12",
-   "sha256": "09rpzlvygp83drcwgbq75bxgi7m8xrap51mrgqc4rfgcmmmc3zk3"
+   "commit": "988e8112a6db6f5e16380df30f1aa52b1b233662",
+   "sha256": "0j3b9cd2hzf2i8lzi2xy39bj2q2fqgcsrsim4viknqsv6awqw04y"
   },
   "stable": {
    "version": [
     24,
     0,
-    4
+    5
    ],
-   "commit": "c07336b844645f80430505194c01ffd59672804f",
-   "sha256": "0wy4fbflsm5sc1jjs6vf8ad0621q1m3vmfazz6jrg1s9llsxgr9r"
+   "commit": "a29aeb16660f2a91aaa24c474d57c6ee7754ee0a",
+   "sha256": "153kg6351yrkilr4gwg1jh7ifxpz9ar664mz7vdax9sy31q9i771"
   }
  },
  {
@@ -29274,15 +29403,15 @@
   "repo": "xuchunyang/eshell-git-prompt",
   "unstable": {
    "version": [
-    20200109,
-    2250
+    20210817,
+    553
    ],
    "deps": [
     "cl-lib",
     "dash"
    ],
-   "commit": "48ee35774c9b8d0e2d96110e3ae84bac60f43dfd",
-   "sha256": "1w0drk4sfljshcnlvvn028v4lzqznglfx8ly0mfridsm85xws3pw"
+   "commit": "f638ba32b661d15895e767305f59f41eb01197ae",
+   "sha256": "1hn05bgznc1az4fb4grg8d9acwpmwr4bp6ibch901c79hp79qlkv"
   },
   "stable": {
    "version": [
@@ -29471,14 +29600,14 @@
   "repo": "aaronjensen/eslintd-fix",
   "unstable": {
    "version": [
-    20210513,
-    425
+    20210731,
+    1649
    ],
    "deps": [
     "dash"
    ],
-   "commit": "5488db4436fc312386fdb123289d7fc5f099702b",
-   "sha256": "1pipb0l1l3rp3jf1bcd1h3k02ckh2x8x2h9y4bn4cq8xm6bsygvy"
+   "commit": "3897d8a679a6e98e3f5054aaefe07f6b55f8f128",
+   "sha256": "0wx0mca7xykjkbyhix2mhqf2l9zc46l14hdy4krnr3xdyb5ibmkr"
   },
   "stable": {
    "version": [
@@ -29636,11 +29765,11 @@
   "repo": "emacs-ess/ESS",
   "unstable": {
    "version": [
-    20210707,
-    917
+    20210818,
+    843
    ],
-   "commit": "4fefd0feaae688e28d6a0c36c9eaa219c448903f",
-   "sha256": "0m9w0l6x67s5mx76ixgh42abblzi8jbp9xpps4flv08jhz1lkc5i"
+   "commit": "a7ce81bb768d7cc410885711cf99bad0f8941ac3",
+   "sha256": "0kz9diqb26ksrgnfqdcdgf48sqjapvfg6z1fjk9ib2q2si6nv0yx"
   },
   "stable": {
    "version": [
@@ -30231,15 +30360,15 @@
   "repo": "emacs-evil/evil",
   "unstable": {
    "version": [
-    20210726,
-    2220
+    20210810,
+    844
    ],
    "deps": [
     "cl-lib",
     "goto-chg"
    ],
-   "commit": "5c28294d830a5a79e9b9da2c32e7675d52d76720",
-   "sha256": "07va0zlaa9ykbjd6mrdpp2d428xpc1zf11vqsys0lfimcx2llxj6"
+   "commit": "dceb73603d397f7e42a541976d8ec0711248d38c",
+   "sha256": "1jwah95cnlgsdqkk56d0jhshcxydz5w3x5dsxnxckipddrs3ncfm"
   },
   "stable": {
    "version": [
@@ -30383,15 +30512,15 @@
   "repo": "wbolster/emacs-evil-colemak-basics",
   "unstable": {
    "version": [
-    20200630,
-    1936
+    20210818,
+    1228
    ],
    "deps": [
     "evil",
     "evil-snipe"
    ],
-   "commit": "584f8f9496bf5250a439c9c9fee1d94f3b4883f0",
-   "sha256": "0hv8068yaiqwswzhiikrlyl53w43yqi35m9xypvq6v9dwisrqg00"
+   "commit": "db01118a76112c61b7617aa44aa8c438d8f1871f",
+   "sha256": "15ihz0wwc7gzqsmzbrr48zzh3rw3bmbf2ghnhcy13pdq42wridcv"
   },
   "stable": {
    "version": [
@@ -30433,15 +30562,15 @@
   "repo": "emacs-evil/evil-collection",
   "unstable": {
    "version": [
-    20210721,
-    1454
+    20210823,
+    2212
    ],
    "deps": [
     "annalist",
     "evil"
    ],
-   "commit": "8d10ad4ea59752595de37a8ddc44e8d3fb14fe89",
-   "sha256": "18qkc3mbc8sr56823bpdr319dg2k2l29chk7c6zr5ln5jls08q8a"
+   "commit": "0a836facbc1f917c863699eea3eaecc78ac81686",
+   "sha256": "0zrg4yj62vfpkffz0219ibwqi1yyadj9aaa6qlyz8z6bjg0d7vjz"
   },
   "stable": {
    "version": [
@@ -30999,14 +31128,14 @@
   "repo": "redguardtoo/evil-matchit",
   "unstable": {
    "version": [
-    20210727,
-    1106
+    20210819,
+    5
    ],
    "deps": [
     "evil"
    ],
-   "commit": "80dc731ab736545541546ca64187e850bf0e39c8",
-   "sha256": "1j1p4z6ps58nbsh55l9h30gxbkrzwzkjpq7zl50q6yfc84z7byzk"
+   "commit": "24a95751f48fb64246de15278734e0179c9f622f",
+   "sha256": "0gdfnpzzy6y9626nqia7rs5l37bl31nndn1m71dnm0qns5cqfngk"
   },
   "stable": {
    "version": [
@@ -31029,15 +31158,15 @@
   "repo": "gabesoft/evil-mc",
   "unstable": {
    "version": [
-    20210206,
-    1941
+    20210730,
+    1752
    ],
    "deps": [
     "cl-lib",
     "evil"
    ],
-   "commit": "f04fb17f35f2722f2ac93c862b4450bb8e5b739a",
-   "sha256": "1d7mdqw4bx6p8y3c843n40g21099pmvras3bf9il5nhg4i3b12z8"
+   "commit": "246aecc17481dd23c172a9b845f02a9d9e322c7f",
+   "sha256": "0d3d72q908rdnd4g03aakraij2himw6q4qqrf9wsr3c846q3bvrn"
   },
   "stable": {
    "version": [
@@ -31137,8 +31266,8 @@
     20210719,
     1305
    ],
-   "commit": "2133167e0699f44fe37830839362e2e6793bce88",
-   "sha256": "0qrqpwnny7v4l8abf93c7l6dz7wkk1b8i6wv0fdcq6b7jrq1ixh4"
+   "commit": "6bc41317ba4b8710d713a62e1b78047c3cc2d2d5",
+   "sha256": "14s2zrl2rpnqpfp647naa80qzb2x4c6jflvs1nhxsvn43s0gdfj9"
   },
   "stable": {
    "version": [
@@ -31173,14 +31302,14 @@
   "repo": "juliapath/evil-numbers",
   "unstable": {
    "version": [
-    20210605,
-    431
+    20210808,
+    1424
    ],
    "deps": [
     "evil"
    ],
-   "commit": "cd23a7b458d73dc49434a3cf90d3d0caceb5811d",
-   "sha256": "1naxciaq1ci1ajs4if45wjy5qf8bgkxazyvl1kywrj299wi2qdv9"
+   "commit": "8ce0066fa4889c9a43db5917d116baa9497837b7",
+   "sha256": "04dls5fmr4a8b8j3802nm0cf4rngr01bgpsa25rgdq1cdv9x9zb6"
   },
   "stable": {
    "version": [
@@ -31759,8 +31888,8 @@
    "deps": [
     "evil"
    ],
-   "commit": "5c28294d830a5a79e9b9da2c32e7675d52d76720",
-   "sha256": "07va0zlaa9ykbjd6mrdpp2d428xpc1zf11vqsys0lfimcx2llxj6"
+   "commit": "dceb73603d397f7e42a541976d8ec0711248d38c",
+   "sha256": "1jwah95cnlgsdqkk56d0jhshcxydz5w3x5dsxnxckipddrs3ncfm"
   },
   "stable": {
    "version": [
@@ -31783,15 +31912,15 @@
   "repo": "iyefrat/evil-tex",
   "unstable": {
    "version": [
-    20210728,
-    2155
+    20210731,
+    927
    ],
    "deps": [
     "auctex",
     "evil"
    ],
-   "commit": "9b3a560cc43cca73d2947747892f7d4f92c2c573",
-   "sha256": "0hain42prqaa08fc116a0qy12j8pbj4a8i589s6h87h4hhy8dj8d"
+   "commit": "aa0ddf8e768a24cda6d50d07f04c8e7813a2dccd",
+   "sha256": "1n4xg1c2ia1k6vf3rybzx6afsdq47i8jf57x94fkwfm9wvnf9g4r"
   },
   "stable": {
    "version": [
@@ -31943,6 +32072,25 @@
    "sha256": "031p5i3274dazp7rz6m5y38shfgszm1clmkcf58qfqlvy978ammc"
   }
  },
+ {
+  "ename": "evil-textobj-treesitter",
+  "commit": "949eb5d82e26e37685c3155b22b329e387f0fd59",
+  "sha256": "1mxx6fcj7k1k9gnjgcs316x92jdicsrx6l584vkzx09h7fz2p4da",
+  "fetcher": "github",
+  "repo": "meain/evil-textobj-treesitter",
+  "unstable": {
+   "version": [
+    20210816,
+    355
+   ],
+   "deps": [
+    "evil",
+    "tree-sitter"
+   ],
+   "commit": "461195b882b2179a0e6f8efcd37835ab2a0ed5e2",
+   "sha256": "1yndxnxx842mhfjqs39i5wz1khm1sha2dr1nhzhi60mz4ywyqyl3"
+  }
+ },
  {
   "ename": "evil-traces",
   "commit": "29f1f13a99b065f4510f6967d0cfce37eaa59178",
@@ -32821,10 +32969,10 @@
  },
  {
   "ename": "ez-query-replace",
-  "commit": "c40808c7687ace84e4c59bf8c25332c94b6fdd76",
-  "sha256": "1h9ijr1qagwp9vvikh7ajby0dqgfypjgc45s7d93zb9jrg2n5cgx",
+  "commit": "170b95e0c183368a5074440c1ac22abf746392f9",
+  "sha256": "1nlik4qq0slbksmxcpc2xmpzj1mw6yrlpmqagvik97vixmm5lny4",
   "fetcher": "github",
-  "repo": "Wilfred/ez-query-replace.el",
+  "repo": "Wilfred/ez-query-replace",
   "unstable": {
    "version": [
     20210724,
@@ -33132,14 +33280,14 @@
   "repo": "jrosdahl/fancy-dabbrev",
   "unstable": {
    "version": [
-    20210720,
-    1833
+    20210823,
+    1838
    ],
    "deps": [
     "popup"
    ],
-   "commit": "eff6cba7b09611ce9ade56972f0ceccf227cf174",
-   "sha256": "0nzg2l9wxyqkhr4wj0mmcc4ydm1lx1smdcnsf1hs2yqh7bdgi02k"
+   "commit": "f3b05ad56688f2ca13db053e090a1273cf2deed0",
+   "sha256": "1hj15wi9jxwjamz345jssx9gd4m9cbdisvmq7mg5vhk89k4h0mvd"
   }
  },
  {
@@ -33189,6 +33337,24 @@
    "sha256": "1q15wx53zq6b9f567anrfmfpj04f3r6wz28w4237f9lg62yqhm9x"
   }
  },
+ {
+  "ename": "fanyi",
+  "commit": "f3cb0a07efb7a279f3e7a5d3ba5e6eed8daf88d2",
+  "sha256": "1yzqasw5wdnshd6s4w6rg5xk6rbd99ryqqj9vzxsnv71s59y5wyy",
+  "fetcher": "github",
+  "repo": "condy0919/fanyi.el",
+  "unstable": {
+   "version": [
+    20210820,
+    423
+   ],
+   "deps": [
+    "s"
+   ],
+   "commit": "5f4fd0dbee514bada012ab3ecc9c767b8910828e",
+   "sha256": "1lzmhn0bn6qjyq441bp39gq4wd1xvrcygzrfm6v6srywb6s34dm1"
+  }
+ },
  {
   "ename": "farmhouse-theme",
   "commit": "3b0d427db8ab66d2fe323366b0837595b3b59afa",
@@ -33526,11 +33692,11 @@
   "repo": "technomancy/fennel-mode",
   "unstable": {
    "version": [
-    20210724,
-    2039
+    20210817,
+    1612
    ],
-   "commit": "128702146298dad3f4d5409992e985fe670581d1",
-   "sha256": "12mvxziyrzgbmcg9kcqbscjld42ybl7km027m0kaln39awc0nb03"
+   "commit": "47152970a98734723b5086b5c774f50da34c0488",
+   "sha256": "1p9fi5rrqlcx9gg5gljdndmi318x0z5zzxryi1kbqkkc8119kbsg"
   },
   "stable": {
    "version": [
@@ -33867,20 +34033,20 @@
   "repo": "redguardtoo/find-file-in-project",
   "unstable": {
    "version": [
-    20210729,
-    5
+    20210813,
+    657
    ],
-   "commit": "136018df39520433840d67acbbf92908ab115532",
-   "sha256": "0rgvk4r1iy4kncmxvgzlgb39dsjvvmihnqwrjgkmzdqfx9891m02"
+   "commit": "f26f081f835165bfb05e247afbfbcbddf53236a5",
+   "sha256": "13vsmi02v1rv5h2m62s36dw21781nxsj9dj4hlaxfz2v5avmp00c"
   },
   "stable": {
    "version": [
     6,
-    0,
-    7
+    1,
+    1
    ],
-   "commit": "2f44af320b4e62053c5b6b523f69a8f16eaaa1c9",
-   "sha256": "1qkfijqr839y605ssyalr2v9n6b86hr64mxikc96lx6nzdyjyyl0"
+   "commit": "f26f081f835165bfb05e247afbfbcbddf53236a5",
+   "sha256": "13vsmi02v1rv5h2m62s36dw21781nxsj9dj4hlaxfz2v5avmp00c"
   }
  },
  {
@@ -34220,8 +34386,8 @@
     20210320,
     1244
    ],
-   "commit": "10b3aebc3d4411e6889f3428e8f097c0fbf8585c",
-   "sha256": "0c850rc9nnbvwf1sbp66xk6p246ylrfpqqhh6bcl7lm8b8v0kfzh"
+   "commit": "b611a8b269d28d226ed1e78fcc7a3120df20f74c",
+   "sha256": "0w2h538ljsccnw3a66dz1wpq2jxlq8mdgal2qlzx1dw7kdnxhx9n"
   },
   "stable": {
    "version": [
@@ -34270,8 +34436,8 @@
    "deps": [
     "cl-lib"
    ],
-   "commit": "80cf4529915c34d2d39b4d3410781a19ef264e9f",
-   "sha256": "193bwcsj42w07aj8k32zl895yp0kw4rgrphn10dd81jv5411r6ij"
+   "commit": "e967dd4ac98d777deeede8b497d6337634c06df4",
+   "sha256": "1hs51fb5m9asrzalkyldwlcnw7w6rhdwsspn846yc8s2yprphjz0"
   },
   "stable": {
    "version": [
@@ -34863,8 +35029,8 @@
   "repo": "flycheck/flycheck",
   "unstable": {
    "version": [
-    20210708,
-    1337
+    20210825,
+    1804
    ],
    "deps": [
     "dash",
@@ -34872,8 +35038,8 @@
     "pkg-info",
     "seq"
    ],
-   "commit": "21d52264aa80bfa4ede94c59e37a20fb6d033b0c",
-   "sha256": "1k2fqiy0aw30za8d8bhia996ab168j61m8h1s9zi7d5y32q1csnh"
+   "commit": "784f184cdd9f9cb4e3dbb997c09d93e954142842",
+   "sha256": "137zsivwh3i4b757hzwf5mhv5sg8j2jg7kg0cjphplwasqk70qm7"
   },
   "stable": {
    "version": [
@@ -35078,8 +35244,8 @@
    "deps": [
     "flycheck"
    ],
-   "commit": "2e386775f1a0eb5d80e5d70e98474ee32ecafb24",
-   "sha256": "1ai4p0s6wh4sp972fxkjlc4mn6ai1zc27zh4vm63rfrayri1g31z"
+   "commit": "53598158fa8b74d2e7efea6210edb274e1f0273c",
+   "sha256": "1gad7i7mw8yh3cg6d5gn1d5jbsnc73v7rcw2sjvif566x8k7n18z"
   },
   "stable": {
    "version": [
@@ -35860,15 +36026,16 @@
   "repo": "emacs-grammarly/flycheck-grammarly",
   "unstable": {
    "version": [
-    20210405,
-    1319
+    20210814,
+    1627
    ],
    "deps": [
     "flycheck",
-    "grammarly"
+    "grammarly",
+    "s"
    ],
-   "commit": "abab9e6fadccd6e239f3f7efd91b155c9d5cd716",
-   "sha256": "1y6v3d4xnlfqcvl5hc4b0y6san1mnf2mx6hcvlbxdphhf12hp560"
+   "commit": "c4b3c5b4889ee719b6dd0800305f9be869cfd7ec",
+   "sha256": "0sb8fvkzhc1f1p28mmplj2ld97v8lkpwz4frf62hn3jg21fzj7pk"
   },
   "stable": {
    "version": [
@@ -36409,8 +36576,8 @@
    "deps": [
     "flycheck"
    ],
-   "commit": "2f5f7502c1e422c1df5b347b8142d67d5cd5caa7",
-   "sha256": "11bhblr96s8a19sb7lnzrwgihqjcwdnajxr6kiplgqd0wsh2h07v"
+   "commit": "67d6216229337c9c020a8aecd6ae2417de29b5e8",
+   "sha256": "1hmh7pzv55c53n46ajvqc1r3sfkz60pa1iz7nms3fc97m7rnc1j8"
   },
   "stable": {
    "version": [
@@ -36977,14 +37144,14 @@
   "repo": "Raku/flycheck-raku",
   "unstable": {
    "version": [
-    20210316,
-    820
+    20210814,
+    903
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "4163c0dcc1447bc98bb20b835eb23cb68a638ba9",
-   "sha256": "0z19zz5dq0pjkzrjg2fbrh9szlgd0lq2j9wmkf4pzkrcb519kchn"
+   "commit": "50ac228e658a7f86efc298ee3ebd0b9706f083d0",
+   "sha256": "18wyd7w26wkdpvr76rhblh368dqly7dldkcd71ddjkdi10zas493"
   }
  },
  {
@@ -37785,14 +37952,15 @@
   "repo": "emacs-grammarly/flymake-grammarly",
   "unstable": {
    "version": [
-    20210403,
-    1349
+    20210814,
+    1628
    ],
    "deps": [
-    "grammarly"
+    "grammarly",
+    "s"
    ],
-   "commit": "06ba82495614f1dfaffb8894f57789156586448c",
-   "sha256": "1lc3nv7km5m19l673agh9rxv9afllf7sz4sv0brgp1sbmks1il3b"
+   "commit": "28888bc8d1c795e1b2d798fb5c6cdcc16571c73e",
+   "sha256": "0vm10sx3w3y110s0qkdiabqnf5fvfjixgnq456rbh8v30y1wgrkc"
   },
   "stable": {
    "version": [
@@ -37993,14 +38161,11 @@
   "repo": "turbo-cafe/flymake-kondor",
   "unstable": {
    "version": [
-    20200925,
-    1539
-   ],
-   "deps": [
-    "flymake-quickdef"
+    20210814,
+    1303
    ],
-   "commit": "72052b5ba827faf357608cf720a70221192a8282",
-   "sha256": "0h8dqk35r10pxx2w4swb3kij4y2vi17j9wfk978x8lf0wd3h3hsy"
+   "commit": "0058ef5167142a521825e824aced6229e4898ae9",
+   "sha256": "09f2xn309gyn0nrsf9hcpwprjyliiqlli3ll406gibgs5nh88hds"
   },
   "stable": {
    "version": [
@@ -38271,21 +38436,6 @@
    "sha256": "1xm5i658pf1lb4bfpy6zy5msanhia8r9j7v7rx72amkksja3hwnj"
   }
  },
- {
-  "ename": "flymake-proselint",
-  "commit": "481c3e415dd731b06747f8b2ee86ccc2536cfca2",
-  "sha256": "115x8syar7f3crw2pfdcmv60q92i9d270dxw0m251w3906rqhdj2",
-  "fetcher": "github",
-  "repo": "manuel-uberti/flymake-proselint",
-  "unstable": {
-   "version": [
-    20210621,
-    929
-   ],
-   "commit": "adf1ce7daf1380cb50f365a36548165fe4a32423",
-   "sha256": "1mmwq4b4idhbsygwjmn3fj67idixx4gaap9zfa0v4didahjsjsjh"
-  }
- },
  {
   "ename": "flymake-puppet",
   "commit": "302dbe34e7949da9c65e9c7bf2ab924db91b968f",
@@ -39184,8 +39334,8 @@
   "repo": "magit/forge",
   "unstable": {
    "version": [
-    20210727,
-    1934
+    20210822,
+    840
    ],
    "deps": [
     "closql",
@@ -39198,8 +39348,8 @@
     "transient",
     "yaml"
    ],
-   "commit": "34cbaa7b6a77ba2e4c6750f4f922d3e887c08c67",
-   "sha256": "1bpkzzkm3r0ylfk319k0dr03ikllhps65yir5i7ybwafddj8albp"
+   "commit": "a3e6f8aab16a8213cd389fe79d8c02300d26cab7",
+   "sha256": "0n6p63kfibpz4161wb2f6516ncv3h9algxlgdgrd5lsnn0ympr26"
   },
   "stable": {
    "version": [
@@ -39253,28 +39403,28 @@
   "repo": "lassik/emacs-format-all-the-code",
   "unstable": {
    "version": [
-    20210708,
-    1728
+    20210824,
+    1659
    ],
    "deps": [
     "inheritenv",
     "language-id"
    ],
-   "commit": "d60a763eaf716d17bf6b8dbff1cc8f54337bfeab",
-   "sha256": "12gvyr73ab6x4p5iadxdi61d3hwwfbxd9wm6vkja92glyqs2vvbf"
+   "commit": "06d4d9ee6dd79941d26798cc9754b9c9be87e932",
+   "sha256": "1bcqj4v5zrqs1ysvvnvar422c3xh1n5yvl1mg7rfwybd0l5pzc80"
   },
   "stable": {
    "version": [
     0,
-    4,
+    5,
     0
    ],
    "deps": [
     "inheritenv",
     "language-id"
    ],
-   "commit": "caa0269ce89789a702823041ca7b309ddaffb5ce",
-   "sha256": "1y5a704xbnvb46rp1ra9cjjazzs795hvh3p0di2hr5jsql0a0zwa"
+   "commit": "b18ed67a81b4d81d77f3bd7cf6e004e4e412b630",
+   "sha256": "1qy4qdvxsagzp8pav2jx29bz37xiwvm5lbwyfp8jlg59715z4cxq"
   }
  },
  {
@@ -39398,26 +39548,26 @@
   "repo": "rnkn/fountain-mode",
   "unstable": {
    "version": [
-    20210717,
-    906
+    20210807,
+    106
    ],
    "deps": [
     "seq"
    ],
-   "commit": "d2e0cb8f328a1219a3830f82fd01e789cac398b2",
-   "sha256": "04a5mwlxq43mk132j7v4gx9jiss2pah38rgk0dsc6pn00xjf4j9q"
+   "commit": "7de7159a58e0594c0120d66af78f65264f61ea5f",
+   "sha256": "0y7dd6qq4b95scj7fay4zzhkf0g0x89npylc4v1hz59b1yyylfqy"
   },
   "stable": {
    "version": [
     3,
     5,
-    0
+    1
    ],
    "deps": [
     "seq"
    ],
-   "commit": "91f4ad083fa620e6e6202460decc3280bd8e4e71",
-   "sha256": "0xlg5b0sa4qbv68sza23fr5khv36860jbhzfbcqcw1d420xllryx"
+   "commit": "7de7159a58e0594c0120d66af78f65264f61ea5f",
+   "sha256": "0y7dd6qq4b95scj7fay4zzhkf0g0x89npylc4v1hz59b1yyylfqy"
   }
  },
  {
@@ -39559,20 +39709,20 @@
   "repo": "tarsius/frameshot",
   "unstable": {
    "version": [
-    20210728,
-    1258
+    20210819,
+    2123
    ],
-   "commit": "63d42d913468cd0d75dcccb99e5517057fa34e25",
-   "sha256": "0ar5dxyxz7nwmh1b1rdiiy76fm43q0pxcpj5959pc7gqxbf5c1rh"
+   "commit": "029df561ef6572b1ab034490ac48d909d037ac1d",
+   "sha256": "1b6frjhv4gkix0yj6ibvjgaf4y2b94xq0x4y021v086sp5ifsh3g"
   },
   "stable": {
    "version": [
     0,
     2,
-    4
+    5
    ],
-   "commit": "1b5974f0cc7c2a34e5f9fab6b25578dad7df3dbf",
-   "sha256": "1rcx0la0njg3ij0xgw7l1wl8nlvdd0bj40v51wvmdybyiba7cdx6"
+   "commit": "029df561ef6572b1ab034490ac48d909d037ac1d",
+   "sha256": "1b6frjhv4gkix0yj6ibvjgaf4y2b94xq0x4y021v086sp5ifsh3g"
   }
  },
  {
@@ -39881,16 +40031,16 @@
   "repo": "waymondo/frog-jump-buffer",
   "unstable": {
    "version": [
-    20210308,
-    2316
+    20210809,
+    1702
    ],
    "deps": [
     "avy",
     "dash",
     "frog-menu"
    ],
-   "commit": "3481626cccea8e77e4eee79b05f99c9171559f7b",
-   "sha256": "1v7p3ln8jw3qm2ka0jl55wq9smal5k31rzsina9i8c5mcslml1l2"
+   "commit": "bed6c483445017698a1ec27fc61edeffefc004b2",
+   "sha256": "0yriw08f9crl2basr1a06m73kln8qk1w0n1ljcr4zr6j7ya1fcdf"
   }
  },
  {
@@ -39949,14 +40099,14 @@
   "repo": "fsharp/emacs-fsharp-mode",
   "unstable": {
    "version": [
-    20210331,
-    1931
+    20210807,
+    1417
    ],
    "deps": [
     "s"
    ],
-   "commit": "93b1fbc31d73286a18640a36fc2be87d1736e0f2",
-   "sha256": "0lq1izdlrkwp5xiqjp71adi12jy0xj3fsmn6fg2sv0451bwxghra"
+   "commit": "c90d762c0692cc43032291d37b8ca3201c3d49bd",
+   "sha256": "1zavk5aykd04143jqsyygnlxn4n86qvjcg267h9kiihsr8wh108r"
   },
   "stable": {
    "version": [
@@ -40176,14 +40326,14 @@
   "repo": "diku-dk/futhark-mode",
   "unstable": {
    "version": [
-    20200823,
-    1521
+    20210803,
+    1401
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "88e7bb1eefbe01f781cc4958bc0431fea90b7d93",
-   "sha256": "1srb3a7p0zgsjgbrdsyx7ql68ygg9h8y93781v4zjmzq4z9qfl8x"
+   "commit": "17f048c76bd1dc7f5893b04a14db2b850471f399",
+   "sha256": "0a8gdr0qh985jai75zqb81yjws6lxlfm811wxk939fsglafbxmxx"
   }
  },
  {
@@ -40622,19 +40772,19 @@
   "repo": "emacs-geiser/geiser",
   "unstable": {
    "version": [
-    20210428,
-    1942
+    20210808,
+    16
    ],
-   "commit": "4099dce8f5f17cce8f292cdf0bc1bf2e5cb6975c",
-   "sha256": "0s02443pxi49c8hmkk3g489ngb5bl95inraq3jabb6dh7gyxgkag"
+   "commit": "77d4c3a91c0acdb16cefa8a3e0efac3435aebdc0",
+   "sha256": "07g1zlf9kmfish2wa6m376xba0nv6n4spw8wbmr90a56xj0qpswc"
   },
   "stable": {
    "version": [
     0,
-    16
+    17
    ],
-   "commit": "803dfeb9414ed7b99c5d567170f32c97cafa1114",
-   "sha256": "0s02443pxi49c8hmkk3g489ngb5bl95inraq3jabb6dh7gyxgkag"
+   "commit": "77d4c3a91c0acdb16cefa8a3e0efac3435aebdc0",
+   "sha256": "07g1zlf9kmfish2wa6m376xba0nv6n4spw8wbmr90a56xj0qpswc"
   }
  },
  {
@@ -41709,27 +41859,27 @@
  },
  {
   "ename": "git-commit",
-  "commit": "cec5af50ae7634cc566adfbfdf0f95c3e2951c0c",
-  "sha256": "1i7122fydqga68cilgzir80xfq77hnrw75zrvn52mjymfli6aza2",
+  "commit": "2571aed58ce9c4df998588cbcffdde704f4dce54",
+  "sha256": "171spbjdgnphv1d108y2ivf09yaqfpg61sjc7gs62cwld4krk4l6",
   "fetcher": "github",
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20210702,
-    822
+    20210806,
+    1607
    ],
    "deps": [
     "dash",
     "transient",
     "with-editor"
    ],
-   "commit": "ad406cd28b4e08ddb6964c168c7c8dffb5debbc6",
-   "sha256": "10h3131a4zjnm90z73p6h8hh3iv8dgd4rd19vhrm05pbi1i6v7m8"
+   "commit": "5a0cf9aaa9acf53c68c0fe98883c081aa5e29dd3",
+   "sha256": "16ihqh9aqjgjs14p5i17bw0wrcc1kpzvj62fn7bk8almdy6ph4dn"
   },
   "stable": {
    "version": [
     3,
-    1,
+    2,
     1
    ],
    "deps": [
@@ -41737,8 +41887,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "143d95cced1ee793106d16da3a182dcc2dd01e88",
-   "sha256": "0sn4iiicmqfqmvi7zwii6qdp35k09kqn36rpalv0w1i4jcm6j9kk"
+   "commit": "b70f660e36c024fa9319ea0e2977e45ef3c6f3ac",
+   "sha256": "179mgh8l5p7fhfmbg5rz810mhbzsxqsxd66jdb2a68vsazs1jw2m"
   }
  },
  {
@@ -41818,11 +41968,11 @@
   "repo": "emacsorphanage/git-gutter",
   "unstable": {
    "version": [
-    20210703,
-    1007
+    20210730,
+    429
    ],
-   "commit": "35aa068bc2bd6ad8b0070d9f3948d30b76c2e939",
-   "sha256": "020hnz41hwwr7kr2d1cs8vhlzn2i8p1hvd8v9z79v7a54f7573b9"
+   "commit": "1003c8cbe2367482ad02422ace0a85a7d56d01d3",
+   "sha256": "1w2rlxn731jly7v8ks0w670i6351darkh75dvczic50116hfnwnv"
   },
   "stable": {
    "version": [
@@ -41935,16 +42085,16 @@
   "repo": "akirak/git-identity.el",
   "unstable": {
    "version": [
-    20210430,
-    1603
+    20210730,
+    1037
    ],
    "deps": [
     "dash",
     "f",
     "hydra"
    ],
-   "commit": "5b1191f79f1845d7144bd2a49ad25c49866456aa",
-   "sha256": "06ybkpaqicx3q5hdjz99v3isj1jhrpmg55wf054dzx6wpjy8na21"
+   "commit": "07f0846fcc92b6c2fdd61db8aa959effd0e23d9d",
+   "sha256": "1bk1cvll02348d7dwq6dzdm0ykbxf63p16jq8j07q148qm07yf0h"
   },
   "stable": {
    "version": [
@@ -42008,11 +42158,11 @@
   "repo": "sshaw/git-link",
   "unstable": {
    "version": [
-    20210504,
-    2207
+    20210815,
+    55
    ],
-   "commit": "0d2fd02c160cf2a09ca4b5b4ffa544833df5afed",
-   "sha256": "1ryb5hfdfv5iaakv74h5wnwislbc4b9ihjc32cy9sc4gizjvrrmp"
+   "commit": "c4cb0edc92013ae4e3660f94c0c0d4d13fca6ee6",
+   "sha256": "03gh9rgw5j4m1clsv97jj02ibmfwz0s4dhr0567g1jhavqm7ibl3"
   },
   "stable": {
    "version": [
@@ -42376,11 +42526,11 @@
   "repo": "TxGVNN/github-explorer",
   "unstable": {
    "version": [
-    20210718,
-    824
+    20210825,
+    1440
    ],
-   "commit": "98d759473ddfdddba0d82ff710aafc9ee6f0490b",
-   "sha256": "084scd1prj0i1ljz6l298a4yknqkj4rjl9yjvqmd605ac8ji3xh1"
+   "commit": "cd1186fb6ca7728c1cf2478ad3878a6401c65246",
+   "sha256": "0zfnqsw3918rfcfapzgfalrd5w6rhy01ym6ykdswrlv38zd9kjk6"
   },
   "stable": {
    "version": [
@@ -42587,11 +42737,11 @@
   "repo": "xuchunyang/gitignore-templates.el",
   "unstable": {
    "version": [
-    20200228,
-    1419
+    20210814,
+    144
    ],
-   "commit": "b147d1930645dda76dbd48fb6f4f7f790353de26",
-   "sha256": "17g66y8swy8pjkrv0in9bb1qbaq04ixn5wp6h7r54nfvjlnl1rza"
+   "commit": "d28cd1cec00242b688861648d36d086818b06099",
+   "sha256": "0x4pg4jpgmbvfw854ps9w3xgp8bgm7n7vmcvk3kp7h2s56l8s2xb"
   },
   "stable": {
    "version": [
@@ -42929,11 +43079,11 @@
   "repo": "jimhourihan/glsl-mode",
   "unstable": {
    "version": [
-    20200501,
-    2304
+    20210808,
+    1945
    ],
-   "commit": "b07112016436d9634cd4ef747f9af6b01366d136",
-   "sha256": "0bav9ipfm0vy26n74ngsmjzc7fsyqz6xmriadzx55s44h8p5dn1s"
+   "commit": "9b2e5f28e489a1f73c4aed734105618ac0dc0c43",
+   "sha256": "101y46bdxxgp58li66pwqn6c3skww72gkfmhxpps2v2ijxcvqkl9"
   }
  },
  {
@@ -43625,14 +43775,14 @@
   "repo": "s-kostyaev/go-gen-test",
   "unstable": {
    "version": [
-    20171023,
-    358
+    20210816,
+    1215
    ],
    "deps": [
     "s"
    ],
-   "commit": "44c202ac97e728e93a35cee028a0ea8dd6e4292c",
-   "sha256": "1vi5xsf0xbcbvapi20hsjangwyp38cbgi8kiccpmingnq2kp8ghs"
+   "commit": "35df36dcd555233ee1a618c0f6a58ce6db4154d9",
+   "sha256": "1r0cdpfrrz3lgkd7xzkw77c48w11l9maydm32rz27zpjgzgpakdp"
   }
  },
  {
@@ -44042,8 +44192,8 @@
     20210102,
     515
    ],
-   "commit": "1d7d647bb53a49fce03486eba90e97ccf35cf85a",
-   "sha256": "14ysgyg1cqn83ly6fkwpq7ysibz9pgwcmn9x6lzk38ynkwdwjyz2"
+   "commit": "d7e933095041aa32033d29f2c87d201b5b43c3b3",
+   "sha256": "1sa735x8m6c9a1wsavv1w2a3arkx3z7hyp9rkzqz55p2vn0z82vg"
   },
   "stable": {
    "version": [
@@ -44224,20 +44374,20 @@
   "repo": "io12/good-scroll.el",
   "unstable": {
    "version": [
-    20210712,
-    1206
+    20210820,
+    633
    ],
-   "commit": "fac87dd390ad2aabe48afaef950f7a2d9b3ce283",
-   "sha256": "0kmiv013aqc4ayap39xlx7swrx2m8m12dzpvy2fa035aaj42ylvr"
+   "commit": "bd369750d3aeb7e210c1c033569a53d0fda898c9",
+   "sha256": "0dkqipsbl7sl6j6asqv7y0md2kxx91n1k4hms7d4jbj4shka7hnz"
   },
   "stable": {
    "version": [
     2,
     0,
-    0
+    1
    ],
-   "commit": "fac87dd390ad2aabe48afaef950f7a2d9b3ce283",
-   "sha256": "0kmiv013aqc4ayap39xlx7swrx2m8m12dzpvy2fa035aaj42ylvr"
+   "commit": "8530d6697b1534de0146275c80faccae35fa36fa",
+   "sha256": "0x7ym7bgyr3qdw3bygbp47q4ybah6769y9zzj7c3dfxyqnihmnpv"
   }
  },
  {
@@ -44626,14 +44776,14 @@
     "magit-popup",
     "s"
    ],
-   "commit": "19e1a8188e003bae250ff6c40f61a31b638ce35d",
-   "sha256": "0iajd0qdcgh4vvl3f81z4r1pki9wkzy3hrywp1mmm5zhfncvhfis"
+   "commit": "ec5a4a7c63275875655d0fb57962ccefd68d39e5",
+   "sha256": "0zmam6s2vpdl88qd3h863gzy25m0g6bkmzrgib00807sj2i42704"
   },
   "stable": {
    "version": [
     0,
     26,
-    0
+    1
    ],
    "deps": [
     "dash",
@@ -44641,8 +44791,8 @@
     "magit-popup",
     "s"
    ],
-   "commit": "34586b6650fb19689755570628a558ca9ea7946a",
-   "sha256": "0a7bnw01j4fbhga5x00v5bbk38j2q7mg7ablz6kswlmarqwr4fm6"
+   "commit": "ec5a4a7c63275875655d0fb57962ccefd68d39e5",
+   "sha256": "0zmam6s2vpdl88qd3h863gzy25m0g6bkmzrgib00807sj2i42704"
   }
  },
  {
@@ -45008,28 +45158,28 @@
   "repo": "ifitzpatrick/graphql-doc.el",
   "unstable": {
    "version": [
-    20210530,
-    221
+    20210808,
+    8
    ],
    "deps": [
     "promise",
     "request"
    ],
-   "commit": "a60a646413fce528ecf42be3ee111b3f92d9f95b",
-   "sha256": "168yqaygyvrw05kip10azdcjsczahrsflg43vl6ki7ii6x595b5s"
+   "commit": "6ba7961fc9c5c9818bd60abce6ba9dfef2dad452",
+   "sha256": "0hb6nxyiz36r3ii8iava76cv0k4nckslli20q2iw8s1nszgwbxky"
   },
   "stable": {
    "version": [
     0,
     2,
-    0
+    1
    ],
    "deps": [
     "promise",
     "request"
    ],
-   "commit": "1623cdd887846057200579cfddc0fa1815d1af9c",
-   "sha256": "0nqx88ng72vvz1vl7hj1m77ncf9i0d4l3n1bab0kp90fmrgxa69p"
+   "commit": "6ba7961fc9c5c9818bd60abce6ba9dfef2dad452",
+   "sha256": "0hb6nxyiz36r3ii8iava76cv0k4nckslli20q2iw8s1nszgwbxky"
   }
  },
  {
@@ -45271,11 +45421,11 @@
   "repo": "seagle0128/grip-mode",
   "unstable": {
    "version": [
-    20210609,
-    1305
+    20210818,
+    623
    ],
-   "commit": "c0ca78990395245e5f742166047b04eeff63cf6a",
-   "sha256": "1pyi6l08j19d30dk66ign0gpjh9wv1l42jnbsapb5migghas558z"
+   "commit": "1c82e27beec629514a8039e22f4f7c649e77ee2b",
+   "sha256": "1hgwqk991cnvslqgmvpwgxavm6nhvgn2cig3r8jpwvmfyjlcbyql"
   },
   "stable": {
    "version": [
@@ -45410,8 +45560,8 @@
     20210617,
     1028
    ],
-   "commit": "b1d873cb6186e08c6f7ec782df989b01e955fb4d",
-   "sha256": "1rsixglxvc5a25v1pbyz23bngql84nvjn8673lmkhdcqcvd3s1hg"
+   "commit": "7efb041b826f15b10aa9cfb67b971fdc41064980",
+   "sha256": "175gfhi1621pclwvhbz2a8rramfb47v353x5hxjys1b0p848yk1l"
   },
   "stable": {
    "version": [
@@ -45764,6 +45914,21 @@
    "sha256": "13qy4x4ap43qm5w2vrsy6w01z2s2kymfr9qvlj2yri4xk3r4vrps"
   }
  },
+ {
+  "ename": "gumshoe",
+  "commit": "8683873034caef2ed9ee2a1f9f7753049929c8a4",
+  "sha256": "1xxlb0kkvbr7j1ic5c9vsg2qfy1w4bm7fmiby7pg1b6c6chaa8r7",
+  "fetcher": "github",
+  "repo": "Overdr0ne/gumshoe",
+  "unstable": {
+   "version": [
+    20210812,
+    1631
+   ],
+   "commit": "35a4b0f45437309a10e2c72e523012c2e2eded07",
+   "sha256": "16h691h1078m5gm1xqypiapr671i7phsc3kl196m8n3dqypwjj9m"
+  }
+ },
  {
   "ename": "guru-mode",
   "commit": "e60af6ccb902d8ef00cfecbb13cafebbe3b00d89",
@@ -46344,11 +46509,11 @@
   "repo": "haskell/haskell-mode",
   "unstable": {
    "version": [
-    20210622,
-    2049
+    20210816,
+    716
    ],
-   "commit": "98ba3922360199d5260d47f417f096730ad057c5",
-   "sha256": "1k7zs7vlbpyhizv4ff1mhagz1mvazmm4bvq215z9f871hhf6l7ff"
+   "commit": "333205066754348b3dd47c5ce834757dd1bbdf48",
+   "sha256": "1dd79bhvqcz2jwwki6q99815a99agadqk2dbbn7ib4s135xy4fyb"
   },
   "stable": {
    "version": [
@@ -46678,16 +46843,16 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20210729,
-    1510
+    20210822,
+    1700
    ],
    "deps": [
     "async",
     "helm-core",
     "popup"
    ],
-   "commit": "2c6839f32afc5056b1045f21a1b9771452dfa8f9",
-   "sha256": "0mj1nywzhrj6arw5gnqfk72d0q9im1b2xssp7i10agg2isyfrc98"
+   "commit": "64b8def85cab9550db0cff3eebaec09d80793a8c",
+   "sha256": "0bv0mb2dmw84jgmjr79r60276xcxw5lszw3k4a70d1fshmsc0sds"
   },
   "stable": {
    "version": [
@@ -47586,14 +47751,14 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20210716,
-    1933
+    20210822,
+    952
    ],
    "deps": [
     "async"
    ],
-   "commit": "2c6839f32afc5056b1045f21a1b9771452dfa8f9",
-   "sha256": "0mj1nywzhrj6arw5gnqfk72d0q9im1b2xssp7i10agg2isyfrc98"
+   "commit": "64b8def85cab9550db0cff3eebaec09d80793a8c",
+   "sha256": "0bv0mb2dmw84jgmjr79r60276xcxw5lszw3k4a70d1fshmsc0sds"
   },
   "stable": {
    "version": [
@@ -47879,6 +48044,25 @@
    "sha256": "183vj5yi575aqkak19hl8k4mw38r0ki9p1fnpa8nny2srjyy34yb"
   }
  },
+ {
+  "ename": "helm-dogears",
+  "commit": "2a551c7b122dbaca845a0bc0a86137b37521c59e",
+  "sha256": "184l6s2j2fr2z68d275bwgm9rcfz46y1svbwlghran9m7f114518",
+  "fetcher": "github",
+  "repo": "alphapapa/dogears.el",
+  "unstable": {
+   "version": [
+    20210822,
+    2106
+   ],
+   "deps": [
+    "dogears",
+    "helm"
+   ],
+   "commit": "c0fa3f6318c660234e77b108f8486dfc39869071",
+   "sha256": "0bafs58xrlwk2f8swykwhvs1wilvbm2593gjmvdrwhy4hwg0n6f2"
+  }
+ },
  {
   "ename": "helm-emmet",
   "commit": "acbc5e9fab159ad2d63b10c0fa6ac18636bb2379",
@@ -49467,14 +49651,14 @@
   "repo": "emacs-helm/helm-mu",
   "unstable": {
    "version": [
-    20210104,
-    1214
+    20210816,
+    913
    ],
    "deps": [
     "helm"
    ],
-   "commit": "392a8c11ab27b625d9f863cdde14e09893401b15",
-   "sha256": "1l7l75g6sg8fhsd98pfc5qw6w05qq08ilvy6bpaxfz50g81saypg"
+   "commit": "b85019d01815a4b58d6016c3a30fefa60d8363f2",
+   "sha256": "0dld66r7z525y1b22liq2j8fz248ghj8pxfid66508jpxhh71np3"
   }
  },
  {
@@ -51326,6 +51510,24 @@
    "sha256": "1s8q97pra27bacvm5knj0sjgj7iqljlhxqiniaw8ij8w4fhcdh93"
   }
  },
+ {
+  "ename": "help-find",
+  "commit": "2635dfe9bb83463c2d05bb8b59e714f5df0f61aa",
+  "sha256": "0zmrs414djazm3kzzqqj56ama2iids4m166d9h09xdj6nxm00zrq",
+  "fetcher": "github",
+  "repo": "duncanburke/help-find",
+  "unstable": {
+   "version": [
+    20210822,
+    1704
+   ],
+   "deps": [
+    "dash"
+   ],
+   "commit": "b1d15676c5bc348821256ffa5aaea308f6f28ad4",
+   "sha256": "0pz6wxw0p4d5zfz2mb9f7mg6k25iqhik428yia3n77ra80jx8ncr"
+  }
+ },
  {
   "ename": "help-find-org-mode",
   "commit": "572003398d1bba572fa9f6332b25ade9306bf718",
@@ -51934,20 +52136,20 @@
   "url": "https://git.sr.ht/~tsdh/highlight-parentheses.el",
   "unstable": {
    "version": [
-    20210420,
-    1924
+    20210821,
+    1957
    ],
-   "commit": "891538de31524956136e1419e1206af0c8befe02",
-   "sha256": "08l5gb73ibs1mmfifnks5gxrcg8x8azw9g10jj2f8vn8viwwa7m0"
+   "commit": "98178e79a92515fcacd278fb486702dedde0bed3",
+   "sha256": "02psp4sfirvab6bv9nylfqqfrmmz87wv8x1sf8bmrrqqk0rwn37p"
   },
   "stable": {
    "version": [
     2,
     0,
-    3
+    4
    ],
-   "commit": "891538de31524956136e1419e1206af0c8befe02",
-   "sha256": "08l5gb73ibs1mmfifnks5gxrcg8x8azw9g10jj2f8vn8viwwa7m0"
+   "commit": "8d43acc799328023ea1ca687122bbf8f068b4989",
+   "sha256": "0i3fcrkkwalgcb9whw6gjcl5f4yr7vd4vp450i8lj9nab22p7mqc"
   }
  },
  {
@@ -52614,15 +52816,15 @@
   "repo": "dunn/homebrew-mode",
   "unstable": {
    "version": [
-    20200205,
-    224
+    20210820,
+    1735
    ],
    "deps": [
     "dash",
     "inf-ruby"
    ],
-   "commit": "8c04b040656dc99719efd7663c10f26f74df4a47",
-   "sha256": "0hqpj9fqq0b4nj7ya93jgkagafixqkinyr7qj8dsy2j1q458ynzf"
+   "commit": "78e20613674247a65483f89a7912111e3ce4b9b0",
+   "sha256": "0snclyby8y2k7ps1qrbb18sx3d8h3dkw0d81sg1kxhlwddpp6n8y"
   },
   "stable": {
    "version": [
@@ -52718,6 +52920,21 @@
    "sha256": "17k4j4q19l4ahxlzzic1jlbbh7l378j9vgnrcrvpm0lxa9ipclk0"
   }
  },
+ {
+  "ename": "hotfuzz",
+  "commit": "8dfb52c062e2195ba51b5670114980bf108aee8b",
+  "sha256": "04w3cw5h741dsx5xlqkdisw6kr6l7939x1vf2kns2k143qdcjxqf",
+  "fetcher": "github",
+  "repo": "axelf4/hotfuzz",
+  "unstable": {
+   "version": [
+    20210731,
+    821
+   ],
+   "commit": "c09ee50c337a56114834b66ab3475985e3099d06",
+   "sha256": "1bl99zr75cbknvx1iilw7zjzzmpcv3h541jsz7cz8si1s4dcyhcq"
+  }
+ },
  {
   "ename": "hound",
   "commit": "90cfc34eb4e8be7bf887533b85feba91131a435b",
@@ -52803,16 +53020,16 @@
   "repo": "thanhvg/emacs-howdoyou",
   "unstable": {
    "version": [
-    20210707,
-    1513
+    20210816,
+    507
    ],
    "deps": [
     "org",
     "promise",
     "request"
    ],
-   "commit": "4943a4ef8d242952ade64903a05c13094de2fbf0",
-   "sha256": "1fgg1jcnihx3akp7r0fvwdx71ldl2apbw6xa591f6r5slvh179gn"
+   "commit": "4f3d70009c1368174355ca7a5eb1259f18ec5f34",
+   "sha256": "0j8i6c21jzdc88bvdsbshxgv62wvl95kham5w6kfkrlj0ld8i8yg"
   }
  },
  {
@@ -52979,19 +53196,19 @@
   "repo": "hniksic/emacs-htmlize",
   "unstable": {
    "version": [
-    20200816,
-    746
+    20210825,
+    2150
    ],
-   "commit": "49205105898ba8993b5253beec55d8bddd820a70",
-   "sha256": "0caw0wwbscfr4a9ynfabrpkvgibf0hlrkwisib82nhcqcaanf962"
+   "commit": "dd27bc3f26efd728f2b1f01f9e4ac4f61f2ffbf9",
+   "sha256": "0kzkspq9cqdz9z6vibx39kpci07fpwm399nl9bpykc1vbj8cm44f"
   },
   "stable": {
    "version": [
     1,
-    55
+    56
    ],
-   "commit": "682edbf751f5c255bfd4af0eb714a8bce0737cec",
-   "sha256": "0gi3xshscpa53qrj8yplfsqahcilc2ybcc2p7gnh5nbnf2n1n97x"
+   "commit": "ed220b1f3be1f898e3cfd628196b16d25a65cb5f",
+   "sha256": "14m8si49br62lgx7asdyp9jysq0v6midrfk32sxy521ydqmqr3c1"
   }
  },
  {
@@ -53187,8 +53404,16 @@
   "repo": "humanoid-colors/emacs-humanoid-themes",
   "unstable": {
    "version": [
-    20210721,
-    2022
+    20210819,
+    811
+   ],
+   "commit": "3a157bab0493fe0654de0324ec59eef9b3d15202",
+   "sha256": "0jm81nax0r4h82gd7pbvxpf2nb7ynmxq099103y0s5xhy1cx6v8l"
+  },
+  "stable": {
+   "version": [
+    0,
+    2
    ],
    "commit": "d140638360a3eb1bf8f17877bd888f898df63ec0",
    "sha256": "1lybjbbcjsry20p6jzmkg2h7am7hcgfhjkdmby9pk4whnhk9l4lh"
@@ -53305,11 +53530,11 @@
   "repo": "Riyyi/emacs-hybrid-reverse",
   "unstable": {
    "version": [
-    20210630,
-    1155
+    20210806,
+    1955
    ],
-   "commit": "e59c8392938235ca8d95306aa1c3f1591a43fb45",
-   "sha256": "0vrdd4w9v07g6092sva8br0n3dlf1n9gj8y56k13a1wn9hwi2wp3"
+   "commit": "cb784a69e60938efe14b48130558f1bb1af92d3c",
+   "sha256": "06wibm3xc5mbpq2ha3ssiwczq7c2660dqwkmpbnsqarx2s4v2km5"
   }
  },
  {
@@ -54325,8 +54550,8 @@
     "cl-lib",
     "prop-menu"
    ],
-   "commit": "be578820a7e14cb4264a63eac272800a3540a7f3",
-   "sha256": "174xlr36n8iv8gmapmfy55jgppmbck0m51yhni35674f50q8200y"
+   "commit": "3cc9361b4c0ca88fd3ba218633ea1edeae18d6fe",
+   "sha256": "04zj69lwjcwz0dmmwz84lfr3w0cdca94pv69ldvik4qh685cd0n9"
   },
   "stable": {
    "version": [
@@ -54364,11 +54589,11 @@
   "repo": "victorhge/iedit",
   "unstable": {
    "version": [
-    20210612,
-    546
+    20210812,
+    735
    ],
-   "commit": "3247f3029a4e309c71a5b066fa4299d4cbb79fbc",
-   "sha256": "1w6apgfs4zgcqpcn3qgf0ncx46m6sz7vr4ln00s626ll0c4lhnys"
+   "commit": "2f504c966e7f640dcd6ecbf40a6a1a05ea286de0",
+   "sha256": "08lgv18584ksgkz0r39vc6xfjid93v0z3wbds38iynaayimr3p68"
   },
   "stable": {
    "version": [
@@ -54622,8 +54847,8 @@
     20210423,
     731
    ],
-   "commit": "01bf1e1101ac9cd34bfda7016ce0f82f97a3de35",
-   "sha256": "08w76awwg1g7n67b2rvbwg0i366zshqnhvlp6zyfagjg2bz5gdmf"
+   "commit": "a90183954522876ebbf1ce96d88b80e6a31b9d34",
+   "sha256": "1dwa6gvq17p7cj09rf0zwgg6bydny4g7i8mqymfic20vjw2pbmn1"
   }
  },
  {
@@ -55185,14 +55410,14 @@
   "repo": "clojure-emacs/inf-clojure",
   "unstable": {
    "version": [
-    20210723,
-    718
+    20210811,
+    645
    ],
    "deps": [
     "clojure-mode"
    ],
-   "commit": "c23c55e662c16ec94e684b2ec9611e78531921a8",
-   "sha256": "070h1j2axc40c3j8q6kji4avjpns65hj5kjb8a7pv5xiac9j50cy"
+   "commit": "38e7dc1829646b93473c31d704bda0dee6644a38",
+   "sha256": "1g2dacwf8dnm289y7cpy3vpdyp6qndwg52nvgdxzsbg9xx7wdz72"
   },
   "stable": {
    "version": [
@@ -55245,11 +55470,11 @@
   "repo": "J3RN/inf-elixir",
   "unstable": {
    "version": [
-    20210722,
-    1310
+    20210731,
+    2030
    ],
-   "commit": "59b7126540bb848d3a38ccff71e85f3cc0cef39d",
-   "sha256": "1jdc4daydjzrmk07b8a45adrwjaifnwyn9gfi16yl7bn3wx6zcvq"
+   "commit": "404f88530975e3540f357f6a4f96c864bd19065b",
+   "sha256": "14hz77f4sjq0pjr22fp77sk5kh6074qs493aiwc900b1apzh47jk"
   },
   "stable": {
    "version": [
@@ -56465,11 +56690,11 @@
   "repo": "abo-abo/swiper",
   "unstable": {
    "version": [
-    20210727,
-    1907
+    20210730,
+    1743
    ],
-   "commit": "031d4d051da1d8fd20f0f46e8df66c426bf3174c",
-   "sha256": "16hsnh0l51vayr7a8h4y9h63pw0w5kzsdwhk90bypf2fpjgqdx94"
+   "commit": "7cdde66c95d5205287e88010bc7a3a978c931db0",
+   "sha256": "0pvgh4krym43vcyiq4bsjl63gg795jlqh6kaa6llsv1awvywfqww"
   },
   "stable": {
    "version": [
@@ -56496,8 +56721,8 @@
     "avy",
     "ivy"
    ],
-   "commit": "031d4d051da1d8fd20f0f46e8df66c426bf3174c",
-   "sha256": "16hsnh0l51vayr7a8h4y9h63pw0w5kzsdwhk90bypf2fpjgqdx94"
+   "commit": "7cdde66c95d5205287e88010bc7a3a978c931db0",
+   "sha256": "0pvgh4krym43vcyiq4bsjl63gg795jlqh6kaa6llsv1awvywfqww"
   },
   "stable": {
    "version": [
@@ -56632,15 +56857,15 @@
   "repo": "franburstall/ivy-emms",
   "unstable": {
    "version": [
-    20200629,
-    801
+    20210817,
+    1300
    ],
    "deps": [
     "emms",
     "ivy"
    ],
-   "commit": "6f547f9f3dcbf0d5b88595760b3505c7195dc96b",
-   "sha256": "0bqn0hqdrw8psc8r6xcx6dxrjy7llkfpm0fd1k6ra4ybncgaznfg"
+   "commit": "dfde98c3bdad8136709eac8382ba048fafdcc6ac",
+   "sha256": "0h7f9yj2dx36pjqdf6n803xhv7m96xgj11hi59kh1rvr8d28pgm0"
   }
  },
  {
@@ -56864,8 +57089,8 @@
     "hydra",
     "ivy"
    ],
-   "commit": "031d4d051da1d8fd20f0f46e8df66c426bf3174c",
-   "sha256": "16hsnh0l51vayr7a8h4y9h63pw0w5kzsdwhk90bypf2fpjgqdx94"
+   "commit": "7cdde66c95d5205287e88010bc7a3a978c931db0",
+   "sha256": "0pvgh4krym43vcyiq4bsjl63gg795jlqh6kaa6llsv1awvywfqww"
   },
   "stable": {
    "version": [
@@ -58216,8 +58441,8 @@
     20210512,
     2301
    ],
-   "commit": "c3548cac4c4d2caffb750391b2d7d88c3892d139",
-   "sha256": "06328yfj7g575dyxa7a17hwbas3ly45hikrax6qzy64zsakp9gx2"
+   "commit": "c5cc024a06684b91da9bb05fecf681426596af5e",
+   "sha256": "1qkkqqq4r5j10s4q17r2r4ryim0gpknr5h512jj9yk52a77q1g7d"
   }
  },
  {
@@ -59033,11 +59258,11 @@
   "repo": "JuliaEditorSupport/julia-emacs",
   "unstable": {
    "version": [
-    20210323,
-    612
+    20210824,
+    747
    ],
-   "commit": "fe6f6f7a80f8d60ecffa5b2cb43667bb9dc11705",
-   "sha256": "0afgdga2p7ipdimvi2xncmqxv87x2khg603iifyylfq26wyxscr7"
+   "commit": "a1ba9a03a4b18a0d9536753efee623ab7afca596",
+   "sha256": "0czmvm7nm91n9kg5cv6rc5wcw6vwyqfq2fr8lrm4dfzrwvf99204"
   },
   "stable": {
    "version": [
@@ -59104,8 +59329,8 @@
   "repo": "gcv/julia-snail",
   "unstable": {
    "version": [
-    20210728,
-    523
+    20210818,
+    310
    ],
    "deps": [
     "dash",
@@ -59114,16 +59339,14 @@
     "spinner",
     "vterm"
    ],
-   "commit": "7652679de3118c10659fdc492d67ec097e9ef46e",
-   "sha256": "1n41bvrrnqgj3qijdn4s7zac4xrfvyh759q99agycbsm1xdpkrvj"
+   "commit": "5b95b278772de8339ac198fe6eaadb0427d680fb",
+   "sha256": "11spibld7dyggr38hzkrd05lmdf847d57cc9qyk01mb3bli21vxd"
   },
   "stable": {
    "version": [
     1,
-    0,
-    0,
-    -1,
-    6
+    1,
+    4
    ],
    "deps": [
     "dash",
@@ -59132,8 +59355,8 @@
     "spinner",
     "vterm"
    ],
-   "commit": "03b4296ba7151963eb3c850f3314b02644101f51",
-   "sha256": "1jgs0pz8bzqg8116kyw3z7jwbf6karrl89ks028q091ylc00nm8b"
+   "commit": "5b95b278772de8339ac198fe6eaadb0427d680fb",
+   "sha256": "11spibld7dyggr38hzkrd05lmdf847d57cc9qyk01mb3bli21vxd"
   }
  },
  {
@@ -59333,20 +59556,20 @@
   "repo": "leon-barrett/just-mode.el",
   "unstable": {
    "version": [
-    20210311,
-    2359
+    20210818,
+    1526
    ],
-   "commit": "45c248fe72d4a15c5a9f26bc0b27adb874265f53",
-   "sha256": "065nnm4r6n83lbsn47idrxn3j1vpwnik683fgc4afhi5mm4ij89b"
+   "commit": "8cf9e686c8c7bb725c724b5220a4a3ed17d005d0",
+   "sha256": "0i280w7nv6zdzpwsyc9njlz5n75awqgpmmh3wklzrfh7mh1vzp89"
   },
   "stable": {
    "version": [
     0,
     1,
-    4
+    5
    ],
-   "commit": "8c0d9bec38f717be1549e74839360e35587739e0",
-   "sha256": "1568fwh6y9584lyx57iq9ncw0xn4j1ywdbq38sk9hlpgbpsy8ln4"
+   "commit": "8cf9e686c8c7bb725c724b5220a4a3ed17d005d0",
+   "sha256": "0i280w7nv6zdzpwsyc9njlz5n75awqgpmmh3wklzrfh7mh1vzp89"
   }
  },
  {
@@ -59678,15 +59901,15 @@
   "repo": "ogdenwebb/emacs-kaolin-themes",
   "unstable": {
    "version": [
-    20210727,
-    1225
+    20210814,
+    1741
    ],
    "deps": [
     "autothemer",
     "cl-lib"
    ],
-   "commit": "1e6d02784a1c1e9f537b45aa487ee16885283b60",
-   "sha256": "1prs055mx64ck6dhwsj5xx0pk90mhw0vbinxwr2chn68zkzyvf6g"
+   "commit": "716aae7e64637e1a7fdeed8ef5b278512b8076f9",
+   "sha256": "0h7ipf2n9bbp6k1qda1g634gvjx2p3x2g4nkf8473iihk8960k1p"
   },
   "stable": {
    "version": [
@@ -60030,10 +60253,10 @@
    "version": [
     1,
     1,
-    0
+    1
    ],
-   "commit": "a12ef1fb480b56c34c92f48fc7f7aa8a1d7c4c4b",
-   "sha256": "0093v1c5nl2bh1lvccqq6fzpgjald3yypp87dsim982aywl2vlv1"
+   "commit": "04ba7519f34421c235bac458f0192c130f732f12",
+   "sha256": "09xr0h2ag3pzlz455gv5h915vn1dz56gqx61jx3n7fc4a794pqxw"
   }
  },
  {
@@ -60375,8 +60598,8 @@
    "deps": [
     "cl-lib"
    ],
-   "commit": "388067e764bf3922234196e2e9dd9e8f664c634d",
-   "sha256": "0rxzl3rsa45jq8b8bjirsc6yry95zxlyp81v5r4hkvgyxqhcp3c1"
+   "commit": "534300796d5dc528462e2d5deb4c7a8932936909",
+   "sha256": "1kf4vbv2n2n5jp1qk1hh4f744h26h5283k0x6arpdpx5z7n9acqm"
   },
   "stable": {
    "version": [
@@ -60487,8 +60710,8 @@
     20210318,
     2106
    ],
-   "commit": "a55ad400a52e038f110df10d8f3c1e822b90f76c",
-   "sha256": "06kwhj190k7g5hqy9ibgphf1xrhkhzp36d0d3kqbqkdfc4jx7xaj"
+   "commit": "49ef9ff24bf8f545243a30b1e49192d73c1b41f7",
+   "sha256": "0hs4d5fw1ic8vvzqiq7skb8ag2rdshmz71m2swl38s1bkhnbjbac"
   },
   "stable": {
    "version": [
@@ -60508,28 +60731,26 @@
   "repo": "stardiviner/kiwix.el",
   "unstable": {
    "version": [
-    20210724,
-    1237
+    20210811,
+    31
    ],
    "deps": [
-    "elquery",
     "request"
    ],
-   "commit": "71e770ce1e9994cf3e035cbcc7a2f26b1922323c",
-   "sha256": "0m6insjzl4hc00ank3i5f7y3mq734cbz085yfkm79vziy5j1i2bc"
+   "commit": "7d6039fa5d5d7561f42c4c2a93c698468ed34e70",
+   "sha256": "0g99qkch22ws3d8qwp91v0mysjh295bag1ak3bdl8q7rl015p9ik"
   },
   "stable": {
    "version": [
     1,
     1,
-    0
+    3
    ],
    "deps": [
-    "elquery",
     "request"
    ],
-   "commit": "e191c312e5c9343fd9601c45a8ccd017479ee475",
-   "sha256": "1lsbd2qjmpbk474n19s9mq2n1i5sdg6jrnbpja6vdmn3a28c5wj7"
+   "commit": "7d6039fa5d5d7561f42c4c2a93c698468ed34e70",
+   "sha256": "0g99qkch22ws3d8qwp91v0mysjh295bag1ak3bdl8q7rl015p9ik"
   }
  },
  {
@@ -60840,16 +61061,18 @@
   "repo": "kubernetes-el/kubernetes-el",
   "unstable": {
    "version": [
-    20210714,
-    1307
+    20210825,
+    1458
    ],
    "deps": [
     "dash",
     "magit-popup",
-    "magit-section"
+    "magit-section",
+    "transient",
+    "with-editor"
    ],
-   "commit": "ffdae05d4d0e83be5c6884326b69a8ca83f2ae2b",
-   "sha256": "1fjrl2w3gp5mbdg6mkw23h9zfn2h8rdmxgyw80p0jpm0b31yq1i0"
+   "commit": "96d9a6f1ab673a014fa9d84763ab6568ef2b9849",
+   "sha256": "06smpnwv5jj335fx2acgh28dlpa2h631l9qwmd3gi47q5x6yyshq"
   },
   "stable": {
    "version": [
@@ -60874,15 +61097,15 @@
   "repo": "kubernetes-el/kubernetes-el",
   "unstable": {
    "version": [
-    20210628,
-    2003
+    20210825,
+    258
    ],
    "deps": [
     "evil",
     "kubernetes"
    ],
-   "commit": "ffdae05d4d0e83be5c6884326b69a8ca83f2ae2b",
-   "sha256": "1fjrl2w3gp5mbdg6mkw23h9zfn2h8rdmxgyw80p0jpm0b31yq1i0"
+   "commit": "96d9a6f1ab673a014fa9d84763ab6568ef2b9849",
+   "sha256": "06smpnwv5jj335fx2acgh28dlpa2h631l9qwmd3gi47q5x6yyshq"
   },
   "stable": {
    "version": [
@@ -61014,14 +61237,14 @@
   "stable": {
    "version": [
     0,
-    1,
+    2,
     0
    ],
    "deps": [
     "seq"
    ],
-   "commit": "518203abc6cee13c73c2d91282354ed59f00f15e",
-   "sha256": "1s3fndzjhz0xvbhdb0y7raa7zqrpws1xm79blgfcxcrv2fbmbzan"
+   "commit": "02b1afad2c5649221abada2d938ef3736e020a96",
+   "sha256": "0idzyx6pxn8s78my9b4qjxz6561w6bzjvbp3yv267piyjgvwnzpc"
   }
  },
  {
@@ -61032,16 +61255,16 @@
   "repo": "tecosaur/LaTeX-auto-activating-snippets",
   "unstable": {
    "version": [
-    20210607,
-    1851
+    20210819,
+    1935
    ],
    "deps": [
     "aas",
     "auctex",
     "yasnippet"
    ],
-   "commit": "d6cd35d57ed9cd1728913ee75e42f575f090c3b9",
-   "sha256": "0i571idikvgryyar4sskl9k31jrn88cax7gm18mm6yfjq33ivk18"
+   "commit": "af78f6a6eec6f2f1096ed9b72fc0570458365423",
+   "sha256": "1aw534hw7s0iijsyzzf4k496xjrx983whxvy13n7yqdmzqp728fz"
   },
   "stable": {
    "version": [
@@ -61268,25 +61491,25 @@
   "repo": "lassik/emacs-language-id",
   "unstable": {
    "version": [
-    20210708,
-    1719
+    20210822,
+    412
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "5ac941a38b193d680df6bb9e96b0508a33bb3133",
-   "sha256": "0vxvlvw6zmr2cn6vhci22yyn77n22pr2r4wmscm8j4693kdcqbdj"
+   "commit": "9efcd0f699bd7f1a55db7a62c8f1b547c6aeddb6",
+   "sha256": "1r2krv7a0gz5xpss17a15cdj004s0g4qrlqm4qascc1f5p9fgd9x"
   },
   "stable": {
    "version": [
     0,
-    14
+    16
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "5ac941a38b193d680df6bb9e96b0508a33bb3133",
-   "sha256": "0vxvlvw6zmr2cn6vhci22yyn77n22pr2r4wmscm8j4693kdcqbdj"
+   "commit": "9efcd0f699bd7f1a55db7a62c8f1b547c6aeddb6",
+   "sha256": "1r2krv7a0gz5xpss17a15cdj004s0g4qrlqm4qascc1f5p9fgd9x"
   }
  },
  {
@@ -61673,16 +61896,16 @@
   "repo": "conao3/leaf-convert.el",
   "unstable": {
    "version": [
-    20201012,
-    41
+    20210816,
+    1103
    ],
    "deps": [
     "leaf",
     "leaf-keywords",
     "ppp"
    ],
-   "commit": "c5bce825e4a171076c8f93692111979bcb428cdc",
-   "sha256": "09g4ibd0afdv54cim45ab69cc7zsmx8n0100wqwakmhvpq8g4kf6"
+   "commit": "da86654f1021445cc42c1a5a9195f15097352209",
+   "sha256": "14pvdkknbng44frlf8accpqd1bc9j99x7xjymgrdbyczbq2srv4n"
   }
  },
  {
@@ -61712,14 +61935,14 @@
   "repo": "conao3/leaf-keywords.el",
   "unstable": {
    "version": [
-    20210711,
-    156
+    20210816,
+    1107
    ],
    "deps": [
     "leaf"
    ],
-   "commit": "f46311f8e7e5ce0d5af928fea99111b3c86de7ce",
-   "sha256": "1qlg6n5yaagq97x3c2r58pcblk0gz4bysg3cgm5iq3sq9lpf3h2n"
+   "commit": "849b579f87c263e2f1d7fb7eda93b6ce441f217e",
+   "sha256": "00fnkk6hl9l64dgmkhsqibhna7gdpazs4j28f7833n1dmg626ki6"
   },
   "stable": {
    "version": [
@@ -61864,11 +62087,11 @@
   "repo": "pfitaxel/learn-ocaml.el",
   "unstable": {
    "version": [
-    20210527,
-    1449
+    20210820,
+    2243
    ],
-   "commit": "b8ba2a0bf56b751f077f13137a1904d66061a4d0",
-   "sha256": "0cc9s00flbih3kkbkan7xfqlv5qq9j4cz52ljj4xyxbf51r2lh0z"
+   "commit": "bcc48c818e34d518a0513e9d2c26fd92b3989c27",
+   "sha256": "1bv57ymdfs848347ckcl0c7jxdjzs12hpg7mcdih04yrlbvxrhq1"
   }
  },
  {
@@ -62215,15 +62438,15 @@
   "repo": "alhassy/lf",
   "unstable": {
    "version": [
-    20210729,
-    229
+    20210808,
+    1921
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "54994d4db09d879c247db9aecdc0b6f27dcb7e6a",
-   "sha256": "0slv6ix6z0pnwr4rphpyy0fk0ff0bx0h6vqb8qjf85gnwz8l6dwr"
+   "commit": "35db92ca765a0544721fdeea036d77b7d192d083",
+   "sha256": "0c22347dfrjdrn0cn4bqqsw8gd1663hkgycxkfivpyg0d734g5nq"
   }
  },
  {
@@ -62237,8 +62460,8 @@
     20210603,
     1241
    ],
-   "commit": "8b73426766029eb541b69f49cc49b9dfa1c616be",
-   "sha256": "101mpzj38w6cng09aq5rq4ly4a0p9zgr8jmbvlkf12i8k03lsfsv"
+   "commit": "f39ec6a9b93f09e1a49ee84405d1e03e04adc7cf",
+   "sha256": "0ri06q30z699amw7a94a14ccf83zx547przviqw0wla3l2xaw26j"
   },
   "stable": {
    "version": [
@@ -62388,6 +62611,24 @@
    "sha256": "0krxhcay5s9s7i41q7ga5skj31vaz2qx3djcrlwajf203bl8j4m9"
   }
  },
+ {
+  "ename": "librera-sync",
+  "commit": "94c396858f0958e0c211de01aaa8971f2c09d398",
+  "sha256": "03vqm8rkjcgdzk8ywyvkxrxvpijrg2938zwp955rlgc0blbbra14",
+  "fetcher": "github",
+  "repo": "jumper047/librera-sync",
+  "unstable": {
+   "version": [
+    20210810,
+    529
+   ],
+   "deps": [
+    "f"
+   ],
+   "commit": "b36ab4f3d8c9df1ed28d78b7d517e90195c97244",
+   "sha256": "0qmpk52j4fq5rp2kmsm9z8i97x6p458h2xvb53kv03r69ncxc595"
+  }
+ },
  {
   "ename": "lice",
   "commit": "2508699ebfc846742940c5e4356b095b540e2405",
@@ -62485,17 +62726,17 @@
     20210303,
     1751
    ],
-   "commit": "ec85691c073f0c3cb5a96d3716c70a93ff207faf",
-   "sha256": "0319awqqr6wv05wwqkhi3wwdj0rv76h3j92dml3mr9nna4lcdaqa"
+   "commit": "c66377f83a7b178b6e6d8bef5c844420c47ecbdd",
+   "sha256": "083a97h9ir3qqc39z7dg03k75rg3knza1lzarp6fagxbxl25cprg"
   },
   "stable": {
    "version": [
     0,
-    21,
+    23,
     0
    ],
-   "commit": "ec88b4d6b430338a1a44a04dca1642fdef15641f",
-   "sha256": "0319awqqr6wv05wwqkhi3wwdj0rv76h3j92dml3mr9nna4lcdaqa"
+   "commit": "f3a1d941a08443d034a6c2e090b82ca5c28bdd86",
+   "sha256": "083a97h9ir3qqc39z7dg03k75rg3knza1lzarp6fagxbxl25cprg"
   }
  },
  {
@@ -62850,8 +63091,8 @@
   "repo": "abo-abo/lispy",
   "unstable": {
    "version": [
-    20210702,
-    1206
+    20210809,
+    1001
    ],
    "deps": [
     "ace-window",
@@ -62860,8 +63101,8 @@
     "iedit",
     "zoutline"
    ],
-   "commit": "e9731aa95581951ab2cbfaed28f0ac7d71124ac0",
-   "sha256": "12vvh1z72bhvh4yhm0r7c3wl3iplf45qkdqk92xc0mp3zf9w6c5g"
+   "commit": "5ef2e8967f1015e3936ee7a5bf3d3c4b93d5c3a7",
+   "sha256": "0a5gj6sa49lbn753r6b3xvxxjy2f2c2jv53y79g7mqgr7w6dcx40"
   },
   "stable": {
    "version": [
@@ -62908,11 +63149,11 @@
   "repo": "dgtized/list-environment.el",
   "unstable": {
    "version": [
-    20151227,
-    256
+    20210810,
+    1612
    ],
-   "commit": "b7ca30b05905047be2e55199a6475f8d98ce318b",
-   "sha256": "1szbs16jlxfj71986dbg0d3j5raaxcwz0xq5ar352731r5mdcqw4"
+   "commit": "a07dc2d2da83ac13abf59eb3de941e5069e9a1e9",
+   "sha256": "1wq3mxp3pl3gs2a6n9lh22wv2x4kaflghr03jbh4ahj42n0hnzv4"
   }
  },
  {
@@ -62999,6 +63240,32 @@
    "sha256": "07hbz2md52ccy95gv4d5n6szrfmpfqf3w4kwqdg2cf54c7kgf7hw"
   }
  },
+ {
+  "ename": "lister",
+  "commit": "944fe22bd0f893334afb8f60aa1a8bec1158849d",
+  "sha256": "0r9lqp32bd487l90jglxlgrxyqbxmlhavhmlnys835p13wdrzpnp",
+  "fetcher": "github",
+  "repo": "publicimageltd/lister",
+  "unstable": {
+   "version": [
+    20210812,
+    1729
+   ],
+   "commit": "a8cc3c5d1f0f4b710e15e76477eae40a99a79ad7",
+   "sha256": "0n6xiyx9syxxq7867ir1nrm5bzjilrp7vcjch279754v238lgcpf"
+  },
+  "stable": {
+   "version": [
+    0,
+    7
+   ],
+   "deps": [
+    "seq"
+   ],
+   "commit": "06eac24b6d229eb559eb7f8e6097614e647b4dab",
+   "sha256": "1mdmpm9iv0zfv64sjnfvx8pqm7vi8v053f2rpj7glkgm8nmms5lb"
+  }
+ },
  {
   "ename": "lit-mode",
   "commit": "7a6a1c79c9bba7b17c150ea0663bc61936f15d83",
@@ -63274,8 +63541,8 @@
     20210701,
     1955
    ],
-   "commit": "23e674f8572f3189fbe3917af6f22e6ec8708818",
-   "sha256": "1j25p0hmdfyfhlfrdn02q2ng6sgnaqvcjz1ll7rl0liq5acjvd2w"
+   "commit": "21fcb1a86167e93bf847d60f4f1b4e99eb2f1641",
+   "sha256": "0rl1cmlx1g07ncyksj1ydi5mvy58ax67jnzdfq6c3s5jlc93kxwd"
   },
   "stable": {
    "version": [
@@ -63415,11 +63682,11 @@
   "url": "https://hg.serna.eu/emacs/lms",
   "unstable": {
    "version": [
-    20210724,
-    1250
+    20210820,
+    2200
    ],
-   "commit": "b4f56e17933d1d4098eeb04ef665a3f18479def9",
-   "sha256": "0fcz8hz26pwpwbl5dq4w3z6vmnjjjzwckv19zhwxj7bgv9dnm6wa"
+   "commit": "05c8fd16ff94590393b6b0a9cb193ec9572a9c97",
+   "sha256": "1aihvp446aci9pxg44ii4pickm04qf6k80mczn2xv8dddjh731sf"
   }
  },
  {
@@ -63873,6 +64140,30 @@
    "sha256": "1gs95xnmnn8aa4794k7h8mw1sz1nfdh9v0caqj6yvnsdnwy74n5x"
   }
  },
+ {
+  "ename": "loophole",
+  "commit": "7e7fc46019643eb495bee45efa91fad01c6afc76",
+  "sha256": "0ff9cidkx9slz34shxn5hs6j3ql7pfl0yf6dc01lsdc76mmw2kk9",
+  "fetcher": "github",
+  "repo": "0x60df/loophole",
+  "unstable": {
+   "version": [
+    20210825,
+    1323
+   ],
+   "commit": "9127dd0876567c8db306793e9c5e8151b9ab392c",
+   "sha256": "00mvvxrbz0qd73a5jqdlfd1s1mxkw63lcyy5mklp5amfrznwp6m6"
+  },
+  "stable": {
+   "version": [
+    0,
+    6,
+    4
+   ],
+   "commit": "5f280e036cad9617212f68348ab5bed159740970",
+   "sha256": "1ks5hm67100ri0v9mxsgs057laadmkpv01f7g0bn3f3d8kpkizda"
+  }
+ },
  {
   "ename": "loopy",
   "commit": "7f4e68f6feb5d0082580cc28f6184a6091e7c117",
@@ -63881,14 +64172,14 @@
   "repo": "okamsn/loopy",
   "unstable": {
    "version": [
-    20210729,
-    144
+    20210811,
+    244
    ],
    "deps": [
     "map"
    ],
-   "commit": "b38817b9e161947ec6433c34952ac0af90ae88cd",
-   "sha256": "1dzvw3zy7caslx7jidm2vqn2a53pcnvzdli0ywam1yfaj26fv6b3"
+   "commit": "c37b669a12337fa04c3dad96bd52e9ae961f14e8",
+   "sha256": "038440d1ki353nkkiphp46z19y9n8q3l4f4fw01wgi21mdai2y7w"
   }
  },
  {
@@ -63899,15 +64190,15 @@
   "repo": "okamsn/loopy",
   "unstable": {
    "version": [
-    20210705,
-    2006
+    20210810,
+    307
    ],
    "deps": [
     "dash",
     "loopy"
    ],
-   "commit": "b38817b9e161947ec6433c34952ac0af90ae88cd",
-   "sha256": "1dzvw3zy7caslx7jidm2vqn2a53pcnvzdli0ywam1yfaj26fv6b3"
+   "commit": "c37b669a12337fa04c3dad96bd52e9ae961f14e8",
+   "sha256": "038440d1ki353nkkiphp46z19y9n8q3l4f4fw01wgi21mdai2y7w"
   }
  },
  {
@@ -63974,8 +64265,8 @@
   "repo": "emacs-lsp/lsp-dart",
   "unstable": {
    "version": [
-    20210728,
-    201
+    20210819,
+    106
    ],
    "deps": [
     "dap-mode",
@@ -63986,14 +64277,14 @@
     "lsp-treemacs",
     "pkg-info"
    ],
-   "commit": "1237f6762a6c8c8f0618c850a3c9be13655118a3",
-   "sha256": "0bw940zv6alh4gsryyll4k607c5lpl8fzr8v6qd2v91kydsks848"
+   "commit": "ac52f45742fa5862611b3af04ac679076f100144",
+   "sha256": "13h2qmhlva5i64n2ybgar71mxnrvxzybh6gwb8xv02zjbbdy9im7"
   },
   "stable": {
    "version": [
     1,
     19,
-    1
+    2
    ],
    "deps": [
     "dap-mode",
@@ -64004,8 +64295,8 @@
     "lsp-treemacs",
     "pkg-info"
    ],
-   "commit": "8481da68a9df4061bc2cd884a3b73c14e8fb4bea",
-   "sha256": "1accwvgwjp6j82i26788g3k9zc4al9xjw700cpdgsxw7mn6lkw8n"
+   "commit": "ac52f45742fa5862611b3af04ac679076f100144",
+   "sha256": "13h2qmhlva5i64n2ybgar71mxnrvxzybh6gwb8xv02zjbbdy9im7"
   }
  },
  {
@@ -64105,15 +64396,15 @@
   "repo": "emacs-lsp/lsp-haskell",
   "unstable": {
    "version": [
-    20210621,
-    1334
+    20210813,
+    1040
    ],
    "deps": [
     "haskell-mode",
     "lsp-mode"
    ],
-   "commit": "eb37ac4a6a43277263bbb17aed6a862a0992ae8e",
-   "sha256": "04pcwcw5bq6hs0zr553sf9isbslp4pbahbch0yb0l472ihlbcxwh"
+   "commit": "4e62cf897dd9e9fcef25c6e8e483490a07a5d439",
+   "sha256": "027j70422h4r82hnqkamxl84n0844hlf0fvh3h3ah7f751hynylb"
   }
  },
  {
@@ -64175,8 +64466,8 @@
   "repo": "emacs-lsp/lsp-java",
   "unstable": {
    "version": [
-    20210728,
-    1739
+    20210806,
+    1842
    ],
    "deps": [
     "dap-mode",
@@ -64188,8 +64479,8 @@
     "request",
     "treemacs"
    ],
-   "commit": "7ba9c459a484a9ef8d6a59e509c03d761fccde45",
-   "sha256": "1pi17qxqpaig8x2hpcdhwnvn3a8smgkkspc2a2gb9xwq9bcjglp5"
+   "commit": "2a7d27e899edf7ad221a546ed67711ef5487f3ec",
+   "sha256": "0w5rq9g3gr5miqkhbj400r7gazsxs4lf9906y7a3p2avr400h930"
   },
   "stable": {
    "version": [
@@ -64300,14 +64591,14 @@
   "repo": "ROCKTAKEY/lsp-latex",
   "unstable": {
    "version": [
-    20210608,
-    1330
+    20210815,
+    1426
    ],
    "deps": [
     "lsp-mode"
    ],
-   "commit": "d1da153dbc762c5262f6e2a10264cc9075ebb6fc",
-   "sha256": "06vb7dxmjdc86zmv1i4qckx1isv0kvp5h0av2b4cnaci76bjh3s3"
+   "commit": "3f6b2ac9585682828eef81f895757f74cfba7309",
+   "sha256": "0da1fyw0h95hzjippqng9h68kykd0610a074wp4cwlsa4xffhjji"
   },
   "stable": {
    "version": [
@@ -64330,15 +64621,15 @@
   "repo": "emacs-languagetool/lsp-ltex",
   "unstable": {
    "version": [
-    20210715,
-    942
+    20210813,
+    916
    ],
    "deps": [
     "f",
     "lsp-mode"
    ],
-   "commit": "b9a930757c71f7eb30a0828a502a237bfd882b43",
-   "sha256": "1hsq4jjz79bb1wl8m65n2zmx10mr8zc7dmg5sp6z6sprgyb3vndh"
+   "commit": "d9148a65961432b6ea8a4cd20c225f8c188e6dbe",
+   "sha256": "0v5q51jxkxmm6pipvq9jf2s33mnrf8679ymx5fg51pk1hv0svcih"
   },
   "stable": {
    "version": [
@@ -64361,8 +64652,8 @@
   "repo": "emacs-lsp/lsp-metals",
   "unstable": {
    "version": [
-    20210615,
-    1413
+    20210815,
+    929
    ],
    "deps": [
     "dap-mode",
@@ -64374,8 +64665,8 @@
     "scala-mode",
     "treemacs"
    ],
-   "commit": "9f82ebee48d32cd7bbc3e64b84d1ef5b0926195b",
-   "sha256": "1l4sxkmlif6dlh6j11fgy6z7hs4739jdcazm0y35cbhq9bspxsnx"
+   "commit": "ca927e5a837c4e613727c804a14d9c8d36ecfcdc",
+   "sha256": "0yz4z53iwrz7kz45fqsy3921badcszn6c8zwxsnzgw2qd191hwy1"
   },
   "stable": {
    "version": [
@@ -64405,8 +64696,8 @@
   "repo": "emacs-lsp/lsp-mode",
   "unstable": {
    "version": [
-    20210729,
-    732
+    20210825,
+    1531
    ],
    "deps": [
     "dash",
@@ -64416,8 +64707,8 @@
     "markdown-mode",
     "spinner"
    ],
-   "commit": "f996db04e1159299c4fce2cbf3dc0cfa0e3966c4",
-   "sha256": "1w903yw2w4gwcz8ma1rpr2il8w76yh6gnifp3p2885r305xhsf5a"
+   "commit": "0b4bfd43474b5e317e617834261a2b528e3f8ed4",
+   "sha256": "1flzknh7mls1fg4w72iv36k77lrpkaysxdd0z922xqsg6x48znb9"
   },
   "stable": {
    "version": [
@@ -64573,8 +64864,8 @@
     "ht",
     "lsp-mode"
    ],
-   "commit": "9a0637e59d2a08a66c49fe8cda708e995ec156ed",
-   "sha256": "1jcf4jzsw10z9068xm20r7qdspd9yxhswpm0jjsm9rcypi2vm78r"
+   "commit": "72fd57643d2e8eccb9a55058ec0c89bdc04dba7d",
+   "sha256": "1p90d85bm51fjxy4q3fxjc4xj2vzabyi9db1bjl2j0q9pr2yphsz"
   }
  },
  {
@@ -64591,8 +64882,8 @@
    "deps": [
     "lsp-mode"
    ],
-   "commit": "4f2ea975c3199c0e8e35c0b1e9778cf1ed6bd9c2",
-   "sha256": "1hmdayrmxw979vigx1z6mlpzb5dwblx5c1f2k3ysms5didznlmcf"
+   "commit": "4061bc25aaddacb2fb848df08dd8bbbc12975814",
+   "sha256": "1ds19l8gvilc6bkqh7s1b5f1v4p79xkdjrq3kln0zawqsszr2crs"
   },
   "stable": {
    "version": [
@@ -64634,16 +64925,16 @@
   "repo": "emacs-lsp/lsp-sonarlint",
   "unstable": {
    "version": [
-    20200821,
-    1703
+    20210820,
+    2044
    ],
    "deps": [
     "dash",
     "ht",
     "lsp-mode"
    ],
-   "commit": "ef32b6f734323698fc8ba28646a07515aaafea44",
-   "sha256": "0mgz6y4x6wy4afh15ara8iv0irk8hkbf8gq2aj9gdandh86iq048"
+   "commit": "3af97828f9c08d782fb2086e3a73bda5759e6788",
+   "sha256": "1d1yfgvdyas6vbg992f5s4sayaxjxs33gh13z629x67hx6p22n3r"
   },
   "stable": {
    "version": [
@@ -64742,16 +65033,16 @@
   "repo": "emacs-lsp/lsp-ui",
   "unstable": {
    "version": [
-    20210718,
-    1626
+    20210820,
+    1331
    ],
    "deps": [
     "dash",
     "lsp-mode",
     "markdown-mode"
    ],
-   "commit": "4283414de69312298d51b03e938d95d37d238391",
-   "sha256": "08wqbwxwapi91mj94mgqy02bjz512sj3nwv77b067xqchz5yv6q5"
+   "commit": "5d643fbb0c4ef5fc4ee93d9894bf68388095160a",
+   "sha256": "0005kcj9kr76d5cgviyyfjm9mm13ncra08p8s903b50sm2hsxpp8"
   },
   "stable": {
    "version": [
@@ -64777,18 +65068,18 @@
   "repo": "immerrr/lua-mode",
   "unstable": {
    "version": [
-    20210619,
-    652
+    20210809,
+    1320
    ],
-   "commit": "2bd9077dd0405efc9276f612e24a345698c539c4",
-   "sha256": "0ldk6v7c3xamyhq6zwp2l79iyxfan0qmlycsvj39z3fljaz953z0"
+   "commit": "5a9bee8d5fc978dc64fcb677167417010321ba65",
+   "sha256": "1w67k5wlyz9cyxgxka4ffgzszam45dxy4164xalwr16cgyhpnx05"
   },
   "stable": {
    "version": [
-    20201010
+    20210802
    ],
-   "commit": "345ebfc1e236d9676e7e9f7364493785e7756348",
-   "sha256": "0yx0h5kir8r3mi9vqpwsz8nsh1b1w7zk0hahn9003j3dxzi755lv"
+   "commit": "7ee3febab01aeacfd33357124e7f605e1e110d99",
+   "sha256": "0qb46p91l0pcrjswr49qvq4z8cjwz56zywz35qdb5x7q90hwczak"
   }
  },
  {
@@ -65229,8 +65520,8 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20210728,
-    2026
+    20210822,
+    529
    ],
    "deps": [
     "dash",
@@ -65239,13 +65530,13 @@
     "transient",
     "with-editor"
    ],
-   "commit": "ad406cd28b4e08ddb6964c168c7c8dffb5debbc6",
-   "sha256": "10h3131a4zjnm90z73p6h8hh3iv8dgd4rd19vhrm05pbi1i6v7m8"
+   "commit": "5a0cf9aaa9acf53c68c0fe98883c081aa5e29dd3",
+   "sha256": "16ihqh9aqjgjs14p5i17bw0wrcc1kpzvj62fn7bk8almdy6ph4dn"
   },
   "stable": {
    "version": [
     3,
-    1,
+    2,
     1
    ],
    "deps": [
@@ -65255,8 +65546,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "143d95cced1ee793106d16da3a182dcc2dd01e88",
-   "sha256": "0sn4iiicmqfqmvi7zwii6qdp35k09kqn36rpalv0w1i4jcm6j9kk"
+   "commit": "b70f660e36c024fa9319ea0e2977e45ef3c6f3ac",
+   "sha256": "179mgh8l5p7fhfmbg5rz810mhbzsxqsxd66jdb2a68vsazs1jw2m"
   }
  },
  {
@@ -65267,15 +65558,15 @@
   "repo": "magit/magit-annex",
   "unstable": {
    "version": [
-    20210525,
-    2331
+    20210817,
+    2049
    ],
    "deps": [
     "cl-lib",
     "magit"
    ],
-   "commit": "17e5e60b59eac3cf5938c1b22c29458c0d694b0a",
-   "sha256": "0ak4chfn95p2vj3y0wiyimj609a4jfzrfpsc1kn0is1jv3dlkl6c"
+   "commit": "4271a086635ef2e1ca54b81afeda896b65b3ac25",
+   "sha256": "10wfd113js54zykmsm84z1h4hn10hnb5a7wl9x5770g9asg0dnqa"
   },
   "stable": {
    "version": [
@@ -65419,26 +65710,27 @@
   "repo": "emacsorphanage/magit-gerrit",
   "unstable": {
    "version": [
-    20210414,
-    1334
+    20210817,
+    1949
    ],
    "deps": [
     "magit",
     "transient"
    ],
-   "commit": "31f5ce30e374716818df7deb0cdbf462ef67e679",
-   "sha256": "08pwdjknd7407922w7gli76ji87zqj9j87sinhzjc38cnlhvm77n"
+   "commit": "45ed8559171a6392d305f6626d0a8228341f88b2",
+   "sha256": "0ghcxhi7zwk44lyckbs8n4g7ip9ab8n5bgv45r3xv49snnv5glpx"
   },
   "stable": {
    "version": [
     0,
-    3
+    4
    ],
    "deps": [
-    "magit"
+    "magit",
+    "transient"
    ],
-   "commit": "699c5c39c6dbdc8d730721eaf1491f982dd78142",
-   "sha256": "0ym24gjd6c04zry08abcb09zvjbgj8nc1j12q0r51fhzzadxcxbb"
+   "commit": "4f6212e1b19d65e422da1a3c8f54a1a5ab396a2c",
+   "sha256": "1q4kcr2ha2kir7pj0cshmgllgq51543syxkkk5jk3ksfiaba4crj"
   }
  },
  {
@@ -65579,28 +65871,28 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20210702,
-    819
+    20210806,
+    1607
    ],
    "deps": [
     "libgit",
     "magit"
    ],
-   "commit": "ad406cd28b4e08ddb6964c168c7c8dffb5debbc6",
-   "sha256": "10h3131a4zjnm90z73p6h8hh3iv8dgd4rd19vhrm05pbi1i6v7m8"
+   "commit": "5a0cf9aaa9acf53c68c0fe98883c081aa5e29dd3",
+   "sha256": "16ihqh9aqjgjs14p5i17bw0wrcc1kpzvj62fn7bk8almdy6ph4dn"
   },
   "stable": {
    "version": [
     3,
-    1,
+    2,
     1
    ],
    "deps": [
     "libgit",
     "magit"
    ],
-   "commit": "143d95cced1ee793106d16da3a182dcc2dd01e88",
-   "sha256": "0sn4iiicmqfqmvi7zwii6qdp35k09kqn36rpalv0w1i4jcm6j9kk"
+   "commit": "b70f660e36c024fa9319ea0e2977e45ef3c6f3ac",
+   "sha256": "179mgh8l5p7fhfmbg5rz810mhbzsxqsxd66jdb2a68vsazs1jw2m"
   }
  },
  {
@@ -65748,26 +66040,26 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20210702,
-    822
+    20210819,
+    1119
    ],
    "deps": [
     "dash"
    ],
-   "commit": "ad406cd28b4e08ddb6964c168c7c8dffb5debbc6",
-   "sha256": "10h3131a4zjnm90z73p6h8hh3iv8dgd4rd19vhrm05pbi1i6v7m8"
+   "commit": "5a0cf9aaa9acf53c68c0fe98883c081aa5e29dd3",
+   "sha256": "16ihqh9aqjgjs14p5i17bw0wrcc1kpzvj62fn7bk8almdy6ph4dn"
   },
   "stable": {
    "version": [
     3,
-    1,
+    2,
     1
    ],
    "deps": [
     "dash"
    ],
-   "commit": "143d95cced1ee793106d16da3a182dcc2dd01e88",
-   "sha256": "0sn4iiicmqfqmvi7zwii6qdp35k09kqn36rpalv0w1i4jcm6j9kk"
+   "commit": "b70f660e36c024fa9319ea0e2977e45ef3c6f3ac",
+   "sha256": "179mgh8l5p7fhfmbg5rz810mhbzsxqsxd66jdb2a68vsazs1jw2m"
   }
  },
  {
@@ -65864,8 +66156,8 @@
   "repo": "alphapapa/magit-todos",
   "unstable": {
    "version": [
-    20201101,
-    2240
+    20210811,
+    459
    ],
    "deps": [
     "async",
@@ -65874,10 +66166,11 @@
     "hl-todo",
     "magit",
     "pcre2el",
-    "s"
+    "s",
+    "transient"
    ],
-   "commit": "78d24cf419138b543460f40509c8c1a168b52ca0",
-   "sha256": "0jwi7hz7gpz4sg7n38apwpnga6haqad8pshyvl0d8imlz2a0hkpi"
+   "commit": "60152d5c4e4b73e72e15f23ca16e8cc7734906bc",
+   "sha256": "1ri53hnhamp3b9nh9dld6wxjvsxrk883kw900gglvw962ndimx5x"
   },
   "stable": {
    "version": [
@@ -66549,19 +66842,19 @@
   "repo": "minad/marginalia",
   "unstable": {
    "version": [
-    20210729,
-    1226
+    20210823,
+    1004
    ],
-   "commit": "a36af71f8ac530fbb24700494f5b2a75f2cc0111",
-   "sha256": "18xxglr557svzmh2j2n6lybxd9rkwmafxfw6zxd6qxn2b11ps0fh"
+   "commit": "207eb405706f5415dd0daf490925648fd058cc42",
+   "sha256": "0sgb4682kz6qyrj4il551yvcz7kbnblh8yxbysjw4psn3aayyam0"
   },
   "stable": {
    "version": [
     0,
-    7
+    8
    ],
-   "commit": "9796fada769f44cb8e05914bd6be3fcc15d791e2",
-   "sha256": "0yn6dybvsdhr37hnadmbfqi7pf7scxr9z6a6ghsqbrghycddd0mc"
+   "commit": "b65d66e9301f9a0e3012568ca6721ae4ec276ebc",
+   "sha256": "1d6xbidxcxd5gxs5cjxbx1i1wdcmgdnn3hh7fxz0sgf1gaxyp5kv"
   }
  },
  {
@@ -66669,11 +66962,11 @@
   "repo": "jrblevin/markdown-mode",
   "unstable": {
    "version": [
-    20210728,
-    756
+    20210819,
+    57
    ],
-   "commit": "8158bc8239c531756fbf6602f4b4dea8d52eb4cc",
-   "sha256": "1g58va0a4m8q82nr16l693wngbbdj3xw07a937a2x21y1pzrgiih"
+   "commit": "0839d0709e116584bd070305e4a0d28bd03bc547",
+   "sha256": "04xsls7lffvhxif9c5z3ycq80yf0l31z9znmj9m3z132k7rz3bs4"
   },
   "stable": {
    "version": [
@@ -67069,11 +67362,11 @@
   "url": "https://git.code.sf.net/p/matlab-emacs/src",
   "unstable": {
    "version": [
-    20210716,
-    1247
+    20210726,
+    858
    ],
-   "commit": "3fbc97b3f29c72b01812739536ed416e3e07e3c1",
-   "sha256": "0fhsp1g8mlh4ias1xgx0yjvh0g1khdy91pl474b2g0ffrml5ab73"
+   "commit": "c25894b91225ccdf0044f04020adf97cb41e73e4",
+   "sha256": "0kns1f5kg4z5wqi26mql4ja2lm1rm8zji4sjiqqlbrnk800iic55"
   }
  },
  {
@@ -67159,8 +67452,8 @@
     "s",
     "test-simple"
    ],
-   "commit": "74e10d5dedb16f74efc28299c98dd7db9a4392d6",
-   "sha256": "1r04mbn33y515b9fwr2x9rcbkvriz753dc0rasb8ca59klp1p5cv"
+   "commit": "ce5fd160c193e387d9e2bacdba4065c4b4262cb1",
+   "sha256": "18bjr4n1m1y76kh0pp6ci7ywklrmw611ka3avrj23lb0wwrljf86"
   },
   "stable": {
    "version": [
@@ -67590,16 +67883,16 @@
   "repo": "DogLooksGood/meow",
   "unstable": {
    "version": [
-    20210622,
-    931
+    20210825,
+    1800
    ],
    "deps": [
     "cl-lib",
     "dash",
     "s"
    ],
-   "commit": "174cb2fb5f1ae674a405667ed432cd6601f53656",
-   "sha256": "0ix0ph82j12v1x5bi9w643q0a9cik4yd02bmk5c919wnyfz1syy7"
+   "commit": "56f0365dca1dbb3e97a32cf3da65f817598731b2",
+   "sha256": "10qp7s84p0j9byrwsfwbr1vyvad8v5y28v8dv7x7mm05pkcr9vv1"
   }
  },
  {
@@ -67613,8 +67906,8 @@
     20210720,
     950
    ],
-   "commit": "ba8ec63cf40b8999238c4639d111ca3bdb1e34cf",
-   "sha256": "1icd08irnj927d9hs5bzqjfdgc789829xy7032hs946ng44xkcg3"
+   "commit": "5ca4857302c2d2d329fd01d0db6a22fa5922b42a",
+   "sha256": "1007z1dr45b588sifb77a7q5g6l0q8mxr4p5scbrbb9f75cpsy9g"
   },
   "stable": {
    "version": [
@@ -67643,8 +67936,8 @@
     "auto-complete",
     "merlin"
    ],
-   "commit": "ba8ec63cf40b8999238c4639d111ca3bdb1e34cf",
-   "sha256": "1icd08irnj927d9hs5bzqjfdgc789829xy7032hs946ng44xkcg3"
+   "commit": "5ca4857302c2d2d329fd01d0db6a22fa5922b42a",
+   "sha256": "1007z1dr45b588sifb77a7q5g6l0q8mxr4p5scbrbb9f75cpsy9g"
   },
   "stable": {
    "version": [
@@ -67677,8 +67970,8 @@
     "company",
     "merlin"
    ],
-   "commit": "ba8ec63cf40b8999238c4639d111ca3bdb1e34cf",
-   "sha256": "1icd08irnj927d9hs5bzqjfdgc789829xy7032hs946ng44xkcg3"
+   "commit": "5ca4857302c2d2d329fd01d0db6a22fa5922b42a",
+   "sha256": "1007z1dr45b588sifb77a7q5g6l0q8mxr4p5scbrbb9f75cpsy9g"
   },
   "stable": {
    "version": [
@@ -67740,8 +68033,8 @@
     "iedit",
     "merlin"
    ],
-   "commit": "ba8ec63cf40b8999238c4639d111ca3bdb1e34cf",
-   "sha256": "1icd08irnj927d9hs5bzqjfdgc789829xy7032hs946ng44xkcg3"
+   "commit": "5ca4857302c2d2d329fd01d0db6a22fa5922b42a",
+   "sha256": "1007z1dr45b588sifb77a7q5g6l0q8mxr4p5scbrbb9f75cpsy9g"
   },
   "stable": {
    "version": [
@@ -67785,11 +68078,11 @@
   "repo": "wentasah/meson-mode",
   "unstable": {
    "version": [
-    20210513,
-    1354
+    20210820,
+    905
    ],
-   "commit": "69fdb63b59ec7d1acd427cb7de7219c18af46f40",
-   "sha256": "1q2p31nv7xr1s8w54yyyz7vlflbnb4p63jx6960vrk2c9ppi43d8"
+   "commit": "1a2e2abb098c9288c2cdb3affbad76edd98abf59",
+   "sha256": "1bpy0iw5h7vrd3vwzk12bq6b134812dwbxxwsbsmbsk0ji4xyyq3"
   },
   "stable": {
    "version": [
@@ -68669,8 +68962,8 @@
     20210601,
     2158
    ],
-   "commit": "5ad0fd71634ac9dc6f97f653bc748f9fb58d80e4",
-   "sha256": "0fxk860dv8xqd5rfp4bw1pspm58c71mhac2xp2cxi1i2jrg272dn"
+   "commit": "cc19df172e2e20a76861ac75ead3616f2f7eb870",
+   "sha256": "10ca4q7j83kvk2rv5dghqs56lilkdxsq0zfz0ycvdk41r26cr10z"
   },
   "stable": {
    "version": [
@@ -68755,8 +69048,8 @@
    "deps": [
     "cl-lib"
    ],
-   "commit": "05cdbb643469676b91a44badecf84deccb50f262",
-   "sha256": "09zlqx9xrcj80vdd07yz9gzq5p8mayjlqkrcv7c8vm5wn5dl3gnq"
+   "commit": "e5cd2b4d0967758471fd2753f78120bdeb93a781",
+   "sha256": "05647fhsn4qlh8fyijrsni3zfvy2flivyij2rwd8q31h5k2gip3w"
   },
   "stable": {
    "version": [
@@ -68914,8 +69207,8 @@
     20210318,
     1748
    ],
-   "commit": "0accefac11451b9c9196a56223b5fe1e26d75e6e",
-   "sha256": "04i776arnyg2gzzhiifarb73dr4w3sg38kw9cwp1bl1x5w49x47x"
+   "commit": "3d7f652d06c8e39cfe252ece804868a20730df07",
+   "sha256": "1ysfr02mc11sfcxngcki74zbyj4sa9mlk4v0liqk2bv1wx2cpdb5"
   },
   "stable": {
    "version": [
@@ -69132,11 +69425,11 @@
   "repo": "protesilaos/modus-themes",
   "unstable": {
    "version": [
-    20210729,
-    950
+    20210804,
+    1453
    ],
-   "commit": "7447abafd82a1a7f9696ed5c193ae683609b5b82",
-   "sha256": "14wwfvc0gn3ciigslvbl8didxiif84ragwzwaya4wcchwjg5vzsj"
+   "commit": "52532a1ac2f3b707e79ba67ada8bf36846e45048",
+   "sha256": "1y12c9xjs6liwgwbfvy5w8sm9kn6ww8imqgkji8nncpjy3vp81vs"
   },
   "stable": {
    "version": [
@@ -69407,11 +69700,11 @@
   "repo": "sanel/monroe",
   "unstable": {
    "version": [
-    20201013,
-    1754
+    20210824,
+    2348
    ],
-   "commit": "cae86f640df5faf44690bfac591ad464981293a0",
-   "sha256": "08r36wibg2rsiwjy7wd63w50sq9qfhzrapzrpcfzc9wz7wz26zka"
+   "commit": "d140512781bda5160b4786f591694a569639b9ad",
+   "sha256": "1qcdh7b02yyaqdjw815mgjpmrns15alr27ac0cwy3sm0alk5zshk"
   },
   "stable": {
    "version": [
@@ -69488,11 +69781,11 @@
   "stable": {
    "version": [
     0,
-    5,
-    5
+    6,
+    0
    ],
-   "commit": "392c77174ace6c57921f237f41eaa4c3a83ac303",
-   "sha256": "0b4kg4dxy4ywwin96vz6x3rpvgr718y5rgrdarmwym9wv1qz0a0c"
+   "commit": "9b679400ca885b8ff51bcfd75b87f79d66c0ee26",
+   "sha256": "14x3hd0z0nh0dyfi434vqywi7aawfxhlqj6sp7m17np56zq32yhi"
   }
  },
  {
@@ -69838,8 +70131,8 @@
     20210306,
     1053
    ],
-   "commit": "87f9ce226a32225cd3dfedde47a21fa16541ae88",
-   "sha256": "07364nxahcwn77l1xxr5gl9hqf0jc4q6gkzg0gs3wlwbbm9qdaic"
+   "commit": "fed70bc909ef2a67d907d1ac89bbcd042d277da5",
+   "sha256": "05jw43ajq404dq62kykw9ryh5kl0lhl9alxyqq3gixpyds3r2205"
   },
   "stable": {
    "version": [
@@ -70266,6 +70559,29 @@
    "sha256": "1nvsfbfsma59ilf7c3vjngnmx3aapwvvvaafdy5szm5r6lkicqvg"
   }
  },
+ {
+  "ename": "mu4e-column-faces",
+  "commit": "0c86d677b53584c2ce611dcbf362b8c46c3ed640",
+  "sha256": "0rzz9sdkixb4zlppr3qsagk2qg714mwq2y547qm6yyvxm15w0ba8",
+  "fetcher": "github",
+  "repo": "Alexander-Miller/mu4e-column-faces",
+  "unstable": {
+   "version": [
+    20210812,
+    1721
+   ],
+   "commit": "34b9b3cbe50eaf48a636f2e05a3496111429b265",
+   "sha256": "02hqz71ds2alb95y65iii6b9rj0r7a9ymib7yv5321ys25j5bqzl"
+  },
+  "stable": {
+   "version": [
+    1,
+    0
+   ],
+   "commit": "2f903099073a863fb9b827d3d10c439237925548",
+   "sha256": "03szkxv565pdkam60wxcfqv0bcxjbidww53diid6w42b9y8ks54r"
+  }
+ },
  {
   "ename": "mu4e-conversation",
   "commit": "7638aecc7a2cd4b1646c6e32fe83e18ef212bbaa",
@@ -70446,8 +70762,8 @@
     "dash",
     "s"
    ],
-   "commit": "63a0377ac1ad48171621c9f0c719b62ec9395d35",
-   "sha256": "180i7igzqv5l22vk6n96g196mnd50lgwcmjkmzwlwdxn4jsgvjbv"
+   "commit": "267e0594790a5f34e474a5b480015f0f216a6865",
+   "sha256": "079pqjgq1gkd0mwhzdns5gw3l1xs8qxs0w59njxc8yp8p4ngzcq4"
   },
   "stable": {
    "version": [
@@ -70550,11 +70866,11 @@
   "url": "https://hg.osdn.net/view/multi-project/multi-project",
   "unstable": {
    "version": [
-    20210105,
-    1229
+    20210814,
+    1656
    ],
-   "commit": "f71a56978a57ee5b08e75d01a5d6ec75f20cedba",
-   "sha256": "10fvwrd0l05lv05shrdl0cw1bg231djkz6gxlgccmdr97d01qwkl"
+   "commit": "151b4fc935b6f4b286249ce52d6473440fb8d1c5",
+   "sha256": "0jqfb7kdm5ajdxvy5fmrp240zjlrf8mzhv77hyvipg1yzkka99gb"
   }
  },
  {
@@ -70695,8 +71011,8 @@
    "deps": [
     "cl-lib"
    ],
-   "commit": "616fbdd3696f99d85660ad57ebbb0c44d6c7f426",
-   "sha256": "10raq8p881zzz7si3wfpcgdnwyl8y7y9rgw28akyigjyq8knl6kf"
+   "commit": "588daf8c520f4545323e36b8900f02693ddcf5d3",
+   "sha256": "0yinp3148sa72ckmaycgfy7sw3pccz6h5bl7kiz5j54hfk66hsxk"
   },
   "stable": {
    "version": [
@@ -71780,6 +72096,35 @@
    "sha256": "1cpdarxw9pida7pg7lgq4p4lnq2l3ny2y96j0ckxx7r04p24q611"
   }
  },
+ {
+  "ename": "netease-cloud-music",
+  "commit": "07f4c49aff1e2d476fdca80d39b1be8bc7e34ee7",
+  "sha256": "19xvy5jbwbgf7lg7lzhjrms5s336cc29cnxamv1a75bwrix04k1b",
+  "fetcher": "github",
+  "repo": "SpringHan/netease-cloud-music.el",
+  "unstable": {
+   "version": [
+    20210817,
+    1148
+   ],
+   "deps": [
+    "request"
+   ],
+   "commit": "e228a3e8646d4d66f61eb91e306b8bc1cfa9861a",
+   "sha256": "1wckcxjwj4bx31akxjpbzj3fdbhym0lr29sqq05c8xjbxza8dmkh"
+  },
+  "stable": {
+   "version": [
+    2,
+    0
+   ],
+   "deps": [
+    "request"
+   ],
+   "commit": "7cfa76d79b8432b0edb4c188c7a9b6634b78fe53",
+   "sha256": "0ikkg9llch1rh0infwcwf4104ahckxbsrhpbmy01p928rjkhvl3q"
+  }
+ },
  {
   "ename": "netease-music",
   "commit": "ca3d4a8f8d9080e26a8fe2c38c0001d5cfc3c88c",
@@ -72161,8 +72506,8 @@
     20181024,
     1439
    ],
-   "commit": "d52a43d105040b92442e7c6657b50a2188b80ebd",
-   "sha256": "1pikcr0m533l03ffkwv9ak5w1zqcln3ar28km2052330mq93gpj4"
+   "commit": "e90dfd3c7528b9c620eab29121a3591af7bf035e",
+   "sha256": "052shini6g1a5zjqqrwxvjk92c597qxfkar21pdzs4na0sij7szw"
   },
   "stable": {
    "version": [
@@ -72260,14 +72605,14 @@
   "repo": "NixOS/nix-mode",
   "unstable": {
    "version": [
-    20210706,
-    2217
+    20210809,
+    1724
    ],
    "deps": [
     "f"
    ],
-   "commit": "3cca5b6527a69c4701394f424726282a1462ede3",
-   "sha256": "1cf88v8hbcn2kcyh4bv74yhpp7jf4r80zf3pzfw6cqvrgx19px2k"
+   "commit": "56748ac556d0406cc6c574f7347fe37decd8381e",
+   "sha256": "1lgakfj8dar3517rl6k6vxjijkdywq05wg7fjjmnv3a0h8ppjjz4"
   },
   "stable": {
    "version": [
@@ -72442,8 +72787,8 @@
   "repo": "dickmao/nndiscourse",
   "unstable": {
    "version": [
-    20210219,
-    1949
+    20210820,
+    1503
    ],
    "deps": [
     "anaphora",
@@ -72451,8 +72796,8 @@
     "json-rpc",
     "rbenv"
    ],
-   "commit": "c6074af3b60ef7af7d9c45b8ad1daa21296a5e04",
-   "sha256": "0hx8sg6wa688f2bzddbzl81b553vjv8aaafizns9r8icsws7acc0"
+   "commit": "1b064aa49da9ab24fb36d208ec35a40c29d9e5b3",
+   "sha256": "0sp807drgl8hmxwhz12r0zr371x8x5f5amp2aap4b4irf665dd22"
   }
  },
  {
@@ -72556,14 +72901,14 @@
   "repo": "emacscollective/no-littering",
   "unstable": {
    "version": [
-    20210619,
-    2158
+    20210825,
+    356
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "b12a85a5afff7b5d60f889c1c2e8f5deab7fdbae",
-   "sha256": "193kyvj2f3zgb39shhcf2qk33rzbp8qp9mkc9p0cvnrc517h6y5r"
+   "commit": "dcc96cbf5f018a91d406926d3b69715847ef665a",
+   "sha256": "1c6nq2sykbsjy30zakfpny503644bbwgb4pxhfsd4wywj5yyzw66"
   },
   "stable": {
    "version": [
@@ -72853,6 +73198,21 @@
    "sha256": "1gy3zis9swkriynaq4xc8mc3xiihak0hi718pckbkxwjmnrfyvc0"
   }
  },
+ {
+  "ename": "notink-theme",
+  "commit": "b4aa0fed8fcb8b4b671d13d403d10f705426c5e5",
+  "sha256": "07h6ls2ikvx1aw67sln43qm8rll9w3hqaqc4xq81k0swsfm2y5fm",
+  "fetcher": "github",
+  "repo": "MetroWind/notink-theme",
+  "unstable": {
+   "version": [
+    20210816,
+    2337
+   ],
+   "commit": "ede878ee06d4f94b5819ed3ccffe121823fbcf44",
+   "sha256": "0iyxdbdgv1d3hflndfrbp3zbafa2zn3kpwj2lp32rm9sh3bcp79c"
+  }
+ },
  {
   "ename": "notmuch",
   "commit": "d05fbde3aabfec4efdd19a33fd2b1297905acb5a",
@@ -72861,20 +73221,50 @@
   "url": "https://git.notmuchmail.org/git/notmuch",
   "unstable": {
    "version": [
-    20210725,
-    1815
+    20210822,
+    1412
    ],
-   "commit": "b649b0c871e7fbfcd15a24d51b071bad2680e5d2",
-   "sha256": "1jvibldc37whindnq64ghnj6iha1k3nvvj8bkv9s2fm90g7y4zy1"
+   "commit": "84347ffcad24b48390c622e5a96c31c97c094daa",
+   "sha256": "1zn9j0sc49g7gj1fx2n1lvgcixcvjcc3kg9jlvzwniygqnncwcw2"
   },
   "stable": {
    "version": [
     0,
     32,
-    2
+    3
+   ],
+   "commit": "3f30ee65efec7c35e56af36eaa49af5c2e220d8f",
+   "sha256": "005nc800cr7f32w7vdpr1bqh65ffflsm8ss6x010i5c79ndfli4n"
+  }
+ },
+ {
+  "ename": "notmuch-addr",
+  "commit": "3cb3070c7bb697c1a4bae1a04ca59873b18e1f33",
+  "sha256": "0grvncdmy3qp27m1jch995zsjqy90k4hmzl3r6pp3smanrvkdwwp",
+  "fetcher": "git",
+  "url": "https://git.sr.ht/~tarsius/notmuch-addr",
+  "unstable": {
+   "version": [
+    20210615,
+    1512
+   ],
+   "deps": [
+    "notmuch"
+   ],
+   "commit": "c447ddb94b3c2a473ec1762fc083794acd6057f0",
+   "sha256": "0x6vvi3j27xi2gkgd9mf7mfprmymdhc4zvna9gn71padpaqf9v50"
+  },
+  "stable": {
+   "version": [
+    0,
+    2,
+    0
    ],
-   "commit": "af56f3bcdc8a644564a1182f58bd311907193a4a",
-   "sha256": "1f0xccc51z2fijj4cyx4pcxmam9pygq0z1rb4zrybz1vpsr7zrvk"
+   "deps": [
+    "notmuch"
+   ],
+   "commit": "55ef94d7d3a6eb224950975b4ceb885851e2d93a",
+   "sha256": "1iwr1fya1n5vqj1g91sbxjr4ayaklc50fsap21i5af79jcrz80q6"
   }
  },
  {
@@ -72966,6 +73356,36 @@
    "sha256": "0pmikf1djkr07067nkgmdcxyn7l7ibswx6qlnai8v1v51f9h1g9q"
   }
  },
+ {
+  "ename": "notmuch-transient",
+  "commit": "4b80cb36063a910a659fd435f2495a67780dc74b",
+  "sha256": "0ndgp4avxc9l064a34bk39bw1jp2n5b18n1ha4q9mbkdmm78ahy2",
+  "fetcher": "git",
+  "url": "https://git.sr.ht/~tarsius/notmuch-transient",
+  "unstable": {
+   "version": [
+    20210703,
+    2133
+   ],
+   "deps": [
+    "notmuch"
+   ],
+   "commit": "d43ac12e397e1f014deef6c76aaf9b187b17ba5b",
+   "sha256": "1hv3p124wg8lc9jzb8llp47q9x3c9bwy7k6zvsncb1p513n7z8di"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    0
+   ],
+   "deps": [
+    "notmuch"
+   ],
+   "commit": "d43ac12e397e1f014deef6c76aaf9b187b17ba5b",
+   "sha256": "1hv3p124wg8lc9jzb8llp47q9x3c9bwy7k6zvsncb1p513n7z8di"
+  }
+ },
  {
   "ename": "nov",
   "commit": "20b2cc78b41a26e434b984943681fea774fd3c50",
@@ -73364,27 +73784,27 @@
   "repo": "douglasdavis/numpydoc.el",
   "unstable": {
    "version": [
-    20210616,
-    1532
+    20210811,
+    1458
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "9209d52ddf43eddc983763b77f6932be61982475",
-   "sha256": "1sx7jj9w20gxxsqx5wa9m6da0971qp8mgp76hpdc1crqrx1mj55b"
+   "commit": "2d280dd704a1a54bcb3e8091f06656c3311894bc",
+   "sha256": "1hqagy3ailigy2r43vhk2aayxxlr3qs4xk18mnx2r6bgmnbrzr5m"
   },
   "stable": {
    "version": [
     0,
-    4
+    5
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "b8efad7723a0c1d5738d74c7ce56ea962726a74f",
-   "sha256": "11y73fwn4ca6pll5vb1p04l08z48kj2ldks3qavqj4pamdcm698d"
+   "commit": "99e955f9fb2cea3f361004d48436e603bfc966bc",
+   "sha256": "1v908k5xcxx90gppkv06fmi0l0b46hw2a1p5a80qb2ybf5xdl6dy"
   }
  },
  {
@@ -74681,8 +75101,8 @@
     20210617,
     1726
    ],
-   "commit": "269984a50006efe282c693a6315962c92749296a",
-   "sha256": "19w93zpffybb4zb0h12rvyfh0857f1vf3hyr1r7rmgwyslfgp6gh"
+   "commit": "25ac57f10acae37f21ab3b0959d8c9b3125c4e3e",
+   "sha256": "0c4cvny8anx4p1i136vl881g6dsy0mrd02xzbgv860g9ix5nzvsx"
   },
   "stable": {
    "version": [
@@ -74875,26 +75295,26 @@
   "repo": "oer/oer-reveal",
   "unstable": {
    "version": [
-    20210623,
-    653
+    20210819,
+    850
    ],
    "deps": [
     "org-re-reveal"
    ],
-   "commit": "e828f86ee607de487cb60393b41c6919d0b66356",
-   "sha256": "0m3s68n31whryzwjz8iyd9mdzvdm2r9rh9cwlw8br5qh40jbl67b"
+   "commit": "aa1db964a25f99df945c308fba983de6f044aa8e",
+   "sha256": "05b3sc2kmmqc82ahky09ilkf6gj2alanpki7ixfa06lydhfg5iby"
   },
   "stable": {
    "version": [
     3,
-    20,
+    21,
     2
    ],
    "deps": [
     "org-re-reveal"
    ],
-   "commit": "26d6d8946ddd5f71954564f26e63f6b5f1e9c0aa",
-   "sha256": "0m3s68n31whryzwjz8iyd9mdzvdm2r9rh9cwlw8br5qh40jbl67b"
+   "commit": "aa1db964a25f99df945c308fba983de6f044aa8e",
+   "sha256": "05b3sc2kmmqc82ahky09ilkf6gj2alanpki7ixfa06lydhfg5iby"
   }
  },
  {
@@ -75031,20 +75451,20 @@
   "repo": "rnkn/olivetti",
   "unstable": {
    "version": [
-    20210510,
-    100
+    20210823,
+    1054
    ],
-   "commit": "4a0719021625ece4def8f18d28f86a681bee7d28",
-   "sha256": "1qggyq7yxg25k9iyyx5bsv8zmh1z14gdybc1d4qkyc905395jn0l"
+   "commit": "08611268bb19509ec087ec416f4a7f76ebae0518",
+   "sha256": "0nx16w2d1wrqa5cgpbwqfy2al49b9nx2pr9zygiz5qa8jdlzw86l"
   },
   "stable": {
    "version": [
-    1,
-    11,
-    4
+    2,
+    0,
+    2
    ],
-   "commit": "6902410cd857385a3c1aa20ba391901a78d2740b",
-   "sha256": "1pw1zc0pdwwi9dv8fypfxgn6xbfvm88qzhss880lspialff1wcxn"
+   "commit": "08611268bb19509ec087ec416f4a7f76ebae0518",
+   "sha256": "0nx16w2d1wrqa5cgpbwqfy2al49b9nx2pr9zygiz5qa8jdlzw86l"
   }
  },
  {
@@ -75604,14 +76024,14 @@
   "repo": "abo-abo/orca",
   "unstable": {
    "version": [
-    20210105,
-    1749
+    20210809,
+    1401
    ],
    "deps": [
     "zoutline"
    ],
-   "commit": "c50b98da70d08b27ad1751c57bc7edcf27cd1d79",
-   "sha256": "19kgyxq3dci44hayzli3z528vs3mxfpsa5443wxf5pfgr7lkc9c0"
+   "commit": "1eaf09e31d440f781ba87d0aaa4defa5568a8f48",
+   "sha256": "0nh3aivgjzcb8vqbwdvvhkk0lww3x1ry52ac8h9cw2k9hdr37ks1"
   }
  },
  {
@@ -75622,11 +76042,11 @@
   "repo": "oantolin/orderless",
   "unstable": {
    "version": [
-    20210721,
-    2059
+    20210812,
+    2035
    ],
-   "commit": "1e84120a28525ccb47b602fc19b7afbeffbbe502",
-   "sha256": "13smhq5yh5awfqfn3739yw19dxdkqz5fbbczvv8kxf70skjxb9bk"
+   "commit": "1a7011ac9c476dbb083c5ead88462a5f520ef8aa",
+   "sha256": "0gmlxfn14gdb241ari4ix3wf9wxg2vpq2kg55h46fchs22wwqyal"
   },
   "stable": {
    "version": [
@@ -75785,26 +76205,26 @@
   "repo": "eyeinsky/org-anki",
   "unstable": {
    "version": [
-    20210628,
-    2141
+    20210816,
+    2047
    ],
    "deps": [
     "request"
    ],
-   "commit": "8cc47ecef5d90d4f0f2bba669bbd89f88fda4be1",
-   "sha256": "11a44kfbpa2w54kqqc9mg3bzz0p0jrdjsz8l9sn11irl8xlgrm67"
+   "commit": "4e70c6869181f020c6989f91f5e916e085ba73df",
+   "sha256": "12iwllz9mbcv7q652v4bc1wkaml065wr7gvqm08kjds8hmc6f1pl"
   },
   "stable": {
    "version": [
     0,
     0,
-    3
+    6
    ],
    "deps": [
     "request"
    ],
-   "commit": "8cc47ecef5d90d4f0f2bba669bbd89f88fda4be1",
-   "sha256": "11a44kfbpa2w54kqqc9mg3bzz0p0jrdjsz8l9sn11irl8xlgrm67"
+   "commit": "c86394d5fd8933d1b6cafbc1dbc36bf61bcc871e",
+   "sha256": "0jg00hw5k6n7jf19vz1gf9599ad7skm399ng115hpywhas9ly01i"
   }
  },
  {
@@ -75815,14 +76235,26 @@
   "repo": "awth13/org-appear",
   "unstable": {
    "version": [
-    20210709,
-    949
+    20210822,
+    39
+   ],
+   "deps": [
+    "org"
+   ],
+   "commit": "a1aa8496f2fd61305e43e03e6eeee2ff92aa9e24",
+   "sha256": "0sfz8rpvc9hidjj81wlc48vi7ii90mssgvfnp2z215phv67npbzp"
+  },
+  "stable": {
+   "version": [
+    0,
+    2,
+    4
    ],
    "deps": [
     "org"
    ],
-   "commit": "148aa124901ae598f69320e3dcada6325cdc2cf0",
-   "sha256": "0scj53w5kk62k294s7pfr15wqiiwvlprxhnmkrjmfx2gwyb1yh9i"
+   "commit": "a1aa8496f2fd61305e43e03e6eeee2ff92aa9e24",
+   "sha256": "0sfz8rpvc9hidjj81wlc48vi7ii90mssgvfnp2z215phv67npbzp"
   }
  },
  {
@@ -75878,11 +76310,11 @@
   "repo": "calvinwyoung/org-autolist",
   "unstable": {
    "version": [
-    20170924,
-    1901
+    20210810,
+    2215
    ],
-   "commit": "c82d1e83e982b5f0c106b8800e5b0cfd5f73fdc1",
-   "sha256": "0ykiafbdjb2iy0s1gr6l51gddjbk08iwj4v13hgm8b675bl0cw56"
+   "commit": "943de3a76a16acd54d924392f86e8ef04f1cb086",
+   "sha256": "1i6sa7pavgk4gal7fppd68brr8vm4jxma6nbkqwcb1djys1vg21b"
   },
   "stable": {
    "version": [
@@ -76685,32 +77117,30 @@
   "repo": "GuiltyDolphin/org-evil",
   "unstable": {
    "version": [
-    20180620,
-    1517
+    20210809,
+    1724
    ],
    "deps": [
     "dash",
     "evil",
-    "monitor",
     "org"
    ],
-   "commit": "3b4620edc606412ef75c0b5aa637af22486eb126",
-   "sha256": "0aqya9l9s55h5wd728iz15f53p5xajrfk8pn9gjxnw0i8m4d09sd"
+   "commit": "981b0931d043d3b0eb61fcab6258b5a88cc74d15",
+   "sha256": "05y8k7r9yc8x11v344fnnpc3iq4lcanwhpgy5xnczbbxxlc8x3pk"
   },
   "stable": {
    "version": [
     0,
-    5,
+    6,
     0
    ],
    "deps": [
     "dash",
     "evil",
-    "monitor",
     "org"
    ],
-   "commit": "3b4620edc606412ef75c0b5aa637af22486eb126",
-   "sha256": "0aqya9l9s55h5wd728iz15f53p5xajrfk8pn9gjxnw0i8m4d09sd"
+   "commit": "981b0931d043d3b0eb61fcab6258b5a88cc74d15",
+   "sha256": "05y8k7r9yc8x11v344fnnpc3iq4lcanwhpgy5xnczbbxxlc8x3pk"
   }
  },
  {
@@ -76736,20 +77166,20 @@
   "repo": "io12/org-fragtog",
   "unstable": {
    "version": [
-    20210713,
-    551
+    20210815,
+    2349
    ],
-   "commit": "479e0a1c3610dfe918d89a5f5a92c8aec37f131d",
-   "sha256": "02g4a5lsmalc5mcybimx7ils43w3ac6269n9kzcnw59bj0i5kkcj"
+   "commit": "15861261a437aca2ec858317de71603d2957b423",
+   "sha256": "0ra4sfy48p8pm1c7h8wlmbl68r4s0f4qc49xapvs550pm4mf3hiq"
   },
   "stable": {
    "version": [
     0,
-    3,
-    3
+    4,
+    0
    ],
-   "commit": "479e0a1c3610dfe918d89a5f5a92c8aec37f131d",
-   "sha256": "02g4a5lsmalc5mcybimx7ils43w3ac6269n9kzcnw59bj0i5kkcj"
+   "commit": "15861261a437aca2ec858317de71603d2957b423",
+   "sha256": "0ra4sfy48p8pm1c7h8wlmbl68r4s0f4qc49xapvs550pm4mf3hiq"
   }
  },
  {
@@ -76775,8 +77205,8 @@
   "repo": "kidd/org-gcal.el",
   "unstable": {
    "version": [
-    20210421,
-    2203
+    20210805,
+    2225
    ],
    "deps": [
     "alert",
@@ -76784,8 +77214,8 @@
     "request",
     "request-deferred"
    ],
-   "commit": "4c2616a4f85adc77b91aa054bb10e76b06f706d5",
-   "sha256": "0isw9inxbdrf5rwqhjasbbz8av9sn56nwz7xxksr69nk5mv7zm17"
+   "commit": "80e6f9501fc883f29d26b0c7fea25f8b101512bd",
+   "sha256": "0bx2smlls1mfsk4c9c9h3f3xy6fxm78damh96rcmgqk0y6mnvzph"
   },
   "stable": {
    "version": [
@@ -76985,30 +77415,30 @@
   "repo": "marcIhm/org-index",
   "unstable": {
    "version": [
-    20210709,
-    1801
+    20210820,
+    519
    ],
    "deps": [
     "dash",
     "org",
     "s"
    ],
-   "commit": "4abf3a90503d1837782a35759066ffa7ec7dea55",
-   "sha256": "0409n80whcpkgcmhqrywgcj5d6fhqv67dyw4spg54hv9dn1p47zd"
+   "commit": "7bc78ebf7c1c334e8cc73af44793a7eaffb66a99",
+   "sha256": "0g1ahvsn50kr79q9bbrmgf78j1wfcibjp0j57qv7kxiqc71s7s19"
   },
   "stable": {
    "version": [
     7,
-    3,
-    0
+    4,
+    2
    ],
    "deps": [
     "dash",
     "org",
     "s"
    ],
-   "commit": "4abf3a90503d1837782a35759066ffa7ec7dea55",
-   "sha256": "0409n80whcpkgcmhqrywgcj5d6fhqv67dyw4spg54hv9dn1p47zd"
+   "commit": "7bc78ebf7c1c334e8cc73af44793a7eaffb66a99",
+   "sha256": "0g1ahvsn50kr79q9bbrmgf78j1wfcibjp0j57qv7kxiqc71s7s19"
   }
  },
  {
@@ -77068,15 +77498,15 @@
   "repo": "ahungry/org-jira",
   "unstable": {
    "version": [
-    20210727,
-    519
+    20210813,
+    1834
    ],
    "deps": [
     "cl-lib",
     "dash",
     "request"
    ],
-   "commit": "c8b05805f897b5325e12d94e4f10a287219db44d",
+   "commit": "9de4310c3e853f76aa47bc5bf2dc404d4cf3226b",
    "sha256": "1vd49wxdj8r228xk9hpqig1f68m0iv5rsrj24ya4rdlf3z4671p4"
   },
   "stable": {
@@ -77102,14 +77532,14 @@
   "repo": "bastibe/org-journal",
   "unstable": {
    "version": [
-    20210714,
-    911
+    20210812,
+    1749
    ],
    "deps": [
     "org"
    ],
-   "commit": "6c3a2fdb6c85253a32992a29edb976407bad4d77",
-   "sha256": "0rxrsqj3a8qchjhm9kb37zd9h1h1lcqfg2gwsgab74rfyfgf9ryd"
+   "commit": "9757996ca058029800c4801fba315b1d1614dcb2",
+   "sha256": "1h7b165y4z2p7qqbndqh2jyw4fgq50hqxmj2xv24shbjyqg350dh"
   },
   "stable": {
    "version": [
@@ -77221,14 +77651,14 @@
   "repo": "stardiviner/org-link-beautify",
   "unstable": {
    "version": [
-    20210724,
-    1406
+    20210822,
+    322
    ],
    "deps": [
     "all-the-icons"
    ],
-   "commit": "e34c314b84a0c2aef50772baa7c849f54323f598",
-   "sha256": "0bq1fl8qn3sf9wmqjj27ii42b95g501c16dbwziapvm3jhw3cz6h"
+   "commit": "c26ea28e6093d23621b9ec20e811986f604c192e",
+   "sha256": "05zjjsmavpj7klb814xyd58nszladc9wfkybzr8pqfk304bdv0yx"
   }
  },
  {
@@ -77350,26 +77780,20 @@
   "repo": "org-mime/org-mime",
   "unstable": {
    "version": [
-    20210309,
-    1028
-   ],
-   "deps": [
-    "cl-lib"
+    20210821,
+    341
    ],
-   "commit": "eb21c02ba8f97fe69c14dc657a7883b982664649",
-   "sha256": "0bgrp39mi8pqfr8hfd2lgjil3br55bgilhj09hy3v6klzypbdviy"
+   "commit": "21692f16ce436d9d2a546230f1e124beec0be7ee",
+   "sha256": "0gvir8c8b2m5z784ml5h957f7mxgp3vn7v91p6igaq5bjf5xcfpp"
   },
   "stable": {
    "version": [
     0,
     2,
-    1
-   ],
-   "deps": [
-    "cl-lib"
+    2
    ],
-   "commit": "3974bd41902a810d18a787e49f07cddd7849c693",
-   "sha256": "0vchyd80ybvr6317dwm50nxcgxfrpc0bz6259vnrh24p5sb8shbj"
+   "commit": "21692f16ce436d9d2a546230f1e124beec0be7ee",
+   "sha256": "0gvir8c8b2m5z784ml5h957f7mxgp3vn7v91p6igaq5bjf5xcfpp"
   }
  },
  {
@@ -77414,15 +77838,15 @@
    "version": [
     5,
     7,
-    0
+    1
    ],
    "deps": [
     "dash",
     "org",
     "s"
    ],
-   "commit": "e14205312c54a1c97491c7f847d296b09f5f57b0",
-   "sha256": "030fsgdp8cg2h8mlxq6769l158pqcwnv4r3bl36lpjs950lv9pas"
+   "commit": "4435cd5fc94c00f6e6054324a3e022ad0e37ae0f",
+   "sha256": "0vk9zv6zx7s1wryfhjwzmpj5asdlkn7zlwwvk9hvf5cv9injf1wx"
   }
  },
  {
@@ -77475,13 +77899,13 @@
   "repo": "jeremy-compostella/org-msg",
   "unstable": {
    "version": [
-    20210728,
-    2037
+    20210729,
+    2144
    ],
    "deps": [
     "htmlize"
    ],
-   "commit": "bb51a47513d1c4232aca8ca2c705ec57bd174b4b",
+   "commit": "eb01f60b1ddc132f616d2c1f4038c23f42fc3847",
    "sha256": "01xhhq0r36hkfhhacvwm7nwajvl7j8v3qbpn1xhi3vyy3zabhpzp"
   }
  },
@@ -77887,8 +78311,8 @@
    "deps": [
     "org"
    ],
-   "commit": "5010b90fd09f484268f731b855d394deb8b5fc3d",
-   "sha256": "0k8l7qmxbxbzc4g0xh4ipssls78fky0cq2lg3864qdli820wzy5b"
+   "commit": "7414e406326622dbfb5aaf2905c4ac9f6696d6ed",
+   "sha256": "0cq2j0fcjlg7zvqim7hkbdsnlzw247vaba847d5n0d1yxl0527b6"
   }
  },
  {
@@ -78171,28 +78595,28 @@
   "repo": "oer/org-re-reveal",
   "unstable": {
    "version": [
-    20210507,
-    1615
+    20210811,
+    710
    ],
    "deps": [
     "htmlize",
     "org"
    ],
-   "commit": "cf000894f6e5d0627151e2bec5b1a54a311ad53e",
-   "sha256": "1lfvhc4gly06rq5i2fgjydg4rsy7vgksa8hpydsvklr0ypvc1hcc"
+   "commit": "ee712db65782ddc2bffe19c60cdc40b72ce56769",
+   "sha256": "0bnb8h13wpgw1i91zc701agbcdar1ns81b0kqpl8raczr9mg5dvf"
   },
   "stable": {
    "version": [
     3,
-    9,
+    10,
     0
    ],
    "deps": [
     "htmlize",
     "org"
    ],
-   "commit": "4538c06fab9a7259aa1fb40e93a43dcfacef27c1",
-   "sha256": "1lfvhc4gly06rq5i2fgjydg4rsy7vgksa8hpydsvklr0ypvc1hcc"
+   "commit": "95c5ad99bc1180d23b69156abc2fb4a95592048c",
+   "sha256": "0bnb8h13wpgw1i91zc701agbcdar1ns81b0kqpl8raczr9mg5dvf"
   }
  },
  {
@@ -78303,8 +78727,8 @@
   "repo": "jkitchin/org-ref",
   "unstable": {
    "version": [
-    20210726,
-    1533
+    20210823,
+    27
    ],
    "deps": [
     "bibtex-completion",
@@ -78319,28 +78743,30 @@
     "pdf-tools",
     "s"
    ],
-   "commit": "839ca73f3ae451efbf82859dcd17b63375cb8d76",
-   "sha256": "0zhzxmwlgwa0c27rfqpbpz7k477mm5ahhxyvmkvk6nafv5gdryc6"
+   "commit": "37b64e6cc1068c1b7ffe579851a345aa57772333",
+   "sha256": "0xd1qp8dfy8n8b2n3rsdzm8vrfl7dii142kw330s8jp3pavww1f6"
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
    "deps": [
+    "bibtex-completion",
     "dash",
     "f",
     "helm",
     "helm-bibtex",
+    "htmlize",
     "hydra",
     "ivy",
     "key-chord",
     "pdf-tools",
     "s"
    ],
-   "commit": "db6c52f41faba686a378a8c57356a563f5cef496",
-   "sha256": "0kx6w3zz5gmlmr9bx1mdq1k8ykkbnll6m91z90p6f2xm96j627j6"
+   "commit": "37b64e6cc1068c1b7ffe579851a345aa57772333",
+   "sha256": "0xd1qp8dfy8n8b2n3rsdzm8vrfl7dii142kw330s8jp3pavww1f6"
   }
  },
  {
@@ -78440,14 +78866,14 @@
  },
  {
   "ename": "org-roam",
-  "commit": "6358b4fe160432cee80e6c15eac26764a92aac8a",
-  "sha256": "16xab5rz98bavk3vjmb5bxl4r5kpynnw40m0ahy1kl6cax51kx0y",
+  "commit": "27c8b4c527d17203d6b30a92838c1784a0bcc5fb",
+  "sha256": "1cb7w656w8z126fz171ikwh0aliyb87k4912kpf54rm22ck8c33s",
   "fetcher": "github",
   "repo": "org-roam/org-roam",
   "unstable": {
    "version": [
-    20210729,
-    1527
+    20210825,
+    1600
    ],
    "deps": [
     "dash",
@@ -78457,13 +78883,13 @@
     "magit-section",
     "org"
    ],
-   "commit": "127d6efa485c2d7846e1ec88954f4bf93623281f",
-   "sha256": "1663brqgysfkn5ja26jm6f4rf8zjdvrbbfkwi0xcfkac2sg2f4bq"
+   "commit": "74a6fd598a03d8d981c21267e9aa25e73d125bcd",
+   "sha256": "0mm3d8zbnamscnbqmdkqqsj6qy30j83gqdlgwacw1r8n1ncwx8sa"
   },
   "stable": {
    "version": [
     2,
-    0,
+    1,
     0
    ],
    "deps": [
@@ -78474,8 +78900,8 @@
     "magit-section",
     "org"
    ],
-   "commit": "3a78422a099261317d369be58947f4d4b3df1da3",
-   "sha256": "0mslrdgd41czay3w7znz4qsv1h0p3zqfsq6bkyxmxfyd2w5z82zf"
+   "commit": "f819720c510185af713522c592833ec9f2934251",
+   "sha256": "092xn0sqc7b7f6pdf7m6c3giqqbh6fq02mfz8qrg0wmx4ds1isqp"
   }
  },
  {
@@ -78486,16 +78912,16 @@
   "repo": "org-roam/org-roam-bibtex",
   "unstable": {
    "version": [
-    20210729,
-    1238
+    20210810,
+    1626
    ],
    "deps": [
     "bibtex-completion",
     "org-ref",
     "org-roam"
    ],
-   "commit": "919ec8d837a7a3bd25232bdba17a0208efaefb2a",
-   "sha256": "0ir7516ngagf8mvy3qdir50bfigrqd2pl45c4g2y5cih5lvmfsn6"
+   "commit": "c13a05b2c855ba1516241d8a1de33bf2c689d6e4",
+   "sha256": "0m1mr0c6wmiw54qiqz6dm74l1cn0khywndyqfdmss3l52sipzc9x"
   },
   "stable": {
    "version": [
@@ -78512,46 +78938,6 @@
    "sha256": "04vc2w7x2lyamp0qa1y274smsf9x2qxr1igrpz9f4y5ha5332px5"
   }
  },
- {
-  "ename": "org-roam-server",
-  "commit": "40932819ae514a015f998a687d3cf651b30a79a1",
-  "sha256": "1bizzzmi1bx996n9g9rmkvpm229ipmpdacmh2jd3pvn8kx6252bm",
-  "fetcher": "github",
-  "repo": "org-roam/org-roam-server",
-  "unstable": {
-   "version": [
-    20210723,
-    1424
-   ],
-   "deps": [
-    "dash",
-    "f",
-    "org",
-    "org-roam",
-    "s",
-    "simple-httpd"
-   ],
-   "commit": "35cd20280428470d37c1bff18d26cd49436ec3a2",
-   "sha256": "0xf229xkvzwaxwg2aqxgxpsi89aw3dp76ixhpkwyx6l52798nznf"
-  },
-  "stable": {
-   "version": [
-    1,
-    1,
-    2
-   ],
-   "deps": [
-    "dash",
-    "f",
-    "org",
-    "org-roam",
-    "s",
-    "simple-httpd"
-   ],
-   "commit": "2093ea5a1a1f2d128dd377778472a481913717b4",
-   "sha256": "1jp8mkqx1l3w166b16l2d5zsqjcc836bkclplgjk4laysb6msry8"
-  }
- },
  {
   "ename": "org-rtm",
   "commit": "855ea20024b606314f8590129259747cac0bcc97",
@@ -78578,8 +78964,8 @@
   "repo": "tyler-dodge/org-runbook",
   "unstable": {
    "version": [
-    20210502,
-    1732
+    20210825,
+    1544
    ],
    "deps": [
     "dash",
@@ -78590,8 +78976,8 @@
     "s",
     "seq"
    ],
-   "commit": "3206b4ea40614ba87a1b12f66ad0f84354bcdafb",
-   "sha256": "0b2gs6hm8k25539m7hxbhh5jza37mdfv3z763r130fxj3b646v01"
+   "commit": "db59e2e9d4230997cca4cbf3a5bb1a89fd38f87f",
+   "sha256": "1444qsf3fyygw0bpl805fqfyh2mygc821iy2i6cpfyaibrz0n6hj"
   },
   "stable": {
    "version": [
@@ -78736,16 +79122,16 @@
   "repo": "alhassy/org-special-block-extras",
   "unstable": {
    "version": [
-    20210228,
-    212
+    20210806,
+    154
    ],
    "deps": [
     "dash",
     "org",
     "s"
    ],
-   "commit": "143146d5bab10e32d4a24f4c3e5e30905b0f3176",
-   "sha256": "1wbb5isfm1ixv2zbys75cn276zcr2927j3h2crb081acygm78qqv"
+   "commit": "8b7bbcb239cb08ca96a950cf59bb5e9617bee2cc",
+   "sha256": "11qni2i00ck0kh2x334gahhr4lhnh03mvn69bzvivnx8rlk6w1f7"
   },
   "stable": {
    "version": [
@@ -79598,16 +79984,16 @@
   "repo": "marcIhm/org-working-set",
   "unstable": {
    "version": [
-    20210320,
-    1019
+    20210802,
+    1435
    ],
    "deps": [
     "dash",
     "org",
     "s"
    ],
-   "commit": "f5512304dccc152816f9957f5627c814bcb0f683",
-   "sha256": "0kg2bjwp66fml3836zfr15aadh5d7srg8ai69g0nxk1kmalbxkdv"
+   "commit": "bced50755c45047565a3ab395c3b5e59ab15cc8e",
+   "sha256": "155gxp0ysfwgiykw0zjzrm86pd9f2nz5whlcjm51apqd0439jjv9"
   },
   "stable": {
    "version": [
@@ -79917,14 +80303,14 @@
    "version": [
     1,
     7,
-    0
+    1
    ],
    "deps": [
     "magit",
     "org"
    ],
-   "commit": "26242895ef1642bf30c63683fb224fdba25e0853",
-   "sha256": "1xd58yqqsb79lgxkhxs4s50jq8f3639k6fhlza9hsy53apfczkal"
+   "commit": "f956d802f19ea495efa95af6c673588afeb3adc5",
+   "sha256": "0mbcr98xq3zim01dk1fbyc1vajnjwx90k62mygv343rhrd05v44m"
   }
  },
  {
@@ -80045,8 +80431,8 @@
     20210722,
     737
    ],
-   "commit": "6f3ab471da576938d8200ce600fbb02dcb947f16",
-   "sha256": "1f8dspi9xizrxylff2zllwzz9lzrg3wr9cx0d5qzs74bs685vwwy"
+   "commit": "6bb7deaea9ca01137e7cbd74ff23559e6a4d85e7",
+   "sha256": "0kq5fa3dkz6a8y8zyf588032hlmpvjl7mn7y6m2mjsamf7fxnh3h"
   },
   "stable": {
    "version": [
@@ -80066,11 +80452,11 @@
   "repo": "tbanel/orgaggregate",
   "unstable": {
    "version": [
-    20210315,
-    1415
+    20210819,
+    1739
    ],
-   "commit": "639ec296ccca4e2f7405e9ef72506fad609f2167",
-   "sha256": "0nkm6y851sm1bp8ch9d7dxi1z07qs1254ab8zjv16hvq8arp0s6c"
+   "commit": "141577373600e7be16a5b67284165f54e8743505",
+   "sha256": "0nhaigi53nygw0fvmj335sd2kin3rlhh501sx4asdvdlhm28n2hr"
   }
  },
  {
@@ -80927,11 +81313,11 @@
   "url": "https://git.sr.ht/~abrahms/ox-gemini",
   "unstable": {
    "version": [
-    20210102,
-    1517
+    20210819,
+    437
    ],
-   "commit": "d88c10bcb10fc463fa5a2f6e29c8c94b75a314c0",
-   "sha256": "1f8kbg5vjd1k7fak3v56b77yk612j6vmzx4xzx3m2vq3f0nyxq29"
+   "commit": "b69e7418fdd12c6228079886d42c12fe1342727c",
+   "sha256": "0z011ipycqr4rvf305z2fdd7zhgqaak4hx7kgzh0yap20h6xqlww"
   }
  },
  {
@@ -81018,8 +81404,8 @@
    "deps": [
     "org"
    ],
-   "commit": "8345ceb90ff1314d598c6b67ba6ee7616e2b0bc4",
-   "sha256": "09x5dr4kc9pxz8iw1ibl262164akr1m5gms5cws2q3zy04qjqfzl"
+   "commit": "6ec3d054ddadbca1f5effb961c1db583e377ca35",
+   "sha256": "1vhyq9hbvbny9lj0h8fw7xk2i0fxcwn3v8rhwh6fjns86m7zy0lj"
   },
   "stable": {
    "version": [
@@ -81375,14 +81761,14 @@
   "repo": "yjwen/org-reveal",
   "unstable": {
    "version": [
-    20210705,
-    2321
+    20210815,
+    907
    ],
    "deps": [
     "org"
    ],
-   "commit": "014561540bdc5dc6fe68671cadcc3793a65f6b54",
-   "sha256": "1hha8f9vb6pmszpz0xx4lj2imm2nh81mgrvsblvbm92k4qvmk6z4"
+   "commit": "8eae719acc18592a916715e74984e9222bb6d5fa",
+   "sha256": "12r4s8xkmyiyv8pcf0zy2jh2dp582rx41pggnfh44cd27skafd30"
   }
  },
  {
@@ -81640,16 +82026,16 @@
   "repo": "LaurenceWarne/ox-yaow.el",
   "unstable": {
    "version": [
-    20210706,
-    1059
+    20210815,
+    1957
    ],
    "deps": [
     "dash",
     "f",
     "s"
    ],
-   "commit": "c7eca0130c35b3a8adcade637a35d1474368f4e9",
-   "sha256": "1k8vr1z9h6qywl037fh5p7ji0k78zm18r4qg996jghdk9sfxasfx"
+   "commit": "e20e52ef2968323d26a2e6cd0843c9b36195a1ff",
+   "sha256": "0q5k38raqq7ms4wdxqwxhc0pga31wn3v35dc0cv8dr687i9ck0s5"
   },
   "stable": {
    "version": [
@@ -82281,15 +82667,15 @@
   "repo": "joostkremers/pandoc-mode",
   "unstable": {
    "version": [
-    20210317,
-    2340
+    20210819,
+    1141
    ],
    "deps": [
     "dash",
     "hydra"
    ],
-   "commit": "2ad3cfa3045e0a3bcbdee02819c6fd356a8bc40c",
-   "sha256": "1m6c5y95asrw7fkn9sah6a38glr66vb35d3g6gc8lcvh2ikmgjn1"
+   "commit": "39167ff0e9293b4632cf162a32c9d0b6990a371d",
+   "sha256": "1rbn8vj1aazwzzzs79455qcd5w04l82xw4y00xn199mch95rim5d"
   },
   "stable": {
    "version": [
@@ -82660,20 +83046,20 @@
   "repo": "joostkremers/parsebib",
   "unstable": {
    "version": [
-    20210108,
-    1525
+    20210809,
+    2049
    ],
-   "commit": "25ea94f57c6f3531dd8383f8c5a45ee8d81272bd",
-   "sha256": "1d3ysh82gh5mg07hlz3ll782lldnaj0xmyabv18jln4y2xd7ncni"
+   "commit": "8d7cf64badde2b14baac277cac85e83777da9409",
+   "sha256": "1hd6izpb4irinjmfy7zxy8fqnr1fm4iw2sipvl9261nm68dzha6z"
   },
   "stable": {
    "version": [
-    2,
-    4,
+    3,
+    0,
     1
    ],
-   "commit": "25ea94f57c6f3531dd8383f8c5a45ee8d81272bd",
-   "sha256": "1d3ysh82gh5mg07hlz3ll782lldnaj0xmyabv18jln4y2xd7ncni"
+   "commit": "8d7cf64badde2b14baac277cac85e83777da9409",
+   "sha256": "1hd6izpb4irinjmfy7zxy8fqnr1fm4iw2sipvl9261nm68dzha6z"
   }
  },
  {
@@ -82720,8 +83106,8 @@
    "deps": [
     "a"
    ],
-   "commit": "eff941126859bc9e949eae5cd6c2592e731629f2",
-   "sha256": "0fr8giy750nr2mzl61sk0z2c7544q2pyglj4xwz1gk3gxm1b4jay"
+   "commit": "1bb3800f8f2417b0b881f57448ccb4acd1fe5b8d",
+   "sha256": "0894vhyx1phq8mdynnnqflcgi2a54hi926f4dk8slawzx1cb9xxb"
   },
   "stable": {
    "version": [
@@ -83240,11 +83626,20 @@
   "repo": "JonWaltman/pcmpl-args.el",
   "unstable": {
    "version": [
-    20210729,
-    331
+    20210805,
+    1537
    ],
-   "commit": "7d444d5793c779a863d5834572c1dae4d87a250b",
-   "sha256": "0mvpbv0y25qvk42yrhkawbimff92mbd8kgpcb8rb3lvdjv4mh0n0"
+   "commit": "5f2943fd70d94065496c52d21f05eb89028637cc",
+   "sha256": "19xwwpfcf0l9jh7xixyjd5adivj27jw00zvxb7n1240k5p332pzi"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    3
+   ],
+   "commit": "5f2943fd70d94065496c52d21f05eb89028637cc",
+   "sha256": "19xwwpfcf0l9jh7xixyjd5adivj27jw00zvxb7n1240k5p332pzi"
   }
  },
  {
@@ -83834,25 +84229,25 @@
   "repo": "nex3/perspective-el",
   "unstable": {
    "version": [
-    20210709,
-    2353
+    20210821,
+    259
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "b55aec612db791a1720232df0e2df0d3597d850b",
-   "sha256": "01bh8cs54mnikzrbhxc03588mrx8wsn2vqgb12j47g4lmg93759w"
+   "commit": "1c257f35ccabaa807d3a79f6daed7b6a5872d27b",
+   "sha256": "0rgkajcw7fismqmww1r0yy84hnqripx5dwklf2mfm042whn9bqgf"
   },
   "stable": {
    "version": [
     2,
-    15
+    16
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "dd2a380ac71edf1321a6462f14668baf99879e80",
-   "sha256": "0l9i7ky25d9ii04w2brgxc8dk2rky50naba8lbfqi7hcc34z8pp6"
+   "commit": "c052ab2ce23f969ad2b7853ba0b3cbd4a5954c47",
+   "sha256": "0hg4rj3v748f6k4fwa21g683vs3bfya0wg9r9xdg216kdhfdk5j7"
   }
  },
  {
@@ -84293,11 +84688,11 @@
   "repo": "emacs-php/php-mode",
   "unstable": {
    "version": [
-    20210714,
-    1700
+    20210808,
+    1745
    ],
-   "commit": "4b0e9f84d063c476b211ec89b2a17bddac138911",
-   "sha256": "0jw2c8fmj0m39xms301diid7l1wkhcpxh6mw2mrdla8as31vgygv"
+   "commit": "8212f415fc5de2dedfc74d797b3951b2cbfb6f58",
+   "sha256": "1r9arl0v33rqgvi98xz63pf56kb7d8j1j1p74ky89g5zk8zzivd3"
   },
   "stable": {
    "version": [
@@ -84317,20 +84712,20 @@
   "repo": "vpxyz/php-quickhelp",
   "unstable": {
    "version": [
-    20210725,
-    1413
+    20210819,
+    2025
    ],
-   "commit": "18678b9648a4227e612df773bac9ec46fc51b75d",
-   "sha256": "0x2n95sd85486irk04ig07lmilzc5v3448ys6p0kwn7357iir6wv"
+   "commit": "d5e11b7a6bad64550521e8822139a33218b8c9bb",
+   "sha256": "1d9rg699wl67qkb93r4qnjn0ng4xn9c2g6kc98zaiy2v0v2wcv8g"
   },
   "stable": {
    "version": [
     0,
     5,
-    4
+    5
    ],
-   "commit": "18678b9648a4227e612df773bac9ec46fc51b75d",
-   "sha256": "0x2n95sd85486irk04ig07lmilzc5v3448ys6p0kwn7357iir6wv"
+   "commit": "d5e11b7a6bad64550521e8822139a33218b8c9bb",
+   "sha256": "1d9rg699wl67qkb93r4qnjn0ng4xn9c2g6kc98zaiy2v0v2wcv8g"
   }
  },
  {
@@ -84586,11 +84981,11 @@
   "repo": "johanclaesson/picpocket",
   "unstable": {
    "version": [
-    20210103,
-    2315
+    20210806,
+    1135
    ],
-   "commit": "fa3a49f011b5ae139728548fec7375743f61c7c7",
-   "sha256": "1vb358jyfs3px70ah60dmlz5azdfkva9xrw3mgrr4060vcy7w4q1"
+   "commit": "7e30e96c26b1ff0d374612534c3e09d309426252",
+   "sha256": "0sx4493sxgw0fd7b48h8biygnd10k5bl69hhsd69a4yc7yq1zbnm"
   }
  },
  {
@@ -84992,6 +85387,21 @@
    "sha256": "0nk12dcppdyhav6m6yf7abpywyd7amxd4237zsfd32w4zxsx39k1"
   }
  },
+ {
+  "ename": "pkg-overview",
+  "commit": "5d4cf5e09d33a4fe22ebf36ed2b5d487cefbf5c6",
+  "sha256": "0m6q602yp9xlj2hikyjhc616017q42a39v6p64f6l7v1gk8ri61n",
+  "fetcher": "github",
+  "repo": "Boruch-Baum/emacs-pkg-overview",
+  "unstable": {
+   "version": [
+    20210802,
+    1509
+   ],
+   "commit": "9b2e416758a6c107bb8cc670ec4d2627f82d5590",
+   "sha256": "1p15jyjpiikx5y3syvhrdxabhhl898af88dv3fi95gm8v39n35i0"
+  }
+ },
  {
   "ename": "pkgbuild-mode",
   "commit": "ca7bf43ef8893bf04e9658390e306ef69e80a156",
@@ -85562,8 +85972,8 @@
   "repo": "alphapapa/pocket-reader.el",
   "unstable": {
    "version": [
-    20200828,
-    9
+    20210824,
+    658
    ],
    "deps": [
     "dash",
@@ -85575,8 +85985,8 @@
     "rainbow-identifiers",
     "s"
    ],
-   "commit": "dbb7b043edb42341b7f48ce0d81ba08c3c676076",
-   "sha256": "1xkhk8zb84c8jdgc5yjizzfyf265gk110fv8adww270sqg71la9v"
+   "commit": "0a177d4a3b4b2532be7f0775e5cc41e6382a45d4",
+   "sha256": "00ik1lgz9gzpx6701z26y0m064gf574ir4hjf1b2a052917gi97a"
   },
   "stable": {
    "version": [
@@ -87055,14 +87465,14 @@
   "repo": "alphapapa/prism.el",
   "unstable": {
    "version": [
-    20201228,
-    141
+    20210804,
+    417
    ],
    "deps": [
     "dash"
    ],
-   "commit": "9e38442d95a49199e1a2e69aefbfe139ca9036ab",
-   "sha256": "1x42lfp3ay31lvdmjsvwqblci1bbwxhddq58fq1ip108lwqazl87"
+   "commit": "b0cbdaf4916c1cf348a8f0e4f6158e040a627562",
+   "sha256": "1h5fca47kinwr5qy58nh0bqn259vcj540013wb7kwki6ab33l809"
   },
   "stable": {
    "version": [
@@ -87484,26 +87894,20 @@
   "repo": "bbatsov/projectile",
   "unstable": {
    "version": [
-    20210701,
-    441
-   ],
-   "deps": [
-    "pkg-info"
+    20210825,
+    649
    ],
-   "commit": "da08a9103b5ba3b38ef031a9627a19436eb318b5",
-   "sha256": "08y36qvr20888jc2b5172qgah0xpp9bc3iwp38w8clfrjfd28g2s"
+   "commit": "db5748ea4a6428136769e7e50c6d0a12aa7acd8f",
+   "sha256": "0zfvv7iyb0n61hd3q1jk0bldpfwhw49kd61c5wd44g437vr7jm6x"
   },
   "stable": {
    "version": [
     2,
-    4,
+    5,
     0
    ],
-   "deps": [
-    "pkg-info"
-   ],
-   "commit": "bbb7b8d4c498e88046e4e6227990626f2b5dbe1b",
-   "sha256": "0w2s1mxbi8qqv0k34q0jj368n0p764rz72grdzzrmdlc96bbd03s"
+   "commit": "a2a1aba8aa12d0ff0e044c4336a5c2598c259720",
+   "sha256": "0wyq23xsfwpzfzncs2wr5ap4x2jh9r95qnhlzr8igq3325vm0b4f"
   }
  },
  {
@@ -87564,8 +87968,8 @@
   "repo": "asok/projectile-rails",
   "unstable": {
    "version": [
-    20210625,
-    708
+    20210810,
+    1303
    ],
    "deps": [
     "dash",
@@ -87575,8 +87979,8 @@
     "projectile",
     "rake"
    ],
-   "commit": "6a18ada3566ab2cb795129e3dfca2a32cc413fb8",
-   "sha256": "1xr6ha5jkczpbdqpxf8s4qggvx4arwky6mfwaji2kjnkk0ajjyda"
+   "commit": "30828afbfa7b0e07970e3e668e975e7916b824c4",
+   "sha256": "1m1n1rvna9qhq3dl4sd90lnkzvk7vaz2832r3zhfyg6l5d7dybh6"
   },
   "stable": {
    "version": [
@@ -87897,11 +88301,11 @@
   "repo": "ProofGeneral/PG",
   "unstable": {
    "version": [
-    20210607,
-    1422
+    20210820,
+    2321
    ],
-   "commit": "bc86736abb728ec0d28abc90ef0adae21d29a66a",
-   "sha256": "00cga3n9nj2xa3ivb0fdkkdx3k11fp4879y188738631yd1x2lsa"
+   "commit": "f84e634c99d0c6bad17e8840baf7b6173563188f",
+   "sha256": "07gr1czqh23kz0nw29vdg60vrc5yj9p4rymlplb6xbkq91lncnrd"
   },
   "stable": {
    "version": [
@@ -88004,17 +88408,19 @@
     20200619,
     1742
    ],
-   "commit": "53365065d9b8549a5c7b7ef1e7e0fd22926dbd07",
-   "sha256": "07r0mvflnhhnqc5igmv6r894nrv70a4j6sf9fzz23ka945ss5dgq"
+   "commit": "38f6e15e77a4e33a669d5d37efd87edfa15c7c04",
+   "sha256": "1n6xp8yk7vkvgigy46ybvzd3a9597c6qg0zyc9bbhqk93vhwxqkk"
   },
   "stable": {
    "version": [
     3,
-    17,
-    3
+    18,
+    0,
+    -1,
+    1
    ],
-   "commit": "909a0f36a10075c4b4bc70fdee2c7e32dd612a72",
-   "sha256": "08644kaxhpjs38q5q4fp01yr0wakg1ijha4g3lzp2ifg7y3c465d"
+   "commit": "1a1710b19de57c6f68ebe599a6a22de2392e6018",
+   "sha256": "0v006kvgmy1m4fpkg15pa1pdf1c2xwn4vbr952jrk1z24sfyljdy"
   }
  },
  {
@@ -88858,16 +89264,18 @@
   "repo": "dwcoates/pygn-mode",
   "unstable": {
    "version": [
-    20210724,
-    2207
+    20210824,
+    1323
    ],
    "deps": [
     "ivy",
     "nav-flash",
+    "tree-sitter",
+    "tree-sitter-langs",
     "uci-mode"
    ],
-   "commit": "7298c3cd798853309bece115848e9d0400a7a627",
-   "sha256": "049aw0cs8kh4p2113v7f2cxcv9277zby02hxalg86bx0rdy8yaz5"
+   "commit": "f3d6b5c6c8f74d7c54808759f71ff26c91c0b7e6",
+   "sha256": "1v5gisi22d2syb5vd9plydncjlz3hqyx9fhzamxjcmpybdzss80m"
   },
   "stable": {
    "version": [
@@ -88892,15 +89300,15 @@
   "repo": "tumashu/pyim",
   "unstable": {
    "version": [
-    20210720,
-    47
+    20210803,
+    226
    ],
    "deps": [
     "async",
     "xr"
    ],
-   "commit": "ace904840c676297138ed62abb4f1d05c837fd4c",
-   "sha256": "117h1zanyjlb566kzdx014xjzryvf6qvqa37zbyb821ajxjlpkk0"
+   "commit": "c2604a549b26b7a2125f986e9d34f0b58353336d",
+   "sha256": "1ikvg9qk4zzp3ch5glihdzhwhijs3vhrn6y1wc2d68h17j7li1gl"
   },
   "stable": {
    "version": [
@@ -89062,17 +89470,17 @@
     20210411,
     1931
    ],
-   "commit": "ca3bc53fd8d628473fba25c7736d0abfac8e4a4a",
-   "sha256": "0yhkj2468si884x748v0a3jhzyg890fvxv02y5g5v8alpj19j1jj"
+   "commit": "23488352bc0dbdfa519abb527af3d676244b7106",
+   "sha256": "0gfig5fnmsvqbfcxd973v31zhvrdldma9grxliy83p7jzphs5kgp"
   },
   "stable": {
    "version": [
     2,
-    9,
-    6
+    10,
+    2
    ],
-   "commit": "444f654e23de0772036c0e29c8e5745e48a8970c",
-   "sha256": "15yw69v1cj6zkndk60c2g0dgl0khh8bfm1lrwhjffpdjfc7nkc9a"
+   "commit": "591a23adcfdd2fe20b8cfdb9e4e07772c8f454f8",
+   "sha256": "06xrv79ns4bsk819iqrhjcb36k925yl2zi93l6sv7r228y0y8jl6"
   }
  },
  {
@@ -89343,11 +89751,11 @@
   "repo": "python-mode-devs/python-mode",
   "unstable": {
    "version": [
-    20210620,
-    1854
+    20210809,
+    1849
    ],
-   "commit": "3f0be5ace492d2ddd8405f4b5186ef89caee762e",
-   "sha256": "17clkgs94dgq5nsjlwkr52m5s446ibfss3qc8a8m0zaz6j4f8l1m"
+   "commit": "f43ab088af83ec20c5a70acc3559980c94ed2910",
+   "sha256": "0bflpbjv5j9q15qhm9q0yaaw0sfncx3dw5najvsj2rhiw5i47xx3"
   },
   "stable": {
    "version": [
@@ -90085,14 +90493,14 @@
   "repo": "stardiviner/emacs-rainbow-fart",
   "unstable": {
    "version": [
-    20210202,
-    846
+    20210803,
+    922
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "61acc77535720f7ed3b8f680fa9d9a1871832f11",
-   "sha256": "063a76lvyx83h7smplghcg5zxkncx017kjc25y74diwsda16sn0z"
+   "commit": "57fe85c0f03917f6867833636a5617cbfa663a29",
+   "sha256": "1y97a876gsva2pr75b4psfs8hd26vd2drfsbfg79hazcqvr51c5j"
   }
  },
  {
@@ -90391,11 +90799,11 @@
   "repo": "thiagoa/rbtagger",
   "unstable": {
    "version": [
-    20200911,
-    2209
+    20210814,
+    1656
    ],
-   "commit": "32d1df138a9b70530ec7a71dc85aa6e133a6cd95",
-   "sha256": "0bcd54pfy6sw95nc344ahpd2m7a7w6x2qf7badda2sil3bk6fcd1"
+   "commit": "1cc5e965a221a5987ce0e075825d8002f0862f33",
+   "sha256": "03drdmjkmzsz1cd78k2crlzcvvqqx43dj892n9z52z8ia3c36dvk"
   },
   "stable": {
    "version": [
@@ -91001,11 +91409,11 @@
   "repo": "nickdrozd/reazon",
   "unstable": {
    "version": [
-    20180921,
-    1437
+    20210815,
+    1519
    ],
-   "commit": "020be6467a83957adcbdcb192b61f2c76a94079b",
-   "sha256": "18la2g0srybr10vm1dajgbxi67j1l0cs08mr696hxb6m558yxdv5"
+   "commit": "1bfce512612eb679d06356b5c070e6f8743fd0dc",
+   "sha256": "1059dqsj19k7yb2lw2vy1s6pdhbl0l4vmsfd2lscwsa6kw42kjp0"
   },
   "stable": {
    "version": [
@@ -91027,8 +91435,8 @@
     20180324,
     821
    ],
-   "commit": "9ac0c71c2858b76dc5499f62c7c7fb7f9e8f16bc",
-   "sha256": "0a0qf118gj2fag3j57zmli47939rn1jayvs2fwa4l280ipfvp2m7"
+   "commit": "4b8b5aae9099185e07c2b4cac4943c7f66a3f003",
+   "sha256": "0y2kcs6zgi3dijagyz6lxbv6gi2mih8m943fhjrzkj35wfvjmhsz"
   },
   "stable": {
    "version": [
@@ -91935,11 +92343,11 @@
   "repo": "tkf/emacs-request",
   "unstable": {
    "version": [
-    20210410,
-    2218
+    20210816,
+    200
    ],
-   "commit": "f3a5b4352e9f444ace2a332939abff504b573887",
-   "sha256": "0jdha6qjc1ngprmi4nqj8d8hs1dsjkpa39rk85z2132yhaca6lga"
+   "commit": "2b68b3ca543f1dfbebb43a44f20601c3947bd729",
+   "sha256": "0b8h93jac2rn0zpm50zmjdz0klhhvhyw1apgpngvzfvq4agx457s"
   },
   "stable": {
    "version": [
@@ -91966,8 +92374,8 @@
     "deferred",
     "request"
    ],
-   "commit": "f3a5b4352e9f444ace2a332939abff504b573887",
-   "sha256": "0jdha6qjc1ngprmi4nqj8d8hs1dsjkpa39rk85z2132yhaca6lga"
+   "commit": "2b68b3ca543f1dfbebb43a44f20601c3947bd729",
+   "sha256": "0b8h93jac2rn0zpm50zmjdz0klhhvhyw1apgpngvzfvq4agx457s"
   },
   "stable": {
    "version": [
@@ -92110,11 +92518,11 @@
   "repo": "pashky/restclient.el",
   "unstable": {
    "version": [
-    20210511,
-    1331
+    20210813,
+    841
    ],
-   "commit": "2cc1fd3496f57288de3f97c27a5f018284db2d23",
-   "sha256": "0zpdkrj2kka85x56qh266vd1rc1kxh4cwv1gbdxcfpkpckn3xg0l"
+   "commit": "176d9cb6552f04d98c33e29fc673862bdf3bca03",
+   "sha256": "108znxclz80rgymx1kmw107afay6sr0042yfyy207b5ki36vghl1"
   }
  },
  {
@@ -92132,8 +92540,8 @@
     "helm",
     "restclient"
    ],
-   "commit": "2cc1fd3496f57288de3f97c27a5f018284db2d23",
-   "sha256": "0zpdkrj2kka85x56qh266vd1rc1kxh4cwv1gbdxcfpkpckn3xg0l"
+   "commit": "176d9cb6552f04d98c33e29fc673862bdf3bca03",
+   "sha256": "108znxclz80rgymx1kmw107afay6sr0042yfyy207b5ki36vghl1"
   }
  },
  {
@@ -92766,11 +93174,11 @@
   "repo": "jgkamat/rmsbolt",
   "unstable": {
    "version": [
-    20210624,
-    417
+    20210824,
+    110
    ],
-   "commit": "ff496660cc52a6dd33d358ef0acc6d4bb70cc340",
-   "sha256": "05i0101238yy1da6z543nr9x5gpvgdxrrdn3sw5dibcn6z62ml3p"
+   "commit": "9b1a5abbdf461e6d4bfee50f71e3c85d00da1c0c",
+   "sha256": "1lmddhaabxq8kzyb54d944xwmdkcb9a6s4gi5wn3dp7sld7yvn4a"
   }
  },
  {
@@ -92781,14 +93189,14 @@
   "repo": "dgutov/robe",
   "unstable": {
    "version": [
-    20210626,
-    137
+    20210818,
+    2338
    ],
    "deps": [
     "inf-ruby"
    ],
-   "commit": "e1304d123d729aa063671d0ca526b01e72f0f5ed",
-   "sha256": "1ghwjymcmmr99z060l1shm9sqbjxxdgq6b7ayn8s9mldcqm5pa3q"
+   "commit": "9e3805c5c7fadcba0da31a59985a8daeeb8a7b0d",
+   "sha256": "1bmp317cacl5hmmr5rm7jimxw4k0ggrz80c0vfygb5fx02s5jy0w"
   },
   "stable": {
    "version": [
@@ -92919,11 +93327,11 @@
   "repo": "DerBeutlin/ros.el",
   "unstable": {
    "version": [
-    20200109,
-    1940
+    20210730,
+    844
    ],
-   "commit": "0babdd3bbc038ee7436db0cc869df35752456268",
-   "sha256": "1f0bxbm1rgvf68q6qbsf63mzr44541aapk4237rs7pkxk81nnrrl"
+   "commit": "63d46cefa8552b59556dcb4af0849253dc501ee9",
+   "sha256": "0imwdapwfj8qn7zqc4842bvxwip7j8gw9bip7mc05l4c9v2v73r0"
   }
  },
  {
@@ -93591,8 +93999,8 @@
   "repo": "brotzeit/rustic",
   "unstable": {
    "version": [
-    20210719,
-    1514
+    20210805,
+    1755
    ],
    "deps": [
     "dash",
@@ -93605,8 +94013,27 @@
     "spinner",
     "xterm-color"
    ],
-   "commit": "26c2e09907135d5be9628c710bb0753c256b7242",
-   "sha256": "1bilqhln8m6qk5r3q8dvhhsql1c38dnf7m55kysja86bf6yb3s59"
+   "commit": "1941f52d34e7e4752e1e465e5636b21ef7ad42b9",
+   "sha256": "16vis13axbk9d4pnr7588wx527hsr6kcbjxnppc23wpd54j7sgh2"
+  }
+ },
+ {
+  "ename": "rutils",
+  "commit": "3bbcad6b15e81543e750c754574504a26e5d1c7e",
+  "sha256": "16rky6zhpfvcd3pwi5hbw8mmnrcvv7snyxskcfj618f27c97zm50",
+  "fetcher": "github",
+  "repo": "ShuguangSun/rutils.el",
+  "unstable": {
+   "version": [
+    20210805,
+    608
+   ],
+   "deps": [
+    "ess",
+    "transient"
+   ],
+   "commit": "e216db63a2ccd50fe5c80679fc5b929dd2c114e8",
+   "sha256": "0ldbrx7xchy4p26ggs0hmazwfw9cbv97mzl4f02whblq3zkx7h5j"
   }
  },
  {
@@ -94076,8 +94503,8 @@
     20200830,
     301
    ],
-   "commit": "bb54b9743aca98017746959e2cf0d9c9e0844110",
-   "sha256": "0yj3ivxbzgv2x96jsagnvn059hh7r65qpmz7gv76l8b6qnfr1i80"
+   "commit": "4a02387d997b0b4d20b24e9a17a68270692219ad",
+   "sha256": "1k2382v1srcx7qc4rqxghqd87lx7c6jrls7wxgqq1warvklxfx87"
   }
  },
  {
@@ -95348,6 +95775,24 @@
    "sha256": "0sp952abz7dkq8b8kkzzmnwnkq5w15zsx5dr3h8lzxb92lnank9v"
   }
  },
+ {
+  "ename": "session-async",
+  "commit": "37ad0e564b1eda4a4286b2315f71266b36664013",
+  "sha256": "15v12aq5zj478q3gxqilx5spk4k1shksn1rdb207aq06184dzjvs",
+  "fetcher": "git",
+  "url": "https://codeberg.org/FelipeLema/session-async.el.git",
+  "unstable": {
+   "version": [
+    20210817,
+    2218
+   ],
+   "deps": [
+    "jsonrpc"
+   ],
+   "commit": "e2ff39bdd60da67214d07900582b1049f74d03fc",
+   "sha256": "0b05smmgcxn5144wcsxlhi4bpliv9ffk21m02fh3l32mc5h24b30"
+  }
+ },
  {
   "ename": "seti-theme",
   "commit": "088924b78575359996cf30745497b287cfb11f37",
@@ -95866,14 +96311,14 @@
   "repo": "purcell/emacs-shfmt",
   "unstable": {
    "version": [
-    20200421,
-    103
+    20210803,
+    222
    ],
    "deps": [
     "reformatter"
    ],
-   "commit": "49c9e11567874bc4c5c4b3578a6b8f6b1948c691",
-   "sha256": "002y0ci1hh55qhyyp1m6gw5d9ncbcfk9bhk6qg30s3x1g1dhq2bi"
+   "commit": "8496b0df2209cf6792c5197b924dd55807f0cffd",
+   "sha256": "1sb9zdig0ypr3c0dmm26cysc6dsij5vxf3zypqpjdh77si5asx24"
   },
   "stable": {
    "version": [
@@ -95937,11 +96382,11 @@
   "repo": "emacs-w3m/emacs-w3m",
   "unstable": {
    "version": [
-    20210725,
-    2353
+    20210825,
+    707
    ],
-   "commit": "f0baf78897c95799a725d6f9092eef4a55a7f518",
-   "sha256": "1cb5c8fmdg5fzqcj9dsqxb0xah7kk5sl0crm9rq6l13zvvqn714a"
+   "commit": "d7166799bd93cf90f77cb9e4c59cb691bb3a1b8c",
+   "sha256": "1ins9lykfycv5nrm4lz66cfm2ny6mc338pblyw6jbxmnx7q300xv"
   }
  },
  {
@@ -96588,14 +97033,14 @@
   "repo": "andreas-roehler/simple-paren",
   "unstable": {
    "version": [
-    20210729,
-    611
+    20210806,
+    1022
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "9601e6b15f36d2e3a721043820a650413cbee42b",
-   "sha256": "1mclkg8frsljzcklfbbbnr72i9i990ag41n2iivbf1p27xbcp5cc"
+   "commit": "2281065d00ff8f78a03c1a66fc168fdb198f3d89",
+   "sha256": "19x12bw75sizc8b04i930zv5f5jypvmhw45frb0z79m7rw41pbs4"
   }
  },
  {
@@ -97014,15 +97459,15 @@
   "repo": "slime/slime",
   "unstable": {
    "version": [
-    20210709,
-    2051
+    20210802,
+    2231
    ],
    "deps": [
     "cl-lib",
     "macrostep"
    ],
-   "commit": "68f5623f13c9a0d3d47ce70cf56928e00483d9d6",
-   "sha256": "1hybxng81ra3zqj07xp5vpzd5mx15sfvqa4wydg1kxi9ics6m9i6"
+   "commit": "8aa055b9ad4a8b5f1b24ff29c9c7009e9475ee2c",
+   "sha256": "126ji049i5s8dikzyccj12vsqy31qy32g4rns7zx0szqqjiwzin6"
   },
   "stable": {
    "version": [
@@ -97762,15 +98207,15 @@
   "repo": "Fuco1/smartparens",
   "unstable": {
    "version": [
-    20210529,
-    1129
+    20210817,
+    1912
    ],
    "deps": [
     "cl-lib",
     "dash"
    ],
-   "commit": "911cc896a0f2eb8b5fbdd6fc8331523ad9889a3a",
-   "sha256": "12g7q86ncawikvxr87p7vda21pbfiwi3kr3rgkm7b1lx3zabwcai"
+   "commit": "22794b5b3773504610127c5f011629402dfec20c",
+   "sha256": "14b65bfsh4fglm65cvzgp412na8ykqkcwaqg84hvw6j6lqrvpg6v"
   },
   "stable": {
    "version": [
@@ -98274,15 +98719,15 @@
   "repo": "SpringHan/sniem",
   "unstable": {
    "version": [
-    20210708,
-    1128
+    20210825,
+    1510
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "1b3071974b55c7f2046bd20a052b8fc795d2c940",
-   "sha256": "16k64k4mzjaiyq264crcpnmccj7aza2zlr9jg6l7ggjssly3fw5c"
+   "commit": "212e7c1492a9d208ece2a85e64bd352e9cd53c89",
+   "sha256": "13afcxy5vs38xzx2mi5xpszwiabyc5hiwq1r9vy6jx6pgsb7pkhc"
   }
  },
  {
@@ -98347,11 +98792,11 @@
   "repo": "alphapapa/snow.el",
   "unstable": {
    "version": [
-    20201231,
-    1632
+    20210813,
+    1902
    ],
-   "commit": "7ca25adc94148f182ac58c9f5d35f576a8a3131c",
-   "sha256": "1bpq8611yqvi7w58qylbyd2k7va6cbg12xyj6md7ipnq79wpfy4j"
+   "commit": "4cd41a703b730a6b59827853f06b98d91405df5a",
+   "sha256": "0c770mgxav92j562knmzxdjlabvyhvhqjrgnk3pa13c5rs08800h"
   }
  },
  {
@@ -98488,14 +98933,11 @@
   "repo": "bbatsov/solarized-emacs",
   "unstable": {
    "version": [
-    20210724,
-    703
-   ],
-   "deps": [
-    "dash"
+    20210823,
+    609
    ],
-   "commit": "e281635dbaecb1715805a604f3404e7143a19356",
-   "sha256": "0a1sv5x49adj5s26khandc86y844vqk7241jc5qsli2dvdbxsqdg"
+   "commit": "48158887c0a605b7cc1ffdbeb937f182b299f4db",
+   "sha256": "1l9ylidix4l8979d4wzvd9fpsxvjxb6nii09s1g90rsli4av8ps2"
   },
   "stable": {
    "version": [
@@ -98674,20 +99116,20 @@
   "repo": "mssola/soria",
   "unstable": {
    "version": [
-    20210426,
-    1433
+    20210813,
+    912
    ],
-   "commit": "12d3472e6823ff1bdc1591984367e2ed769afcb7",
-   "sha256": "1vyg73svawi8g1mq6v5y5g9hw0vnks2nhbwdkbn6d53b7bcr0hpx"
+   "commit": "cc225f51ea724d8767f97249d8c6b3fc5182d331",
+   "sha256": "0k73skf3wmfzbiv6lfb7dlyb6icsk36q0sfz4zwq2fpr4s3qzp73"
   },
   "stable": {
    "version": [
     0,
     4,
-    0
+    1
    ],
-   "commit": "bca7a42db1245543d81373e67d71278a0e3135a2",
-   "sha256": "1i1hb5xg97frkhpmv608dlqs8wclwf78sq9q3sy9776m5zfdhcxl"
+   "commit": "0b30ee125571a715d069846b4dafc5de8923cedd",
+   "sha256": "1vqhnajljx104yw11q6r1ywdxhdwsz5cf314wmq718zc58w68xrg"
   }
  },
  {
@@ -99172,11 +99614,11 @@
   "repo": "condy0919/spdx.el",
   "unstable": {
    "version": [
-    20210629,
-    1739
+    20210810,
+    1723
    ],
-   "commit": "b915b063f9de2eff4b9a37c04559a3f2fbfdba84",
-   "sha256": "1skwcsv8cvjfsgncgd4hybkhjdf6clb65pnpqfh9jxc866aw9n39"
+   "commit": "1a623ea518c4fa7af37181eb15b8afd6197e3d93",
+   "sha256": "05cln85y978sv5fg9mqir14wz3ksyxxcxly8kp1a32mmkj5j1bvi"
   }
  },
  {
@@ -99303,11 +99745,11 @@
   "repo": "ideasman42/emacs-spell-fu",
   "unstable": {
    "version": [
-    20210617,
-    426
+    20210814,
+    748
    ],
-   "commit": "1abcb5594e1bfe35716d29e64523e4cebdce737c",
-   "sha256": "0hk3cly374sgiwdf3crjj45afr8nv4jq4bda1vkdb9yqjla0xw8s"
+   "commit": "10823ae58f88874aff2a6a35f2da75c8503e726e",
+   "sha256": "0s7d1fgjk6cc27y37qlqfcjrrpqa0fxagr92qxzcn0mp2lb7pnhc"
   }
  },
  {
@@ -99891,11 +100333,11 @@
   "repo": "srfi-explorations/emacs-srfi",
   "unstable": {
    "version": [
-    20210727,
-    1800
+    20210825,
+    1823
    ],
-   "commit": "70935753de73724f338700725462dec2cfda90f7",
-   "sha256": "1z1cvkbxpw28pgi6fzmkk1w6ha339pw09qy1hzppis8haijj0zxs"
+   "commit": "a6bbe36afa229b88aa5b406b9ef6e6393d9b2d5d",
+   "sha256": "102fhdhr3xa9jvdl5i715p07x0lgd3wxkhkh3li91p7gncxhrvyd"
   },
   "stable": {
    "version": [
@@ -100172,11 +100614,11 @@
   "repo": "lueck/standoff-mode",
   "unstable": {
    "version": [
-    20171115,
-    1731
+    20210810,
+    1814
    ],
-   "commit": "76cc8122a39a3ef5947d706377b007ef53a354fe",
-   "sha256": "034h6mrz8nh42k3dsw7lcaackg95xqa9khkdwl6pj0i3z4rhgph8"
+   "commit": "c78a04c5cf00320c0e1e6646295e20425537bf9e",
+   "sha256": "01ifxzzrn31d1gaq7yr88dciwylhy5q6lz4kvwkq6smqmvp3x80w"
   }
  },
  {
@@ -100319,8 +100761,8 @@
     20200606,
     1308
    ],
-   "commit": "1b2058a91b7ed920952ea99b5140c60b8c7cdd1b",
-   "sha256": "1nk6mbxl416dpgwmpy52v161n2ag3gi6crrzvczx524879a9zvkf"
+   "commit": "c9761ab0439ed1430b635c97cbf7fae7d3019a15",
+   "sha256": "07g40r27s7qv68qzrplsvjdkrli7jibmak1a7fnbhsgngq9q9ily"
   },
   "stable": {
    "version": [
@@ -100428,6 +100870,24 @@
    "sha256": "1jd930nc2g562n4cqq1ppl2d8dq7bxkr3fh9f0gjms7bcm106kz9"
   }
  },
+ {
+  "ename": "streamlink",
+  "commit": "e6674aefa0082fc5754c888538e447037f3618f8",
+  "sha256": "17r4dkpap72yz62nk9pr3l48qgpm5hidffmdfnbx7bwl07wzk6cb",
+  "fetcher": "github",
+  "repo": "benediktbroich/streamlink",
+  "unstable": {
+   "version": [
+    20210811,
+    1429
+   ],
+   "deps": [
+    "s"
+   ],
+   "commit": "c265dc61c02ad29ec01dfd8b5cbe3bac60fbf097",
+   "sha256": "1v6xr9x82m7f43zd228158pr6cwy90lfg8i68w67n6svj2gx19vp"
+  }
+ },
  {
   "ename": "strie",
   "commit": "7fabdb05de9b8ec18a3a566f99688b50443b6b44",
@@ -100791,14 +101251,14 @@
   "url": "https://git.sr.ht/~amk/subsonic.el",
   "unstable": {
    "version": [
-    20210331,
-    1845
+    20210808,
+    1328
    ],
    "deps": [
     "transient"
    ],
-   "commit": "9764405dede46791e411cdcc7963808f76201529",
-   "sha256": "1d4yda1vv1sfjc36b5aaf811jmlcifc8labglmkx1xvjmc7bggsp"
+   "commit": "42c2e0b5b81c78741c069c8cfdb9e5d494157dc8",
+   "sha256": "08q6sccdkad4y3vv9h8bxkdn66dc4b2wxzhf7z87i70v7bw1xnwa"
   }
  },
  {
@@ -101092,8 +101552,8 @@
     20210222,
     1037
    ],
-   "commit": "25d0018036f44ff9bd685a1c9a76d8ba57c1024d",
-   "sha256": "070i3k5djw2m1763ihqngpxfmdxq7gs058fvjaaf62dpkqy9vv3a"
+   "commit": "839f579fa881467149e77d0e096a4a4a6c5d9878",
+   "sha256": "18hhl6x3xg5lykfq01iw2p03lj248x7rqaygq8nj64hbw46nzn0v"
   }
  },
  {
@@ -101309,16 +101769,16 @@
   "repo": "danielmartin/swift-helpful",
   "unstable": {
    "version": [
-    20210405,
-    1727
+    20210801,
+    2036
    ],
    "deps": [
     "dash",
     "lsp-mode",
     "swift-mode"
    ],
-   "commit": "ed36ea3d8cd80159f7f90b144c4503411b74ae3e",
-   "sha256": "0bcrnslqhgz122mv6br6w848a3x3g4jkz1pkdpb4726xssfzz8zk"
+   "commit": "75f2fc6bd4530a230946ae7cc9eaf67a36fa3ee4",
+   "sha256": "0z6prh1xrc8ddq57kas6kvp6n4pia25aps5pg3aq78cwfchzzrk0"
   },
   "stable": {
    "version": [
@@ -101342,14 +101802,14 @@
   "repo": "swift-emacs/swift-mode",
   "unstable": {
    "version": [
-    20210613,
-    543
+    20210810,
+    757
    ],
    "deps": [
     "seq"
    ],
-   "commit": "1b47a09f1c0e15c543e0551e7f1e643f437e7711",
-   "sha256": "1f12rmsxzjz0ixrzvi37gj6kqkjp08mym0qvnxdmqiackagxp2rq"
+   "commit": "800efe2910e0a8517ac720c8bd0e0714fef142eb",
+   "sha256": "10b475axhqdqighfisnq505m2lk66bpcq1qgry0fd6iq4m8jkia6"
   },
   "stable": {
    "version": [
@@ -101432,8 +101892,8 @@
    "deps": [
     "ivy"
    ],
-   "commit": "031d4d051da1d8fd20f0f46e8df66c426bf3174c",
-   "sha256": "16hsnh0l51vayr7a8h4y9h63pw0w5kzsdwhk90bypf2fpjgqdx94"
+   "commit": "7cdde66c95d5205287e88010bc7a3a978c931db0",
+   "sha256": "0pvgh4krym43vcyiq4bsjl63gg795jlqh6kaa6llsv1awvywfqww"
   },
   "stable": {
    "version": [
@@ -101527,11 +101987,11 @@
   "repo": "dimitri/switch-window",
   "unstable": {
    "version": [
-    20210331,
-    911
+    20210808,
+    742
    ],
-   "commit": "2801d9b3a9d7bf0b64cd8b2f2e572124ed2ff9ad",
-   "sha256": "0x9sz14m433fi77slkwir9b0dwaglswckygk8vfkckcraxw14dhh"
+   "commit": "8d9fe251d8d38b223d643df975876356ddfc1b98",
+   "sha256": "0qc004gpyzf0hpsjr1xhsnfnn0g2jkpfxzvysa05p9nwglfpsn09"
   },
   "stable": {
    "version": [
@@ -101763,8 +102223,8 @@
   "repo": "countvajhula/symex.el",
   "unstable": {
    "version": [
-    20210727,
-    1646
+    20210820,
+    2202
    ],
    "deps": [
     "evil",
@@ -101776,8 +102236,8 @@
     "seq",
     "undo-tree"
    ],
-   "commit": "e775e97d5bca462571078f727796727088833949",
-   "sha256": "0gmwkn5az4xrz9d85xd16bg1h8p5mph344800pqcpapqs389cpba"
+   "commit": "4561214b453e551253e9a273ef57c84c12c7cd8b",
+   "sha256": "1adzvdp54l1d6awcbfrbqx41kh40lqk5009h1gpj315l3zq3vhpx"
   },
   "stable": {
    "version": [
@@ -102010,27 +102470,28 @@
   "repo": "vapniks/syslog-mode",
   "unstable": {
    "version": [
-    20210727,
-    1827
+    20210825,
+    116
    ],
    "deps": [
     "hide-lines",
+    "hsluv",
     "ov"
    ],
-   "commit": "299042e1ce65bea0728bc56b0540a7ab8ab02010",
-   "sha256": "1y2p74am7v0n9bdzsix0fi6fzhi3pafxr8c2n36cm9hf5xdmb4q1"
+   "commit": "7773a8488db88424e5e86cf4268c9bbe0b94085a",
+   "sha256": "0cph14cc3dzv3dp8aq6ifs3m92rq8jr4b2rpdjgc8pbcjrs9hvyb"
   },
   "stable": {
    "version": [
-    2,
-    3
+    3,
+    0
    ],
    "deps": [
     "hide-lines",
     "ov"
    ],
-   "commit": "18f441bf57dd70cdd48a71f1f4566ab35facdb35",
-   "sha256": "1xl6immya0i5xjpls3vqdqj9rr5jxp5srny8l9j4qxf8kp75byqa"
+   "commit": "014d78269daa99937fb4fa8f5d34e2b3eb368a5f",
+   "sha256": "03id3zjiq15nyw0by4fari837c8362fscl7y329gn9ikf7z6hxd9"
   }
  },
  {
@@ -102394,11 +102855,11 @@
   "repo": "tmalsburg/tango-plus-theme",
   "unstable": {
    "version": [
-    20210615,
-    1229
+    20210804,
+    1943
    ],
-   "commit": "6ad64d82c8bd8c559b9023cd70b1c2d0c18e9060",
-   "sha256": "0ig8ng5ycdf256phigh3fzalvd0ncvs54f7kfpq0gp43ky9sgvz0"
+   "commit": "0460aff3638b7c9e290f28be8eb2b90887a74eed",
+   "sha256": "1vdr5wsq1bw30zpgmgy0sm7kls0qkn6zs800hf95mixh21l4gzlz"
   }
  },
  {
@@ -102451,8 +102912,8 @@
     20210415,
     1322
    ],
-   "commit": "1c0028d6c406cf4884e6aa35313e82041b7e857f",
-   "sha256": "0gv1iychm7xzdf99l1kiyvqfdhl9s8g900jjq7bj2kkd3r3c22ki"
+   "commit": "daf9920a8ecb230045f4b07834b3a6f45676f1ce",
+   "sha256": "0lh90x5hqxm3pyqiy4qb10nxs5ga7w4hc7k6xkax41yhi41bgd58"
   },
   "stable": {
    "version": [
@@ -102639,28 +103100,28 @@
   "repo": "zevlg/telega.el",
   "unstable": {
    "version": [
-    20210728,
-    1000
+    20210825,
+    2144
    ],
    "deps": [
     "rainbow-identifiers",
     "visual-fill-column"
    ],
-   "commit": "e3ae2dfe048f25f3929b414279f6ceffbed748cf",
-   "sha256": "1lawl9gn59qkn7bfp6phzsiaw1nkmz3g38skbzrn86nsk9dczkzl"
+   "commit": "08d652fd85fdb799e5b68caddc64bbbdcb08205b",
+   "sha256": "1f5vhxw34qbgxc99zz7m3lml18xw59qdrgdfmxa79nxfrqczabcd"
   },
   "stable": {
    "version": [
     0,
     7,
-    25
+    30
    ],
    "deps": [
     "rainbow-identifiers",
     "visual-fill-column"
    ],
-   "commit": "f979ac79070c39a4c483c08df96080763287ce4e",
-   "sha256": "1fdvghwpmja94d65p02j7wa09lwjs3ah1kfb1v17b6l9qd5g80nc"
+   "commit": "26fee82fac70d55ade55381b475e865d99dde496",
+   "sha256": "1g29v5fgkqx43wsvh1npx0g3hj00n37lxgvxjvy85fs4h9226gl9"
   }
  },
  {
@@ -102778,11 +103239,11 @@
   "repo": "clarete/templatel",
   "unstable": {
    "version": [
-    20210425,
-    2215
+    20210802,
+    249
    ],
-   "commit": "3ee3761d9dd30b1c6af74dc393d43b9a91a75951",
-   "sha256": "1c58m2x4frwqxbi8n884c4l69pfwzdxsrig8p35y7mbywlwf1s2l"
+   "commit": "23c9bce8c1e3866e7cdbe9a69777648e13707357",
+   "sha256": "0rn8d0zn3dlqfvr5m5v687bw96mnv02v6ngq5jvljgykyawh3h58"
   },
   "stable": {
    "version": [
@@ -103730,18 +104191,18 @@
     20200212,
     1903
    ],
-   "commit": "00e9095d6b2eeba01ba1b76b4816891d21ccf7e4",
-   "sha256": "0k9d7zb6l8v7pihgk5spy73jkdab9c7cwc4zwhbd9v65rd6756zj"
+   "commit": "876f7c33782aaac147e88d9063fd286f7a8a46e1",
+   "sha256": "1b2kfqkr9ss9lb5133zpp8sz9w7c77mydv1lvb56fi03lms94a5r"
   },
   "stable": {
    "version": [
     2021,
-    7,
-    22,
+    8,
+    23,
     0
    ],
-   "commit": "3a1532f0ee53c6746f50dbad17c248eeced05d21",
-   "sha256": "1nzx3bw472m3ajmhlwp217jyrxm31j9av4h6fw884icpnn3392s7"
+   "commit": "a70658fff6a7cc01e323dd7a4a5b7305906796cc",
+   "sha256": "04r195apvbp4b0nk4j45pxhyl5dl6hr7x35zji548v0q8dgiv5lm"
   }
  },
  {
@@ -103797,8 +104258,8 @@
    "deps": [
     "haskell-mode"
    ],
-   "commit": "531db05f9b15feadbc1a0df194a4f9dcd0d10c0a",
-   "sha256": "16m17q8kc0fxq1nc47ggxjjna04k27hch93q8pqilp00s7695597"
+   "commit": "7142775c2039cae4cde9bdd6f68b3e0cbae2de9d",
+   "sha256": "02913lhc08kwx4m0x6hm40bg1yym449y160bndmpfv4n19d92z44"
   },
   "stable": {
    "version": [
@@ -103831,8 +104292,8 @@
     "s",
     "typescript-mode"
    ],
-   "commit": "c593153373d05b56ae56b0ca3a6752ee86708aaa",
-   "sha256": "0mrzk9ngmqg0p9hgirlvs08wxcc9vm3hibpy8khgclb8gzxjrs57"
+   "commit": "1e376e3e9798206ea3e42a5c037a7c00aa64ee00",
+   "sha256": "1g5q70j55qbvsl5ix9hsbmf5xllph1ch27miln7j3y5mi56k0lq9"
   },
   "stable": {
    "version": [
@@ -104046,11 +104507,19 @@
   "repo": "aimebertrand/timu-spacegrey-theme",
   "unstable": {
    "version": [
-    20210710,
-    1950
+    20210819,
+    2241
+   ],
+   "commit": "facb4da1a2ee333a3c66f56009c8dec8e9652dab",
+   "sha256": "0wpam6kjg53j00g4k4ar0zhf0v0nbpp00klk0cbpv06yr4lvswpc"
+  },
+  "stable": {
+   "version": [
+    1,
+    5
    ],
-   "commit": "e0629d59adc92112f51b5f9300e06e714349488d",
-   "sha256": "104zffdf0jlfqh6rlzl7a7ji5gs11pacy63ab4rjs2kx08p3z0y9"
+   "commit": "f3243f0d27988eb4c29215dbe07d35f37031114f",
+   "sha256": "0wpam6kjg53j00g4k4ar0zhf0v0nbpp00klk0cbpv06yr4lvswpc"
   }
  },
  {
@@ -104795,11 +105264,11 @@
   "repo": "magit/transient",
   "unstable": {
    "version": [
-    20210723,
-    1601
+    20210819,
+    2118
    ],
-   "commit": "efdf91980a6f8bcb151debb877302ead8751ab65",
-   "sha256": "17gyd76ih8b9f8jw0c47x337lfdynz98xq1kykxs8riwrih1dhip"
+   "commit": "65f4eac82c564204d20df0a606dc2fcaa72cc41e",
+   "sha256": "1avxr5xdx8awzj63r97a505xd32d49qwjszbjzd0yfs3i5y243li"
   },
   "stable": {
    "version": [
@@ -105036,20 +105505,20 @@
  },
  {
   "ename": "tree-sitter",
-  "commit": "18f57da9ff7c07ce05c9dbd23eba87f2f34e17f3",
-  "sha256": "1jdnsmy1gwz2f6kybmh8lcf9lg7qw58694drz0dmw34w3q7jjwys",
+  "commit": "315cccbfb1a9aadb546a5b62de5c3b681108ba6c",
+  "sha256": "1y7y8qrzc4nr31rh9gi8y3qpgb33jfl8aj8lmbagw5b7pc3v5f11",
   "fetcher": "github",
-  "repo": "ubolonton/emacs-tree-sitter",
+  "repo": "emacs-tree-sitter/elisp-tree-sitter",
   "unstable": {
    "version": [
-    20210328,
-    434
+    20210811,
+    1609
    ],
    "deps": [
     "tsc"
    ],
-   "commit": "7f5d0938002092ec08830a73f64961021303e1e9",
-   "sha256": "17dwr2lmqi0ssg04a0a99igck60hmrk2a566bprwlwqga3cbkrzm"
+   "commit": "a0f259c024fa15587d225e1d5440d71109d7e3f3",
+   "sha256": "1x2p7x7f71kxvayvlg418vr6pa36044fla58saknb9p651hy9rjh"
   },
   "stable": {
    "version": [
@@ -105097,32 +105566,32 @@
  },
  {
   "ename": "tree-sitter-langs",
-  "commit": "4029e21f74841db0c82f4a343a3b51b09cae2f25",
-  "sha256": "0jygxdlh94blfn5gxn949ic2v2x49cvl0rfzmvig3igyfwmm33sp",
+  "commit": "4163e6e43626c5149be06b95ec2e6de55acb85cc",
+  "sha256": "1bkjd5h817dw5zkbfb1dn4yg6cy29m9g0d650ap5ldi2y605zz5v",
   "fetcher": "github",
-  "repo": "ubolonton/tree-sitter-langs",
+  "repo": "emacs-tree-sitter/tree-sitter-langs",
   "unstable": {
    "version": [
-    20210724,
-    1056
+    20210825,
+    1205
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "a516144aa9b109582e89702e5d76217e8fae907b",
-   "sha256": "1p2izm6n3r31jjxq8sazkqxnlhvg3kalf10323q246pdq6frk0qz"
+   "commit": "81adcdc06a9700ecf9659171da275b1c9dcfdfb6",
+   "sha256": "0k067rkzdnxs5h5yf5l7pppbnwc0x6c41d97kygi1z03124s77s6"
   },
   "stable": {
    "version": [
     0,
     10,
-    0
+    4
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "5d362ce98dcf656d7a55fcad6ae21c0a2caca861",
-   "sha256": "11nfyyzyz9x4w4l4hpz0y27awknlwx3kn9dwvkzdn174jk2kxp9a"
+   "commit": "95c8d2869926014351ffb932ad6749f5dfaff033",
+   "sha256": "19rjnqsx7xi4g5dj32nb4x7xlxmbhagrm652khfn1chlwd7z94la"
   }
  },
  {
@@ -105169,8 +105638,8 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20210726,
-    1955
+    20210823,
+    1524
    ],
    "deps": [
     "ace-window",
@@ -105182,8 +105651,8 @@
     "pfuture",
     "s"
    ],
-   "commit": "ac920b2265ca24c0536dd4502f792f06638a6fdc",
-   "sha256": "1md7way1yygljfpcf50wlm3mm4r6d33jigl02fyhbqi15dk48d10"
+   "commit": "f30a2151aec195026bd55affc05259b629fd9006",
+   "sha256": "0qndkwfnqjdkddhrs0gzn9rg2a7fwwrrnya0iz2hjvxpmcdxr37c"
   },
   "stable": {
    "version": [
@@ -105219,8 +105688,8 @@
     "all-the-icons",
     "treemacs"
    ],
-   "commit": "ac920b2265ca24c0536dd4502f792f06638a6fdc",
-   "sha256": "1md7way1yygljfpcf50wlm3mm4r6d33jigl02fyhbqi15dk48d10"
+   "commit": "f30a2151aec195026bd55affc05259b629fd9006",
+   "sha256": "0qndkwfnqjdkddhrs0gzn9rg2a7fwwrrnya0iz2hjvxpmcdxr37c"
   }
  },
  {
@@ -105231,15 +105700,15 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20210419,
-    1753
+    20210821,
+    1041
    ],
    "deps": [
     "evil",
     "treemacs"
    ],
-   "commit": "ac920b2265ca24c0536dd4502f792f06638a6fdc",
-   "sha256": "1md7way1yygljfpcf50wlm3mm4r6d33jigl02fyhbqi15dk48d10"
+   "commit": "f30a2151aec195026bd55affc05259b629fd9006",
+   "sha256": "0qndkwfnqjdkddhrs0gzn9rg2a7fwwrrnya0iz2hjvxpmcdxr37c"
   },
   "stable": {
    "version": [
@@ -105268,8 +105737,8 @@
    "deps": [
     "treemacs"
    ],
-   "commit": "ac920b2265ca24c0536dd4502f792f06638a6fdc",
-   "sha256": "1md7way1yygljfpcf50wlm3mm4r6d33jigl02fyhbqi15dk48d10"
+   "commit": "f30a2151aec195026bd55affc05259b629fd9006",
+   "sha256": "0qndkwfnqjdkddhrs0gzn9rg2a7fwwrrnya0iz2hjvxpmcdxr37c"
   },
   "stable": {
    "version": [
@@ -105300,8 +105769,8 @@
     "pfuture",
     "treemacs"
    ],
-   "commit": "ac920b2265ca24c0536dd4502f792f06638a6fdc",
-   "sha256": "1md7way1yygljfpcf50wlm3mm4r6d33jigl02fyhbqi15dk48d10"
+   "commit": "f30a2151aec195026bd55affc05259b629fd9006",
+   "sha256": "0qndkwfnqjdkddhrs0gzn9rg2a7fwwrrnya0iz2hjvxpmcdxr37c"
   },
   "stable": {
    "version": [
@@ -105333,8 +105802,8 @@
     "persp-mode",
     "treemacs"
    ],
-   "commit": "ac920b2265ca24c0536dd4502f792f06638a6fdc",
-   "sha256": "1md7way1yygljfpcf50wlm3mm4r6d33jigl02fyhbqi15dk48d10"
+   "commit": "f30a2151aec195026bd55affc05259b629fd9006",
+   "sha256": "0qndkwfnqjdkddhrs0gzn9rg2a7fwwrrnya0iz2hjvxpmcdxr37c"
   },
   "stable": {
    "version": [
@@ -105366,8 +105835,8 @@
     "perspective",
     "treemacs"
    ],
-   "commit": "ac920b2265ca24c0536dd4502f792f06638a6fdc",
-   "sha256": "1md7way1yygljfpcf50wlm3mm4r6d33jigl02fyhbqi15dk48d10"
+   "commit": "f30a2151aec195026bd55affc05259b629fd9006",
+   "sha256": "0qndkwfnqjdkddhrs0gzn9rg2a7fwwrrnya0iz2hjvxpmcdxr37c"
   }
  },
  {
@@ -105385,8 +105854,8 @@
     "projectile",
     "treemacs"
    ],
-   "commit": "ac920b2265ca24c0536dd4502f792f06638a6fdc",
-   "sha256": "1md7way1yygljfpcf50wlm3mm4r6d33jigl02fyhbqi15dk48d10"
+   "commit": "f30a2151aec195026bd55affc05259b629fd9006",
+   "sha256": "0qndkwfnqjdkddhrs0gzn9rg2a7fwwrrnya0iz2hjvxpmcdxr37c"
   },
   "stable": {
    "version": [
@@ -105594,27 +106063,28 @@
   "repo": "alphapapa/ts.el",
   "unstable": {
    "version": [
-    20210705,
-    341
+    20210813,
+    1617
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "b6814e7e688781a586a775ef3504b9252af65b93",
-   "sha256": "1bf39qx8k7nn1dj1fp6j47zr1lp28ccrj6ciz7z3dk040rlxnv11"
+   "commit": "3fee71ceefac71ba55eb34829d7e94bb3df37cee",
+   "sha256": "1041zwlslj70rfjmpcxbib4h05rclhykr7i7pckvz7smsh4w3p2i"
   },
   "stable": {
    "version": [
     0,
+    2,
     2
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "540f6a5adab5d881cc5f50835c0a3fe70e74b992",
-   "sha256": "0hmzc1ppnkkr0lfq5fhzqr6icv6iqz824a6bnns7zr466hhqp3qb"
+   "commit": "0bf2ac9680ae077d6f110ea0629728fbc654e945",
+   "sha256": "0l35gz1hpada2kzascbyqgawa5d3sdyg67gzvak84p9zx62jppn8"
   }
  },
  {
@@ -105634,17 +106104,17 @@
  },
  {
   "ename": "tsc",
-  "commit": "18f57da9ff7c07ce05c9dbd23eba87f2f34e17f3",
-  "sha256": "1ml2cha9xwdsx35n52aymdvp65r09hss3rvy5lqbq9aw57p9infy",
+  "commit": "c44eceafdfe3dd4a98010a8dcac2e9e3ddaeae4c",
+  "sha256": "1gwavabszakqvvyw8yrr17dng7k9w27g8dsaf5zwihp8j46wim27",
   "fetcher": "github",
-  "repo": "ubolonton/emacs-tree-sitter",
+  "repo": "emacs-tree-sitter/elisp-tree-sitter",
   "unstable": {
    "version": [
-    20210320,
-    1052
+    20210825,
+    1402
    ],
-   "commit": "7f5d0938002092ec08830a73f64961021303e1e9",
-   "sha256": "17dwr2lmqi0ssg04a0a99igck60hmrk2a566bprwlwqga3cbkrzm"
+   "commit": "a0f259c024fa15587d225e1d5440d71109d7e3f3",
+   "sha256": "1x2p7x7f71kxvayvlg418vr6pa36044fla58saknb9p651hy9rjh"
   },
   "stable": {
    "version": [
@@ -105723,14 +106193,14 @@
   "repo": "ocaml/tuareg",
   "unstable": {
    "version": [
-    20210709,
-    321
+    20210825,
+    1946
    ],
    "deps": [
     "caml"
    ],
-   "commit": "b59c422759506402f990b089dbaa91c0578e2c2e",
-   "sha256": "1maqyhy82ayfiv95ng4bpgxrvjkkz331pw4ld1x99jpwqljpwqzc"
+   "commit": "d2b38f0249e3db467e9708985571f06ae191edbb",
+   "sha256": "1gaind3zfj1adl6dhk5yrx2fajqhxb8ch38vk66077s81qqzzw7k"
   },
   "stable": {
    "version": [
@@ -105745,6 +106215,24 @@
    "sha256": "06zxnn85fk5087iq0zxc5l5n9fz8r0367wylmynbfhc9711vccy6"
   }
  },
+ {
+  "ename": "tubestatus",
+  "commit": "ac2ece211c8aa3ff514caf99551d1d4a192d984c",
+  "sha256": "1v529wg38m58hqyy3wxq5pkqk9a5yaxkj20s735v5i89wnvndsxz",
+  "fetcher": "github",
+  "repo": "smallwat3r/tubestatus.el",
+  "unstable": {
+   "version": [
+    20210801,
+    1522
+   ],
+   "deps": [
+    "request"
+   ],
+   "commit": "eeda4c2647cfdb910de776398037183f48e3fa72",
+   "sha256": "1fn405rmwcy8y5sa8lh5grq87n5zxbln2b9agxyilfx4jm6rcnpl"
+  }
+ },
  {
   "ename": "tumble",
   "commit": "579a441d153c4c7d9f8172be94983a632d6fab8f",
@@ -106029,8 +106517,8 @@
     "f",
     "mmt"
    ],
-   "commit": "fa125bf43757737fbcf91958b76c38b440d54b4c",
-   "sha256": "1l0qb8gjgsmjjdvxlma7g6fn2z6rj246p2kczrikq8ajg1xh61sr"
+   "commit": "d08ed004bfc13f8d0bdfc13fc54e8f7402876903",
+   "sha256": "02fnq52a1i0dgdyhxgqjf89zif23038n8cm9idv9c515835c10m2"
   },
   "stable": {
    "version": [
@@ -106408,11 +106896,11 @@
   "repo": "ideasman42/emacs-undo-fu",
   "unstable": {
    "version": [
-    20210418,
-    920
+    20210813,
+    249
    ],
-   "commit": "e0ad06b5ef2ac2733dad2ad48e3957b5c36edfa5",
-   "sha256": "0xix4ghri62xdqlh48pydhih1zsnfsy7ncrk6w2wrnz4fa033pia"
+   "commit": "34b27c01da4c3eb8aa595f3613b7e2e1ed4e54be",
+   "sha256": "1inh3c88l2dbhcpwivvn88zyq37fba41ccpmyjbkcbyjay52927n"
   }
  },
  {
@@ -106934,6 +107422,25 @@
    "sha256": "1af8c7q3vxj23l2ah5waj9hn5pfp66834b4akm76jc5wqf0sr9j1"
   }
  },
+ {
+  "ename": "untappd",
+  "commit": "0d7b1541a317cc253a55696d752ea57453475b8f",
+  "sha256": "10lqrsrg9kx6134mmc6r4vk1bvggdnjg5mi1xm2b057g11qs8afm",
+  "fetcher": "github",
+  "repo": "smallwat3r/untappd.el",
+  "unstable": {
+   "version": [
+    20210815,
+    1544
+   ],
+   "deps": [
+    "emojify",
+    "request"
+   ],
+   "commit": "493d1776d6456b00bf017e71fac9b0721d8cc912",
+   "sha256": "13p0vr9fnkilw6192gsmz6hi5rx3jqh3dsmqx9siywghj9hfn056"
+  }
+ },
  {
   "ename": "untitled-new-buffer",
   "commit": "a3c6e6adb1a63534275f9d3d3d0fe0f5e85c549b",
@@ -107843,16 +108350,16 @@
   "repo": "DamienCassou/vdirel",
   "unstable": {
    "version": [
-    20190430,
-    624
+    20210813,
+    754
    ],
    "deps": [
     "helm",
     "org-vcard",
     "seq"
    ],
-   "commit": "a9ef32a70a1f14416e3dc5fee478ce138cc011d3",
-   "sha256": "1r60gp3h7cj34wc5kjvpxzidb01gyqsd04ykmhk7asv91m598vs3"
+   "commit": "dccc51bf68ad3f0066a462b354ec395229bd6a7f",
+   "sha256": "0mlfmigqsqmvn3rzyxnpq5zy6k0xf4vd2ww2qrr7kd2dqyv55hhw"
   },
   "stable": {
    "version": [
@@ -108004,11 +108511,11 @@
   "repo": "federicotdn/verb",
   "unstable": {
    "version": [
-    20210525,
-    2135
+    20210809,
+    2140
    ],
-   "commit": "9e3e8a1edd82f7d056d3744f9e40cf8a5bac4ecc",
-   "sha256": "1kjzglpyrf1vbsb5gjcwmi5b38fvn5rx95yc8fwbizgisx70abkc"
+   "commit": "6f5b454782d5c2ce9d86616c3d015935d3d5dd6b",
+   "sha256": "172520apwczyp6c0apga1bz2vbfzy60jdyiq09sjk34533fymcg4"
   },
   "stable": {
    "version": [
@@ -108617,17 +109124,17 @@
  },
  {
   "ename": "vline",
-  "commit": "515c6cd2efaa2c330122aabd7b23f29d5e4ec27d",
-  "sha256": "12kwxblqd8zdqhlcacvpd6z732l3ig92vklzbsv90n31k27yzzyn",
+  "commit": "25f776e108d31f8f2e4626cf931c1049e7187a0b",
+  "sha256": "1z14rxi2fgbcdag4fjv9915r210jlskiwivrjq1d4d18zsadaczj",
   "fetcher": "github",
-  "repo": "emacsorphanage/vline",
+  "repo": "buzztaiki/vline",
   "unstable": {
    "version": [
-    20120108,
-    1245
+    20210805,
+    1528
    ],
-   "commit": "8cc7947387f8da2888da25538668afa33a1d8662",
-   "sha256": "0iqnin1z8fxhh59199zakfd6jw7nj7425y642vrxxn043a3s08vw"
+   "commit": "f5d7b5743dceca75b81c8c95287cd5b0341debf9",
+   "sha256": "06qqpjaxsacslxb3f2bm790lwygbq6387n9ccn4v9vz9xlyn9dmi"
   },
   "stable": {
    "version": [
@@ -108829,11 +109336,11 @@
   "repo": "akermu/emacs-libvterm",
   "unstable": {
    "version": [
-    20210618,
-    1922
+    20210824,
+    1453
    ],
-   "commit": "d9dfa624679afdd5db6ad25429ef86d3dd91401e",
-   "sha256": "07nk6bw70mi9r3kgs5b11pfwfvfa73xwdl3xgclv8l7k87yysd69"
+   "commit": "9e5a208d8871293a23a2734591fac97a584a41c2",
+   "sha256": "13r9zxivgml610d0hk9cagpyv982596knad6jwq48cpncckwxrvl"
   }
  },
  {
@@ -108972,16 +109479,16 @@
   "repo": "d12frosted/vulpea",
   "unstable": {
    "version": [
-    20210718,
-    944
+    20210821,
+    1625
    ],
    "deps": [
     "org",
     "org-roam",
     "s"
    ],
-   "commit": "ebbfc00978603c40222e260f06dbec9d781e3306",
-   "sha256": "1gx8h50r7mhm4p675an5a6hrm37zdcaw1lw2kpn7apr6kyi3c6q7"
+   "commit": "bc0abbc81917edf130476db7007184c015768d05",
+   "sha256": "0wjpvspyg6h0692gy9vfz42wcwsr599y53b8mfkjmnbdkbdwy1i0"
   },
   "stable": {
    "version": [
@@ -109065,11 +109572,11 @@
   "repo": "emacs-w3m/emacs-w3m",
   "unstable": {
    "version": [
-    20210728,
-    2251
+    20210817,
+    327
    ],
-   "commit": "f0baf78897c95799a725d6f9092eef4a55a7f518",
-   "sha256": "1cb5c8fmdg5fzqcj9dsqxb0xah7kk5sl0crm9rq6l13zvvqn714a"
+   "commit": "d7166799bd93cf90f77cb9e4c59cb691bb3a1b8c",
+   "sha256": "1ins9lykfycv5nrm4lz66cfm2ny6mc338pblyw6jbxmnx7q300xv"
   }
  },
  {
@@ -109142,11 +109649,11 @@
   "repo": "wakatime/wakatime-mode",
   "unstable": {
    "version": [
-    20200730,
-    240
+    20210818,
+    1556
    ],
-   "commit": "5e6deddda7a70f4b79832e9e8b6636418812e162",
-   "sha256": "195h5dnanicxksag72kp19nvsxsbqb34pr3pk6shki6yca2ks7yg"
+   "commit": "8dfe67c1581a0f3688c572dfdb5f8f71d3f874a0",
+   "sha256": "1rpl2hj1413kcxvxl27jycjl40js8cybf2qrhvjfwfhxncpwacxv"
   }
  },
  {
@@ -109713,14 +110220,14 @@
   "repo": "emacs-love/weblorg",
   "unstable": {
    "version": [
-    20210526,
-    129
+    20210822,
+    1937
    ],
    "deps": [
     "templatel"
    ],
-   "commit": "ffea6a93f5d35fed8532f1187463a27eb46bff0a",
-   "sha256": "185crf3dgfqjq58s2bvdmvff5vmy73v4m4l2d17iwjyw3ifji5a8"
+   "commit": "cc095820669c7c2e77b06a86a887ecec70ae4853",
+   "sha256": "0ma5shksdha84yf18ay7a6ss4aacjh94827a5wmyv9bc5za5yvq1"
   },
   "stable": {
    "version": [
@@ -109743,15 +110250,15 @@
   "repo": "etu/webpaste.el",
   "unstable": {
    "version": [
-    20210306,
-    1215
+    20210813,
+    1901
    ],
    "deps": [
     "cl-lib",
     "request"
    ],
-   "commit": "87ea8b15f417037bb1a46ac849b2f60f08c0bfeb",
-   "sha256": "1ixvkxdf8sz2xxdjb28pc9bdnz321m736b1riffhfh4w755z7vzp"
+   "commit": "bbdc5e5b689a787c6b4ae7690751fe9c10d6796e",
+   "sha256": "1pl02jvqnh6710maxxnbwy5cfdrhav61x9b4da76wdxhv9rhzjjr"
   },
   "stable": {
    "version": [
@@ -109781,8 +110288,8 @@
    "deps": [
     "cl-lib"
    ],
-   "commit": "34e11124fdd9d73e431499ba8a6b6a8023519664",
-   "sha256": "066zql1zknnc1dlj9jj4dx7w8y8z2q6i2gnagy3jwwxc8j5pp0c2"
+   "commit": "fda4455333309545c0787a79d73c19ddbeb57980",
+   "sha256": "1ga4m9xgiczb6sv7dhmy4841rd9wxsirrvi8va34srpzlq51iq65"
   },
   "stable": {
    "version": [
@@ -109899,11 +110406,11 @@
   "repo": "jstaursky/weyland-yutani-theme",
   "unstable": {
    "version": [
-    20210717,
-    1858
+    20210802,
+    2251
    ],
-   "commit": "246410e1c03f7d8d8e76102f7c5e3cda83acb36b",
-   "sha256": "184n7k0i2m9syy7mkjxdzjm36iyfx4azchwz0aania4pqm8dz7jv"
+   "commit": "e89a63a62e071180c9cdd9067679fadc3f7bf796",
+   "sha256": "0gxlz9b7fvbjkqxsyb4l75g7jsxyms0i1vpnb6y499hl115akcaz"
   }
  },
  {
@@ -110073,11 +110580,11 @@
   "repo": "justbur/emacs-which-key",
   "unstable": {
    "version": [
-    20210728,
-    150
+    20210824,
+    11
    ],
-   "commit": "cc84b2d0da629ecb62a92e3fd23cbee4ea20ce56",
-   "sha256": "0h4f1pdkvp92mqp6vy8vk1xbyjfhgccm4fw00kim08mzf0z8zjyy"
+   "commit": "4790a14683a2f3e4f72ade197c78e4c0af1cdd4b",
+   "sha256": "1svz2048qabhy8z9m4p9q5lmdjr5i7vqnaw86x8gmn7vk052h5md"
   },
   "stable": {
    "version": [
@@ -111146,8 +111653,8 @@
   "repo": "abo-abo/worf",
   "unstable": {
    "version": [
-    20210702,
-    1200
+    20210809,
+    1409
    ],
    "deps": [
     "ace-link",
@@ -111155,8 +111662,8 @@
     "swiper",
     "zoutline"
    ],
-   "commit": "28d381e2603a79340a94a410acbbb8a6b3e237d8",
-   "sha256": "15567bns5kag47d58xapr4z0gfj5py3a8lwfpjlhmzccmarjr7x8"
+   "commit": "e31759db6aae8a951c0843a4c855bccb626348c4",
+   "sha256": "1aziil5gmiyk0qb89ydc7h72zdyr2n71z3ybrqji9ypx3vrrdwdx"
   },
   "stable": {
    "version": [
@@ -111575,11 +112082,11 @@
   "repo": "xahlee/xah-css-mode",
   "unstable": {
    "version": [
-    20210721,
-    2312
+    20210824,
+    120
    ],
-   "commit": "372f5bab99c06a3dbdec220ff5558046e1766476",
-   "sha256": "0gxd1sk8k8z9d0rrjpgdnh7by8yvwbh2awj4gm81c11k2ylbjcgl"
+   "commit": "20737b65529ca185db663e709cca412e8d03cb1e",
+   "sha256": "0621vah5xm5zz6mhlgjlbqiccpbq4nssckm3wyqmw30mk2zr29mb"
   }
  },
  {
@@ -111590,11 +112097,11 @@
   "repo": "xahlee/xah-elisp-mode",
   "unstable": {
    "version": [
-    20210627,
-    508
+    20210824,
+    730
    ],
-   "commit": "86ddb3ce73bb2a844a126e42386571ca8e884260",
-   "sha256": "1ks43xdfv287n3sy8n25widkwwx388pm3b8p4r2ld6qz200wqjdq"
+   "commit": "4bd7858dadff5c5320f169ebabde379e29bb7559",
+   "sha256": "0ygqzyc398asczryyr4qz5sljzz0a4l87l1vys32vv49g4z1szih"
   }
  },
  {
@@ -111605,11 +112112,11 @@
   "repo": "xahlee/xah-find",
   "unstable": {
    "version": [
-    20210624,
-    327
+    20210815,
+    201
    ],
-   "commit": "16b8d62ddb1d5548fcd78a0371481434390ebd54",
-   "sha256": "10scxxxg84b38rjlmk0r486r7b1nvla57yq6v1h1ymlbp0addvby"
+   "commit": "88e390e1f7ccee30cd4d5ac112acdf9b4c72780d",
+   "sha256": "1rhivz291580s0wn0syqhhaqdv7p3df0a7vk8zmx6485nm1hy4mh"
   }
  },
  {
@@ -111620,11 +112127,11 @@
   "repo": "xahlee/xah-fly-keys",
   "unstable": {
    "version": [
-    20210721,
-    1622
+    20210823,
+    302
    ],
-   "commit": "afacaeebc3225de13acf19378d7af832d6150871",
-   "sha256": "08q495fhvcm8n78smsvcz2svzjqjihmzrvp2allysvyy25ni4d5b"
+   "commit": "c5a510db6aa15de78c809490571a5b2e9d765202",
+   "sha256": "05xzhrbn3y0wkan6cpk290cvb5gn4gdjkh64s0q466hbybm4lnj5"
   }
  },
  {
@@ -111635,11 +112142,11 @@
   "repo": "xahlee/xah-get-thing-or-selection",
   "unstable": {
    "version": [
-    20210724,
-    159
+    20210813,
+    834
    ],
-   "commit": "4f9041e7231108bc86ce722c623884146973343b",
-   "sha256": "1my96vqbwnnqfmh3r93ch6yqka6kqfq3qis9s3dqrmb91zvcjdl0"
+   "commit": "ba818dc7fd90b49b780709be5266733ede86a556",
+   "sha256": "15bjib9n7qakdc70x4xdjaw1q1rm9yz8k55l24mfm848fz62bq30"
   }
  },
  {
@@ -111650,11 +112157,11 @@
   "repo": "xahlee/lookup-word-on-internet",
   "unstable": {
    "version": [
-    20210708,
-    2203
+    20210801,
+    102
    ],
-   "commit": "53044a43db3c803fb3e32003c3106403ecfb8e4b",
-   "sha256": "09x8lrx4sdnx2sr0nkkn19hi7x6hi3gs0ad31xmjx1qgd7bw7as9"
+   "commit": "d69eb2b66eff70ef311967bf774195bf3331cfff",
+   "sha256": "12ssjraw8ymphkiyvzpnmh90k9m2sskvklkjcl2ni7qmjc5774v7"
   }
  },
  {
@@ -111665,11 +112172,11 @@
   "repo": "xahlee/xah-math-input",
   "unstable": {
    "version": [
-    20210419,
-    1833
+    20210815,
+    211
    ],
-   "commit": "6ccd3ca21aa71a2c1f831fabbdfc9e32c02e180d",
-   "sha256": "1bibdx0sawgsdzdiivy4x7rf4s5hnz2ypllwz9sk2fdmjyv8d08c"
+   "commit": "1685bb8652c28a32c6d55fe61bbf4b5cb3f3dcca",
+   "sha256": "11akmsmynrbzadyw502czrvaw0mly06mzlj4zg5adgvy52mpb0ip"
   }
  },
  {
@@ -111695,11 +112202,11 @@
   "repo": "xahlee/xah-replace-pairs",
   "unstable": {
    "version": [
-    20210109,
-    1741
+    20210815,
+    207
    ],
-   "commit": "a051568c21b0bd7907dffebdbe04d0110c038be0",
-   "sha256": "0z3cvajj5cf23h8lxlj10wm8rxh7vjpnsk8svryx5djd26ffpc11"
+   "commit": "b5e4f9ebc9e17916e736af9935bf4e17032edde9",
+   "sha256": "1dy3y27xyprmxymnm43d7vsmsfhdrr1nbbdpvfflqxs9q6hll2xn"
   }
  },
  {
@@ -111831,6 +112338,24 @@
    "sha256": "09xiabicada3ziyinlc9fczcdy2nr01fn3fqlq1vpjzb5882k63l"
   }
  },
+ {
+  "ename": "xhair",
+  "commit": "5a15eb95181ddbb8d37bb23a0c5cbcba8a0a3f03",
+  "sha256": "07sx1yqygnmi2bj917164m3zkgvhli7bb1cccc6n72mw7dhr9wxn",
+  "fetcher": "github",
+  "repo": "Boruch-Baum/emacs-xhair",
+  "unstable": {
+   "version": [
+    20210801,
+    222
+   ],
+   "deps": [
+    "vline"
+   ],
+   "commit": "c7bd7c501c3545aa99dadac386c882fe7c5edd9c",
+   "sha256": "03m15lbspk73x59wvb77wgvnkrmrlq4w6kmnrr2i69jgafqh0421"
+  }
+ },
  {
   "ename": "xkcd",
   "commit": "855ea20024b606314f8590129259747cac0bcc97",
@@ -112420,20 +112945,20 @@
   "repo": "zkry/yaml.el",
   "unstable": {
    "version": [
-    20210625,
-    528
+    20210730,
+    143
    ],
-   "commit": "69c699a15af342199d0dbbbe7676a85487781ae7",
-   "sha256": "1j1yqpnpn5k17jnrax56and4yss1bimxck3zigbgy5fpng89l8sb"
+   "commit": "84b88c9ed178af16da18b230c1f61c57cefedf28",
+   "sha256": "13fjxrr7iyfagbm21p5is5jw1zv56ns2mnac145v8lqli6mrr5gx"
   },
   "stable": {
    "version": [
     0,
     3,
-    3
+    4
    ],
-   "commit": "9382bf5a3b1cad1c404bfd13fab8cf6688fe8442",
-   "sha256": "0xm6c4lk62ifwpc03wmn6602r1izfbk9kpyv3wg3p8ksxllvd0ns"
+   "commit": "84b88c9ed178af16da18b230c1f61c57cefedf28",
+   "sha256": "13fjxrr7iyfagbm21p5is5jw1zv56ns2mnac145v8lqli6mrr5gx"
   }
  },
  {
@@ -112474,11 +112999,11 @@
   "repo": "yoshiki/yaml-mode",
   "unstable": {
    "version": [
-    20210508,
-    1641
+    20210808,
+    1122
    ],
-   "commit": "3a57058468211f3cb18e71aecc630dcacb87636b",
-   "sha256": "1p09vzl6miafjhl9aw67day304wc27g72b0vcbr3barfgczypzsa"
+   "commit": "63b637f846411806ae47e63adc06fe9427be1131",
+   "sha256": "1z759sg45ws08bj1c97xvxxbvs5a0fq8lgxrh5j5n7yv4jz4vr1k"
   },
   "stable": {
    "version": [
@@ -112555,11 +113080,11 @@
   "repo": "Kungsgeten/yankpad",
   "unstable": {
    "version": [
-    20210625,
-    1951
+    20210811,
+    1934
    ],
-   "commit": "6f5c7e5171030663ebda4f1f872c30d0e165b6b7",
-   "sha256": "08f5qn1dsikv9dkdvdrb8mmjb3himlnh9bcany2w4pj0apgcwn4d"
+   "commit": "6562d021cfc76b88a7b39b49adc44fcad835bd3f",
+   "sha256": "1xh36s2vy521hni9993ajnqv3apinqsiq09yfhfkz4skw22p891g"
   },
   "stable": {
    "version": [
@@ -112750,14 +113275,14 @@
   "repo": "AndreaCrotti/yasnippet-snippets",
   "unstable": {
    "version": [
-    20210408,
-    1234
+    20210808,
+    1851
    ],
    "deps": [
     "yasnippet"
    ],
-   "commit": "be823d7e1a1a46454d60a9f3dabb16b68b5dd853",
-   "sha256": "0ak0drxlg3m2v4ya5chpgl82rcl7ic2nmnybhpw1qk51mcmv643y"
+   "commit": "8bf33e9e54de0dca1728221b0dda6789d99b7930",
+   "sha256": "1gz4q8knyss9bsz5s5vywi4qvazgwg8ryh7byxkrmbrxibvc9d18"
   },
   "stable": {
    "version": [
@@ -113265,11 +113790,11 @@
   "repo": "bbatsov/zenburn-emacs",
   "unstable": {
    "version": [
-    20201121,
-    1050
+    20210823,
+    504
    ],
-   "commit": "ea9b8f3aedc6640cb0d15d77f7bb5d98830abe97",
-   "sha256": "171kqnjqhj69jl6idnbrnk2gpjv127h4n3y9cplnqpp7wfigzdzi"
+   "commit": "13266182dc51534394bd427840bc78e2a78d01bd",
+   "sha256": "1174b12mqwkl5p16m0rrnswc18blj35jr9pi2l0annvarny3shkj"
   },
   "stable": {
    "version": [
@@ -113449,15 +113974,15 @@
   "repo": "EFLS/zetteldeft",
   "unstable": {
    "version": [
-    20210721,
-    2026
+    20210819,
+    1048
    ],
    "deps": [
     "ace-window",
     "deft"
    ],
-   "commit": "f4d2e02e7b9d02799036d2dd864d45115f937fbd",
-   "sha256": "032wpg75jwh0nq9a36727f037vwaic05yqjmcc0lwz23czrkpsd5"
+   "commit": "910a6607e172ae20347d74e651d29ebedc58ea06",
+   "sha256": "1cccj3y7a353b2b8gvbbs2ami1g3a7961j3dwmcar9lc0yrh3hys"
   },
   "stable": {
    "version": [
@@ -113514,8 +114039,8 @@
     20210605,
     513
    ],
-   "commit": "0babe7ec524f59d57c01e2fc66294d1afa01f5eb",
-   "sha256": "0balv7ggz10izjw7r6z9vx17qq88229jdzpsjas6z37gk61bfngk"
+   "commit": "acf3ee8bbf6b7e49dbfaa8bc82a4c1b9b1f2b531",
+   "sha256": "0wc65hr9y1yvyb5ywswiwhk8jjxswzd0qzr92b7pkfwghmf0z1yp"
   }
  },
  {
@@ -113611,14 +114136,25 @@
   "repo": "sshirokov/ZNC.el",
   "unstable": {
    "version": [
-    20210304,
-    2337
+    20210803,
+    159
+   ],
+   "deps": [
+    "cl-lib"
+   ],
+   "commit": "6f0949c393b7778a96033716787d152ada32f705",
+   "sha256": "0mfx69xgnwhaaj0gq4nrq7j8c0l3i6y4w7nxkjcqq6jg7zbkppai"
+  },
+  "stable": {
+   "version": [
+    0,
+    4
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "57d89fc1e17d94a8e9f3365b0d647a80520cc4a8",
-   "sha256": "0vbpc5lav8pw7caa4442z15a5s1l9wzjv68dgrbjnjvpn6yz3pay"
+   "commit": "2605f78e37a8a759067dc14fa25a82824ba1bacc",
+   "sha256": "1ran86ycnays9s23wk3iczqqgnpbyx0lijiarx65am3jc1yzg5ia"
   }
  },
  {
@@ -114102,8 +114638,8 @@
     "avy",
     "cl-lib"
    ],
-   "commit": "18d26571b91a9c56b6a7e0d2a58188e833ab5d0f",
-   "sha256": "0cl76m06cm0wmb8bx6g6xrxaks2vr6zqpibc9d94gbkr5jzccg9k"
+   "commit": "fa87da4ac95a1d7fe8aa9198c5568debee8d5627",
+   "sha256": "03gg15vj2jbd70xjqkxpwgngz340fyhq1jjmd4iasf36fqplxccw"
   },
   "stable": {
    "version": [
