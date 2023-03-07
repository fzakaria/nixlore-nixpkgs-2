From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] melpa-packages: updated 2023-03-07 (from overlay)
Date: Tue, 07 Mar 2023 21:42:22 +0000
Message-ID: <220059.patch.2dd802c4da69@nixpkgs.nixlore.dev>
In-Reply-To: <220059@nixpkgs.nixlore.dev>
References: <220059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220059/commits/2dd802c4da69934ca70e77e71e95d54a3ad977e2
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/recipes-archive-melpa.json | 739 ++++++++++--------
 1 file changed, 426 insertions(+), 313 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index 04a04cec07da..706d03aafd5d 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -1763,14 +1763,14 @@
   "repo": "codesuki/add-node-modules-path",
   "unstable": {
    "version": [
-    20220315,
-    340
+    20230307,
+    655
    ],
    "deps": [
     "s"
    ],
-   "commit": "63f047fd84b825876152743f66de7ee6f9ed203b",
-   "sha256": "09vf921dh6lawh14rk02gjsvz88x9vd1c68ilf2fzkap5dh61dy5"
+   "commit": "841e93dfed50448da66c89a977c9182bb18796a1",
+   "sha256": "0lc5xjd8y8p1z5lwcmnwfpdi7x0pjpbhzjs8qa3fpjzfpy1fqb6y"
   },
   "stable": {
    "version": [
@@ -1840,14 +1840,11 @@
   "repo": "bbatsov/adoc-mode",
   "unstable": {
    "version": [
-    20220919,
-    659
-   ],
-   "deps": [
-    "markup-faces"
+    20230305,
+    853
    ],
-   "commit": "6dc82593f05377a78083ee3f050a159f25a600b1",
-   "sha256": "1x4i3c2dirm32zhlgvvvsaszn2lqqwdb9b8iqhz1ngb1s21qbiih"
+   "commit": "7012401a3601fc77d5efb3f34ef5170dd88c4454",
+   "sha256": "12190cxwwlpmj9q5c12v6y1qd7vdy8s9lw0sm9k2aj6plf1i7yqf"
   },
   "stable": {
    "version": [
@@ -1917,14 +1914,14 @@
   "repo": "minad/affe",
   "unstable": {
    "version": [
-    20230301,
-    337
+    20230305,
+    724
    ],
    "deps": [
     "consult"
    ],
-   "commit": "21a6c74157b02388f429e8d5f8c910d04aa16f08",
-   "sha256": "0yrmz7nlclizx7z90xx8c66bqlmi43iphx3sagqrmasik671a2rj"
+   "commit": "cc54d36846e1f2ff9d4decbde8220a69be94cbf3",
+   "sha256": "0g4wm1519xg27f8schfrknl6c33j5zkbvn0c8225lvnxd5xmyv42"
   },
   "stable": {
    "version": [
@@ -2952,8 +2949,8 @@
   "repo": "pythonic-emacs/anaconda-mode",
   "unstable": {
    "version": [
-    20220922,
-    741
+    20230306,
+    2112
    ],
    "deps": [
     "dash",
@@ -2961,8 +2958,8 @@
     "pythonic",
     "s"
    ],
-   "commit": "ca8edbaa7662d97e4a4416ec9a8d743863303911",
-   "sha256": "1vlqrpxsy0xydm29vl39blwp7y82x9cr4mmaj8mji3hgjyfwph9m"
+   "commit": "e250596f5587129f55f446ef127d0dac5e9730a3",
+   "sha256": "1p538glk3zx6m23jjh6zv6z2irqr3jl0kr3h6qz1dafl69xhqdgk"
   },
   "stable": {
    "version": [
@@ -3366,14 +3363,14 @@
   "repo": "rejeep/ansi.el",
   "unstable": {
    "version": [
-    20211104,
-    1420
+    20230306,
+    1823
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "2367fba7b3b2340364a30cd6de7f3eb6bb9898a3",
-   "sha256": "1n7h6l4icm6lks3zpvd83j1fzrnspw19rmz7c96vy7pdh1y4v3p3"
+   "commit": "c79806eacdf96e061abf5334f4c3364a995705d4",
+   "sha256": "0y4jifvy1jrc20q10dnh0fkzjxj6y2af4nr07k0047c2mfz69fmv"
   },
   "stable": {
    "version": [
@@ -5200,11 +5197,11 @@
   "repo": "LionyxML/auto-dark-emacs",
   "unstable": {
    "version": [
-    20230204,
-    129
+    20230307,
+    17
    ],
-   "commit": "ca90fc638cfaf70d5e0b82657d3d26cd0b289059",
-   "sha256": "1shjl1pck2m7ncpwjfz77ibddx3pz68gma1icccad7piz2c67zrj"
+   "commit": "dcb5b4e6da8553c43b8ad7aff51de477980e23d8",
+   "sha256": "1jw01nrl74wwvjvzgk857as7vb5cfbljyidbyy5rdffmkalnsj0g"
   }
  },
  {
@@ -6031,11 +6028,11 @@
   "repo": "vutran1710/Ayu-Theme-Emacs",
   "unstable": {
    "version": [
-    20230225,
-    1600
+    20230306,
+    1924
    ],
-   "commit": "16fc8d8085ca7763915fecd782ad11a596ca5773",
-   "sha256": "01ipwi06hqhz8zac4gc3gqjfcb3bsbx6armkf2zy31hjpz9b59kh"
+   "commit": "dc325520c1202463a0f05d4ece1644109830fef4",
+   "sha256": "0d8q6zk0axxs7s05pa4sq57ixznqfrp10abhxpayr4z0crf7kvmk"
   }
  },
  {
@@ -7315,6 +7312,25 @@
    "sha256": "077shjz9sd0k0akvxzzgjd8a626ck650xxlhp2ws4gs7rjd7a823"
   }
  },
+ {
+  "ename": "bibtex-capf",
+  "commit": "a400d5b255b8aba48aa32fe0a503df476053e4eb",
+  "sha256": "1014wj9wa8jv3vp9ddwqj205s37br7msfklv33ppwi14salqq9y5",
+  "fetcher": "github",
+  "repo": "mclear-tools/bibtex-capf",
+  "unstable": {
+   "version": [
+    20230226,
+    2331
+   ],
+   "deps": [
+    "org",
+    "parsebib"
+   ],
+   "commit": "7635fec3bc565acafbb6e1bff1cc711844f869ce",
+   "sha256": "0g5wnl3qch2nc3i4yv915zmxfjgcdrr5z6izxnv60g05ma19i66p"
+  }
+ },
  {
   "ename": "bibtex-completion",
   "commit": "873ae2af16e03c8e10494be3f0e7840eb27172a3",
@@ -7805,19 +7821,19 @@
   "unstable": {
    "version": [
     20230304,
-    907
+    2300
    ],
    "deps": [
     "posframe"
    ],
-   "commit": "a8c4b8c3c8b3add17b10b7323c86228e322513c3",
-   "sha256": "1wn89161rrad6sc3fqimic2nrvj78i12hq5v0a2lykzb510xvmk6"
+   "commit": "50cd50d4541be22091b11d3f6dcf4e9f1b9521af",
+   "sha256": "1kiayw5pva0dlrg3m4zv0fr4m4yb75d6imff9skwf4mp7jm4vhjd"
   },
   "stable": {
    "version": [
     0,
     6,
-    1
+    2
    ],
    "deps": [
     "posframe"
@@ -8507,11 +8523,11 @@
   "repo": "museoa/bqn-mode",
   "unstable": {
    "version": [
-    20230215,
-    309
+    20230305,
+    2258
    ],
-   "commit": "6089e141dd693f809673c518fa07283ffeadb734",
-   "sha256": "0npbl9gph5g80r69g8vc9g23h867dwnny2g40yj85la9c28rg7fd"
+   "commit": "f7a5713c301bc90a66108a233344d3fab449c1b1",
+   "sha256": "10baki2f38alaza2v7yav2lgb2dfxipc9xyraijwbzjrrwni08vf"
   }
  },
  {
@@ -9572,11 +9588,11 @@
   "repo": "rolandwalker/button-lock",
   "unstable": {
    "version": [
-    20200309,
-    1323
+    20230304,
+    2212
    ],
-   "commit": "9afe0f4d05910b0cccc94cb6d4d880119f3b0528",
-   "sha256": "1d893isxvchrqxw6iaknbv8l31rgalfc4hmppf0l87gxp5y9hxa2"
+   "commit": "1f7a89ca05b6167af7d1337ad23a5d923486caac",
+   "sha256": "12agr7c9q8mwm73z86vx1rpfsjsw1xacfpfkqy0k07p86lv5d8g5"
   },
   "stable": {
    "version": [
@@ -10216,14 +10232,14 @@
   "repo": "minad/cape",
   "unstable": {
    "version": [
-    20230215,
-    717
+    20230305,
+    1641
    ],
    "deps": [
     "compat"
    ],
-   "commit": "3e796a862d42743d33cd56fca041b6f2194db095",
-   "sha256": "0nvmqfp9rv2mrisyvwfr285yww22c6wb5by3s25c83ay2ivpi8ya"
+   "commit": "23ca151dd41c95ce41956a0483aefee4a92b07ea",
+   "sha256": "1l25avns13r51igb5jpmpxkb7dfs8c7266n8ycxqp46i8nag8hmr"
   },
   "stable": {
    "version": [
@@ -12224,15 +12240,16 @@
   "repo": "pprevos/citar-denote",
   "unstable": {
    "version": [
-    20230211,
-    528
+    20230305,
+    606
    ],
    "deps": [
     "citar",
+    "dash",
     "denote"
    ],
-   "commit": "3f8082fa68effced61a364a1ced333ed4fe33060",
-   "sha256": "00zmhrj9hy84gq5vbjn25xmlax7ksfp7gghqv62rgl493vcvs5va"
+   "commit": "2980b10410847628d717a3f4228cf1920359b744",
+   "sha256": "0a1ri3g7lg6l33mi2b5ay0vvgnzlliy6iwifc8ziw536ka494847"
   },
   "stable": {
    "version": [
@@ -13418,14 +13435,26 @@
   "repo": "Lindydancer/cmake-font-lock",
   "unstable": {
    "version": [
-    20211224,
-    2006
+    20230304,
+    2223
+   ],
+   "deps": [
+    "cmake-mode"
+   ],
+   "commit": "a6038e916bcca807ae695f7d7e5c300c3f38f415",
+   "sha256": "18kvs2yq6plw6lngs97wxl7qah5iwrnhq2q68aac9z8fpwq0vhz8"
+  },
+  "stable": {
+   "version": [
+    0,
+    1,
+    13
    ],
    "deps": [
     "cmake-mode"
    ],
-   "commit": "0d6111b36a66013aa9b452e664c93308df3b07e1",
-   "sha256": "12ga8ri7v9r5y46pghk80ww27i7nhbrg0r3s2ina42drlkkliqj4"
+   "commit": "a6038e916bcca807ae695f7d7e5c300c3f38f415",
+   "sha256": "18kvs2yq6plw6lngs97wxl7qah5iwrnhq2q68aac9z8fpwq0vhz8"
   }
  },
  {
@@ -16699,14 +16728,14 @@
   "repo": "minad/consult",
   "unstable": {
    "version": [
-    20230228,
-    1346
+    20230305,
+    729
    ],
    "deps": [
     "compat"
    ],
-   "commit": "5b2b9f572a9046d3235b4fae0e70ef129f735a26",
-   "sha256": "12aypq3d6xm115q94wrk5qkzkxgqisdwq56blf96zv5c2gkj64cf"
+   "commit": "20c65446f3631636260ac319b7744af55e3377a1",
+   "sha256": "12q1m13k0vhwvwnmdwfcv14xmnl8qc187j7k2l6vxyimgxxr9jxf"
   },
   "stable": {
    "version": [
@@ -19975,6 +20004,30 @@
    "sha256": "0d4zjbkzjcvlc1jaszicbln0dvwacbj6k1fb1bn34vgbabhckdys"
   }
  },
+ {
+  "ename": "darkman",
+  "commit": "4f44720c122daf7e5dafb74effeb690b00b8167f",
+  "sha256": "0vg7bg06y7hxrxmcf3qkzglpbl4pddczmw9n90gv7pzd21wj3mh4",
+  "fetcher": "github",
+  "repo": "grtcdr/darkman.el",
+  "unstable": {
+   "version": [
+    20230306,
+    52
+   ],
+   "commit": "47ae0f5bbd71477e5a242fecd4c86edc8aa26155",
+   "sha256": "1mx39lc50k8zz0dzlrgalicb667gxzsljh6rji0h529qm84hny3n"
+  },
+  "stable": {
+   "version": [
+    1,
+    0,
+    0
+   ],
+   "commit": "795c33bc0f9bb7461044417413a753d71ed96218",
+   "sha256": "02jk9rljs4a1kvw8c3vxjlka18w0rnyzyw84cv6rdbgjxifs7nhs"
+  }
+ },
  {
   "ename": "darkmine-theme",
   "commit": "e527d1335f5fd2aba5b00255a7d69adbc20585ff",
@@ -20103,11 +20156,11 @@
   "repo": "magnars/dash.el",
   "unstable": {
    "version": [
-    20221013,
-    836
+    20230304,
+    2223
    ],
-   "commit": "3df46d7d9fe74f52a661565888e4d31fd760f0df",
-   "sha256": "07g8rizz6bsjqymnbmjniv7v09d90x4zy5b9j8clmgyfy5040ivg"
+   "commit": "bdf4a5d868618532d34c7b5bae6ac382c3b58f67",
+   "sha256": "1sdl55xwbbzmrc4c1ql4d7zihhrrlfpkwhlc2pc0gyc9ni4fsc3q"
   },
   "stable": {
    "version": [
@@ -22709,26 +22762,26 @@
  },
  {
   "ename": "dired-single",
-  "commit": "41669decbb7ad5c4dbe152a863f16d87e7bba493",
-  "sha256": "13h8dsn7bkz8ji2rrb7vyrqb2znxarpiynqi65mfli7dn5k086vf",
-  "fetcher": "github",
-  "repo": "crocket/dired-single",
+  "commit": "52fe8f60a691af714ade2ee613d37d650508a283",
+  "sha256": "1xqczkhgplc20hx0zks6r55fr83afsva654ysarff8v3s7jn7hi8",
+  "fetcher": "codeberg",
+  "repo": "amano.kenji/dired-single",
   "unstable": {
    "version": [
-    20220917,
-    625
+    20230306,
+    626
    ],
-   "commit": "3bb53664ccdfb2f911667947be6b6c022e4ec758",
-   "sha256": "0xd61mr2h0p1hmid8wq0l80di3mglgvacl01zgsdw2jn93vwmj0b"
+   "commit": "c781b7dcff6e7f9a5060b067d2cdb0acbc840c49",
+   "sha256": "01p3m68pq2k2q3b94m2iy66mmra8zf9dfmn734ac5v6glrapx9gq"
   },
   "stable": {
    "version": [
     0,
     3,
-    0
+    1
    ],
-   "commit": "b254f9b7bfc96a5eab5760a56811f2872d2c590a",
-   "sha256": "1w243yq5m6zd6yvcsnvxf8162fd6i0l5izqj11mji7jzyqxl1ih3"
+   "commit": "c781b7dcff6e7f9a5060b067d2cdb0acbc840c49",
+   "sha256": "01p3m68pq2k2q3b94m2iy66mmra8zf9dfmn734ac5v6glrapx9gq"
   }
  },
  {
@@ -24127,15 +24180,15 @@
   "repo": "seagle0128/doom-modeline",
   "unstable": {
    "version": [
-    20230303,
-    847
+    20230306,
+    250
    ],
    "deps": [
     "compat",
     "shrink-path"
    ],
-   "commit": "c705089c8dd689e7d19edd3c148571cee2fb2864",
-   "sha256": "1wyvp58wzssk38ibmy0c2d3207nwpfv46lh6y07a7yh9hh6adwzc"
+   "commit": "236fa330c631228e9a513dea2f4598a29b7e8444",
+   "sha256": "0ng90jbgvf19npkslz2jah4dvy387wfczm2xyv2ja1v9bqbaw78k"
   },
   "stable": {
    "version": [
@@ -24670,8 +24723,8 @@
   "repo": "dtk01/dtk",
   "unstable": {
    "version": [
-    20220905,
-    1727
+    20230304,
+    2348
    ],
    "deps": [
     "cl-lib",
@@ -24679,8 +24732,8 @@
     "s",
     "seq"
    ],
-   "commit": "9710006877ad6e35b1f8f31858835d71917dc347",
-   "sha256": "0xblc8xgv22sg647z1isaa4zr5g3bbjm83z3xvpgjfm2y1plfhh9"
+   "commit": "8dffb1e53ac850b3e3698d57b150ed0282a44a7c",
+   "sha256": "1j7ksv2s98mdb8lb1971r0qlpvk0j56aa839537aqnzzh373xclj"
   }
  },
  {
@@ -26821,6 +26874,18 @@
    ],
    "commit": "f19f25279cab76d025f710ce3d373b92f9fad0ca",
    "sha256": "1lmh6f0bnil197lr9pr7rka84b0ja5b42khnvqlzw30gd1b446n6"
+  },
+  "stable": {
+   "version": [
+    0,
+    2,
+    0
+   ],
+   "deps": [
+    "triples"
+   ],
+   "commit": "f19f25279cab76d025f710ce3d373b92f9fad0ca",
+   "sha256": "1lmh6f0bnil197lr9pr7rka84b0ja5b42khnvqlzw30gd1b446n6"
   }
  },
  {
@@ -27365,11 +27430,11 @@
   "repo": "casouri/eldoc-box",
   "unstable": {
    "version": [
-    20230228,
-    237
+    20230305,
+    646
    ],
-   "commit": "16fbf1f17f09a8308d5e5df3a3a97277baa5736a",
-   "sha256": "100dlzzwaf09i3vp0dj8maf1is0pnp3r21iix41ymxrfcafx6hi1"
+   "commit": "1c2c45c888dc125ba91b3ea8ae6d6a2659b4961a",
+   "sha256": "0dd32bykrrgwk1hz52z61p3hpcm5azmhi0n2l57ssyh1c8za4iw3"
   },
   "stable": {
    "version": [
@@ -28034,11 +28099,11 @@
   "repo": "ideasman42/emacs-elisp-autofmt",
   "unstable": {
    "version": [
-    20230223,
-    2328
+    20230307,
+    230
    ],
-   "commit": "70f7070f4e79db4117892a2c5291d101b84c0710",
-   "sha256": "023c32anhia1j1ici7b4g92scps16mv160k03s1q7dgf430lw5ry"
+   "commit": "13a434ff5a4888fbadd3653f4fe892a55fb51045",
+   "sha256": "0jh85j6v27p6hrx2nmsp76cg8s9j5snp2a31c8dbj0b9c40gidqc"
   }
  },
  {
@@ -28201,15 +28266,15 @@
   "repo": "Wilfred/elisp-refs",
   "unstable": {
    "version": [
-    20220704,
-    2141
+    20230306,
+    1618
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "af73739084637c8ebadad337a8fe58ff4f1d2ec1",
-   "sha256": "0kbx2dxvbidl2fjxw41hhdhk4iicvdf9zwxmgdr2glrf3sv9ncb5"
+   "commit": "c7bbe44bdffb50de98cb322c4451c2fdb176eb48",
+   "sha256": "1ar906p2n7kya68fq502r89hq49xdrhb80c1ysqklig0bzw8z4j0"
   },
   "stable": {
    "version": [
@@ -28825,8 +28890,8 @@
   "repo": "emacs-elsa/Elsa",
   "unstable": {
    "version": [
-    20230304,
-    1228
+    20230305,
+    1645
    ],
    "deps": [
     "cl-lib",
@@ -28835,8 +28900,8 @@
     "lsp-mode",
     "trinary"
    ],
-   "commit": "2126a72f6d5d632741d9f5209997fb4f11133fd7",
-   "sha256": "0ldf83nddj7fixd5wplbhfh9vw3a684rzbxd24qbb23nsivhpqim"
+   "commit": "1fb0f698d9305bcfb501aca1ae9476979ed67117",
+   "sha256": "1lg6ins21h2d1g6jg3yir4qkk2cicn21ilcyjpxi93a2xb648ayj"
   }
  },
  {
@@ -29425,14 +29490,14 @@
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20230301,
-    1415
+    20230306,
+    316
    ],
    "deps": [
     "compat"
    ],
-   "commit": "a6ea648cac9edc06b60b9b08f9b2b2c392163bd9",
-   "sha256": "0qn02yk9gk3knsq6kwbkkjpcr5zf0b1v24faj1fxbh1s009n8wbn"
+   "commit": "35dddbafedf231dc27b976736b353fc1fd238650",
+   "sha256": "135znr5yvxvyshzwdb1bn59lf14wplqyc6vqc46318vvmar9bi5a"
   },
   "stable": {
    "version": [
@@ -29630,16 +29695,16 @@
   "url": "https://git.savannah.gnu.org/git/emms.git",
   "unstable": {
    "version": [
-    20230206,
-    1841
+    20230306,
+    1833
    ],
    "deps": [
     "cl-lib",
     "nadvice",
     "seq"
    ],
-   "commit": "43c61412492229eb641fe572c89c826d8fcf64d9",
-   "sha256": "1v6hvfhzz8vxm25w5kk4dfkml1mkq6h849qw9qffhd7v6abyfvl9"
+   "commit": "c8b64ecc934a0832c91ca59813aceaf868540707",
+   "sha256": "0qp7b3vs0smihhspxqxwfg4j6f8bgxn5vxskxfb4hxnjml4078z1"
   },
   "stable": {
    "version": [
@@ -32940,15 +33005,15 @@
   "repo": "emacs-evil/evil-collection",
   "unstable": {
    "version": [
-    20230226,
-    2219
+    20230304,
+    2054
    ],
    "deps": [
     "annalist",
     "evil"
    ],
-   "commit": "4d10a2d3305bbe28c1e11a059e3e9c8d2cdaad01",
-   "sha256": "0w014pa2qfd88zq4ihsz80lgshhfya61mncafnjxbf5rz2c5cxls"
+   "commit": "bd99ea07dea3c851939549a3abb5167b8ac21f33",
+   "sha256": "1bglxqwv269iig3bd6c2qdzdxzki49rj2gijdz83bl99n7hyc2fh"
   },
   "stable": {
    "version": [
@@ -36042,8 +36107,8 @@
   "repo": "jumper047/fb2-reader",
   "unstable": {
    "version": [
-    20220820,
-    1607
+    20230305,
+    2309
    ],
    "deps": [
     "async",
@@ -36052,8 +36117,8 @@
     "s",
     "visual-fill-column"
    ],
-   "commit": "8138cc3b674c911e92d280b97a5fdbbdf6e3182d",
-   "sha256": "1qg7ndkr4mv5wfgss05iq3gnj2s9nx6pmikli0s3m3cilxp6c53k"
+   "commit": "9836db284749e0cef4c43c2cb5358c82ae9b8589",
+   "sha256": "0vx4b9wnmx1bng8wak5r7yryyvgib4m46l6b877xzkdhsjr3rbsi"
   }
  },
  {
@@ -36296,15 +36361,15 @@
   "url": "https://repo.or.cz/ffmpeg-utils.git",
   "unstable": {
    "version": [
-    20230212,
-    55
+    20230305,
+    709
    ],
    "deps": [
     "alert",
     "transient"
    ],
-   "commit": "7ae311d235514b7b5bf12dc2c214856856c2c411",
-   "sha256": "002f7s6dncmlzv40v2ngp7165fkxyb1rc5malfx57jf4y5cs9vp6"
+   "commit": "064d61527bc6b6a1d0fb0065f8a7bae3bbd4cefc",
+   "sha256": "1aack840fvczgf620ab9bxh5r61zcj0cz90lw9l17fg3bw0fci4i"
   }
  },
  {
@@ -37638,8 +37703,8 @@
   "repo": "flycheck/flycheck",
   "unstable": {
    "version": [
-    20230226,
-    6
+    20230306,
+    414
    ],
    "deps": [
     "dash",
@@ -37647,8 +37712,8 @@
     "pkg-info",
     "seq"
    ],
-   "commit": "2f73050144e1ec0aca312cbe37aee3233ba45217",
-   "sha256": "1nhyq2n2j5k0p067cvh6qj93p8174zzq0mi11qan6df4ha231hg4"
+   "commit": "5f2ef177cb21ae8b73714575802beef04abd0f5e",
+   "sha256": "1bcd6527rnr0d51jkzvmvn1iz0z8phmm1yyvi1wjv96vf8y39cd9"
   },
   "stable": {
    "version": [
@@ -42314,8 +42379,8 @@
   "repo": "magit/forge",
   "unstable": {
    "version": [
-    20230222,
-    1917
+    20230306,
+    1332
    ],
    "deps": [
     "closql",
@@ -42329,8 +42394,8 @@
     "transient",
     "yaml"
    ],
-   "commit": "ba35ffc9bafc6457cc95633904e53e34e544543f",
-   "sha256": "1s7mdprdl2rd9cwnig854gypxqgpyl4xy824vly3lp0rffw7n9v7"
+   "commit": "91e26db79dbb16af7226229d99d7ba75920aff1a",
+   "sha256": "0asyv2b73f0p4f2z3c7m4265d04424irz3dpbp4z8dzm3gcfg8yl"
   },
   "stable": {
    "version": [
@@ -42385,15 +42450,15 @@
   "repo": "lassik/emacs-format-all-the-code",
   "unstable": {
    "version": [
-    20230223,
-    2008
+    20230306,
+    534
    ],
    "deps": [
     "inheritenv",
     "language-id"
    ],
-   "commit": "c6f33e6efb55b5e5112d3d1366fea910d3629de2",
-   "sha256": "07xrrkiz0mxkw4hn92j3f19ghpwljbxnkbmq77yi6mlah7lrgcqa"
+   "commit": "91ea3c16f594294b8064e61c4b14c5264d88e24d",
+   "sha256": "05hv9p4nhlxm8wbjs5niai3q24wba3gblm9xplzgw82lca0l0wk4"
   },
   "stable": {
    "version": [
@@ -43799,14 +43864,14 @@
   "repo": "emacs-geiser/geiser",
   "unstable": {
    "version": [
-    20230228,
-    345
+    20230305,
+    1604
    ],
    "deps": [
     "project"
    ],
-   "commit": "bd12f2dc6c5949e260f094fb60737498cd0ae9a5",
-   "sha256": "16qi3vk1yps4f5v98ipdl5kq0jq5qlnlpx8c598csj9yk86p1hsw"
+   "commit": "e6976b5f95f4930c20bd4e775d8b94f9dfc0e6f2",
+   "sha256": "1qkmdmikb1lxglaxdz7ph95s325gzng52s0ssikal7i4fndlyxrx"
   },
   "stable": {
    "version": [
@@ -50075,15 +50140,15 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20230224,
-    658
+    20230307,
+    528
    ],
    "deps": [
     "helm-core",
     "popup"
    ],
-   "commit": "4d42ea5d0797696e6301ee5e193707ea394631e2",
-   "sha256": "1yarkycw8ly7iamj5gb0alzq8izyfizcgzym9clz7mis73v87afp"
+   "commit": "a761d01d8bdb1c5ce07a7662e3f88875da8f8c6c",
+   "sha256": "1ky4sma7vc6cb19mkn3a9c9170sl32rlpddgca37k15zn18q2ipg"
   },
   "stable": {
    "version": [
@@ -50981,14 +51046,14 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20230227,
-    649
+    20230306,
+    1713
    ],
    "deps": [
     "async"
    ],
-   "commit": "e8957d1b38abd554aecfb2bf87ffc88b8d3311a7",
-   "sha256": "1xnnslv3gdqniwakz5xlxzdbvyiq1kja4rfka6z9gav4jqbvck1a"
+   "commit": "d6b3adb4a6e89b4de0e58fe9b080020456568c8d",
+   "sha256": "1j6b0f7i9yw5ylhpcqvi424cpk11cmi9zgy7cx7mmxag974yfvsn"
   },
   "stable": {
    "version": [
@@ -59264,11 +59329,11 @@
   "repo": "ideasman42/emacs-theme-inkpot",
   "unstable": {
    "version": [
-    20230110,
-    950
+    20230306,
+    3
    ],
-   "commit": "fa0746d927ad205b2f17589e67703c18f42aacf4",
-   "sha256": "1q8mqz8635fgg1jsp0gypngjicymnfw1ba50hvvzd4nigg107xhz"
+   "commit": "f30a84f3d98e5682ef123136394e5859752c5168",
+   "sha256": "02752q789br4gk05k1b8mdb031cdplcqznkfja5s11vx92sxl628"
   }
  },
  {
@@ -59451,6 +59516,21 @@
    "sha256": "112s3c0ii8zjc6vlj2im2qd2pl3hb95pq4zibm86gjpw428wd8iy"
   }
  },
+ {
+  "ename": "inspire",
+  "commit": "1972431bea651285e5404c226764947212ce0609",
+  "sha256": "1gig3im10nbspdiw31fpf0s19xw58jvyfwvp3mli8zqsa688h6yy",
+  "fetcher": "github",
+  "repo": "Simon-Lin/inspire.el",
+  "unstable": {
+   "version": [
+    20230222,
+    719
+   ],
+   "commit": "1157f8e16b0e7b6d68184993cb94332b0cb5494c",
+   "sha256": "1728v550alj6n9q7yr6r9p88f0imczb7b9f04wxwwf648ck4d2jq"
+  }
+ },
  {
   "ename": "instapaper",
   "commit": "a187008942c14dc09f7952a3c5b2e320553cb5c9",
@@ -62696,11 +62776,11 @@
   "repo": "iwahbe/jsonian",
   "unstable": {
    "version": [
-    20230117,
-    2212
+    20230305,
+    1915
    ],
-   "commit": "d0583a890a8e43845935c31de9f069192011451e",
-   "sha256": "1ccp7fm9cdq51p00b70plyxwfqp0j4241airxa0hd868m4vi08pz"
+   "commit": "8827918900f6c3e77846be0b4ad6fb42f670a84f",
+   "sha256": "1ay8ccpgifxlk41ik04b4870vvfyq42cib348wm06rpazwjv07vp"
   }
  },
  {
@@ -63233,14 +63313,14 @@
   "repo": "TxGVNN/emacs-k8s-mode",
   "unstable": {
    "version": [
-    20211121,
-    518
+    20230305,
+    1039
    ],
    "deps": [
     "yaml-mode"
    ],
-   "commit": "083bcffbfeeaf5e79015a012b4dbf2f283a493ab",
-   "sha256": "14zrrfkpnh821hpa1d8bpcvmzc654ibjd0sf78v5jckjswh3vqfl"
+   "commit": "83266cecd6a39cdf57d124270646047860bfb7ab",
+   "sha256": "0vnq41dg20nwixcdabjz88pnhdis8c1rpc7g7sxmkzk8gfgcilmv"
   },
   "stable": {
    "version": [
@@ -63520,15 +63600,15 @@
   "repo": "ogdenwebb/emacs-kaolin-themes",
   "unstable": {
    "version": [
-    20230126,
-    2302
+    20230305,
+    1910
    ],
    "deps": [
     "autothemer",
     "cl-lib"
    ],
-   "commit": "e69a183c1173f7f9ee19ad06ab109ade3811ae77",
-   "sha256": "0csiglvggxqliakgx94dmy5bifgj72dal6w6shrg1q1abq2ra995"
+   "commit": "f16e5ca9133ea0b5c096c3f845bd5e0e284b1a0b",
+   "sha256": "1q7lnysh8v8vzr0s7y62ay0mcmiz40i504ixf7n4jhvpcsffcasr"
   },
   "stable": {
    "version": [
@@ -64326,11 +64406,11 @@
   "repo": "chyla/kill-file-path",
   "unstable": {
    "version": [
-    20221205,
-    1119
+    20230306,
+    1041
    ],
-   "commit": "88de62d038d7e6e0e0a217c4773a1871549c7c3d",
-   "sha256": "0dry8wlci74qwpaaw8fic54hack71qhsybgbqvv48ly6a811rcpi"
+   "commit": "5dcbce69cbae17665216a32dd20f27de54c62972",
+   "sha256": "1jn1sgvzjqnfzw40qm8miqp6q9gfd96n908njg50vhlir7b39c3n"
   }
  },
  {
@@ -64558,11 +64638,11 @@
   "repo": "vifon/kmacro-x.el",
   "unstable": {
    "version": [
-    20230303,
-    2339
+    20230306,
+    139
    ],
-   "commit": "913e08cfa377eb1537ed066e2a4f08b8d8d59a5e",
-   "sha256": "1dhpghbaqdjsmwkhf96qi7cakzbwm4gpw7wjr9l75dnw132fczn9"
+   "commit": "a351644a691cf9ef83a819daf8a5ba91b1c1865d",
+   "sha256": "0f8kr1ff9l7cwydyc0f9vh34wb8j8cmcvvmh46x6x21gc3h154ha"
   }
  },
  {
@@ -66564,14 +66644,15 @@
   "repo": "jumper047/librera-sync",
   "unstable": {
    "version": [
-    20210827,
-    2300
+    20230306,
+    17
    ],
    "deps": [
+    "dash",
     "f"
    ],
-   "commit": "b6b97adc08c26b1595249e1c129793100f4ca26e",
-   "sha256": "0795vbq794clynxcpqrzjsk8d3qisk71bpambcrbiwikpg051fv3"
+   "commit": "29e158fc478d5817dffc4045b067feed4c3d0dbe",
+   "sha256": "092vksf1dazc194k09m3p2i17wb0jq8xxldrzlqjzd6hnlfmp3ln"
   }
  },
  {
@@ -66725,8 +66806,8 @@
   "repo": "emacs-vs/line-reminder",
   "unstable": {
    "version": [
-    20230104,
-    1211
+    20230305,
+    2230
    ],
    "deps": [
     "fringe-helper",
@@ -66734,8 +66815,8 @@
     "indicators",
     "ov"
    ],
-   "commit": "41a22589ebc3843f6736669a4517014800f09e16",
-   "sha256": "052viq2qjm8x1ah1hkba0pqafdmbm63dlp1mw3l5kzjrn8rv308m"
+   "commit": "ea916b5c040cbc7e39b46c1137b4d0bf5c19a241",
+   "sha256": "1nwb775knpmg68432hb5y63vrajqk7kxy48rrgm26m0zmbvld83f"
   },
   "stable": {
    "version": [
@@ -68810,7 +68891,7 @@
   "unstable": {
    "version": [
     20230304,
-    1615
+    2108
    ],
    "deps": [
     "dash",
@@ -68821,8 +68902,8 @@
     "markdown-mode",
     "spinner"
    ],
-   "commit": "eb9c9c914b50bfa281453ab1df09243b2eb0bf3b",
-   "sha256": "17m21i56wxg0mnqnbv4yjd8c841ibj1xy2bdd6v39xw3c8fhjfsv"
+   "commit": "5d5825b837734772c760052c2a196eb0ce736eaf",
+   "sha256": "180rbqj4hq3fm17zwcqbvhwha7ssy3is4wby6mhrm4k3drzqqa7z"
   },
   "stable": {
    "version": [
@@ -69756,8 +69837,8 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20230302,
-    2135
+    20230306,
+    2221
    ],
    "deps": [
     "compat",
@@ -69767,8 +69848,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "b926ab0e051e497e8ed43754cfd2012d23dbfc4c",
-   "sha256": "1k1hdhj9nwv0ylwkwg3mvkgv5mhnyzscdck8qdfn18s7x2p5952x"
+   "commit": "7fd62479b1127a4df3b073084fba3fd229f30f4c",
+   "sha256": "1gax45115k5xnyv7srdw75zr1jzw8y6djpqcvasflvi3425y55m8"
   },
   "stable": {
    "version": [
@@ -70418,8 +70499,8 @@
   "repo": "alphapapa/magit-todos",
   "unstable": {
    "version": [
-    20230222,
-    132
+    20230307,
+    549
    ],
    "deps": [
     "async",
@@ -70431,14 +70512,13 @@
     "s",
     "transient"
    ],
-   "commit": "c6f3fd03aa5b750636c2647253f21cc03329566c",
-   "sha256": "1nmym73i90fik9949cwzh615bm7h8vj9k6fbn6i4ms97f6wy715p"
+   "commit": "7724259a008144b8cfc6cacdae3e764f207a03e7",
+   "sha256": "184b650lsq9h93ibx8lmr9xn5kjmr0czxx2vzdn8frkbrhdig0sw"
   },
   "stable": {
    "version": [
     1,
-    5,
-    3
+    6
    ],
    "deps": [
     "async",
@@ -70447,10 +70527,11 @@
     "hl-todo",
     "magit",
     "pcre2el",
-    "s"
+    "s",
+    "transient"
    ],
-   "commit": "d6712f3a254e4e067e6cdc3e949bb13af83a4de5",
-   "sha256": "12ay02vk6bk77k33mhlqi41m03a77y80b15rj1dbh1n6jfrjwkfy"
+   "commit": "7724259a008144b8cfc6cacdae3e764f207a03e7",
+   "sha256": "184b650lsq9h93ibx8lmr9xn5kjmr0czxx2vzdn8frkbrhdig0sw"
   }
  },
  {
@@ -71103,14 +71184,14 @@
   "repo": "minad/marginalia",
   "unstable": {
    "version": [
-    20230302,
-    252
+    20230305,
+    733
    ],
    "deps": [
     "compat"
    ],
-   "commit": "6aa48ab592d209449800e1dc04c083007b5a6fcf",
-   "sha256": "02ycfa6j2hg11r3b92yfzyn2abydmahzgwnakbl48dca6k84xz3m"
+   "commit": "ec2e99f8a12a818ddac2f7db8438477725a1a067",
+   "sha256": "16dnq5nxn8nhasqqfzlzfva50v8vx75sq050xykazzg1vd7rha6m"
   },
   "stable": {
    "version": [
@@ -71229,11 +71310,11 @@
   "repo": "jrblevin/markdown-mode",
   "unstable": {
    "version": [
-    20230227,
-    342
+    20230306,
+    2344
    ],
-   "commit": "f4567202bbe76a211e454525e6d093a86a1cef14",
-   "sha256": "0zbfrpqb3aa1imn746gnnr76q6gphir056aqgbin9lbzzzipw979"
+   "commit": "ece1dd845904b08ab78598dc7e1a2eaf7875d1c4",
+   "sha256": "1caiixdlj25dajcy2d0sdnmsv0isqj3sblnz7nw9gl48r9jmj3gc"
   },
   "stable": {
    "version": [
@@ -71559,16 +71640,16 @@
   "repo": "martianh/mastodon.el",
   "unstable": {
    "version": [
-    20230301,
-    2133
+    20230305,
+    1245
    ],
    "deps": [
     "persist",
     "request",
     "ts"
    ],
-   "commit": "6eb7c27bef937ec76f3dba0ae19b57de4561bf8f",
-   "sha256": "0rh0a1bpba5zmkpa4rnyz7czdb8ggj3gwzyxqld9jb00ahwlrdfp"
+   "commit": "1e2fd43dbc1f6a4dbea74900ed67e9f328798603",
+   "sha256": "0m41v4qjcs1xp1m2h1fkrmkqs590z1y5a8x886m2sr91v75w7kkm"
   },
   "stable": {
    "version": [
@@ -72760,11 +72841,11 @@
   "repo": "purpleidea/mgmt",
   "unstable": {
    "version": [
-    20220806,
-    306
+    20230305,
+    2331
    ],
-   "commit": "3cea4223657cdbb32fcb0afc54bb736388dfbd5e",
-   "sha256": "018spmlvb30x8qxvsr8avbngvcn0qcvzyh5520jwrm0q0yhnvb4x"
+   "commit": "a7624a2bf97c4dd99745935f68883df907c2e9b3",
+   "sha256": "19q4355vlyvaj4cnp1rqh0dzfkga1ah8q7hrsypxjqlj1hrngmqr"
   },
   "stable": {
    "version": [
@@ -73036,14 +73117,14 @@
   "repo": "kiennq/emacs-mini-modeline",
   "unstable": {
    "version": [
-    20220910,
-    1508
+    20230306,
+    1521
    ],
    "deps": [
     "dash"
    ],
-   "commit": "55ad82056dd26bbf60585574927ef28441d318d8",
-   "sha256": "05zswpi1anv4fd09wkspfxm0kwfcvp97hmwwlhw41vb3mhqk6czk"
+   "commit": "86e753b6c38a06b0fc80d7560aa6a25245fd4d38",
+   "sha256": "1x1lrhr7rvwgqqb1ddqxf4q26q21cacjiik8v5w3pl4y34xrq9ba"
   },
   "stable": {
    "version": [
@@ -74103,6 +74184,21 @@
    "sha256": "1fgn7al4zwz2k5wb5dy3byqg9lsrjk9fra341mxh5ma2pfwxjgps"
   }
  },
+ {
+  "ename": "mono-complete",
+  "commit": "8b7876334ac405db71d57f92595f979a42379776",
+  "sha256": "0rmvmdaxwp31hjwsq39q8ca5h575na8yimpzhpsm2cnfxg4knrgk",
+  "fetcher": "codeberg",
+  "repo": "ideasman42/emacs-mono-complete",
+  "unstable": {
+   "version": [
+    20230307,
+    101
+   ],
+   "commit": "8ea1a54e361abd782fa438d4fb4d3c5cdaa694a3",
+   "sha256": "1s4wzgr52778aamlhxd634gc8djq027rpiilxg7yqz0qfxxk3fha"
+  }
+ },
  {
   "ename": "monochrome-theme",
   "commit": "d00b78ead693e844e35c760fe2c39b8ed6cb0d81",
@@ -80138,11 +80234,11 @@
   "repo": "ideasman42/emacs-theme-oblivion",
   "unstable": {
    "version": [
-    20230112,
-    636
+    20230306,
+    1
    ],
-   "commit": "751687dd6163593fca2b21bb06a75ac2597de055",
-   "sha256": "124zsjcy3bs68gdcwqb0x7qhhz6lk1pvhaq11yskgyik7ig1ydzi"
+   "commit": "b1181a024a1c2295a42915c0110ac9816844aff6",
+   "sha256": "1mivad94fkwgrydgpby3xzql5v4vrh2lf9a525ca5f4xvdqbx4sv"
   }
  },
  {
@@ -80206,20 +80302,20 @@
   "repo": "ocaml-ppx/ocamlformat",
   "unstable": {
    "version": [
-    20230224,
-    907
+    20230306,
+    1907
    ],
-   "commit": "c94ead524c8294a8496b9efde7a6817a9a79f26b",
-   "sha256": "1h8pr68wql5qia3wqgfczz0m5m4ql44c39bbnhlnld039fsva42y"
+   "commit": "651f767b48e14ba6b24db9421306942d9e51adcc",
+   "sha256": "00jfipp5ibz6yp5ismwnhq0gqlgwnsb2i4k2i64h9drq30pdcdzz"
   },
   "stable": {
    "version": [
     0,
     25,
-    0
+    1
    ],
-   "commit": "c94ead524c8294a8496b9efde7a6817a9a79f26b",
-   "sha256": "1h8pr68wql5qia3wqgfczz0m5m4ql44c39bbnhlnld039fsva42y"
+   "commit": "651f767b48e14ba6b24db9421306942d9e51adcc",
+   "sha256": "00jfipp5ibz6yp5ismwnhq0gqlgwnsb2i4k2i64h9drq30pdcdzz"
   }
  },
  {
@@ -83317,30 +83413,30 @@
   "repo": "ndwarshuis/org-ml",
   "unstable": {
    "version": [
-    20220711,
-    1528
+    20230304,
+    1913
    ],
    "deps": [
     "dash",
     "org",
     "s"
    ],
-   "commit": "385e3bee497f858705144d7ab5e6570d31d3ffe8",
-   "sha256": "0j506lp3lgf9iz94ag041bpdcr837j5lmbazq7v3brblm43dvh9p"
+   "commit": "8c8e08bfbcbcd504684fe8b68cd0e87ed92c652f",
+   "sha256": "01z8zy9vmqk371ch3n1wyzblkc27brqc76zbsgaw6r9kcwngz5qc"
   },
   "stable": {
    "version": [
     5,
     8,
-    4
+    5
    ],
    "deps": [
     "dash",
     "org",
     "s"
    ],
-   "commit": "b81c3035b7e3487f2155323ec570a493607ff575",
-   "sha256": "0j506lp3lgf9iz94ag041bpdcr837j5lmbazq7v3brblm43dvh9p"
+   "commit": "75a5569dc4fa6e46000e5c3913f34ec0643561ad",
+   "sha256": "01z8zy9vmqk371ch3n1wyzblkc27brqc76zbsgaw6r9kcwngz5qc"
   }
  },
  {
@@ -83369,11 +83465,14 @@
   "repo": "minad/org-modern",
   "unstable": {
    "version": [
-    20230215,
-    718
+    20230305,
+    736
    ],
-   "commit": "42fdbd2d27f5a8652593577a200eeea96555d018",
-   "sha256": "09i85yfg8knkf3z2yrx2wzj1fqsy8f8hxz184zjdacaj4xygpzj6"
+   "deps": [
+    "compat"
+   ],
+   "commit": "8038f63088ca40397417a000aeaea0e51128bf3e",
+   "sha256": "1i1x332bk2klxqq7x93gwqb0gmspcvjh28z0d1xzc9vplzz97mrl"
   },
   "stable": {
    "version": [
@@ -84509,18 +84608,17 @@
   "repo": "org-roam/org-roam",
   "unstable": {
    "version": [
-    20230223,
-    645
+    20230305,
+    1720
    ],
    "deps": [
     "dash",
     "emacsql",
-    "emacsql-sqlite",
     "magit-section",
     "org"
    ],
-   "commit": "e73807efe135c5797d7a94c0f205a7fbd4b2e781",
-   "sha256": "1d75paijz6dv1qqpj68j412wbcrpxqxdlqhpp3wg4d1gx414cniy"
+   "commit": "b5436f3410d76206a0884a64769383dcebc85a1f",
+   "sha256": "0wc76n0hx6z5cdnm75q5vxl2a2hsjhs5mz6inb1bw56xlllg2nsr"
   },
   "stable": {
    "version": [
@@ -85164,15 +85262,15 @@
   "url": "https://repo.or.cz/org-tag-beautify.git",
   "unstable": {
    "version": [
-    20230228,
-    1622
+    20230306,
+    2247
    ],
    "deps": [
     "all-the-icons",
     "org-pretty-tags"
    ],
-   "commit": "1902d475b47b342d250c934ad26e2b35d6aafb4d",
-   "sha256": "0i4cr0yqry2m3grk11nqlpa9jaz8vwfa17qia5hpvnsxi9q5jzdi"
+   "commit": "b0341f709f60fa294f3826f7e8a503cad9dfcfc4",
+   "sha256": "0visnliyjlb3wqiyfgdh2adzx23fvk4pasxg1ch1rwzzfqx15bl0"
   }
  },
  {
@@ -85446,11 +85544,11 @@
   "repo": "takaxp/org-tree-slide",
   "unstable": {
    "version": [
-    20230304,
-    726
+    20230305,
+    441
    ],
-   "commit": "badeab8bed56b41979ce65894e8c267db3ae9663",
-   "sha256": "0z8pgx5l16h14hal7401vq8ng64m5vzi7b533pamxcnsv1czkhxa"
+   "commit": "07906356f0b8d8ac51645b0994b8108deb53003d",
+   "sha256": "0fqhcf1ha5gbpy5r3k1sgimlszggg4vraghbbgbxrj6rrpralxag"
   },
   "stable": {
    "version": [
@@ -86483,14 +86581,14 @@
   "repo": "minad/osm",
   "unstable": {
    "version": [
-    20230220,
-    1723
+    20230305,
+    737
    ],
    "deps": [
     "compat"
    ],
-   "commit": "6c0054004174840be106b3627a4b704a197bad6a",
-   "sha256": "1wak2nif0mwvvfyswjhs6cdymhxvhdr1c5l0brhavla62npnzbah"
+   "commit": "619966a8a9096056294c0d235187519f87df61e4",
+   "sha256": "0s742ycqrv0i18iwy0dfp0yi6d22x9pqdg8qb51b9pyk8m35srda"
   },
   "stable": {
    "version": [
@@ -87806,14 +87904,14 @@
   "repo": "lorniu/ox-spectacle",
   "unstable": {
    "version": [
-    20230210,
-    113
+    20230307,
+    316
    ],
    "deps": [
     "org"
    ],
-   "commit": "0bca84ff6d3c49e4ca1bf5c3922ed261aafa3635",
-   "sha256": "1fnyywr4zhnb4wgimz9md0y1p4wlb6g1h4520jlb6yxlcpkng7gl"
+   "commit": "85c617200587eb3f7954c278b6cde44f8d43fd87",
+   "sha256": "02z8fdc7lcj10xh3ix58ddk96wqkrxxgsfsc1061c62fq1b6l5bs"
   }
  },
  {
@@ -90768,11 +90866,11 @@
   "repo": "emacs-php/php-mode",
   "unstable": {
    "version": [
-    20230212,
-    731
+    20230305,
+    2120
    ],
-   "commit": "fb11df8268b7099766264cd53836ef159746adbd",
-   "sha256": "083nsw65d1zvknxyvwnxw8n8fjc566w940x5lgxz937afy6qxvfq"
+   "commit": "a399e6a531255a2274db906cbb207e486f16b314",
+   "sha256": "1wz5wk4vly91rq6d7ffyvy4zz3mb4kb8mdvhp63nkkyjbg8ynm36"
   },
   "stable": {
    "version": [
@@ -94248,11 +94346,11 @@
   "repo": "bbatsov/projectile",
   "unstable": {
    "version": [
-    20230228,
-    706
+    20230306,
+    636
    ],
-   "commit": "5143d32abd92ed111dc0cb69bf21946de7c6eadc",
-   "sha256": "0f8fr177s8khrd01bw6b6rqyi2g3x6a1gvsryz23xms6w0d636hl"
+   "commit": "76475745fb408fa716b2b43c436ba07a56836f89",
+   "sha256": "0j4b3gxm4plyr6hychbwhydqk73g2ysknqzx9sr5887g8rba3dwz"
   },
   "stable": {
    "version": [
@@ -100193,11 +100291,11 @@
   "repo": "DerBeutlin/ros.el",
   "unstable": {
    "version": [
-    20230226,
-    826
+    20230305,
+    1312
    ],
-   "commit": "a0d33da83424deeea484565a13c6930bda9b176a",
-   "sha256": "0y7zx4m3h3zm0slmmmsmrwrsv57hwc1nwfd1jn8cjl7hrrkj3z03"
+   "commit": "f06fdba4bc5a98b15b620d2d737c9bb3720ef593",
+   "sha256": "0idvzkz29jvnrfr62spc3g2iklrdyi2gmi2135w2dsmvajsijabn"
   }
  },
  {
@@ -101526,14 +101624,14 @@
   "repo": "openscad/emacs-scad-mode",
   "unstable": {
    "version": [
-    20230218,
-    2025
+    20230305,
+    739
    ],
    "deps": [
     "compat"
    ],
-   "commit": "3be01e4213f6828234e73c1f7ec66c0fb594abef",
-   "sha256": "1pppds3zbyhxqqwslar9bb9l7arcia2igajchxpaf9l8yxf8kw3c"
+   "commit": "9d12bb70dde41d0abd32eb9096183f585a33b996",
+   "sha256": "1wqpxwi6kyw83mmlpkall7as31115jffd6s7fkyi3y73arz6xg3h"
   },
   "stable": {
    "version": [
@@ -101675,21 +101773,6 @@
    "sha256": "1i8dh5dwmdl0vxgrz48qamzxj89zr0sz0ylxvc7qkkbdrs325if8"
   }
  },
- {
-  "ename": "scion",
-  "commit": "a6ff6bbfa11f08647bf17afe75bfb4dcafd86683",
-  "sha256": "18nh0bch29ikd2ang7w36n95a5sf3halvlz0dh7sh4zxcpp00n2s",
-  "fetcher": "github",
-  "repo": "nominolo/scion",
-  "unstable": {
-   "version": [
-    20130315,
-    1255
-   ],
-   "commit": "99b4589175665687181a932cd836850205625f71",
-   "sha256": "0ark720g0nrdqri5bjdpss6kn6k3hz3w3zdvy334wws05mkb17y4"
-  }
- },
  {
   "ename": "sclang-extensions",
   "commit": "f2095549944ca28d6a2d6a90d5ab3ba9c27997a8",
@@ -104544,14 +104627,14 @@
   "repo": "laishulu/emacs-smart-input-source",
   "unstable": {
    "version": [
-    20230302,
-    1219
+    20230305,
+    1006
    ],
    "deps": [
     "terminal-focus-reporting"
    ],
-   "commit": "24360d83e25fc040792a7888ec4a032b8949e09c",
-   "sha256": "1g7s2qvfpxagsqylw0n0gymsc508jwfnm838fp4xpa1s2cap1pj8"
+   "commit": "e4142baa470e5f33dd508bce0264359dc5204b6f",
+   "sha256": "1yhlc8wpnay8fj9m5n9sy1mzdqs2sq7bkdabbc2cv5pczj88ndbv"
   }
  },
  {
@@ -107148,11 +107231,11 @@
   "repo": "condy0919/spdx.el",
   "unstable": {
    "version": [
-    20230224,
-    116
+    20230306,
+    121
    ],
-   "commit": "66afaeda787edbb509b24fd3999763493822d3f5",
-   "sha256": "17h6qqglxrj11m9ck2r1cija916bsrpdlyy2iwg7xarmk9dxwpc8"
+   "commit": "510679fd72ace18c5fc0c7d5f25c1fe67ba14c6f",
+   "sha256": "1rn5xcl0z4q5syb7p9khg5rr5wfbpyi3i4wd4r47lkpxvp5nan55"
   }
  },
  {
@@ -109848,8 +109931,8 @@
   "repo": "drym-org/symex.el",
   "unstable": {
    "version": [
-    20230119,
-    1943
+    20230305,
+    2124
    ],
    "deps": [
     "evil",
@@ -109862,8 +109945,8 @@
     "tree-sitter",
     "tsc"
    ],
-   "commit": "cddb1644ce1fff6724280cc5eae7f6ed1597ae80",
-   "sha256": "1p3h9qlkvzjniq599awhjz3gy65nz8hwjq5fx9gbgda37v3fag71"
+   "commit": "cb49fd5b7046f5715041fbac5b080547e088ec25",
+   "sha256": "06p3xd5f5c1wkypl10c4d0r9iq77qibayv4brzj5a3cvmxzlyafw"
   },
   "stable": {
    "version": [
@@ -110629,6 +110712,21 @@
    "sha256": "1fs4rhb4g7s7x3cvqv9d2x5f3079z2hkmp5lns7qfziszkc9fxia"
   }
  },
+ {
+  "ename": "tardis-theme",
+  "commit": "14d3d78411ea856374e19eded412ec2b8c49d027",
+  "sha256": "19a9hhvh5cjda1y5zyaq3jn48xp97yn9hqzmvggki5fxd4aja0yg",
+  "fetcher": "github",
+  "repo": "antonhibl/tardis-theme",
+  "unstable": {
+   "version": [
+    20230212,
+    2152
+   ],
+   "commit": "352b1579d13e99cff9367b08208c1e241d76c89e",
+   "sha256": "1faccksanpla4agr2br36hghlvin3dnmqmp4hjlai8spjs8jvkbq"
+  }
+ },
  {
   "ename": "taskpaper-mode",
   "commit": "f969b1cd58dfd22041a8a2b116db0f48e321e546",
@@ -110949,14 +111047,14 @@
   "repo": "minad/tempel",
   "unstable": {
    "version": [
-    20230220,
-    1700
+    20230305,
+    739
    ],
    "deps": [
     "compat"
    ],
-   "commit": "51773e54224bc3f5631105bf6e29cd1b4b5e41b3",
-   "sha256": "1qwnr6n7h05vi8jpayrrhzn6s7jn03gdl0dkc54x4nhflxx1f3f6"
+   "commit": "4ab5f3af92aab2a1aea1ec66d9086812fe310044",
+   "sha256": "0ph0vrylk3nf8si3zd7na6llnrv2453vb9skadf7p4ghnv97b5z1"
   },
   "stable": {
    "version": [
@@ -112042,8 +112140,8 @@
   "stable": {
    "version": [
     2023,
-    2,
-    27,
+    3,
+    6,
     0
    ],
    "commit": "cbc3de581fdf36ba474b0c135b9e785e504f1c1e",
@@ -118398,6 +118496,21 @@
    "sha256": "1jmjyx06p0cvqi1vlg5px2g965q9pgi3j61msxjf5skzw53vlc88"
   }
  },
+ {
+  "ename": "wasp-mode",
+  "commit": "48e9a03fec8da970a8e93d245441f4e52980b47d",
+  "sha256": "0vrh2rnqhldz2spcnlm43q3k8v9qaawcy9r5wxch59b4nb6bxamn",
+  "fetcher": "github",
+  "repo": "thechampagne/wasp-mode",
+  "unstable": {
+   "version": [
+    20230226,
+    2035
+   ],
+   "commit": "00fc41ecfe0291cc32e012a074d8a3a65e1bfd64",
+   "sha256": "14hrlprfd2wz4ncz2a27z55lr7v7w0bz6rax0m2yaj4fz9kg0cy8"
+  }
+ },
  {
   "ename": "watch-buffer",
   "commit": "855ea20024b606314f8590129259747cac0bcc97",
@@ -118882,25 +118995,25 @@
   "repo": "ahyatt/emacs-websocket",
   "unstable": {
    "version": [
-    20230129,
-    1601
+    20230305,
+    410
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "2c576b6cb8e7b868e09e09c8e9cb6cf66f427bad",
-   "sha256": "0khrk3q88py4bcb0ir41cjyrclyqn864d4yknssflx5ppalcgyz1"
+   "commit": "1a08093b122d8cf20366a1cba5faddf7a53d08ed",
+   "sha256": "0ji89vldf9axb34p0lwpwqb7x8qjgnk8c47k1gs71if8r1a76rph"
   },
   "stable": {
    "version": [
     1,
-    13
+    14
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "34e11124fdd9d73e431499ba8a6b6a8023519664",
-   "sha256": "066zql1zknnc1dlj9jj4dx7w8y8z2q6i2gnagy3jwwxc8j5pp0c2"
+   "commit": "1f086f14f0f55f55eafd09f404f48e924157c1d1",
+   "sha256": "1dqdxw296mbkny1imrpm190l3v9hrdnl3xpg63pilkdz8vgcfl10"
   }
  },
  {
@@ -119499,15 +119612,15 @@
   "repo": "rolandwalker/button-lock",
   "unstable": {
    "version": [
-    20200309,
-    1323
+    20230304,
+    2212
    ],
    "deps": [
     "button-lock",
     "nav-flash"
    ],
-   "commit": "9afe0f4d05910b0cccc94cb6d4d880119f3b0528",
-   "sha256": "1d893isxvchrqxw6iaknbv8l31rgalfc4hmppf0l87gxp5y9hxa2"
+   "commit": "1f7a89ca05b6167af7d1337ad23a5d923486caac",
+   "sha256": "12agr7c9q8mwm73z86vx1rpfsjsw1xacfpfkqy0k07p86lv5d8g5"
   },
   "stable": {
    "version": [
