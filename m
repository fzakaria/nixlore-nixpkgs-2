From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] melpa-packages: updated 2023-02-21 (from overlay)
Date: Tue, 21 Feb 2023 23:26:43 +0000
Message-ID: <217589.patch.297ba7ca32f6@nixpkgs.nixlore.dev>
In-Reply-To: <217589@nixpkgs.nixlore.dev>
References: <217589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217589/commits/297ba7ca32f6e25069f26ded417256b99f9c479d
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/recipes-archive-melpa.json | 217 +++++++++---------
 1 file changed, 107 insertions(+), 110 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index b6df720953a1..61557a95e1c7 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -10577,11 +10577,11 @@
   "repo": "catppuccin/emacs",
   "unstable": {
    "version": [
-    20230220,
-    2355
+    20230221,
+    737
    ],
-   "commit": "49f86fcc1b900fa9132149367248964a6e1604a5",
-   "sha256": "03d1yr75ghhx3y246cawbw50plmxi88n5zmwjvlc9wxq1k6v39nd"
+   "commit": "046358639b3b6948f0779a16bef51cec44c606c3",
+   "sha256": "01r3xpx55i4wwk2xzrl3y7ajckkwzpxlyx4ccpzn0l3rl8dbsw9c"
   },
   "stable": {
    "version": [
@@ -16519,8 +16519,8 @@
   "repo": "necaris/conda.el",
   "unstable": {
    "version": [
-    20230104,
-    2059
+    20230221,
+    1603
    ],
    "deps": [
     "dash",
@@ -16528,8 +16528,8 @@
     "pythonic",
     "s"
    ],
-   "commit": "667968184e40afa8514ece090893a160ae16b258",
-   "sha256": "1f0avca4gglrrh7qphfqnb35l41qxr4s0v46dh51y774mbm5xfm8"
+   "commit": "28f51e49fd25abff14c1b46dea196a90a77ced64",
+   "sha256": "1wvlpsz68m4nq499nhyspg5xls2ib5sxcha3mf7vn13kyl994si6"
   },
   "stable": {
    "version": [
@@ -24180,14 +24180,14 @@
   "repo": "doomemacs/themes",
   "unstable": {
    "version": [
-    20221112,
-    2247
+    20230221,
+    610
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "b5ff201f4bea4286e9ed015a2043cf2394182232",
-   "sha256": "04xq0v50rhikwfkzhwx2rzismipb2b57niks7s1svfp4jl1sg5fm"
+   "commit": "4c239dbe42232e81c28901000f435746de2a55ab",
+   "sha256": "1d4hi0gpal589gv2mhq73g928xwrykx075ivfqm2i875vb6yhy3m"
   },
   "stable": {
    "version": [
@@ -26815,14 +26815,14 @@
   "repo": "ahyatt/ekg",
   "unstable": {
    "version": [
-    20230218,
-    2019
+    20230221,
+    602
    ],
    "deps": [
     "triples"
    ],
-   "commit": "7a112094e34ad54406e028e83afcff90ccab143f",
-   "sha256": "10s4bmkghh71wz1ck2cp9gq889a72msnxnq1iyyqrpv3gnns2qv5"
+   "commit": "cb3dfbf8c6faa0aa95f603b855eb37260acdc89d",
+   "sha256": "1za8smby0sshl0icfjqwh6rlwvjzj0mflhf4pwnhynf5n7p3jdjg"
   }
  },
  {
@@ -28036,11 +28036,11 @@
   "repo": "ideasman42/emacs-elisp-autofmt",
   "unstable": {
    "version": [
-    20230210,
-    521
+    20230221,
+    1124
    ],
-   "commit": "10e3a79a7a058e4956236b98852712b8b7b33e04",
-   "sha256": "12bglm0dc74q4r8x96h59rr6z7w0lkcwl7pbjfp8iigyx5my15p7"
+   "commit": "153785d7e7d392ae07fe0f91a8ba3af6dd6d7df6",
+   "sha256": "1q1xbgwbsd2ma7axlajhkq20z446wk5x9an60wynsxshnsjxrlfy"
   }
  },
  {
@@ -29148,11 +29148,11 @@
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20230220,
-    1858
+    20230221,
+    1532
    ],
-   "commit": "8dd25b030701c1f9c8fe6c38b89399a82dfa558b",
-   "sha256": "12mmmdn3lwvalzb3jh6pdfv2nkg4fqn42xhpmx8bqn78h24ghvjl"
+   "commit": "f0249f655fd1a2c066c5a1b3daa93c80c5ed9865",
+   "sha256": "1hic3rq48l7yvn8sgri66risnlbnjvg86wwmfihhx3xdxh5hgyyg"
   },
   "stable": {
    "version": [
@@ -29172,14 +29172,14 @@
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20230217,
-    2219
+    20230221,
+    1532
    ],
    "deps": [
     "emacsql"
    ],
-   "commit": "65357c6b8e96f4d1533bcc3100eeee6c34f70f46",
-   "sha256": "1ki38hwdxx15wqk0mji3agwwmzxzkblc9qj3zvh2m0jdpzivii5r"
+   "commit": "f0249f655fd1a2c066c5a1b3daa93c80c5ed9865",
+   "sha256": "1hic3rq48l7yvn8sgri66risnlbnjvg86wwmfihhx3xdxh5hgyyg"
   },
   "stable": {
    "version": [
@@ -29202,15 +29202,15 @@
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20230220,
-    1858
+    20230221,
+    1532
    ],
    "deps": [
     "emacsql",
     "pg"
    ],
-   "commit": "8dd25b030701c1f9c8fe6c38b89399a82dfa558b",
-   "sha256": "12mmmdn3lwvalzb3jh6pdfv2nkg4fqn42xhpmx8bqn78h24ghvjl"
+   "commit": "f0249f655fd1a2c066c5a1b3daa93c80c5ed9865",
+   "sha256": "1hic3rq48l7yvn8sgri66risnlbnjvg86wwmfihhx3xdxh5hgyyg"
   },
   "stable": {
    "version": [
@@ -29234,14 +29234,14 @@
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20230217,
-    2219
+    20230221,
+    1532
    ],
    "deps": [
     "emacsql"
    ],
-   "commit": "65357c6b8e96f4d1533bcc3100eeee6c34f70f46",
-   "sha256": "1ki38hwdxx15wqk0mji3agwwmzxzkblc9qj3zvh2m0jdpzivii5r"
+   "commit": "f0249f655fd1a2c066c5a1b3daa93c80c5ed9865",
+   "sha256": "1hic3rq48l7yvn8sgri66risnlbnjvg86wwmfihhx3xdxh5hgyyg"
   },
   "stable": {
    "version": [
@@ -29264,14 +29264,14 @@
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20230217,
-    2219
+    20230221,
+    1532
    ],
    "deps": [
     "emacsql"
    ],
-   "commit": "65357c6b8e96f4d1533bcc3100eeee6c34f70f46",
-   "sha256": "1ki38hwdxx15wqk0mji3agwwmzxzkblc9qj3zvh2m0jdpzivii5r"
+   "commit": "f0249f655fd1a2c066c5a1b3daa93c80c5ed9865",
+   "sha256": "1hic3rq48l7yvn8sgri66risnlbnjvg86wwmfihhx3xdxh5hgyyg"
   },
   "stable": {
    "version": [
@@ -29294,14 +29294,14 @@
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20230220,
-    1858
+    20230221,
+    1532
    ],
    "deps": [
     "emacsql"
    ],
-   "commit": "8dd25b030701c1f9c8fe6c38b89399a82dfa558b",
-   "sha256": "12mmmdn3lwvalzb3jh6pdfv2nkg4fqn42xhpmx8bqn78h24ghvjl"
+   "commit": "f0249f655fd1a2c066c5a1b3daa93c80c5ed9865",
+   "sha256": "1hic3rq48l7yvn8sgri66risnlbnjvg86wwmfihhx3xdxh5hgyyg"
   }
  },
  {
@@ -29312,15 +29312,15 @@
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20230220,
-    1858
+    20230221,
+    1532
    ],
    "deps": [
     "emacsql",
     "sqlite3"
    ],
-   "commit": "8dd25b030701c1f9c8fe6c38b89399a82dfa558b",
-   "sha256": "12mmmdn3lwvalzb3jh6pdfv2nkg4fqn42xhpmx8bqn78h24ghvjl"
+   "commit": "f0249f655fd1a2c066c5a1b3daa93c80c5ed9865",
+   "sha256": "1hic3rq48l7yvn8sgri66risnlbnjvg86wwmfihhx3xdxh5hgyyg"
   }
  },
  {
@@ -47768,30 +47768,28 @@
   "repo": "nlamirault/gotest.el",
   "unstable": {
    "version": [
-    20220728,
-    750
+    20230221,
+    945
    ],
    "deps": [
     "f",
-    "go-mode",
     "s"
    ],
-   "commit": "2ec82dcc70d5f6aa22f66b44f8b537be33bd7903",
-   "sha256": "0jm4i5axw19451z8m79iv1zqlhqpr8mn4r9mcli5j9hrvb7wczrd"
+   "commit": "490189e68d743a851bfb42d0017428a7550e8615",
+   "sha256": "19lpr9wa73415jmdl1acijz54h5sdsj95wxigigbiqdhq6pd301p"
   },
   "stable": {
    "version": [
     0,
-    15,
+    16,
     0
    ],
    "deps": [
     "f",
-    "go-mode",
     "s"
    ],
-   "commit": "9b1dc4eba1b22d751cb2f0a12e29912e010fac60",
-   "sha256": "0693fcli1nv9mn60gh30xspwiwhab8vxf09i1s9yxs80ai712i12"
+   "commit": "490189e68d743a851bfb42d0017428a7550e8615",
+   "sha256": "19lpr9wa73415jmdl1acijz54h5sdsj95wxigigbiqdhq6pd301p"
   }
  },
  {
@@ -50117,15 +50115,15 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20230216,
-    1255
+    20230221,
+    819
    ],
    "deps": [
     "helm-core",
     "popup"
    ],
-   "commit": "df927fae1f0a17c5c540429b010b4639ae89fa65",
-   "sha256": "1spw1jxpizmnk7hr1s2j871psfqb88ipspq7k44r8gdwpzb31jxj"
+   "commit": "fb3df89c7b0a68c79d6725beb20d3dc6ccd348a1",
+   "sha256": "189d1ldhaw83ahvjpi1l5q6v1agglvbll9qimfyv8g2h4nj50730"
   },
   "stable": {
    "version": [
@@ -55630,14 +55628,14 @@
   "repo": "mihaimaruseac/hindent",
   "unstable": {
    "version": [
-    20220625,
-    444
+    20230221,
+    619
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "68d5211b2737c2ba31bbceed9b1abbb36bb83e39",
-   "sha256": "0qkrgar7blirhx85p0m4pjvwwh5rcs9ypy49hyg9bah1dgrnm88b"
+   "commit": "a9c2898b9ac8f13e57092e3d5287e05b942d4539",
+   "sha256": "05ss0601jqyvxqr6pblpjwlq2hl0yq3abdlvxjhdx4br4mgi3sgq"
   },
   "stable": {
    "version": [
@@ -56259,11 +56257,11 @@
   "repo": "axelf4/hotfuzz",
   "unstable": {
    "version": [
-    20221017,
-    1506
+    20230221,
+    844
    ],
-   "commit": "05330fc7208c654631e7484c3c7c441716901237",
-   "sha256": "0s38pip10k4sfjffcx96pbjvrjlx7ijjgs4plr9axxdvdgnjwjvy"
+   "commit": "90d95663f9ff667786b71071a039502d873ef4aa",
+   "sha256": "1bllfjj4s4lqdb7r9r4nmwb31qdlcrswbxxyfwzyv0ygw7cmaz76"
   }
  },
  {
@@ -64991,14 +64989,14 @@
   "repo": "abrochard/kubernetes-helm",
   "unstable": {
    "version": [
-    20210902,
-    2232
+    20230221,
+    1438
    ],
    "deps": [
     "yaml-mode"
    ],
-   "commit": "95cf92600436f67bd7bfe650763e68635f5ecc8e",
-   "sha256": "0k1kk472yianf5sn05hxqfpza5yxm9lmr917wmw3mca17758hsgm"
+   "commit": "f70e2efa6ef869143ccb2f158f4ab7df91dcc58f",
+   "sha256": "1nsjnfabg4nqvy5z2pbxjcsqykk9as12frq5lgrypiax42rx2wp0"
   }
  },
  {
@@ -68830,8 +68828,8 @@
   "repo": "emacs-lsp/lsp-mode",
   "unstable": {
    "version": [
-    20230220,
-    326
+    20230221,
+    1558
    ],
    "deps": [
     "dash",
@@ -68842,8 +68840,8 @@
     "markdown-mode",
     "spinner"
    ],
-   "commit": "771342f03986fe8d77696ae9b08e72741006843e",
-   "sha256": "1hm4h7gf7fxz5axvfb6p26pad2fsskfblhhx23is5kahg73skf18"
+   "commit": "e6293251a65554fa23f87d0e883d121b4f0aed4e",
+   "sha256": "1gkn3zw9h2kgpcmmpsadnh9aazgyyp9lmxkl6i7wd7gx5mg6fp49"
   },
   "stable": {
    "version": [
@@ -69777,8 +69775,8 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20230219,
-    1247
+    20230221,
+    648
    ],
    "deps": [
     "compat",
@@ -69788,8 +69786,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "451cbe5c24f2af7ed505f1422af6ad4e8f05205b",
-   "sha256": "1f5r2aphsnv1m2wi75kk2gw2q584akdr6k9bqbzc9lj1nqv85llf"
+   "commit": "97a95f70079b6613bf98d2306279d3e03fe51234",
+   "sha256": "1mm13lpq2ank0pnnf6q4qfpaw4k6fw3zjd1qgdi73l4lw8rrbvrx"
   },
   "stable": {
    "version": [
@@ -77953,11 +77951,11 @@
   "url": "https://git.notmuchmail.org/git/notmuch",
   "unstable": {
    "version": [
-    20230220,
-    1258
+    20230221,
+    1455
    ],
-   "commit": "f63d14a8c12ad76024d2865c0223a06f6f4bb372",
-   "sha256": "1hk062jq6hgwfc5yv9anijn2srydpqjjab16ipvngh5ngcr71rwz"
+   "commit": "48d774bbf4dc6e442e1be96aab712947b408fc5a",
+   "sha256": "1wl88x1h275f4lbmxq00r85qs3rkc0lviwn1k4ajmgwfhx591f3d"
   },
   "stable": {
    "version": [
@@ -82622,8 +82620,8 @@
   "repo": "Trevoke/org-gtd.el",
   "unstable": {
    "version": [
-    20230218,
-    1624
+    20230221,
+    1602
    ],
    "deps": [
     "f",
@@ -82632,8 +82630,8 @@
     "org-edna",
     "transient"
    ],
-   "commit": "59c0905c8832845a36666f45b04bcc8ba8194f39",
-   "sha256": "1rpq1dpmgzqrbch6wa8pabbm5mrx9bc2l5zzkvfhdqy9rwankf2k"
+   "commit": "05689a73f9e4841818948e97ecec431b8ca39948",
+   "sha256": "0f7c799xnp8abk70my8yc6kpbyy48dmkzbzxf2hnakgdpnpkdgin"
   },
   "stable": {
    "version": [
@@ -83113,14 +83111,14 @@
   "url": "https://repo.or.cz/org-link-beautify.git",
   "unstable": {
    "version": [
-    20221209,
-    420
+    20230221,
+    1311
    ],
    "deps": [
     "all-the-icons"
    ],
-   "commit": "098684c0fd8b9c9d940122faf96f62f579d98699",
-   "sha256": "0r0whjkwm5vdaargax7shrx91nvdsw2ma6ims0qd2psrs7x9wnav"
+   "commit": "370535e4259888f686cb6cedcabb79c5b389e6bb",
+   "sha256": "113q1axrhl1y5lq5pf799nlh0i7vinrikphb90fwmx35y0gkpgj7"
   }
  },
  {
@@ -88170,11 +88168,11 @@
   "repo": "melpa/package-build",
   "unstable": {
    "version": [
-    20230212,
-    1950
+    20230221,
+    1303
    ],
-   "commit": "ab5b94e3bf5d011fcf1f81e370af47f98b0749d3",
-   "sha256": "06x1h793wqbpnkah86b6xhnwvhw2y3xg2nw3r64zhd053cv55msa"
+   "commit": "9199271d78dc0f4f85047d6daef0e9721a6e63cd",
+   "sha256": "0vr9v826yypa3zsycs6j7l4kw3ydvdv2ih16lqlj16ici6h2gy8w"
   },
   "stable": {
    "version": [
@@ -109992,14 +109990,14 @@
   "repo": "emacs-berlin/syntactic-close",
   "unstable": {
    "version": [
-    20230122,
-    1946
+    20230221,
+    937
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "9686e48edd6223a64ee7cc70ca2adb636992297e",
-   "sha256": "1xqyqjs8krh24b624h3dhzclminnk22kxk5a61z4y81fbk7mvv5d"
+   "commit": "830fc4d4fb5d31a018d32319c6e0d2dc29e3de34",
+   "sha256": "01i3vc0a7jngfwa16yp4knlyiwnak3srxp4lxjnw5fdq2hvgwhz1"
   }
  },
  {
@@ -117090,15 +117088,15 @@
   "repo": "radian-software/prescient.el",
   "unstable": {
    "version": [
-    20221216,
-    112
+    20230221,
+    1257
    ],
    "deps": [
     "prescient",
     "vertico"
    ],
-   "commit": "72b023f5fc1ae2bbf2f51f1786cc012d40671bf4",
-   "sha256": "1mc9pjb80bxcmzaylfwh0sgpvwbx3h35jalznwz464hw3vqfff83"
+   "commit": "822481e722502081deedbe6b1a9776eda0ca7bfe",
+   "sha256": "1h9chc5bipvmn6vqzr150dk91hfcj6yzdn3ylb4lgk70x8if4xvn"
   },
   "stable": {
    "version": [
@@ -117165,20 +117163,19 @@
   "repo": "gmlarumbe/vhdl-ext",
   "unstable": {
    "version": [
-    20230219,
-    2252
+    20230221,
+    1447
    ],
    "deps": [
     "ag",
     "eglot",
     "flycheck",
-    "ggtags",
     "hydra",
     "lsp-mode",
     "ripgrep"
    ],
-   "commit": "751f1d63ab6e08fec40ef8fda1cbead25dfbb316",
-   "sha256": "10nfyhxpan9if5zddff7szrc8al3ybcpvpd9rwn9a6nn0i0hj3xp"
+   "commit": "6b9cbfeedc4914b08b65e498fb3213bba3221155",
+   "sha256": "0dkl6h4v6gs7mp14597jd0wdli8jmcfyl4wfmnw7lvzwmah1mjal"
   }
  },
  {
