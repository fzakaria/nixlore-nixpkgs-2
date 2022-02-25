From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elisp-packages: updated at 2022-02-25
Date: Fri, 25 Feb 2022 19:39:00 +0000
Message-ID: <161871.patch.270f7d21c7f1@nixpkgs.nixlore.dev>
In-Reply-To: <161871@nixpkgs.nixlore.dev>
References: <161871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161871/commits/270f7d21c7f19676b9b9d1c2b7a2833ba2a143f4
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/elpa-generated.nix   |   6 +-
 .../elisp-packages/recipes-archive-melpa.json | 284 +++++++++---------
 2 files changed, 145 insertions(+), 145 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix
index a5004c222bee..2cc03add30b2 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix
@@ -2043,10 +2043,10 @@
       elpaBuild {
         pname = "isearch-mb";
         ename = "isearch-mb";
-        version = "0.3";
+        version = "0.4";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/isearch-mb-0.3.tar";
-          sha256 = "01yq1skc6rm9yp80vz2fhh9lbkdb9nhf57h424mrkycdky2w50mx";
+          url = "https://elpa.gnu.org/packages/isearch-mb-0.4.tar";
+          sha256 = "11q9sdi6l795hspi7hr621bbra66pxsgrkry95k7wxjkmibcbsxr";
         };
         packageRequires = [ emacs ];
         meta = {
diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index 0cfbc40b34e8..0d5f267f5a10 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -3231,8 +3231,8 @@
     20200914,
     644
    ],
-   "commit": "56de2d51cfbdee8d67091a4f168022028c0b3f1f",
-   "sha256": "0n3nf45p30347sj4hhcgqf75pcpfgccjhqwrvz0dhhzmgg614bkv"
+   "commit": "90c30a8e8d37b606decfabf7b52d37022ea5b3a6",
+   "sha256": "1vxx4h33dx14hrpgch7xk7y83cdxj6vamma2hanzjgwjq7wvdck3"
   },
   "stable": {
    "version": [
@@ -7577,26 +7577,26 @@
   "repo": "Artawower/blamer.el",
   "unstable": {
    "version": [
-    20220219,
-    1634
+    20220224,
+    1940
    ],
    "deps": [
     "a"
    ],
-   "commit": "34082bcf54f5a920ac710394b1fdea2f653b9662",
-   "sha256": "0mph3k0zpi06w3ars7vvh434vz0mpk0nridpc4mvjnii1bslgpkc"
+   "commit": "45d04ac3935ade2b1e856115c69a32f11e3e7585",
+   "sha256": "0f2b3i22xl0j8j6b3i5vbfqfn1irylslwk4xvm3w0sk2pghi93y2"
   },
   "stable": {
    "version": [
     0,
     4,
-    1
+    2
    ],
    "deps": [
     "a"
    ],
-   "commit": "f28be75c0d141aa82e3a51818a5ca8543c6bc542",
-   "sha256": "17rz7wcvv0nrvqqj0f27q391pi5dmqly8srh6bcb921w8jzp69hc"
+   "commit": "45d04ac3935ade2b1e856115c69a32f11e3e7585",
+   "sha256": "0f2b3i22xl0j8j6b3i5vbfqfn1irylslwk4xvm3w0sk2pghi93y2"
   }
  },
  {
@@ -9875,11 +9875,11 @@
   "repo": "minad/cape",
   "unstable": {
    "version": [
-    20220214,
-    1115
+    20220225,
+    1627
    ],
-   "commit": "e5e11f30f0b6ed0a2b283d5d3dec84bcd36557fc",
-   "sha256": "0qxypl6ghr31idgn2mvwgjkp1fhjlhwjldnqim4l658yxivh2jyz"
+   "commit": "2ad8edf9d992034b6e1e46315d72801b9e3aa1e5",
+   "sha256": "01kshih48hvwdn5gyif5z2vqyhx8h12zs6ygkmqyif5lzm4sqmdc"
   },
   "stable": {
    "version": [
@@ -10590,8 +10590,8 @@
     20171115,
     2108
    ],
-   "commit": "0c12039822e47505cb16325367ae80ab4740c15f",
-   "sha256": "1m9cs36va0i4s9m428s5721ndrjpsqjyhg9wfigmv4414mhzhjxb"
+   "commit": "64122d4a77d76689558412b55962cab60524c67c",
+   "sha256": "1a80pfhys8ja1nh32d3xqab0f7f1k3k5mzsvscnivk90cmsrakhb"
   },
   "stable": {
    "version": [
@@ -11253,8 +11253,8 @@
     "seq",
     "ts"
    ],
-   "commit": "9ef3337c5a68caf73866a6949bb5783d7e246979",
-   "sha256": "0jd9bcf1qjz9hd9qpajx7xls5h8czadwvcahfdwiy8hqhl09vgii"
+   "commit": "7cf2c86afd8f6fb6235320ac9f7ebd76153d8bc6",
+   "sha256": "1gw69ps98bc28kwfqi6m9v4im71jla410ici5cyhfyk67m3dvgbb"
   },
   "stable": {
    "version": [
@@ -11298,14 +11298,14 @@
   "url": "https://tildegit.org/contrapunctus/chronometrist.git",
   "unstable": {
    "version": [
-    20220224,
-    1017
+    20220225,
+    950
    ],
    "deps": [
     "chronometrist"
    ],
-   "commit": "9ef3337c5a68caf73866a6949bb5783d7e246979",
-   "sha256": "0jd9bcf1qjz9hd9qpajx7xls5h8czadwvcahfdwiy8hqhl09vgii"
+   "commit": "7cf2c86afd8f6fb6235320ac9f7ebd76153d8bc6",
+   "sha256": "1gw69ps98bc28kwfqi6m9v4im71jla410ici5cyhfyk67m3dvgbb"
   },
   "stable": {
    "version": [
@@ -11335,8 +11335,8 @@
     "chronometrist",
     "spark"
    ],
-   "commit": "9ef3337c5a68caf73866a6949bb5783d7e246979",
-   "sha256": "0jd9bcf1qjz9hd9qpajx7xls5h8czadwvcahfdwiy8hqhl09vgii"
+   "commit": "7cf2c86afd8f6fb6235320ac9f7ebd76153d8bc6",
+   "sha256": "1gw69ps98bc28kwfqi6m9v4im71jla410ici5cyhfyk67m3dvgbb"
   },
   "stable": {
    "version": [
@@ -12798,8 +12798,8 @@
     20210104,
     1831
    ],
-   "commit": "dd9edd99a462ba0cb45e923e683a828fc440fe96",
-   "sha256": "1l4vx7slcdy5ymsah403hd3rl78ilyaqdgwrxfd0iay17qq0xn3b"
+   "commit": "0883ab385a8d15075cab99a265a20131a37b506d",
+   "sha256": "08rhvnhs8ijcsnlvbh40s64zxksjmwjlskv0rxpv1n70jky46fxi"
   },
   "stable": {
    "version": [
@@ -16236,15 +16236,15 @@
   "repo": "OlMon/consult-projectile",
   "unstable": {
    "version": [
-    20211018,
-    1718
+    20220225,
+    1544
    ],
    "deps": [
     "consult",
     "projectile"
    ],
-   "commit": "29a7e54dbeb8e5d5e07c0546e60f6a7a6b79bbb8",
-   "sha256": "1n4hv4yb0pysbcv4rb3xw3550jzz6msi91ghxmvl7nf7shvd9gg7"
+   "commit": "758cfc259ae83421d008731642ff1ada41b7b514",
+   "sha256": "0fsqz88xplbkr6hl8zwmg65s3d8jjfnvf2bdfv795i0n8lsprl3c"
   }
  },
  {
@@ -18584,8 +18584,8 @@
     20211111,
     1407
    ],
-   "commit": "76e888e267f177126799c3b1981d62bc73204415",
-   "sha256": "06jv78f360j7krgh4s2dbvbs46m1g19szmf43yaqq7q7shwl45l6"
+   "commit": "b7ff8224f56af256245d691af589ab10126126d3",
+   "sha256": "1irhh1320zr19z8i6vphhmga3zymqi6xmnzl4a8ciqwyw2p3hc57"
   },
   "stable": {
    "version": [
@@ -22498,8 +22498,8 @@
   "repo": "Silex/docker.el",
   "unstable": {
    "version": [
-    20220222,
-    1711
+    20220225,
+    1528
    ],
    "deps": [
     "aio",
@@ -22510,8 +22510,8 @@
     "tablist",
     "transient"
    ],
-   "commit": "78881bea51c74ef171788fa989908cd51f5b3f8d",
-   "sha256": "0wgdabjkcwi9a3615imny8xysbrydnlcz9rmkavp22kypk6ydcjw"
+   "commit": "498ffb2ba51fce12cb543caca0ecbc62782620d3",
+   "sha256": "1ixzi9lsjra01srvkd30jvryhbgxl9s49mspy2f6975zna390m60"
   },
   "stable": {
    "version": [
@@ -23613,8 +23613,8 @@
     20210909,
     1010
    ],
-   "commit": "11b6c5f25ef440628334d1e0fce4a7b6d6baa105",
-   "sha256": "16bjlxfw0pbms7cpg9gln0cnm9jm2mybcwm18dqvl6lyj896pa12"
+   "commit": "c967d8a4880732f2f7cba39d4f283154c5ef914e",
+   "sha256": "079xxy2569zrfy2r621bb25gw99dlmwmys60qyrxvn01mb9ah9ql"
   },
   "stable": {
    "version": [
@@ -29541,8 +29541,8 @@
     20200914,
     644
    ],
-   "commit": "56de2d51cfbdee8d67091a4f168022028c0b3f1f",
-   "sha256": "0n3nf45p30347sj4hhcgqf75pcpfgccjhqwrvz0dhhzmgg614bkv"
+   "commit": "90c30a8e8d37b606decfabf7b52d37022ea5b3a6",
+   "sha256": "1vxx4h33dx14hrpgch7xk7y83cdxj6vamma2hanzjgwjq7wvdck3"
   },
   "stable": {
    "version": [
@@ -29566,8 +29566,8 @@
     20220215,
     1844
    ],
-   "commit": "c4f24d6718ac56c431f0fccf240c5b15482792ed",
-   "sha256": "1b6vv11im8zv1sddp2a2qa2z00lkv6pzd3b6kmxlvcrlkfhc28md"
+   "commit": "b5f0062fc16549b5836f58105e88c7a458e78470",
+   "sha256": "1r7sb4m2whfs7fnfihf7i10484vzd26ljvfx2j6wll0zmd842avs"
   },
   "stable": {
    "version": [
@@ -30291,8 +30291,8 @@
     20211005,
     221
    ],
-   "commit": "636bf8d8797bdd58f1b543c9d3f4910e3ce879ab",
-   "sha256": "02hjm685fl4f33s5fi8nc088wwfzhyy6abx5g4i93b2dx3hr2lyi"
+   "commit": "0435d8e2864bb4f1be59ae548d0068c69fa31c7a",
+   "sha256": "1ggp122b0a93ji2khxg8kvklwvjxx4a45hayln725d5nsmf82wy6"
   },
   "stable": {
    "version": [
@@ -30477,11 +30477,11 @@
   "repo": "emacs-ess/ESS",
   "unstable": {
    "version": [
-    20220213,
-    1912
+    20220225,
+    1523
    ],
-   "commit": "399f952c4bc1cbe17ce46b6800fc469ed0c6a25e",
-   "sha256": "01qwcjj90zdgz061nsqxralv9z6l20k0sahznhling9xnalymfjr"
+   "commit": "39eba283000a7b0220303d7c5a4f3ee05efc1e9c",
+   "sha256": "1avzxbdj2ghzv94mjmikqdb6za4dxkby2pnyrz0519fs4sc17a06"
   },
   "stable": {
    "version": [
@@ -40258,8 +40258,8 @@
   "repo": "magit/forge",
   "unstable": {
    "version": [
-    20220219,
-    1546
+    20220225,
+    1417
    ],
    "deps": [
     "closql",
@@ -40272,8 +40272,8 @@
     "transient",
     "yaml"
    ],
-   "commit": "e3357860886ea9c930f552afb1ec3cd60467aeb9",
-   "sha256": "1ndk9szl49szbaafvn1khb5s4s8i9qprcqkl77qqp3rsns5nxn2r"
+   "commit": "0f436173d1660321edac761e3e82c40e97709f63",
+   "sha256": "03iwng2l5gj3mhk8jw72wzz5iji4c0m5p59f2igbiqm79xrxghys"
   },
   "stable": {
    "version": [
@@ -40479,8 +40479,8 @@
    "deps": [
     "seq"
    ],
-   "commit": "63f29cbd66b9a3d2ff11ff99b36d4d095638d084",
-   "sha256": "16pawv0i8pgy3cjrgi6a7fv8jm272l1c9cl0zsx95bhlblwdfy6v"
+   "commit": "96dd298a2ee2f62739e4a11281daadd90352df70",
+   "sha256": "0amxqi4jvc0sr5i6pk72ricjwdc0v0lr0q34vccsab2l8iiwid89"
   },
   "stable": {
    "version": [
@@ -42862,8 +42862,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "52131989f356ecd397d64634266bae7cb3db18b9",
-   "sha256": "06963skbn719vah43v114r0v23m0zwrw155d02014cnhib27pf9q"
+   "commit": "44c58868c997f0b86d66faeed2f0b29064f8d0b9",
+   "sha256": "0yd5h61ykl1kmcla1z71kwi0yikax817da77fxz29l6mv85dlsfm"
   },
   "stable": {
    "version": [
@@ -47793,15 +47793,15 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20220224,
-    1254
+    20220225,
+    727
    ],
    "deps": [
     "helm-core",
     "popup"
    ],
-   "commit": "57a54ad97e46b0eee8a7aac96cb27b30b84f400c",
-   "sha256": "0kqjxc4cml4w87ndkj2hl9fcwfd178g4qsl769dzkbz795yf619l"
+   "commit": "fbe5eb03255c18466162253c60db7b6ca50f32b4",
+   "sha256": "11n5rwcw4ky96na3gbfxcdwcp0x4dnrqadpgzkcz2pv8s5ih8g1y"
   },
   "stable": {
    "version": [
@@ -48706,8 +48706,8 @@
    "deps": [
     "async"
    ],
-   "commit": "57a54ad97e46b0eee8a7aac96cb27b30b84f400c",
-   "sha256": "0kqjxc4cml4w87ndkj2hl9fcwfd178g4qsl769dzkbz795yf619l"
+   "commit": "fbe5eb03255c18466162253c60db7b6ca50f32b4",
+   "sha256": "11n5rwcw4ky96na3gbfxcdwcp0x4dnrqadpgzkcz2pv8s5ih8g1y"
   },
   "stable": {
    "version": [
@@ -53948,8 +53948,8 @@
    "deps": [
     "dash"
    ],
-   "commit": "2b826735bb8d3bcfced489a1e0fa21b10fbc967e",
-   "sha256": "1ihpwl8rlpxmalpccnkd3xk6ngd4gxz29gjyyhka7p825as5nywm"
+   "commit": "4ca0638a14a8b304ac2b46e7b342b8d8732ad199",
+   "sha256": "1d0wi5dm3qri9b502nrbcra3b3gmikbqdbyzk87fccb4gf9k500v"
   },
   "stable": {
    "version": [
@@ -60280,14 +60280,14 @@
   "repo": "tpapp/julia-repl",
   "unstable": {
    "version": [
-    20211230,
-    814
+    20220225,
+    810
    ],
    "deps": [
     "s"
    ],
-   "commit": "e90b1ed2cc806262b0ee772dcc88f8da693d9210",
-   "sha256": "0jhfb2shz71kwfzmvlpzhldm2rms3wgwikrym2a2fr9hw91i2zy7"
+   "commit": "6c1d63511fb2b3b3f2e342eff6a375d78be6c12c",
+   "sha256": "07fl2bcl1drscp94gpy0v3n31rml8fffc7iv5v80qh8zwvn57d6h"
   },
   "stable": {
    "version": [
@@ -61765,8 +61765,8 @@
     20210318,
     2106
    ],
-   "commit": "1c83cdf2c76d420317d2dfaec82130dae380b4de",
-   "sha256": "11mrpvrlv849nc7nmacs0041rxzzscrbcf1zgbk32rhl0yk1zgb2"
+   "commit": "2effe2ed03cebfd11746b1131eef3dd59205cfaf",
+   "sha256": "1m2bmblvwmlsprhwi92r9ihaddrbwas7fkhxi1cy87w9x4dvwjmq"
   },
   "stable": {
    "version": [
@@ -63846,7 +63846,7 @@
     20220209,
     755
    ],
-   "commit": "9ae8990220f26d341d8e92c47bab014119ef2b9c",
+   "commit": "bc2ec448077a1aadf11ad5ca3b29aa86e1b29527",
    "sha256": "0si95v1rswilp0myarvkfd8d47864jplqfrzmy64zbicichkl81j"
   },
   "stable": {
@@ -66765,8 +66765,8 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20220224,
-    1244
+    20220225,
+    943
    ],
    "deps": [
     "dash",
@@ -66775,8 +66775,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "52131989f356ecd397d64634266bae7cb3db18b9",
-   "sha256": "06963skbn719vah43v114r0v23m0zwrw155d02014cnhib27pf9q"
+   "commit": "44c58868c997f0b86d66faeed2f0b29064f8d0b9",
+   "sha256": "0yd5h61ykl1kmcla1z71kwi0yikax817da77fxz29l6mv85dlsfm"
   },
   "stable": {
    "version": [
@@ -67141,8 +67141,8 @@
     "libgit",
     "magit"
    ],
-   "commit": "52131989f356ecd397d64634266bae7cb3db18b9",
-   "sha256": "06963skbn719vah43v114r0v23m0zwrw155d02014cnhib27pf9q"
+   "commit": "44c58868c997f0b86d66faeed2f0b29064f8d0b9",
+   "sha256": "0yd5h61ykl1kmcla1z71kwi0yikax817da77fxz29l6mv85dlsfm"
   },
   "stable": {
    "version": [
@@ -67296,8 +67296,8 @@
    "deps": [
     "dash"
    ],
-   "commit": "52131989f356ecd397d64634266bae7cb3db18b9",
-   "sha256": "06963skbn719vah43v114r0v23m0zwrw155d02014cnhib27pf9q"
+   "commit": "44c58868c997f0b86d66faeed2f0b29064f8d0b9",
+   "sha256": "0yd5h61ykl1kmcla1z71kwi0yikax817da77fxz29l6mv85dlsfm"
   },
   "stable": {
    "version": [
@@ -69109,8 +69109,8 @@
     20220218,
     2024
    ],
-   "commit": "2a822b78e0483f2f32995c72870a16e43d3f0c92",
-   "sha256": "1cljyk7b56idr0qh23sy6spfqws33mq3m4hwnsk8rj5qi0pr6pbn"
+   "commit": "7d3139c9f55ba85c00e5f5b1a396be98fea1762a",
+   "sha256": "1brw32ghmk0l98wk0n34v8as0g816n87f8drq794y8hkx8iiw6lz"
   },
   "stable": {
    "version": [
@@ -70678,11 +70678,11 @@
   "repo": "protesilaos/modus-themes",
   "unstable": {
    "version": [
-    20220223,
-    1656
+    20220225,
+    1429
    ],
-   "commit": "7773a4ec72d346d6cf4123b574c74507a3dab97f",
-   "sha256": "14sik5hf3k2p4p6h2qrr5cknfzmksxyhng4xb2fg2cxdvxw7s1aa"
+   "commit": "b8b26b1e3c63e9cccd3b5fa68e5895ed2662f042",
+   "sha256": "0dppwx7rn4c7b30j34763qsx8wwgfcig6j1l6vq5m3ms239qlv9q"
   },
   "stable": {
    "version": [
@@ -71313,8 +71313,8 @@
     20210306,
     1053
    ],
-   "commit": "0dcb977536385e18f88e29b3ae42b07fd5f5f433",
-   "sha256": "0h669a5n1jv3i2hiadv06ymsxqv72vfj4g6qm2z3lh1c3yzv7pkl"
+   "commit": "063c41f1d7c1a877f44c1f8caad6be1897350336",
+   "sha256": "0wqkprcg7p5c92lm614sb4l3viy9m526fxr28mshvws2wyn6072l"
   },
   "stable": {
    "version": [
@@ -71830,14 +71830,14 @@
   "url": "https://repo.or.cz/mu4e-marker-icons.git",
   "unstable": {
    "version": [
-    20220210,
-    1405
+    20220225,
+    1137
    ],
    "deps": [
     "all-the-icons"
    ],
-   "commit": "35ca0c9bd0d1512eed943f704ffc73ed97cca454",
-   "sha256": "1x7vkc7bagnk8xan0ylckj8wfxpqk2r4ij64vy9p0z0rgyrvj56v"
+   "commit": "66674ee00dbf953e7d8c1696fb12e9b5b4b272bd",
+   "sha256": "0pswfq8apihjglysphq3g4la39hyhrms0g010rp691m2mgg1lp39"
   }
  },
  {
@@ -74422,11 +74422,11 @@
   "url": "https://git.notmuchmail.org/git/notmuch",
   "unstable": {
    "version": [
-    20220216,
-    1156
+    20220225,
+    1239
    ],
-   "commit": "08da7f25e5ebf6536002c9a544d687a1d28aea3e",
-   "sha256": "1vhvhffbghdmgd9w6bcrpxjblpwjgnyg1vd5j62hff03qmjxqdlj"
+   "commit": "d298af9e9d75f076d767044738b4811a82f9b2ca",
+   "sha256": "1yximnzcv4j4fxjiw4mk7qpqmn8ix49kfyh2jfx858c1nbvbhkrl"
   },
   "stable": {
    "version": [
@@ -75760,8 +75760,8 @@
     20200320,
     1504
    ],
-   "commit": "cca09b64eff689d8bb15a77de9d4c7fe9845a1f9",
-   "sha256": "1wwmf14df2rnxlfs8bwb9p4q1a1plschbq2g9vqflphj6kv213m4"
+   "commit": "b4ce25699e3ebff054f523375d1cf5a17bd0dbaf",
+   "sha256": "0fhj3241gpj6qj2sawr8pgyn5b7320vjfb7idsy23kh4jvmj2wb8"
   }
  },
  {
@@ -76394,8 +76394,8 @@
     20210923,
     1348
    ],
-   "commit": "144f0a634c198c945d562162f77a8a5a1dd9588d",
-   "sha256": "1yss153hfcn3rrpn46rayrhi6gy3f0c9bm3im7hxg1fly1qxylwz"
+   "commit": "1ce35b98ff6d76947c648b96ff41ff3b8a9f1234",
+   "sha256": "19xjj762l6yirqxvjn4gcvxrarbrjrdp88r6x576qzsqppsm5dsk"
   },
   "stable": {
    "version": [
@@ -78870,16 +78870,16 @@
   "repo": "ahungry/org-jira",
   "unstable": {
    "version": [
-    20220129,
-    2049
+    20220225,
+    158
    ],
    "deps": [
     "cl-lib",
     "dash",
     "request"
    ],
-   "commit": "f424364605b21e5f1686f8ce2645afe543538684",
-   "sha256": "1646hr3mmg0ppa4xx9gjc1zkdryfs2m0j39cjhrfxcn05gsykklh"
+   "commit": "96e92585ed6f510f87363be3cb10d804f67e1b52",
+   "sha256": "1n1h3xby4998hdv6j4gllznzbhh4gl2wr9bm4235n859zypq9b4l"
   },
   "stable": {
    "version": [
@@ -80346,8 +80346,8 @@
   "repo": "org-roam/org-roam",
   "unstable": {
    "version": [
-    20220221,
-    51
+    20220224,
+    1711
    ],
    "deps": [
     "dash",
@@ -80356,8 +80356,8 @@
     "magit-section",
     "org"
    ],
-   "commit": "cebe77135a327cacf7fa60265b553c984664e32a",
-   "sha256": "1z7yyjggdjvs5nc3988pflmis9v51rsba32crms2rfh07vwpn349"
+   "commit": "c8a360afdd96a99c14de1bd22f5f9cd16f2580a6",
+   "sha256": "1cj3xwny146f3likhcpxwkvyxflyq6z750m6ig5jjrgyq89gqrfy"
   },
   "stable": {
    "version": [
@@ -81707,8 +81707,8 @@
     "dash",
     "s"
    ],
-   "commit": "a228ebcf408de7096e5cd3a62b14087432e0afb1",
-   "sha256": "146xp2jsk7a973g0dn8in1sad6lp1ks7s5ma6jld4h26anprvj1g"
+   "commit": "32f6cfc7265cf24ebb5361264e8c1b61a07e74df",
+   "sha256": "0dja2mwzzrn64c2qxvf325x88bwch7s29qhpv6jb4rn1143d4qyf"
   },
   "stable": {
    "version": [
@@ -82967,14 +82967,14 @@
   "repo": "kaushalmodi/ox-hugo",
   "unstable": {
    "version": [
-    20220223,
-    2135
+    20220225,
+    358
    ],
    "deps": [
     "org"
    ],
-   "commit": "616c31aba3122801f36e180f2908be4f9f01b1af",
-   "sha256": "1qxrw66kgjhpyycbvv04jphddmjirpg1gsdlc14djw75ycvn1m1x"
+   "commit": "8503350603c10d1e264f5599ae288fd71725919f",
+   "sha256": "1a5idw9p83m3jnf8s3f0lg28pw5059n05q1m4j5d92wajxlxf2wv"
   },
   "stable": {
    "version": [
@@ -86937,15 +86937,15 @@
   "repo": "arifer612/pippel",
   "unstable": {
    "version": [
-    20211205,
-    1711
+    20220225,
+    1128
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "1e96053ffdcbf64e4c8a0a622feddc3cb0a82ded",
-   "sha256": "00rnzy7r397k6dwsflnv5lc7x5hcnkr4g784zj3bs8rq64h7dcz0"
+   "commit": "682a40af266f395cf39862ad0bfb30152ddee204",
+   "sha256": "1gb7nf047gm57jdggj49ri46hgz8gphqy58abniqlqxjcx9zp4z7"
   }
  },
  {
@@ -88145,11 +88145,11 @@
   "repo": "polymode/polymode",
   "unstable": {
    "version": [
-    20220125,
-    1433
+    20220225,
+    1521
    ],
-   "commit": "f2a2b9772722aaadf13bd4d35652637b495952d4",
-   "sha256": "1n6jj3lz72kh2kqp53fx7h2ggbh6c4s96v6cyhwjs4sls40xrbjl"
+   "commit": "8ba56f841cbbee102e4fd00dff0f88646907bd09",
+   "sha256": "0vz52wagbpjg3c2br3cl9zhciq74c1is81crkrxbcdwsms1bwhiw"
   },
   "stable": {
    "version": [
@@ -90131,8 +90131,8 @@
     20211013,
     1726
    ],
-   "commit": "a112c4ab9642b13b648b19d3a416cfcf9994f3fd",
-   "sha256": "0id5xkma582k4ralcqfmfvpbij6l98s0dq4xnm9cl2vvwfp39i8v"
+   "commit": "6a77c9bab4bd3c8e10096694469b203bc211246f",
+   "sha256": "1zi75h0a22yzjb8d408lgika9s9h10z899nxc45dr77xqpfcfww1"
   },
   "stable": {
    "version": [
@@ -91222,8 +91222,8 @@
     20210411,
     1931
    ],
-   "commit": "6622d101ab09a23a8529ce01aea285d636235a76",
-   "sha256": "1c6zw8rsh2v785ycr671nl2q93j920q5il0mfaclgzjppwyv5h4q"
+   "commit": "b4264112ec10186d5465f7d6af9b2ab91a236216",
+   "sha256": "0pgzcx8bp6yilsh16zzz51fdykxh1197vcjb9d0sz2bd6267r7qy"
   },
   "stable": {
    "version": [
@@ -96527,8 +96527,8 @@
     20200830,
     301
    ],
-   "commit": "3c87699570bd3377414830f5a9aba6e92d583335",
-   "sha256": "0kl4ib4hi55r82bh0dfqh67h51x31z3lql0pqyck7h9ghrrrn41w"
+   "commit": "fb10c5dbf43e51e03c7dfb582522640e0e3bff5a",
+   "sha256": "1absjrxh6zlsr9dzf6k18byal9vlf088df6kl1h5839p6w8640by"
   }
  },
  {
@@ -99564,15 +99564,15 @@
   "repo": "slime/slime",
   "unstable": {
    "version": [
-    20220217,
-    1145
+    20220224,
+    2352
    ],
    "deps": [
     "cl-lib",
     "macrostep"
    ],
-   "commit": "33d9f46a48809fab77fc0aef209196d99be4df0c",
-   "sha256": "0mxznpp521nlc2n49f05gwxcjcgq3ssmvsvsrzsr8abipdi5zkni"
+   "commit": "180dea856b1026fff1546eedf992a0ec0f103613",
+   "sha256": "1ngmnx2hms9d5mjcv9rha9y48h0dayj7j9x38wqv4njcj4vmc7b4"
   },
   "stable": {
    "version": [
@@ -101730,11 +101730,11 @@
   "repo": "condy0919/spdx.el",
   "unstable": {
    "version": [
-    20220207,
-    54
+    20220225,
+    102
    ],
-   "commit": "cc331a92f5e81613796110a529b3f9fb511dda87",
-   "sha256": "1z4nyax8glnvax7fj05p2mgwy9g1gbs4n0lqghc4a6ih0cm314nk"
+   "commit": "fba53cc8d05d768dc7835b06d0fb857d7f13d5ea",
+   "sha256": "1lmf3zmwain0y6psmdazbbh240p64a4p6cwlj55sngbnzqidf7h1"
   }
  },
  {
@@ -103497,8 +103497,8 @@
   "repo": "Wilfred/suggest.el",
   "unstable": {
    "version": [
-    20180916,
-    1859
+    20190807,
+    851
    ],
    "deps": [
     "dash",
@@ -103507,8 +103507,8 @@
     "s",
     "spinner"
    ],
-   "commit": "83a2679baf661ee834e9e75921fd546243a6d919",
-   "sha256": "11jqglwqi5q14rk44z02dffk6cqmhjgdda0y63095g8n1ll71jsb"
+   "commit": "7b1c7fd38cd9389e58f672bfe58d9e88aeb898c7",
+   "sha256": "04cabm1wn1cy78a47rhn1kh8vd6dclsr2js8plvldbgq2qfq7l4q"
   },
   "stable": {
    "version": [
@@ -106406,8 +106406,8 @@
     20200212,
     1903
    ],
-   "commit": "7990e9639873363921cecf21b1966689da7d4bfc",
-   "sha256": "1nf8g1si37dpi9smxwnl3fg6bhw01qjp0hb94ymn2pn5wnq92az5"
+   "commit": "d0234924365d8edafc7a4f4d3c1ef2c88e1da375",
+   "sha256": "01xbpxlqws56mhcd1gaxq5w36kavjpwxradjd6vj4ay1cfi6c500"
   },
   "stable": {
    "version": [
@@ -107192,8 +107192,8 @@
     20220223,
     557
    ],
-   "commit": "7303661244f3e63d763821281290751c3dc05b9c",
-   "sha256": "11bpvzyxvmkq2r71vlwli8kn3la1khlz0ifiq88ihx8azrgfmyzh"
+   "commit": "effbc9191a4cf562dbc71fe4460d093753be5c5d",
+   "sha256": "0idjhsagvsx5v590m78929jbi3bn9z2qiwcj0gjz3sg2rsxypwk7"
   },
   "stable": {
    "version": [
