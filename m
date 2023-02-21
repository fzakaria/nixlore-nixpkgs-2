From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] melpa-packages: updated 2023-02-21 (from overlay)
Date: Tue, 21 Feb 2023 23:26:41 +0000
Message-ID: <217589.patch.dd1e49424f98@nixpkgs.nixlore.dev>
In-Reply-To: <217589@nixpkgs.nixlore.dev>
References: <217589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217589/commits/dd1e49424f987c366031d50062a1e2ff440f9cbe
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/recipes-archive-melpa.json | 303 +++++++++---------
 1 file changed, 152 insertions(+), 151 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index 6f7b37b29acd..b6df720953a1 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -8347,15 +8347,15 @@
   "repo": "emacscollective/borg",
   "unstable": {
    "version": [
-    20230122,
-    1752
+    20230215,
+    1517
    ],
    "deps": [
     "epkg",
     "magit"
    ],
-   "commit": "79850a9007fe156bac36bc2e5e05bc7be8276135",
-   "sha256": "14n82f2zlxwjs9p0mz24p93929qk8bdr8b2g4daxln2d9y3wmhsa"
+   "commit": "15a89056ceccb611c28aed8943faabec0539494a",
+   "sha256": "1n32wiclnlqj8xr5rbzywqrras551hjcdk2mcc21xnqk22zf7mmb"
   },
   "stable": {
    "version": [
@@ -9018,14 +9018,14 @@
   "repo": "swflint/buffer-sets",
   "unstable": {
    "version": [
-    20230210,
-    122
+    20230220,
+    2122
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "cdc66804b8a1ec7ddf94d99c7f24b801148b64df",
-   "sha256": "0lz7bjmxzxkri6mvqk6lrl6dp58as6py3i41hkfkj9zjmjvsl589"
+   "commit": "ac40dc72ffd9073f8425e833fda7d29cbce581c4",
+   "sha256": "1wjzyj2hd63s575iirag04sa32sq9z9l50ik2zazggs81xlnw6ml"
   },
   "stable": {
    "version": [
@@ -10577,11 +10577,11 @@
   "repo": "catppuccin/emacs",
   "unstable": {
    "version": [
-    20230219,
-    1437
+    20230220,
+    2355
    ],
-   "commit": "298cb2352757a16dda00bef967d484729c021d29",
-   "sha256": "160lq16fw9isnbk027pxq027sz3g86lb7mbmg5wzbbliwy4933y0"
+   "commit": "49f86fcc1b900fa9132149367248964a6e1604a5",
+   "sha256": "03d1yr75ghhx3y246cawbw50plmxi88n5zmwjvlc9wxq1k6v39nd"
   },
   "stable": {
    "version": [
@@ -13273,15 +13273,15 @@
   "repo": "magit/closql",
   "unstable": {
    "version": [
-    20230212,
-    2019
+    20230220,
+    1944
    ],
    "deps": [
     "compat",
-    "emacsql-sqlite"
+    "emacsql"
    ],
-   "commit": "81a6fc88634536c791ffa90981a918f738c401ee",
-   "sha256": "1zq795mddh83lkzrlx27qxkkwxkmzbr04pf4sa54lisa9si2jply"
+   "commit": "b670b88c6f2785ddfdff91439ceb332b1bf8a8ce",
+   "sha256": "0hffljz4353id5y7ps2saw9gsclyj1ishpvfa4vclpc9kg7mw58n"
   },
   "stable": {
    "version": [
@@ -19858,8 +19858,8 @@
   "repo": "emacs-lsp/dap-mode",
   "unstable": {
    "version": [
-    20230212,
-    1152
+    20230220,
+    1618
    ],
    "deps": [
     "bui",
@@ -19872,8 +19872,8 @@
     "posframe",
     "s"
    ],
-   "commit": "39bfaf1a3400b3ca4e9755f4d15e33abb0dda2c4",
-   "sha256": "0c256wir3zwy7fpj16sxlcpm018hvmifkbxrjd145cpdn6qyfdfm"
+   "commit": "f5a8f240d85ec4cfe87314a5ac0c245b60a7dfe0",
+   "sha256": "08d815lfx89wd9dligy3q9j89jhjzkcy4fffmnq0xpjdfnvmjd5n"
   },
   "stable": {
    "version": [
@@ -20208,11 +20208,11 @@
   "repo": "emacs-dashboard/emacs-dashboard",
   "unstable": {
    "version": [
-    20230219,
-    2200
+    20230220,
+    1916
    ],
-   "commit": "482595b0eaf2498246197754713fab282bd0cae9",
-   "sha256": "1rprwvpkpqjbid49gi1y83xf47ap7iajnv0xlb5n38wfak76z7ga"
+   "commit": "221ee4b77db77199380c519c4ba52c06abc725e9",
+   "sha256": "19qkly4k0j326kd4979cn1z35jpjnnbbmycxdp4v2i5h7hp76954"
   },
   "stable": {
    "version": [
@@ -21314,11 +21314,11 @@
   "repo": "astoff/devdocs.el",
   "unstable": {
    "version": [
-    20220811,
-    703
+    20230220,
+    2042
    ],
-   "commit": "61ce83b79dc64e2f99d7f016a09b97e14b331459",
-   "sha256": "1dbffni30h8bx04j4hmia3a6xhzrgxx53yhhvymrrr7144x6i3ap"
+   "commit": "2988d4d201df16d72c3bea465d2b93b554dbddfc",
+   "sha256": "04ghf38mdb6829b81fb0j2l8z8i5d14m72x1h3sx1m1fihr7nlxv"
   }
  },
  {
@@ -24377,14 +24377,14 @@
   "url": "https://salsa.debian.org/emacsen-team/dpkg-dev-el.git",
   "unstable": {
    "version": [
-    20190824,
-    2314
+    20230220,
+    1635
    ],
    "deps": [
     "debian-el"
    ],
-   "commit": "b0de196d11a6730c21bb4be308fd8924d4a0eb7c",
-   "sha256": "182lp5f8qv1avvfz1gb6isbg7pf9qasl0z0rcyj6kvnsjy8c1fnv"
+   "commit": "af9aad721cb263e495e2f77df458e9496549c04b",
+   "sha256": "1vqmi32n3yz4chrbi0473hhh4klxsh63qbydcl44xa91g3ly3vp5"
   },
   "stable": {
    "version": [
@@ -28827,8 +28827,8 @@
   "repo": "emacs-elsa/Elsa",
   "unstable": {
    "version": [
-    20230218,
-    2015
+    20230220,
+    2011
    ],
    "deps": [
     "cl-lib",
@@ -28837,8 +28837,8 @@
     "lsp-mode",
     "trinary"
    ],
-   "commit": "f96b4fcd6dba8b6bbc6bc20d4d9064a52b4f7820",
-   "sha256": "0snvr61jlj6b3vm6i7hpiwbxlbgyzb2rm19dr1vgaqspp7mficqi"
+   "commit": "2776cd0c0617f99cac2da3da764d2f221f62ff2a",
+   "sha256": "12f7svl0nikgqja87xwqhm5xw47sqwmx86f9lx90yadacw8v71qw"
   }
  },
  {
@@ -29142,17 +29142,17 @@
  },
  {
   "ename": "emacsql",
-  "commit": "f7e6b437ceaaba30f84580656fcaee728332bece",
-  "sha256": "02f0667nhs4prl2zyzy2x9nz6n30g5kxmkv92zkpirxy3bh95f0h",
+  "commit": "4872ef038dbbf67008bfa7951574ee372d6ff68d",
+  "sha256": "0mip1v0mrp7b538i949q9jrqlk9sl3i0qxa4jmm99llrs82mmdj0",
   "fetcher": "github",
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20230217,
-    2219
+    20230220,
+    1858
    ],
-   "commit": "176fd090115b3c2aea46ec9bf24401503f337a9d",
-   "sha256": "1rwnhx61dpzw0x7hnyxj9gfmirfs64qsqgxz3lqm8xk8ir7cpap3"
+   "commit": "8dd25b030701c1f9c8fe6c38b89399a82dfa558b",
+   "sha256": "12mmmdn3lwvalzb3jh6pdfv2nkg4fqn42xhpmx8bqn78h24ghvjl"
   },
   "stable": {
    "version": [
@@ -29202,15 +29202,15 @@
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20230217,
-    2219
+    20230220,
+    1858
    ],
    "deps": [
     "emacsql",
     "pg"
    ],
-   "commit": "65357c6b8e96f4d1533bcc3100eeee6c34f70f46",
-   "sha256": "1ki38hwdxx15wqk0mji3agwwmzxzkblc9qj3zvh2m0jdpzivii5r"
+   "commit": "8dd25b030701c1f9c8fe6c38b89399a82dfa558b",
+   "sha256": "12mmmdn3lwvalzb3jh6pdfv2nkg4fqn42xhpmx8bqn78h24ghvjl"
   },
   "stable": {
    "version": [
@@ -29294,14 +29294,14 @@
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20230217,
-    2219
+    20230220,
+    1858
    ],
    "deps": [
     "emacsql"
    ],
-   "commit": "fbe3627422964b4e6f3702bc0b2769d35c398571",
-   "sha256": "1w1xghnbvzzy4m0sqbawfyrv3fm2vkhw597x5zy039mxkplr9ca4"
+   "commit": "8dd25b030701c1f9c8fe6c38b89399a82dfa558b",
+   "sha256": "12mmmdn3lwvalzb3jh6pdfv2nkg4fqn42xhpmx8bqn78h24ghvjl"
   }
  },
  {
@@ -29312,15 +29312,15 @@
   "repo": "magit/emacsql",
   "unstable": {
    "version": [
-    20230217,
-    2219
+    20230220,
+    1858
    ],
    "deps": [
     "emacsql",
     "sqlite3"
    ],
-   "commit": "fbe3627422964b4e6f3702bc0b2769d35c398571",
-   "sha256": "1w1xghnbvzzy4m0sqbawfyrv3fm2vkhw597x5zy039mxkplr9ca4"
+   "commit": "8dd25b030701c1f9c8fe6c38b89399a82dfa558b",
+   "sha256": "12mmmdn3lwvalzb3jh6pdfv2nkg4fqn42xhpmx8bqn78h24ghvjl"
   }
  },
  {
@@ -30468,16 +30468,17 @@
   "repo": "emacscollective/epkg",
   "unstable": {
    "version": [
-    20230214,
-    2135
+    20230220,
+    1945
    ],
    "deps": [
     "closql",
     "compat",
+    "emacsql",
     "llama"
    ],
-   "commit": "57a886da663fa40afaccfb3de6ce8dfa7a33495f",
-   "sha256": "1pmz8pcn9wffipvzh6n82mngyiysjk56gp3afpn9ryz25d8hbl3i"
+   "commit": "576ba9fedc360d2f7dfb724f9f767cc4688e5b7f",
+   "sha256": "1ghx8y814wi09zi3fa19nmxw7b0v6fp4mb49ibf46608k0vndq0y"
   },
   "stable": {
    "version": [
@@ -32770,15 +32771,15 @@
   "repo": "emacs-evil/evil",
   "unstable": {
    "version": [
-    20230214,
-    956
+    20230220,
+    1805
    ],
    "deps": [
     "cl-lib",
     "goto-chg"
    ],
-   "commit": "2ce03d412c4e93b0b89eb43d796c991806415b8a",
-   "sha256": "1bxlsrslx18g4i1rnjxlqmcs49mljypnza9mjjakfzfm44z90c74"
+   "commit": "22d76a4080e40381aae194c94f3bc16ba67a330a",
+   "sha256": "110gdl73jfy0r28vs34bipyq692h2v1wfinrgkpak1s09zwcmnd3"
   },
   "stable": {
    "version": [
@@ -42345,14 +42346,14 @@
   "repo": "magit/forge",
   "unstable": {
    "version": [
-    20230216,
-    1755
+    20230220,
+    1945
    ],
    "deps": [
     "closql",
     "compat",
     "dash",
-    "emacsql-sqlite",
+    "emacsql",
     "ghub",
     "let-alist",
     "magit",
@@ -42360,8 +42361,8 @@
     "transient",
     "yaml"
    ],
-   "commit": "f4aceb35f9d87277e23ee2017e49d11ef89bb7a5",
-   "sha256": "0h057faq1a1hr11smq0y5vrk0r9jsyfp6b8vsdxqj496zf4zp1vv"
+   "commit": "3164739dc70ee5ecf05d87dba9dc803d62a89adf",
+   "sha256": "01mxlikyxjl9q4gc5bp0i5vy2jvg7fc9ramilajgx37yf7nf5gn2"
   },
   "stable": {
    "version": [
@@ -44992,16 +44993,16 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20230213,
-    2015
+    20230220,
+    1901
    ],
    "deps": [
     "compat",
     "transient",
     "with-editor"
    ],
-   "commit": "565818845e7a10f5fb1dafc901b841b0fe9e2d64",
-   "sha256": "05rg476kzyh8d103d56l20rmx6qsiy0lrpfshs8mmvqx68q8z4ly"
+   "commit": "76fe46c098498deab54b6c5b11731e970040a52b",
+   "sha256": "0jbf10w7v7bni8wvn6l8ml05hfxljjb8ns16z20f7hn9zvmgdb26"
   },
   "stable": {
    "version": [
@@ -46586,8 +46587,8 @@
   "repo": "deusmax/gnus-notes",
   "unstable": {
    "version": [
-    20221127,
-    1316
+    20221206,
+    616
    ],
    "deps": [
     "async",
@@ -46598,8 +46599,8 @@
     "org",
     "s"
    ],
-   "commit": "b21907ca67dedaac730f4d5dcba8fb778283b23d",
-   "sha256": "1wl3gjklj9i552bal6h5nwif5dm4csy5pzwq3kl005x58bfbyfic"
+   "commit": "9996b382c5c7b4f944a716baac69b556ef181462",
+   "sha256": "0m34dxxmhcsxmlx5ci9zzlhfm4jgp4ind5fhaj1ycyi1grwk92ca"
   },
   "stable": {
    "version": [
@@ -55640,15 +55641,15 @@
   },
   "stable": {
    "version": [
-    5,
-    3,
-    4
+    6,
+    0,
+    0
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "68d5211b2737c2ba31bbceed9b1abbb36bb83e39",
-   "sha256": "0qkrgar7blirhx85p0m4pjvwwh5rcs9ypy49hyg9bah1dgrnm88b"
+   "commit": "a9c2898b9ac8f13e57092e3d5287e05b942d4539",
+   "sha256": "05ss0601jqyvxqr6pblpjwlq2hl0yq3abdlvxjhdx4br4mgi3sgq"
   }
  },
  {
@@ -65498,14 +65499,14 @@
   "repo": "slotThe/change-env",
   "unstable": {
    "version": [
-    20230219,
-    1800
+    20230220,
+    637
    ],
    "deps": [
     "auctex"
    ],
-   "commit": "19d422cbe5944b13dccb7606f86b8520ed709e8f",
-   "sha256": "1y272zkac4kkrqz70pg2j9y13sf60did4l94yfjwmx44qpn48yd1"
+   "commit": "748cdbb4bbf29a2e5053cf3d965e95cc7db67fac",
+   "sha256": "1kca90skv4pp7j08jgbhhkmvr5aiwp88gpdx869g53nqy8ssishh"
   }
  },
  {
@@ -67802,10 +67803,10 @@
    "version": [
     1,
     3,
-    1
+    2
    ],
-   "commit": "5055bfd80644e306aef4e7a7e3e9e5d765b691a4",
-   "sha256": "1w2xvnihk607vnmlmqz7zsjksd3mscjx2igdadxsfz398bjwl0qd"
+   "commit": "b7987c265a64435299d6b02f960ed2c894c4a145",
+   "sha256": "1jmi1j8fkvwfawd9q8b6yhqbg8frckjxsgf9jwgiqw9cvakz6wbf"
   }
  },
  {
@@ -73214,14 +73215,14 @@
   "repo": "tarsius/minions",
   "unstable": {
    "version": [
-    20230107,
-    1518
+    20230212,
+    2213
    ],
    "deps": [
     "compat"
    ],
-   "commit": "69533c47449009a9533412db69c0eecedf5aa285",
-   "sha256": "1kn2f0x0yary3ry1kx7v94fq5zinjgcvj8fqpnfq0qn3m34cv39f"
+   "commit": "c5e8b65620558409a79766e86e3e8263cef765df",
+   "sha256": "1prs6zr924smh1kiq1rljz0vim4rl2ngi5rj7lrq60k0hq1vyddl"
   },
   "stable": {
    "version": [
@@ -73929,11 +73930,11 @@
   "repo": "protesilaos/modus-themes",
   "unstable": {
    "version": [
-    20230217,
-    1150
+    20230220,
+    1859
    ],
-   "commit": "39ac76907ca1ffb33167c72036b35814c07e9587",
-   "sha256": "1k0wn3wn0xnp54zmldy1nasykhzziabad01dgqvfnciwpxirpgrb"
+   "commit": "f4282839d880a88062acaafbd8acea2708d3932b",
+   "sha256": "0nn5mkm2pn59l1bchxaz59zsl9xhvjxmqc5vizrgl77y9mjkws96"
   },
   "stable": {
    "version": [
@@ -77609,14 +77610,14 @@
   "repo": "emacscollective/no-littering",
   "unstable": {
    "version": [
-    20230212,
-    2015
+    20230220,
+    1519
    ],
    "deps": [
     "compat"
    ],
-   "commit": "97bcfebd43965751ec5d3a68f9204a654c791870",
-   "sha256": "1ni5y086ys4yn09n5i5b5c1byi28jnd64qql5rvbw1dfjc4azxdm"
+   "commit": "b1ba75ab9296ada356219ff8ae26333a79871c61",
+   "sha256": "0v1p6zwxkjfbk52l927wnlflnj0r25z7jyf2pjc1c39p9yg6gwl5"
   },
   "stable": {
    "version": [
@@ -77952,11 +77953,11 @@
   "url": "https://git.notmuchmail.org/git/notmuch",
   "unstable": {
    "version": [
-    20221115,
-    1134
+    20230220,
+    1258
    ],
-   "commit": "5ba7684445b9338ab289d502d4688d9aff3d8803",
-   "sha256": "15f6f4wm0k99ipzd7q3iv4w1ch534wyrnm0vhqa25k0sz2skzssr"
+   "commit": "f63d14a8c12ad76024d2865c0223a06f6f4bb372",
+   "sha256": "1hk062jq6hgwfc5yv9anijn2srydpqjjab16ipvngh5ngcr71rwz"
   },
   "stable": {
    "version": [
@@ -82906,15 +82907,15 @@
   "repo": "beacoder/org-ivy-search",
   "unstable": {
    "version": [
-    20230203,
-    301
+    20230220,
+    812
    ],
    "deps": [
     "ivy",
     "org"
    ],
-   "commit": "278e98a4f2103919ede49a77d9b7c5e4ade945a7",
-   "sha256": "09pvyrggmscpa25vdyszfyf1zi8a4lilizkng5ci66j9pvla36ir"
+   "commit": "e7170ff613734f24edace3309d69e23ef73f4b0f",
+   "sha256": "0sp6qpzj69n1hir9widxdbhz3781ld5hg1h98s23v1lqqxa6ddk9"
   }
  },
  {
@@ -84156,15 +84157,15 @@
   "repo": "oer/org-re-reveal",
   "unstable": {
    "version": [
-    20221228,
-    1641
+    20230220,
+    848
    ],
    "deps": [
     "htmlize",
     "org"
    ],
-   "commit": "91cdd82c47b86990b5eb41fe34446a042194cc83",
-   "sha256": "1bp3kz2awy2mizs59qsa2yl7wfa0197fklnramzifz6z2zv5kbrx"
+   "commit": "611d6bd1f66eedf5ee2590426990efd4ca990076",
+   "sha256": "1l8qjzijgbjzy4skhy9n0z05bczqlyh9lxwsd98f83mv956ghbkd"
   },
   "stable": {
    "version": [
@@ -86473,14 +86474,14 @@
   "repo": "minad/osm",
   "unstable": {
    "version": [
-    20230215,
-    720
+    20230220,
+    1723
    ],
    "deps": [
     "compat"
    ],
-   "commit": "c3fbc813f2e76c71056bf6e28ae3a997f33718d1",
-   "sha256": "07caffh30sgmcbhxqk3wfpml3310ldvwkqbh19czq7nx4llynixc"
+   "commit": "6c0054004174840be106b3627a4b704a197bad6a",
+   "sha256": "1wak2nif0mwvvfyswjhs6cdymhxvhdr1c5l0brhavla62npnzbah"
   },
   "stable": {
    "version": [
@@ -110924,14 +110925,14 @@
   "repo": "minad/tempel",
   "unstable": {
    "version": [
-    20230215,
-    721
+    20230220,
+    1700
    ],
    "deps": [
     "compat"
    ],
-   "commit": "66e4763087f3e851956b9a77a00527b440737d03",
-   "sha256": "1qhy9rp0k74hbqns67iwyzk86x7rriqyd4l48j5qqmfvr3v5sg1m"
+   "commit": "51773e54224bc3f5631105bf6e29cd1b4b5e41b3",
+   "sha256": "1qwnr6n7h05vi8jpayrrhzn6s7jn03gdl0dkc54x4nhflxx1f3f6"
   },
   "stable": {
    "version": [
@@ -112006,21 +112007,21 @@
   "repo": "facebook/fbthrift",
   "unstable": {
    "version": [
-    20230212,
-    2005
+    20230220,
+    336
    ],
-   "commit": "399e2f7bdc7fb68cccaa45a4c94b50bc1d15f198",
-   "sha256": "0y0vkni9n8kvlk11pxv5kl1hnjgpb41skigm0l5kzjn6479bwwxp"
+   "commit": "1d01d76ff25b7d5c5d36a08f111834082277f8e7",
+   "sha256": "0f1cq9psqqnrxca1sh97dg4kjcqdpdjib9kwx80gg4mr5wjpcw9j"
   },
   "stable": {
    "version": [
     2023,
     2,
-    13,
+    20,
     0
    ],
-   "commit": "399e2f7bdc7fb68cccaa45a4c94b50bc1d15f198",
-   "sha256": "0y0vkni9n8kvlk11pxv5kl1hnjgpb41skigm0l5kzjn6479bwwxp"
+   "commit": "1d01d76ff25b7d5c5d36a08f111834082277f8e7",
+   "sha256": "0f1cq9psqqnrxca1sh97dg4kjcqdpdjib9kwx80gg4mr5wjpcw9j"
   }
  },
  {
@@ -112780,11 +112781,11 @@
   "repo": "topikettunen/tok-theme",
   "unstable": {
    "version": [
-    20230219,
-    1115
+    20230220,
+    1320
    ],
-   "commit": "0ace75bd3be5e756907d790c947a0cc15aa3c201",
-   "sha256": "1y80mrlr9kq1pzm8h02dsz5ci5jsvnd5bavishjkrnlbzkg4c6wx"
+   "commit": "4dd1efcab11576c0989c52f67c89759a43e07f0b",
+   "sha256": "0s4bamim86y42ahg529hj2sf7654lab1p0fb06srn1gqj8zapndj"
   }
  },
  {
@@ -113294,14 +113295,14 @@
   "repo": "magit/transient",
   "unstable": {
    "version": [
-    20230219,
-    1111
+    20230220,
+    1425
    ],
    "deps": [
     "compat"
    ],
-   "commit": "6ddd4902033ab1844fc8399716f01171ec954f02",
-   "sha256": "1laxygkhb5s8w5iqbj6c10xii9ksyay0r9x0swwmg4s8zbas5qmi"
+   "commit": "0204a2432862aa187745995f1c378e6d875b35cb",
+   "sha256": "06qbc8ad3s4z5vihbpvyl8xdlppxkhvprnhxq0kxsasy7psfqdns"
   },
   "stable": {
    "version": [
@@ -114101,11 +114102,11 @@
   "repo": "renzmann/treesit-auto",
   "unstable": {
    "version": [
-    20230214,
-    2233
+    20230220,
+    1438
    ],
-   "commit": "2d3f9d9680f8481945e87ed99210efbb9875c13c",
-   "sha256": "0xzrx8h3ciwwkyv7m5mnncm3mpz80728hjhbhknk1jwhx2dn3bwr"
+   "commit": "ed809a73b3bc418942efee7b682ea4cbd4605844",
+   "sha256": "13w74467yxhqf87cfmyl9hji3mvn1924m8l5bnkb9fms8m7r5p09"
   },
   "stable": {
    "version": [
@@ -116982,8 +116983,8 @@
   "repo": "gmlarumbe/verilog-ext",
   "unstable": {
    "version": [
-    20230219,
-    1437
+    20230220,
+    1852
    ],
    "deps": [
     "ag",
@@ -116999,8 +117000,8 @@
     "verilog-mode",
     "yasnippet"
    ],
-   "commit": "dfda62a739a22b75695d53831d2a8d18a8f4f3f4",
-   "sha256": "1wy45w0h4c94851rhm4j87wrx9p92g93hfcl7ii0vpklqw8vdbhb"
+   "commit": "6872a42791c5105bfe1de1d63abae537559c7ca9",
+   "sha256": "15p160yrlxxdlby2fr5aavsxzagdc31wrb2902frgix9zr2z3igx"
   }
  },
  {
@@ -117684,11 +117685,11 @@
   "repo": "k-talo/volatile-highlights.el",
   "unstable": {
    "version": [
-    20230219,
-    1522
+    20230220,
+    1415
    ],
-   "commit": "adb4fd02b295c2848c71ab2ed4ecc5249c053905",
-   "sha256": "1c7af99ixy7hk1bxas58rr0hqg233f0j8dskg7nhxkzgyidv9rar"
+   "commit": "513c8b73cd3bc06cb9936a100468c227f649851c",
+   "sha256": "0a2r492plzxcl5sl2n75xqywk6yjkgj07xzbkcabvibj33bf1mz7"
   },
   "stable": {
    "version": [
@@ -121868,14 +121869,14 @@
   "repo": "AndreaCrotti/yasnippet-snippets",
   "unstable": {
    "version": [
-    20230216,
-    942
+    20230220,
+    1659
    ],
    "deps": [
     "yasnippet"
    ],
-   "commit": "0235f2b3f2d011e2875b4bc8cc6ec17d867a8fb6",
-   "sha256": "1yq25mlhdfznnfanjxvcmayclq5sm1m5kn50ji0qhl3nrj3c3z98"
+   "commit": "9580874944cce78b3bb2296ae10de1443b0a57e8",
+   "sha256": "0ig8ywpw1ql49fp1nlxrgaiadd6zxf2npxnpiv09vj6vij0pank4"
   },
   "stable": {
    "version": [
