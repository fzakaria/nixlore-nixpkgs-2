From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] emacsPackages.melpa-packages: 2021-01-13
Date: Wed, 13 Jan 2021 02:55:48 +0000
Message-ID: <109246.patch.5ea6dcd1d239@nixpkgs.nixlore.dev>
In-Reply-To: <109246@nixpkgs.nixlore.dev>
References: <109246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109246/commits/5ea6dcd1d23947a065a8774682c6a4a438c68e90
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs-modes/recipes-archive-melpa.json    | 2878 +++++++++--------
 1 file changed, 1577 insertions(+), 1301 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/recipes-archive-melpa.json b/pkgs/applications/editors/emacs-modes/recipes-archive-melpa.json
index 18b785215867..42d2c84311ac 100644
--- a/pkgs/applications/editors/emacs-modes/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs-modes/recipes-archive-melpa.json
@@ -111,14 +111,14 @@
   "repo": "emacsorphanage/4clojure",
   "unstable": {
    "version": [
-    20200123,
-    2008
+    20210102,
+    459
    ],
    "deps": [
     "request"
    ],
-   "commit": "557eecb5da50fedd92840021c8b08d87dfdc782b",
-   "sha256": "19x653lzc1dxil4ix257hciidbdmbhaxhs6qhlkwi9ygjrlrgvnk"
+   "commit": "6f494d3905284ccdd57aae3d8ac16fc7ab431596",
+   "sha256": "19mbfh504mli8mnf95xaych45nqnayrspymf5r80dky4jv43zzv8"
   }
  },
  {
@@ -1871,8 +1871,8 @@
     "annotation",
     "eri"
    ],
-   "commit": "c45dc6b2729a53653df2874b6ea8b3500793da78",
-   "sha256": "03a49iifi5dl2fcsi288l68frmga3qiw2prd0vfr9xzmyqmfaz6z"
+   "commit": "c5400349d7d9cb1e54af19bdb2046b52ecada5bc",
+   "sha256": "02kma8f6v6vxzbfzd2limwabp8a5hzjyg9kfabgp1j0dwvsl64pf"
   },
   "stable": {
    "version": [
@@ -2331,14 +2331,14 @@
   "repo": "domtronn/all-the-icons.el",
   "unstable": {
    "version": [
-    20200923,
-    1339
+    20210106,
+    1227
    ],
    "deps": [
     "memoize"
    ],
-   "commit": "6917b08f64dd8487e23769433d6cb9ba11f4152f",
-   "sha256": "0jzpil1k5brg4dvy0fxibbwwb2hkni5fkxng4n0wfv6099b2zc68"
+   "commit": "9aa16ae198073fe839a0abfa9a7d3a9dc85ef5f9",
+   "sha256": "1ll69hb7108fcklyagkvgxkr96nh9sp06kkr73kz92j4cljsahc6"
   },
   "stable": {
    "version": [
@@ -2717,14 +2717,14 @@
   "repo": "DarwinAwardWinner/amx",
   "unstable": {
    "version": [
-    20200701,
-    2108
+    20210101,
+    1921
    ],
    "deps": [
     "s"
    ],
-   "commit": "ccfc92c600df681df5e8b5fecec328c462ceb71e",
-   "sha256": "0pdgicknrph4lfyjxwdqh7xwcfsnqnrx1l4xpd972ivy1n8s7783"
+   "commit": "b99149715266b5c2c48f5a0fc43716d36575da5f",
+   "sha256": "14k1wrjfhawb18fyrfdv2lv0nwfpliw0f14hrhdb3kmshp5dsb3x"
   },
   "stable": {
    "version": [
@@ -2746,8 +2746,8 @@
   "repo": "pythonic-emacs/anaconda-mode",
   "unstable": {
    "version": [
-    20200912,
-    239
+    20210101,
+    833
    ],
    "deps": [
     "dash",
@@ -2755,14 +2755,14 @@
     "pythonic",
     "s"
    ],
-   "commit": "39b1cf88c8c459901630d248d6135d8644075648",
-   "sha256": "0nwrs6cw2dpl522rrdhzrka4fkcw4f2grxlz0mjwwlaxafd2zc3y"
+   "commit": "80afec20f91f13614647b192522fff460505db6f",
+   "sha256": "04f6kw4rd8k6waiyfbk7x8qdrqm411mdsdzjh2w9rvmv7y36ckh8"
   },
   "stable": {
    "version": [
     0,
     1,
-    12
+    14
    ],
    "deps": [
     "dash",
@@ -2770,8 +2770,8 @@
     "pythonic",
     "s"
    ],
-   "commit": "6be586123f606317c51e62239490af9843ba2d13",
-   "sha256": "1vydyyxd5n0pz0jlib3yvw8vnklp15nvyyj7qkm4wcyssi70q1rf"
+   "commit": "80afec20f91f13614647b192522fff460505db6f",
+   "sha256": "04f6kw4rd8k6waiyfbk7x8qdrqm411mdsdzjh2w9rvmv7y36ckh8"
   }
  },
  {
@@ -3064,11 +3064,11 @@
   "repo": "bastibe/annotate.el",
   "unstable": {
    "version": [
-    20201216,
-    1526
+    20210108,
+    1828
    ],
-   "commit": "44ac24f63dab3a5e052248d384082414b7af5f1d",
-   "sha256": "1np5kqfdxaq76gs6fwrlqv5sv6ii1w6f6rbp74j9hsir34kfpbv7"
+   "commit": "d4eff870d9c1575731890acfdde89511d0322ec1",
+   "sha256": "11k5j7xgnxq4s5ar56f3qmbr8vnrhi231zv0iiv2p0nqryaaj354"
   },
   "stable": {
    "version": [
@@ -3106,8 +3106,8 @@
     20200914,
     644
    ],
-   "commit": "c71681368fdedcc83a136b4dc7b01e08b8a938ba",
-   "sha256": "1i9xp35vrksmalrr0y0ybsrb9qxxwyzgxhxz297488czxw8cfvz0"
+   "commit": "c5400349d7d9cb1e54af19bdb2046b52ecada5bc",
+   "sha256": "02kma8f6v6vxzbfzd2limwabp8a5hzjyg9kfabgp1j0dwvsl64pf"
   },
   "stable": {
    "version": [
@@ -3188,28 +3188,28 @@
   "repo": "k1LoW/emacs-ansible",
   "unstable": {
    "version": [
-    20201001,
-    838
+    20210103,
+    543
    ],
    "deps": [
     "f",
     "s"
    ],
-   "commit": "cf6b8f06c2628357fc2a72ea9817a2c2d0ebf690",
-   "sha256": "1pj7z6hsrh6ih1m6x3lbs2af6y30yazc44ahgkdvi00ckd48akqp"
+   "commit": "40af0d2bbb6c5bbcf7aa9269ac9a07e22622d263",
+   "sha256": "12k8mwlyiipsdjq5h1v04g3aa7ymjyhmy14j6vzjil4w9l6xyvdh"
   },
   "stable": {
    "version": [
     0,
     3,
-    1
+    2
    ],
    "deps": [
     "f",
     "s"
    ],
-   "commit": "b5ef59406604bc5027f4d816d90e633feef0149c",
-   "sha256": "1v56mz39vlszprd6m6virbv87qvsnb38n0h0yhqzcy85c2l0jzx3"
+   "commit": "40af0d2bbb6c5bbcf7aa9269ac9a07e22622d263",
+   "sha256": "12k8mwlyiipsdjq5h1v04g3aa7ymjyhmy14j6vzjil4w9l6xyvdh"
   }
  },
  {
@@ -4813,11 +4813,11 @@
   "repo": "jcs-elpa/auto-highlight-symbol",
   "unstable": {
    "version": [
-    20201018,
-    1340
+    20210108,
+    1841
    ],
-   "commit": "0982390f19fee3c05856b9e4e40056dce4c4020d",
-   "sha256": "1vvk0vp61y63rjhfxk5ajs0m4p36pvbwb97sw66zdlrq5h33lmv9"
+   "commit": "5ad84d0a12b175360b18504cd04e6bf7ab1cf5c8",
+   "sha256": "0dpsqzl6nn08kg9d42a6zpk7jq6621c0hzf28c1ary4vzcwm4j9v"
   },
   "stable": {
    "version": [
@@ -5262,8 +5262,8 @@
     20190331,
     2230
    ],
-   "commit": "5bb073fe751d6a839e33c4a7fd043be16a3dbeb2",
-   "sha256": "0pyjds57kc0y1h6qligxzdx7m61wxzv57bp7al5cvqlg225dswa0"
+   "commit": "c6ccdc83e85719a8bb07ef715cf5fd06866a479c",
+   "sha256": "0z8rykhhhwccy0zg6v3gnghfiawqw3afv4pvxr1hrympiyhyvhvp"
   }
  },
  {
@@ -5391,6 +5391,25 @@
    "sha256": "09qdni1s74i5pv8741szl5g4ynj8fxn0x65qmwa9rmfkbimnc0fs"
   }
  },
+ {
+  "ename": "avy-embark-collect",
+  "commit": "81c3fffff154360fd4fecb34b1b7ce362bf4eb41",
+  "sha256": "0fxya97fkh3w18301n37yj07mik3r8aaa61dmb64raav40xza9ad",
+  "fetcher": "github",
+  "repo": "oantolin/embark",
+  "unstable": {
+   "version": [
+    20210112,
+    2334
+   ],
+   "deps": [
+    "avy",
+    "embark"
+   ],
+   "commit": "94db870a7089cd3aeff994afde327e0c0acb2a27",
+   "sha256": "1i2niv9dwbrai9y9njp8h37wb8ssjavmghj2i9kld1d1jgmmnx1f"
+  }
+ },
  {
   "ename": "avy-flycheck",
   "commit": "05755bed49219072d2ec98f0be5ecba4deda7cd1",
@@ -6192,11 +6211,11 @@
   "url": "https://git.savannah.nongnu.org/git/bbdb.git",
   "unstable": {
    "version": [
-    20200928,
-    1749
+    20210108,
+    38
    ],
-   "commit": "d25c29822aff60ab44eb7b5e68e28bc7c2d5d9a9",
-   "sha256": "0sc2m1xxhw7rgzpk4bw4n3nivhv0byy8yflzvnaf9xkq7km7wv3z"
+   "commit": "03c9ab00642fd54d7fb601f95a094b8b7f0eefb0",
+   "sha256": "1nk4d3qb5ibdjp3jmlbf5751y8zd6gms9r19l3hk1ajkw94p43kn"
   },
   "stable": {
    "version": [
@@ -6611,11 +6630,11 @@
   "repo": "gilbertw1/better-jumper",
   "unstable": {
    "version": [
-    20201230,
-    2104
+    20210110,
+    1317
    ],
-   "commit": "e3a6546aa626b9a79ae451c88f44cf26f9d1a919",
-   "sha256": "0pijmc496m1mlzhny8zzklh5idpkipv552h8774rkdsn0c6d9jna"
+   "commit": "411ecdf6e7a3e1b4ced7605070d2309e5fc46556",
+   "sha256": "03jgfrpjlvn7fkv9grcqayphz2bjjkfh4rd6k1s7vmdpd3hm0xpb"
   }
  },
  {
@@ -6873,8 +6892,8 @@
   "repo": "tmalsburg/helm-bibtex",
   "unstable": {
    "version": [
-    20200908,
-    1017
+    20210108,
+    1155
    ],
    "deps": [
     "biblio",
@@ -6884,8 +6903,8 @@
     "parsebib",
     "s"
    ],
-   "commit": "1bb81d77e08296a50de7ebfe5cf5b0c715b7f3d6",
-   "sha256": "1n5539hivg65gkr041mq8h96bn489fhvbxrh1manxacf6xi6b2am"
+   "commit": "94807a3d3419f90b505eddc3272e244475eeb4f2",
+   "sha256": "08wfvqdzs05bmfjjaqfxffjbl4j7632bnpncs9khrh6lifz03xh2"
   },
   "stable": {
    "version": [
@@ -7039,8 +7058,8 @@
     20200805,
     1727
    ],
-   "commit": "caa92f1d64fc25480551757d854b4b49981dfa6b",
-   "sha256": "088kl3bml0rs5bkfymgzr15ram9qvy66h1kaisrbkynh0yxvf8g9"
+   "commit": "365c73d2618dd0040a32c2601c5456ab5495b812",
+   "sha256": "10c0rmi5axypx0xy3fib739rjnakl32spwcirzxz1p5r0x9gya4a"
   },
   "stable": {
    "version": [
@@ -7477,8 +7496,8 @@
     20201116,
     2341
    ],
-   "commit": "79b3543ca5efc02e4981d8fb987d2e869986511b",
-   "sha256": "0vbj0wn0apsxaxj428lkg2ga37pin0jqd3n51r7yrgj8s92qfacj"
+   "commit": "dc69eb6e431151d3942cb812b7161e6f23c28c07",
+   "sha256": "0gxj8m8q4md1kaay5ymsyynw5990apnqxa6lw73y8w1py785drmn"
   },
   "stable": {
    "version": [
@@ -7738,15 +7757,15 @@
   "repo": "emacscollective/borg",
   "unstable": {
    "version": [
-    20201119,
-    1841
+    20210105,
+    1045
    ],
    "deps": [
     "epkg",
     "magit"
    ],
-   "commit": "79bfdbdf0b4a81ee3bab2c853040e57e5454e164",
-   "sha256": "1rjlkgk6vcfxzgsw44h5prqgpjc1w4sfvklzlbxhyx84x0fzygpb"
+   "commit": "5de2a7aa0c126f5b18506e187bca66079e68f51d",
+   "sha256": "18d845xpfp1dklqqghxxzy6zglm8w11lyi3ww44yfmrmxgi8xsvd"
   },
   "stable": {
    "version": [
@@ -8256,8 +8275,8 @@
     20180307,
     2251
    ],
-   "commit": "e093360e05164c78255866c1ac8f966aa38ba514",
-   "sha256": "1s35llycdhhclf9kl1q9l7zzzfqrnnvbiqv5csfw0mngfj0lz77f"
+   "commit": "b8ecbf0251a59c351a3e44607ee502af343da64b",
+   "sha256": "1zb4k5v4n6j42z7kzlw2y1jp4xbkp6w9zxls3ja36g326mz5mdjz"
   },
   "stable": {
    "version": [
@@ -8512,14 +8531,14 @@
   "repo": "alezost/bui.el",
   "unstable": {
    "version": [
-    20200426,
-    2219
+    20210108,
+    1141
    ],
    "deps": [
     "dash"
    ],
-   "commit": "28a9b0a36cb69b931cf32db7546ad5c6589752cf",
-   "sha256": "1gwb95pjwv9k0iq290mcyyl0xasr3jldr086rrhabxpcc9ih3yv8"
+   "commit": "f3a137628e112a91910fd33c0cff0948fa58d470",
+   "sha256": "04b0c15g24474sy9kp198g28yikhpr0fvmx1kgwqq9ly4p5wyzla"
   },
   "stable": {
    "version": [
@@ -8805,19 +8824,19 @@
   "repo": "jorgenschaefer/emacs-buttercup",
   "unstable": {
    "version": [
-    20201028,
-    2204
+    20210105,
+    2255
    ],
-   "commit": "2f24a44f31caf5e832bd48438b5424193c5213d1",
-   "sha256": "0dxbn9h38a55jk91mrapsv7k7vdvijkakpcblnjpjd1ww5lkhcy8"
+   "commit": "1de6be465cfe2c3f00183de9351bd838690c9f81",
+   "sha256": "1w02p4bfkyga6sign4flq2kw0hawyvnv63410pyh8nm7acp311gg"
   },
   "stable": {
    "version": [
     1,
-    23
+    24
    ],
-   "commit": "a9647cbb566eb488b7bbde44c4cdaf51b7915851",
-   "sha256": "0ym1hajy47n5f1rxic8qfxrwd8zc1r7csz1v4hrwhwm4qld4krfr"
+   "commit": "1de6be465cfe2c3f00183de9351bd838690c9f81",
+   "sha256": "1w02p4bfkyga6sign4flq2kw0hawyvnv63410pyh8nm7acp311gg"
   }
  },
  {
@@ -9475,15 +9494,15 @@
   "repo": "kwrooijen/cargo.el",
   "unstable": {
    "version": [
-    20201213,
-    1943
+    20210103,
+    2111
    ],
    "deps": [
     "markdown-mode",
     "rust-mode"
    ],
-   "commit": "b18e1ecc7ef4b0d813ad6775af00f1297efd2804",
-   "sha256": "04zxafczac13lygdh05glrgqks5zn2l1aajckjcla7ad6naknmar"
+   "commit": "9c7d885562c7d5935ec2e97585acf95813a084be",
+   "sha256": "0j1ls97m4rc9mkjp57k4ba1ljvzlhmpn31z7drkqhx9yff0q0fan"
   },
   "stable": {
    "version": [
@@ -9767,8 +9786,8 @@
     20200904,
     1431
    ],
-   "commit": "a66a7b16f13533afdd03e21eebcdd6309e469a13",
-   "sha256": "1x5qrzzsn977hyi8xnc37jrsq7adwg2jd1ln3vapfxr05pgiijk7"
+   "commit": "1cd0f65e4e116aaa1dddce98e95ce79911ff85ac",
+   "sha256": "1w9k8gadkm0l39j8i9n5c3zwsgv1rqi9q3gpx050wn5mv33aryak"
   }
  },
  {
@@ -9816,8 +9835,8 @@
     20200904,
     1431
    ],
-   "commit": "a66a7b16f13533afdd03e21eebcdd6309e469a13",
-   "sha256": "1x5qrzzsn977hyi8xnc37jrsq7adwg2jd1ln3vapfxr05pgiijk7"
+   "commit": "1cd0f65e4e116aaa1dddce98e95ce79911ff85ac",
+   "sha256": "1w9k8gadkm0l39j8i9n5c3zwsgv1rqi9q3gpx050wn5mv33aryak"
   }
  },
  {
@@ -10086,8 +10105,8 @@
     20171115,
     2108
    ],
-   "commit": "412acbdcff7c296f5980ad26e66a7b9235059035",
-   "sha256": "077rv9hv52rl3hdm3s3csf9wxgjvmd28ndyjwfn3fgshriwhh9dr"
+   "commit": "fca303e3a22f72c1c4235e404bfdffd6031bd61c",
+   "sha256": "15wi6xc2ml549ps4ly2a2hxhrs957k6ynz1611zv7xskxkn9dwwd"
   },
   "stable": {
    "version": [
@@ -10119,10 +10138,10 @@
  },
  {
   "ename": "cfml-mode",
-  "commit": "0d28507e1109195004a371fa201d914b995c2b4e",
-  "sha256": "0q88lxhkzzab4jjihk0livdpn6lsmd8l2s4brcbl8402m285sylp",
+  "commit": "858b9dd3723deb7da87c5a4db135b9098c7920ee",
+  "sha256": "09ic34pk3ccwda2gp42h9kv98b3k4b3069yqffa8621cjhz58fiw",
   "fetcher": "github",
-  "repo": "am2605/cfml-mode",
+  "repo": "amyers634/cfml-mode",
   "unstable": {
    "version": [
     20190617,
@@ -10171,30 +10190,30 @@
   "repo": "Alexander-Miller/cfrs",
   "unstable": {
    "version": [
-    20201227,
-    1135
+    20210108,
+    1152
    ],
    "deps": [
     "dash",
     "posframe",
     "s"
    ],
-   "commit": "6477fc50513ac5a5fe2bee8c76109a026d30b6a8",
-   "sha256": "0nw1sl8yy1l25jjwcr918ynf9aax5ilp0xjk5n9iw8c0d4lzgdla"
+   "commit": "d4cee9074b31b283b1475bfc8fe3c63ab51dbb61",
+   "sha256": "122gls0zwxl3km5h0gw5ykccxxdfy8svvr7s7lm78ylmp6prpx2p"
   },
   "stable": {
    "version": [
     1,
-    3,
-    2
+    5,
+    1
    ],
    "deps": [
     "dash",
     "posframe",
     "s"
    ],
-   "commit": "6477fc50513ac5a5fe2bee8c76109a026d30b6a8",
-   "sha256": "0nw1sl8yy1l25jjwcr918ynf9aax5ilp0xjk5n9iw8c0d4lzgdla"
+   "commit": "f47e9b7b96172023cbc0e3aaeb62462829d3134d",
+   "sha256": "1sia4dnp2jfjx2npklgg9yhdgs5vzjxvyk6nj0z1fvpqxfdkg60m"
   }
  },
  {
@@ -10684,8 +10703,8 @@
   "repo": "contrapunctus-1/chronometrist",
   "unstable": {
    "version": [
-    20201222,
-    1500
+    20210106,
+    2147
    ],
    "deps": [
     "anaphora",
@@ -10694,14 +10713,14 @@
     "seq",
     "ts"
    ],
-   "commit": "551a750cae4030d7f4ff92eebc26da6c4aae9af6",
-   "sha256": "1jhdr4b2y92982rbbhwmrd3h4bm17px0adglhsc1w4h02zdm54iy"
+   "commit": "cef185de5ce47236c6ba70a7613f7aa51365e5ec",
+   "sha256": "10jc1xw3rz18h1an8psbmrp9a1y11xcf53j0hi7vvch85w75hfc6"
   },
   "stable": {
    "version": [
     0,
-    5,
-    6
+    6,
+    2
    ],
    "deps": [
     "anaphora",
@@ -10710,8 +10729,8 @@
     "seq",
     "ts"
    ],
-   "commit": "6e310163b3b43844a45ee93cb37d093f66860ede",
-   "sha256": "0g54pxvid1hlynlnfx99sl027q2mr2f4axsvnf0vb3v48zm0n5cw"
+   "commit": "cef185de5ce47236c6ba70a7613f7aa51365e5ec",
+   "sha256": "10jc1xw3rz18h1an8psbmrp9a1y11xcf53j0hi7vvch85w75hfc6"
   }
  },
  {
@@ -10722,28 +10741,28 @@
   "repo": "contrapunctus-1/chronometrist-goal",
   "unstable": {
    "version": [
-    20200906,
-    1522
+    20210104,
+    336
    ],
    "deps": [
     "alert",
     "chronometrist"
    ],
-   "commit": "c8bb401155a8a2c5718ffd3667c516f8e178a1b5",
-   "sha256": "0lqllxhq8r38gm12ia5s2mjsv75l1d99dbning5lmwwbcyc9cn17"
+   "commit": "7a878bd3709b9638caff17b5f49b27c03b06862a",
+   "sha256": "1gyz0cfq7sqqrcj8d5ikm6xqmbg3njhmbi291fs5jr8bdqrcbbmg"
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
     "alert",
     "chronometrist"
    ],
-   "commit": "e651821d0f64830235232082a8295e86a173574b",
-   "sha256": "02q9bksjs24hxl1lz93f16rvqyn6ah10acjg2yw7kx0nj3qxff8v"
+   "commit": "7a878bd3709b9638caff17b5f49b27c03b06862a",
+   "sha256": "1gyz0cfq7sqqrcj8d5ikm6xqmbg3njhmbi291fs5jr8bdqrcbbmg"
   }
  },
  {
@@ -10802,8 +10821,8 @@
   "repo": "clojure-emacs/cider",
   "unstable": {
    "version": [
-    20201230,
-    1039
+    20210104,
+    915
    ],
    "deps": [
     "clojure-mode",
@@ -10814,8 +10833,8 @@
     "sesman",
     "spinner"
    ],
-   "commit": "02518bc16bd0fbf56bcade491fbf5c36cedc5b8e",
-   "sha256": "0a82m5rnam34xkjh466ds84n6d09w9z8q162x61dvl2qnyn0ma3f"
+   "commit": "3fac28541e03812990c771bd774bf8ea65c228c9",
+   "sha256": "1216nws4mcvmrlkdvpb83slqqwkqiwdyw0fxp2b1nkm2lmrcq7bs"
   },
   "stable": {
    "version": [
@@ -10985,8 +11004,8 @@
     20181024,
     1256
    ],
-   "commit": "414127acad8e2e0092ca60918e6a7cb89da6e28a",
-   "sha256": "08cfhk33xawj0jbgywfn1w0j7gjyj9bcghbrwn96fd7wwj3wh5j2"
+   "commit": "925451a00e6defd4f5ac1a7fd76ffefefdbce3ef",
+   "sha256": "0bmjrfijaicwa5vvlfr47xmjcgj2npmqfcj63nczxc316kka4q9q"
   },
   "stable": {
    "version": [
@@ -11006,14 +11025,14 @@
   "repo": "jorgenschaefer/circe",
   "unstable": {
    "version": [
-    20201225,
-    1707
+    20210111,
+    2141
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "0472cda711252b06fc07be184449b31933578148",
-   "sha256": "1ad1aqjmj1imh5zmnmdnwc06sn3rgd3xmksypyi2hnh07r79ynf4"
+   "commit": "265f36c1e6c8db598742778dc64f9799896f5dc1",
+   "sha256": "0vf76rrgkpybi67n14g6gn1a7by7b90gxa8rz2m50xl3vdphnibk"
   },
   "stable": {
    "version": [
@@ -11058,6 +11077,24 @@
    "sha256": "0s0iw5vclciziga78f1lvj6sdg84a132in39k4vz0pj598ypin1w"
   }
  },
+ {
+  "ename": "circleci-api",
+  "commit": "d05bf29e8367d4942e13eb768f4db2b291f1281e",
+  "sha256": "16kcbh5d6yhqaircwzy7zhb2l3in62hz6khzarfadcsk9y47pp2s",
+  "fetcher": "github",
+  "repo": "sulami/circleci-api.el",
+  "unstable": {
+   "version": [
+    20201221,
+    1036
+   ],
+   "deps": [
+    "request"
+   ],
+   "commit": "870d6b550210cb1fd97a8dabad2c284e54416b4b",
+   "sha256": "0ph12r4lfy653qbp00hbry06n0gddfm3c7kmqp2v3c03bdsn5l9c"
+  }
+ },
  {
   "ename": "citeproc",
   "commit": "20aa56e9a4809cee1082224b1b4e65921a48bda1",
@@ -11495,8 +11532,8 @@
   "repo": "clojure-emacs/clj-refactor.el",
   "unstable": {
    "version": [
-    20200831,
-    1244
+    20210101,
+    1036
    ],
    "deps": [
     "cider",
@@ -11509,8 +11546,8 @@
     "seq",
     "yasnippet"
    ],
-   "commit": "6db85b37b57497b56d97d5e5512160e5db85f798",
-   "sha256": "1aig67ps65adsnpdkjvl0wdglzjzhw1jc2v1rdhyfszqk0w30sz9"
+   "commit": "9dcc50da7ce6f3c10276c87f09022e80c03e8bef",
+   "sha256": "10b83yyhkppgzjxaqk8l1c2476x8cvnpn6vf1gj2v5y23c7s2mbs"
   },
   "stable": {
    "version": [
@@ -11873,16 +11910,16 @@
   "repo": "clojure-emacs/clomacs",
   "unstable": {
    "version": [
-    20200808,
-    2347
+    20201224,
+    1358
    ],
    "deps": [
     "cider",
     "s",
     "simple-httpd"
    ],
-   "commit": "ada167954911bf1631ea73537b4b496f35f99a73",
-   "sha256": "0gc4c97s6y7al1777zmzvq1n30i532b4v8k2p7i71bzzijr97fml"
+   "commit": "ffcb122194507593815d67b26f5d2d8ffcc52bf8",
+   "sha256": "1dqcc5szghqxdhy8r0gq6s7bbv4zq0grsjjfh8n6wmsyd1svrd3k"
   },
   "stable": {
    "version": [
@@ -12035,14 +12072,14 @@
   "repo": "Lindydancer/cmake-font-lock",
   "unstable": {
    "version": [
-    20200914,
-    1715
+    20210103,
+    1558
    ],
    "deps": [
     "cmake-mode"
    ],
-   "commit": "47687b6ccd0e244691fb5907aaba609e5a42d787",
-   "sha256": "03am60wr5jzx1vqyvfc885z8vy959zypjbmar37ln2pffiz9510l"
+   "commit": "5e20ed32193c2c7ebae920a6a3cd711c8c950597",
+   "sha256": "030j8k2yi1vli7xw10vz24qigq7jxg8yhc15kwjscfczl38x8vh4"
   }
  },
  {
@@ -12087,11 +12124,11 @@
   "url": "https://gitlab.kitware.com/cmake/cmake.git",
   "unstable": {
    "version": [
-    20201217,
-    1410
+    20210104,
+    1831
    ],
-   "commit": "95c59252c4116c185e898762d82b49d7a4f42445",
-   "sha256": "08c4q1nllcc8d5zjcdjg0ms2ia75rar1xxm8sd036pl74bns7ra8"
+   "commit": "20a7d4485cb3f6520abc22d22fd516a19e4cfdb2",
+   "sha256": "0ga09h0pqb2bpbp94l21kl6vfdcq7yk1w0m4vd2bhdxvfb9r4s0d"
   },
   "stable": {
    "version": [
@@ -12600,11 +12637,11 @@
   "repo": "purcell/color-theme-sanityinc-tomorrow",
   "unstable": {
    "version": [
-    20201225,
-    2110
+    20210107,
+    2111
    ],
-   "commit": "b70046e4bf23583af39ddd0534470358eab0ff9d",
-   "sha256": "15bn6y75mr7g7l36hxfmz0fmcdpysacp29ib04az4mn6bkylns4x"
+   "commit": "71b72baed2008e38ad1eb6558934e64094351cd7",
+   "sha256": "1z39lha9jb1bxr1xlyy5clqqqvnafipx0rf8pdjw9qhbjh4kk2x1"
   },
   "stable": {
    "version": [
@@ -12641,11 +12678,11 @@
   "url": "https://git.sr.ht/~lthms/colorless-themes.el",
   "unstable": {
    "version": [
-    20201225,
-    1334
+    20210102,
+    1035
    ],
-   "commit": "92ae2775ac9ae2fd3d1172ffdf706e18db55963c",
-   "sha256": "06cp84bi3x33il119gfk8blikbqdmakvj7h64dr9crh0v11lg7ds"
+   "commit": "c1ed1e12541cf05cc6c558d23c089c07e10b54d7",
+   "sha256": "02ai9yf7h3i81bg01w8nb4kdrcc94ladbrkw9vg3p40w617mjwlb"
   },
   "stable": {
    "version": [
@@ -12877,11 +12914,11 @@
   "repo": "remyferre/comment-dwim-2",
   "unstable": {
    "version": [
-    20201024,
-    828
+    20210101,
+    1820
    ],
-   "commit": "396b03c67684461e194a45ce751508d37088469d",
-   "sha256": "1pmgprhl9fllpa06c4hxb5zss3qiq1lcqwqzlnq5n2lhv8lzk3h0"
+   "commit": "7cdafd6d98234a7402865b8abdae54a2f2551c94",
+   "sha256": "0f9gzgn4d2ir79nvv5vqhn4s4131dphzpfzfcb0iy4fx6mhmca5b"
   },
   "stable": {
    "version": [
@@ -13044,11 +13081,11 @@
   "repo": "company-mode/company-mode",
   "unstable": {
    "version": [
-    20201230,
-    2332
+    20210103,
+    1124
    ],
-   "commit": "123b604297b64c69aeec3018722c75e03d18c23a",
-   "sha256": "0s5afwzdy31ws7qcjxnijsnm8nsxvqs2pmaz2bxf5ph8cyaxzdvj"
+   "commit": "6116c4617a7934acfe84cb82a058e9b198f0f480",
+   "sha256": "1a9ax30g57187ma27kg3p3khci6903hf0anjsxy6s2slvvy8c3fm"
   },
   "stable": {
    "version": [
@@ -13218,8 +13255,8 @@
   "repo": "sebastiencs/company-box",
   "unstable": {
    "version": [
-    20201004,
-    735
+    20210103,
+    1605
    ],
    "deps": [
     "company",
@@ -13227,8 +13264,8 @@
     "dash-functional",
     "frame-local"
    ],
-   "commit": "be37a9a30dc112ab172af21af694e2cb04a74f85",
-   "sha256": "13fgmdy51gqdwijqfvb784pirx4lgva0y7ysi0c3fcx8f82cdj59"
+   "commit": "ec8f44674dc10dd4d50785a1f97820b29d392ea2",
+   "sha256": "1bzmwf6nv10pipaa3934kkly4vyzdc7hcb4r7ygimqxxcx0zvipj"
   }
  },
  {
@@ -13650,15 +13687,15 @@
   "repo": "guidoschmidt/company-glsl",
   "unstable": {
    "version": [
-    20171015,
-    1749
+    20210109,
+    1403
    ],
    "deps": [
     "company",
     "glsl-mode"
    ],
-   "commit": "a262c12c3bcd0807718c4edcaf2b054e30ef0e26",
-   "sha256": "0338bym8ifvkgpbc4vyzf3nmlp6rc8lihyxcbym5m08612ln78mk"
+   "commit": "3a40501ba831a30a7fd3e8529b20d1305d0454aa",
+   "sha256": "0khpvi23jbgs2rbwjawl56a219z8r3i44s4zq10an91r0q8d8n4l"
   }
  },
  {
@@ -14350,8 +14387,8 @@
     "company",
     "prescient"
    ],
-   "commit": "2af94ce194f9b8d7087f7b49ecd986083f7eb753",
-   "sha256": "19wwnl72gh4ar2q6gcp6k6n4gdvamdjj6lgc0n4mk7j1qrylp3hf"
+   "commit": "42adc802d3ba6c747bed7ea1f6e3ffbbdfc7192d",
+   "sha256": "0v12707jwd2ynk8gp3shgarl6yp3ynal7d4jzds6l2lknr6wi50w"
   },
   "stable": {
    "version": [
@@ -14747,8 +14784,8 @@
   "repo": "TommyX12/company-tabnine",
   "unstable": {
    "version": [
-    20201101,
-    1948
+    20210111,
+    347
    ],
    "deps": [
     "cl-lib",
@@ -14757,8 +14794,8 @@
     "s",
     "unicode-escape"
    ],
-   "commit": "da18b5e1f01facea1e9588f067ec79dc36e475fc",
-   "sha256": "0qaq5k5c6nnnk7rhi2n51nj4jgnrjf843p8qafcqbz120ynih1w1"
+   "commit": "a6edb64cd1087f0453d08a72c3c0169cebcd9f4c",
+   "sha256": "069zzs80zwxhhnwnvybyvhd0qrwdd60r7ihffn5bmngmxf5nmi8i"
   }
  },
  {
@@ -15263,11 +15300,11 @@
   "repo": "minad/consult",
   "unstable": {
    "version": [
-    20201231,
-    1259
+    20210113,
+    1
    ],
-   "commit": "815360376ba93e731ff715520a79fdbf2424a0f1",
-   "sha256": "0djnhrf2radvxfbdx3wimrsrhdkqqrhnyr0jnfasw1jyr832s64x"
+   "commit": "58be54e07f1d4e08769af77df7b51c8536891b53",
+   "sha256": "1z4478yrpa44kv584d17kicpp8as2jhxhrdrhxmn4xxwcrygl2hi"
   }
  },
  {
@@ -15278,15 +15315,15 @@
   "repo": "minad/consult",
   "unstable": {
    "version": [
-    20201226,
-    12
+    20210112,
+    1845
    ],
    "deps": [
     "consult",
     "flycheck"
    ],
-   "commit": "815360376ba93e731ff715520a79fdbf2424a0f1",
-   "sha256": "0djnhrf2radvxfbdx3wimrsrhdkqqrhnyr0jnfasw1jyr832s64x"
+   "commit": "58be54e07f1d4e08769af77df7b51c8536891b53",
+   "sha256": "1z4478yrpa44kv584d17kicpp8as2jhxhrdrhxmn4xxwcrygl2hi"
   }
  },
  {
@@ -15297,15 +15334,15 @@
   "repo": "minad/consult",
   "unstable": {
    "version": [
-    20201230,
-    942
+    20210112,
+    1916
    ],
    "deps": [
     "consult",
     "selectrum"
    ],
-   "commit": "815360376ba93e731ff715520a79fdbf2424a0f1",
-   "sha256": "0djnhrf2radvxfbdx3wimrsrhdkqqrhnyr0jnfasw1jyr832s64x"
+   "commit": "58be54e07f1d4e08769af77df7b51c8536891b53",
+   "sha256": "1z4478yrpa44kv584d17kicpp8as2jhxhrdrhxmn4xxwcrygl2hi"
   }
  },
  {
@@ -15621,14 +15658,14 @@
   "repo": "abo-abo/swiper",
   "unstable": {
    "version": [
-    20201227,
-    1327
+    20210109,
+    1641
    ],
    "deps": [
     "swiper"
    ],
-   "commit": "d2891aab7b816aebf21ebd01ce33933a6ac6244f",
-   "sha256": "12bm5w073mgpj7kvk6596fnw8809nl6vkv288l7vvzx7iimaqzpl"
+   "commit": "8f2abd397dba7205806cfa1615624adc8cd5145f",
+   "sha256": "0x3yy8q9ixs4zn7slhm7rskcvlsa8fdd2pbc075rx7chqzv6vc58"
   },
   "stable": {
    "version": [
@@ -15643,6 +15680,25 @@
    "sha256": "0ghcwrg8a6r5q6fw2x8s08cwlmnz2d8qjhisnjwbnc2l4cgqpd9p"
   }
  },
+ {
+  "ename": "counsel-ag-popup",
+  "commit": "746d624efbf305a07c1eb68990b8bfb249e212fc",
+  "sha256": "148szhlv9pflf7zhc0ljmbsm32k7z8x03r0jqyypp6gfjbhf3l5w",
+  "fetcher": "github",
+  "repo": "gexplorer/counsel-ag-popup",
+  "unstable": {
+   "version": [
+    20210112,
+    1320
+   ],
+   "deps": [
+    "counsel",
+    "transient"
+   ],
+   "commit": "b7179875a2185b7ed2460c71a786413be94bb6f6",
+   "sha256": "1fmsvznxglx97mwf6x51pnbg2flvivrbb5w2qpp72dlsfhgsa5jp"
+  }
+ },
  {
   "ename": "counsel-bbdb",
   "commit": "0ed9bcdb1f25a6dd743c1dac2bb6cda73a5a5dc2",
@@ -16660,11 +16716,11 @@
   "repo": "emacs-csharp/csharp-mode",
   "unstable": {
    "version": [
-    20201231,
-    1103
+    20210112,
+    1407
    ],
-   "commit": "74644d4534beae372f7f05b2464a201383588f59",
-   "sha256": "0k1zm83w6d6dw2w68d8frpcadacsrar09vv996xrax68i16ggcp5"
+   "commit": "1de65568b3b98d2a1009df35760149ba571fc694",
+   "sha256": "0kbcdk9wr4bv8z0jdfglnzh24k08d4mgkh2qwsvna9wdbi2bpqds"
   },
   "stable": {
    "version": [
@@ -17230,11 +17286,11 @@
   "repo": "mrkkrp/cyphejor",
   "unstable": {
    "version": [
-    20190713,
-    1339
+    20210111,
+    841
    ],
-   "commit": "763531d077d02a4a45c58332b8a8b8300c090678",
-   "sha256": "0q0wjybmasrv04r09linnb3n1m7g7qylaynzmmsdrk59fwzda3c2"
+   "commit": "037c0f2d0cd0e23acd2aacb621d7694080f5eef6",
+   "sha256": "16jca2abc66vcf92js5m5489np7a4ymb27i78rkqwsrwcniz178j"
   },
   "stable": {
    "version": [
@@ -17272,8 +17328,8 @@
     20190111,
     2150
    ],
-   "commit": "e6f92c1753fd8b07c5beb040fb8be1c4a8b0591c",
-   "sha256": "1cbq2sigqvqrpllli2qlasm5j96ssx96smjr3pj51i6ndi81gp04"
+   "commit": "320fa6d73811a3fc240b7ec6494bb13c74bcbbed",
+   "sha256": "1b86f7b5wqc3smkscs56012ikxsm0svyg0i0q5ahk57drkaaqll0"
   },
   "stable": {
    "version": [
@@ -17439,8 +17495,8 @@
   "repo": "jyp/dante",
   "unstable": {
    "version": [
-    20200921,
-    723
+    20210101,
+    907
    ],
    "deps": [
     "company",
@@ -17451,8 +17507,8 @@
     "lcr",
     "s"
    ],
-   "commit": "e2acbf6dd37818cbf479c9c3503d8a59192e34af",
-   "sha256": "18w9ifykrcxxjn9pwp3xfyxvx54c0icwsv0n12xfjghfdkph21qq"
+   "commit": "7b32bf21d5b9f7232c4b5c3760abf306e9ed9a0c",
+   "sha256": "1if4p6ikj7dry2c0xyli4m02f6xabriddm25xp4nksm8mj9cjgby"
   },
   "stable": {
    "version": [
@@ -17493,8 +17549,8 @@
     "posframe",
     "s"
    ],
-   "commit": "041db8eb7f0ceb9477ffff1730b5940814001158",
-   "sha256": "0cjr2dhqh8k76il9iiajszr7vra1phhksf0zw946chg7sa12chh1"
+   "commit": "612388d0b85e77972a9c28391bac6224a63408c7",
+   "sha256": "1z1vimfwjb5bfqdijh38cii222sw07l2mgbw4bwhwp93kasczw9a"
   },
   "stable": {
    "version": [
@@ -17747,11 +17803,11 @@
   "repo": "magnars/dash.el",
   "unstable": {
    "version": [
-    20201230,
-    348
+    20210111,
+    1247
    ],
-   "commit": "e47ecb822f6bb10c196ca00030b0e6f5e176495e",
-   "sha256": "0p6qj7ambff7r7s8kab2rrl0mlgjz46k1f98x5msn6ajl3zdv9n6"
+   "commit": "7a9c9378772b687a452966ce4745c54afb19a2fc",
+   "sha256": "14qj4zvbxqab6q2zbl46nvx5gyd897qxk6xapjxydfy6gsnan0y0"
   },
   "stable": {
    "version": [
@@ -17820,14 +17876,14 @@
   "repo": "magnars/dash.el",
   "unstable": {
    "version": [
-    20201215,
-    40
+    20210103,
+    1524
    ],
    "deps": [
     "dash"
    ],
-   "commit": "e47ecb822f6bb10c196ca00030b0e6f5e176495e",
-   "sha256": "0p6qj7ambff7r7s8kab2rrl0mlgjz46k1f98x5msn6ajl3zdv9n6"
+   "commit": "7a9c9378772b687a452966ce4745c54afb19a2fc",
+   "sha256": "14qj4zvbxqab6q2zbl46nvx5gyd897qxk6xapjxydfy6gsnan0y0"
   },
   "stable": {
    "version": [
@@ -17850,14 +17906,14 @@
   "repo": "emacs-dashboard/emacs-dashboard",
   "unstable": {
    "version": [
-    20201229,
-    426
+    20210104,
+    1605
    ],
    "deps": [
     "page-break-lines"
    ],
-   "commit": "c4283b7be41d5c047dfea4e3e8ca4d03c8f63c12",
-   "sha256": "0w44lf194smcm8ppgl2nsji246sg8n12mm0jaiqrjnk7rcirivbn"
+   "commit": "2b1ef13392be2f07d2a52636edf578b89512d501",
+   "sha256": "0lkx03y592jhac0s4d3vn5iqqsymqqwv7zzx5z0rpcyc46ym370r"
   },
   "stable": {
    "version": [
@@ -17893,36 +17949,36 @@
  },
  {
   "ename": "dashboard-ls",
-  "commit": "656977197e0030525c52b14de8f6e1faa042daeb",
-  "sha256": "10dsdzps7kh3v5p5grdjwf2xjr7rvaiqp57fg9vh4pficvhylqaa",
+  "commit": "c011899d671f33ce6f303693a11c4f37e4c90fe7",
+  "sha256": "19hps917cys5bvplr9l4zzphhq6k9mpi1c4yjgslygx3svrfsxcf",
   "fetcher": "github",
-  "repo": "jcs-elpa/dashboard-ls",
+  "repo": "emacs-dashboard/dashboard-ls",
   "unstable": {
    "version": [
-    20201207,
-    1616
+    20210108,
+    1857
    ],
    "deps": [
     "dashboard",
     "f",
     "s"
    ],
-   "commit": "c97ea0b454ea78e55155fd4c52abc60753496cd8",
-   "sha256": "1dkgccj4ac2mis930qwsncjcygx729pgs0v00hpm23mnhc6mxx9b"
+   "commit": "91b3c79aa3af3842f1477825f967370414dc77b2",
+   "sha256": "0q456m64wkbwxc99bwr8b3n7z2f2qkrbcdij0kji35rg89rxbgph"
   },
   "stable": {
    "version": [
     0,
     2,
-    1
+    2
    ],
    "deps": [
     "dashboard",
     "f",
     "s"
    ],
-   "commit": "c97ea0b454ea78e55155fd4c52abc60753496cd8",
-   "sha256": "1dkgccj4ac2mis930qwsncjcygx729pgs0v00hpm23mnhc6mxx9b"
+   "commit": "86ad7ca7b09e98524de6c64e1fd63f61d41f9177",
+   "sha256": "052072jk22dz141wsr6wg3wfnvwfaikalhmqc7mpp15iwwg1ppa4"
   }
  },
  {
@@ -18190,15 +18246,15 @@
   "repo": "skk-dev/ddskk",
   "unstable": {
    "version": [
-    20200906,
-    233
+    20210112,
+    2013
    ],
    "deps": [
     "ccc",
     "cdb"
    ],
-   "commit": "a66a7b16f13533afdd03e21eebcdd6309e469a13",
-   "sha256": "1x5qrzzsn977hyi8xnc37jrsq7adwg2jd1ln3vapfxr05pgiijk7"
+   "commit": "1cd0f65e4e116aaa1dddce98e95ce79911ff85ac",
+   "sha256": "1w9k8gadkm0l39j8i9n5c3zwsgv1rqi9q3gpx050wn5mv33aryak"
   }
  },
  {
@@ -18524,11 +18580,11 @@
   "repo": "abo-abo/define-word",
   "unstable": {
    "version": [
-    20200824,
-    1120
+    20210103,
+    1812
    ],
-   "commit": "3af6825c5f3bf4f6176a3f5b2e499616c65e2fe0",
-   "sha256": "1l418w5lhlyh62557ffrsisv7ips0ql7bpcxc32msc51dlh7ilhh"
+   "commit": "6e4a427503aef096484f88332962c346cdd10847",
+   "sha256": "1mpsc9cfdl5lzn2yzn63gxvshjl3m2aiwsv12g3qvya2a1xskjj8"
   },
   "stable": {
    "version": [
@@ -18581,11 +18637,11 @@
   "repo": "jrblevin/deft",
   "unstable": {
    "version": [
-    20200515,
-    1513
+    20210101,
+    1519
    ],
-   "commit": "fca9ea05ef4fdac825e2ad3921baa7042f6b82c8",
-   "sha256": "0h5znwc4sa92l2472204yn60z30ysvkr9hphjga7kn4j4jgvqak1"
+   "commit": "c4af44827f4257e7619e63abfd22094a29a9ab52",
+   "sha256": "0xphl5r8q884ml6clrfrzaiqznfrrpsvysakigjqpgazic5d60g2"
   },
   "stable": {
    "version": [
@@ -19052,14 +19108,14 @@
   "repo": "dgutov/diff-hl",
   "unstable": {
    "version": [
-    20201220,
-    1006
+    20210107,
+    220
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "a0028d9d3ef28513b0b2cec145199bf088169563",
-   "sha256": "0g8gia8wbxyx37302is50i4jp863k23fpb75j4ndrv4k0pj6cr20"
+   "commit": "89aeb2fc8b24b6c4de4394f85041c5dd5fa60dad",
+   "sha256": "17mar4w5q6yxqcz9qslnz6vg666l2mmy2fhja7r071x8hj5gla0c"
   },
   "stable": {
    "version": [
@@ -19327,11 +19383,11 @@
   "repo": "gonewest818/dimmer.el",
   "unstable": {
    "version": [
-    20201203,
-    545
+    20210109,
+    1932
    ],
-   "commit": "360e413f06d0da968af7cbb2a25d97a24765818f",
-   "sha256": "0fbr5s8zf5na8zsm5vq2ahkyr37azslnssa102mhkf67077lpy4n"
+   "commit": "8559fb73a2c96755cb30f560be82191164014b43",
+   "sha256": "0jb5ki27yvzli3yybglhcnkhzpjxv15zy646yaafszq232j1ylnk"
   },
   "stable": {
    "version": [
@@ -19455,8 +19511,8 @@
     "dash",
     "dired-hacks-utils"
    ],
-   "commit": "d6d4d1930969bbc22fd0551d5195887bf92cab3e",
-   "sha256": "0nhd2f6ybdcb4nb6klallvjfdfkfn1vp2j29zi1d7spi7ksv6l4f"
+   "commit": "d1a2bda6aa8f890cb367297ed93aee6d3b5ba388",
+   "sha256": "12m81a9kjhs4cyq3lym0vp5nx6z3sfnypyzrnia76x6rjvixjf6y"
   }
  },
  {
@@ -19467,16 +19523,16 @@
   "repo": "Fuco1/dired-hacks",
   "unstable": {
    "version": [
-    20190515,
-    1210
+    20210110,
+    1714
    ],
    "deps": [
     "dash",
     "dired-hacks-utils",
     "f"
    ],
-   "commit": "d6d4d1930969bbc22fd0551d5195887bf92cab3e",
-   "sha256": "0nhd2f6ybdcb4nb6klallvjfdfkfn1vp2j29zi1d7spi7ksv6l4f"
+   "commit": "d1a2bda6aa8f890cb367297ed93aee6d3b5ba388",
+   "sha256": "12m81a9kjhs4cyq3lym0vp5nx6z3sfnypyzrnia76x6rjvixjf6y"
   }
  },
  {
@@ -19602,8 +19658,8 @@
     "dired-hacks-utils",
     "f"
    ],
-   "commit": "d6d4d1930969bbc22fd0551d5195887bf92cab3e",
-   "sha256": "0nhd2f6ybdcb4nb6klallvjfdfkfn1vp2j29zi1d7spi7ksv6l4f"
+   "commit": "d1a2bda6aa8f890cb367297ed93aee6d3b5ba388",
+   "sha256": "12m81a9kjhs4cyq3lym0vp5nx6z3sfnypyzrnia76x6rjvixjf6y"
   }
  },
  {
@@ -19641,8 +19697,8 @@
    "deps": [
     "dash"
    ],
-   "commit": "d6d4d1930969bbc22fd0551d5195887bf92cab3e",
-   "sha256": "0nhd2f6ybdcb4nb6klallvjfdfkfn1vp2j29zi1d7spi7ksv6l4f"
+   "commit": "d1a2bda6aa8f890cb367297ed93aee6d3b5ba388",
+   "sha256": "12m81a9kjhs4cyq3lym0vp5nx6z3sfnypyzrnia76x6rjvixjf6y"
   }
  },
  {
@@ -19792,8 +19848,8 @@
     "dash",
     "dired-hacks-utils"
    ],
-   "commit": "d6d4d1930969bbc22fd0551d5195887bf92cab3e",
-   "sha256": "0nhd2f6ybdcb4nb6klallvjfdfkfn1vp2j29zi1d7spi7ksv6l4f"
+   "commit": "d1a2bda6aa8f890cb367297ed93aee6d3b5ba388",
+   "sha256": "12m81a9kjhs4cyq3lym0vp5nx6z3sfnypyzrnia76x6rjvixjf6y"
   }
  },
  {
@@ -19811,8 +19867,8 @@
     "dash",
     "dired-hacks-utils"
    ],
-   "commit": "d6d4d1930969bbc22fd0551d5195887bf92cab3e",
-   "sha256": "0nhd2f6ybdcb4nb6klallvjfdfkfn1vp2j29zi1d7spi7ksv6l4f"
+   "commit": "d1a2bda6aa8f890cb367297ed93aee6d3b5ba388",
+   "sha256": "12m81a9kjhs4cyq3lym0vp5nx6z3sfnypyzrnia76x6rjvixjf6y"
   }
  },
  {
@@ -19889,8 +19945,8 @@
     "dash",
     "dired-hacks-utils"
    ],
-   "commit": "d6d4d1930969bbc22fd0551d5195887bf92cab3e",
-   "sha256": "0nhd2f6ybdcb4nb6klallvjfdfkfn1vp2j29zi1d7spi7ksv6l4f"
+   "commit": "d1a2bda6aa8f890cb367297ed93aee6d3b5ba388",
+   "sha256": "12m81a9kjhs4cyq3lym0vp5nx6z3sfnypyzrnia76x6rjvixjf6y"
   }
  },
  {
@@ -19908,8 +19964,8 @@
     "dash",
     "dired-hacks-utils"
    ],
-   "commit": "d6d4d1930969bbc22fd0551d5195887bf92cab3e",
-   "sha256": "0nhd2f6ybdcb4nb6klallvjfdfkfn1vp2j29zi1d7spi7ksv6l4f"
+   "commit": "d1a2bda6aa8f890cb367297ed93aee6d3b5ba388",
+   "sha256": "12m81a9kjhs4cyq3lym0vp5nx6z3sfnypyzrnia76x6rjvixjf6y"
   }
  },
  {
@@ -20004,14 +20060,14 @@
   "repo": "jojojames/dired-sidebar",
   "unstable": {
    "version": [
-    20200711,
-    2031
+    20210109,
+    1854
    ],
    "deps": [
     "dired-subtree"
    ],
-   "commit": "da77919081d9a4e73c2df63542353319381e4f89",
-   "sha256": "05h56wdl2xvc8davnx83ypg20fl7wlks97cafa4r2yf141xjc05h"
+   "commit": "18986f015c993508af0b1b4e43e11dbd7af98057",
+   "sha256": "1zla8q26sif8795n5vncwgz2j7c45bh3gnjkwqgpdg4carrw5s60"
   },
   "stable": {
    "version": [
@@ -20058,15 +20114,15 @@
   "repo": "Fuco1/dired-hacks",
   "unstable": {
    "version": [
-    20180922,
-    1615
+    20210105,
+    1127
    ],
    "deps": [
     "dash",
     "dired-hacks-utils"
    ],
-   "commit": "d6d4d1930969bbc22fd0551d5195887bf92cab3e",
-   "sha256": "0nhd2f6ybdcb4nb6klallvjfdfkfn1vp2j29zi1d7spi7ksv6l4f"
+   "commit": "d1a2bda6aa8f890cb367297ed93aee6d3b5ba388",
+   "sha256": "12m81a9kjhs4cyq3lym0vp5nx6z3sfnypyzrnia76x6rjvixjf6y"
   }
  },
  {
@@ -20124,11 +20180,11 @@
   "repo": "Boruch-Baum/emacs-diredc",
   "unstable": {
    "version": [
-    20201229,
-    2025
+    20210113,
+    1
    ],
-   "commit": "a240c7dee42dad03e0012bb7b6280194e31311ea",
-   "sha256": "19p6w6c6zrfmkbm5g2yisac8f6d8sjlba88syx5crx2cy02m8y51"
+   "commit": "887434054c2cfc521ceb990266cc7bbc12c4a72a",
+   "sha256": "16rwxv2mrn79m8hqg79kq7z6fz2l8amh17kny4y3qnsvakpi0hch"
   }
  },
  {
@@ -21105,11 +21161,11 @@
   "repo": "spotify/dockerfile-mode",
   "unstable": {
    "version": [
-    20201208,
-    1348
+    20210106,
+    235
    ],
-   "commit": "6a56c1cc1713b501040b08fdbf0c4159a4fe95f9",
-   "sha256": "0l5pj85xpywfl2sgd4rgpvlxphc9alhhwi7ls0pa8wh2nry7ri5b"
+   "commit": "58b7380189de21496235382900838aa0db2dcf92",
+   "sha256": "1n3kis5g7m25sl68iw9jw7jkfz7jab82v37xk492d77rr9cbvjwx"
   },
   "stable": {
    "version": [
@@ -21288,16 +21344,16 @@
   "repo": "seagle0128/doom-modeline",
   "unstable": {
    "version": [
-    20201212,
-    1823
+    20210107,
+    1407
    ],
    "deps": [
     "all-the-icons",
     "dash",
     "shrink-path"
    ],
-   "commit": "af5f61888e7eb0aa521d2d29b42221302b717915",
-   "sha256": "1d1ad9c321ni6hsvcrc6rhd1vbxd0dhfgvz52cna91alg9nhxwmm"
+   "commit": "4956606a5455a3968ca10cbdb8de3889e6bd1d85",
+   "sha256": "1agv0jdfqvyw227mr3c4wnpjby48ccggfjglbidnfl7knd9i982d"
   },
   "stable": {
    "version": [
@@ -21322,14 +21378,14 @@
   "repo": "hlissner/emacs-doom-themes",
   "unstable": {
    "version": [
-    20201220,
-    836
+    20210112,
+    2045
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "3761dfce75144e49789b6576e187acd82e2731ee",
-   "sha256": "0a0lz9kkaaxj2r8xkcgyczz9pxq5hb4kd8mivqxmcj9572xs6v1r"
+   "commit": "58b57ff4d65a94635d901763bb3ff0e956851ba4",
+   "sha256": "09z5myr8c5rlj81f980zdmn1m9ric0ndnh7pyzz7k0swqq02w79c"
   },
   "stable": {
    "version": [
@@ -21777,6 +21833,21 @@
    "sha256": "1bv4ivv9j5r0ax4vay1kmwv753y44qj6qprr38yh7ky0fpsml34c"
   }
  },
+ {
+  "ename": "dtb-mode",
+  "commit": "0c33d49a8d79ee60571775fc224453a351b0ff48",
+  "sha256": "0s8jwmg2kafg31scl04swbx56dnxr2y3j56g95a4k4ffnb0q28n3",
+  "fetcher": "github",
+  "repo": "schspa/dtb-mode",
+  "unstable": {
+   "version": [
+    20210105,
+    1132
+   ],
+   "commit": "7f66de945a0be2be5a26b4619cae097288fb55cd",
+   "sha256": "1ljmjc0a0ich5wixqq8v0k7gh51va9smq5a340c23zfbia17mmw5"
+  }
+ },
  {
   "ename": "dtk",
   "commit": "39333468fb6e9493deb86511f0032610a412ec8a",
@@ -21794,8 +21865,8 @@
     "s",
     "seq"
    ],
-   "commit": "282ad6f8eb21b5812521bd9e31d2323b8b9bd9cb",
-   "sha256": "0yy1jfdh3k0fj7mrl66g6ljp6q77b9xh4xywi80021a15vv1va57"
+   "commit": "86d1558711cc6e843a1a5470113ff9cb1ad608d8",
+   "sha256": "03k96gr7hxw76dpykbzjfvrpkl2m1ifm4y0jc9skf2p448fd1ssw"
   }
  },
  {
@@ -21956,8 +22027,8 @@
     20191016,
     1241
    ],
-   "commit": "133a6fedc217d9b66329cc8fce45ab0edddef538",
-   "sha256": "0ixmj378dvi2dh2vy6c47v0zqjkfyr7n5gzcyaplrxsydfwzr2j2"
+   "commit": "4d53aad7f8b91ec09a7c1691eb5392fa3d077a26",
+   "sha256": "1ija6kzzfvvx3vvjc7caa9ixf78g5nxb6g9g65y32m8zqdnclh0h"
   },
   "stable": {
    "version": [
@@ -22628,14 +22699,14 @@
   "repo": "joostkremers/ebib",
   "unstable": {
    "version": [
-    20201223,
-    2217
+    20210110,
+    1450
    ],
    "deps": [
     "parsebib"
    ],
-   "commit": "f4a36bd7629dd67ec5fdfdf4ea4d087d8e8c986d",
-   "sha256": "0qsl4qyscd29jkbnkp2acy3ww7lrmhfb60nbpcf03hq8mi3n51rp"
+   "commit": "a0c1cd12f2a635c89f4ecad1f3ec5701a78ebd00",
+   "sha256": "03np9b9xkd2h7c6il2a6vvlpcm80vnaf16ryark9cv9wraa5q4d1"
   },
   "stable": {
    "version": [
@@ -23063,16 +23134,16 @@
     20181016,
     1125
    ],
-   "commit": "638c0d92ce7030e799c46aa712bbb3034c342e9c",
-   "sha256": "1qraxzw37jmzssyz2kcnnhh0l90d3fgw0rimx783ppn1h06844z4"
+   "commit": "1632acab5624637031326bd902e2ad7ccb6b4c90",
+   "sha256": "0m7gj224sqxjjw5sxky92fnrxg9jy4nf33kwf0aqxnfhqlgh545k"
   },
   "stable": {
    "version": [
     1,
-    15
+    16
    ],
-   "commit": "4e959de2f78268b348d2eaac4e43c846792d345f",
-   "sha256": "0xxby3ghs38i1l7kag12rnzlzcg9297pm8k6kqq3aqzsg9d2950y"
+   "commit": "1632acab5624637031326bd902e2ad7ccb6b4c90",
+   "sha256": "0m7gj224sqxjjw5sxky92fnrxg9jy4nf33kwf0aqxnfhqlgh545k"
   }
  },
  {
@@ -23101,14 +23172,14 @@
   "repo": "editorconfig/editorconfig-emacs",
   "unstable": {
    "version": [
-    20201122,
-    1542
+    20210112,
+    901
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "d73333c224de783e42acd225a20330a667fe5191",
-   "sha256": "1w6ghpkhdy45aqfw01mzh90s437fx29iw3c9m4p7ish65rmxkqgk"
+   "commit": "9dd9789b77521eb9d128f9ebd4cfc7ef45072d0f",
+   "sha256": "1fi3mn16pw7iflhwsnhvdgzyghzgmv1kxdiw4ycnc7rb4q162an5"
   },
   "stable": {
    "version": [
@@ -23438,8 +23509,8 @@
     20200107,
     2333
    ],
-   "commit": "fc939c84a0ca6e8de844edfdcc0aacdfde577c66",
-   "sha256": "1r10ivaifxp4200vpmayjrnqanz9sp4bykknj5n2rsx078fsbb90"
+   "commit": "a874f97af30b59daefaf08e1b4b6846b2214d1a5",
+   "sha256": "1vqllbkiwjcq3y68cbrvh7xq4r4xsm04qh628sbc95l09gwrsk2x"
   },
   "stable": {
    "version": [
@@ -23459,8 +23530,8 @@
   "repo": "joaotavora/eglot",
   "unstable": {
    "version": [
-    20201222,
-    1735
+    20210110,
+    1646
    ],
    "deps": [
     "eldoc",
@@ -23469,8 +23540,8 @@
     "project",
     "xref"
    ],
-   "commit": "4c85df2b04e467b8ed0eca68bd202fd0e7b671f4",
-   "sha256": "1ibdxkhqjyzf3dyn0y56xjnp0aialfcbzjnmnjnwzik0m0qgw53p"
+   "commit": "9da9d69a4296f2f0509c033a0aea263002ae5f4b",
+   "sha256": "1d5wdf6hyi46csgz4anv5jbgdzp7ys780fd1563lpmi9f0vzbi26"
   },
   "stable": {
    "version": [
@@ -23589,8 +23660,8 @@
   "repo": "millejoh/emacs-ipython-notebook",
   "unstable": {
    "version": [
-    20201231,
-    101
+    20210102,
+    1351
    ],
    "deps": [
     "anaphora",
@@ -23601,8 +23672,8 @@
     "websocket",
     "with-editor"
    ],
-   "commit": "5525b345901f72652bc49e1acb77380ea05ea696",
-   "sha256": "13hl52xx2x2d1srjgs87x3y0z4jyjjskyqybx64hcggz2flsrali"
+   "commit": "917f2a0b6ca76ed9e966985ca6f19d8b57690d40",
+   "sha256": "13ifj42v3sgyf7qbd13cyydy9jprlld16n5m172m06cxnixzrqi6"
   },
   "stable": {
    "version": [
@@ -24077,8 +24148,8 @@
   "repo": "rollacaster/elcontext",
   "unstable": {
    "version": [
-    20201129,
-    1203
+    20210109,
+    1238
    ],
    "deps": [
     "f",
@@ -24087,8 +24158,8 @@
     "osx-location",
     "uuidgen"
    ],
-   "commit": "077d36928993950c01bcdb92102a3d3c18d06bac",
-   "sha256": "1hj3m3y2an0axwkk75af2bd68sqcqf4j0l8dm6392xy4yipz5cj9"
+   "commit": "2efd3dd8c5176c4f071bb048be6cb069b05d6e9e",
+   "sha256": "1xi37jpx8wj2cq6n8la1p4wmqzrwga2ixp6rllbnbhq2fpm9fjsr"
   }
  },
  {
@@ -24344,11 +24415,11 @@
   "repo": "justinbarclay/elegant-agenda-mode",
   "unstable": {
    "version": [
-    20201118,
-    558
+    20210106,
+    1753
    ],
-   "commit": "c72f42e0f551c3dd81e68262f07a96c0ec90a589",
-   "sha256": "0f8qk3vd41ffbkfqw5nks3bld0qpjrlnk9sb46wcbsyfnrs2v082"
+   "commit": "6a812d7a22d9240cf5f1f40079b20ac6a083935c",
+   "sha256": "0ashjhghwdksjwbkhhwn0mjfzpvii05kj8wkgp9b9x13ipalqih3"
   }
  },
  {
@@ -24931,8 +25002,8 @@
   "repo": "jcollard/elm-mode",
   "unstable": {
    "version": [
-    20200602,
-    500
+    20210106,
+    228
    ],
    "deps": [
     "dash",
@@ -24940,8 +25011,8 @@
     "reformatter",
     "s"
    ],
-   "commit": "363da4b47c9de1ff091a8caf95fccc34188d59a3",
-   "sha256": "0nmhf4vql0nkc4igd9mp9v77cb0rsxfawb160f9mcgkdd6ahn3xj"
+   "commit": "706ffb8779c7ace330d6e020bb046e331266586a",
+   "sha256": "1rc6qdkiv13ggjwwcgzmri16i2g5x7jwbjc7g8590rndwbg9w9lc"
   },
   "stable": {
    "version": [
@@ -25230,20 +25301,20 @@
   "repo": "redguardtoo/elpa-mirror",
   "unstable": {
    "version": [
-    20201119,
-    1306
+    20210107,
+    219
    ],
-   "commit": "c9d4f69dd0fd7a1be143ef512262d219d7c10eb6",
-   "sha256": "01gnyan4l04pvvpncpxydramd77v5dxcv8vby4k3lv731qqvp0nv"
+   "commit": "49088c9bcdd66316a133252cf657187c4064488a",
+   "sha256": "15n1gbr6h6nm856drss8d1yrc6a3x191bsikhw64zkf7bdlqnxaw"
   },
   "stable": {
    "version": [
     2,
     1,
-    2
+    3
    ],
-   "commit": "cdd83ff9965d8df7aaf95e5d7751d2feabbd5493",
-   "sha256": "0i7ayq9v06l0raw8fw557k159rids9avabbj79yzf6p0daq93xvk"
+   "commit": "49088c9bcdd66316a133252cf657187c4064488a",
+   "sha256": "15n1gbr6h6nm856drss8d1yrc6a3x191bsikhw64zkf7bdlqnxaw"
   }
  },
  {
@@ -25536,8 +25607,8 @@
     "dash",
     "elscreen"
    ],
-   "commit": "6ad77f972bde05e4e3d44f0d33b68ac41655e5f1",
-   "sha256": "0az5csc243p48g7mbx5yv16kg3171ykqy1zyw9wi3dwv07gqhyyb"
+   "commit": "5d7a740e47a56365413d75f4f0553de74f5ca198",
+   "sha256": "1ypk6jj99pb41mi2cwz7jkrzy15mpd3ir176x52riix6737wmgcm"
   },
   "stable": {
    "version": [
@@ -25903,17 +25974,17 @@
  },
  {
   "ename": "embark",
-  "commit": "d5174ca91e266dbb9467c962e269ff411bbbfa90",
-  "sha256": "1dps8p4qrzw2az9ccsgjmz0fwqqgj08qcw1f99n5absb3xmyrnf7",
+  "commit": "a33cbf1d5cb58d2bb7dc535391bb1e1b0e718261",
+  "sha256": "1pwcgxgmf1pzq76gi4nhb3pq93v0bv48qnn0djdsxkk1snh3v5ni",
   "fetcher": "github",
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20201231,
-    910
+    20210112,
+    2324
    ],
-   "commit": "e9aa0d7a941c1fc31cfd9112f2446701201aceed",
-   "sha256": "0mac0cawis29lywhrvryaafks0fprc5bx6rwl05kx9ziia0640bk"
+   "commit": "2e879c2e28e4fe38677a9c2d9ee13f9c7071ef53",
+   "sha256": "19p10qzcr65n3mvmbnincq86dpyda7b3rb70cf04szpbki7did9g"
   },
   "stable": {
    "version": [
@@ -25924,6 +25995,25 @@
    "sha256": "0b1p3pmdy21bix3fh57c2kb5mp0bmrwdc5q9vfdb9pni9sxw3n6v"
   }
  },
+ {
+  "ename": "embark-consult",
+  "commit": "91a9088e0d00483874a6dff4526cdeb6d3f7dba5",
+  "sha256": "0br3hmr4r3jrkla45byyvxrpv0gxv5lwkk4chiqr1k8j3fbkhwqx",
+  "fetcher": "github",
+  "repo": "oantolin/embark",
+  "unstable": {
+   "version": [
+    20210113,
+    6
+   ],
+   "deps": [
+    "consult",
+    "embark"
+   ],
+   "commit": "2e879c2e28e4fe38677a9c2d9ee13f9c7071ef53",
+   "sha256": "19p10qzcr65n3mvmbnincq86dpyda7b3rb70cf04szpbki7did9g"
+  }
+ },
  {
   "ename": "ember-mode",
   "commit": "9ac1eef4ad87b1b6b6d8e63d340ba03dc013425b",
@@ -26076,15 +26166,15 @@
   "url": "https://git.savannah.gnu.org/git/emms.git",
   "unstable": {
    "version": [
-    20201230,
-    2142
+    20210112,
+    2108
    ],
    "deps": [
     "cl-lib",
     "seq"
    ],
-   "commit": "a2738fe1a9013f641eeba31300e828e88b468b14",
-   "sha256": "0r2krmrhmwqcw3sdmy7z9rw4l222ja4jz8an8av11qjhpacr8v98"
+   "commit": "d0142e771a4e9bd0d14f01ff020960759039e4d6",
+   "sha256": "07pv0pbgpmdlh8pzyni6h4bdajydxi7fdphrliq54pq1y9dx9zpn"
   },
   "stable": {
    "version": [
@@ -26407,15 +26497,15 @@
   "repo": "iqbalansari/emacs-emojify",
   "unstable": {
    "version": [
-    20201130,
-    1116
+    20210108,
+    1111
    ],
    "deps": [
     "ht",
     "seq"
    ],
-   "commit": "4b96f37f315182f95d4ea9ff33a9b5af9f1b1620",
-   "sha256": "0xk8yv3icb7cik6qgc8c7v657zyyclbpgyra2djagwj5fnn3266n"
+   "commit": "cfa00865388809363df3f884b4dd554a5d44f835",
+   "sha256": "0dw0wkirphwk7iv61b9z5qbg850nnyrivi6d2a80al1nmxkla2sg"
   },
   "stable": {
    "version": [
@@ -26471,8 +26561,8 @@
   "repo": "Wilfred/emacs-refactor",
   "unstable": {
    "version": [
-    20200420,
-    721
+    20210110,
+    1928
    ],
    "deps": [
     "cl-lib",
@@ -26485,8 +26575,8 @@
     "projectile",
     "s"
    ],
-   "commit": "a8f6ab823453decf43f0764d02e554d05009a631",
-   "sha256": "0d1qd9jzmh0vg1in6q1xjlwq85sgds5lfvyg2wi6z8ci5a7m3ahs"
+   "commit": "d0540df81c1b5f9f75f69ff92331bbf4b16f2e2c",
+   "sha256": "1py0140pvi8vyy3digjsz3clp98md05mik8w2xnjb47mb4af39jb"
   },
   "stable": {
    "version": [
@@ -26665,14 +26755,14 @@
   "repo": "purcell/envrc",
   "unstable": {
    "version": [
-    20201114,
-    240
+    20210106,
+    2359
    ],
    "deps": [
     "seq"
    ],
-   "commit": "18caf5154f61d7f78cd4719d999e0fa6ef52345f",
-   "sha256": "09ww340nnnsqxkxr68rnd2h9lyi4sdngry30d57ps4g1p3phdfxd"
+   "commit": "d1b991f19a4c4781e73bbc3badd368727fae942c",
+   "sha256": "0ssf9i6iym2rb530k2w5aj392qa73i6p5y0vwrs5qhkv9lagqq7p"
   },
   "stable": {
    "version": [
@@ -26780,14 +26870,14 @@
   "repo": "emacscollective/epkg",
   "unstable": {
    "version": [
-    20201219,
-    1947
+    20210105,
+    1456
    ],
    "deps": [
     "closql"
    ],
-   "commit": "f721e3801cf92ea4265d645ac077365dc5c49d41",
-   "sha256": "167ghzv772i0x8ndldgsagpqkkr768dcm83ajagkppaw7rgkvg0r"
+   "commit": "94c8389a8b660a68ae7e5458583b06b30ba0edb9",
+   "sha256": "0r2lvcrs34ixk5xx81b20m0s8x795l7plmry394lgh28gwr437jj"
   },
   "stable": {
    "version": [
@@ -27421,8 +27511,8 @@
     20200914,
     644
    ],
-   "commit": "c71681368fdedcc83a136b4dc7b01e08b8a938ba",
-   "sha256": "1i9xp35vrksmalrr0y0ybsrb9qxxwyzgxhxz297488czxw8cfvz0"
+   "commit": "c5400349d7d9cb1e54af19bdb2046b52ecada5bc",
+   "sha256": "02kma8f6v6vxzbfzd2limwabp8a5hzjyg9kfabgp1j0dwvsl64pf"
   },
   "stable": {
    "version": [
@@ -27446,8 +27536,8 @@
     20201215,
     830
    ],
-   "commit": "e0e9d8bad472fa94f4919e6db798e45913dc9eec",
-   "sha256": "0pbj8hafvzg5ydrhf6q3knir5gv265x815amx4vrz0y740w1pzab"
+   "commit": "9072e6f7135d9c38e12cfca742e3312b572a2330",
+   "sha256": "1qr0sz0yd5zgzh0gyx238s8rs1j7fcl6dbx9kcqfv9awbsgjil7k"
   },
   "stable": {
    "version": [
@@ -28293,11 +28383,11 @@
   "repo": "emacs-ess/ESS",
   "unstable": {
    "version": [
-    20201230,
-    1711
+    20210109,
+    1455
    ],
-   "commit": "161db4922680b3d3e21acb858b4b1ef38a6b0b1d",
-   "sha256": "0q055pw86jqpfr8lkn0f7rlrdx928i1iq1xcycin16lc52fhsjw6"
+   "commit": "a9e9367976658391126c907b6a5dfc8ad3033ebd",
+   "sha256": "076aizfh62z85wdqpiir75jc5qvl9n66mhdvfkjaqzlzlisrhqax"
   },
   "stable": {
    "version": [
@@ -28538,6 +28628,24 @@
    "sha256": "16jn404vfmsvm12wrf8iczqlgdf2iycbxrvalvzxnm2gr5dfzp7z"
   }
  },
+ {
+  "ename": "eta",
+  "commit": "6566b2cf5be53047db6d076d47f29932ba589d09",
+  "sha256": "06xfkcnjq5w56vbxaq23lqhw2fl2gx2b0wj8ddvii3q3c432y4hq",
+  "fetcher": "github",
+  "repo": "zcaudate/eta",
+  "unstable": {
+   "version": [
+    20210103,
+    645
+   ],
+   "deps": [
+    "ht"
+   ],
+   "commit": "850c3aff1d7999348aea30530e722e561b672f9c",
+   "sha256": "1ridnn2b1sp8rp3z9x3igavaq40d66chq25lhfimb6yw84544l0b"
+  }
+ },
  {
   "ename": "etable",
   "commit": "afee0fed80f4fa444116b12653c034d760f5f1fb",
@@ -28857,15 +28965,15 @@
   "repo": "emacs-evil/evil",
   "unstable": {
    "version": [
-    20201107,
-    1830
+    20210109,
+    807
    ],
    "deps": [
     "cl-lib",
     "goto-chg"
    ],
-   "commit": "d6cf6680ec52733ea78dc530ed75fadc5171c758",
-   "sha256": "14rl6jx7cj336raxbksh3r2cplyifz8dghdhqvf7h1ng10sd9j6b"
+   "commit": "cc9d6886b418389752a0591b9fcb270e83234cf9",
+   "sha256": "14nin675kb2q7fchawj5f2r7bdga9cxp7jbhmaa8vac03zs6xb4x"
   },
   "stable": {
    "version": [
@@ -29059,15 +29167,15 @@
   "repo": "emacs-evil/evil-collection",
   "unstable": {
    "version": [
-    20201227,
-    1057
+    20210112,
+    956
    ],
    "deps": [
     "annalist",
     "evil"
    ],
-   "commit": "16e14ea9c58aa1224c09d02e40ad3edde72c820a",
-   "sha256": "1k4lk23yzs0qz6fds5d6brabsh6k9dma4jr4adxhpm4i20b0sv8j"
+   "commit": "8b1bcd7e49c3fb4ae047d65e22e652a2fb65fa3a",
+   "sha256": "1jymnkaby6860llr8d2vcyncr073pa12idgskzcvvf8ajxdi8gnl"
   },
   "stable": {
    "version": [
@@ -29657,14 +29765,14 @@
   "repo": "redguardtoo/evil-matchit",
   "unstable": {
    "version": [
-    20201216,
-    114
+    20210110,
+    1011
    ],
    "deps": [
     "evil"
    ],
-   "commit": "0fd65c463b991e81c6775147385badfafade52e7",
-   "sha256": "1l572lq6ys9v7yl51p7j3ryas2738imk2hdcbw6sf62q6yvcv1ih"
+   "commit": "9cdaddd55d28b50d1319baee8038972796e8b178",
+   "sha256": "15j6li3fnj4q6l54c6r31ng3hrcb703c06c3wk5w4spc4nsgzfvc"
   },
   "stable": {
    "version": [
@@ -30414,8 +30522,8 @@
    "deps": [
     "evil"
    ],
-   "commit": "d6cf6680ec52733ea78dc530ed75fadc5171c758",
-   "sha256": "14rl6jx7cj336raxbksh3r2cplyifz8dghdhqvf7h1ng10sd9j6b"
+   "commit": "cc9d6886b418389752a0591b9fcb270e83234cf9",
+   "sha256": "14nin675kb2q7fchawj5f2r7bdga9cxp7jbhmaa8vac03zs6xb4x"
   },
   "stable": {
    "version": [
@@ -31492,8 +31600,8 @@
     20200327,
     1810
    ],
-   "commit": "7a585de01b6fee081eaa167b09d7e12d02cf4149",
-   "sha256": "11v8rbaiaihpky1m7azbflz77mwg76nbg8hsgybs86wyjk5797dv"
+   "commit": "d7e517f8e626035df3b63ec6fc07b85d48a996c5",
+   "sha256": "1br74wkzvq51wqhimsf0c7pzvfpcb80hb47dqjahh938y7x0fkdc"
   },
   "stable": {
    "version": [
@@ -31685,19 +31793,19 @@
   "repo": "WJCFerguson/emacs-faff-theme",
   "unstable": {
    "version": [
-    20201227,
-    2240
+    20210108,
+    1527
    ],
-   "commit": "37f396ec57c28249af3fb10d84231afb44581df8",
-   "sha256": "1jlm81s8rximvbh95sk0xazp57skfgs6382gkw0yqw63ikc5x60c"
+   "commit": "e475a0805cd9f4bb0f7397e4d37b868f42d96c00",
+   "sha256": "1djgrjnqapxjpnjly3mk9xna27fgl53rj257slz2dm3svhyghk2n"
   },
   "stable": {
    "version": [
     2,
-    15
+    16
    ],
-   "commit": "37f396ec57c28249af3fb10d84231afb44581df8",
-   "sha256": "1jlm81s8rximvbh95sk0xazp57skfgs6382gkw0yqw63ikc5x60c"
+   "commit": "e475a0805cd9f4bb0f7397e4d37b868f42d96c00",
+   "sha256": "1djgrjnqapxjpnjly3mk9xna27fgl53rj257slz2dm3svhyghk2n"
   }
  },
  {
@@ -31846,11 +31954,11 @@
   "url": "https://framagit.org/steckerhalter/emacs-fasd.git",
   "unstable": {
    "version": [
-    20201226,
-    923
+    20210104,
+    738
    ],
-   "commit": "c4c04873fd0c8e916186f38a75cd4ab7f8b7ad59",
-   "sha256": "1vh5aaljjal62jv3pdl64jkzwszv1hxk7f3lrm873lr84785pc41"
+   "commit": "c1d92553f33ebb018135c698db1a6d7f86731a26",
+   "sha256": "16if5pp2y5nxp37gl29l206dmika75fs2znfpks98iv9zwxpps2w"
   }
  },
  {
@@ -32459,26 +32567,20 @@
   "repo": "technomancy/find-file-in-project",
   "unstable": {
    "version": [
-    20201217,
-    527
-   ],
-   "deps": [
-    "ivy"
+    20210112,
+    532
    ],
-   "commit": "f2f537476bb3579dcdf0587dfd2bac034cc5e719",
-   "sha256": "1zdc73w3649xrm902ah8vr2x8xbk17cacpspif3hrbabqpaihvh9"
+   "commit": "c4c7ec595c54c3006299717b1fd83e357864b2d5",
+   "sha256": "0mhp70h7n6h5s4dls5pslp45xxlrg6bbs7hkpbl3p1jhxx414fwr"
   },
   "stable": {
    "version": [
-    5,
-    7,
-    13
-   ],
-   "deps": [
-    "ivy"
+    6,
+    0,
+    0
    ],
-   "commit": "c4dee37e0454cc169330c251a06e892e4a24f45a",
-   "sha256": "1yn4hjhaa74b67kfh7n24vic6yz3w0l5w7spchh2lbyr7s8mz90x"
+   "commit": "7cc9c05d05da5139e8361b72ca83ca30f44fae7d",
+   "sha256": "1iagywiihwv96y9p811xlx4cmbsj8h76niymprv1vm4fj6cmihr6"
   }
  },
  {
@@ -32791,11 +32893,11 @@
   "repo": "marcowahl/fit-text-scale",
   "unstable": {
    "version": [
-    20200701,
-    2239
+    20210112,
+    2246
    ],
-   "commit": "a87341d4fb2077076eb83af0fb510112900aaebe",
-   "sha256": "1ayswmb99mimsg6b05nnvm15yg8w2512sv1mjk1nbifz627vgq2x"
+   "commit": "3f93650a8e8899114ea48048b7962210f1024862",
+   "sha256": "1yjfvb2vn5pmrq5fw4sfx1lfkbnkwlc160izpvkrf9ww9xsas6al"
   },
   "stable": {
    "version": [
@@ -34363,31 +34465,31 @@
  },
  {
   "ename": "flycheck-grammalecte",
-  "commit": "ddaffa55c1b99cce9097c019efe9a236e2f5a395",
-  "sha256": "1fblc6mvj9n676ci8597as3rnwh6hmbh2hfwr92gi1dd8ibnd2pn",
+  "commit": "2e7aee5074faedef4f2b989ffe05995b2f73bfbb",
+  "sha256": "031x2yh3wdklsm169h34sg0bzpl36nfms129zj4j0z99gw1kda3z",
   "fetcher": "git",
-  "url": "https://git.deparis.io/flycheck-grammalecte/",
+  "url": "https://git.umaneti.net/flycheck-grammalecte/",
   "unstable": {
    "version": [
-    20200515,
-    1120
+    20210106,
+    1422
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "8608df3144714d79b93afcfe13400693ed763ed8",
-   "sha256": "1ibcalim4mp9676szbvrf69nhfbc8vy47anmpqi9idjvdf6bpm75"
+   "commit": "69f1f276057dadc7aaa8d1669d68ab17986e5b37",
+   "sha256": "0ih0nakal36is0dci82gx4ijrvnpz9jpw1adprfara2cf8dx4rk6"
   },
   "stable": {
    "version": [
     1,
-    2
+    3
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "8608df3144714d79b93afcfe13400693ed763ed8",
-   "sha256": "1ibcalim4mp9676szbvrf69nhfbc8vy47anmpqi9idjvdf6bpm75"
+   "commit": "69f1f276057dadc7aaa8d1669d68ab17986e5b37",
+   "sha256": "0ih0nakal36is0dci82gx4ijrvnpz9jpw1adprfara2cf8dx4rk6"
   }
  },
  {
@@ -36804,11 +36906,11 @@
   "repo": "jojojames/flymake-racket",
   "unstable": {
    "version": [
-    20180912,
-    109
+    20210105,
+    606
    ],
-   "commit": "d20fa60d66db3f7c2df0133814564ee5b36d2aba",
-   "sha256": "0fdrlzvznpqfyzy6v7rz4cj83fhdcpyhy37l7jjbb91cqqk2hjc2"
+   "commit": "3d3e5f2a9ab696670f9e52baa4dde7b84b7542df",
+   "sha256": "0p935dr74m73w2qs65a2x6chw2zrjq903vdwpmvq3pn2dk4djdf0"
   }
  },
  {
@@ -37642,8 +37744,8 @@
   "repo": "magit/forge",
   "unstable": {
    "version": [
-    20201229,
-    939
+    20210112,
+    1148
    ],
    "deps": [
     "closql",
@@ -37655,8 +37757,8 @@
     "markdown-mode",
     "transient"
    ],
-   "commit": "c4ae0f2bdd3ecd3dacb303bd7687ecb111af8c9b",
-   "sha256": "17fwrcaq61qi0067nfs266dbn193lkf47630mf6bdsi2h3d2fxr6"
+   "commit": "47be4eebfa34f87e502aad30f59907ad09552979",
+   "sha256": "0fbj6css456abzslr09vxr46xikxydjh78kmd0kqfidsp1rx6xsj"
   },
   "stable": {
    "version": [
@@ -37711,14 +37813,14 @@
   "repo": "lassik/emacs-format-all-the-code",
   "unstable": {
    "version": [
-    20201230,
-    2354
+    20210107,
+    1425
    ],
    "deps": [
     "language-id"
    ],
-   "commit": "f51cca79d89f27c65e43f4e4cae2fbec6098304b",
-   "sha256": "0ix0p3bwp2slcqp7v8lbjr9a2jp1xj3firvvssldiy0d2bfykya4"
+   "commit": "05bd6d0b4aa3d8b22291de5827da64b7be155590",
+   "sha256": "0fgc0kj9zb0f08i2mcm8ny9f8cqlk9v8185qmc6wmq1i7kaczsvr"
   },
   "stable": {
    "version": [
@@ -38380,16 +38482,15 @@
   "repo": "fsharp/emacs-fsharp-mode",
   "unstable": {
    "version": [
-    20201208,
-    1852
+    20210106,
+    1632
    ],
    "deps": [
-    "dash",
     "eglot",
     "s"
    ],
-   "commit": "848ab1578658b97844e671e4f6dbdbd0f67a52ca",
-   "sha256": "08nyxyxag86nv6cbj9kmyh28kb52h6wf2l1w5qlq9pb00d5ck7h0"
+   "commit": "e3dccd65a16a1675722b1eed7aca1a729a2fc8ed",
+   "sha256": "1wyc3lzvjl01cy18cyzq1xms4kid9iqkm31fxrv87awmzpxsvqi5"
   },
   "stable": {
    "version": [
@@ -38455,8 +38556,8 @@
    "deps": [
     "cl-lib"
    ],
-   "commit": "aa4babe4f25d218fb4f50ac7b804cbde83e5fb4c",
-   "sha256": "183kbv6i23zh8dqha4l9crzgx0p5g5vc71d2kkfcpnxh83l3dhmm"
+   "commit": "71ac38692ace9b90c27f214943e8e77542459b12",
+   "sha256": "14vcdvzn8pl15zcga925ldbvk7wl6bl6fvl9vd8gmhn6lcgl9b2b"
   },
   "stable": {
    "version": [
@@ -38790,11 +38891,11 @@
   "repo": "bling/fzf.el",
   "unstable": {
    "version": [
-    20201201,
-    1842
+    20210101,
+    1358
    ],
-   "commit": "5d776acca230d781ba7647185b730c686622f876",
-   "sha256": "0rikrpvgnj1zlcr1fgcmi5xqmhr5xsdpphnqp947jr47q70v0qxx"
+   "commit": "c84beb96b959c0a20d70dad3bb9e3bc275a5b001",
+   "sha256": "1qb49qw0lyb2v3yn4jzq8fyq45akrl4078kg2q38g3gh9n29wf52"
   },
   "stable": {
    "version": [
@@ -38954,11 +39055,11 @@
   "repo": "godotengine/emacs-gdscript-mode",
   "unstable": {
    "version": [
-    20201026,
-    1319
+    20210104,
+    1919
    ],
-   "commit": "20fc7e438170b8a2e03378956c1a501fbc49aee4",
-   "sha256": "16k4vdmip6fmz51070w2vz9dqbh1vlsiwq0a7wikmgzz7yv8micd"
+   "commit": "b53d56e467a77dfd6c26eec5b78e2241083b1408",
+   "sha256": "120yjlwf8pyrv5n0bdzxnr2lbppwgir4l8c128jq0cx3mbfamjlz"
   },
   "stable": {
    "version": [
@@ -39055,11 +39156,11 @@
   "repo": "jaor/geiser",
   "unstable": {
    "version": [
-    20201202,
-    1922
+    20210103,
+    953
    ],
-   "commit": "cd00be69b26e6fd748b183d127d8b6f4c91ba622",
-   "sha256": "0zxaayww9h3alc1h5zlpan28wgva561b4rlb8xk6s6gznpkc3gsp"
+   "commit": "c7a427edf33ab1ebdca7d3df67d740f97037a950",
+   "sha256": "0lvgmfwlmyxgbyqlw8c79q79ramws88s746nckz0qyy5fckx0ri3"
   },
   "stable": {
    "version": [
@@ -39916,16 +40017,16 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20201222,
-    1527
+    20210102,
+    1242
    ],
    "deps": [
     "dash",
     "transient",
     "with-editor"
    ],
-   "commit": "c5e11811197ef8c667a605e5d9dd8ec77247bd13",
-   "sha256": "0i4la1sncgn2hgpgd26x0igc90q4c4jkgkng8la96hjaw09qsv23"
+   "commit": "25f432551347468ce97b8b03987e59092e91f8f0",
+   "sha256": "0vxsh75xynpfkfvmyyz8x3rppbwr9rgk7zjfil2af2kzba3p27vl"
   },
   "stable": {
    "version": [
@@ -39949,8 +40050,8 @@
   "repo": "emacs-stuff/git-commit-insert-issue",
   "unstable": {
    "version": [
-    20201230,
-    1721
+    20210107,
+    2018
    ],
    "deps": [
     "bitbucket",
@@ -39958,8 +40059,8 @@
     "projectile",
     "s"
    ],
-   "commit": "8a403005ea7f7611bb1bfd829eeefe5a4f10bb40",
-   "sha256": "0w5xl9r7sbhlwxzg391x50pnsjmjjakn761v3qg0lj6xhv23sdl5"
+   "commit": "6cfb8b4b5b23ae881cf3d005da4d7f60d91cd2cd",
+   "sha256": "02hag6jd55mqf0n90p0hvihmqjvd0cdlpm5knsxk3cll7fp0kkkr"
   },
   "stable": {
    "version": [
@@ -40018,11 +40119,11 @@
   "repo": "emacsorphanage/git-gutter",
   "unstable": {
    "version": [
-    20201203,
-    500
+    20210109,
+    640
    ],
-   "commit": "56308dc1a1196583791cb24aa86b2669d343b9f3",
-   "sha256": "1yad6pyskc28hcva9v9v7d6lxp2dg3j0zvmp9pv2qs1105l590ic"
+   "commit": "5c2ae01562b3ff2def870ed822fd0869326977d6",
+   "sha256": "0bf12nfyhpvdbxajbwna2z19ii42ih8h4p8jrvgqvh0r3lhavdiw"
   },
   "stable": {
    "version": [
@@ -40511,15 +40612,15 @@
   "repo": "dgtized/github-clone.el",
   "unstable": {
    "version": [
-    20160623,
-    310
+    20210108,
+    1920
    ],
    "deps": [
     "gh",
     "magit"
    ],
-   "commit": "467b40ca60a6c26257466ebc43c74414df7f19cc",
-   "sha256": "1gdx9sl509vn4bagqg8vi1wvj1h3ryfvd5ggs2mv9rry6x9dg823"
+   "commit": "9e40d6d3c6128407d7456bf71c95ad1fbb473b2a",
+   "sha256": "12mk8cl1mpfapdgxwcm6rlyfg9yyk2wk8hv2486hqb6qb77kdg9i"
   },
   "stable": {
    "version": [
@@ -41348,20 +41449,20 @@
   "repo": "emacsorphanage/gnuplot",
   "unstable": {
    "version": [
-    20201223,
-    2347
+    20210104,
+    1052
    ],
-   "commit": "df47e871f7fc2f2c53bfed96e5a315281806396d",
-   "sha256": "1lkkx5ir095ffbdwkvj036x7z0ypxhxd60y3r2y7jq6986mzllka"
+   "commit": "116cad8e09024223f97e81b0a4503cef20de9bf5",
+   "sha256": "09y177sq24gs7wwjihw59g0m4n1rv2ws9890ynxjxawv823r0fxm"
   },
   "stable": {
    "version": [
     0,
-    7,
+    8,
     0
    ],
-   "commit": "aefd4f671485fbcea42511ce79a7a60e5e0110a3",
-   "sha256": "0bwri3cvm2vr27kyqkrddm28fs08axnd4nm9amfgp54xp20bn4yn"
+   "commit": "116cad8e09024223f97e81b0a4503cef20de9bf5",
+   "sha256": "09y177sq24gs7wwjihw59g0m4n1rv2ws9890ynxjxawv823r0fxm"
   }
  },
  {
@@ -41431,8 +41532,8 @@
   "repo": "deusmax/gnus-notes",
   "unstable": {
    "version": [
-    20201225,
-    1617
+    20210103,
+    2050
    ],
    "deps": [
     "async",
@@ -41443,14 +41544,14 @@
     "org",
     "s"
    ],
-   "commit": "08687b98403cc165d7d62ceea9d50480f12e7bfb",
-   "sha256": "07fl52djky3v3gigjdzsi79rlq9ddpiarrmzsbdp0wadp524d4n7"
+   "commit": "8cacba653f8912355d45847c5e5376eb83e6898f",
+   "sha256": "11d98vasn74p7ifyw8qnyzm4na8l0pnbh7a04cr2znnwqjbnzd7s"
   },
   "stable": {
    "version": [
     0,
     4,
-    0
+    1
    ],
    "deps": [
     "async",
@@ -41461,8 +41562,8 @@
     "org",
     "s"
    ],
-   "commit": "f34e5fc1077e2558e5059876d0a22b35331f7b93",
-   "sha256": "0nc1chp5h495v3bpbmi00f2wahr9c9p4y7gn6rdr1xx0gnl6v2gk"
+   "commit": "8cacba653f8912355d45847c5e5376eb83e6898f",
+   "sha256": "11d98vasn74p7ifyw8qnyzm4na8l0pnbh7a04cr2znnwqjbnzd7s"
   }
  },
  {
@@ -41473,20 +41574,20 @@
   "repo": "unhammer/gnus-recent",
   "unstable": {
    "version": [
-    20200513,
-    1038
+    20210107,
+    1346
    ],
-   "commit": "a7b131c5acd10df2949ef4f799af08ded013bc35",
-   "sha256": "0cx0764ksxmjnryjwya3h49r1c5npyipxv16amad1lyysm4a8q0a"
+   "commit": "6f13a00c5736c269ed850094cfbc9ea474e24dfe",
+   "sha256": "1x91da1vb48hn2qqdn144gj9n2sas252llcf5jlqqkl8w5wk6z3i"
   },
   "stable": {
    "version": [
     0,
-    3,
+    4,
     0
    ],
-   "commit": "a7b131c5acd10df2949ef4f799af08ded013bc35",
-   "sha256": "0cx0764ksxmjnryjwya3h49r1c5npyipxv16amad1lyysm4a8q0a"
+   "commit": "6f13a00c5736c269ed850094cfbc9ea474e24dfe",
+   "sha256": "1x91da1vb48hn2qqdn144gj9n2sas252llcf5jlqqkl8w5wk6z3i"
   }
  },
  {
@@ -42264,20 +42365,20 @@
   "repo": "emacsorphanage/god-mode",
   "unstable": {
    "version": [
-    20201216,
-    2023
+    20210102,
+    515
    ],
-   "commit": "f6eb3428e6a17a97e6e9f0783ce17ced004b98c3",
-   "sha256": "0qjsyp488qqjn6vwzxy23aywhv8ckx797l2zah70d23zrf79qmxc"
+   "commit": "02a402b2323e025f77e89cf56d5e678e31a2d2f6",
+   "sha256": "07xxj1wqxjvzlqp41xj9jz1jfbb8h4578xmbfaqi4isljbadj04k"
   },
   "stable": {
    "version": [
     2,
     17,
-    2
+    3
    ],
-   "commit": "2e519312fdef36dea523aa530d134a703d3032a6",
-   "sha256": "1gnwl81immxdq72hsxgic2631r4jsq9pv5jqh0jzji0q320m9xcl"
+   "commit": "a72feb2fe8b1a8993c472995d83d9c4718f7a7c1",
+   "sha256": "1wsc04l5j5a9y5439qx85pcchxjnjgcgwbffw3l30q9zlblvc58b"
   }
  },
  {
@@ -42312,11 +42413,11 @@
   "repo": "minad/goggles",
   "unstable": {
    "version": [
-    20201221,
-    1418
+    20210102,
+    1843
    ],
-   "commit": "d6e584a2c9487d3df4aee818c43485e437cb87ef",
-   "sha256": "1mi5cnii7zbhzq6pyfaxsfixhilqmmx6v5milmkzwx6mwxxgjv87"
+   "commit": "b85915517d3326ca08af5768df75f0be21c7acc3",
+   "sha256": "13xrwv2wgmblrdcm656rly3xmlh6wmbwv592vjfrmvchrx39np26"
   }
  },
  {
@@ -42441,6 +42542,30 @@
    "sha256": "1f3y46q7djr1riz7x26gc7a1gf9p8sfdrnlqyiwzmi9vkk6h8wdz"
   }
  },
+ {
+  "ename": "good-scroll",
+  "commit": "f51029dd5dbfdcd70befae42e1706a309f642996",
+  "sha256": "1d0f5v0566n8k3vmh6ddbif6cmii8dk6nszkqjx5za09jilndnc9",
+  "fetcher": "github",
+  "repo": "io12/good-scroll.el",
+  "unstable": {
+   "version": [
+    20210105,
+    903
+   ],
+   "commit": "beac144c37227d23e5ceefb8ce1f45aa484ca5c9",
+   "sha256": "1yv07vpgqla7nk0imn7dlzsv392jvhk3w63frvhcmijq5ciafc45"
+  },
+  "stable": {
+   "version": [
+    0,
+    3,
+    0
+   ],
+   "commit": "a4e80bbf83872fa6c8ace5197693d2f81c4ff1cd",
+   "sha256": "0bh3wbaiavz033isgl0m7crjhfsb0gxsgsnh54aph7pdrffci0r6"
+  }
+ },
  {
   "ename": "google",
   "commit": "45237d37da807559498bb958184e05109f880070",
@@ -42548,8 +42673,8 @@
     20200809,
     1430
    ],
-   "commit": "0270073331de9358f29d049a27aa9145697d6dc7",
-   "sha256": "12nhl3h0f1kmv7ak9lh0p96k0f2284k20ilwn3ail7p2kpp8affk"
+   "commit": "6f7b75b2aa1ff4e50b6f1579cafddafae5705dbd",
+   "sha256": "1mcmv1p879nbbhwcimya5licq1mq0wkw5dgil7kqwicz5zzb8p2g"
   },
   "stable": {
    "version": [
@@ -42827,8 +42952,8 @@
     "magit-popup",
     "s"
    ],
-   "commit": "1ec59a7c0002598c594fb58e03907d7ff0ca84b4",
-   "sha256": "0bz01ybpj1lk7g34n6wwy53aaa4jvs3xhsv50y34z5wvxa8ypdsj"
+   "commit": "50c576d6470e7ab9803ceb466ac34f936971dfc1",
+   "sha256": "0sria01kapgrxh0jpbgkhr9cr15nji09z1pk4fi650ckipr9alcw"
   },
   "stable": {
    "version": [
@@ -43575,11 +43700,11 @@
   "repo": "ROCKTAKEY/grugru",
   "unstable": {
    "version": [
-    20201225,
-    638
+    20210112,
+    935
    ],
-   "commit": "5f1cffb6d5970988c49b89f29bfaf308f7dd8834",
-   "sha256": "09hn4ilvhh10sc1dypj1gpcyz07nli5lpbiazsx2gw61y2fgrc40"
+   "commit": "1911cecb0a48e653ed3c99d58a25266f01189722",
+   "sha256": "1a3pgzj943i0px7lc2qmsm3irybdl664xwvlcjx5axf16pdvlspl"
   },
   "stable": {
    "version": [
@@ -43631,14 +43756,14 @@
   "repo": "greduan/emacs-theme-gruvbox",
   "unstable": {
    "version": [
-    20201224,
-    554
+    20210105,
+    1136
    ],
    "deps": [
     "autothemer"
    ],
-   "commit": "46de195e194ebbd21a925c33db9d498c30c342af",
-   "sha256": "0xyysxn31xsbckxixi6cmz3yrws86cqycd5f9p06p2ahqh8xahxs"
+   "commit": "0013c68458ae62fe1dc4bbbb23f6a54a9d41e398",
+   "sha256": "197r166c4pj0kc2v65rip93pcmmnm4li2jvagvajblang1svr2v0"
   },
   "stable": {
    "version": [
@@ -44592,8 +44717,8 @@
     20181110,
     1859
    ],
-   "commit": "c12337a13ec3a1f04400d0ea51e6120ebe79efb9",
-   "sha256": "0nk7wm8ns721smbyr7wqxp3s4wbpwg594rcy79ai3fkfy1lb6k4y"
+   "commit": "f33ba22a6e5060fb14c9fd3dda728d6724f2f9dd",
+   "sha256": "1lmr8j2g7v3jn2q9h65c7qhzzk4asz0mlqarnl2h0g7xjk0wmi6z"
   }
  },
  {
@@ -44703,11 +44828,11 @@
   "repo": "emacsorphanage/haxe-mode",
   "unstable": {
    "version": [
-    20201018,
-    1357
+    20210108,
+    1835
    ],
-   "commit": "5e8183a275babdc7604ae01fc94853e60cb04a32",
-   "sha256": "0141xzgvv1xzlsaxls4qy9dzl57g1qy5r02x4qydq1p417r30pqc"
+   "commit": "fb3f3c9514e652f8955a67baeae13de264996860",
+   "sha256": "05kaxcazbr51chcmlx0fscwk32blj3lzndkr0qpbwfrn8n6mcmrg"
   },
   "stable": {
    "version": [
@@ -44846,16 +44971,16 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20201228,
-    517
+    20210111,
+    2036
    ],
    "deps": [
     "async",
     "helm-core",
     "popup"
    ],
-   "commit": "830f03683d99a1e771277cac6f2a1110b8936334",
-   "sha256": "14bwzr1icv7px3din86z20vmcig0dm8dhhld6795cgbj9q99gmjf"
+   "commit": "77e5a433bfef84992c35f34de8211f84af536a10",
+   "sha256": "1wiyir8xcpv9wx3j77vz0yca6w40zvirfl97majy98dzmrzkrmzj"
   },
   "stable": {
    "version": [
@@ -45168,8 +45293,8 @@
     "cl-lib",
     "helm"
    ],
-   "commit": "1bb81d77e08296a50de7ebfe5cf5b0c715b7f3d6",
-   "sha256": "1n5539hivg65gkr041mq8h96bn489fhvbxrh1manxacf6xi6b2am"
+   "commit": "94807a3d3419f90b505eddc3272e244475eeb4f2",
+   "sha256": "08wfvqdzs05bmfjjaqfxffjbl4j7632bnpncs9khrh6lifz03xh2"
   },
   "stable": {
    "version": [
@@ -45774,14 +45899,14 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20201225,
-    1456
+    20210105,
+    504
    ],
    "deps": [
     "async"
    ],
-   "commit": "830f03683d99a1e771277cac6f2a1110b8936334",
-   "sha256": "14bwzr1icv7px3din86z20vmcig0dm8dhhld6795cgbj9q99gmjf"
+   "commit": "77e5a433bfef84992c35f34de8211f84af536a10",
+   "sha256": "1wiyir8xcpv9wx3j77vz0yca6w40zvirfl97majy98dzmrzkrmzj"
   },
   "stable": {
    "version": [
@@ -47646,14 +47771,14 @@
   "repo": "istib/helm-mode-manager",
   "unstable": {
    "version": [
-    20151124,
-    938
+    20210108,
+    2330
    ],
    "deps": [
     "helm"
    ],
-   "commit": "5d9c3ca4f8205d07ff4e03c4c3e88f596751c1fc",
-   "sha256": "1lbxb4vnnv6s46m90qihkj99qdbdylwncwaijjfd7i2kap2ayawh"
+   "commit": "7df8ed3ddd46a0402838b748d317c01454346164",
+   "sha256": "0j1mlqdqii6vpp748ydvcs0fxlwkrwf5bsbys8h34rjhb7x75dq4"
   },
   "stable": {
    "version": [
@@ -47709,14 +47834,14 @@
   "repo": "emacs-helm/helm-mu",
   "unstable": {
    "version": [
-    20200823,
-    1534
+    20210104,
+    1214
    ],
    "deps": [
     "helm"
    ],
-   "commit": "c02bba3c6e52e623951781c98a1cf2ce923439e6",
-   "sha256": "0i9k03x6gnwfsf3r7m3yhmgf3y9hnc895mv5x4zdv1jazr4gc8gf"
+   "commit": "392a8c11ab27b625d9f863cdde14e09893401b15",
+   "sha256": "1l7l75g6sg8fhsd98pfc5qw6w05qq08ilvy6bpaxfz50g81saypg"
   }
  },
  {
@@ -47871,8 +47996,8 @@
   "repo": "akirak/org-multi-wiki",
   "unstable": {
    "version": [
-    20201203,
-    847
+    20210111,
+    1022
    ],
    "deps": [
     "dash",
@@ -47881,8 +48006,8 @@
     "org-multi-wiki",
     "org-ql"
    ],
-   "commit": "8e38e1f3c06593b729f6401b6413856efd0264f4",
-   "sha256": "1jrlngyvbgy6ra59krgdn9gbfpg0aznaaridd95xkr6z78ad1ql7"
+   "commit": "c9005cbe4077cce3743b680dec97c11fa179bb36",
+   "sha256": "1428lky09cvlqdb8b9zf0x49cxmigrkhvhi391b2mj2qzgmjzcvm"
   },
   "stable": {
    "version": [
@@ -48788,14 +48913,14 @@
  },
  {
   "ename": "helm-searcher",
-  "commit": "aafea99e6091ada48708db7a42ffe13effa17a41",
-  "sha256": "063453h22811inn55z09kfz5a42lzjw3mv41ghwypnqgy0lnjs0r",
+  "commit": "9ff049623a64ceba2299f43babaede205ccdd67a",
+  "sha256": "06nhvkf1k7mrbdxliikn5q8kp6nw77zn2f1xifpzp2c6mwxm4idg",
   "fetcher": "github",
-  "repo": "jcs-elpa/helm-searcher",
+  "repo": "emacs-helm/helm-searcher",
   "unstable": {
    "version": [
-    20201001,
-    838
+    20210108,
+    1818
    ],
    "deps": [
     "f",
@@ -48803,8 +48928,8 @@
     "s",
     "searcher"
    ],
-   "commit": "7b3016faeca201843d849c00d11665a90c1709fb",
-   "sha256": "07whjqsi7jq4i3fypzasq2iivsj025x3701wfgsj2f02xyvgfk4p"
+   "commit": "d27c7cafc79b6e5e11881014eee9817e3897762f",
+   "sha256": "117m2c8ms66gqwsxgdwywx166bif2i2y5dgq1w0yw5j4h02q3ji7"
   },
   "stable": {
    "version": [
@@ -49082,15 +49207,14 @@
   "repo": "jamesnvc/helm-switch-shell",
   "unstable": {
    "version": [
-    20200831,
-    1329
+    20210106,
+    1810
    ],
    "deps": [
-    "dash",
     "helm"
    ],
-   "commit": "e9927561cfc62c8427e9d10526518d643f4bc26d",
-   "sha256": "1l4irigdirvbn1xh0py135q5463z8axdh0y0icvzinn7z1z0141j"
+   "commit": "9de26ca41e94c095c978ed920009de0280f5c4ec",
+   "sha256": "190bmn04g4nlcrpnsm465vyp0zcd2ryh13bc14f7w1vrmnw6ll1j"
   }
  },
  {
@@ -50133,23 +50257,26 @@
   "repo": "tsdh/highlight-parentheses.el",
   "unstable": {
    "version": [
-    20200920,
-    832
+    20210104,
+    1625
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "e18f2c2b240d7586ff7ffdc2881079e2dd8944ca",
-   "sha256": "1agdsqn3g18s9nicp23mlwvshxqskkbfzs9lgjmzxsa5628rxixc"
+   "commit": "013ac29970d5209c14da0af6c5bb9bbbcca40c02",
+   "sha256": "01p8j248vcmbcdskr3146ag979c0m74gddy3yzp3x8hz9a4mgqx0"
   },
   "stable": {
    "version": [
-    1,
-    1,
+    2,
+    0,
     0
    ],
-   "commit": "5aa800a68e3795716de1e7f2722e836781190f31",
-   "sha256": "08ld4wjrkd77cghmrf1n2hn2yzid7bdqwz6b1rzzqaiwxl138iy9"
+   "deps": [
+    "cl-lib"
+   ],
+   "commit": "e18f2c2b240d7586ff7ffdc2881079e2dd8944ca",
+   "sha256": "1agdsqn3g18s9nicp23mlwvshxqskkbfzs9lgjmzxsa5628rxixc"
   }
  },
  {
@@ -50572,11 +50699,11 @@
   "repo": "tarsius/hl-todo",
   "unstable": {
    "version": [
-    20200813,
-    1419
+    20210105,
+    744
    ],
-   "commit": "0598b98f63b623c1778cbd2e2f60b774b7a311b9",
-   "sha256": "1y57q3s6hrjd134mkwzcz5ii2jichvccpvc6bcj1vfl4d7yrxsal"
+   "commit": "9661a462d86b22293caaa4c3d94f971a15dbf1d5",
+   "sha256": "0w0l990wqdv9fdxf8a02fx0aj6ffp83jp3zh81jf3j5i0l75xfkr"
   },
   "stable": {
    "version": [
@@ -51319,11 +51446,11 @@
   "repo": "humanoid-colors/emacs-humanoid-themes",
   "unstable": {
    "version": [
-    20201211,
-    1320
+    20210106,
+    2120
    ],
-   "commit": "5a2638b95f93ededa625187dee76946a60e7b9d4",
-   "sha256": "063vrr73zsvvfcsda5z8b7hpkhql2smbi40dp10nqsyih26f6ahh"
+   "commit": "c1f9989bcecd1d93a2d7469d6b5c812bd35fe0f3",
+   "sha256": "180hj0ww30kjr4nrnlp5r59xr6qpi7xhw19cp91syqhclzylkpqr"
   }
  },
  {
@@ -51437,11 +51564,11 @@
   "repo": "Riyyi/emacs-hybrid-reverse",
   "unstable": {
    "version": [
-    20201213,
-    1504
+    20210107,
+    1435
    ],
-   "commit": "4c7a3813bc3fb8753de9edbc1d6296428d3a2601",
-   "sha256": "13lx5ghi939xx47d3plpznhrs4qlzsgicp8rcvm47li04j56db9h"
+   "commit": "30072ccf0a49bb47360dce12965db1b1e2f2b57d",
+   "sha256": "16p7k3lwlykpgrc2pkbdx7z209bzps9ksizjhgbcfbkn67xpavka"
   }
  },
  {
@@ -51873,11 +52000,11 @@
   "repo": "oantolin/icomplete-vertical",
   "unstable": {
    "version": [
-    20201213,
-    2230
+    20210105,
+    500
    ],
-   "commit": "a4c65f213bd3d8be94fe8cb28ecf7ff3b44405d1",
-   "sha256": "02v190pb802vck7di39jyf5prvmfsgcxln8mgwsls2b4clx9da97"
+   "commit": "288166784de29db2f5f61722cc11151deca3f34a",
+   "sha256": "0if14qqixkkg8nfikfzhqqnsclhkbx4n8885gm9w0zlibkcj65pk"
   },
   "stable": {
    "version": [
@@ -52106,16 +52233,16 @@
   "repo": "DarwinAwardWinner/ido-completing-read-plus",
   "unstable": {
    "version": [
-    20200520,
-    1535
+    20210103,
+    1621
    ],
    "deps": [
     "cl-lib",
     "memoize",
     "seq"
    ],
-   "commit": "b9ca2566b867464c25b720e2148d240961c110e7",
-   "sha256": "1vkk311wghhnkmybv3h5a6hf3vxlgy03iqzwl6xyxdw3hgip8in5"
+   "commit": "f91e5a1d696c13db029fd62806fe9bcb9702be26",
+   "sha256": "0yhl6wa3fkvkfx87vhjl8dhn3igzrilby2vxhllgysb5kbd9adzc"
   },
   "stable": {
    "version": [
@@ -52480,11 +52607,11 @@
   "repo": "victorhge/iedit",
   "unstable": {
    "version": [
-    20201125,
-    342
+    20210111,
+    1147
    ],
-   "commit": "313997a2504e565a34e84fdb59a5a7ffd223328b",
-   "sha256": "08gaz5ia70hg66a4i4gdyhnaggpf7m39gqilbx88dy9ccg4lywa0"
+   "commit": "6eb7ff8191b1d271b6f4e7feb608dc72ca203a39",
+   "sha256": "158fhgvrgm5q1krsc7cssj0ylzkyjrvivpwpdymb45d0x9msin61"
   },
   "stable": {
    "version": [
@@ -52543,11 +52670,11 @@
   "repo": "rolandwalker/ignoramus",
   "unstable": {
    "version": [
-    20160414,
-    1409
+    20210108,
+    2026
    ],
-   "commit": "b37dc7c07edd9d152436f9019c14df158b599be3",
-   "sha256": "1b4r4h8yrs8zkyr1hnnx2wjrmm39wbqxfhyxpjb5pxi4zk3fh4rj"
+   "commit": "6a6578816ff7af8851f7db36b3465fa9d2c759c5",
+   "sha256": "04cl5y3ba8bip7fkz8dsxx5m7dc97qx6214fgxj16i0kyxpwfnbl"
   },
   "stable": {
    "version": [
@@ -52880,20 +53007,20 @@
   "repo": "petergardfjall/emacs-immaterial-theme",
   "unstable": {
    "version": [
-    20201202,
-    1801
+    20210109,
+    1653
    ],
-   "commit": "d965b9b29e1ade16aa92b934ac888616409a95c5",
-   "sha256": "1s72wj88rannk0byz3689yff3wks4k80xcxkcmh1c4gja6zbj99r"
+   "commit": "288b367ea0efccd5e98efbdf925591ffc989a654",
+   "sha256": "1y62yfg67lnbc89l6k4gw5fibahnlpn23g415a6zdk2vz89n6y0k"
   },
   "stable": {
    "version": [
     0,
-    6,
-    2
+    7,
+    0
    ],
-   "commit": "fe8875f116cead5bff6befb6c77a6ebb6f20a490",
-   "sha256": "0gpy8pvaw66pvas1j1f74aa6fyxm1z43kqlan297l4jviw4rh4gs"
+   "commit": "288b367ea0efccd5e98efbdf925591ffc989a654",
+   "sha256": "1y62yfg67lnbc89l6k4gw5fibahnlpn23g415a6zdk2vz89n6y0k"
   }
  },
  {
@@ -53117,20 +53244,20 @@
   "repo": "terlar/indent-info.el",
   "unstable": {
    "version": [
-    20200128,
-    1052
+    20210111,
+    745
    ],
-   "commit": "9548f14e7f0f7220d6cd1b8e88756b89fc57c471",
-   "sha256": "1hmrg1pyzcldqh858j3zpb6y0ap4x6142m56pas0lyh65d2wzggk"
+   "commit": "05a787afeb9946714d8b0c724868195a678db49e",
+   "sha256": "14qjl5mw7zmrc2zbcid1alqh67f704giq49qyda8q8n82vi6g8a9"
   },
   "stable": {
    "version": [
+    1,
     0,
-    2,
     0
    ],
-   "commit": "4713807101bff80b342d0f847da9006be001141b",
-   "sha256": "0sprs5qgrbvgxd6k8h8fyybxdxfd3izhvk1bh13vg238qbn09a26"
+   "commit": "05a787afeb9946714d8b0c724868195a678db49e",
+   "sha256": "14qjl5mw7zmrc2zbcid1alqh67f704giq49qyda8q8n82vi6g8a9"
   }
  },
  {
@@ -53379,14 +53506,14 @@
   "repo": "eschulte/jump.el",
   "unstable": {
    "version": [
-    20170913,
-    916
+    20210110,
+    2237
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "e4f1372cf22e811faca52fc86bdd5d817498a4d8",
-   "sha256": "0354b64drvv8v5g13xy5nc1klwx4hldz1b5mf1frhna7h2dqz0j9"
+   "commit": "55caa66a7cc6e0b1a76143fd40eff38416928941",
+   "sha256": "03fh7i6blnbc0zbmp83fk095hr3q4fdvrvfxad74zghcbc2nk7b7"
   },
   "stable": {
    "version": [
@@ -53681,11 +53808,11 @@
   "repo": "ideasman42/emacs-inkpot-theme",
   "unstable": {
    "version": [
-    20201103,
-    139
+    20210109,
+    1112
    ],
-   "commit": "fb5839ae7307a56a7f4d7ba71d05c9ecc051927e",
-   "sha256": "1qxmzdhyhh71yivdix1qg4d4wkv7rzfljby03bliv46165i2xsms"
+   "commit": "c010838770bad2a3fc37fcb5c497bf92d5aca27b",
+   "sha256": "0pf5q4n4p2szmvgh6zcfb7q9p58fac3k5bvqxq6wialz14m779lr"
   }
  },
  {
@@ -54359,11 +54486,11 @@
   "repo": "ffevotte/isend-mode.el",
   "unstable": {
    "version": [
-    20190201,
-    832
+    20210106,
+    1506
    ],
-   "commit": "38ace354d579eb364d4f95b9ea16081c171ea604",
-   "sha256": "19k09bxlq5a8ba3xb68cajv66qad5vh12k391kq9wcj4gjlniyjv"
+   "commit": "ea855f63be7febc15bd08aec6229fab9407734fb",
+   "sha256": "0avxwa6d19i5fns27vwpl95f5iawm710jlnrihi5i21ndfm4mcyw"
   }
  },
  {
@@ -54521,14 +54648,14 @@
   "repo": "thierryvolpiatto/iterator",
   "unstable": {
    "version": [
-    20170207,
-    838
+    20210109,
+    1859
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "9da54f9aed945b46866782cdf962c9e530419297",
-   "sha256": "0r50hdyr9s18p7ggiyv36g011jgg47bgszvjgcmpp23rz131mxyw"
+   "commit": "b514d4d1d0167e5973afbc93a34070d1aa967d82",
+   "sha256": "1xl64lz45z4s90ja96wy86qyr0xahk96v5rdvbamnfgw32kkxyh5"
   }
  },
  {
@@ -54576,11 +54703,11 @@
   "repo": "abo-abo/swiper",
   "unstable": {
    "version": [
-    20201218,
-    1222
+    20210109,
+    1619
    ],
-   "commit": "d2891aab7b816aebf21ebd01ce33933a6ac6244f",
-   "sha256": "12bm5w073mgpj7kvk6596fnw8809nl6vkv288l7vvzx7iimaqzpl"
+   "commit": "8f2abd397dba7205806cfa1615624adc8cd5145f",
+   "sha256": "0x3yy8q9ixs4zn7slhm7rskcvlsa8fdd2pbc075rx7chqzv6vc58"
   },
   "stable": {
    "version": [
@@ -54607,8 +54734,8 @@
     "avy",
     "ivy"
    ],
-   "commit": "d2891aab7b816aebf21ebd01ce33933a6ac6244f",
-   "sha256": "12bm5w073mgpj7kvk6596fnw8809nl6vkv288l7vvzx7iimaqzpl"
+   "commit": "8f2abd397dba7205806cfa1615624adc8cd5145f",
+   "sha256": "0x3yy8q9ixs4zn7slhm7rskcvlsa8fdd2pbc075rx7chqzv6vc58"
   }
  },
  {
@@ -54627,8 +54754,8 @@
     "cl-lib",
     "swiper"
    ],
-   "commit": "1bb81d77e08296a50de7ebfe5cf5b0c715b7f3d6",
-   "sha256": "1n5539hivg65gkr041mq8h96bn489fhvbxrh1manxacf6xi6b2am"
+   "commit": "94807a3d3419f90b505eddc3272e244475eeb4f2",
+   "sha256": "08wfvqdzs05bmfjjaqfxffjbl4j7632bnpncs9khrh6lifz03xh2"
   },
   "stable": {
    "version": [
@@ -54962,8 +55089,8 @@
     "hydra",
     "ivy"
    ],
-   "commit": "d2891aab7b816aebf21ebd01ce33933a6ac6244f",
-   "sha256": "12bm5w073mgpj7kvk6596fnw8809nl6vkv288l7vvzx7iimaqzpl"
+   "commit": "8f2abd397dba7205806cfa1615624adc8cd5145f",
+   "sha256": "0x3yy8q9ixs4zn7slhm7rskcvlsa8fdd2pbc075rx7chqzv6vc58"
   },
   "stable": {
    "version": [
@@ -55168,8 +55295,8 @@
     "ivy",
     "prescient"
    ],
-   "commit": "2af94ce194f9b8d7087f7b49ecd986083f7eb753",
-   "sha256": "19wwnl72gh4ar2q6gcp6k6n4gdvamdjj6lgc0n4mk7j1qrylp3hf"
+   "commit": "42adc802d3ba6c747bed7ea1f6e3ffbbdfc7192d",
+   "sha256": "0v12707jwd2ynk8gp3shgarl6yp3ynal7d4jzds6l2lknr6wi50w"
   },
   "stable": {
    "version": [
@@ -57275,8 +57402,8 @@
     "findr",
     "inflections"
    ],
-   "commit": "e4f1372cf22e811faca52fc86bdd5d817498a4d8",
-   "sha256": "0354b64drvv8v5g13xy5nc1klwx4hldz1b5mf1frhna7h2dqz0j9"
+   "commit": "55caa66a7cc6e0b1a76143fd40eff38416928941",
+   "sha256": "03fh7i6blnbc0zbmp83fk095hr3q4fdvrvfxad74zghcbc2nk7b7"
   },
   "stable": {
    "version": [
@@ -57615,8 +57742,8 @@
    "deps": [
     "s"
    ],
-   "commit": "52b5be3277f65cb5ca657973e9bd7f914b996356",
-   "sha256": "0g2n73habz844f64p1x66kxpvadv9zh34qmxhql34c3w2sm9mmwf"
+   "commit": "af4034dcace867c4ede0bce744d5cb888c318f23",
+   "sha256": "1f352ki7yj1z5y2xpbmwi5f8nim208nbg94760hzwkjkk7rd71k2"
   }
  },
  {
@@ -57635,8 +57762,8 @@
     "kaleidoscope",
     "s"
    ],
-   "commit": "52b5be3277f65cb5ca657973e9bd7f914b996356",
-   "sha256": "0g2n73habz844f64p1x66kxpvadv9zh34qmxhql34c3w2sm9mmwf"
+   "commit": "af4034dcace867c4ede0bce744d5cb888c318f23",
+   "sha256": "1f352ki7yj1z5y2xpbmwi5f8nim208nbg94760hzwkjkk7rd71k2"
   }
  },
  {
@@ -57855,20 +57982,20 @@
   "repo": "ifosch/keepass-mode",
   "unstable": {
    "version": [
-    20200928,
-    2106
+    20210110,
+    630
    ],
-   "commit": "f3d19b4deb14053785e660f1995994581536aecc",
-   "sha256": "1krxcsvqf9f4mi34kn2zgf82z1cai133sgpfa70f5wczqibhfg99"
+   "commit": "515343a7667b2bf4253309449f65a6eb94933df7",
+   "sha256": "0hrq521swki0l3m81wk9p7pkc5j99li441fb75h7107v6z0p102c"
   },
   "stable": {
    "version": [
     0,
     0,
-    2
+    4
    ],
-   "commit": "ad073eaab4f96ca033df023736d195dc3b611897",
-   "sha256": "0kyzcws47ch3pkw9ijb4gjr7l933c3mrxc9bsy16ddkc8dvl7yng"
+   "commit": "cd07542fddf080927eae927afdcf62be1b087503",
+   "sha256": "1syz5yds6b59dws6f8b6az2ng7czwnq34izlc9y25c8ng94bynm5"
   }
  },
  {
@@ -58498,8 +58625,8 @@
     20180702,
     2029
    ],
-   "commit": "e205c97ebd8e3cf4d432bc6e1a7e028ebe70f7d9",
-   "sha256": "1m171sjcckxca2fdcy32s5m488931dsmfbj81j9c7g92v8bw72hb"
+   "commit": "554e98fb7c439d182a48dce7276932139a325f02",
+   "sha256": "1afw0ak9wbf63d23sfp78a9ial4vscw002p0b47rlsq895j683cb"
   },
   "stable": {
    "version": [
@@ -58519,14 +58646,14 @@
   "repo": "stardiviner/kiwix.el",
   "unstable": {
    "version": [
-    20201231,
-    209
+    20210105,
+    1152
    ],
    "deps": [
     "request"
    ],
-   "commit": "1ea9239189d8c8687375f877e2b4966616001d6f",
-   "sha256": "0p72yl0h24j8snl630hyn7jqzqh7r1dqfiym6f2p5r0rlwwrrvq9"
+   "commit": "6c64f7b0776d346561bc887042a6cc5053b723f1",
+   "sha256": "03b94jzmw12q71j8nv09nk9g00asc0a2g2sj2x534syifhksb9dr"
   },
   "stable": {
    "version": [
@@ -59080,16 +59207,16 @@
   "repo": "Deducteam/lambdapi",
   "unstable": {
    "version": [
-    20201230,
-    859
+    20210108,
+    1551
    ],
    "deps": [
     "eglot",
     "highlight",
     "math-symbol-lists"
    ],
-   "commit": "5ca13281fc98741bddef6b500bbce34a0f7f44b6",
-   "sha256": "0qd2nyx7zjxw06qd885zlqghqg9d1pcm2yabiv3743akflpgcs6p"
+   "commit": "038bc694d45d5069cf3488682928d2315f0b0d17",
+   "sha256": "081sik013p310idnnv60qa5pm1qpk61ibqhchsvindp5ssw7ln8w"
   }
  },
  {
@@ -59501,8 +59628,8 @@
    "deps": [
     "colorless-themes"
    ],
-   "commit": "92ae2775ac9ae2fd3d1172ffdf706e18db55963c",
-   "sha256": "06cp84bi3x33il119gfk8blikbqdmakvj7h64dr9crh0v11lg7ds"
+   "commit": "c1ed1e12541cf05cc6c558d23c089c07e10b54d7",
+   "sha256": "02ai9yf7h3i81bg01w8nb4kdrcc94ladbrkw9vg3p40w617mjwlb"
   },
   "stable": {
    "version": [
@@ -59548,14 +59675,14 @@
   "repo": "jyp/lcr",
   "unstable": {
    "version": [
-    20180902,
-    1919
+    20210102,
+    853
    ],
    "deps": [
     "dash"
    ],
-   "commit": "c14f40692292d59156c7632dbdd2867c086aa75f",
-   "sha256": "0mc55icihxqpf8b05990q1lc2nj2792wcgyr73xsiqx0963sjaj8"
+   "commit": "493424dab9f374c5521dca8714481b70cb3c3cfd",
+   "sha256": "10nvxvyz39avlf2v8d4lag7jj5x5p8jvaqiww7x6l992mp11hahk"
   },
   "stable": {
    "version": [
@@ -59789,14 +59916,14 @@
   "repo": "DamienCassou/ledger-import",
   "unstable": {
    "version": [
-    20200522,
-    853
+    20210108,
+    728
    ],
    "deps": [
     "ledger-mode"
    ],
-   "commit": "027a6caf173948feacd2f416a7995d82f82165e7",
-   "sha256": "08aqqhbrcgn72wjw4c9wq5pyxdswbhly2c2izmy316bjh3cqvbhf"
+   "commit": "d1eda3ccafbfabbcc51be364146e31450f11745f",
+   "sha256": "0w6qgqmcv1nyrgjqrb1ah4wj94rn7zn00g0kib4vmc83wcnmyrjb"
   },
   "stable": {
    "version": [
@@ -59819,11 +59946,11 @@
   "repo": "ledger/ledger-mode",
   "unstable": {
    "version": [
-    20201226,
-    1721
+    20210106,
+    227
    ],
-   "commit": "9c418079c244bc984f01b48e2bf360ed764d3261",
-   "sha256": "1zwmkm6s52dh1vb0d6r845j160i98v2p002iwwhwk28m2v5adbj1"
+   "commit": "bcd8cefb720702db88986a52bb66e08e2e451c05",
+   "sha256": "1l2lhz45lc7njdv3kl5g8z5ig6vykxlp446raaif14k2flhw24a0"
   },
   "stable": {
    "version": [
@@ -60113,8 +60240,8 @@
     20201007,
     2214
    ],
-   "commit": "75a30e55501ffc70712bc8176fe47eaf9ca1dbe6",
-   "sha256": "04ah4ps11lsmclisx2rfbgayznlw0c2blpdvy13b5c8ii7bqjccb"
+   "commit": "e5f20c459a13b35ed1e71b1d2667363af168e958",
+   "sha256": "0fapq9b14lxx5qm55yhcj2f1ym0kfrh6796ffb2i032bprh8n3m6"
   },
   "stable": {
    "version": [
@@ -60247,11 +60374,11 @@
   "repo": "mpdel/libmpdel",
   "unstable": {
    "version": [
-    20201026,
-    1122
+    20210107,
+    950
    ],
-   "commit": "e26060d2139841ef206704e7e0d2f9fa06a1884b",
-   "sha256": "0i48sdhrx1nqnca1kk1iaghb6b3nsxshs6bdd0zfs03b425hhlsv"
+   "commit": "9162a4b350c978f94dde6f75d60bc6a17e1dc18e",
+   "sha256": "0w45g4pkjsggv5yqw0zsnwqvzljapfvhxzf0vhnrqc446ys9jzp3"
   },
   "stable": {
    "version": [
@@ -60835,11 +60962,11 @@
   "repo": "rolandwalker/list-utils",
   "unstable": {
    "version": [
-    20200502,
-    1309
+    20210111,
+    1522
    ],
-   "commit": "9bb2487c83ec46a0b6e6c4158af69334ac797b82",
-   "sha256": "07hbz2md52ccy95gv4d5n6szrfmpfqf3w4kwqdg2cf54c7kgf7hw"
+   "commit": "ca9654cd1418e874c876c6b3b7d4cd8339bfde77",
+   "sha256": "0pkkfjjpak8xxbzr2xl5ah3isrn0bm8d7zfhrmhivpzpkhgdzvfx"
   },
   "stable": {
    "version": [
@@ -61126,20 +61253,20 @@
   "repo": "donkirkby/live-py-plugin",
   "unstable": {
    "version": [
-    20201229,
-    139
+    20210101,
+    1827
    ],
-   "commit": "40a5c9cef3ecae289fef73d76d0e3fd006051a21",
-   "sha256": "0dafnxqfhxmq4fkrxwalixxb0cmd3mgvx49jwvnmdcaghwxgr1jv"
+   "commit": "d489fafd824d3fbd26fadb7b60dd2533d32478a9",
+   "sha256": "13m65xvh172rs7pc4yshz41289h93fz4isrpracy2zi409ji3h37"
   },
   "stable": {
    "version": [
     4,
-    2,
+    3,
     0
    ],
-   "commit": "de3ce16dbb054b6d1b14f3274935bbdccadd9790",
-   "sha256": "1vl6v8lsid4p82clvp62079jnxhmibza3p5hb1frdlsycyc9d1bv"
+   "commit": "c6d3d34bae62f1d5e986625db74f2076af258900",
+   "sha256": "1d022chhib61ghrf847f2w9baqiscpp1s2qvj9i84zmk7bndjvag"
   }
  },
  {
@@ -61353,8 +61480,8 @@
     20191022,
     1955
    ],
-   "commit": "4934c0560d2f63e6314b4584211a0cc0a7e671c4",
-   "sha256": "03hwvx3h64jj9nylmzpv2241b5fi97anhjjpwc5sjmfsq1wbf432"
+   "commit": "284d7bb285bd382be6c1936077de7e2246fa2374",
+   "sha256": "16jslrdzxlcl6s5jiylqfv48xrm7fqk765jwcgzayjl94939r22l"
   }
  },
  {
@@ -61757,8 +61884,8 @@
   "repo": "emacs-lsp/lsp-dart",
   "unstable": {
    "version": [
-    20201206,
-    1725
+    20210110,
+    15
    ],
    "deps": [
     "dap-mode",
@@ -61769,14 +61896,14 @@
     "lsp-treemacs",
     "pkg-info"
    ],
-   "commit": "8180a46ea8699c461a49904432492c7e4e1f6df8",
-   "sha256": "1ms87gzz7ai4ziaigsrpjn8a659yq5c4h1rs1s0f1gdb3qxk43zc"
+   "commit": "be9f979fa9cb098d064c3ab26d1f7ea7c65cbd23",
+   "sha256": "03g97sm3y5y1y8crwlc8kvpgrrljyym5yq6qz9llpwy8cg9srchw"
   },
   "stable": {
    "version": [
     1,
     17,
-    11
+    12
    ],
    "deps": [
     "dap-mode",
@@ -61787,8 +61914,8 @@
     "lsp-treemacs",
     "pkg-info"
    ],
-   "commit": "8180a46ea8699c461a49904432492c7e4e1f6df8",
-   "sha256": "1ms87gzz7ai4ziaigsrpjn8a659yq5c4h1rs1s0f1gdb3qxk43zc"
+   "commit": "be9f979fa9cb098d064c3ab26d1f7ea7c65cbd23",
+   "sha256": "03g97sm3y5y1y8crwlc8kvpgrrljyym5yq6qz9llpwy8cg9srchw"
   }
  },
  {
@@ -61850,15 +61977,15 @@
   "repo": "emacs-lsp/lsp-haskell",
   "unstable": {
    "version": [
-    20201210,
-    1702
+    20210108,
+    1332
    ],
    "deps": [
     "haskell-mode",
     "lsp-mode"
    ],
-   "commit": "592e883026288677f4042333b51efc7a40b9a68a",
-   "sha256": "1dar5iapnx55z8875sr05p4b9nklmqdx6vfxhisy2hsgkp8iq8fc"
+   "commit": "5d3f4814f6ac44547a62551472cc76fbaebcccf7",
+   "sha256": "0qak0vl9jicx9sv4sa2ash5agxxsx8qycp4jk3wxs96q5kjshf62"
   }
  },
  {
@@ -61920,8 +62047,8 @@
   "repo": "emacs-lsp/lsp-java",
   "unstable": {
    "version": [
-    20201105,
-    1758
+    20210105,
+    1625
    ],
    "deps": [
     "dap-mode",
@@ -61934,8 +62061,8 @@
     "request",
     "treemacs"
    ],
-   "commit": "f43b00acd86801aff76c9cdc01f9d7f4b83bf14f",
-   "sha256": "1xpjjz7m06yazlw7qp7i278f7v4a3n80kpcvck35ahg5ar8i111j"
+   "commit": "33364a268a61366f1a07596e9fe7bd0f6d73fd90",
+   "sha256": "0ii26773cm945z1s4vyfqgzjsizv1a9wiadgg3klnfz9748y93a4"
   },
   "stable": {
    "version": [
@@ -62046,26 +62173,26 @@
   "repo": "ROCKTAKEY/lsp-latex",
   "unstable": {
    "version": [
-    20200718,
-    928
+    20210110,
+    1914
    ],
    "deps": [
     "lsp-mode"
    ],
-   "commit": "a9a26a21bf16b9444021563d844719ace0c5c3b6",
-   "sha256": "1waysrxhihg099czr2hydsvipdm8kf1zxw725r84lv5363cijw0b"
+   "commit": "2140e65fc5d759cdf163128ef6ab15c246d6039b",
+   "sha256": "10qf62c6raqhikhmfrav6qhc1mj229mrabzs1swyc06sx1sgkiwf"
   },
   "stable": {
    "version": [
     1,
-    2,
+    3,
     0
    ],
    "deps": [
     "lsp-mode"
    ],
-   "commit": "a1376d3f4d4467aaf7fc5750c437e3edc91d2116",
-   "sha256": "044jivz2w6xs2kyjasndy00c0j9f63qf66s5wmkjjxbyamd7viwi"
+   "commit": "969846d5d0c9a9d1fc8deae30a0f664607f06e72",
+   "sha256": "1dz9yib9g7a5b1yipxjc6mqq9ffkpkm2icpj6xzanfdnc1ymj7c9"
   }
  },
  {
@@ -62119,8 +62246,8 @@
   "repo": "emacs-lsp/lsp-mode",
   "unstable": {
    "version": [
-    20201231,
-    1252
+    20210111,
+    1652
    ],
    "deps": [
     "dash",
@@ -62131,8 +62258,8 @@
     "markdown-mode",
     "spinner"
    ],
-   "commit": "51138a029cd2cb5b530ab0e98030e24b830da943",
-   "sha256": "0l8y3ypb8sl96vqrn8za1bdkkj1w1ip8nya75iqj4h0gcmcdw04z"
+   "commit": "df809cf4afca507761bdd5a85817d5258aef26c7",
+   "sha256": "14i3gwvf3adfp8f5kblmmvlyb9wj7s2kyscgpqr8k0zjhbj2ibj7"
   },
   "stable": {
    "version": [
@@ -62421,8 +62548,8 @@
   "repo": "emacs-lsp/lsp-ui",
   "unstable": {
    "version": [
-    20201209,
-    332
+    20210110,
+    1507
    ],
    "deps": [
     "dash",
@@ -62430,8 +62557,8 @@
     "lsp-mode",
     "markdown-mode"
    ],
-   "commit": "72034bdd65f66b43d10e6106e82dfa4718557e1a",
-   "sha256": "0dz2rz6fl87yr2jj324b8v1kw0kr4021lj245l60nqy5pnj7gz2y"
+   "commit": "fbe9a859f0b50097270ccf1314952de2d2039c12",
+   "sha256": "01xw3jpwffk5gg86s5n2i1jwn0xslc9bdbacfxy0iyrn6qp5jr1i"
   },
   "stable": {
    "version": [
@@ -62460,8 +62587,8 @@
     20201110,
     1250
    ],
-   "commit": "d2ff3045b9694293a302fa60d7bd5d97f2673156",
-   "sha256": "1g5wkprz33az2kp8w46343nhri82g4ib8jahqi4lpn507307gchz"
+   "commit": "9454aeeb665df360543b47e162f03276a16b01a5",
+   "sha256": "0ssqqhvc08g5917i4lmsr698zr57v9hpnbw67l1lx48ra4vr6fcr"
   },
   "stable": {
    "version": [
@@ -62875,8 +63002,8 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20201225,
-    4
+    20210105,
+    1030
    ],
    "deps": [
     "async",
@@ -62885,8 +63012,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "2fb44690b4de28ada77571b1a7acabbe7718fdbd",
-   "sha256": "1l6pl8wy1k9ywk45ywyjc11gbm6bjh8g3z1sd3bar21381dnm0w8"
+   "commit": "25f432551347468ce97b8b03987e59092e91f8f0",
+   "sha256": "0vxsh75xynpfkfvmyyz8x3rppbwr9rgk7zjfil2af2kzba3p27vl"
   },
   "stable": {
    "version": [
@@ -62966,15 +63093,15 @@
   "repo": "dandavison/magit-delta",
   "unstable": {
    "version": [
-    20200929,
-    1335
+    20210104,
+    1541
    ],
    "deps": [
     "magit",
     "xterm-color"
    ],
-   "commit": "b8526f890415374822514e488341d2b706d6bc2f",
-   "sha256": "1r809j0pj7lfv70dkqzgzahppzp0g5zsa3q18h68d35vanaicm2d"
+   "commit": "fc4de96e3faa1c983728239c5e41cc9f074b73a2",
+   "sha256": "0gyjsjjjdbns8vlbja8wvmba8sq85ah7cawqqm0xjinrpfrhh8b7"
   }
  },
  {
@@ -63225,15 +63352,15 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20200102,
-    2204
+    20210103,
+    1554
    ],
    "deps": [
     "libgit",
     "magit"
    ],
-   "commit": "c5e11811197ef8c667a605e5d9dd8ec77247bd13",
-   "sha256": "0i4la1sncgn2hgpgd26x0igc90q4c4jkgkng8la96hjaw09qsv23"
+   "commit": "25f432551347468ce97b8b03987e59092e91f8f0",
+   "sha256": "0vxsh75xynpfkfvmyyz8x3rppbwr9rgk7zjfil2af2kzba3p27vl"
   }
  },
  {
@@ -63381,14 +63508,14 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20201221,
-    2057
+    20210103,
+    1631
    ],
    "deps": [
     "dash"
    ],
-   "commit": "2fb44690b4de28ada77571b1a7acabbe7718fdbd",
-   "sha256": "1l6pl8wy1k9ywk45ywyjc11gbm6bjh8g3z1sd3bar21381dnm0w8"
+   "commit": "25f432551347468ce97b8b03987e59092e91f8f0",
+   "sha256": "0vxsh75xynpfkfvmyyz8x3rppbwr9rgk7zjfil2af2kzba3p27vl"
   },
   "stable": {
    "version": [
@@ -63971,11 +64098,11 @@
   "repo": "emacsorphanage/manage-minor-mode",
   "unstable": {
    "version": [
-    20200123,
-    1406
+    20210108,
+    1832
    ],
-   "commit": "0dfab46a728a21c91658ffcb14101b182cf1b403",
-   "sha256": "1c17r1vz6181plbhb5nh36q6r2rwkrxhy45xmk7rjghmdd765f2r"
+   "commit": "f4b37fffec7b6608a597e6a3f6900634802807b4",
+   "sha256": "0shk5n4a88r347h1fhayn0gzi242mc5b7i6b4aw0s63kw2yd4h6r"
   },
   "stable": {
    "version": [
@@ -64177,11 +64304,11 @@
   "repo": "minad/marginalia",
   "unstable": {
    "version": [
-    20201230,
-    1926
+    20210110,
+    2056
    ],
-   "commit": "3c8042845c62b565c211e11d54defa093153b715",
-   "sha256": "0vl1hb1drchqzxbvf6iil1q6sg6qw9yq8163jaz0cw5rjzjjafb2"
+   "commit": "09aaad9b01068481c71720058e9d828e0d87c806",
+   "sha256": "1j0k9ija5paidj7yvbagkkayz9bjwhia9yhmd2q4490ginbbxshs"
   }
  },
  {
@@ -64289,11 +64416,11 @@
   "repo": "jrblevin/markdown-mode",
   "unstable": {
    "version": [
-    20201220,
-    253
+    20210112,
+    1557
    ],
-   "commit": "e250a8465f805644d372c264eb0572f569d7f2a1",
-   "sha256": "0ffx65gq10i56bxcg4baffrhr2xj5vk1051cljvzlffcq56hx98g"
+   "commit": "3e380572a5177d0fa527c15efd15e340f53a923b",
+   "sha256": "1zhxw0cp95zy3qy9ai9k81zja5m31964nyyrjqzlywxx7zjk4x9g"
   },
   "stable": {
    "version": [
@@ -64661,16 +64788,16 @@
   "repo": "matsievskiysv/math-preview",
   "unstable": {
    "version": [
-    20201213,
-    646
+    20210108,
+    1121
    ],
    "deps": [
     "dash",
     "dash-functional",
     "s"
    ],
-   "commit": "61554599f839a6d00cd4037d373bfde7b280c1c3",
-   "sha256": "0mrrb5wf3drpd5ywacq3bj2kcvsijysb37p5asz5pmdpg8s8nr6v"
+   "commit": "6c83ab7c6e3df95e60e942a9017d0c218228d429",
+   "sha256": "1v32nip530j4lvvm9gsjr9f6i0p0i59lx3f3j32m25q0yvv4s8z6"
   }
  },
  {
@@ -65240,16 +65367,16 @@
   "repo": "DogLooksGood/meow",
   "unstable": {
    "version": [
-    20201231,
-    748
+    20210112,
+    700
    ],
    "deps": [
     "cl-lib",
     "dash",
     "s"
    ],
-   "commit": "9d745c8336a39dc1bd47aec4b3f9d2c034a0574f",
-   "sha256": "0s306wwns2zzpbw1008ga224mncc55jdbd31v9qp147wsnhd11s3"
+   "commit": "bfd5e52c826c27aab01aaded518179b1192a3620",
+   "sha256": "0w4aincibdfqcf9k3cgmsl054qx5rwhxcsqg8k676wg7b266wmrg"
   }
  },
  {
@@ -65263,8 +65390,8 @@
     20191025,
     851
    ],
-   "commit": "47ebe5e6186e70584ef5f92c9191bd7bbcb6c1da",
-   "sha256": "1vinlgqljdsv91dd5briak2v747fbml72xdgr859j6v514hap2rz"
+   "commit": "fc2f6e575077970dbabaac7643b820fcfd9d4f72",
+   "sha256": "0vm5rm4lym49nj4jk62s2inznkwx4gyrwlkgcz3q0qygylnn3r52"
   },
   "stable": {
    "version": [
@@ -65557,8 +65684,8 @@
     20201202,
     203
    ],
-   "commit": "cf20ca579120dd3a4126641a5bcc1dfc6289183c",
-   "sha256": "0041q1vxy6222ic8807yhxdxb0vsmzvndb9f50ymfx6zrjisydf7"
+   "commit": "b5ca49f83f0b178fab4683b8443083515caaa4c2",
+   "sha256": "0qv6gazz5p46y5p2wc0h9pa4qq45aqbzx2s54aq1vviwl8v9hpj7"
   },
   "stable": {
    "version": [
@@ -66157,11 +66284,11 @@
   "repo": "ayrat555/mix.el",
   "unstable": {
    "version": [
-    20200920,
-    1500
+    20210105,
+    1821
    ],
-   "commit": "8a2f8c2df0e1817190c4dc0d2d7c7b5e5407744a",
-   "sha256": "0r8b3v4vp46afw8q5v03aifd1kpap79qc4af84placrhy80kya2v"
+   "commit": "39a7d3e35769086c0008389b3975dd90b91b657c",
+   "sha256": "0f74wb9f1j47qc0xhhn23i8nrsyznhngwvdrg62ixdzdz9z0z5hh"
   }
  },
  {
@@ -66172,11 +66299,11 @@
   "repo": "jabranham/mixed-pitch",
   "unstable": {
    "version": [
-    20200916,
-    2311
+    20210103,
+    7
    ],
-   "commit": "d305108f9520e196b533f05d1dcc284cf535faaf",
-   "sha256": "0yx89is3g2m8af8vfsz5rgjmfmx7mfrxlffb1x6y4b8lh9l0k6dj"
+   "commit": "beb22e85f6073a930f7338a78bd186e3090abdd7",
+   "sha256": "1dhljrh44dsnixd8hbb11k6dgap8r8n7jknhfy2afdzq889fih74"
   },
   "stable": {
    "version": [
@@ -66647,11 +66774,11 @@
   "repo": "protesilaos/modus-themes",
   "unstable": {
    "version": [
-    20201231,
-    1237
+    20210112,
+    853
    ],
-   "commit": "cc61cc3d034f87a6a7a0dd6266c11c5c79d97981",
-   "sha256": "1ldj36rp2mjcblawvgq2xxx48bmpvy4j6ny3gwgrqj4ggjjmqjv3"
+   "commit": "fba8fb08544dd4a19fcc5c0b2ca50490bf4b10e9",
+   "sha256": "025ak5yvy2920djia1976p1fyxdkl27jyhgi4gdsg8c13yr0asqk"
   },
   "stable": {
    "version": [
@@ -66770,26 +66897,26 @@
   "repo": "jpablobr/emacs-monkeytype",
   "unstable": {
    "version": [
-    20201221,
-    1355
+    20210110,
+    513
    ],
    "deps": [
-    "quick-peek"
+    "scrollable-quick-peek"
    ],
-   "commit": "8a01436eda0f2174c0174af097591de76eda4d1b",
-   "sha256": "11p91p1w84rbvgvb8f9xj3r2nnr34i9ka5hvz82ri4cfx1hwr9hk"
+   "commit": "0e949d08198c0bd003f1d5c8cdceb7e36bef22f7",
+   "sha256": "0fgnfslhg10q96lyxfnpa7s8dvw5gjlll7p6qji2jfz3kncwhf5l"
   },
   "stable": {
    "version": [
     0,
     1,
-    4
+    5
    ],
    "deps": [
-    "async"
+    "scrollable-quick-peek"
    ],
-   "commit": "919b24f3b18d70be8c43e792a4e81476d76166cc",
-   "sha256": "0fgdx8zm6lbp8dn9wrfgpm146h7p1hmz0r32mwb5y9wvwkglvqla"
+   "commit": "0e949d08198c0bd003f1d5c8cdceb7e36bef22f7",
+   "sha256": "0fgnfslhg10q96lyxfnpa7s8dvw5gjlll7p6qji2jfz3kncwhf5l"
   }
  },
  {
@@ -67338,8 +67465,8 @@
     20200822,
     1229
    ],
-   "commit": "9ba59b64d53365c1fe93c1c245b4ec3e35bdadf0",
-   "sha256": "07fmvwlv77za6k67myfn297hx44j8dn47xsx8mw8xaw5gpin6d3c"
+   "commit": "1f4fa17372bd196e87042738a16ab08bf904bcbf",
+   "sha256": "180glmkk6wnq5pc02543phih1f71vpvykqkwxs2qv7s7dyf2qg58"
   },
   "stable": {
    "version": [
@@ -67465,15 +67592,15 @@
   "repo": "mpdel/mpdel",
   "unstable": {
    "version": [
-    20201026,
-    1123
+    20210107,
+    1303
    ],
    "deps": [
     "libmpdel",
     "navigel"
    ],
-   "commit": "e937fbe0b98774e711134f3fac230a9fc66ac106",
-   "sha256": "1qiwk3ahjhdc6ac3k81qjl5vjjsxm1hd7wnl7whk2zwj7k12zb9j"
+   "commit": "6682446c6263a79e79c55cf32c0efb066245feec",
+   "sha256": "0q84gml1g9zwchp4h3r0xvj1sc1ynx0s2drfkpd357br3fw8ivzf"
   },
   "stable": {
    "version": [
@@ -67777,8 +67904,8 @@
     20190609,
     812
    ],
-   "commit": "98110bb9c300fc9866dee8e0023355f9f79c9b96",
-   "sha256": "080s96jkcw2p288sp1vgds91rgl693iz6hi2dv56p2ih0nnivwlg"
+   "commit": "ccf85002b18fee54051dbfaf8d3931ca2a07db24",
+   "sha256": "1ysj9x9m1lxg1gy0z7y07qsi3g26qfqdwwa8kjkf40pchb2wxg0s"
   }
  },
  {
@@ -68015,11 +68142,11 @@
   "url": "https://hg.osdn.net/view/multi-project/multi-project",
   "unstable": {
    "version": [
-    20191117,
-    1203
+    20210105,
+    1229
    ],
-   "commit": "4045823d51f6330466b6ab83828b6c598ac817a0",
-   "sha256": "18z1mmmjq4xw238mw1417nlqv67qv07blz0lxhpl8m1wma4v96af"
+   "commit": "f71a56978a57ee5b08e75d01a5d6ec75f20cedba",
+   "sha256": "10fvwrd0l05lv05shrdl0cw1bg231djkz6gxlgccmdr97d01qwkl"
   }
  },
  {
@@ -68030,14 +68157,14 @@
   "repo": "sagarjha/multi-run",
   "unstable": {
    "version": [
-    20190507,
-    2349
+    20210108,
+    336
    ],
    "deps": [
     "window-layout"
    ],
-   "commit": "c6256b0cc2876c29faf381d8324b31b911045a27",
-   "sha256": "07nd7lwrnz9j54hq33c8ii1pipd472qfsdifg6fid7kca0rychif"
+   "commit": "13d4d923535b5e8482b13ff76185203075fb26a3",
+   "sha256": "0b5pym2dk4rhrcbn0kgiaf6mqpwa45zfi5k2vh0lfzv9b45nngzs"
   },
   "stable": {
    "version": [
@@ -68367,15 +68494,15 @@
   "repo": "agzam/mw-thesaurus.el",
   "unstable": {
    "version": [
-    20201212,
-    2250
+    20210106,
+    1857
    ],
    "deps": [
     "dash",
     "request"
    ],
-   "commit": "4117f49b9f40d119f9ed0888458ce5495510226e",
-   "sha256": "0i2r54rzvfiiap7vg2fx4py62xng7n9hjblih0ybb2b0saqmpvgd"
+   "commit": "cb0637bd3799820d6738f5d66b8bc2de2333e0e4",
+   "sha256": "1j5x1rfnxvghdmai7cv9sjqw1azq59pk8h5vm0krgnan2rpx5k4k"
   }
  },
  {
@@ -69589,8 +69716,8 @@
     20181024,
     1439
    ],
-   "commit": "68f971460bb21abd59dfe6253e35a55c3e1cfc64",
-   "sha256": "1isbay1i23jjw24a7nxjhsdhvnff2108gr98s90jfwwiymr1fp81"
+   "commit": "fb824d27b39e10acb97f9b105df2d9485a4677e9",
+   "sha256": "0sliljjiikgrl4b2cp21hnc1qv9rjb3alj4hk2h334iddcah1klh"
   },
   "stable": {
    "version": [
@@ -69952,16 +70079,16 @@
   "repo": "dickmao/nntwitter",
   "unstable": {
    "version": [
-    20201129,
-    2009
+    20210104,
+    1423
    ],
    "deps": [
     "anaphora",
     "dash",
     "request"
    ],
-   "commit": "94916ad8c3e3bf697855c58257f92cd697c9521a",
-   "sha256": "19dk7mkjpmmzbq26kdpz032g16jlj3b7mbmgi5px9rfa9qm0v8qw"
+   "commit": "174eb3bdb1339872b62fe2bf0c27d9a3eb142d27",
+   "sha256": "089zsy7f69h6kj6rckn5big2bfdn6hgdwamacsgsb8fpsvmy3ai9"
   }
  },
  {
@@ -69987,14 +70114,14 @@
   "repo": "emacscollective/no-littering",
   "unstable": {
    "version": [
-    20201222,
-    1537
+    20210108,
+    1350
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "96ed5b8ecad8bcdcd212aacd9957276be3cf128e",
-   "sha256": "00chkzpjcdll907vpzfzmf9p3jprisnr8i0h1x5gixidwbfc2whi"
+   "commit": "6e8950ad296c0f57d80d034eb0b7adf538c02906",
+   "sha256": "10zjxc6ipm9330awx7k9hzjf28qpnaw2rcz67dc0jbdgxkn16gl8"
   },
   "stable": {
    "version": [
@@ -70240,8 +70367,8 @@
    "deps": [
     "colorless-themes"
    ],
-   "commit": "92ae2775ac9ae2fd3d1172ffdf706e18db55963c",
-   "sha256": "06cp84bi3x33il119gfk8blikbqdmakvj7h64dr9crh0v11lg7ds"
+   "commit": "c1ed1e12541cf05cc6c558d23c089c07e10b54d7",
+   "sha256": "02ai9yf7h3i81bg01w8nb4kdrcc94ladbrkw9vg3p40w617mjwlb"
   },
   "stable": {
    "version": [
@@ -70296,8 +70423,8 @@
     20201225,
     1832
    ],
-   "commit": "0f37509cc7e92f2c09fcd7d7f3e2b477e4f29401",
-   "sha256": "1g3l7hyr8zcddwvcdjxmblzkw3dzrdhp8kc31j81m22g9napjxya"
+   "commit": "a12bf2a52a560cc27503add26e9c3087929b60ec",
+   "sha256": "1xwzxw9nfcm12zzgbndj4qzlx9mwxh4z57yyx1v6r3zzgr7qgcpn"
   },
   "stable": {
    "version": [
@@ -71255,8 +71382,8 @@
     "ess",
     "julia-mode"
    ],
-   "commit": "862f34da39faae87fc0900bb7006fb20fbd2b61a",
-   "sha256": "09gg0jbilrzz5fpvgkvig43k860044c0525y5lcgqns6gm0fs24h"
+   "commit": "b97ebf19c3d68ff946584e78ab7943f8a691ebe5",
+   "sha256": "1g9p3i6iwhgh6wj1k326lswms59nx4n1dyb7rr1qia1d0y3k1zym"
   },
   "stable": {
    "version": [
@@ -71968,8 +72095,8 @@
     20201204,
     945
    ],
-   "commit": "3910c34756adf38f35ccad9650d1454d2ba5f735",
-   "sha256": "0h8kwlwff76ry9rps83hgvsx4h8sf6nm9jjcj54z8q8r7j9sh276"
+   "commit": "aa7e9df7b2ea20c16f17a4f7c40e2a86b106b182",
+   "sha256": "06841x8adncyw5r3n8xv05mlsb1iv9i8klxf1pj3021b9nbhjkii"
   },
   "stable": {
    "version": [
@@ -72162,26 +72289,26 @@
   "repo": "oer/oer-reveal",
   "unstable": {
    "version": [
-    20201221,
-    909
+    20210107,
+    1519
    ],
    "deps": [
     "org-re-reveal"
    ],
-   "commit": "63a3b7744e1820bfc832f3f2ba03e7a9231e806d",
-   "sha256": "0yfx5brpf45v8nskfgxrflxw0bdjj4xbfvr48gncfs6np6s3w2fb"
+   "commit": "7edfa815105543a183b1503fa49531f77a713840",
+   "sha256": "09sl4bpd5k25cb82q57f39hb74hsilg9271zbs6nxvrshks23wy3"
   },
   "stable": {
    "version": [
     3,
-    11,
+    15,
     0
    ],
    "deps": [
     "org-re-reveal"
    ],
-   "commit": "4155e1b7d533cc107da74b4d6f463ed96b6dad39",
-   "sha256": "0pwpwxqd0mdp7dcir4yiigsybra1iv571ngn3yvprid8ji12h5sr"
+   "commit": "7edfa815105543a183b1503fa49531f77a713840",
+   "sha256": "09sl4bpd5k25cb82q57f39hb74hsilg9271zbs6nxvrshks23wy3"
   }
  },
  {
@@ -72836,11 +72963,14 @@
   "repo": "abo-abo/orca",
   "unstable": {
    "version": [
-    20201216,
-    950
+    20210105,
+    1749
+   ],
+   "deps": [
+    "zoutline"
    ],
-   "commit": "e2a20d6069b8217b5d9386ea15c0c56f40885c26",
-   "sha256": "0z60vi3qyagr43vnbh80ygcvxcr44pd183dhyacysqv0mif5bvrj"
+   "commit": "c50b98da70d08b27ad1751c57bc7edcf27cd1d79",
+   "sha256": "19kgyxq3dci44hayzli3z528vs3mxfpsa5443wxf5pfgr7lkc9c0"
   }
  },
  {
@@ -72851,11 +72981,11 @@
   "repo": "oantolin/orderless",
   "unstable": {
    "version": [
-    20200905,
-    2113
+    20210105,
+    448
    ],
-   "commit": "e56eeef6e11909ccd62aa7250867dce803706d2c",
-   "sha256": "1g4963snkp1gxlf5h1h5kjn4pj55f844ajzx4n5nhkws44sr6isg"
+   "commit": "cbc0109eac542ef4fe0be027af1c62c4bbf846ee",
+   "sha256": "0cp8yspghfbgy2nhcqw8irqyhphw4jdr36864m45ralzzxc6lqac"
   },
   "stable": {
    "version": [
@@ -73027,8 +73157,8 @@
     "ox-slimhtml",
     "request"
    ],
-   "commit": "43c3d6418cc91d3e6fe880d02fc498345bd11ae3",
-   "sha256": "1nbjxcasw14jvmn10cy0ch0k79r7lvaznnh504qq2nhbxkqz22n6"
+   "commit": "efa9e3aa2d768c00440f745192aba6672b28d086",
+   "sha256": "009n23gcgyfylp4q6igj67r606syq2r43s86g12xkl3vmc14929b"
   }
  },
  {
@@ -73223,14 +73353,14 @@
   "repo": "Kungsgeten/org-brain",
   "unstable": {
    "version": [
-    20201214,
-    822
+    20210108,
+    1512
    ],
    "deps": [
     "org"
    ],
-   "commit": "2f36f303e96e384e17d156e0d6489211808d4a36",
-   "sha256": "1dm672s30i31103wgp56dlwjb9gdc4g6jhjznz22s6rqrr6wkkhp"
+   "commit": "f7939ef5071895930eebccf490ea7cb25cc54b2c",
+   "sha256": "0lplrdy5432ckif94vl9phh07c6qfm8cxa1mjyn1dypn2sh8p9gi"
   }
  },
  {
@@ -73596,14 +73726,14 @@
   "repo": "abo-abo/org-download",
   "unstable": {
    "version": [
-    20200914,
-    1558
+    20210105,
+    1758
    ],
    "deps": [
     "async"
    ],
-   "commit": "42ac361ef5502017e6fc1bceb00333eba90402f4",
-   "sha256": "0cg4y7hy7xbq4vrbdicfzgvyaf3cjbx2zkqd4yl0y2garz71j99l"
+   "commit": "97bec7412e1a4d6e9031c7a0568d0f065cd9fd00",
+   "sha256": "0jb49q2ayhw1s2dnd323lqc7fy9k3sznxn4dv73s4945j8w2lqcc"
   },
   "stable": {
    "version": [
@@ -74163,14 +74293,14 @@
   "repo": "shg/org-inline-pdf.el",
   "unstable": {
    "version": [
-    20201229,
-    512
+    20210107,
+    940
    ],
    "deps": [
     "org"
    ],
-   "commit": "d1f0aae00adf7e64b8ddbb181eded6d811dd38c6",
-   "sha256": "0kyf4dqjs16m007ydl27x73scl4isy44n2x38585g592rqn25x6a"
+   "commit": "a449c614d63712cd55e8c38d4679667117c132c1",
+   "sha256": "0grsmhif0pmdsvc6lifxip1jh57h5him6ipzkr1rvbs5l47qndk7"
   },
   "stable": {
    "version": [
@@ -74246,14 +74376,14 @@
   "repo": "bastibe/org-journal",
   "unstable": {
    "version": [
-    20201222,
-    750
+    20210109,
+    913
    ],
    "deps": [
     "org"
    ],
-   "commit": "c0836483ae43e525bf7547b7a789d171eda84c84",
-   "sha256": "100w9z2kphxn3r1ybvvin8gcrfv4851niv2sapgqgsllyx0ql2nr"
+   "commit": "08d5fce95023c015372678d353388ad0dae8952b",
+   "sha256": "0f1826xi9z895a1wgnvvv5nqpi2r0l6f8h761zk8ng9j1rhkz865"
   },
   "stable": {
    "version": [
@@ -74365,14 +74495,14 @@
   "repo": "stardiviner/org-link-beautify",
   "unstable": {
    "version": [
-    20201230,
-    1243
+    20210112,
+    635
    ],
    "deps": [
     "all-the-icons"
    ],
-   "commit": "621ff93a7229cce9f6090cdabeb318e857278c4c",
-   "sha256": "1xic8fh8pnaw0xi1hcsn0xy7mc4d07cmw1zr6ncbk9df0vgz6agf"
+   "commit": "9e924c1f7a8d893b59e3a62e8731e1bceded5b08",
+   "sha256": "13q7l77nij20ybpgqch5waj5n1kggcbd9xr44lqzar6s00zxc47d"
   }
  },
  {
@@ -74620,14 +74750,14 @@
   "repo": "jeremy-compostella/org-msg",
   "unstable": {
    "version": [
-    20201229,
-    27
+    20210105,
+    2114
    ],
    "deps": [
     "htmlize"
    ],
-   "commit": "20aac1b7254627c393f3a9e52395ee4d3546d586",
-   "sha256": "0wvav4g1adqymn6viwf6jmwl41vb6cjkai4n80yk0v4lndw6b1pl"
+   "commit": "bb378c7942804b81ac9ddf4b14381cd9d84c993c",
+   "sha256": "0qmbajl91a6xcjgd9537cw6r75ahycwz77rzc7svsa0rhjji8sh9"
   }
  },
  {
@@ -74638,8 +74768,8 @@
   "repo": "akirak/org-multi-wiki",
   "unstable": {
    "version": [
-    20201212,
-    949
+    20210111,
+    1022
    ],
    "deps": [
     "dash",
@@ -74647,8 +74777,8 @@
     "org-ql",
     "s"
    ],
-   "commit": "8e38e1f3c06593b729f6401b6413856efd0264f4",
-   "sha256": "1jrlngyvbgy6ra59krgdn9gbfpg0aznaaridd95xkr6z78ad1ql7"
+   "commit": "c9005cbe4077cce3743b680dec97c11fa179bb36",
+   "sha256": "1428lky09cvlqdb8b9zf0x49cxmigrkhvhi391b2mj2qzgmjzcvm"
   },
   "stable": {
    "version": [
@@ -74756,8 +74886,8 @@
   "repo": "fuxialexander/org-pdftools",
   "unstable": {
    "version": [
-    20200929,
-    2241
+    20210110,
+    2132
    ],
    "deps": [
     "org",
@@ -74765,8 +74895,8 @@
     "org-pdftools",
     "pdf-tools"
    ],
-   "commit": "3c2b9a413eb841c781cfb49d8c343bf07aa0ad1f",
-   "sha256": "0hk6dldi7ccymypp6rrf370ccgps27yh6z53nhjbzc9phk1pkslm"
+   "commit": "812bbff3212097bb9f8d2acc4b25826ed45dde92",
+   "sha256": "1iaswir2fwbhnwlyi2a1h9azgfdsa8m5ydgyckf67a2y5ykwkwv7"
   }
  },
  {
@@ -74951,16 +75081,16 @@
   "repo": "fuxialexander/org-pdftools",
   "unstable": {
    "version": [
-    20200929,
-    2241
+    20210110,
+    2052
    ],
    "deps": [
     "org",
     "org-noter",
     "pdf-tools"
    ],
-   "commit": "3c2b9a413eb841c781cfb49d8c343bf07aa0ad1f",
-   "sha256": "0hk6dldi7ccymypp6rrf370ccgps27yh6z53nhjbzc9phk1pkslm"
+   "commit": "812bbff3212097bb9f8d2acc4b25826ed45dde92",
+   "sha256": "1iaswir2fwbhnwlyi2a1h9azgfdsa8m5ydgyckf67a2y5ykwkwv7"
   }
  },
  {
@@ -75064,8 +75194,8 @@
     "elnode",
     "org-present"
    ],
-   "commit": "ba7e07af3bd1142e310e868893b919286758a007",
-   "sha256": "1vzipij1wy3g1lh13igbmf16p16llgnm90ydjrr6mlb35d141i20"
+   "commit": "dc3be74c544efc4723f5f64f54b4c74b523f0bbd",
+   "sha256": "0axl2wbkgb5vd7dm471gxw45lxv8za6wfcai15rjrfbhlxckj7l9"
   }
  },
  {
@@ -75329,28 +75459,28 @@
   "repo": "oer/org-re-reveal",
   "unstable": {
    "version": [
-    20201231,
-    909
+    20210111,
+    1807
    ],
    "deps": [
     "htmlize",
     "org"
    ],
-   "commit": "8f31c73a8950b0e45f244f33274c8e5a32d7f757",
-   "sha256": "0gnz4vjj968x203j8z8gr98vf4ipgrq8abfmx0xll0i0gynpmyzf"
+   "commit": "7b536b497edc46e6231f33d2c1eea9cd9a7eabbb",
+   "sha256": "16kpprrcylrysbpqsz2k47q0qb1yjz9y7az71aik1nskinnml83v"
   },
   "stable": {
    "version": [
     3,
-    5,
+    6,
     0
    ],
    "deps": [
     "htmlize",
     "org"
    ],
-   "commit": "8f31c73a8950b0e45f244f33274c8e5a32d7f757",
-   "sha256": "0gnz4vjj968x203j8z8gr98vf4ipgrq8abfmx0xll0i0gynpmyzf"
+   "commit": "7b536b497edc46e6231f33d2c1eea9cd9a7eabbb",
+   "sha256": "16kpprrcylrysbpqsz2k47q0qb1yjz9y7az71aik1nskinnml83v"
   }
  },
  {
@@ -75361,15 +75491,15 @@
   "repo": "oer/org-re-reveal-ref",
   "unstable": {
    "version": [
-    20200624,
-    615
+    20210104,
+    1650
    ],
    "deps": [
     "org-re-reveal",
     "org-ref"
    ],
-   "commit": "d60e7b000e863c60485f866f14f552506317f5b4",
-   "sha256": "03p3fhrllrx42dzx4v2lc4w6bpw5wxgncd8mivg3lqhkm8sb5qwj"
+   "commit": "2379e224d6acfdba3ee6f0de72805cdfa6b8e0f8",
+   "sha256": "1467vskijg2n8k7fa2jj2hz8xr2s04r8a89521wmz54cza21g5j4"
   },
   "stable": {
    "version": [
@@ -75461,10 +75591,11 @@
   "repo": "jkitchin/org-ref",
   "unstable": {
    "version": [
-    20201230,
-    2020
+    20210111,
+    1838
    ],
    "deps": [
+    "bibtex-completion",
     "dash",
     "f",
     "helm",
@@ -75476,8 +75607,8 @@
     "pdf-tools",
     "s"
    ],
-   "commit": "5e6c1c7319adfdad6bd67debcf332a478e6812df",
-   "sha256": "1n08ssdq6m2k5721wgnbdniiyc4gp0g7rmxaw17plbkzj6x6qcbf"
+   "commit": "e7aab97a39839cec7ba016bb5caaa9f9288bf21f",
+   "sha256": "16j8qb985jzjflgbnvd521wavsz5pmyhqds991pp0v12awm0dq7j"
   },
   "stable": {
    "version": [
@@ -75603,8 +75734,8 @@
   "repo": "org-roam/org-roam",
   "unstable": {
    "version": [
-    20201225,
-    543
+    20210111,
+    1138
    ],
    "deps": [
     "dash",
@@ -75614,8 +75745,8 @@
     "org",
     "s"
    ],
-   "commit": "65c0f0dc8cc36261858c31b8c9d1a7fba4ed083c",
-   "sha256": "08m1lm091nkwmf1462yf7rqmsvxyb2x9qa3wbmr3q86wiw7i5pca"
+   "commit": "05a9bc44f2d158cc355c904382f2c7b079aeee15",
+   "sha256": "18s3qp671g28qy1qllnm4lay7mvyar8qcqqjn8yd3417gxwndqhh"
   },
   "stable": {
    "version": [
@@ -75675,8 +75806,8 @@
   "repo": "org-roam/org-roam-server",
   "unstable": {
    "version": [
-    20201213,
-    1924
+    20210109,
+    935
    ],
    "deps": [
     "dash",
@@ -75686,8 +75817,8 @@
     "s",
     "simple-httpd"
    ],
-   "commit": "93b673209d141953547fc0732506bb0efa68f804",
-   "sha256": "0dlw8997d1p6yvgnskimj5nkv1rv9fkf13k3prq0399y9mqyvh0x"
+   "commit": "c7793202e9929dc2a415482779141e7b429421ce",
+   "sha256": "1z29xngyxmq0pd8kfx6z8n8hps4apnffnsi8qc0hvmyhp197hkqc"
   },
   "stable": {
    "version": [
@@ -75732,19 +75863,20 @@
   "repo": "tyler-dodge/org-runbook",
   "unstable": {
    "version": [
-    20201229,
-    1905
+    20210102,
+    1627
    ],
    "deps": [
     "dash",
     "f",
     "ht",
+    "ivy",
     "mustache",
     "s",
     "seq"
    ],
-   "commit": "63cf17f35d81f78f9ce10f8c99288b978982d4dc",
-   "sha256": "16axy433zz8mvbvihj4ks4mq2wn28j2jg5b3vgi9mbrv1pybdm1l"
+   "commit": "a05dcf6b9674406a9d616b53b4f199a3f87b3f2a",
+   "sha256": "0bj91c8zz804zclhl5ay8k2sjw9pi9mrkrjcmcs2h36klcb1x4qn"
   },
   "stable": {
    "version": [
@@ -76173,15 +76305,15 @@
   "repo": "abrochard/org-sync-snippets",
   "unstable": {
    "version": [
-    20190318,
-    1744
+    20210111,
+    1726
    ],
    "deps": [
     "f",
     "org"
    ],
-   "commit": "50cefe5a37196ed1af3d330d6871c3b37fa90d41",
-   "sha256": "13d1adymxn3b579syyaszgg98h3kh3hwn97pdfzghfli1cd9fb9y"
+   "commit": "88f995dea188b8a645a3388c42b62a2bb88953d3",
+   "sha256": "1ggn4y6sczl08mzbnzgjixgl685c71wqqffmng4gl67fs6wr6lrv"
   }
  },
  {
@@ -77955,15 +78087,15 @@
   "repo": "jkitchin/ox-clip",
   "unstable": {
    "version": [
-    20191122,
-    237
+    20210112,
+    1746
    ],
    "deps": [
     "htmlize",
     "org"
    ],
-   "commit": "f5eac28734ea33d0b7a3dbe10b777907a91cf9f9",
-   "sha256": "05ndpkqr4kh2942ygjsa1w53056d60qvl0gmp30dxmzc57v0wb2x"
+   "commit": "d782d572c8684f313576d1bb63912654e42e65fc",
+   "sha256": "049a4azfls5l7l5wnwyj1380d5m5mhc5h56y742w8xpqdp18jbk4"
   }
  },
  {
@@ -78003,11 +78135,11 @@
   "url": "https://git.sr.ht/~abrahms/ox-gemini",
   "unstable": {
    "version": [
-    20201125,
-    1716
+    20210102,
+    1517
    ],
-   "commit": "5b50b6e8d1372955503f01f13ea5c02e4ca16af4",
-   "sha256": "00jkrnqbkh9nsbjpb7gykgdzzgcq73i4rya6pz4kjvqs76v4npnd"
+   "commit": "d88c10bcb10fc463fa5a2f6e29c8c94b75a314c0",
+   "sha256": "1f8kbg5vjd1k7fak3v56b77yk612j6vmzx4xzx3m2vq3f0nyxq29"
   }
  },
  {
@@ -78094,8 +78226,8 @@
    "deps": [
     "org"
    ],
-   "commit": "661eb223fd50b0f3bd683aba92d7fd661b78c2cf",
-   "sha256": "0kkqg5y0f4bnykv37nvccrq1v745xhj0bs2yknvdji7kx8fs9lns"
+   "commit": "6bc8ee08023695fa167ac0ddf1fc61e1975fa1ce",
+   "sha256": "0sb4ms9wd6085g6c6kfjm4bk9z1z02l8dbn15xs9axzksk4zcq6x"
   },
   "stable": {
    "version": [
@@ -78864,14 +78996,14 @@
   "repo": "melpa/package-build",
   "unstable": {
    "version": [
-    20201231,
-    1321
+    20210112,
+    2058
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "126565141704faaad428bc82ca4379701d0c7c04",
-   "sha256": "1advai81xwvahilbj11g2g3rhxzxi7nmfpaq5dlm8g6qi5814n1x"
+   "commit": "35650f45063cf5f028ec406ded222f6bc59058f1",
+   "sha256": "08n8riq4vgaxgicns025mv1msw9vp8s25d82wa6c6ca3v9fdlvam"
   },
   "stable": {
    "version": [
@@ -78908,15 +79040,15 @@
   "repo": "purcell/package-lint",
   "unstable": {
    "version": [
-    20200906,
-    512
+    20210111,
+    341
    ],
    "deps": [
     "cl-lib",
     "let-alist"
    ],
-   "commit": "05596996286089acc7693b700c7c31780439e39f",
-   "sha256": "09ngfyh3l6shqmxzaaidr73r2j7am9il6wimvc4w1lbfvfxdjq7x"
+   "commit": "348b15a1da1d62dee378b33971e39758b96c6575",
+   "sha256": "0zj7qxb3b0yrrfwa8n9hhzrnsyh9msf38glmn8r087p27x0ifwzr"
   },
   "stable": {
    "version": [
@@ -78939,14 +79071,14 @@
   "repo": "purcell/package-lint",
   "unstable": {
    "version": [
-    20191116,
-    45
+    20210110,
+    2231
    ],
    "deps": [
     "package-lint"
    ],
-   "commit": "05596996286089acc7693b700c7c31780439e39f",
-   "sha256": "09ngfyh3l6shqmxzaaidr73r2j7am9il6wimvc4w1lbfvfxdjq7x"
+   "commit": "348b15a1da1d62dee378b33971e39758b96c6575",
+   "sha256": "0zj7qxb3b0yrrfwa8n9hhzrnsyh9msf38glmn8r087p27x0ifwzr"
   },
   "stable": {
    "version": [
@@ -79112,19 +79244,19 @@
   "repo": "purcell/page-break-lines",
   "unstable": {
    "version": [
-    20200305,
-    244
+    20210104,
+    2224
    ],
-   "commit": "34cd91d841e5334c6966e25fbfd971a2dfbcee69",
-   "sha256": "0lakwlr9azqkxbh38vak2299m88073ylmza7vjfhdzr9dy1cnxq0"
+   "commit": "69caea070379f3324c530e96e06625c3cd097cb9",
+   "sha256": "0plfyzmh93x1r3zgfjyx23cc7vi1pcniipclzlms1iwfkl7zsqvp"
   },
   "stable": {
    "version": [
     0,
-    11
+    14
    ],
-   "commit": "67b5928a7f14568baf2716b5741e13659a86b9ea",
-   "sha256": "1wp974716ih2cz9kdmdz7xwjy1qnnfzdzlfr9kchknagw8d9nn12"
+   "commit": "69caea070379f3324c530e96e06625c3cd097cb9",
+   "sha256": "0plfyzmh93x1r3zgfjyx23cc7vi1pcniipclzlms1iwfkl7zsqvp"
   }
  },
  {
@@ -79219,16 +79351,16 @@
   "repo": "abo-abo/pamparam",
   "unstable": {
    "version": [
-    20201228,
-    1117
+    20210105,
+    1513
    ],
    "deps": [
     "ivy-posframe",
     "lispy",
     "worf"
    ],
-   "commit": "66827c3fe86a3e50aa2d594e80cccc0fc1064f3b",
-   "sha256": "09yawvlhgb03077q1ypjizccps4bjr3vizgbjch4gjxvg14j9948"
+   "commit": "0ba91149095bee8c43688c68f83f4d365fbe6771",
+   "sha256": "0459qqhra9zx9klw89s5hjbka1kdh1nvhl6wc7igfklglzw0d7zs"
   }
  },
  {
@@ -79877,14 +80009,14 @@
   "repo": "pjones/passmm",
   "unstable": {
    "version": [
-    20181130,
-    1612
+    20210109,
+    8
    ],
    "deps": [
     "password-store"
    ],
-   "commit": "b25a92048c788a8477cc5ffe14c0c4a4df19d79a",
-   "sha256": "1jg2rs010fmw10ld0bfl6x7af3v9yqfy9ga5ixmam3qpilc8c4fw"
+   "commit": "d78d1bf4f397180d2256248df589f33aafb4c8b4",
+   "sha256": "0r2nj2p6kx40lhmsv06xsyylj5b9lqji32rc4ipr1biaai52w2b6"
   },
   "stable": {
    "version": [
@@ -80582,14 +80714,14 @@
   "url": "https://git.sr.ht/~yoctocell/peertube",
   "unstable": {
    "version": [
-    20201222,
-    1655
+    20210101,
+    1007
    ],
    "deps": [
     "transmission"
    ],
-   "commit": "3ce0df17465bcf4ed1a478f7346dbd8a1a2363af",
-   "sha256": "1p4phw90l91c6xax187011n1n45byyf1pjvsd7mlz0gif78lqz6h"
+   "commit": "bb529db154596e86327829edbd7144b67cf72255",
+   "sha256": "1vqlz6s57cqhbmxc9733crhb1z91lrhm0xmwfsq3yb30nfdwlyyb"
   }
  },
  {
@@ -80869,25 +81001,25 @@
   "repo": "nex3/perspective-el",
   "unstable": {
    "version": [
-    20201218,
-    4
+    20210104,
+    2243
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "94830c4fc18ac460a217be7c46da4272b2217f43",
-   "sha256": "1prymf64fhn69mzwnhqnxlid6b7mz0zgxcsc1q5jcbmgns5qm382"
+   "commit": "2f2b59e693f08b8d9c81062fca25e6076b6e7f8d",
+   "sha256": "04r5h5zs5r6s22p5ynhpr860r2r552z9pyf4kbabfg1gz9jag7yp"
   },
   "stable": {
    "version": [
     2,
-    13
+    14
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "1eb46847ea563e213e21e65ec65892e37aeda577",
-   "sha256": "17ldps10ap0yz3z9smdf4cr35xw3wscmqphad8d9ddd2jbqin6xg"
+   "commit": "2f2b59e693f08b8d9c81062fca25e6076b6e7f8d",
+   "sha256": "04r5h5zs5r6s22p5ynhpr860r2r552z9pyf4kbabfg1gz9jag7yp"
   }
  },
  {
@@ -81360,11 +81492,11 @@
   "repo": "emacs-php/php-mode",
   "unstable": {
    "version": [
-    20201120,
-    1807
+    20210103,
+    1738
    ],
-   "commit": "7e5722c8854d7465c93765653e6ec0897fb7cc7b",
-   "sha256": "0f4i76rbrhgmq4ba7r560yj0xnlmhv46inlp83bwl7cbcy1r679n"
+   "commit": "8cdc727e6d4eef81655b90574784e9540f407cda",
+   "sha256": "1v09ldgdjayj66q8vn97n6hh0zqk3pxqg100ibbcyz6vfrsa5pdm"
   },
   "stable": {
    "version": [
@@ -81683,11 +81815,11 @@
   "repo": "johanclaesson/picpocket",
   "unstable": {
    "version": [
-    20180914,
-    1819
+    20210103,
+    2315
    ],
-   "commit": "6fd88b8711c4370662c0f9c462170187d092a046",
-   "sha256": "1mdzzxf7xm7zwrpnqqxa27d1cr31pd72d7ilbwljv13qp177a3yw"
+   "commit": "fa3a49f011b5ae139728548fec7375743f61c7c7",
+   "sha256": "1vb358jyfs3px70ah60dmlz5azdfkva9xrw3mgrr4060vcy7w4q1"
   }
  },
  {
@@ -82098,11 +82230,11 @@
   "repo": "juergenhoetzel/pkgbuild-mode",
   "unstable": {
    "version": [
-    20201230,
-    1310
+    20210111,
+    1508
    ],
-   "commit": "284c78151a73b4813e8d0ff329456826a9fb5622",
-   "sha256": "1hpnydm6c4rw01cmph16d9rqlnb377v9l9r3gcbj4axfnffgr4py"
+   "commit": "4d7c9f154652fbaa627899566c026c0c941bb146",
+   "sha256": "1gnlmwasci438d3j3fh6ivsdzb65lpjk87xx93hfzmg6wfas3j85"
   },
   "stable": {
    "version": [
@@ -83225,11 +83357,15 @@
   "repo": "TatriX/pomidor",
   "unstable": {
    "version": [
-    20200722,
-    1402
+    20210111,
+    919
    ],
-   "commit": "60da23c97c30e08254a914dca411b2e3fd639c99",
-   "sha256": "19a5155gxz97yqhfxp48d6lnhh0qqai4pd5rg1xy79mq0hxy31p7"
+   "deps": [
+    "alert",
+    "dash"
+   ],
+   "commit": "52134701fa76b12252b06c9d6fd4e8665596a95a",
+   "sha256": "1h94dgjcbpd6vr1wgvajx7d0ikz5jl4zdmxjgqzff0cg2vqin3r6"
   },
   "stable": {
    "version": [
@@ -83249,11 +83385,11 @@
   "repo": "baudtack/pomodoro.el",
   "unstable": {
    "version": [
-    20190201,
-    2152
+    20210111,
+    1934
    ],
-   "commit": "6cd665ceeaca1f70954aa4caef6f085179f94c69",
-   "sha256": "08z2nja3bhjgg6k7bb0cr8v02y8gaxkmxmfcvvgiixw3kfrnkpwn"
+   "commit": "662b1f176d6faddd07be32ee6eb974ca02d5ec03",
+   "sha256": "02iji913mh03hdlzdl4m7lfzzqp3p7437cay5mn8ba4prpqqz76j"
   }
  },
  {
@@ -83400,14 +83536,14 @@
   "repo": "auto-complete/popup-el",
   "unstable": {
    "version": [
-    20200610,
-    317
+    20210108,
+    1821
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "13364d7674535db225789b03da766746734a4f28",
-   "sha256": "0glwyrks761kpan3ff6a60mqd1hk11yd7rim1fanycmp711k610q"
+   "commit": "bd5a0df7e5bc68af46eef37afe9e80764a1d4fd8",
+   "sha256": "1y9wv5c9x1rsfdhh3r7mah7yyx2cs7asjzhgsn1pbq7zdjpv5p0p"
   },
   "stable": {
    "version": [
@@ -83646,11 +83782,11 @@
   "repo": "tumashu/posframe",
   "unstable": {
    "version": [
-    20201224,
-    2318
+    20210111,
+    44
    ],
-   "commit": "ae8ac91744010c8975f07cf18282f58ce56605d0",
-   "sha256": "1y6d4h0lzgg9xmhswkd0d7rjrqs08mpngylqypycqn90rz0gb6hd"
+   "commit": "3543f1616a6a27a9156403d8677f04ec2f7fc129",
+   "sha256": "046vc10rwnmzwi85nlj8fxjgy48jhyigwpvw1skn0g1q7ximhdqr"
   },
   "stable": {
    "version": [
@@ -83929,11 +84065,11 @@
   "repo": "raxod502/prescient.el",
   "unstable": {
    "version": [
-    20201214,
-    230
+    20210101,
+    2227
    ],
-   "commit": "2af94ce194f9b8d7087f7b49ecd986083f7eb753",
-   "sha256": "19wwnl72gh4ar2q6gcp6k6n4gdvamdjj6lgc0n4mk7j1qrylp3hf"
+   "commit": "42adc802d3ba6c747bed7ea1f6e3ffbbdfc7192d",
+   "sha256": "0v12707jwd2ynk8gp3shgarl6yp3ynal7d4jzds6l2lknr6wi50w"
   },
   "stable": {
    "version": [
@@ -84563,14 +84699,14 @@
   "repo": "bbatsov/projectile",
   "unstable": {
    "version": [
-    20201227,
-    1430
+    20210104,
+    1216
    ],
    "deps": [
     "pkg-info"
    ],
-   "commit": "1f2887696ec4fa7ecc005f258da276c445db039c",
-   "sha256": "05xrf805slj793mszkzgckhcwf13lbkr4ns2rkqw59cclj3yly1l"
+   "commit": "c31bd41c0b9d6fba8837ebfd3a31dec0b3cd73c6",
+   "sha256": "10pibv07mb3mwmz6r2kmd7xdz5rly7hfbxvhmxd536zbr2s9rr1j"
   },
   "stable": {
    "version": [
@@ -84994,11 +85130,11 @@
   "repo": "ProofGeneral/PG",
   "unstable": {
    "version": [
-    20201226,
-    2208
+    20210110,
+    1959
    ],
-   "commit": "2d94aa0aabf0aa7087f8833e1c61d95a034e2d13",
-   "sha256": "0gbh8cpz4cd03892jg1rfl2azs3ahbbk7mcsq3pwczf7v4vllqkl"
+   "commit": "0d731606bee81b2d73895a23b69e84796ea7e4e7",
+   "sha256": "1j0fhd5cmhx6h3hnk2xb30hn6sxfp1js3zgldqpvk4qrws5vs25h"
   },
   "stable": {
    "version": [
@@ -85101,8 +85237,8 @@
     20200619,
     1742
    ],
-   "commit": "635156e40637d65650e91a21afec10ad8fac5c19",
-   "sha256": "1xkjb57rbrrhy5fidfmqjhij891i4k3j0cm900464z44s9mq2ypf"
+   "commit": "468bc193ec155756bccf2b2d9eeb8e003d95ce31",
+   "sha256": "0vp57802im4smywk84ad991mdh78hwbcm3yvd22n4yfspmr0lz7j"
   },
   "stable": {
    "version": [
@@ -85257,15 +85393,15 @@
   "repo": "thierryvolpiatto/psession",
   "unstable": {
    "version": [
-    20201111,
-    1424
+    20210102,
+    1856
    ],
    "deps": [
     "async",
     "cl-lib"
    ],
-   "commit": "4856442966f94fd2da486993a8d3e07f190d971f",
-   "sha256": "12vip32c6pszrvvnfd9k1mngmd4qzh5wvpc3ykjcil1f4mdfnlar"
+   "commit": "a3fbcbb94a41450c9a5fdbea3b4ac2134c2aa082",
+   "sha256": "1w0ifzmd35c9rrc1vwas63hz7f1l8w0dlzwikmiiza6jy51qn9dd"
   },
   "stable": {
    "version": [
@@ -85363,14 +85499,14 @@
   "repo": "nbfalcon/ptemplate-templates",
   "unstable": {
    "version": [
-    20201129,
-    1306
+    20210109,
+    2155
    ],
    "deps": [
     "ptemplate"
    ],
-   "commit": "40cf3031f0fb5bbb75e1f35db3186fd1aabe7262",
-   "sha256": "046wmvhj5bf68klb4gzb0ijgib89pw2hmm9yrykpi8c8fnvzgdb0"
+   "commit": "26f1e4d40ac0e89e82c3210591064770f86490bf",
+   "sha256": "1yjigz22laz0f5m10kcslhg184lsqsfr72samk59l13jpnr676qg"
   }
  },
  {
@@ -85559,14 +85695,11 @@
   "repo": "purescript-emacs/purescript-mode",
   "unstable": {
    "version": [
-    20200708,
-    827
-   ],
-   "deps": [
-    "cl-lib"
+    20210109,
+    244
    ],
-   "commit": "154ad16b61fb9dec83a6c863ffaf92638278f00f",
-   "sha256": "14046nryg870s366j6hxqpwza0y057hxaiq3kwlnpf1avlzdwhib"
+   "commit": "8410baff69ba934b64d78340c7fd20aa1e67dbfb",
+   "sha256": "1gc5rg5rggljmcfz93kz03fy21455nvp7vz79pknqyf8k67aah4h"
   }
  },
  {
@@ -85961,8 +86094,8 @@
   "repo": "tumashu/pyim",
   "unstable": {
    "version": [
-    20201130,
-    309
+    20210109,
+    1118
    ],
    "deps": [
     "async",
@@ -85970,8 +86103,8 @@
     "pyim-basedict",
     "xr"
    ],
-   "commit": "e9b46009c0e80f45ad95c64237bf69cb28dc12e7",
-   "sha256": "06ahzyi2h353xj17mzsm9fxmkc6cyzd1mjzmvqfw8cyv538nijc0"
+   "commit": "09a3b590cd83bf94b92ea772765db581e3aeb2f1",
+   "sha256": "0v5b7p8icn9gvdqmbh7xy79xnqi80qhskg00ag8zabmg624mpn2x"
   },
   "stable": {
    "version": [
@@ -86038,14 +86171,14 @@
   "repo": "tumashu/pyim-wbdict",
   "unstable": {
    "version": [
-    20200910,
-    1445
+    20210111,
+    923
    ],
    "deps": [
     "pyim"
    ],
-   "commit": "8b1f0dfa1c5f5f8e5fb110a0963603ee08d60932",
-   "sha256": "11y4xa27w8n16181bddxs8w5p7r2mk38l19id69w2xvvaqa36prf"
+   "commit": "62a1bd8b6070463e872137cf8eba50122b180e2c",
+   "sha256": "03zh5sdqc32q8an8k59csc95sczcs38ganxrg3lp2i2vn5ykza7h"
   },
   "stable": {
    "version": [
@@ -86117,8 +86250,8 @@
     20200503,
     1624
    ],
-   "commit": "3a065a16f0826f3d46025209b11d30a1fd5b3b49",
-   "sha256": "1p9q5bnkv7jwy4f7d0fq6c72z7qqcl7vwgq55wh46pzhnrvl4f3d"
+   "commit": "168bee7f23d9956c12b419b18aa9f5974151e3d7",
+   "sha256": "00y3klba3m1j43mfggh7pvy93khk1ga1lyb98r5mlfffrymvr209"
   }
  },
  {
@@ -86383,8 +86516,8 @@
   "repo": "wbolster/emacs-python-pytest",
   "unstable": {
    "version": [
-    20201120,
-    2106
+    20210111,
+    1046
    ],
    "deps": [
     "dash",
@@ -86393,8 +86526,8 @@
     "s",
     "transient"
    ],
-   "commit": "4a1c4c8915c12e540d41aae1d4e326a2362da541",
-   "sha256": "11hzh86mmi4hwiwnq1nfn6lizjk3pghi8j4m4cgam2zikapxq0wi"
+   "commit": "3fadf1f8bc363d57c54eedd1bf98e6d9db9f0a62",
+   "sha256": "0ij72rjf3qnsbg3zripxyx3lwzliplm24pfrg867dr6lxczkxwv2"
   },
   "stable": {
    "version": [
@@ -86678,11 +86811,11 @@
   "repo": "quelpa/quelpa",
   "unstable": {
    "version": [
-    20201022,
-    638
+    20210101,
+    937
    ],
-   "commit": "6aceac05fb8ab23838adc0d5956c0fc439cc84ce",
-   "sha256": "1f0wqrqqal6a4grcgxxxn0h6bv7riqhi2gcdh0rnwb19qdaqczdn"
+   "commit": "42835119977a6512274d8337e866479af4f26dec",
+   "sha256": "1qqzkk3ym4p3q8b33szmww4ixp1sjmirihnvkgmvfpv0rrc15icc"
   },
   "stable": {
    "version": [
@@ -86974,15 +87107,15 @@
   "repo": "greghendershott/racket-mode",
   "unstable": {
    "version": [
-    20201220,
-    1343
+    20210110,
+    1607
    ],
    "deps": [
     "faceup",
     "pos-tip"
    ],
-   "commit": "6ec7c4c17b2cd7603df6d0e267d99edbdde65794",
-   "sha256": "19gsxwxdmzis97v7m035abrg028qn5rjsjbwy21mhh3kq0anzryg"
+   "commit": "871aff8dc5a4bbc6f1d760fdbceb1f71fcf70b1f",
+   "sha256": "1z8lxaj24ykpa27y6v5zjwmdnaxhd7m8my5q7yxr4inlzyhhgckp"
   }
  },
  {
@@ -88206,8 +88339,8 @@
     20201219,
     1739
    ],
-   "commit": "1f46a5ca366f0320dcd5ef9ee84de6e14e162101",
-   "sha256": "1jixzkswqa8zbj3jf0m8jh5964ffjflm92iwjq7b7py6hyq2ksnk"
+   "commit": "54d9914b270975e92fec56bcb3911c7335aeed7d",
+   "sha256": "1v2maw9jpvvfv6a6qkh3nasshf3pjzbqpyxsarhk2054d982qy5c"
   }
  },
  {
@@ -88401,8 +88534,8 @@
     20200814,
     435
    ],
-   "commit": "45c0add95025f53ca644a6c8b9afa05b2da3c474",
-   "sha256": "1dfn7c3gpavpiwd73v2pasd8wd8b62dczhg9iv1cgh8vaqlsf92x"
+   "commit": "5aa8c1867950b9b2ba6e583271f9c0d715853c5a",
+   "sha256": "1aypb17k408i4lg9v3fnb5q2n8m3iry4ca4c7axjbvax09dawznk"
   },
   "stable": {
    "version": [
@@ -89153,8 +89286,8 @@
     "f",
     "s"
    ],
-   "commit": "29240e4845a44d10134652b427580301318f1288",
-   "sha256": "0ckaq8z38mj17abzarvq0awsqvwnff22mxa6pgsl7ks67hzq5kb4"
+   "commit": "8163bcd16417b7c600ebc1f8142414da2b839f4d",
+   "sha256": "1hpvv4aak164bld7m2613c501cn7z4y73cnaxg2fnpwijgyyqaxq"
   },
   "stable": {
    "version": [
@@ -89454,8 +89587,8 @@
   "repo": "DogLooksGood/emacs-rime",
   "unstable": {
    "version": [
-    20201227,
-    717
+    20210110,
+    1153
    ],
    "deps": [
     "cl-lib",
@@ -89463,8 +89596,8 @@
     "popup",
     "posframe"
    ],
-   "commit": "c797c443886aca6083737a3644e45af51f5b6760",
-   "sha256": "12r94srq41sxnss4b9bqvgccmvmzjgy3hgncb5p4vq26iln2cbxm"
+   "commit": "88efb918d50bed46b2a8948a52293eba8fffdcac",
+   "sha256": "0zv9fm1iyclljyp54ynswd3971dmiaqq32ivfhvmn3mzz5h8xals"
   },
   "stable": {
    "version": [
@@ -90203,19 +90336,19 @@
   "repo": "purcell/ruby-hash-syntax",
   "unstable": {
    "version": [
-    20200304,
-    2214
+    20210106,
+    224
    ],
-   "commit": "d64036278dcfb4fa0603e6697142e02c2876f634",
-   "sha256": "02s494r9iy47jd74cd0z1dz1igh8rw2jbyybahy9pivmcn7fnqkr"
+   "commit": "d458fb5891e0da85271b1cba3ee0ee69ea66a374",
+   "sha256": "02bjxsi8vbpadwjlhkdgpm4bi091ry9rdvzwnqsr4lh0z7f0ab76"
   },
   "stable": {
    "version": [
     0,
-    6
+    7
    ],
-   "commit": "89fc364a837d7a78ecce34380f09c073a83e30e0",
-   "sha256": "1nwf3681fa6lfqr14n9wihckpi220hvamv1ppzmrhn4k49vxljy8"
+   "commit": "d458fb5891e0da85271b1cba3ee0ee69ea66a374",
+   "sha256": "02bjxsi8vbpadwjlhkdgpm4bi091ry9rdvzwnqsr4lh0z7f0ab76"
   }
  },
  {
@@ -90487,8 +90620,8 @@
   "repo": "brotzeit/rustic",
   "unstable": {
    "version": [
-    20201219,
-    1952
+    20210103,
+    1235
    ],
    "deps": [
     "dash",
@@ -90501,8 +90634,8 @@
     "spinner",
     "xterm-color"
    ],
-   "commit": "25d14f1794e55b7ceba4f7560c1fc27b53bcc32d",
-   "sha256": "0vvqlsmi9idkirz5i1clffrh0jcliigplbib7ayjwpyrbqqlacpx"
+   "commit": "4570312648cb8d4788f4fe749d67c0fce2de42e4",
+   "sha256": "1l6b0ljr6xwpjq46qgna2brprj81ppxwzhaj5s1xbwffzi67dc1z"
   }
  },
  {
@@ -90975,8 +91108,8 @@
     20200830,
     301
    ],
-   "commit": "4cfbf9985ed25b8ed919d0e59d5af31acdcbe21a",
-   "sha256": "0a6c6d0gq1v21nxdjrxnbhhfag6lfx452vxjb67syibiplbigndj"
+   "commit": "0f79135ef8d53d638012d4fd2bbc1b0f7bc22c04",
+   "sha256": "076hzca4ia0q8hv45i30k2h9g1m11iaimxhafs87a7hp2cmn7r9v"
   }
  },
  {
@@ -91366,6 +91499,39 @@
    "sha256": "0mgc3wc1kga7n3zwy7i338vdxy0nfhv61ra9708lc14rx6zjwk9f"
   }
  },
+ {
+  "ename": "scroll-on-jump",
+  "commit": "824ab5881f045a43056d9b143cc59267c43aec81",
+  "sha256": "03ra46xclmxrygpbbf05j9rx2q8qx70cxsqmhygqad5ij75h253k",
+  "fetcher": "gitlab",
+  "repo": "ideasman42/emacs-scroll-on-jump",
+  "unstable": {
+   "version": [
+    20210103,
+    2120
+   ],
+   "commit": "69c86542a148222a7571506a2515fc52529d209d",
+   "sha256": "00qddxcax55pmfai7083w08mgz6c3876jb5p7fas4j5h417c09yb"
+  }
+ },
+ {
+  "ename": "scrollable-quick-peek",
+  "commit": "bd3e8860d02fcc30ee9692e09cd6492e164c0ec5",
+  "sha256": "09p63w6chb075agw1k90yg1xka5c6bjyhf70w534pik4jzm42lii",
+  "fetcher": "github",
+  "repo": "jpablobr/scrollable-quick-peek",
+  "unstable": {
+   "version": [
+    20201224,
+    329
+   ],
+   "deps": [
+    "quick-peek"
+   ],
+   "commit": "3e3492145a61831661d6e97fdcb47b5b66c73287",
+   "sha256": "0gca860rhvcdjgm6k5pm6spznhg4787dqyjzfixvnffd5l93lcvc"
+  }
+ },
  {
   "ename": "scrollkeeper",
   "commit": "d9ad5b16ff61c1f8ba1e030ee0988aa51a437022",
@@ -91731,11 +91897,11 @@
   "repo": "raxod502/selectrum",
   "unstable": {
    "version": [
-    20201226,
-    1908
+    20210112,
+    1945
    ],
-   "commit": "4106b216f9b3ccf8960abe89fb9863c570a6f376",
-   "sha256": "045khkm5b62yagvw0588mmj91b6qapjmp7pzmj0x5i622k83zdxn"
+   "commit": "95ec10ead32a229bf392cd629a79b5683085bd4e",
+   "sha256": "159asv71ja4hpdzmc23q6j2c4ffdbr176bg311gmg7ivqalmi3jl"
   },
   "stable": {
    "version": [
@@ -91761,8 +91927,8 @@
     "prescient",
     "selectrum"
    ],
-   "commit": "2af94ce194f9b8d7087f7b49ecd986083f7eb753",
-   "sha256": "19wwnl72gh4ar2q6gcp6k6n4gdvamdjj6lgc0n4mk7j1qrylp3hf"
+   "commit": "42adc802d3ba6c747bed7ea1f6e3ffbbdfc7192d",
+   "sha256": "0v12707jwd2ynk8gp3shgarl6yp3ynal7d4jzds6l2lknr6wi50w"
   },
   "stable": {
    "version": [
@@ -92706,8 +92872,8 @@
     20201021,
     552
    ],
-   "commit": "085de54acae027e7f0d0b9bf34d3142993234fd3",
-   "sha256": "14klj49iwykqj1j1q03fvhpj44fg0h4rzh0mbn7xzm4iv0z3222c"
+   "commit": "f29aadae07bd58689720271b1f6538edfec5c476",
+   "sha256": "130ydwzpzw4s4h3jhh5h066iib7s9c8xa43imvlvcqs3vghp7p1x"
   }
  },
  {
@@ -92795,6 +92961,21 @@
    "sha256": "0yy97yzc8v1h0vjpm6zbrdwy8sd931mscrbrq1svvv2y227s4ffl"
   }
  },
+ {
+  "ename": "show-font-mode",
+  "commit": "c93262f233f73417528e1d4ec254d1c39970a994",
+  "sha256": "1yv2b9p7ccv21fznl0j4jxd2gzxhahbisacany0p18v1fbkj9njf",
+  "fetcher": "github",
+  "repo": "melissaboiko/show-font-mode",
+  "unstable": {
+   "version": [
+    20201225,
+    2217
+   ],
+   "commit": "8503be7966d3bd8316039b5f49d3c37c7b97d10c",
+   "sha256": "188d6fpi8cws0dhlcpgvvixbmf6045vb1r7psbd3sqciv29xm1yh"
+  }
+ },
  {
   "ename": "showtip",
   "commit": "ae489be43b1aee93614e40f492ebdf0b98a3fbc1",
@@ -93466,8 +93647,8 @@
    "deps": [
     "terminal-focus-reporting"
    ],
-   "commit": "0f2dcbeef2f924b7ae57a198472b2e059c92cee0",
-   "sha256": "05fpzg98a3s2rngyjqk4mp6rwln0x78nkqbsx5izivvx85ss26sq"
+   "commit": "f2d4031711714b100ec81aac321917c40cf20dc9",
+   "sha256": "1b3nav38g95iasm1shsmw2xbw2jkgf1djddaknywcff129faqb9f"
   }
  },
  {
@@ -93712,15 +93893,15 @@
   "repo": "slime/slime",
   "unstable": {
    "version": [
-    20201216,
-    2342
+    20210105,
+    2148
    ],
    "deps": [
     "cl-lib",
     "macrostep"
    ],
-   "commit": "15cf0609d30255405957bf0612fd6291fea438bc",
-   "sha256": "11zb8aaay1yirql638ssbap4rnxdf6a4lwmqm761grgssk44rqpd"
+   "commit": "48bfe6cccfdf879cd7137b00eb2ca160665a92f8",
+   "sha256": "1b3kjxjx30lan77vgiskvh9g5cqz4j44xa221vnh9ccixqwqhhim"
   },
   "stable": {
    "version": [
@@ -93938,11 +94119,11 @@
   "repo": "joaotavora/sly",
   "unstable": {
    "version": [
-    20201218,
-    2227
+    20210105,
+    1102
    ],
-   "commit": "613f597ecf72eb5719d4e13a4bfdbeb91373bf09",
-   "sha256": "0xayq42akw3aliagxxbnfqx6s0q3k6hbjn3r1481fpycs0ifpg9c"
+   "commit": "dffdf3caa12e964127d6eb45ba92ac0442cc5a48",
+   "sha256": "0vv185gz3rkfng5y79dijfnc11p92qdz2kdza05avjbpqfs6l0zn"
   },
   "stable": {
    "version": [
@@ -94208,14 +94389,11 @@
   "repo": "jojojames/smart-jump",
   "unstable": {
    "version": [
-    20201113,
-    2039
-   ],
-   "deps": [
-    "dumb-jump"
+    20210110,
+    214
    ],
-   "commit": "8c6e9bdc86ea492fa618361a56a9784cc923b3e1",
-   "sha256": "0zscn6396bl5g9rdw2p6vv5nf5vgmhx562k9vgb72l5m81lxfvyj"
+   "commit": "947499023b7c31b99fc172e2a4c1a105ad9c8555",
+   "sha256": "1yyyh1507lr4dlp39k8slwfz0fdjh2hx5ypn5zx5hyjjncw7x2r7"
   }
  },
  {
@@ -94944,11 +95122,11 @@
   "repo": "alphapapa/snow.el",
   "unstable": {
    "version": [
-    20201226,
-    2348
+    20201231,
+    1632
    ],
-   "commit": "d3d7509c89c598be73f912aca34097ad4898794c",
-   "sha256": "0m3wfjmjnswhvki05jp6ih7k65qg8gj91x1nhvavg7pczd398r29"
+   "commit": "7ca25adc94148f182ac58c9f5d35f576a8a3131c",
+   "sha256": "1bpq8611yqvi7w58qylbyd2k7va6cbg12xyj6md7ipnq79wpfy4j"
   }
  },
  {
@@ -95085,14 +95263,14 @@
   "repo": "bbatsov/solarized-emacs",
   "unstable": {
    "version": [
-    20201207,
-    1431
+    20210112,
+    1050
    ],
    "deps": [
     "dash"
    ],
-   "commit": "67f261c7b3d1a041e5c8964df680f8132703fc17",
-   "sha256": "03x5p135i2rshsvvsls2pl70mslzifzfznd310wiqgscg7vja1wy"
+   "commit": "93d124962106f4cec72e9c8ab8cb243c581d9d46",
+   "sha256": "11gsxakwmkymlmm8jjbkxi6ryhvfri06n2g8kh4s6abm15pnq6sh"
   },
   "stable": {
    "version": [
@@ -95252,14 +95430,14 @@
   "repo": "mtreca/emacs-theme-sorcery",
   "unstable": {
    "version": [
-    20200929,
-    1001
+    20210101,
+    1352
    ],
    "deps": [
     "autothemer"
    ],
-   "commit": "d438fe3f985f19ad0f7244ca780e474df8f31ce5",
-   "sha256": "01qpdp14vzlq3pzbw14ri1gwmw32lkijxsv1mn6b39m0xmsimnkj"
+   "commit": "5a1c4445b9e6e09589a299a9962a6973272a0c2f",
+   "sha256": "1b858049n6nw4qf60fmszjrhl80x7ssh32f7glj722kwy7404kdh"
   }
  },
  {
@@ -95798,11 +95976,11 @@
   "repo": "condy0919/spdx.el",
   "unstable": {
    "version": [
-    20201219,
-    1245
+    20210109,
+    1842
    ],
-   "commit": "883b3e32573fad834ee4697924c8e57ac3007344",
-   "sha256": "09h26kwhh95xngb0p8y88xp8nq5vw4rp1mv960kyx41v5x7mmma6"
+   "commit": "e451b29f2702c60b664ad1e3e3ae253cfb969fa0",
+   "sha256": "0am4da6j5mianjj6ib5hf87z5v2q3wc8xlmgmna4mi70rx4bkz3x"
   }
  },
  {
@@ -96470,8 +96648,8 @@
     20200813,
     1430
    ],
-   "commit": "a3a4df9875ea6ae21cfb483dfd7b5c92278fb1c3",
-   "sha256": "1lc8796r5vy4n9nz9q10qy4brzd7c7i7dsjmvci6c9f7blqnz1la"
+   "commit": "c10f71465a416050ee4b9633aeabaee823ff3ba9",
+   "sha256": "1a5bblc5sfd0akrvjs2hysjs7a9fz4p6y44l00nmk43yl7bh0678"
   },
   "stable": {
    "version": [
@@ -96514,11 +96692,11 @@
   "repo": "srfi-explorations/emacs-srfi",
   "unstable": {
    "version": [
-    20201222,
-    709
+    20210111,
+    2324
    ],
-   "commit": "f26b37d8c32a033ab4dd7d5c707fd2f2dfccf85e",
-   "sha256": "0f59v8hmk9j0bfyga8h7ph6xxp72h88ky0g9qq8xisilw209lzji"
+   "commit": "669532e3cf56232f22c3b318fcd4961a3789ecc0",
+   "sha256": "0n6hy9g95jpxh919m4vfs82bxzbyxr45w9khx4ckpsq1bp60dq29"
   },
   "stable": {
    "version": [
@@ -97423,26 +97601,26 @@
   "repo": "nflath/sudo-edit",
   "unstable": {
    "version": [
-    20200625,
-    142
+    20210108,
+    420
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "0e2c32b5e5242d30f8780cbe8e1b1649476cac4d",
-   "sha256": "1z26i4hzi2mksl4nr8szzlnrnyv96fg7jjddbm5dp5dlmh2pndk1"
+   "commit": "a7ae1713bb659988bb1465a13b837fbc2d699504",
+   "sha256": "1hncxbg5lvywzkwvdmzvrz71midy4samjq2vvxxhz90z1y5l8l29"
   },
   "stable": {
    "version": [
     0,
     1,
-    0
+    1
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "bcb12aaa0da0c56d851cfa2f1b3ea4afdd2a755b",
-   "sha256": "1k6sx8k304dw9dlidnxcln9ip9cj3b6i196z98g9n0kcd1js9f99"
+   "commit": "a7ae1713bb659988bb1465a13b837fbc2d699504",
+   "sha256": "1hncxbg5lvywzkwvdmzvrz71midy4samjq2vvxxhz90z1y5l8l29"
   }
  },
  {
@@ -97679,11 +97857,11 @@
   "repo": "leafOfTree/svelte-mode",
   "unstable": {
    "version": [
-    20201009,
-    831
+    20210111,
+    1314
    ],
-   "commit": "2a19e0aeea9dd90388d86d6adf2339c9c94b73e8",
-   "sha256": "17xdsgzjd4ys79053nmsfvhmx8c78zizka7hbka4y1j92lqm33gz"
+   "commit": "266db1fc882efe17bba7033d69ec663ab4cca5f9",
+   "sha256": "0v1brx89qswf9803spxi9rb02mfppg1fhx7azd9q7wvh4r1n98v3"
   }
  },
  {
@@ -97992,8 +98170,8 @@
    "deps": [
     "ivy"
    ],
-   "commit": "d2891aab7b816aebf21ebd01ce33933a6ac6244f",
-   "sha256": "12bm5w073mgpj7kvk6596fnw8809nl6vkv288l7vvzx7iimaqzpl"
+   "commit": "8f2abd397dba7205806cfa1615624adc8cd5145f",
+   "sha256": "0x3yy8q9ixs4zn7slhm7rskcvlsa8fdd2pbc075rx7chqzv6vc58"
   },
   "stable": {
    "version": [
@@ -98479,14 +98657,14 @@
   "repo": "emacs-berlin/syntactic-close",
   "unstable": {
    "version": [
-    20200909,
-    1320
+    20210105,
+    1400
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "fbeb5c03b3ba94d7302c541ae7281a84de02b499",
-   "sha256": "1cwfnj0n64q632ldarhf2pg6nvkmw3hldb6kf60b96karp1qsrrc"
+   "commit": "ffe8b28907973fda775254432f88b55c92b5ae1f",
+   "sha256": "03qgrchvzw489594s6ghd0wmq53qzlxqsjlcwcnvlj185hg5fiwp"
   }
  },
  {
@@ -98590,11 +98768,11 @@
   "repo": "jabranham/system-packages",
   "unstable": {
    "version": [
-    20200426,
-    1714
+    20210103,
+    8
    ],
-   "commit": "92c58d98bc7282df9fd6f24436a105f5f518cde9",
-   "sha256": "01hj46zgs7a1as0r0x451ag2fb40pp3gyzycvj0gm328grn6vpmk"
+   "commit": "05add2fe051846e2ecb3c23ef22c41ecc59a1f36",
+   "sha256": "0n4qr5qqy6hbc1hg4wi1d2ckdl870v5mf9xhv5m9vrlwaphvnnjr"
   },
   "stable": {
    "version": [
@@ -98949,11 +99127,11 @@
   "repo": "saf-dmitry/taskpaper-mode",
   "unstable": {
    "version": [
-    20201207,
-    1629
+    20210104,
+    1044
    ],
-   "commit": "d0199992b268784425b1724bf5899fc2dd22bc2e",
-   "sha256": "124qnfdcrwqnhpi7l2vgr56jik8yfv0d2rvhmpkv07h4kljrgwli"
+   "commit": "e1bfc473df22605355cdfbb2adc55296018e94be",
+   "sha256": "0zkrs8gq2pmyynhgahzrpgy9ndpg77ql213vrh18ksfzaywdpqml"
   },
   "stable": {
    "version": [
@@ -99134,21 +99312,21 @@
  },
  {
   "ename": "telega",
-  "commit": "e067f03ebe9dd8c90ceaa5a7983483087c74107f",
-  "sha256": "0n1n1fciwh7jbakdjkx36aq6k0is0c694j3n5dicwvfp7spca7p8",
+  "commit": "e5d96e72c0fb942e001f3001ce907be0117705a7",
+  "sha256": "1qn6gw8dqh335am0wx6dnfc7qxw8djypvvzbk5sl1zmzsg562sbq",
   "fetcher": "github",
   "repo": "zevlg/telega.el",
   "unstable": {
    "version": [
-    20201231,
-    918
+    20210112,
+    1316
    ],
    "deps": [
     "rainbow-identifiers",
     "visual-fill-column"
    ],
-   "commit": "3c290b48934a84cff271c10cf60b3b0afe007db0",
-   "sha256": "0kvi1azzcs25lvibakdqfqcfcjs843mg69nbis8bd92sadgbpzp7"
+   "commit": "f74d685028fcb93e9f51023f0e186f0f012c9523",
+   "sha256": "1nk145vy5rb1b9rvcb54w836ys1xlqrm86z91gaax3zk6r6xdqdq"
   },
   "stable": {
    "version": [
@@ -99279,11 +99457,11 @@
   "repo": "clarete/templatel",
   "unstable": {
    "version": [
-    20201206,
-    302
+    20210111,
+    521
    ],
-   "commit": "3243c632bf3062eb1c576dd424378a9f419f6013",
-   "sha256": "1ggid3vfns9j9bxz33cik270fh0m170bal3044xs0mkfncah1q5a"
+   "commit": "6dd630e5786e500441b5acbfe5868d7172a2dbcf",
+   "sha256": "1kqxmainf31d1s2qbwanwzp9dij0i6zj9pp3833clnybf4l90cr6"
   },
   "stable": {
    "version": [
@@ -100216,18 +100394,18 @@
     20200212,
     1903
    ],
-   "commit": "20bcade0c3554aefca82e52b982997f2ae5f3aed",
-   "sha256": "1gpkykhhcs5ccavicym2w7rhg2n9as1cxdcpdapnb8l735pz16sw"
+   "commit": "ca45993f45837d9e209a1d1ad4479abab2125a36",
+   "sha256": "18gdyyhizfhbdy39j8ch4z5yhvbahzswyj7q29c21f5phmkpq1fj"
   },
   "stable": {
    "version": [
-    2020,
-    12,
-    21,
+    2021,
+    1,
+    11,
     0
    ],
-   "commit": "9f04619abf9ecea78df57fcdc1d0cbe2e4c1f1eb",
-   "sha256": "1jy54salpfjanvr3qyz23z5lqkfl6m81r1d63v9gvr3hpvbsa801"
+   "commit": "c72b2fa29856d45c91f5ed6c98fca6d723246977",
+   "sha256": "1y2hjw2a0dq6vzyfg7hcn09dbw00rfyblzibf5i7s08jbvp2zzin"
   }
  },
  {
@@ -100277,14 +100455,14 @@
   "repo": "tidalcycles/Tidal",
   "unstable": {
    "version": [
-    20200523,
-    833
+    20210107,
+    1831
    ],
    "deps": [
     "haskell-mode"
    ],
-   "commit": "4c79a3314dacd77d3e1327a3cc54361da8dffeec",
-   "sha256": "0fx7km09f70y7f5wmqs3j126jgryzxp66vbkvri6kcimxja36914"
+   "commit": "0a3a5f9d0aad689ad87649647944d6dca6c16bb5",
+   "sha256": "1lrwjxx0a3lalwbpndf751b1wn2yv3j2x58xa5kby63dxnxf77ph"
   },
   "stable": {
    "version": [
@@ -100793,8 +100971,8 @@
    "deps": [
     "cl-lib"
    ],
-   "commit": "5bb073fe751d6a839e33c4a7fd043be16a3dbeb2",
-   "sha256": "0pyjds57kc0y1h6qligxzdx7m61wxzv57bp7al5cvqlg225dswa0"
+   "commit": "c6ccdc83e85719a8bb07ef715cf5fd06866a479c",
+   "sha256": "0z8rykhhhwccy0zg6v3gnghfiawqw3afv4pvxr1hrympiyhyvhvp"
   }
  },
  {
@@ -101162,8 +101340,8 @@
     20201101,
     1045
    ],
-   "commit": "0472cda711252b06fc07be184449b31933578148",
-   "sha256": "1ad1aqjmj1imh5zmnmdnwc06sn3rgd3xmksypyi2hnh07r79ynf4"
+   "commit": "265f36c1e6c8db598742778dc64f9799896f5dc1",
+   "sha256": "0vf76rrgkpybi67n14g6gn1a7by7b90gxa8rz2m50xl3vdphnibk"
   },
   "stable": {
    "version": [
@@ -101266,11 +101444,11 @@
   "repo": "magit/transient",
   "unstable": {
    "version": [
-    20201220,
-    1911
+    20210103,
+    1546
    ],
-   "commit": "4a2b7fdf75c6940b5b311d930ea26f7e85a08cd4",
-   "sha256": "0l0pabisi4x61svnrv8namlyc3nl7zpk3pkmfb4s5lx3rqdg8myf"
+   "commit": "90e640fe8fa3f309c7cf347501e86ca5cd0bd85e",
+   "sha256": "0fcwy6v409clw47mf6zir1qrkq9js1rh0f2wi8xijx3hidlqln0j"
   },
   "stable": {
    "version": [
@@ -101300,6 +101478,25 @@
    "sha256": "0gb4k3758bv25vdw30rq0vbs94vdyss0xsiyaxnmvpfnj0v9k2cq"
   }
  },
+ {
+  "ename": "transient-posframe",
+  "commit": "616910997097f08d49004809cac3d995dcfe4bdc",
+  "sha256": "1dgcv51ychr575ckykwbz9cvnh6q9li4j11gg0mkqdd0x3srxfsf",
+  "fetcher": "github",
+  "repo": "yanghaoxie/transient-posframe",
+  "unstable": {
+   "version": [
+    20210102,
+    130
+   ],
+   "deps": [
+    "posframe",
+    "transient"
+   ],
+   "commit": "dcd898d1d35183a7d4f2c8f0ebcb43b4f8e70ebe",
+   "sha256": "1aq1vbkww55xplyaa3xagz9z4kdlsxk13x054asnk0dqps4bcgbf"
+  }
+ },
  {
   "ename": "transmission",
   "commit": "9ed7e414687c0bd82b140a1bd8044084d094d18f",
@@ -101308,14 +101505,14 @@
   "repo": "holomorph/transmission",
   "unstable": {
    "version": [
-    20201217,
-    1922
+    20210106,
+    2057
    ],
    "deps": [
     "let-alist"
    ],
-   "commit": "8e7e020cda8513c1dfeba911d0942640c7650348",
-   "sha256": "0ndcsyfbyhjvpg9asv0awa7dfj2fhzwhg42qx01kyr3bkb6gkjd0"
+   "commit": "7cf0d739a8a7834d6c3896b62122a0fc6953d371",
+   "sha256": "1gy4fmjpymabs4z5k3j07di6hqpx6w592w4qvq1iccapy1kqxbj1"
   },
   "stable": {
    "version": [
@@ -101482,8 +101679,8 @@
    "deps": [
     "tsc"
    ],
-   "commit": "a3aef9113365032d55fedbbe08ab7b04f5268d14",
-   "sha256": "1n8mxd7fhs2brblrfr5892j5xqgh247d8ngnkhwq6acn8hfxn7qf"
+   "commit": "3dd686565b222fb00ff54b374333b48598f5317c",
+   "sha256": "1afalhxn6kcfbs1f2zirwhs68lskif17npda8iarpjbpm9bhml21"
   },
   "stable": {
    "version": [
@@ -101506,15 +101703,15 @@
   "url": "https://codeberg.org/FelipeLema/tree-sitter-indent.el.git",
   "unstable": {
    "version": [
-    20201229,
-    1827
+    20201231,
+    1842
    ],
    "deps": [
     "seq",
     "tree-sitter"
    ],
-   "commit": "a1eddfabb41375eda84178531b944472599c25e7",
-   "sha256": "179zz3qw0iq7j6xjw9ga6wp5k52s71w7yfnmx0cy5afxn4wivfdi"
+   "commit": "a11aa84a768cff2d40db7ef0c6029742b7ce46a1",
+   "sha256": "1zxzmqdyw681vzxwhs7bi4xylqy99v0jajsv03mppsslxl4l2fwm"
   }
  },
  {
@@ -101525,14 +101722,14 @@
   "repo": "ubolonton/emacs-tree-sitter",
   "unstable": {
    "version": [
-    20201221,
-    1340
+    20210106,
+    1552
    ],
    "deps": [
     "tree-sitter"
    ],
-   "commit": "a3aef9113365032d55fedbbe08ab7b04f5268d14",
-   "sha256": "1n8mxd7fhs2brblrfr5892j5xqgh247d8ngnkhwq6acn8hfxn7qf"
+   "commit": "3dd686565b222fb00ff54b374333b48598f5317c",
+   "sha256": "1afalhxn6kcfbs1f2zirwhs68lskif17npda8iarpjbpm9bhml21"
   },
   "stable": {
    "version": [
@@ -101591,8 +101788,8 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20201230,
-    1245
+    20210108,
+    1145
    ],
    "deps": [
     "ace-window",
@@ -101605,8 +101802,8 @@
     "pfuture",
     "s"
    ],
-   "commit": "bffb1d88eef63434022d26d6f822fb33c929348b",
-   "sha256": "0i01sxdm0wn7rgjf3g4wazkxdsl4b553l8vmcmas15a9mhzd2ahd"
+   "commit": "559fa09e32d5db7f620fdd08e03b938e67bf398b",
+   "sha256": "12r28i8dql9n808b4sry11r7w1sic0b3cqfs2w20wki77wb9isdx"
   },
   "stable": {
    "version": [
@@ -101635,15 +101832,15 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20200819,
-    1950
+    20210107,
+    1251
    ],
    "deps": [
     "all-the-icons",
     "treemacs"
    ],
-   "commit": "6b045fd585421ab3c9e1185c2508d34af700490b",
-   "sha256": "0sifzkhyd4k2ffvf2gn6frg7qd28my8w7wy2cqqa4i9gxhbflbsj"
+   "commit": "559fa09e32d5db7f620fdd08e03b938e67bf398b",
+   "sha256": "12r28i8dql9n808b4sry11r7w1sic0b3cqfs2w20wki77wb9isdx"
   }
  },
  {
@@ -101654,15 +101851,15 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20200716,
-    2041
+    20210107,
+    1251
    ],
    "deps": [
     "evil",
     "treemacs"
    ],
-   "commit": "6b045fd585421ab3c9e1185c2508d34af700490b",
-   "sha256": "0sifzkhyd4k2ffvf2gn6frg7qd28my8w7wy2cqqa4i9gxhbflbsj"
+   "commit": "559fa09e32d5db7f620fdd08e03b938e67bf398b",
+   "sha256": "12r28i8dql9n808b4sry11r7w1sic0b3cqfs2w20wki77wb9isdx"
   },
   "stable": {
    "version": [
@@ -101685,14 +101882,14 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20201005,
-    1309
+    20210107,
+    1251
    ],
    "deps": [
     "treemacs"
    ],
-   "commit": "6b045fd585421ab3c9e1185c2508d34af700490b",
-   "sha256": "0sifzkhyd4k2ffvf2gn6frg7qd28my8w7wy2cqqa4i9gxhbflbsj"
+   "commit": "559fa09e32d5db7f620fdd08e03b938e67bf398b",
+   "sha256": "12r28i8dql9n808b4sry11r7w1sic0b3cqfs2w20wki77wb9isdx"
   },
   "stable": {
    "version": [
@@ -101715,16 +101912,16 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20201025,
-    957
+    20210107,
+    1251
    ],
    "deps": [
     "magit",
     "pfuture",
     "treemacs"
    ],
-   "commit": "6b045fd585421ab3c9e1185c2508d34af700490b",
-   "sha256": "0sifzkhyd4k2ffvf2gn6frg7qd28my8w7wy2cqqa4i9gxhbflbsj"
+   "commit": "559fa09e32d5db7f620fdd08e03b938e67bf398b",
+   "sha256": "12r28i8dql9n808b4sry11r7w1sic0b3cqfs2w20wki77wb9isdx"
   },
   "stable": {
    "version": [
@@ -101748,16 +101945,16 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20200901,
-    1550
+    20210107,
+    1251
    ],
    "deps": [
     "dash",
     "persp-mode",
     "treemacs"
    ],
-   "commit": "6b045fd585421ab3c9e1185c2508d34af700490b",
-   "sha256": "0sifzkhyd4k2ffvf2gn6frg7qd28my8w7wy2cqqa4i9gxhbflbsj"
+   "commit": "559fa09e32d5db7f620fdd08e03b938e67bf398b",
+   "sha256": "12r28i8dql9n808b4sry11r7w1sic0b3cqfs2w20wki77wb9isdx"
   },
   "stable": {
    "version": [
@@ -101781,16 +101978,16 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20200901,
-    1550
+    20210107,
+    1251
    ],
    "deps": [
     "dash",
     "perspective",
     "treemacs"
    ],
-   "commit": "6b045fd585421ab3c9e1185c2508d34af700490b",
-   "sha256": "0sifzkhyd4k2ffvf2gn6frg7qd28my8w7wy2cqqa4i9gxhbflbsj"
+   "commit": "559fa09e32d5db7f620fdd08e03b938e67bf398b",
+   "sha256": "12r28i8dql9n808b4sry11r7w1sic0b3cqfs2w20wki77wb9isdx"
   }
  },
  {
@@ -101801,15 +101998,15 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20200530,
-    2129
+    20210107,
+    1251
    ],
    "deps": [
     "projectile",
     "treemacs"
    ],
-   "commit": "6b045fd585421ab3c9e1185c2508d34af700490b",
-   "sha256": "0sifzkhyd4k2ffvf2gn6frg7qd28my8w7wy2cqqa4i9gxhbflbsj"
+   "commit": "559fa09e32d5db7f620fdd08e03b938e67bf398b",
+   "sha256": "12r28i8dql9n808b4sry11r7w1sic0b3cqfs2w20wki77wb9isdx"
   },
   "stable": {
    "version": [
@@ -102066,8 +102263,8 @@
     20201229,
     1403
    ],
-   "commit": "a3aef9113365032d55fedbbe08ab7b04f5268d14",
-   "sha256": "1n8mxd7fhs2brblrfr5892j5xqgh247d8ngnkhwq6acn8hfxn7qf"
+   "commit": "3dd686565b222fb00ff54b374333b48598f5317c",
+   "sha256": "1afalhxn6kcfbs1f2zirwhs68lskif17npda8iarpjbpm9bhml21"
   },
   "stable": {
    "version": [
@@ -102882,19 +103079,19 @@
   "repo": "purcell/unfill",
   "unstable": {
    "version": [
-    20200304,
-    2218
+    20210106,
+    220
    ],
-   "commit": "6a3f9e929489ebac5aa26862363410144d84409e",
-   "sha256": "0jdk2r6jlynswjz047zz2v3dyfq94inf1zbsriq1b8fmia018gah"
+   "commit": "8375d87ec184fbe964189e2f9b7263cdb1396694",
+   "sha256": "0pg64nza2mp4xyr69pjq51jsq1aaym0g38g4jzaxr0hh3w0ris1n"
   },
   "stable": {
    "version": [
     0,
-    2
+    3
    ],
-   "commit": "88186dce0de69e8f4aeaf2bfdc77d62210f19cd8",
-   "sha256": "0wyradin5igp25nsd3n22i2ppxhmy49ac1iq1w2715v8pfmiydnc"
+   "commit": "8375d87ec184fbe964189e2f9b7263cdb1396694",
+   "sha256": "0pg64nza2mp4xyr69pjq51jsq1aaym0g38g4jzaxr0hh3w0ris1n"
   }
  },
  {
@@ -103056,11 +103253,11 @@
   "repo": "astoff/unicode-math-input.el",
   "unstable": {
    "version": [
-    20190813,
-    1436
+    20210110,
+    1431
    ],
-   "commit": "ba45edbfb8fa453e29c4c6c73af60f06637951d6",
-   "sha256": "1sil8lnvpdwk0g30mbqymp6ib325q28a8zn3n9y6j39ngphpkffl"
+   "commit": "b46fc1d4cc5ab5c2bca3de1e5e43c8f53f1d343b",
+   "sha256": "1g84ynppdv46lhsrl0bgvdvlkijhzns4knkldgmbdhsjafvnz8cw"
   }
  },
  {
@@ -103475,14 +103672,14 @@
   "repo": "jwiegley/use-package",
   "unstable": {
    "version": [
-    20201110,
-    2133
+    20210106,
+    2145
    ],
    "deps": [
     "bind-key"
    ],
-   "commit": "caa92f1d64fc25480551757d854b4b49981dfa6b",
-   "sha256": "088kl3bml0rs5bkfymgzr15ram9qvy66h1kaisrbkynh0yxvf8g9"
+   "commit": "365c73d2618dd0040a32c2601c5456ab5495b812",
+   "sha256": "10c0rmi5axypx0xy3fib739rjnakl32spwcirzxz1p5r0x9gya4a"
   },
   "stable": {
    "version": [
@@ -103514,8 +103711,8 @@
     "key-chord",
     "use-package"
    ],
-   "commit": "caa92f1d64fc25480551757d854b4b49981dfa6b",
-   "sha256": "088kl3bml0rs5bkfymgzr15ram9qvy66h1kaisrbkynh0yxvf8g9"
+   "commit": "365c73d2618dd0040a32c2601c5456ab5495b812",
+   "sha256": "10c0rmi5axypx0xy3fib739rjnakl32spwcirzxz1p5r0x9gya4a"
   },
   "stable": {
    "version": [
@@ -103577,8 +103774,8 @@
     "system-packages",
     "use-package"
    ],
-   "commit": "caa92f1d64fc25480551757d854b4b49981dfa6b",
-   "sha256": "088kl3bml0rs5bkfymgzr15ram9qvy66h1kaisrbkynh0yxvf8g9"
+   "commit": "365c73d2618dd0040a32c2601c5456ab5495b812",
+   "sha256": "10c0rmi5axypx0xy3fib739rjnakl32spwcirzxz1p5r0x9gya4a"
   },
   "stable": {
    "version": [
@@ -103667,8 +103864,8 @@
    "deps": [
     "s"
    ],
-   "commit": "74ab3e375f2f6ddf786d7a520319f95203a47d26",
-   "sha256": "0wjqy000kaqgkkjvg7bq8qnpnma1cy6vl7sqdfsdiqy2952s2wz0"
+   "commit": "e1cab50306375d1868ce8ab42394ed508bb67cb9",
+   "sha256": "12s6c94f9nxpf97crd8p6l844hrvgjbdryy7qpmybvb9zqlxlm9s"
   },
   "stable": {
    "version": [
@@ -103709,17 +103906,17 @@
     20190715,
     1836
    ],
-   "commit": "7bc5117d3449fc19f5c706a6decfdb2a30984507",
-   "sha256": "0fg1amarrwyfq76mv0w5z78qxs1x9vsvmzf7qzvnwh92n7lv6snb"
+   "commit": "a5ff52bbf608e1112b5c0d41a36e3267f39f4084",
+   "sha256": "125cv7kwvr1xj52yfb5qlra2li2hikbqnqvqdasn0rq3pkj7f02b"
   },
   "stable": {
    "version": [
     2,
-    6,
+    7,
     0
    ],
-   "commit": "df2447a63de2fea0f56d8c63d35b0bf39e11c0f2",
-   "sha256": "1g0s46p8c5kbv1kxvvj838g8hghqbkykv94q6zwy0d7q8ai1kqrq"
+   "commit": "a5ff52bbf608e1112b5c0d41a36e3267f39f4084",
+   "sha256": "125cv7kwvr1xj52yfb5qlra2li2hikbqnqvqdasn0rq3pkj7f02b"
   }
  },
  {
@@ -104397,20 +104594,20 @@
   "repo": "federicotdn/verb",
   "unstable": {
    "version": [
-    20201231,
-    1142
+    20210104,
+    2336
    ],
-   "commit": "9bdad040c342dfd513f0c65bde5d938f41da24e6",
-   "sha256": "0pxzl927pmz851fs3zlhggrk9dryh929sqn4kyql6arpf53jsyir"
+   "commit": "7ee2d15a14985f30ca2a750691817634b2382b38",
+   "sha256": "1viv0l0mrlavqnv57isjwza4dig3488i3d9gmb44n8dhjarfpv86"
   },
   "stable": {
    "version": [
     2,
     13,
-    0
+    1
    ],
-   "commit": "e714404d8b190e4c82383f9ffe1ff613f3efebe7",
-   "sha256": "0116n67d3d26mvifs6a7pn2yvj511nrmmnjkykjfb5i8dhpa0lyq"
+   "commit": "91827971f655936d8a8df95c9d2f39eaee667c97",
+   "sha256": "1bvvj25shkasy4b14ifkvh195w401xggmhjkflld5frzp7pm6zvp"
   }
  },
  {
@@ -104882,8 +105079,8 @@
     20201229,
     2303
    ],
-   "commit": "ad76c1692e822c0d032e926136011673e9b03aa4",
-   "sha256": "1j2fb7v8qvs9wkgrfqaddg7sy7w31r9ry25zd2xxhkvda1l80xx7"
+   "commit": "5b08b9ae9da5b95e42e94e4c9ec01d63e8848ea2",
+   "sha256": "1zg69lqg7yxxr4bw5lhcs5r8pljqalxqqbzvv3zrcifx7n24qzi9"
   },
   "stable": {
    "version": [
@@ -105184,11 +105381,11 @@
   "repo": "akermu/emacs-libvterm",
   "unstable": {
    "version": [
-    20201206,
-    205
+    20210111,
+    522
    ],
-   "commit": "a670b786539d3c8865d8f68fe0c67a2d4afbf1aa",
-   "sha256": "0s244crjkbzl2jhp9m4sm1xdhbpxwph0m3jg18livirgajvdz6hn"
+   "commit": "9d2ef5e535e79781a0c1d2523f82d096eb48765f",
+   "sha256": "03nslg391cagq9kdxkgyjcw3abfd5xswza5bq8rl8mrp9f8v7i17"
   }
  },
  {
@@ -105386,11 +105583,11 @@
   "repo": "emacs-w3m/emacs-w3m",
   "unstable": {
    "version": [
-    20201224,
-    4
+    20210105,
+    2310
    ],
-   "commit": "085de54acae027e7f0d0b9bf34d3142993234fd3",
-   "sha256": "14klj49iwykqj1j1q03fvhpj44fg0h4rzh0mbn7xzm4iv0z3222c"
+   "commit": "f29aadae07bd58689720271b1f6538edfec5c476",
+   "sha256": "130ydwzpzw4s4h3jhh5h066iib7s9c8xa43imvlvcqs3vghp7p1x"
   }
  },
  {
@@ -105466,8 +105663,8 @@
     20200730,
     240
    ],
-   "commit": "7626678315918bdbb81ede68149f20a7d97a928f",
-   "sha256": "0dlhj32mkylji1d55pc593d3gn8babcs6s4c0c5sfm6jfz14m9j0"
+   "commit": "5e6deddda7a70f4b79832e9e8b6636418812e162",
+   "sha256": "195h5dnanicxksag72kp19nvsxsbqb34pr3pk6shki6yca2ks7yg"
   }
  },
  {
@@ -105611,16 +105808,16 @@
   "repo": "wanderlust/wanderlust",
   "unstable": {
    "version": [
-    20201128,
-    2357
+    20210105,
+    1556
    ],
    "deps": [
     "apel",
     "flim",
     "semi"
    ],
-   "commit": "5db307a0441b6b7aa4ecfd34344842d78f15611b",
-   "sha256": "03044c5lq9j5i1a5d0wy195m1n7353g2kjldinbla650fhwjhix1"
+   "commit": "cf16d1272cd04ccc845476a1db9fb2ab690b0f55",
+   "sha256": "05mx1g5gqrbzl4p41kxsk2hl15vrfx8nf97xf2zn9c9s8nq0qj0n"
   }
  },
  {
@@ -105992,6 +106189,36 @@
    "sha256": "03dkabszk6ya3vaps1ap16psk5bbar8zd5ipn1lmyzsbd3hwm8mj"
   }
  },
+ {
+  "ename": "weblorg",
+  "commit": "8c9f6e5452a31772f90c1b5a5fa34b5a833073bb",
+  "sha256": "0gcxksn353zl0kzi387dm3fyy9n4gpjsjy5qlbr7iq4pcby4zbjb",
+  "fetcher": "github",
+  "repo": "emacs-love/weblorg",
+  "unstable": {
+   "version": [
+    20210111,
+    526
+   ],
+   "deps": [
+    "templatel"
+   ],
+   "commit": "1d0b5b9bc640a7147e1aa42867c7794fb5d039cc",
+   "sha256": "1fanpp3a40fkwdxc3ixvz6ykvkxh61mq2jxl1dgf0rrxc82mzhms"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    0
+   ],
+   "deps": [
+    "templatel"
+   ],
+   "commit": "5ef2daff8498be07ea9b0f50a92d84c8d21d3a49",
+   "sha256": "14797vv2i3b5dgzdazacw2g9r3i5zam4xr3554xzpq1l8ran0g2p"
+  }
+ },
  {
   "ename": "webpaste",
   "commit": "13847d91c1780783e516943adee8a3530c757e17",
@@ -106032,25 +106259,25 @@
   "repo": "ahyatt/emacs-websocket",
   "unstable": {
    "version": [
-    20201122,
-    246
+    20210110,
+    17
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "36deb3ff85368d000a88435d5a645ffbab490654",
-   "sha256": "08q24pp6r8s74bxah6lk0rs9y4bygfpl4pcpw2yngd5i4wajsjvx"
+   "commit": "34e11124fdd9d73e431499ba8a6b6a8023519664",
+   "sha256": "066zql1zknnc1dlj9jj4dx7w8y8z2q6i2gnagy3jwwxc8j5pp0c2"
   },
   "stable": {
    "version": [
     1,
-    12
+    13
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "491a60b8bb8a6c3bd081c70354ab82040b0a7db3",
-   "sha256": "0g0vy2yc118mcka9f26950gdmb780zpxck9y6nli602vj32dw1g2"
+   "commit": "34e11124fdd9d73e431499ba8a6b6a8023519664",
+   "sha256": "066zql1zknnc1dlj9jj4dx7w8y8z2q6i2gnagy3jwwxc8j5pp0c2"
   }
  },
  {
@@ -106643,6 +106870,40 @@
    "sha256": "0qcnqwiylkkb7132bzra49k7jg8kq13jif8096vpg4xzpcq5lpj2"
   }
  },
+ {
+  "ename": "wikinfo",
+  "commit": "c92d75c776bd5ef84b6e5991f4a9d1398b7044a3",
+  "sha256": "12vdymysak2d8xn3jklcvl7nw7w7ldkb6jyyvlwsf5z6sk8b3rx8",
+  "fetcher": "github",
+  "repo": "progfolio/wikinfo",
+  "unstable": {
+   "version": [
+    20210112,
+    324
+   ],
+   "commit": "b3c2824ab7cd653741b2b905f5c3279e312857cc",
+   "sha256": "01l3qwaqrcgrwlvfhxw2db06svcqhiahp6jbn8x8k5fmq7mk5hr3"
+  }
+ },
+ {
+  "ename": "wikinforg",
+  "commit": "536407ae580d8921f40cb1480c0443ad3df5078c",
+  "sha256": "0v80kaq63h3a2ybfmwk0vm6n6fg4891m9arq6psd0y7f77af9hrs",
+  "fetcher": "github",
+  "repo": "progfolio/wikinforg",
+  "unstable": {
+   "version": [
+    20201227,
+    1454
+   ],
+   "deps": [
+    "org",
+    "wikinfo"
+   ],
+   "commit": "8496c243f8d98ba2787b63f7d19fbae3831832d2",
+   "sha256": "1w7q3badp6r653grsblmnambv99r52c34gmnpdz0f5ybmw83002p"
+  }
+ },
  {
   "ename": "wilt",
   "commit": "eea4f2ca8b4f9ea93cc02151fdda6cfee5b68b70",
@@ -106921,11 +107182,11 @@
   "repo": "dgtized/winnow.el",
   "unstable": {
    "version": [
-    20170903,
-    1206
+    20210105,
+    1919
    ],
-   "commit": "18cb6b94338f3b7b4f2cd0331dad22f82dd9e0d3",
-   "sha256": "1wp00zxxcibvl6vjwmvhkgcbi76dyb2g8c30wy4kp7876cpc8hgv"
+   "commit": "761b15bc31696a4f80c5fd508c84b1f5b4190ec2",
+   "sha256": "1hl208sl8vq6mjv9a3f4xmj7732jy3mw4bikxcs5c1drlmqr3mxs"
   }
  },
  {
@@ -107036,14 +107297,14 @@
   "repo": "magit/with-editor",
   "unstable": {
    "version": [
-    20201030,
-    1232
+    20210110,
+    1545
    ],
    "deps": [
     "async"
    ],
-   "commit": "6735180e73e787b79535c245b162249b70dbf841",
-   "sha256": "0hw6i5r3adkm4988badi94825lywkrh3sddiff4z04kj1nj15d0k"
+   "commit": "139ef3933ea7aa3fe67b87450a6a1ac0895e5c81",
+   "sha256": "1zdgn2ajpbdxnc7qf98z7590w8y1s0iqj27fv7m8ndkrn8c1cx0x"
   },
   "stable": {
    "version": [
@@ -107795,11 +108056,11 @@
   "repo": "xahlee/xah-elisp-mode",
   "unstable": {
    "version": [
-    20201014,
-    1717
+    20210112,
+    109
    ],
-   "commit": "fd7200afd199a52aea560173689039015aac595d",
-   "sha256": "0lg5yg1ckbqi5rw8y9jjymdqxl2z8ka959vghkbk7s9h8v6sidpq"
+   "commit": "134f9d259b68f5c3644dbed203d0d4142e2f3ce9",
+   "sha256": "15x15dzk67xif8ybnv9jid5xzmwimxx086ysdhryqqzrlxc3igiq"
   }
  },
  {
@@ -107810,11 +108071,11 @@
   "repo": "xahlee/xah-find",
   "unstable": {
    "version": [
-    20201219,
-    552
+    20210111,
+    334
    ],
-   "commit": "c66b54d4c683289a41db823df5da73174184c12b",
-   "sha256": "071y34n995a391v59n0mdz0y210gkx8p4r4p36yzazkrvhmqkjk3"
+   "commit": "8948fa8f18023868731a1666f9893abc08f370e1",
+   "sha256": "1qk1scf085fc650km5hx2fp2chxj1a2hwp4bffxmp59mg78qpb71"
   }
  },
  {
@@ -107825,11 +108086,11 @@
   "repo": "xahlee/xah-fly-keys",
   "unstable": {
    "version": [
-    20201228,
-    107
+    20210111,
+    510
    ],
-   "commit": "4e273efcc6f94535e58461c2e9cb0d14fd6d7f6d",
-   "sha256": "0lwyd9kif0lgm1gawv19jmhraabnrqsqpmvh7pd3g1cmyn2chnkh"
+   "commit": "bfb3c65ea6e578abab5294c1ef003ac0784446eb",
+   "sha256": "0jffl3fq7yzdfpk7jy45bwll88q6ds9bk218xgnhs6sfwk55k94d"
   }
  },
  {
@@ -107900,11 +108161,11 @@
   "repo": "xahlee/xah-replace-pairs",
   "unstable": {
    "version": [
-    20201219,
-    741
+    20210109,
+    1741
    ],
-   "commit": "fa239bf4eaf30858bb40fc8d3c1fa1372faacc42",
-   "sha256": "1rjclwr4wq7k1bqf9di0smjqyh6aqhzvy7xzj2w28iy6al1b80zw"
+   "commit": "a051568c21b0bd7907dffebdbe04d0110c038be0",
+   "sha256": "0z3cvajj5cf23h8lxlj10wm8rxh7vjpnsk8svryx5djd26ffpc11"
   }
  },
  {
@@ -108021,8 +108282,8 @@
   "repo": "dandavison/xenops",
   "unstable": {
    "version": [
-    20201223,
-    923
+    20210103,
+    1339
    ],
    "deps": [
     "aio",
@@ -108033,8 +108294,8 @@
     "f",
     "s"
    ],
-   "commit": "902b909cf637dc84178abe897b12ac175f8638fc",
-   "sha256": "0zl4f64v9avpwfn15lbziangd69f83v7n9hvbsh4d4ipdb3yx9x6"
+   "commit": "5812aa55a816bb66d90443a6a634069d9fbfecf1",
+   "sha256": "1nwhrbpqgbcv1467zyjwww6r04k965fkrkc5v3iqzkg88ld43sj0"
   }
  },
  {
@@ -108319,6 +108580,21 @@
    "sha256": "0kg1vdyjd0n48cb8bvjqskzd79s3bgdcpzn80gm2y78m280kakn8"
   }
  },
+ {
+  "ename": "xref-rst",
+  "commit": "2f6748512dc546f84b13733086cefb158bc7787c",
+  "sha256": "0crzzalphr4865a78wih085ycscg78h288hlq0dh6qk50siaxk1m",
+  "fetcher": "gitlab",
+  "repo": "ideasman42/emacs-xref-rst",
+  "unstable": {
+   "version": [
+    20210110,
+    640
+   ],
+   "commit": "3e7360553f46461cbcacdb18cbb7a214d55b89f7",
+   "sha256": "1cqp0azbnhsi7l2xis6b0pwcpn4v40cqx5p79ymhhza8ch8q7rx6"
+  }
+ },
  {
   "ename": "xresources-theme",
   "commit": "35763febad20f29320d459394f810668db6c3353",
@@ -108845,11 +109121,11 @@
   "repo": "emacsorphanage/yascroll",
   "unstable": {
    "version": [
-    20201018,
-    1346
+    20210108,
+    1826
    ],
-   "commit": "cd66d81c5d4ba39da3c385d12d22f7103ecd67c5",
-   "sha256": "04mhjh163gp2shivxhilpacy22lrd2vswjf7934ldphw8qfahl2f"
+   "commit": "b9061340cc15a3ace3ca8c6e54512b481c71acf1",
+   "sha256": "1vr0p3q5pnnqpdfvnz29v8sjsldp22hghqb16gmj7l0n2xnlvyv3"
   },
   "stable": {
    "version": [
@@ -108917,14 +109193,14 @@
   "repo": "AndreaCrotti/yasnippet-snippets",
   "unstable": {
    "version": [
-    20201221,
-    849
+    20210105,
+    1346
    ],
    "deps": [
     "yasnippet"
    ],
-   "commit": "1f90ffb80e1da458a8cccf09add2f5fd952f1642",
-   "sha256": "0yg435j6wv4jalfpndqhy8xb0cviak9kpv38yby9zjzcjc9dcsg7"
+   "commit": "899c027f442587e0f8ef90761f58b27907ca64b4",
+   "sha256": "1vl2y271y4vlgpnjb1fa24fsd77zmzha2miyqwnf9n9pdd96brjg"
   },
   "stable": {
    "version": [
@@ -109487,20 +109763,20 @@
   "repo": "eutropius225/zenscript-mode",
   "unstable": {
    "version": [
-    20201206,
-    2129
+    20210102,
+    1350
    ],
-   "commit": "5ec8663f3d2e6391f18a9f3a78864bcf6962898a",
-   "sha256": "1j99gds76dvnkrqrddd1fw6k3f8x7zixdpdv71qsirjw8nvsyhk4"
+   "commit": "c33b4525502459fe60dd76b383e19919d450aeb8",
+   "sha256": "0v4limzd9d95wp7f32acln0h245d0zr88jb4a4szl053p6ynvbq0"
   },
   "stable": {
    "version": [
     1,
     2,
-    0
+    1
    ],
-   "commit": "5ec8663f3d2e6391f18a9f3a78864bcf6962898a",
-   "sha256": "1j99gds76dvnkrqrddd1fw6k3f8x7zixdpdv71qsirjw8nvsyhk4"
+   "commit": "c33b4525502459fe60dd76b383e19919d450aeb8",
+   "sha256": "0v4limzd9d95wp7f32acln0h245d0zr88jb4a4szl053p6ynvbq0"
   }
  },
  {
