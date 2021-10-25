From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] melpa packages 2021-10-25
Date: Mon, 25 Oct 2021 21:11:01 +0000
Message-ID: <142893.patch.9fd4bd027cd0@nixpkgs.nixlore.dev>
In-Reply-To: <142893@nixpkgs.nixlore.dev>
References: <142893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142893/commits/9fd4bd027cd0234c545a9e9f2d5302c706ca3e47
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/recipes-archive-melpa.json | 2375 ++++++++---------
 1 file changed, 1163 insertions(+), 1212 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index 5b2372f634f5..5b0ef0fa8e48 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -1666,16 +1666,16 @@
   "repo": "pauldub/activity-watch-mode",
   "unstable": {
    "version": [
-    20200416,
-    637
+    20211018,
+    654
    ],
    "deps": [
     "cl-lib",
     "json",
     "request"
    ],
-   "commit": "9d591c5ec9a2b2c7b55a754dd37c7434b2ef9fdc",
-   "sha256": "0a1ylq0il5aca5y9acykaa47p8d9xb3jy4wgi1lpm60z06n4m99y"
+   "commit": "89902927023781e23f09d033a780fbed546c53e1",
+   "sha256": "1y0k282nsn6y18ai8vky3yy78ay2a6lgv5lhrmh0xl0r8hydv21g"
   },
   "stable": {
    "version": [
@@ -1962,8 +1962,8 @@
     "annotation",
     "eri"
    ],
-   "commit": "070d0c841788d3a09e4557d92fd954bb1b6a7e9e",
-   "sha256": "055cyxcanmj29yphvw7g6k022bj8gs19xrhamxm4xii7bwbd5imv"
+   "commit": "bea11a04df5f82b2b8782bcad5bf2af2a6b88b65",
+   "sha256": "043pl1cdyy8yfmw50kqwf7xn0alcm98zzms962v7jdgbhbq07882"
   },
   "stable": {
    "version": [
@@ -2315,19 +2315,19 @@
   "repo": "alezost/alect-themes",
   "unstable": {
    "version": [
-    20200801,
-    2041
+    20211022,
+    1651
    ],
-   "commit": "684249b83d711145865ec31650e66ed9aa6e691b",
-   "sha256": "1cyd327shiwgdxf7bx542pfw6d6ilsq51n65lz3bfs8fzm5mib8v"
+   "commit": "89560047934c236d05ea6b911c0c63702a8e06f3",
+   "sha256": "190clnm5x4hpzrq2wp18vxg6614ly3ciyv0y1sm9rfr9w9z5i0ya"
   },
   "stable": {
    "version": [
     0,
-    9
+    10
    ],
-   "commit": "a24065dc780738e914140d617bfe119c889d9c78",
-   "sha256": "0nffxpdm0sa7bynwi0rmlwpc4qmvbda5ankhzz7fmk4ap9fkjxv9"
+   "commit": "89560047934c236d05ea6b911c0c63702a8e06f3",
+   "sha256": "190clnm5x4hpzrq2wp18vxg6614ly3ciyv0y1sm9rfr9w9z5i0ya"
   }
  },
  {
@@ -2338,14 +2338,14 @@
   "repo": "cpitclaudel/alectryon",
   "unstable": {
    "version": [
-    20210925,
-    414
+    20211018,
+    321
    ],
    "deps": [
     "flycheck"
    ],
-   "commit": "bddc1dc5757bd6ef308f21ed70811281a2ad5298",
-   "sha256": "1vpsddfjxpvylq70r7ip6c0iaqn10jdkxmwd93r1zzkxg30hzsf3"
+   "commit": "135be1a851a1110dffe8bb349183b73a49a1f090",
+   "sha256": "09j59s5agyvngk5z75dl129gdzlq2kn11qlgc9798fy1gx11cahw"
   },
   "stable": {
    "version": [
@@ -2452,11 +2452,11 @@
   "repo": "domtronn/all-the-icons.el",
   "unstable": {
    "version": [
-    20210831,
-    1317
+    20211021,
+    1244
    ],
-   "commit": "c0d288a41faea2ecb7e8dd947486764a2ee17ec9",
-   "sha256": "1r1905irz9rh05qzmzk1cbdnk4667ax8wm71r1prv8dnx8nq05kp"
+   "commit": "b7002b5aa152b56a2a852c3aae2f2e1a0e963277",
+   "sha256": "0srh30xciwb6dsw5rixz5ikc1z7jx3987zd4gnc1b7aj01826n8k"
   },
   "stable": {
    "version": [
@@ -2890,8 +2890,8 @@
   "repo": "pythonic-emacs/anaconda-mode",
   "unstable": {
    "version": [
-    20210409,
-    1536
+    20210714,
+    1738
    ],
    "deps": [
     "dash",
@@ -2899,8 +2899,8 @@
     "pythonic",
     "s"
    ],
-   "commit": "4f367c768a84465070c44327444b17015091d08d",
-   "sha256": "1lvijddzzfsr295w327vdnfpz51zaqm0g24gn2wjqny3nc7kyaz4"
+   "commit": "0546c093071417e4f30f505d9de09da883109cbf",
+   "sha256": "0mqkpgrl524j6h5037ymvfxx9zvz4gxz11kds0vqlqlrpm0vp0xc"
   },
   "stable": {
    "version": [
@@ -3246,8 +3246,8 @@
     20200914,
     644
    ],
-   "commit": "070d0c841788d3a09e4557d92fd954bb1b6a7e9e",
-   "sha256": "055cyxcanmj29yphvw7g6k022bj8gs19xrhamxm4xii7bwbd5imv"
+   "commit": "bea11a04df5f82b2b8782bcad5bf2af2a6b88b65",
+   "sha256": "043pl1cdyy8yfmw50kqwf7xn0alcm98zzms962v7jdgbhbq07882"
   },
   "stable": {
    "version": [
@@ -3294,16 +3294,14 @@
   "repo": "rejeep/ansi.el",
   "unstable": {
    "version": [
-    20200611,
-    944
+    20211023,
+    529
    ],
    "deps": [
-    "cl-lib",
-    "dash",
-    "s"
+    "cl-lib"
    ],
-   "commit": "a41d5cc719297515d85bb5256980cd1204a71b88",
-   "sha256": "051v8dmji90chwbsyqsqry7h35mksal2j6rgw1kpmjsni86d79y1"
+   "commit": "6e5455af7fa5d7b21bdb383e36190cb9d996ec35",
+   "sha256": "026bbdqnwcivgkhff6wp71vwi0wk2kn85idad7jmdsabdgzl9hmr"
   },
   "stable": {
    "version": [
@@ -3382,26 +3380,26 @@
   "repo": "zellio/ansible-vault-mode",
   "unstable": {
    "version": [
-    20200305,
-    2240
+    20211016,
+    2350
    ],
    "deps": [
     "seq"
    ],
-   "commit": "c4fe4b0af2ac7f9d32acee234716ab31fa824cef",
-   "sha256": "1xif6vv53rpc2k974pqckmzck55zhdhzyfl54kdp25w93xbs3js4"
+   "commit": "71c783384de8f2db05453db0dd3ff0cd256d6ea9",
+   "sha256": "0f3k1lzf0cw19vrs85dsl0zw2m7zjd7p7hgxajl8y4n2438ksnvr"
   },
   "stable": {
    "version": [
     0,
     4,
-    1
+    2
    ],
    "deps": [
     "seq"
    ],
-   "commit": "9a50ed6b73222e9973c08d79b6955e57ed3b7d97",
-   "sha256": "1xif6vv53rpc2k974pqckmzck55zhdhzyfl54kdp25w93xbs3js4"
+   "commit": "6bfc1fb7caa10c613561142b748482befde48900",
+   "sha256": "0f3k1lzf0cw19vrs85dsl0zw2m7zjd7p7hgxajl8y4n2438ksnvr"
   }
  },
  {
@@ -3567,11 +3565,11 @@
   "repo": "dieter-wilhelm/apdl-mode",
   "unstable": {
    "version": [
-    20211014,
-    612
+    20211023,
+    1831
    ],
-   "commit": "30616b0924d85a99ca381f21d4717cb6eccc9f95",
-   "sha256": "09jb6xagdiyr0qvigsr4ij9kqgmm3qrq37z1djrh1r95qlq9b6wf"
+   "commit": "8b326a38fa1bf3b9675b251c78eb9456245aeef9",
+   "sha256": "07qcvn607x3mmrp8mc3wkxczj1mkhd0lb8674qx84j0yl7idv1dm"
   },
   "stable": {
    "version": [
@@ -3606,11 +3604,11 @@
   "repo": "raxod502/apheleia",
   "unstable": {
    "version": [
-    20211003,
-    1818
+    20211025,
+    128
    ],
-   "commit": "8b9d576f2fda10d0c9051fc03c1eb1d9791e32fd",
-   "sha256": "16j6lcqlsn1qy6nr82aq9hamkr0h6mnc9l5pk5x5v5n1s44sa0a3"
+   "commit": "1bf7db7477db4ca93740a5ebc5ad3c0dc3777273",
+   "sha256": "1nc0w5l53kq4z6qy6qwzkwp8cb8n0328i9jakdzhpg2lllmapz66"
   },
   "stable": {
    "version": [
@@ -4569,8 +4567,8 @@
     "keytar",
     "s"
    ],
-   "commit": "30d8d0dac138eae9423c90d59f5bce2957c0de77",
-   "sha256": "17jaaxj0nk5iylgcqlwvj9xb9cjng9gba1j131vn4b8hvkm2ccb5"
+   "commit": "a1e0a364a64900839b544d88347fa229b3aa91ab",
+   "sha256": "0cinmvmzmlqms4kx4qc78fzxgwxki4jd6zk62y2rghk307i97qbb"
   },
   "stable": {
    "version": [
@@ -5124,14 +5122,14 @@
   "repo": "rranelli/auto-package-update.el",
   "unstable": {
    "version": [
-    20210211,
-    2036
+    20211025,
+    1352
    ],
    "deps": [
     "dash"
    ],
-   "commit": "22130fb17d00d79497253c94f3e88382cb40c3ac",
-   "sha256": "1z0yfhg44zsra1c29w05fa6gkqidmwjaszxvjhkx4n3mzy3vhqf2"
+   "commit": "610576ed3adb6e732bc9288d1f9ec18e2ddef345",
+   "sha256": "0rgdrdsffr4d6lqpxfq8j8r35q1z38ba1985nnnci13lf53ibnvj"
   },
   "stable": {
    "version": [
@@ -5596,27 +5594,27 @@
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20210125,
-    2115
+    20211020,
+    111
    ],
    "deps": [
     "avy",
     "embark"
    ],
-   "commit": "010b7356af782a3723fcfbbfc943bc8082c54c27",
-   "sha256": "0ag3s7qyihh0231y7zmv33yafpb8ly01djxgpvdr0vhsflp0c7v6"
+   "commit": "560af655922582f3f20a46fb1969915ee34028a4",
+   "sha256": "0nzygmj6j7f3fw2acifb25lcxswx704fgxlsvl6ya1z6kkamfcx4"
   },
   "stable": {
    "version": [
     0,
-    10
+    12
    ],
    "deps": [
     "avy",
     "embark"
    ],
-   "commit": "47daded610b245caf01a97d74c940aff91fe14e2",
-   "sha256": "063hc0hganws11vjdk3ic0mxm9i0vpw6s7hzbgxvja0gjkdxjldz"
+   "commit": "0bd49785a6aa4225e2d2ebcde559c1e2ee006a9f",
+   "sha256": "16z7g6ynj4d64wsg49skhwypn5j6awlpsawbz61djsmpzlzjnv36"
   }
  },
  {
@@ -6061,10 +6059,10 @@
  },
  {
   "ename": "baidu-translate",
-  "commit": "c9cdf13f64a1de8c57dcb90229da0f62a8e14e7a",
-  "sha256": "0m8pqnp57bmk41wij5a0dcilg09p992q5413llfac41b6biqf2yd",
+  "commit": "ccfcd6624cfcfa242f18c3d81127e09b34c333a3",
+  "sha256": "1icsbbwar20qv0cpy3qssmbnwwjm07nqn126a0vb3yyv9amh76xl",
   "fetcher": "github",
-  "repo": "liShiZhensPi/baidu-translate",
+  "repo": "LiShiZhensPi/baidu-translate",
   "unstable": {
    "version": [
     20190817,
@@ -7077,15 +7075,15 @@
   "repo": "bdarcus/bibtex-actions",
   "unstable": {
    "version": [
-    20211014,
-    2143
+    20211025,
+    1224
    ],
    "deps": [
     "bibtex-completion",
     "parsebib"
    ],
-   "commit": "b96728a7ccaa578360f7275bb01080c28bebd216",
-   "sha256": "17mif19zax6xhx0qbiwimfq1q3m18rka28nv6c9x5g3l6f0hby4i"
+   "commit": "c170aa4381b093892efe14ffc8da6d726d305088",
+   "sha256": "1qn6h5qfia6wxzy7qnrcxxadjp4wsvbnlmca0sv6f2sxxbphf835"
   },
   "stable": {
    "version": [
@@ -7107,8 +7105,8 @@
   "repo": "tmalsburg/helm-bibtex",
   "unstable": {
    "version": [
-    20210725,
-    1459
+    20211019,
+    1306
    ],
    "deps": [
     "biblio",
@@ -7118,8 +7116,8 @@
     "parsebib",
     "s"
    ],
-   "commit": "bb47f355b0da8518aa3fb516019120c14c8747c9",
-   "sha256": "10y6k1jch43jykd8g8xi10k8wq98x2w2xap64smrhxvgp53y2765"
+   "commit": "aa775340ba691d2322948bfdc6a88158568a1399",
+   "sha256": "1d3mc17ga09m41i06khghlvixr6gsiacifnhdbrfnp0w5592aprk"
   },
   "stable": {
    "version": [
@@ -7939,6 +7937,29 @@
    "sha256": "1h3j7a1y5p90dd1vj4kyngj5xvbr2z4dkzkq74s85bqf61j66yw2"
   }
  },
+ {
+  "ename": "bookmark-view",
+  "commit": "6dfa514cb33a27d778eb4f8cb5c3118050fc41ae",
+  "sha256": "1i9dc9s45l7idsw6zwk2m31p583sfilrwdvpmnhh68yi7k50mv6l",
+  "fetcher": "github",
+  "repo": "minad/bookmark-view",
+  "unstable": {
+   "version": [
+    20211019,
+    511
+   ],
+   "commit": "06e41de8ed7050e70627203c93b6132fec7e88d8",
+   "sha256": "07nvbp3b8bf2n5gaiz0fvr2himg624i80im4pzjx81k5fpb16sl7"
+  },
+  "stable": {
+   "version": [
+    0,
+    2
+   ],
+   "commit": "06e41de8ed7050e70627203c93b6132fec7e88d8",
+   "sha256": "07nvbp3b8bf2n5gaiz0fvr2himg624i80im4pzjx81k5fpb16sl7"
+  }
+ },
  {
   "ename": "bool-flip",
   "commit": "f56377a7c3f4b75206ad9ba570c35dbf752079e9",
@@ -8353,11 +8374,11 @@
   "repo": "topikettunen/brutal-emacs",
   "unstable": {
    "version": [
-    20211014,
+    20211018,
     2212
    ],
-   "commit": "ce00e434baec93bdf846195516f083190edf3662",
-   "sha256": "0ax0qy597xknrqg8bp4sf7ag4nl7pdlgg1zicfis25xbdanyg9ar"
+   "commit": "5ec10f0614978c376df95ed9da05f2227cd7cd62",
+   "sha256": "1gz69g9kz90yriwlyarfd632k19q65sb0r4as25ykq8m67cr5cm9"
   }
  },
  {
@@ -9799,8 +9820,8 @@
     20210707,
     2310
    ],
-   "commit": "cd6587efb64f58dc0e542f08734c875b93e63968",
-   "sha256": "094flwbwvvdr8asx5wgr07gbxz4n3fxb8ywbg13f69c9wagk6rkp"
+   "commit": "a47240bf428b1de2e16eba28cb1eb355f1e00a80",
+   "sha256": "1mz6jf8l8i6m7my0kxpfmsna0wzh5brwiwslb4rbmbp8q1lisbk0"
   },
   "stable": {
    "version": [
@@ -10488,8 +10509,8 @@
     20171115,
     2108
    ],
-   "commit": "ffa981bace8ab7dc1166c335b4b906b3bc0c6d32",
-   "sha256": "0ly2mnxpr27axvr4rxrk9a45jl0frfp190i86azd3sb9fj2klvq7"
+   "commit": "da01eaa8153cd9b5a3da151f23a30c351e9cf7b9",
+   "sha256": "09nkkx9xc2ygn6s8lsa46d2cmh32wybf1b8y62nxc62m4scyz05n"
   },
   "stable": {
    "version": [
@@ -11279,8 +11300,8 @@
   "repo": "clojure-emacs/cider",
   "unstable": {
    "version": [
-    20211013,
-    2024
+    20211021,
+    545
    ],
    "deps": [
     "clojure-mode",
@@ -11291,8 +11312,8 @@
     "sesman",
     "spinner"
    ],
-   "commit": "0a9d0ef429e76ee36c34e116c4633c69cea96c67",
-   "sha256": "06hzm7dpb7gsdrbxn3v3zjdci6qdm6mcnm7f03bgij3qcjg0isky"
+   "commit": "6a17686799b7ef97bc15fa041016421e5c875bfb",
+   "sha256": "1ifq42bdikz9p8038yyrm9k07bg6h7ddsiw8zlrsawbk5vc3xy72"
   },
   "stable": {
    "version": [
@@ -11993,8 +12014,8 @@
   "repo": "clojure-emacs/clj-refactor.el",
   "unstable": {
    "version": [
-    20211005,
-    1722
+    20211025,
+    1151
    ],
    "deps": [
     "cider",
@@ -12007,14 +12028,14 @@
     "seq",
     "yasnippet"
    ],
-   "commit": "9e1f92033449a4abc6218ce31670d89e3e6a4dc5",
-   "sha256": "0nd1hn4qswnhyg5ak175sjsk4y6z6l8xn6j9bcdm2vx7slcghlmc"
+   "commit": "4b7312be8e8e629f9de6e64b0fb809e78a39f832",
+   "sha256": "1jxch7apckzajpnpfk5k79pmyxw0drj87s0f18ajmd4syimnaxra"
   },
   "stable": {
    "version": [
-    2,
-    5,
-    1
+    3,
+    0,
+    0
    ],
    "deps": [
     "cider",
@@ -12027,8 +12048,8 @@
     "seq",
     "yasnippet"
    ],
-   "commit": "b24ce76acefe792975f00147c94b4dd784e65b80",
-   "sha256": "1pyskl9xcqrk6r2zbp5i9402inngqps7wwb4nbdbrgi4di9b8in7"
+   "commit": "b1503962c90f1c88a4f32b8d32cf87c48437c158",
+   "sha256": "0i759k6qm752lmdsxrgp0bh3akl01as8k8q6x1a7cpdh6yddwajs"
   }
  },
  {
@@ -12588,8 +12609,8 @@
     20210104,
     1831
    ],
-   "commit": "c5ae200d94333600117fc93e50c66bdd50994bbc",
-   "sha256": "0pay9ly2vzjb69a1aah1h6jkmixhrkps31i3mgk8frxyanlgjkgd"
+   "commit": "0ce50dd78f68b697e1ab29d52d733b87c5bfb67d",
+   "sha256": "0rifl9lqnkylcv2nqf6qwahicyv34wss9fqmw3xlgkkghk56c5w0"
   },
   "stable": {
    "version": [
@@ -13541,11 +13562,11 @@
   "repo": "company-mode/company-mode",
   "unstable": {
    "version": [
-    20211002,
-    1732
+    20211024,
+    2305
    ],
-   "commit": "4c08ef468678bbf3b3c9e750f6e694eea1aa8423",
-   "sha256": "1p58wsy587nsx2pvhd3nnrmm4pwdnbhmxw6hsbkqwimm4gsn3z90"
+   "commit": "811beeade86669e20da35efed5b00de6a5e305ab",
+   "sha256": "0v5y92c328x3fn2z4hxiwv0qgjp85r4g28wp6b5cph8azfvzgnk9"
   },
   "stable": {
    "version": [
@@ -13715,17 +13736,16 @@
   "repo": "sebastiencs/company-box",
   "unstable": {
    "version": [
-    20210712,
-    843
+    20211020,
+    2007
    ],
    "deps": [
     "company",
     "dash",
-    "dash-functional",
     "frame-local"
    ],
-   "commit": "156f65cfbf690ed84e0e84f90277d665d873ff24",
-   "sha256": "1lafm8kpn0i688gk53711mazksy96c7fmr8qhjmdxpxwdk56jcy2"
+   "commit": "f9cbbc7df8efbb56a8d31a5b422d158660d9109e",
+   "sha256": "01q5jxas8ak7yk3313mmcjmqspckjwv959w8zqvm08r8jgmcl1bv"
   }
  },
  {
@@ -14096,16 +14116,16 @@
   "repo": "jcs-elpa/company-fuzzy",
   "unstable": {
    "version": [
-    20211015,
-    1239
+    20211017,
+    1548
    ],
    "deps": [
     "company",
     "ht",
     "s"
    ],
-   "commit": "493fe05fa81ba680fd44c5d05256a2ae788dabbe",
-   "sha256": "0fysg6fc20z8ymay27g6s1b3jcq0ndfcv5wynwjdfgvv2f5aay6z"
+   "commit": "80c84e3071e1aca9c058c4b5061b72fb9536a697",
+   "sha256": "0bgaikvn0z1j2xh4g3q7rh655kjgfwnbv5v2kmk38kvwn4mgahz7"
   },
   "stable": {
    "version": [
@@ -15771,11 +15791,11 @@
   "repo": "minad/consult",
   "unstable": {
    "version": [
-    20211014,
-    1752
+    20211024,
+    1830
    ],
-   "commit": "3715f7378bf1ea54af3878d118da1222bbf4bfa0",
-   "sha256": "1a3zg2nv2i2lgyvzn7l2y6d65s2jcrsmkz7j92gdv9zgmg4dbw7w"
+   "commit": "ae2761ead41a2e8bae011cee0f57830d6bf423b5",
+   "sha256": "1ff582cpl3w61n3mv5s7cz4mjlzkza5cn83lllp232zd7bnw68h6"
   },
   "stable": {
    "version": [
@@ -15794,15 +15814,15 @@
   "repo": "mohkale/consult-company",
   "unstable": {
    "version": [
-    20211003,
-    1325
+    20211021,
+    1152
    ],
    "deps": [
     "company",
     "consult"
    ],
-   "commit": "914c51c7d983e36869dd27bf21c80a8cac96a41f",
-   "sha256": "1wpq468mqzjq1c9ixks4hqik9yhli2p31x7mfmfqx3lw5rnc74cy"
+   "commit": "ef1c553b4a72b23297b55708bf6f6dd1b27cc68e",
+   "sha256": "1wqs6ryx7vihmcd11x6ankfrhwn6bhvkld2hw390y1bmxq30pw3n"
   }
  },
  {
@@ -15983,6 +16003,25 @@
    "sha256": "04ha4mysxvfz6yzbkgrl1mcwic1lwr1xx6gdy5rl6hn1wwnwam4p"
   }
  },
+ {
+  "ename": "consult-projectile",
+  "commit": "ba7bac7fc95ba11094d3ad64d658be0ec7a16817",
+  "sha256": "03v8srjc8glybfmnfh9nwxz9fkvkrbyji19xvglzl0cy4dwivca9",
+  "fetcher": "gitlab",
+  "repo": "OlMon/consult-projectile",
+  "unstable": {
+   "version": [
+    20211018,
+    1718
+   ],
+   "deps": [
+    "consult",
+    "projectile"
+   ],
+   "commit": "655b328ce3fe51a8ff89d7b0a839bc8dfe9e51c0",
+   "sha256": "1gy6vg5vrd9i0y2sck20fbqrdz0bgcr6647rvnl2nvpv3shzlsbj"
+  }
+ },
  {
   "ename": "consult-recoll",
   "commit": "e570f099cb90817115609b960f4f31ca21545b74",
@@ -16035,8 +16074,8 @@
     "consult",
     "yasnippet"
    ],
-   "commit": "bf6b496e00cecfd6475ebaa374a0c7c407963a8a",
-   "sha256": "0wgighq6r2vn9nxnisx7ci6xrxcpzhn19vaqs5xp2ig2gsm1andp"
+   "commit": "5a053c0867a80832de04ef58a084b231aced78cf",
+   "sha256": "12xdk8z0nzb1in2zgqvlqk8dwqlg3y7jg9c26lgg174qi5h995r5"
   }
  },
  {
@@ -16136,26 +16175,26 @@
   "repo": "liuyinz/emacs-conventional-changelog",
   "unstable": {
    "version": [
-    20211012,
-    1322
+    20211019,
+    1205
    ],
    "deps": [
     "transient"
    ],
-   "commit": "ba6285674d12d1eab6624ebf7a3bae7e72d56f99",
-   "sha256": "13l3h3akismyfgsw1l47df56lx3myr1zjqimhfzcl1jk4qg2579q"
+   "commit": "7087ef60c3301e23b284f5e578a9717b9bb8b740",
+   "sha256": "0p1jlw550fvh0xhvr5b2z39vnbk6q6nbn6sgh1k97ar62pgwcgc3"
   },
   "stable": {
    "version": [
     1,
     2,
-    0
+    1
    ],
    "deps": [
     "transient"
    ],
-   "commit": "ba6285674d12d1eab6624ebf7a3bae7e72d56f99",
-   "sha256": "13l3h3akismyfgsw1l47df56lx3myr1zjqimhfzcl1jk4qg2579q"
+   "commit": "fa0eaa173c3b89be2ecd0db55511e1d896f9a422",
+   "sha256": "01qngmxaw7am5idr1mlb3lb39bgxfc8l802cjksp7k640gpmkk31"
   }
  },
  {
@@ -16336,15 +16375,15 @@
   "repo": "conao3/cort.el",
   "unstable": {
    "version": [
-    20200904,
-    609
+    20211020,
+    18
    ],
    "deps": [
     "ansi",
     "cl-lib"
    ],
-   "commit": "98532580e0425ac96f45f73ef7cebf80cb4101e2",
-   "sha256": "0pwdh0c0ilrp8bx594qw2684q009ls1ras8ha2xavnwxph84jpd2"
+   "commit": "3f64a7b03a4c5b768ec21fd5987acd0d62d16c7b",
+   "sha256": "1bkyx8sd2qqnhmmqbl9wyxk3xhrplq9zprmfpyhf5k0zin3zd31y"
   },
   "stable": {
    "version": [
@@ -16455,6 +16494,24 @@
    "sha256": "0bki658mvlchqf3prkzxz4217a95cxm58c1qmf84yp2n8h6gd0d8"
   }
  },
+ {
+  "ename": "counsel-chrome-bm",
+  "commit": "1aad75e6ee13c7b26a29cf85d7b5666013f4a9a0",
+  "sha256": "00gb1nmvxv47wj5pnc4d7rbggv36ql6g3lb1qdah882lh8hqj7bx",
+  "fetcher": "github",
+  "repo": "BlueBoxWare/counsel-chrome-bm",
+  "unstable": {
+   "version": [
+    20211022,
+    1427
+   ],
+   "deps": [
+    "counsel"
+   ],
+   "commit": "3321bf78231e443cb98520dbb30a6c49e004c6a7",
+   "sha256": "08xqga2qnn6y5zq7r2xd1mcg6zjzaiiaw2damp4djcjd2fsm4zl1"
+  }
+ },
  {
   "ename": "counsel-codesearch",
   "commit": "d3404c3cdfa6654ad80378ab258f0df68a6beeb9",
@@ -17562,8 +17619,8 @@
     20210826,
     421
    ],
-   "commit": "4a5114abe76b1e3859fcfe0f5b35b53f57343d47",
-   "sha256": "0a50llp0n2jcr8zgkx7nn925xhwh3k1iiz67662xplfl5gmww4g1"
+   "commit": "c0c7602368f7b3933584e7790394a4d509bd1c50",
+   "sha256": "1nkaaggdh9bzisq4dx6mi2lbajymq9l6dp83gsphf94xcn3q5g2s"
   },
   "stable": {
    "version": [
@@ -17650,10 +17707,10 @@
  },
  {
   "ename": "css-comb",
-  "commit": "0afc24de7f847feaa128168d0fd8b2110242cca6",
-  "sha256": "1axwrvbc3xl1ixhh72bii3hhbi9d96y6i1my1rpvwqyd6f7wb2cf",
+  "commit": "49660dd6ccca098e9faa766eb54321e5993e4d93",
+  "sha256": "1fck3ggcd36qpk3q3q3jyc00i4igb0d63ijmkjk7ld4z6q91jkc2",
   "fetcher": "github",
-  "repo": "channikhabra/css-comb.el",
+  "repo": "bitspook/css-comb.el",
   "unstable": {
    "version": [
     20160416,
@@ -17808,11 +17865,11 @@
   "repo": "raxod502/ctrlf",
   "unstable": {
    "version": [
-    20210912,
-    1913
+    20211019,
+    244
    ],
-   "commit": "b8a7899faf9d37f1990dfefd9c6b2998c40d7fcc",
-   "sha256": "0y9vqkwf8v6135s4p6y7whqf3dpsj47alby4jq4jhvg28dxbjbhr"
+   "commit": "e915c5920cd3e39f481a6ce024073dd28cc9f743",
+   "sha256": "0asy33mgyjiz7kvpsh09npqigb3x9bk64p8j81czaa3jxw40mnh1"
   },
   "stable": {
    "version": [
@@ -18255,8 +18312,8 @@
     20190111,
     2150
    ],
-   "commit": "c129b15e8ee249a33ca9a5dc82a3defe509ad5c0",
-   "sha256": "0lg75np90niwj2ajqvla8s4dsgg8jr8k5bhgqsry6v6kx549rzvs"
+   "commit": "1461e514c00056eef58c7c18262012b1510ba692",
+   "sha256": "0835zi21kp4xlf21lyzwy64lns0p4pka49z30fpzfwdgbdcmmhmd"
   },
   "stable": {
    "version": [
@@ -18407,11 +18464,11 @@
   "repo": "rails-to-cosmos/danneskjold-theme",
   "unstable": {
    "version": [
-    20210929,
-    1514
+    20211019,
+    1630
    ],
-   "commit": "a9e47c5c6ee241e2061846777333730b26ffa0f0",
-   "sha256": "0m39b91s9j67raridl42y853syx779yjk7c6abnymw7gy9678fvj"
+   "commit": "e74c5960eae3db90bf1b3ea7e71a2406c27554a8",
+   "sha256": "1vpfhiqwhdfa0w4akh6wfam88qkjy73i8yryfaz8a5qbm60nd43h"
   }
  },
  {
@@ -18463,8 +18520,8 @@
   "repo": "emacs-lsp/dap-mode",
   "unstable": {
    "version": [
-    20211013,
-    1936
+    20211020,
+    1757
    ],
    "deps": [
     "bui",
@@ -18476,8 +18533,8 @@
     "posframe",
     "s"
    ],
-   "commit": "1cddcedf9ab57a2c14a5ec50b6907b866920f42e",
-   "sha256": "0g67m40y4giill6sild7d9iaz5dis666wlxpcdl89vyvj2ys8hqd"
+   "commit": "a18f29e3d1a3a945ec5dfc7dea98927ecb022c34",
+   "sha256": "037xly2c3jd33a3gnkrfp7lammrgarl5kknp5zvqs35278xpsdng"
   },
   "stable": {
    "version": [
@@ -18763,11 +18820,11 @@
   "repo": "stanaka/dash-at-point",
   "unstable": {
    "version": [
-    20180710,
-    1356
+    20211023,
+    104
    ],
-   "commit": "4d795a23a8428c421d5107f1b005c9d8e0d1816c",
-   "sha256": "09rxyr22qxc9pdrkg0c4smifh2r797ggz5hg74q8j8jybvixsbls"
+   "commit": "fba1a6f42ea51d05110e12c62bdced664059eb55",
+   "sha256": "0yvr3dzdd3f6njg6in54ab2mddlagaqz8mynccgw5sq1d58w1nvp"
   }
  },
  {
@@ -19011,25 +19068,26 @@
   "repo": "doublep/datetime",
   "unstable": {
    "version": [
-    20210307,
-    2203
+    20211016,
+    1656
    ],
    "deps": [
     "extmap"
    ],
-   "commit": "276f9d4304180301edabc160d5d17f46532489a1",
-   "sha256": "0g6qgp6zvrbiaq6yfzqs3bmnry43xspp3ra3hm17x80b6izdsn90"
+   "commit": "77dc214d9ae853c7206ae95cc92d720445c1eeb4",
+   "sha256": "1qz06p8jdkhs9cfqxiwj4srdlrbjsydwimg58zxhrp679nyv0pf4"
   },
   "stable": {
    "version": [
     0,
-    7
+    7,
+    1
    ],
    "deps": [
     "extmap"
    ],
-   "commit": "276f9d4304180301edabc160d5d17f46532489a1",
-   "sha256": "0g6qgp6zvrbiaq6yfzqs3bmnry43xspp3ra3hm17x80b6izdsn90"
+   "commit": "666569908c76ab83de1512b85f22409f78148479",
+   "sha256": "108zfj5hz9irgksgg48xdvvaa635m6nzclx7xaymylfcvlycskpl"
   }
  },
  {
@@ -21128,11 +21186,11 @@
   "repo": "crocket/dired-single",
   "unstable": {
    "version": [
-    20200824,
-    708
+    20211017,
+    1240
    ],
-   "commit": "98c2102429fcac6fbfdba9198c126eb1b3dcc4e5",
-   "sha256": "1adh8sr7g2xc6b7is1cz48v109iavr2krkp5nd23bkgnjsjjkxlm"
+   "commit": "f760aa94ea3f87845dd2325287d05447322a60bc",
+   "sha256": "1l7gh1pi24f6dllzpw72r5hd0iafgrhp4hzn29s35054xhhkkvqp"
   },
   "stable": {
    "version": [
@@ -22096,8 +22154,8 @@
   "repo": "Silex/docker.el",
   "unstable": {
    "version": [
-    20211011,
-    824
+    20211017,
+    1058
    ],
    "deps": [
     "dash",
@@ -22107,8 +22165,8 @@
     "tablist",
     "transient"
    ],
-   "commit": "9d845e1eaed663ccc811c0a9ede3b3c61859e9e4",
-   "sha256": "01rnsyqrxvyc3kbfa4nmvxqxw261sc9b6jhqsnx14s3qfhy9w51l"
+   "commit": "3382dbb8bd8f4f80291faeae6abbb48e673fcc04",
+   "sha256": "0iggpym4p5x600d3afqza125s9sifjjy9n6cc6kjw8kdr7h4m827"
   },
   "stable": {
    "version": [
@@ -22241,11 +22299,11 @@
   "repo": "spotify/dockerfile-mode",
   "unstable": {
    "version": [
-    20210828,
-    1805
+    20211016,
+    1545
    ],
-   "commit": "83bc055f5bcafabd3a10655a193fe8fe8b886867",
-   "sha256": "03w5j4hm39m2cjm5s70vl5q8znscafwnk3kgwlmj62y8i6p0hhdr"
+   "commit": "5db94549ce8b000ae35adf511c820ad228178052",
+   "sha256": "1qldv6zcayj8sqjdl16g9rwxa0dzyja2r5d6v7kch9559vif1nyb"
   },
   "stable": {
    "version": [
@@ -22332,11 +22390,11 @@
   "repo": "progfolio/doct",
   "unstable": {
    "version": [
-    20211014,
-    244
+    20211018,
+    1902
    ],
-   "commit": "6e20848a2786e8e9a5fecf27b6f29a7954635ff7",
-   "sha256": "1wdk4m117x9vidin1n5kr8a33znf08r4j096pnqhwm5axq5s3ciz"
+   "commit": "c1919a4297e5479d3a22ded90095245317b29935",
+   "sha256": "0vzkva3nn8fbk0xhyyns5vfr3irgy8hbn1wcxwpi3ygchrflckia"
   }
  },
  {
@@ -22469,16 +22527,16 @@
   "repo": "seagle0128/doom-modeline",
   "unstable": {
    "version": [
-    20211013,
-    644
+    20211024,
+    1720
    ],
    "deps": [
     "all-the-icons",
     "dash",
     "shrink-path"
    ],
-   "commit": "56876e64d92fa1aa2d569831a126e1a26ce06849",
-   "sha256": "1vpqa95ibw5srisrypfnmf3rkkspiq7crk72yf3sghpcancl7b50"
+   "commit": "25e81e77cd7481de4c666d4070ae038e4970c767",
+   "sha256": "1xrhfrnpzj3c3vrqzw8wsrbpgnvl849ad4fzpqid1vvzl6xzq2ww"
   },
   "stable": {
    "version": [
@@ -23133,16 +23191,16 @@
   "repo": "jacktasia/dumb-jump",
   "unstable": {
    "version": [
-    20211006,
-    1631
+    20211018,
+    1545
    ],
    "deps": [
     "dash",
     "popup",
     "s"
    ],
-   "commit": "f3176fbf9c11b94cf05bd8279399d9536115ff3c",
-   "sha256": "18d2ll5wlll6pm909hiw8w9ijdbrjvy86q6ljzx8yyrjphgn0y1y"
+   "commit": "dbb915441a2b66f2fbb954ff5de2723c5a4771d4",
+   "sha256": "0gbxhl50j6m6c0kq2v3ph9b3mdrmjdslxiy6lhms4l01zyrg621g"
   },
   "stable": {
    "version": [
@@ -23185,8 +23243,8 @@
     20210909,
     1010
    ],
-   "commit": "87a2d25e56caf65600e9d3f647bcb4999556ecb4",
-   "sha256": "0g7vwfcbv88kbsxz7qzwj7wdxf88ir22wwlglxryaf5249fzzln5"
+   "commit": "530621843764e7a5a4630144102374e8d16b2ff6",
+   "sha256": "1d9g6g682f4hgybsq29qmxihg8ynkzchvgvfl8ss0rqxs8r7j4bj"
   },
   "stable": {
    "version": [
@@ -23772,16 +23830,16 @@
   "repo": "masasam/emacs-easy-hugo",
   "unstable": {
    "version": [
-    20211001,
-    1239
+    20211017,
+    1248
    ],
    "deps": [
     "popup",
     "request",
     "transient"
    ],
-   "commit": "751fdb95d0fb239b3204b6e4cde78006a5b95ec7",
-   "sha256": "0xv9kfjb734igfyv7fbqxsnhnbd0hb0hsf477jymzg8hvzlqbqb0"
+   "commit": "baead14d7f2fa86e108269932a94bf376de9c2e5",
+   "sha256": "1d61wkambq4dr65bv8ldyqzkicgspw4yiyb52x6ngka6gj8cs27h"
   },
   "stable": {
    "version": [
@@ -23951,14 +24009,14 @@
   "repo": "joostkremers/ebib",
   "unstable": {
    "version": [
-    20211014,
-    1059
+    20211021,
+    2257
    ],
    "deps": [
     "parsebib"
    ],
-   "commit": "b829aac34b90471cb53960ac0c0186603d032946",
-   "sha256": "0fp2nbr3zrq62mj83qwfh7x358mpkicphh9ha0yq64pd6a4l0ivd"
+   "commit": "c11ffdff2377620a4c0567ac6272dbc2b29672d9",
+   "sha256": "080r21khhxk9823vpbmig5q2n2ch3pn2bc54470bc2pzlp7fbbpd"
   },
   "stable": {
    "version": [
@@ -24660,11 +24718,11 @@
   "repo": "suntsov/efar",
   "unstable": {
    "version": [
-    20211014,
-    728
+    20211019,
+    1512
    ],
-   "commit": "1823b9301f552a6944a42f49a0a136a2861ffb88",
-   "sha256": "0fvdybwda6p09frlij7imqljmnlpa16p03wv45f6w1gsi4akqzy8"
+   "commit": "ff82fa01dd350d662cdef1fbf3db57425abc3649",
+   "sha256": "0zavb6xwdnysbbfs6k0cs9xdqaw87kmp97wrdsf1d8k5xam6l36v"
   },
   "stable": {
    "version": [
@@ -24860,16 +24918,16 @@
   "repo": "fsharp/emacs-fsharp-mode",
   "unstable": {
    "version": [
-    20210330,
-    1442
+    20211020,
+    1758
    ],
    "deps": [
     "eglot",
     "fsharp-mode",
     "jsonrpc"
    ],
-   "commit": "882d70dde3c066947b0acc51c72ff2f3a903f100",
-   "sha256": "08kpjxqvlpid48dhkl6d1nr76kj7l9f1a3sgrkc5ha52k26m5nkn"
+   "commit": "3d3b977b0fc36dbde0e2a66adf6f93b829e4fce4",
+   "sha256": "07nn95a2mv2f8llhq9xaxiy5lr2b6j5mjy5bgq2c7idkhrkdqdnp"
   },
   "stable": {
    "version": [
@@ -24945,11 +25003,11 @@
   "url": "https://forge.chapril.org/hjuvi/eide.git",
   "unstable": {
    "version": [
-    20210818,
-    2149
+    20211023,
+    2001
    ],
-   "commit": "a547b8f46ed905f456ac37f4693279532cc1d886",
-   "sha256": "0xk7i9da9qglz924hfw14hk4l3lxjqrmlyv9i4ai610a06pnq7rk"
+   "commit": "83ed534e78f5b9f4b32c0c8b3d636174afbdd5dd",
+   "sha256": "1i0prbvzz2m0596gxws6fj8wf7nrwqpnhcxqg0542ij0mk9j81xm"
   },
   "stable": {
    "version": [
@@ -25495,20 +25553,20 @@
   "repo": "doublep/eldev",
   "unstable": {
    "version": [
-    20210711,
-    1204
+    20211024,
+    1829
    ],
-   "commit": "b7b5c6d7a9cf9f3fcbe57d4c2f91471b1139cc9f",
-   "sha256": "0gfwfbya50fz8lv6aa83s35w41f93lrhgcd9qj7c9pf2yya4fvcy"
+   "commit": "f42b01907ff9f40bcc2cfe04808ad9477314f83c",
+   "sha256": "1rsld1hi19vx7r60i8rr2ih1bvsq5bck0fk5jr8yfxa4afgn0xlv"
   },
   "stable": {
    "version": [
     0,
     9,
-    2
+    3
    ],
-   "commit": "2b6513ac12bfc73dd954effc68734bc84607b31c",
-   "sha256": "1agg69ji032k9a1r23cdcgb0ihmcxxlbjgsqx647igv3mw7r6ff0"
+   "commit": "95fedcc075afba7306341e55122b8aa6108d412e",
+   "sha256": "0qmyx74hikkirv31x65gybr9n7ignxlyx61xkz5qmjk8pgdmkn3r"
   }
  },
  {
@@ -25622,6 +25680,21 @@
    "sha256": "1l49fqd4wh9bkdpb4mk5a1cbl5i3iwc3q690viakhpb4840jmlry"
   }
  },
+ {
+  "ename": "eldoc-toml",
+  "commit": "be501e88e9611b5f3f149de73104a8193f775e8f",
+  "sha256": "0ifpfjsdh9wcgymw9b62gr9vx0a4mvpf015mn00ds16413xcd73l",
+  "fetcher": "github",
+  "repo": "it-is-wednesday/eldoc-toml",
+  "unstable": {
+   "version": [
+    20211024,
+    2247
+   ],
+   "commit": "60f1de70942e163034ef093c61f50f29820c3c04",
+   "sha256": "1qkcin1b6b41m69gmhj5q4g2lnzfh2w237f87s5zfpkid0mzw7k9"
+  }
+ },
  {
   "ename": "electric-case",
   "commit": "855ea20024b606314f8590129259747cac0bcc97",
@@ -25691,11 +25764,11 @@
   "repo": "xwl/electric-spacing",
   "unstable": {
    "version": [
-    20210625,
-    1722
+    20211025,
+    1016
    ],
-   "commit": "1be87078a689d967cb2d6654659fb49427926d62",
-   "sha256": "06iws70cc58xs79wlv9wgqk6vk9grvv1jhcngjjwg0pdn080rksz"
+   "commit": "859f4ab05eff9b00b3fd460b69010a03e010130e",
+   "sha256": "1s10sn14386dgjxkb7y6mlf5amcb5pq5p3akr0xjdh0dkdwy3db0"
   }
  },
  {
@@ -26192,15 +26265,15 @@
   "repo": "gonewest818/elisp-lint",
   "unstable": {
    "version": [
-    20200324,
-    2217
+    20211018,
+    212
    ],
    "deps": [
     "dash",
     "package-lint"
    ],
-   "commit": "a4de033c260389c0d483f93e715fd3395c6e4145",
-   "sha256": "167b1yfagssqz3p481w7ghi12hsyi5wjv01a85yjc8qihjhar02l"
+   "commit": "a5ae046c35a898a88eff05137fe9e5159ae610d8",
+   "sha256": "0vzgqjsx8crikr13r87vczjr47sh2xm3hckqc10s6b26hc2jbxrv"
   },
   "stable": {
    "version": [
@@ -26742,8 +26815,8 @@
     "s",
     "yasnippet"
    ],
-   "commit": "4248dccef31e260813d93cafd083bfcd71efc92a",
-   "sha256": "16pkbg1fwsn0haz2x0ky9pmpgxj9syszsm5g58jra5r0dhyv99vz"
+   "commit": "8d0de310d41ebf06b22321a8534546447456870c",
+   "sha256": "0hg6yk0wkfh2rwcc4h0bb6m2p3dg62ja22mjpa94khq52lv1piwf"
   },
   "stable": {
    "version": [
@@ -27400,19 +27473,19 @@
   "repo": "oantolin/embark",
   "unstable": {
    "version": [
-    20211013,
-    119
+    20211022,
+    4
    ],
-   "commit": "010b7356af782a3723fcfbbfc943bc8082c54c27",
-   "sha256": "0ag3s7qyihh0231y7zmv33yafpb8ly01djxgpvdr0vhsflp0c7v6"
+   "commit": "560af655922582f3f20a46fb1969915ee34028a4",
+   "sha256": "0nzygmj6j7f3fw2acifb25lcxswx704fgxlsvl6ya1z6kkamfcx4"
   },
   "stable": {
    "version": [
     0,
-    10
+    12
    ],
-   "commit": "47daded610b245caf01a97d74c940aff91fe14e2",
-   "sha256": "063hc0hganws11vjdk3ic0mxm9i0vpw6s7hzbgxvja0gjkdxjldz"
+   "commit": "0bd49785a6aa4225e2d2ebcde559c1e2ee006a9f",
+   "sha256": "16z7g6ynj4d64wsg49skhwypn5j6awlpsawbz61djsmpzlzjnv36"
   }
  },
  {
@@ -27430,20 +27503,20 @@
     "consult",
     "embark"
    ],
-   "commit": "010b7356af782a3723fcfbbfc943bc8082c54c27",
-   "sha256": "0ag3s7qyihh0231y7zmv33yafpb8ly01djxgpvdr0vhsflp0c7v6"
+   "commit": "560af655922582f3f20a46fb1969915ee34028a4",
+   "sha256": "0nzygmj6j7f3fw2acifb25lcxswx704fgxlsvl6ya1z6kkamfcx4"
   },
   "stable": {
    "version": [
     0,
-    10
+    12
    ],
    "deps": [
     "consult",
     "embark"
    ],
-   "commit": "47daded610b245caf01a97d74c940aff91fe14e2",
-   "sha256": "063hc0hganws11vjdk3ic0mxm9i0vpw6s7hzbgxvja0gjkdxjldz"
+   "commit": "0bd49785a6aa4225e2d2ebcde559c1e2ee006a9f",
+   "sha256": "16z7g6ynj4d64wsg49skhwypn5j6awlpsawbz61djsmpzlzjnv36"
   }
  },
  {
@@ -27598,16 +27671,16 @@
   "url": "https://git.savannah.gnu.org/git/emms.git",
   "unstable": {
    "version": [
-    20211013,
-    1353
+    20211019,
+    2004
    ],
    "deps": [
     "cl-lib",
     "nadvice",
     "seq"
    ],
-   "commit": "f0da8453ae94aec630ad5b3395d6bc882ef0ae57",
-   "sha256": "098lx63narp2drx0bq6bni20z0mi6nwr80cb4gc358ry7zy4m9rn"
+   "commit": "0657a1facdf39464a0049e2abaec850da5057854",
+   "sha256": "0cfacz95430xq3zsk7dz1463yc7xk2gqj5byj3537jp4vyhr947g"
   },
   "stable": {
    "version": [
@@ -27786,14 +27859,14 @@
   "repo": "alezost/emms-state.el",
   "unstable": {
    "version": [
-    20160504,
-    805
+    20211023,
+    1942
    ],
    "deps": [
     "emms"
    ],
-   "commit": "77930300222333b71eafd495cc1fee3a3585eb23",
-   "sha256": "1kipxa9ax8zi9qqk19mknpg7nnlzgr734kh9bnklydipwnsy00pi"
+   "commit": "cdb3ee85369758727b3c082e4ade1ae2b559b334",
+   "sha256": "1gwn47nl003kwfaif3vh84p7rxfc3lilb6a3kk2hcczc5j65i13d"
   },
   "stable": {
    "version": [
@@ -28349,14 +28422,14 @@
   "repo": "emacscollective/epkg",
   "unstable": {
    "version": [
-    20210930,
-    1703
+    20211017,
+    2000
    ],
    "deps": [
     "closql"
    ],
-   "commit": "a8e2b7e7a8123c32f14b13af5cf2ab1d1d1ec764",
-   "sha256": "0mw0z88ycdl42pr4y5ix6pb402l26fs0h2npyv0grr42k78xba8h"
+   "commit": "d8a26b55c2e2dc3edb0e8da7ea6ea4f9024564d5",
+   "sha256": "1fz2k04iaz6r6jp4jw81gszqxz11x7v3nvm690scbgyim5big66s"
   },
   "stable": {
    "version": [
@@ -28468,10 +28541,10 @@
  },
  {
   "ename": "eprime-mode",
-  "commit": "37b4f3dce033fa18d23202ca4c36bc85754d547d",
-  "sha256": "0vswjcs24f3mdyw6ai7p21ab8pdn327lr2d6css0a5nrg539cn2g",
+  "commit": "41405ce2b327350415db3c4f13266856909d0cf9",
+  "sha256": "0vhp6ccsxjxnka4gsicnf71d7qy9wsxh2adnvhxk2v4p99ifygsl",
   "fetcher": "github",
-  "repo": "AndrewHynes/eprime-mode",
+  "repo": "VioletHynes/eprime-mode",
   "unstable": {
    "version": [
     20140513,
@@ -28949,14 +29022,14 @@
   "repo": "ergoemacs/ergoemacs-mode",
   "unstable": {
    "version": [
-    20211012,
-    142
+    20211022,
+    2302
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "3f961db491f572b7f0637e09fd113c43a1061617",
-   "sha256": "1519y2q6mqvjncd8axdimajb12z7xmzmgxr8c021iq8s2ikf65bs"
+   "commit": "5692fc1f1e8d7f81706bf9d9df9ce371deb9486b",
+   "sha256": "0ac3i547r8kg9hb2xb0khmgnsvnz79lag4mk5ia608zhiyfzpqs6"
   },
   "stable": {
    "version": [
@@ -29003,8 +29076,8 @@
     20200914,
     644
    ],
-   "commit": "d281edeac893db140ab2a0ec9f42a4c1dd2efecb",
-   "sha256": "089z3mgpgsb7gx6v7ysmvi8nc2fzbhd72av1yh2m4lc1alxw711a"
+   "commit": "bea11a04df5f82b2b8782bcad5bf2af2a6b88b65",
+   "sha256": "043pl1cdyy8yfmw50kqwf7xn0alcm98zzms962v7jdgbhbq07882"
   },
   "stable": {
    "version": [
@@ -29027,8 +29100,8 @@
     20210315,
     1640
    ],
-   "commit": "e782c0305e2fcdff0b9ea9c2b365878e602df04a",
-   "sha256": "1vfy86wsv8mx1w7lawxp7h7lc7iyqn9jsddi8006f8ccqsndbbzc"
+   "commit": "1d768922b984287892afb1d950ec83a3031c5f7d",
+   "sha256": "039v8iqx3pyvrc66lmvvdpf8w2s975hm4s1w6j0bm6h5ca9aqr0q"
   },
   "stable": {
    "version": [
@@ -29609,8 +29682,8 @@
     20210429,
     413
    ],
-   "commit": "32d2568ebeb42553a30dda77e03c0e2ec8854199",
-   "sha256": "0my99472i5zdlhcv95jhfv58ph28gaw159p2llp4wv13acryin56"
+   "commit": "8e3a685fc6d97af79e1046e5b24385786d8e92f6",
+   "sha256": "15m084kk3ikw85pw9dg5xwc1abbv51a2f0k421vks0bhi37ba1wd"
   },
   "stable": {
    "version": [
@@ -29663,6 +29736,24 @@
    "sha256": "05mfwp8zira7p2ip1rmqa08arlbkv7w1mbx7s5saj655scg7jaq3"
   }
  },
+ {
+  "ename": "eshell-vterm",
+  "commit": "1370431919f47a6ca7d3645a4feffea1171a28e6",
+  "sha256": "08ai9nl219zavdl8blx49jiqbqgdmsihfi6qsb348lihrrbvr0wz",
+  "fetcher": "github",
+  "repo": "iostapyshyn/eshell-vterm",
+  "unstable": {
+   "version": [
+    20211024,
+    1443
+   ],
+   "deps": [
+    "vterm"
+   ],
+   "commit": "a33073e9e8a56632c76cdd227574107185ae2cf7",
+   "sha256": "18m04xzrqlhrbpb3w3jqwrihvq1i9vx9301sn9h9qrxby7m3pxcp"
+  }
+ },
  {
   "ename": "eshell-z",
   "commit": "8079cecaa59ad2ef22812960838123effc46a9b3",
@@ -30484,15 +30575,15 @@
   "repo": "emacs-evil/evil",
   "unstable": {
    "version": [
-    20211011,
-    2205
+    20211021,
+    2104
    ],
    "deps": [
     "cl-lib",
     "goto-chg"
    ],
-   "commit": "44f75e93c6db89de882a0eb1d8bcc7c4ebb8e94e",
-   "sha256": "12r45djpmdhf4ygc9wdxj1jmxwcag300a8skfhkpiqimapnm8k5k"
+   "commit": "17c635f6e1f538bf4b2c3c276ddd9d4d165a52fb",
+   "sha256": "1yd7kmhk0v235h4nlynfs29ljx7ca6i7s7h8wj5krk5b8sv51x27"
   },
   "stable": {
    "version": [
@@ -30636,15 +30727,15 @@
   "repo": "wbolster/emacs-evil-colemak-basics",
   "unstable": {
    "version": [
-    20211011,
-    1752
+    20211022,
+    1248
    ],
    "deps": [
     "evil",
     "evil-snipe"
    ],
-   "commit": "05c023740f3d95805533081894bfd87f06401af5",
-   "sha256": "1fnzrwr53h18wp4wkb834j39xg8bv7yqcmilb41bc81npfmi2mn1"
+   "commit": "f9fbb49c48b3347d97fd2e19d7499bfee0ac5ad9",
+   "sha256": "0w40qfwjjmvzkxi8p09s9g266ggvxcw7jhg7j70fz24hq6plmc2r"
   },
   "stable": {
    "version": [
@@ -30686,15 +30777,15 @@
   "repo": "emacs-evil/evil-collection",
   "unstable": {
    "version": [
-    20211007,
-    1722
+    20211024,
+    1417
    ],
    "deps": [
     "annalist",
     "evil"
    ],
-   "commit": "6709c1ec4118c8721df43ea6708ae45ebbc01fd3",
-   "sha256": "1wcjrqvirymwfn0f5sv8axw7ycfjff3h0x5f1cadakbpa96jrc9g"
+   "commit": "1d296af2ec45e98b93048148d5468b05385b1ff6",
+   "sha256": "1c2xv3486dcrlv2vnl901f9vs3d3krzxpmfnw2h3598fdkv1z60f"
   },
   "stable": {
    "version": [
@@ -31353,16 +31444,16 @@
   "repo": "hlissner/evil-multiedit",
   "unstable": {
    "version": [
-    20200229,
-    528
+    20211023,
+    1906
    ],
    "deps": [
     "cl-lib",
     "evil",
     "iedit"
    ],
-   "commit": "9f271e0e6048297692f80ed6c5ae8994ac523abc",
-   "sha256": "03imayy9afv084yl6g4kg6qis3mikllpbbizd2fya7njbsnpbpq1"
+   "commit": "50179bfb269b35d248a77105f7feb7bbc87fd302",
+   "sha256": "113q1j90rdnqiwca1d2jkmksh8bm1cf8klj6pm2gimida8s9vfmb"
   },
   "stable": {
    "version": [
@@ -32012,8 +32103,8 @@
    "deps": [
     "evil"
    ],
-   "commit": "44f75e93c6db89de882a0eb1d8bcc7c4ebb8e94e",
-   "sha256": "12r45djpmdhf4ygc9wdxj1jmxwcag300a8skfhkpiqimapnm8k5k"
+   "commit": "17c635f6e1f538bf4b2c3c276ddd9d4d165a52fb",
+   "sha256": "1yd7kmhk0v235h4nlynfs29ljx7ca6i7s7h8wj5krk5b8sv51x27"
   },
   "stable": {
    "version": [
@@ -32204,15 +32295,15 @@
   "repo": "meain/evil-textobj-tree-sitter",
   "unstable": {
    "version": [
-    20211008,
-    1630
+    20211022,
+    1336
    ],
    "deps": [
     "evil",
     "tree-sitter"
    ],
-   "commit": "ebde473af5a484959cda97483453d855c7bab89b",
-   "sha256": "1x30il32l57pmqiqj872z83w1v7g87scsaaspn05i4wd8x7y30qp"
+   "commit": "a573121b2a053b8a3682a2e1ab86bee0337da2e7",
+   "sha256": "000dkma3cj38als7pyv4c4338bs1l6m4rfdmh6afi09r9m78vnan"
   }
  },
  {
@@ -32700,10 +32791,10 @@
  },
  {
   "ename": "exotica-theme",
-  "commit": "2788fa27ba5b3bddc98c28fed6243d1f34e8caa8",
-  "sha256": "0inglwhia3l9cl7k7d6gwir1za3wz861gknj4pb6n76x5p0zap0f",
+  "commit": "744e4cf9105c9eaafe2b49ca1f8d7d6b9c5be4a6",
+  "sha256": "0gkidf8jcv3j3cqhjkjcxg6hv0m8kspycffn9dvjxqn912n6ljks",
   "fetcher": "github",
-  "repo": "1bharat/exotica-theme",
+  "repo": "zenobharat/exotica-theme",
   "unstable": {
    "version": [
     20180212,
@@ -32858,20 +32949,20 @@
   "repo": "doublep/extmap",
   "unstable": {
    "version": [
-    20200617,
-    1905
+    20211023,
+    1904
    ],
-   "commit": "2a6373d4fad1a5ac95272cabb6f5e4af89233d67",
-   "sha256": "0n0hz93x7mbf95mf8vvc6cam7qbzwj4kskbbws07km2av7jsi166"
+   "commit": "5875a4ab27831eb81af6246b12a174c765d52a78",
+   "sha256": "00415w4l9wfpw9v0a35dm1av2w1m6s36yr9f9286jg844x6l375f"
   },
   "stable": {
    "version": [
     1,
-    1,
+    2,
     1
    ],
-   "commit": "341e3e16e217da5a006c0859cb3a59cbc40cfb84",
-   "sha256": "09kia3mr4si8kn46kyiza9nl669b22vmgc70ng3mqz742lph5siw"
+   "commit": "5875a4ab27831eb81af6246b12a174c765d52a78",
+   "sha256": "00415w4l9wfpw9v0a35dm1av2w1m6s36yr9f9286jg844x6l375f"
   }
  },
  {
@@ -33454,14 +33545,14 @@
   "repo": "condy0919/fanyi.el",
   "unstable": {
    "version": [
-    20211015,
-    1502
+    20211020,
+    653
    ],
    "deps": [
     "s"
    ],
-   "commit": "d6913c8a8dff0711d3e3dc42ba1b63fb0a39ece5",
-   "sha256": "1pk7mfmfzxi1saaq2g76bgps9w4gcdbj1ck74hkhiv5a166w3fi8"
+   "commit": "b76b60564929137d3cb0bf61ae5818381a36f467",
+   "sha256": "151mih9zp0ndh8jzzz43vqh7zqwdc8c6gn3ni3hb77rgqj11gvg9"
   }
  },
  {
@@ -33801,11 +33892,11 @@
   "repo": "technomancy/fennel-mode",
   "unstable": {
    "version": [
-    20210926,
-    753
+    20211021,
+    1908
    ],
-   "commit": "81a3be351ce35d57c648d7b1cf83fbf70600cfba",
-   "sha256": "0hfid4zi7c9hjszv8awmapvac5g2z4cwyvr34iaa7kmjyqljlw8r"
+   "commit": "8c0b2904a9d1bb93552eb4dbc83539bd1f0300ae",
+   "sha256": "1bhypfb21in3zmc8vpiami4lp381lw591dbmaisgml2glvcbsa62"
   },
   "stable": {
    "version": [
@@ -34895,28 +34986,28 @@
   "repo": "Floobits/floobits-emacs",
   "unstable": {
    "version": [
-    20180801,
-    524
+    20211018,
+    550
    ],
    "deps": [
     "highlight",
     "json"
    ],
-   "commit": "489b294a7f30ecd2af2edc0823dead8102f27af6",
-   "sha256": "1pw88qn6s8ln626c8mgxgpfax39h7ww4m930dp7gg4aklxjbspkn"
+   "commit": "93b3317fb6c842efe165e54c8a32bf51d436837d",
+   "sha256": "1fxjba956ikhnsgzvavgg96ryz8q6h55az7cnkgcy58q7b0jk1j2"
   },
   "stable": {
    "version": [
     1,
     9,
-    3
+    4
    ],
    "deps": [
     "highlight",
     "json"
    ],
-   "commit": "489b294a7f30ecd2af2edc0823dead8102f27af6",
-   "sha256": "1pw88qn6s8ln626c8mgxgpfax39h7ww4m930dp7gg4aklxjbspkn"
+   "commit": "93b3317fb6c842efe165e54c8a32bf51d436837d",
+   "sha256": "1fxjba956ikhnsgzvavgg96ryz8q6h55az7cnkgcy58q7b0jk1j2"
   }
  },
  {
@@ -36531,8 +36622,8 @@
     "flycheck",
     "keg"
    ],
-   "commit": "3436d0634080f6bcbcde68dc804e6128f632a4f8",
-   "sha256": "1afa33hga4c00p086q15cahjmd2hhmnmiqa55qpadx3nvyy2rqhi"
+   "commit": "41a5432e58a74eb830801b21047e5e2f77dcf757",
+   "sha256": "0jn57vfabyw1b67b5l8ziay65df9jllngwhv8a64ybpmqpryg4k4"
   }
  },
  {
@@ -36937,8 +37028,8 @@
    "deps": [
     "flycheck"
    ],
-   "commit": "3aa3035c637eb0476f05bd0fbc66c058aa67ffb7",
-   "sha256": "1jdlsqla1ydh631wzx0pr8dy0sad6411m4dz5iwjj6552bhzx4v3"
+   "commit": "3c5cfa5b790bb7f0a8da7f3caee8e4782b67f8ac",
+   "sha256": "0p95h0j9v3qq4yihynp9g62rcx77p54v0q1ddwhafzzkshqqcs7f"
   }
  },
  {
@@ -38297,11 +38388,11 @@
   "repo": "turbo-cafe/flymake-kondor",
   "unstable": {
    "version": [
-    20210814,
-    1303
+    20211023,
+    739
    ],
-   "commit": "0058ef5167142a521825e824aced6229e4898ae9",
-   "sha256": "09f2xn309gyn0nrsf9hcpwprjyliiqlli3ll406gibgs5nh88hds"
+   "commit": "470228acfaed703198bbb04198461ef9a44821b0",
+   "sha256": "0jdff6wmkw3v19nidyiiw87wl90kxg7r7j85bq1cg9l5pppxnhfy"
   },
   "stable": {
    "version": [
@@ -38873,8 +38964,8 @@
     20210724,
     1042
    ],
-   "commit": "00357953a736e21d0a1c8d76f5605820990544fe",
-   "sha256": "1jf1jd0y6pn61czgsb9bccj3zxwjyglv0cgvyjjkadk1biaz0chj"
+   "commit": "0bb9ea9969669acce7e9eb1e2c2da6c1dd91a23c",
+   "sha256": "0jyn2vwkpc1jh7p5z6nbhd4pz80g3ycgi54r9zd7g6r27jlsrbd6"
   },
   "stable": {
    "version": [
@@ -38901,8 +38992,8 @@
     "avy-menu",
     "flyspell-correct"
    ],
-   "commit": "00357953a736e21d0a1c8d76f5605820990544fe",
-   "sha256": "1jf1jd0y6pn61czgsb9bccj3zxwjyglv0cgvyjjkadk1biaz0chj"
+   "commit": "0bb9ea9969669acce7e9eb1e2c2da6c1dd91a23c",
+   "sha256": "0jyn2vwkpc1jh7p5z6nbhd4pz80g3ycgi54r9zd7g6r27jlsrbd6"
   },
   "stable": {
    "version": [
@@ -38933,8 +39024,8 @@
     "flyspell-correct",
     "helm"
    ],
-   "commit": "00357953a736e21d0a1c8d76f5605820990544fe",
-   "sha256": "1jf1jd0y6pn61czgsb9bccj3zxwjyglv0cgvyjjkadk1biaz0chj"
+   "commit": "0bb9ea9969669acce7e9eb1e2c2da6c1dd91a23c",
+   "sha256": "0jyn2vwkpc1jh7p5z6nbhd4pz80g3ycgi54r9zd7g6r27jlsrbd6"
   },
   "stable": {
    "version": [
@@ -38965,8 +39056,8 @@
     "flyspell-correct",
     "ivy"
    ],
-   "commit": "00357953a736e21d0a1c8d76f5605820990544fe",
-   "sha256": "1jf1jd0y6pn61czgsb9bccj3zxwjyglv0cgvyjjkadk1biaz0chj"
+   "commit": "0bb9ea9969669acce7e9eb1e2c2da6c1dd91a23c",
+   "sha256": "0jyn2vwkpc1jh7p5z6nbhd4pz80g3ycgi54r9zd7g6r27jlsrbd6"
   },
   "stable": {
    "version": [
@@ -38997,8 +39088,8 @@
     "flyspell-correct",
     "popup"
    ],
-   "commit": "00357953a736e21d0a1c8d76f5605820990544fe",
-   "sha256": "1jf1jd0y6pn61czgsb9bccj3zxwjyglv0cgvyjjkadk1biaz0chj"
+   "commit": "0bb9ea9969669acce7e9eb1e2c2da6c1dd91a23c",
+   "sha256": "0jyn2vwkpc1jh7p5z6nbhd4pz80g3ycgi54r9zd7g6r27jlsrbd6"
   },
   "stable": {
    "version": [
@@ -39470,8 +39561,8 @@
   "repo": "magit/forge",
   "unstable": {
    "version": [
-    20211014,
-    1707
+    20211020,
+    1748
    ],
    "deps": [
     "closql",
@@ -39484,8 +39575,8 @@
     "transient",
     "yaml"
    ],
-   "commit": "cdf34e7586a2d4edde7a6da38752741080b68233",
-   "sha256": "15zm5azgl8gyd91i40a00ih4s2iwg1r8007n2gcfnmi6m4b7s0ak"
+   "commit": "72b29bd7bc4172705b55bdd2a5070202ec154069",
+   "sha256": "054flhapx770f9fg9l0ipbgmdwzxwprkz74v571cn67prrp7j35j"
   },
   "stable": {
    "version": [
@@ -39540,15 +39631,15 @@
   "repo": "lassik/emacs-format-all-the-code",
   "unstable": {
    "version": [
-    20211011,
-    1029
+    20211017,
+    1857
    ],
    "deps": [
     "inheritenv",
     "language-id"
    ],
-   "commit": "88e095ab6f8eee9537ffad23f068ebbdee3cea31",
-   "sha256": "1z1sar005454b8lnfwmnnncpsdli13g4b1f2hvwl8c5w4z30n4g9"
+   "commit": "4851bab1659d519b4eaf8a16bfb76a4242d4dde2",
+   "sha256": "02363agwy1mn30q0z4p2ilf2ahb4ry13jv1cfwy318w1d6wgg6b2"
   },
   "stable": {
    "version": [
@@ -39685,14 +39776,14 @@
   "repo": "rnkn/fountain-mode",
   "unstable": {
    "version": [
-    20211015,
-    607
+    20211017,
+    1118
    ],
    "deps": [
     "seq"
    ],
-   "commit": "f370f8f2e57805b94ab61ea6997ad31e13f81f5c",
-   "sha256": "0ghxg54n09syxfnngiiil3hf1m566ajxkwi051i0m3pwfqcg6nwa"
+   "commit": "984475e2b9432bbba505c567a705804d69936b31",
+   "sha256": "0q4pgdw8l4iwfakdmmx122gidhgp7q5nfjwcdpjyd3rm3bqmyra7"
   },
   "stable": {
    "version": [
@@ -40235,14 +40326,14 @@
   "repo": "fsharp/emacs-fsharp-mode",
   "unstable": {
    "version": [
-    20210807,
-    1417
+    20211020,
+    1758
    ],
    "deps": [
     "s"
    ],
-   "commit": "882d70dde3c066947b0acc51c72ff2f3a903f100",
-   "sha256": "08kpjxqvlpid48dhkl6d1nr76kj7l9f1a3sgrkc5ha52k26m5nkn"
+   "commit": "3d3b977b0fc36dbde0e2a66adf6f93b829e4fce4",
+   "sha256": "07nn95a2mv2f8llhq9xaxiy5lr2b6j5mjy5bgq2c7idkhrkdqdnp"
   },
   "stable": {
    "version": [
@@ -40308,8 +40399,8 @@
    "deps": [
     "cl-lib"
    ],
-   "commit": "7b451bb813d242dbc0cd6c29d071e0b320f2200e",
-   "sha256": "0wvbjc40f3bph7vhkixnrqa7k18f5jl81zdvdrr3fplkqnm3vxwj"
+   "commit": "cefe1975e5e278533e891f846b9e7773965093cc",
+   "sha256": "0cwchcvbdq4h6z1yll920439a3ii3kn6dz71xd7fk3k991zpncy5"
   },
   "stable": {
    "version": [
@@ -40575,11 +40666,11 @@
   "repo": "tarsius/fwb-cmds",
   "unstable": {
    "version": [
-    20180318,
-    2219
+    20211011,
+    1610
    ],
-   "commit": "90258a5c7dbbaa2ac227e0fb4ff6c7d5aec3628f",
-   "sha256": "1xwvv8wjgdaz96v1x1xc5w697bfvcanlcixd0n5qbx6ryakqrb72"
+   "commit": "9418ad51eaf7c6fd973d7f068ca67de66f3635ee",
+   "sha256": "1rsifl61qdrzmhd6r0d9if5a7a1pwjp3z7aq9rwrkrz6k37mnd0a"
   },
   "stable": {
    "version": [
@@ -41494,11 +41585,11 @@
   "repo": "leoliu/ggtags",
   "unstable": {
    "version": [
-    20211008,
-    528
+    20211020,
+    354
    ],
-   "commit": "1442ab8c7f02d246f14150207534fba4a42201ba",
-   "sha256": "0bibr36b9cxxx5qgi27srfj21mv272npy5w1krrgmn0521qd07w1"
+   "commit": "8e16861392d7499bf3a212db1f5e9e0ef2e4fba9",
+   "sha256": "01fhc6cc13i9nvyl3d692s0fsyymr6vjxqpj7ydxsh489nw7hj4a"
   },
   "stable": {
    "version": [
@@ -42043,8 +42134,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "348d9b98614c824be3e2f05eef5ab91d67f6695e",
-   "sha256": "0rrrm202lxmdxld2nlp7ap89h2m1qkl1rpks8hzq2b9bzbniln95"
+   "commit": "aba0a596115b42fbd60347d893bcc319020ce5a2",
+   "sha256": "128jni29ka15wnkmwp5s3pnlwxvfq3g961f7zg1c72k1yh3crq3f"
   },
   "stable": {
    "version": [
@@ -42328,11 +42419,11 @@
   "repo": "sshaw/git-link",
   "unstable": {
    "version": [
-    20210815,
-    55
+    20211024,
+    1538
    ],
-   "commit": "c4cb0edc92013ae4e3660f94c0c0d4d13fca6ee6",
-   "sha256": "03gh9rgw5j4m1clsv97jj02ibmfwz0s4dhr0567g1jhavqm7ibl3"
+   "commit": "b2d803ad8764b896f5dd7f7e139ceb4903f7d8b6",
+   "sha256": "0gsa2qqxmynj10mpb3mm7xgsbk8fx7f4scwaxwl8l7dw3cmk9rmv"
   },
   "stable": {
    "version": [
@@ -42373,6 +42464,30 @@
    "sha256": "04fnby2nblk8l70gv09asxkmnn53fh1pdfs77ix44npp99fyw8ix"
   }
  },
+ {
+  "ename": "git-modes",
+  "commit": "cc3a0ce6c8a4a67b8a8d4b8b2c090694535e6848",
+  "sha256": "0rpl890n76aqdpx6flgc5kvgg7sic1i85ps8c5j8mbz0pbz06ajv",
+  "fetcher": "github",
+  "repo": "magit/git-modes",
+  "unstable": {
+   "version": [
+    20211020,
+    2306
+   ],
+   "commit": "62fbf2e5b84ca789e7bc2f87939386023b5ba3df",
+   "sha256": "0aqz65pcqc35h5z4s606f48iqn87h5v9nj3cp6n9yjxa2v7w5hfk"
+  },
+  "stable": {
+   "version": [
+    1,
+    4,
+    0
+   ],
+   "commit": "62fbf2e5b84ca789e7bc2f87939386023b5ba3df",
+   "sha256": "0aqz65pcqc35h5z4s606f48iqn87h5v9nj3cp6n9yjxa2v7w5hfk"
+  }
+ },
  {
   "ename": "git-msg-prefix",
   "commit": "bd37811d17beaa54e08eb4968791da960d37b391",
@@ -42521,30 +42636,6 @@
    "sha256": "0igawn43i81icshimj5agv33ab120hd6182knlrn3i46p7lcs3lx"
   }
  },
- {
-  "ename": "gitattributes-mode",
-  "commit": "4b4e2ddd2a80875afc0fc654052e6cbff2f3777f",
-  "sha256": "1gjs0pjh6ap0h54savamzx94lq6vqrg58jxqaq5n5qplrbg15a6x",
-  "fetcher": "github",
-  "repo": "magit/git-modes",
-  "unstable": {
-   "version": [
-    20210528,
-    1854
-   ],
-   "commit": "433e1c57a63c88855fc41a942e29d7bc8c9c16c7",
-   "sha256": "0br3nwr2mjywysqn83npf45qpqii3xqzdggg5fd47r9vqqj6mc55"
-  },
-  "stable": {
-   "version": [
-    1,
-    3,
-    1
-   ],
-   "commit": "433e1c57a63c88855fc41a942e29d7bc8c9c16c7",
-   "sha256": "0br3nwr2mjywysqn83npf45qpqii3xqzdggg5fd47r9vqqj6mc55"
-  }
- },
  {
   "ename": "gitconfig",
   "commit": "855ea20024b606314f8590129259747cac0bcc97",
@@ -42569,30 +42660,6 @@
    "sha256": "0j0w6ywhiapmx7dk20yw3zgf8803kmccnjsr664am3g85kbb644v"
   }
  },
- {
-  "ename": "gitconfig-mode",
-  "commit": "44a37f59b87f59a587f6681e7aadfabf137c98d7",
-  "sha256": "0hqky40kcgxdnghnf56gpi0xp7ik45ssia1x84v0mvfwqc50dgn1",
-  "fetcher": "github",
-  "repo": "magit/git-modes",
-  "unstable": {
-   "version": [
-    20210528,
-    1856
-   ],
-   "commit": "433e1c57a63c88855fc41a942e29d7bc8c9c16c7",
-   "sha256": "0br3nwr2mjywysqn83npf45qpqii3xqzdggg5fd47r9vqqj6mc55"
-  },
-  "stable": {
-   "version": [
-    1,
-    3,
-    1
-   ],
-   "commit": "433e1c57a63c88855fc41a942e29d7bc8c9c16c7",
-   "sha256": "0br3nwr2mjywysqn83npf45qpqii3xqzdggg5fd47r9vqqj6mc55"
-  }
- },
  {
   "ename": "github-browse-file",
   "commit": "f8bca60348fc5e2ad55663e69b8690093cf861ca",
@@ -42857,30 +42924,6 @@
    "sha256": "16ldfz1k0hxc1b785gzrf70hg0q88ijjxp39hb62iax1k1aw9vlw"
   }
  },
- {
-  "ename": "gitignore-mode",
-  "commit": "44a37f59b87f59a587f6681e7aadfabf137c98d7",
-  "sha256": "1i98ribmnxr4hwphd95f9hcfm5wfwgdbcxw3g0w17ws7z0ir61mn",
-  "fetcher": "github",
-  "repo": "magit/git-modes",
-  "unstable": {
-   "version": [
-    20210528,
-    1856
-   ],
-   "commit": "433e1c57a63c88855fc41a942e29d7bc8c9c16c7",
-   "sha256": "0br3nwr2mjywysqn83npf45qpqii3xqzdggg5fd47r9vqqj6mc55"
-  },
-  "stable": {
-   "version": [
-    1,
-    3,
-    1
-   ],
-   "commit": "433e1c57a63c88855fc41a942e29d7bc8c9c16c7",
-   "sha256": "0br3nwr2mjywysqn83npf45qpqii3xqzdggg5fd47r9vqqj6mc55"
-  }
- },
  {
   "ename": "gitignore-snippets",
   "commit": "b1d03ee45e45fc6ec30936a5f4bd8b756728da31",
@@ -44321,11 +44364,11 @@
   "repo": "lorniu/go-translate",
   "unstable": {
    "version": [
-    20211014,
-    1322
+    20211025,
+    443
    ],
-   "commit": "ce730f126a63eae77bc9585f75fe1dce968d9a2f",
-   "sha256": "1r4x1v5j67k7idsy6vidc367kn2iznwdmlhx6h6lpnqv0l36n6py"
+   "commit": "5bc52d326a7168e22a61542f9b48a053d14aca87",
+   "sha256": "1bvfd07daiqw7sf11bvrx0g19869hd4sgjnifrhvq17xrpwv4cdf"
   },
   "stable": {
    "version": [
@@ -44407,11 +44450,19 @@
   "repo": "minad/goggles",
   "unstable": {
    "version": [
-    20210208,
-    124
+    20211017,
+    1732
+   ],
+   "commit": "6023ca87b28fa05ebad320c8b9c5887c6dd0f51b",
+   "sha256": "15bqjmwfdqp2np6fln6xjyw59c5iddvzsyga0lvb8raa753cdh2k"
+  },
+  "stable": {
+   "version": [
+    0,
+    2
    ],
-   "commit": "b014b2414fad8bb3a9a7b6a7e765822887c28fe8",
-   "sha256": "1p3pagldf17mpyv0qmks5hq8y4q59bim0zh42p3b7c4y89nv7qw7"
+   "commit": "6023ca87b28fa05ebad320c8b9c5887c6dd0f51b",
+   "sha256": "15bqjmwfdqp2np6fln6xjyw59c5iddvzsyga0lvb8raa753cdh2k"
   }
  },
  {
@@ -44586,8 +44637,8 @@
     20180130,
     1736
    ],
-   "commit": "9a6a5d3db386f1ebc6ad4a47a719cc92d2f34464",
-   "sha256": "103kz081y15jcajmkaqaxc57gx8v0aypa91ql8gjwjx5hapawhvx"
+   "commit": "9806df89a3bc110cb9cabc41287bf942710599a3",
+   "sha256": "10l80l8aq30c4pgf930wj9dgfbhxp9jx81f4jnl2gq8z9bd7qwp6"
   }
  },
  {
@@ -44802,11 +44853,11 @@
   "url": "https://depp.brause.cc/gotham-theme.git",
   "unstable": {
    "version": [
-    20210508,
-    1632
+    20211023,
+    2056
    ],
-   "commit": "8a97fb8a68cef8e431c972b3d5713b637e21dd7e",
-   "sha256": "1ldywxhbb34pj7p4rhhzlavwqci9i35i4f8cnyi1w5b1469v1x9f"
+   "commit": "885ea8c8dd19686bdf152f363cbf4c38f1096ab2",
+   "sha256": "1fxwsqqgk2vhahkqczkhzxq9x6xwscryzjgav6j8qkxdpgz887z5"
   },
   "stable": {
    "version": [
@@ -44946,14 +44997,14 @@
     "magit-popup",
     "s"
    ],
-   "commit": "086bb561d0544da01690d1028e6fd23c7c943573",
-   "sha256": "1ad9q4rv7c13ls1c9z5vdshcj8y6723phlkpzgq0aicw9fxvi36m"
+   "commit": "d99e99542ffe1e054b2da68fac48ee5ce2bd4987",
+   "sha256": "0p4y8j6x086wr6w13l7z1vbzq5aza2hw2hlazsjs6n4c60p9bnbp"
   },
   "stable": {
    "version": [
     0,
     27,
-    0
+    1
    ],
    "deps": [
     "dash",
@@ -44961,8 +45012,8 @@
     "magit-popup",
     "s"
    ],
-   "commit": "086bb561d0544da01690d1028e6fd23c7c943573",
-   "sha256": "1ad9q4rv7c13ls1c9z5vdshcj8y6723phlkpzgq0aicw9fxvi36m"
+   "commit": "6209be5b5c0bd5d81078fdc82eb4001f202f90e7",
+   "sha256": "15w2jbpilhk88rhsanq1hw19qvs66bcrv21v8hkmzsd1579p2qhy"
   }
  },
  {
@@ -45728,11 +45779,11 @@
   "repo": "ROCKTAKEY/grugru",
   "unstable": {
    "version": [
-    20211008,
-    1720
+    20210617,
+    1028
    ],
-   "commit": "856d66a65a75fd9906c47a930a8ee584bdef4077",
-   "sha256": "1w4qcvmkwqz0kmzrqidrlr6mga8fi6khwdq2w5nzr31g915n2cv0"
+   "commit": "7efb041b826f15b10aa9cfb67b971fdc41064980",
+   "sha256": "175gfhi1621pclwvhbz2a8rramfb47v353x5hxjys1b0p848yk1l"
   },
   "stable": {
    "version": [
@@ -45784,14 +45835,14 @@
   "repo": "greduan/emacs-theme-gruvbox",
   "unstable": {
    "version": [
-    20210606,
-    1419
+    20211022,
+    318
    ],
    "deps": [
     "autothemer"
    ],
-   "commit": "c2ae5e3fff39f78f23109d90fdf36b3b189df511",
-   "sha256": "1vx3grgnnb5mamig3cd882pvcbqpni3kglrjawgdc96wwiv1krbg"
+   "commit": "b9e661e2e141ef1a9e82b57f3b277090474a9b4d",
+   "sha256": "15926n5cmz4772wzwk06c6c1y7hm71dvfafs5qj7rl0w62lrn581"
   },
   "stable": {
    "version": [
@@ -46093,11 +46144,11 @@
   "repo": "Overdr0ne/gumshoe",
   "unstable": {
    "version": [
-    20211015,
-    1752
+    20211023,
+    1734
    ],
-   "commit": "e530afd2e42bc560b3236cebeabdeaef0e33faca",
-   "sha256": "10x8k19sf4jgbwxl0akzm3s47z8h78r83yb7512l62s2an3wi2g7"
+   "commit": "567539b97d1e8fe4b59e5383d24d48b32de1f927",
+   "sha256": "0a51mkfavx0cm9v4sdkl53rvxiz3sv00p2v3byinym3ijsccmhj1"
   }
  },
  {
@@ -46108,11 +46159,11 @@
   "repo": "bbatsov/guru-mode",
   "unstable": {
    "version": [
-    20200708,
-    728
+    20211025,
+    1157
    ],
-   "commit": "fcb13d46f85dda886249bfaa19bcb777fe9f8a6a",
-   "sha256": "10iwpl57dbgn2icqn4g9n65x64r190j15qv27f100sd3n0a1x7xg"
+   "commit": "a3370e547eab260d24774cd50ccbe865373c8631",
+   "sha256": "0h7d41l7rybljpb49hvkh14kc7bnh56rfrqzldpdry1qk3mr9bhj"
   },
   "stable": {
    "version": [
@@ -46757,11 +46808,19 @@
   "repo": "minad/hasklig-mode",
   "unstable": {
    "version": [
-    20181110,
-    1859
+    20211017,
+    1730
    ],
-   "commit": "57e8ac22bd499b632ab94657b855c7c43b166dda",
-   "sha256": "11792hjxfsnkfwj3q2v6d090x6klf5g257dd75casnsadrlbka2b"
+   "commit": "4b73d61f4ef1c73733f7201fbf0b49ba9e3395b6",
+   "sha256": "12a5hgaf2z6prqx45n6y0xyknz2sivpzwxjnzbsdx9sw6rniqm57"
+  },
+  "stable": {
+   "version": [
+    0,
+    2
+   ],
+   "commit": "4b73d61f4ef1c73733f7201fbf0b49ba9e3395b6",
+   "sha256": "12a5hgaf2z6prqx45n6y0xyknz2sivpzwxjnzbsdx9sw6rniqm57"
   }
  },
  {
@@ -46840,8 +46899,8 @@
    "deps": [
     "request"
    ],
-   "commit": "1a9d6dd6ce52938a5e5aa34d737ea5eab8f4c193",
-   "sha256": "0hs7qfd6ns7lsvcnh12z8yq171yhj2l4qj32m3xq9qrmimzdc9g9"
+   "commit": "f7a24c34631aa09fb7bc5bd13e8e4037e256730a",
+   "sha256": "1qvmxjl2f9qlj27aqvrpw6w5qkrp35pzdlzj622n5pc5xfpb64x0"
   },
   "stable": {
    "version": [
@@ -47044,16 +47103,16 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20211013,
-    727
+    20211023,
+    428
    ],
    "deps": [
     "async",
     "helm-core",
     "popup"
    ],
-   "commit": "a86bcc99dcd45cd898a497715b4333d118a3c6f2",
-   "sha256": "0bf3cx7w11h7dwjys3gb62p8mfl586qnf86jlsrzhvsg0dm56b5f"
+   "commit": "a030335d3f5d108ef2c79e9bf0a4d2437c9cd026",
+   "sha256": "02ikh0mrrym5yzg6y76mjik00makprh9n09bhcs27xhsb8izmk2y"
   },
   "stable": {
    "version": [
@@ -47346,8 +47405,8 @@
     "cl-lib",
     "helm"
    ],
-   "commit": "bb47f355b0da8518aa3fb516019120c14c8747c9",
-   "sha256": "10y6k1jch43jykd8g8xi10k8wq98x2w2xap64smrhxvgp53y2765"
+   "commit": "aa775340ba691d2322948bfdc6a88158568a1399",
+   "sha256": "1d3mc17ga09m41i06khghlvixr6gsiacifnhdbrfnp0w5592aprk"
   },
   "stable": {
    "version": [
@@ -47952,14 +48011,14 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20211013,
-    445
+    20211017,
+    530
    ],
    "deps": [
     "async"
    ],
-   "commit": "a86bcc99dcd45cd898a497715b4333d118a3c6f2",
-   "sha256": "0bf3cx7w11h7dwjys3gb62p8mfl586qnf86jlsrzhvsg0dm56b5f"
+   "commit": "a030335d3f5d108ef2c79e9bf0a4d2437c9cd026",
+   "sha256": "02ikh0mrrym5yzg6y76mjik00makprh9n09bhcs27xhsb8izmk2y"
   },
   "stable": {
    "version": [
@@ -49303,10 +49362,10 @@
  },
  {
   "ename": "helm-img",
-  "commit": "e0ea97a55f8f4183d375424c94705f372189d6ed",
-  "sha256": "0sq9l1wgm97ppfc45w3bdcv0qq5m85ygnanv1bdcp8bxbdl4vg0q",
+  "commit": "139038c4fc32afae2bc3d00292e03cced5f6b4e7",
+  "sha256": "0rw873gmkg7g4mp21ls3xbiiawwkmcrgk0mwhm91v38makxr7606",
   "fetcher": "github",
-  "repo": "l3msh0/helm-img",
+  "repo": "mtmtcode/helm-img",
   "unstable": {
    "version": [
     20151224,
@@ -49322,10 +49381,10 @@
  },
  {
   "ename": "helm-img-tiqav",
-  "commit": "f6a948f91dc58ce565e54967ab75fe572f37f616",
-  "sha256": "1m083hiih2rpyy8i439745mj4ldqy85fpnvms8qnv3042b8x35y0",
+  "commit": "172b9fa7692ba084d7ab84fab06749974eb58156",
+  "sha256": "02gfsrwi9ypad40bprpd55idsc8x1x3g1j3yq7gmrmahqla9j6mz",
   "fetcher": "github",
-  "repo": "l3msh0/helm-img-tiqav",
+  "repo": "mtmtcode/helm-img-tiqav",
   "unstable": {
    "version": [
     20151224,
@@ -49582,14 +49641,14 @@
   "repo": "emacs-helm/helm-ls-git",
   "unstable": {
    "version": [
-    20211013,
-    430
+    20211016,
+    1433
    ],
    "deps": [
     "helm"
    ],
-   "commit": "ae2202fbbbe11873ad4b393a6959da50ac250c1e",
-   "sha256": "01j41pidn8aipz1c0x17p88rzr15bg7ij5fr1q2kf8qhky07xfvx"
+   "commit": "3eadeb2bc5d609e68bdaa184c2a50407c974c2a8",
+   "sha256": "1qqxwzalsjnhb2rggi4zv7qmlq7l1xwhh9nd6i8bn8sxhnma5y18"
   },
   "stable": {
    "version": [
@@ -51637,14 +51696,14 @@
   "repo": "brotzeit/helm-xref",
   "unstable": {
    "version": [
-    20211013,
-    1538
+    20211017,
+    1334
    ],
    "deps": [
     "helm"
    ],
-   "commit": "9764eabd50c40b009073c7ef64e3a71d0d066d0b",
-   "sha256": "0v0wm1x11r1h9p139c5rl0r4s5q6092bmwrsnr2140ddbq34mnvy"
+   "commit": "ea0e4ed8a9baf236e4085cbc7178241f109a53fa",
+   "sha256": "1xbz6idr1fnqkqh0fsn9bhwavng6b2s4idc2l302s2vziygcm42d"
   },
   "stable": {
    "version": [
@@ -51777,8 +51836,8 @@
   "repo": "Wilfred/helpful",
   "unstable": {
    "version": [
-    20210319,
-    802
+    20211021,
+    625
    ],
    "deps": [
     "dash",
@@ -51786,8 +51845,8 @@
     "f",
     "s"
    ],
-   "commit": "7e4b1f0d5572a4e2b8ee7a9b084ef863d0315a73",
-   "sha256": "0qrz3klqs94aj6bxh49qymf9fvpa73xpp6djkxwpypgb2wv8hk6n"
+   "commit": "8df39c15d290cd499ef261de868191d3fc84f75a",
+   "sha256": "0wnbzwlsbigxc9bncy8lf8i5kcjg7qrb6l93k0fsyj8y0qibaja3"
   },
   "stable": {
    "version": [
@@ -52904,16 +52963,16 @@
   "repo": "thanhvg/emacs-hnreader",
   "unstable": {
    "version": [
-    20210518,
-    428
+    20211018,
+    1746
    ],
    "deps": [
     "org",
     "promise",
     "request"
    ],
-   "commit": "0bda35e6b2063ddecca2fe2b0dd21f46a3391de3",
-   "sha256": "04d784b39f9g1klxkwm7a89h8vkl8cmlnb4h0pgnagl1h5ch96pf"
+   "commit": "5eb55aff411406882b8928ff233ac3d761641c6f",
+   "sha256": "13i08hb4i6am4ljvdh9ifi616jbrld05pvhd159vmmli3wpyzgaw"
   }
  },
  {
@@ -52931,36 +52990,6 @@
    "sha256": "1814si09xjimmn1a8yp6q13lz1lr6cwnaz7fqfszqcil8lldcwvx"
   }
  },
- {
-  "ename": "hoa-pp-mode",
-  "commit": "0c0d707dad9dc86bb3d6a829a60e21e92a5f3160",
-  "sha256": "01ijfn0hd645j6j88rids5dsanmzwmky37slf50yqffnv69jwvla",
-  "fetcher": "github",
-  "repo": "hoaproject/Contributions-Emacs-Pp",
-  "unstable": {
-   "version": [
-    20151027,
-    736
-   ],
-   "deps": [
-    "names"
-   ],
-   "commit": "925b79930a3f4377b0fb2a36b3c6d5566d4b9a8e",
-   "sha256": "0g2r4d0ivbadqw1k8jsv0jwv8krpfahsg0qmzyi909p2yfddqk1l"
-  },
-  "stable": {
-   "version": [
-    0,
-    3,
-    0
-   ],
-   "deps": [
-    "names"
-   ],
-   "commit": "a72104a191214fba502653643a0d166a8f5341d9",
-   "sha256": "1wg6vc9swwspi6s6jpig3my83i2pq8vkq2cy1q3an87rczacmfzp"
-  }
- },
  {
   "ename": "holiday-pascha-etc",
   "commit": "4108926b1fee78e54c9fa68445c7a2b1b20404ea",
@@ -52984,16 +53013,16 @@
   "repo": "alhassy/holy-books",
   "unstable": {
    "version": [
-    20210227,
-    2225
+    20211025,
+    127
    ],
    "deps": [
     "dash",
     "org",
     "s"
    ],
-   "commit": "53ee29d1b1a1a9cbd664c318b01aa1c13011efff",
-   "sha256": "0n7qnr23h22lsp2n19z3j30zq6l2rvqj1mldkaki0gvw5whi4r3w"
+   "commit": "02c2956d36631d3d8c8b4bacdcf0a5cdd1f3136d",
+   "sha256": "011a9wg0b68cf2pcr2w5my4dlawaa9yzz98mnsv71v8ny42rzgs6"
   }
  },
  {
@@ -53683,16 +53712,15 @@
   "repo": "hylang/hy-mode",
   "unstable": {
    "version": [
-    20201010,
-    1351
+    20211016,
+    2011
    ],
    "deps": [
     "dash",
-    "dash-functional",
     "s"
    ],
-   "commit": "5253533ddbd55f58168d00940352a82a66d38fec",
-   "sha256": "0zdy0j99slklblvgggyihkj3w7iy296jbj0mk3ni7k8mvx859hcr"
+   "commit": "df814865a1faa8414dacdbb35b2a9029995312ec",
+   "sha256": "1aavih2l4kwv25vw8iai18mjl7w66ih3yvblqfhcpmgbihnv4fp0"
   },
   "stable": {
    "version": [
@@ -56971,8 +56999,8 @@
     "cl-lib",
     "ivy"
    ],
-   "commit": "bb47f355b0da8518aa3fb516019120c14c8747c9",
-   "sha256": "10y6k1jch43jykd8g8xi10k8wq98x2w2xap64smrhxvgp53y2765"
+   "commit": "aa775340ba691d2322948bfdc6a88158568a1399",
+   "sha256": "1d3mc17ga09m41i06khghlvixr6gsiacifnhdbrfnp0w5592aprk"
   },
   "stable": {
    "version": [
@@ -57111,8 +57139,8 @@
   "repo": "s-kostyaev/ivy-erlang-complete",
   "unstable": {
    "version": [
-    20211007,
-    645
+    20211019,
+    447
    ],
    "deps": [
     "async",
@@ -57120,8 +57148,8 @@
     "erlang",
     "ivy"
    ],
-   "commit": "15100dc730a011433eb86155b1d8373d1e023033",
-   "sha256": "1s75jgj7rqp1pjbkgyaf8wrpi1z5sb7w7xpjh03k419pja3fpxgm"
+   "commit": "6913f6ef7c942a5a2c42bc17635d09c91353e7ca",
+   "sha256": "0i06332ycky68ccnyay4c277nl227r0hvbrflswbj4g1rybfdd3q"
   },
   "stable": {
    "version": [
@@ -57922,8 +57950,8 @@
     20210908,
     2121
    ],
-   "commit": "111460b056838854e470a6383041a99f843b93ee",
-   "sha256": "1v6j0658dch5v0ddkkgw99194jlh28p5cjvkcp6cabwjb7s4pvim"
+   "commit": "1ad7c51f3c6a6ae64550d9510c5e4e8470014375",
+   "sha256": "1n26jlvf0z7h5yq3w2pzznj43g5xknq1icg68pc0ysqdfm4nq51m"
   },
   "stable": {
    "version": [
@@ -59473,11 +59501,11 @@
   "repo": "JuliaEditorSupport/julia-emacs",
   "unstable": {
    "version": [
-    20210904,
-    908
+    20211023,
+    1434
    ],
-   "commit": "06f6fdb94cdd88db7bb40b8f511a386605711408",
-   "sha256": "0153zh3vl6qmaw40v0b2kf81x6wfyxwgmc9iwvz4rximra9xxmyg"
+   "commit": "47f43f7d839019cac3ba6559d93b29487ca118cb",
+   "sha256": "0gfm6xnijxxgc1fjqgbsvzf9m68pfcbdhrii6c7a29v5cw6khkaj"
   },
   "stable": {
    "version": [
@@ -60151,15 +60179,15 @@
   "repo": "ogdenwebb/emacs-kaolin-themes",
   "unstable": {
    "version": [
-    20211014,
-    318
+    20211023,
+    1347
    ],
    "deps": [
     "autothemer",
     "cl-lib"
    ],
-   "commit": "fd6f154ac96309ff56220c595f80e9126ec566c6",
-   "sha256": "1a8fy48xg4bbz3qf9dxvxh8xhvig5w8wkdvy9prn5fd456bn58hj"
+   "commit": "ea6394619219b6d54b843836e3a6b2e7d8aaecec",
+   "sha256": "1awgh70g7k7bjjga8kd6rfd8k3fqzkswgxyf4qgrsjci80is8jcn"
   },
   "stable": {
    "version": [
@@ -60247,11 +60275,11 @@
   "repo": "delaanthonio/kconfig-mode",
   "unstable": {
    "version": [
-    20210321,
-    1106
+    20211018,
+    2142
    ],
-   "commit": "7d03fa239e6879854c3b26c8e750489eceb58503",
-   "sha256": "0j07h1g8xcs6lq6gyi594zb353x9igi9k9iz8nci8gy79l3n7l3m"
+   "commit": "241436a507782d18f09dab7d1f373ddea60fad3d",
+   "sha256": "0ayizg9ih98yn9127737i0g9q8f484v0fc9qwda0al3r69iqxpxq"
   }
  },
  {
@@ -60301,14 +60329,11 @@
   "repo": "conao3/keg.el",
   "unstable": {
    "version": [
-    20211008,
-    1702
-   ],
-   "deps": [
-    "cl-lib"
+    20211023,
+    1823
    ],
-   "commit": "3436d0634080f6bcbcde68dc804e6128f632a4f8",
-   "sha256": "1afa33hga4c00p086q15cahjmd2hhmnmiqa55qpadx3nvyy2rqhi"
+   "commit": "41a5432e58a74eb830801b21047e5e2f77dcf757",
+   "sha256": "0jn57vfabyw1b67b5l8ziay65df9jllngwhv8a64ybpmqpryg4k4"
   }
  },
  {
@@ -60322,8 +60347,8 @@
     20200601,
     333
    ],
-   "commit": "3436d0634080f6bcbcde68dc804e6128f632a4f8",
-   "sha256": "1afa33hga4c00p086q15cahjmd2hhmnmiqa55qpadx3nvyy2rqhi"
+   "commit": "41a5432e58a74eb830801b21047e5e2f77dcf757",
+   "sha256": "0jn57vfabyw1b67b5l8ziay65df9jllngwhv8a64ybpmqpryg4k4"
   }
  },
  {
@@ -60728,8 +60753,8 @@
     20210523,
     403
    ],
-   "commit": "c49bb51287f953ccc62e4f1afc12ca9bfeaa416c",
-   "sha256": "0xxgym0il50piqyyyywjma8ks328pzy0g743rnxkvsikinwzg6ly"
+   "commit": "584395339f85a95ffe3ade3f4e30898bad495ecd",
+   "sha256": "0vqi7cq8952idymp9hm89v0pin5icj7ng2wxdsysqsy2crfyd5zm"
   },
   "stable": {
    "version": [
@@ -61865,8 +61890,8 @@
   "repo": "mihaiolteanu/lastfm.el",
   "unstable": {
    "version": [
-    20201212,
-    836
+    20211018,
+    838
    ],
    "deps": [
     "anaphora",
@@ -61875,8 +61900,8 @@
     "request",
     "s"
    ],
-   "commit": "276c30a16518e545c95b7d693bada3ec01ddd207",
-   "sha256": "1n58f9g5xgicmm9j3bdik1cpqcfs0pjrxqwnb1sfrck9c00482fk"
+   "commit": "b4b19f0aadc5087febeeb3f59944a89c4cdcf325",
+   "sha256": "0yp6gzxs6hxfqhdwhp5vldjsxl1y6qvj4i3s5fdvcf0sjdjncvxw"
   },
   "stable": {
    "version": [
@@ -63041,8 +63066,8 @@
     20211011,
     954
    ],
-   "commit": "972179180b6a09791737b1af75a6f653a7146047",
-   "sha256": "180z2clv90zwg9dkzbzs2wmiydz5z4hwmry93qp9ywn9qg1iaqfk"
+   "commit": "1f5f7e81f37d14c18b303d6d2b5cc489761298e7",
+   "sha256": "0db5ssmwx9rni11hmm4bv2ykvfk6vc25lkd0wbhl6ixxf51iijzq"
   },
   "stable": {
    "version": [
@@ -63062,16 +63087,16 @@
   "repo": "emacs-vs/line-reminder",
   "unstable": {
    "version": [
-    20211015,
-    511
+    20211021,
+    1653
    ],
    "deps": [
     "fringe-helper",
     "ht",
     "indicators"
    ],
-   "commit": "c78bbb33c1f120da517ccd11f0681321bca17647",
-   "sha256": "114afr2b41yk60s4r1068nambkhj19k6pn6dn2v94i4gbq8p37bb"
+   "commit": "efc88f21cd206b7ded3d10a0159a5a4196db86ae",
+   "sha256": "1nbp91vwh5pd3dk35h6j2mhknnpkz899lczab5zxqkzl52rcg7qz"
   },
   "stable": {
    "version": [
@@ -63431,8 +63456,8 @@
   "repo": "abo-abo/lispy",
   "unstable": {
    "version": [
-    20211014,
-    1136
+    20211020,
+    907
    ],
    "deps": [
     "ace-window",
@@ -63441,8 +63466,8 @@
     "iedit",
     "zoutline"
    ],
-   "commit": "8ddcf0c8f69e2a669f197c50a701dc6aea74d7c5",
-   "sha256": "1z9z8225bb5ih9bf2d0nzwl6258wk327dky91z247jddv5mzj4m5"
+   "commit": "bf315768020f98f6139d5f722bd365f1ddd1fb52",
+   "sha256": "1sd3czlvvpsfq44ppk8jrv53d7irnk1c8nxvjjlyjbxpxj6zk5zh"
   },
   "stable": {
    "version": [
@@ -63588,11 +63613,11 @@
   "repo": "publicimageltd/lister",
   "unstable": {
    "version": [
-    20211003,
-    1433
+    20211023,
+    1842
    ],
-   "commit": "40e2966389b42bf0d6af51eaa88ddbd3e80ca72b",
-   "sha256": "05iv1jfdmlgbgyvggmnwfcj4b36fv13krjnghhlmqaicg950zdnc"
+   "commit": "cdc4ee6df5033824582648974d20ac442f2d61da",
+   "sha256": "0ip3fbd2byjhhwlyapqm96w6q2275k6vpfxl0nlms9v2f4mfnvg2"
   },
   "stable": {
    "version": [
@@ -63876,11 +63901,11 @@
   "repo": "donkirkby/live-py-plugin",
   "unstable": {
    "version": [
-    20210701,
-    1955
+    20211023,
+    2036
    ],
-   "commit": "a1a02199a73e0d4edf50f977203eb40a1797e366",
-   "sha256": "0k2ya743k6ghkxnx0pyb3brsrbx8a31il62bj01ax4p17gq1w902"
+   "commit": "3191fbb9954815bdef0af5a3d469b4f820d5a233",
+   "sha256": "01mg0ahqxgj1igxv2x4z8ind4k7jv0b4yg2i90nsgzgrkg2kd2f8"
   },
   "stable": {
    "version": [
@@ -64175,11 +64200,11 @@
   "repo": "aki2o/log4e",
   "unstable": {
    "version": [
-    20200420,
-    745
+    20211019,
+    948
    ],
-   "commit": "7df0c1ff4656f8f993b87064b1567618eadb5546",
-   "sha256": "0dbnks76v05allzkhx9zmyqpn6sk5376n8k2rbpnaw6gmz1ib2fv"
+   "commit": "737d275eac28dbdfb0b26d28e99da148bfce9d16",
+   "sha256": "1yagzwai4l9cf8am6a3fixv7n6yv81vx2yc4lcwdavclk81ghfrz"
   },
   "stable": {
    "version": [
@@ -64510,15 +64535,15 @@
   "repo": "okamsn/loopy",
   "unstable": {
    "version": [
-    20211002,
-    1826
+    20211021,
+    57
    ],
    "deps": [
     "map",
     "seq"
    ],
-   "commit": "463079c46bafc81535b1d69016d38cb34a19f352",
-   "sha256": "05km5xhrc1d35264ba2zpc8qsn3vp1vn4pp3jjwh1wcwd0h1zs3b"
+   "commit": "49efa7e59deaa2a0385e420b18df905a2328f9c4",
+   "sha256": "02qd7cg1g3812vflrxsrg9hd7yh60cyknn16l6cffn0iax2v2mdn"
   },
   "stable": {
    "version": [
@@ -64542,15 +64567,15 @@
   "repo": "okamsn/loopy",
   "unstable": {
    "version": [
-    20210906,
-    1539
+    20211020,
+    157
    ],
    "deps": [
     "dash",
     "loopy"
    ],
-   "commit": "463079c46bafc81535b1d69016d38cb34a19f352",
-   "sha256": "05km5xhrc1d35264ba2zpc8qsn3vp1vn4pp3jjwh1wcwd0h1zs3b"
+   "commit": "49efa7e59deaa2a0385e420b18df905a2328f9c4",
+   "sha256": "02qd7cg1g3812vflrxsrg9hd7yh60cyknn16l6cffn0iax2v2mdn"
   },
   "stable": {
    "version": [
@@ -64829,8 +64854,8 @@
   "repo": "emacs-lsp/lsp-java",
   "unstable": {
    "version": [
-    20210928,
-    1353
+    20211017,
+    1826
    ],
    "deps": [
     "dap-mode",
@@ -64842,8 +64867,8 @@
     "request",
     "treemacs"
    ],
-   "commit": "b3f2081158284c77665a0dd5e9f815535ff080b3",
-   "sha256": "0p3sydid77zbrqmkm1l9igbhbzyp9q4229dqgly8dbsgkmyfrl3h"
+   "commit": "2b789750b272c85e838b9fc4e3d4f1d2eff34b5b",
+   "sha256": "1sqv15mbv9f6pw995jrmw3wqr16pkrkm83vgabc0wi7j3dkz1cx7"
   },
   "stable": {
    "version": [
@@ -64984,16 +65009,16 @@
   "repo": "emacs-languagetool/lsp-ltex",
   "unstable": {
    "version": [
-    20210924,
-    1003
+    20211024,
+    809
    ],
    "deps": [
     "f",
     "lsp-mode",
     "s"
    ],
-   "commit": "16ba29ed600314e28b18eb1b3dd47d84035d5403",
-   "sha256": "132bnkgwayx91v33ic7rw9j59l24i6ndg6s65f2fvhy27vm6qcmj"
+   "commit": "f600d5f1d65c6209fa73a7bb916f6de2b60e5fc5",
+   "sha256": "1ss0b2rk22i58sl430844vi119maz9rd0j1zv9wkcn81k6wmrdlq"
   },
   "stable": {
    "version": [
@@ -65062,8 +65087,8 @@
   "repo": "emacs-lsp/lsp-mode",
   "unstable": {
    "version": [
-    20211013,
-    1655
+    20211023,
+    2009
    ],
    "deps": [
     "dash",
@@ -65073,8 +65098,8 @@
     "markdown-mode",
     "spinner"
    ],
-   "commit": "b5d9b3b2c8638e223ba1524c76c16d0f616d73ce",
-   "sha256": "07ngkr86zgpi7xp1h9nx68gwpfvk5ffdk69m0mb4xn2zkjpd2d58"
+   "commit": "6157b3dde2c56f734a0789225240c521acdf2c7c",
+   "sha256": "0p4lab475h0s4269zyg0ggnvx3mgqw6xix05a5nyf3jc441cfdjq"
   },
   "stable": {
    "version": [
@@ -65124,15 +65149,15 @@
   "repo": "emacs-lsp/lsp-origami",
   "unstable": {
    "version": [
-    20210126,
-    843
+    20211016,
+    1045
    ],
    "deps": [
     "lsp-mode",
     "origami"
    ],
-   "commit": "bedea3d25552d6969e917a15a0acc3d333ddc742",
-   "sha256": "0sbqplrchfz7d662xk1xjrgxvijd3dzwpvphaksv6agv4bjikbad"
+   "commit": "5b88ab77dc2696c93fa5dd9debe183821c533b71",
+   "sha256": "0chf7b8qdgzm173crpbz3vl3kjhgcdsmkprz8bf6w3qb5lpvaysw"
   },
   "stable": {
    "version": [
@@ -65928,8 +65953,8 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20211011,
-    1635
+    20211019,
+    1404
    ],
    "deps": [
     "dash",
@@ -65938,8 +65963,8 @@
     "transient",
     "with-editor"
    ],
-   "commit": "348d9b98614c824be3e2f05eef5ab91d67f6695e",
-   "sha256": "0rrrm202lxmdxld2nlp7ap89h2m1qkl1rpks8hzq2b9bzbniln95"
+   "commit": "aba0a596115b42fbd60347d893bcc319020ce5a2",
+   "sha256": "128jni29ka15wnkmwp5s3pnlwxvfq3g961f7zg1c72k1yh3crq3f"
   },
   "stable": {
    "version": [
@@ -66286,8 +66311,8 @@
     "libgit",
     "magit"
    ],
-   "commit": "348d9b98614c824be3e2f05eef5ab91d67f6695e",
-   "sha256": "0rrrm202lxmdxld2nlp7ap89h2m1qkl1rpks8hzq2b9bzbniln95"
+   "commit": "aba0a596115b42fbd60347d893bcc319020ce5a2",
+   "sha256": "128jni29ka15wnkmwp5s3pnlwxvfq3g961f7zg1c72k1yh3crq3f"
   },
   "stable": {
    "version": [
@@ -66448,14 +66473,14 @@
   "repo": "magit/magit",
   "unstable": {
    "version": [
-    20211012,
-    1845
+    20211019,
+    2114
    ],
    "deps": [
     "dash"
    ],
-   "commit": "348d9b98614c824be3e2f05eef5ab91d67f6695e",
-   "sha256": "0rrrm202lxmdxld2nlp7ap89h2m1qkl1rpks8hzq2b9bzbniln95"
+   "commit": "aba0a596115b42fbd60347d893bcc319020ce5a2",
+   "sha256": "128jni29ka15wnkmwp5s3pnlwxvfq3g961f7zg1c72k1yh3crq3f"
   },
   "stable": {
    "version": [
@@ -66707,16 +66732,16 @@
   "repo": "ThibautVerron/magma-mode",
   "unstable": {
    "version": [
-    20200312,
-    1306
+    20211018,
+    917
    ],
    "deps": [
     "cl-lib",
     "dash",
     "f"
    ],
-   "commit": "0d810239be625b3f8a82f4e27ffd311fc2e1841e",
-   "sha256": "0ibr94vlpa6hnycgssbm5fip0zvrw8rx24mvmq36a4qgd6qi7g4j"
+   "commit": "dd784445bc8cddf4a3ebe0f60009bed1f722f597",
+   "sha256": "0p413pjfznqrv62175kkzpf3nvnq35081kq76rvwlzh00skvpjdl"
   }
  },
  {
@@ -67250,11 +67275,11 @@
   "repo": "minad/marginalia",
   "unstable": {
    "version": [
-    20211012,
-    1606
+    20211016,
+    117
    ],
-   "commit": "9cd762b6c3f2714375f47993e9a6384d3bc16ebf",
-   "sha256": "05w8c4rlbdbiwpwirkpnkixifjki6rfgcz8myh0i4kyb1ayfrq2c"
+   "commit": "86ac625169041cdc706c5e39cae0bf314c042473",
+   "sha256": "1i38nxhqp9j3hrc0a23gjqds2v04vswzysw378linb7fyhylz7vv"
   },
   "stable": {
    "version": [
@@ -67370,11 +67395,11 @@
   "repo": "jrblevin/markdown-mode",
   "unstable": {
    "version": [
-    20210904,
-    733
+    20211022,
+    55
    ],
-   "commit": "862ae8addd29bf6affca1a35fd0176cb0c1392da",
-   "sha256": "0dd0p04ip5wac7vcimlsm33l5nwswyf6riq2wzp3j5ppkr57x1s4"
+   "commit": "c3c2f0d473a3f8ca8c4ffb2ecc094d5c3541769f",
+   "sha256": "1pmkpddvs589v9b6sgpfq5mzsli4ifczwvw4396qimx1dh86sb1c"
   },
   "stable": {
    "version": [
@@ -67733,10 +67758,10 @@
   "unstable": {
    "version": [
     20200131,
-    2333
+    2338
    ],
-   "commit": "1cf7e2885f3352f55852ee9eba26c7cb5a7cd74b",
-   "sha256": "0c2fs87vsxx00svzx09x90p8sc1zm4mj24ab0bvqf7ghpl5qgwa8"
+   "commit": "590d9f09f8ad9aab747b97f077396a2035dcf50f",
+   "sha256": "1r2i600356k8g0l53s4b5xc24flpka664i8f23zbj4h7gk1g2787"
   },
   "stable": {
    "version": [
@@ -68031,10 +68056,11 @@
   "repo": "ahungry/md4rd",
   "unstable": {
    "version": [
-    20201203,
-    545
+    20211015,
+    2123
    ],
    "deps": [
+    "cl-extra",
     "cl-lib",
     "dash",
     "hierarchy",
@@ -68042,8 +68068,8 @@
     "s",
     "tree-mode"
    ],
-   "commit": "8ed075874425c4aa1081608dd66f46e5dfa333c0",
-   "sha256": "0p7qadaa856fskbn7j6w0wqbr2ay4sz0y7i7x8wqn4rpjqk0nzyg"
+   "commit": "fc5fbf6c966dcee1075ef359638eb23003417f30",
+   "sha256": "19ay7n5ds8622qs799icdcmkyhfcqfxd2myffzswsrhvkm9afr8r"
   },
   "stable": {
    "version": [
@@ -68129,11 +68155,11 @@
   "repo": "techquila/melancholy-theme",
   "unstable": {
    "version": [
-    20201129,
-    2137
+    20211018,
+    1911
    ],
-   "commit": "8756bb394bcaceb813fc1d315271338224e88295",
-   "sha256": "1pn50h2rzkvd7vqh2hzws3772nagj9hrynm6b4q35rzyiq4vb889"
+   "commit": "0401c849203f8f497c8a93c1700451de7ff0675a",
+   "sha256": "0l4xdnhw630klg2yhz7zrh8qscna8fa8cahayyykc7m257blvpiz"
   }
  },
  {
@@ -68249,8 +68275,8 @@
   "repo": "skangas/mentor",
   "unstable": {
    "version": [
-    20201121,
-    1649
+    20211023,
+    431
    ],
    "deps": [
     "async",
@@ -68258,8 +68284,8 @@
     "seq",
     "xml-rpc"
    ],
-   "commit": "aa1eb8a8e7d8c5e5564b08f82130eed0943826bb",
-   "sha256": "122y2c2dwyz9az0a46dx2dgk70arz6sz1545iv61bs3ibk08szf2"
+   "commit": "b68c47b3d898a441da2278e2e0636197397d755e",
+   "sha256": "0yrfnzj1havjzvlr6s6mamrr875fniafb2wwck76yggfyhdvmxxv"
   },
   "stable": {
    "version": [
@@ -68279,22 +68305,22 @@
  },
  {
   "ename": "meow",
-  "commit": "b5515ad6f1b8e8296fba5bd91d7adf5e1fc229b4",
-  "sha256": "1s9wqmxg1g8crhsvwn4fh3hkn7pyfj5x71fal9yl0fk6gx59n1p0",
+  "commit": "b8889177ceea64f983841674e4e1486613ad726a",
+  "sha256": "1svhjqx745r9h1di89cvjikhyvf4ipcgfi2k08pchs8ywi84ldq0",
   "fetcher": "github",
-  "repo": "DogLooksGood/meow",
+  "repo": "meow-edit/meow",
   "unstable": {
    "version": [
-    20210908,
-    1532
+    20211024,
+    1408
    ],
    "deps": [
     "cl-lib",
     "dash",
     "s"
    ],
-   "commit": "3e58697695327d1ecf2a210af645e8f2db845c32",
-   "sha256": "0fl9fc7sibivna92ddnh6vv271qykkn9bw97nak1cnn9isi5hvn6"
+   "commit": "26c4aa2797b4ce1b24aa83e06d0b82d94e4cea15",
+   "sha256": "0m7xpg719n6zsbh82k1i7f2p9nd54avxywrypla3wk3kvjfdc1z3"
   }
  },
  {
@@ -68759,8 +68785,8 @@
   "repo": "danielsz/meyvn-el",
   "unstable": {
    "version": [
-    20210927,
-    2356
+    20211025,
+    106
    ],
    "deps": [
     "cider",
@@ -68770,8 +68796,8 @@
     "projectile",
     "s"
    ],
-   "commit": "8573bd3d2a755cf1ac055036ecf5553f9bdb7444",
-   "sha256": "19bi5fplp8vg6c81dk2fhw345qh4ydw8gjjqcbhli18a29q2yrbm"
+   "commit": "80ece19a6ce6fd3dac374911edb9734286978450",
+   "sha256": "0qqr88r1g3lwzl4m9qjiwba23ylp44g5hspawwfzchlbs9js6yj7"
   },
   "stable": {
    "version": [
@@ -68793,8 +68819,8 @@
     20210131,
     2152
    ],
-   "commit": "e9791ff92c27bc7df18f238a29f05fc164da2f51",
-   "sha256": "1j7ni3qjcy0fikzhhm4xwwwskdm6qnb1c1kshh8xrd9c06kmfrv7"
+   "commit": "b46db59948c9e0d47b613931fd62fac0c4a75388",
+   "sha256": "1jgxp9zcnjnyk4wg4h50glmf18x5hwy8p97d530rycbvv4kpxnh3"
   },
   "stable": {
    "version": [
@@ -69196,11 +69222,11 @@
   "repo": "tarsius/minions",
   "unstable": {
    "version": [
-    20210615,
-    1510
+    20211022,
+    2311
    ],
-   "commit": "1be68e8571336672d6cbec86246d1bf7844976be",
-   "sha256": "0lg704kwc851spp69745np8hsk0h6rl2hvfpid0j412278ds1qi8"
+   "commit": "3cc45f82cb50a4c895fe5df2ed69e07481ea131b",
+   "sha256": "0pl0lyzwb2ngqbh6kkx4kr6im19kqmnkpybss353947vl2njlbd6"
   },
   "stable": {
    "version": [
@@ -69857,11 +69883,11 @@
   "repo": "protesilaos/modus-themes",
   "unstable": {
    "version": [
-    20211015,
-    456
+    20211023,
+    1952
    ],
-   "commit": "5ea090b223e8a83f7f3800a96bd4ed3ac9d62230",
-   "sha256": "1dw6v1sz3b8xf28ly17vsf9j5r9ylwd1p1hz26c05zf9dygiwp45"
+   "commit": "45b92cf80505db759b38316ea32a877517c78b21",
+   "sha256": "13kvsvsc19asmp31ncfj53jdm7kfamdawrqxar9ndzx4a65i60wp"
   },
   "stable": {
    "version": [
@@ -70204,11 +70230,11 @@
   "repo": "tarsius/moody",
   "unstable": {
    "version": [
-    20210729,
-    1215
+    20211024,
+    2312
    ],
-   "commit": "9b679400ca885b8ff51bcfd75b87f79d66c0ee26",
-   "sha256": "14x3hd0z0nh0dyfi434vqywi7aawfxhlqj6sp7m17np56zq32yhi"
+   "commit": "78dd308a079115267e9e31f3d5e774d1f3d6399f",
+   "sha256": "1y9vrwhzwmb5apgdx3qfqwxgf3wza51cxpjkf1f9m4x5pwmrlzpw"
   },
   "stable": {
    "version": [
@@ -70492,8 +70518,8 @@
     20210306,
     1053
    ],
-   "commit": "aa48b23dcf92ea1d85d8e8dbca8c0a0c37e159f8",
-   "sha256": "181l8l2bihvsg3y652qhfjza5vp0irwdc6q6h1bl8zj0by66p859"
+   "commit": "d0d8a87c1ef19b7bd1d2c040e4ef38951b07fbd0",
+   "sha256": "0xzjfrn0m8mc6k8vrggrf50x0ssbb9yq9c5qnval8gk8v78rpyl5"
   },
   "stable": {
    "version": [
@@ -71414,14 +71440,14 @@
   "repo": "zevlg/multitran.el",
   "unstable": {
    "version": [
-    20211008,
-    826
+    20211016,
+    958
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "3a3f3561dba816f580cc21526d4f7a231a30bb51",
-   "sha256": "1s3iavcbbbb4rf70qay4maf7fvfm8i69smyxl2771vb7dj5fjk48"
+   "commit": "8b1c9874dfa65917d1bc6044bc210cd0001723cc",
+   "sha256": "1mi5f90nicmhsm0wxqwn1rliq3cb9hihxqw7scp9zd2ajrai37n4"
   },
   "stable": {
    "version": [
@@ -72984,14 +73010,14 @@
   "repo": "NixOS/nix-mode",
   "unstable": {
    "version": [
-    20210830,
-    1610
+    20211019,
+    1523
    ],
    "deps": [
     "magit-section"
    ],
-   "commit": "8e20de5ba7061d810b08df5557b1fdb60c94b639",
-   "sha256": "18kh6sb8rn391krg5a2xsk03am6ni739pw2ash81asnh112zsxzi"
+   "commit": "1ac42cd103ba11c37e8566e240a2272966e6f813",
+   "sha256": "11s98jjqkk7pfmqb4a99ilvp6w3m8vqr1df65lpwjirlyf2lvw2y"
   },
   "stable": {
    "version": [
@@ -73600,21 +73626,19 @@
   "url": "https://git.notmuchmail.org/git/notmuch",
   "unstable": {
    "version": [
-    20210920,
-    2339
+    20211019,
+    1143
    ],
-   "commit": "0f196b5659c8a66af4357fee3d4b3a169044472d",
-   "sha256": "0h068mfry2gllr8gy836a7i8zpkd6bqljnwfcm7yssfv3flrw3z3"
+   "commit": "93104f0d9de4fa2919896a55dfdd207bbaf22589",
+   "sha256": "0dvxz3djl50cwz9j4sm95z269ypmkmh0n0365l7jhsqy91lbp7q3"
   },
   "stable": {
    "version": [
     0,
-    34,
-    -1,
-    0
+    34
    ],
-   "commit": "0f196b5659c8a66af4357fee3d4b3a169044472d",
-   "sha256": "0h068mfry2gllr8gy836a7i8zpkd6bqljnwfcm7yssfv3flrw3z3"
+   "commit": "f25e48e0234a050cab38306a066605a0f8bd3d12",
+   "sha256": "08k7slmq894fiwkfc5bfqjckfdj8lb1b07cmmz6g5yr87yyjkmll"
   }
  },
  {
@@ -73956,8 +73980,8 @@
     "org",
     "org-roam"
    ],
-   "commit": "a5508d9958c2148c04ec32d7b3a9f72423e4b0aa",
-   "sha256": "1d1snvxbdv0mh48jmi6dx0yr4hmblcq1aajxb1z56714702ycdgj"
+   "commit": "9a76f16d3fdd49a1733e5f2777036f1f83068a40",
+   "sha256": "1lf56iq7iy545q8pcq4scvk8ialkw8nxc7gn97jyihpkxfhq7fi3"
   },
   "stable": {
    "version": [
@@ -75481,8 +75505,8 @@
     20210923,
     1348
    ],
-   "commit": "aa673e27f6d7cbc882ab6109cfbcca2ba0864507",
-   "sha256": "0xv9hmj7girdb4c1xqlk5nj4snhvl34yaz7k28jny50frkszvfca"
+   "commit": "15a6b28440320942e65a769e64bf3eb63cbc20eb",
+   "sha256": "1x16rk29lhrb9rv6jbvdpc4swmyc31ixi8i7prnbslrfgrzw2f70"
   },
   "stable": {
    "version": [
@@ -75592,11 +75616,11 @@
   "repo": "OCamlPro/ocp-indent",
   "unstable": {
    "version": [
-    20190726,
-    1452
+    20211019,
+    907
    ],
-   "commit": "9e26c0a2699b7076cebc04ece59fb354eb84c11c",
-   "sha256": "1dvcl108ir9nqkk4mjm9xhhj4p9dx9bmg8bnms54fizs1x3x8ar3"
+   "commit": "7c4d434132cebc15a8213c8be9e7323692eb0a2b",
+   "sha256": "036qvsjvs1div39w4rkkivg3yicmxcjdjsmdpp64asdzk7531bqq"
   },
   "stable": {
    "version": [
@@ -77061,6 +77085,21 @@
    "sha256": "1fpjga40v2wlkvq4ap75hd844m47gm55dkraznqz078k5f8fx8kk"
   }
  },
+ {
+  "ename": "org-clock-reminder",
+  "commit": "b47bdad26ef776f12fbcb3f08d2a9cae636e0ac9",
+  "sha256": "10a0lh1hdsmni2vw9wjzj2mpb7sja2np36dwskiijlj0qarzig1b",
+  "fetcher": "github",
+  "repo": "inickey/org-clock-reminder",
+  "unstable": {
+   "version": [
+    20211010,
+    2139
+   ],
+   "commit": "9f9b88348ffbc6628f2286dcb4c064b520d0a638",
+   "sha256": "1dm1q2adgbdb3q0aqacd9nmqxb1dzsrc5gmz7ap2lf0g02b8nwqa"
+  }
+ },
  {
   "ename": "org-clock-split",
   "commit": "dc8517485e39093a3be387213f766d1df7d50061",
@@ -77734,8 +77773,8 @@
     "org-agenda-property",
     "org-edna"
    ],
-   "commit": "13f04f46ed027cd119f21377b050288a96b344cf",
-   "sha256": "15my09gz094z0ihrakxa1x0zcb073s85azwmp891iv62qjhgl5x6"
+   "commit": "42e75bad36b8a9cadf7ba3cee94c66801e195120",
+   "sha256": "1j2phw903bg7wpymqyrz6yv262s5yjn9dpw6bs9yvy6d9cd3ip64"
   },
   "stable": {
    "version": [
@@ -78053,14 +78092,14 @@
   "repo": "stardiviner/org-link-beautify",
   "unstable": {
    "version": [
-    20210913,
-    1134
+    20211022,
+    114
    ],
    "deps": [
     "all-the-icons"
    ],
-   "commit": "cea63752b23c55b3a37ae56cf9938a166b056a3c",
-   "sha256": "0jwf5fd7zfmg726yxvd0028ljlk8hzg5zz54lg1ycrizkvg89w09"
+   "commit": "7a9a5910cf7037c044af9b3be1b8c2f42488b1c1",
+   "sha256": "0db4p9kjz6fh0ignprkb25bshwa349ns4xzc98v21b9zcbs46wz5"
   }
  },
  {
@@ -79026,28 +79065,62 @@
   "repo": "oer/org-re-reveal",
   "unstable": {
    "version": [
-    20211008,
-    1310
+    20211025,
+    1153
    ],
    "deps": [
     "htmlize",
     "org"
    ],
-   "commit": "33d226ff707a31804ff3e6ba22416c3f0b463ad7",
-   "sha256": "0hi8lq9rj6i2m14dh75dzq7lq41i4f6qj4xbp2b8krqw6mk9xg7z"
+   "commit": "ee0417aac3969ec2d776eba1ddc6434d4c61a10d",
+   "sha256": "0j7394zcbzqfk33g2xdyb3fmw3brxy8v66vvf1j9nqlskfddh7bn"
   },
   "stable": {
    "version": [
     3,
     12,
-    1
+    4
    ],
    "deps": [
     "htmlize",
     "org"
    ],
-   "commit": "33d226ff707a31804ff3e6ba22416c3f0b463ad7",
-   "sha256": "0hi8lq9rj6i2m14dh75dzq7lq41i4f6qj4xbp2b8krqw6mk9xg7z"
+   "commit": "ee0417aac3969ec2d776eba1ddc6434d4c61a10d",
+   "sha256": "0j7394zcbzqfk33g2xdyb3fmw3brxy8v66vvf1j9nqlskfddh7bn"
+  }
+ },
+ {
+  "ename": "org-re-reveal-citeproc",
+  "commit": "547117388151804f7e6d9e826c14739aa09f2f97",
+  "sha256": "01c430s6qr1j0j1ndnqlfy0b4m29qmb01h56fbr8vmb3jqzwcpar",
+  "fetcher": "gitlab",
+  "repo": "oer/org-re-reveal-citeproc",
+  "unstable": {
+   "version": [
+    20211024,
+    831
+   ],
+   "deps": [
+    "citeproc",
+    "org",
+    "org-re-reveal"
+   ],
+   "commit": "f1f5a00fc8570234a8d421868b170aa9819c792a",
+   "sha256": "0vxyqbh69l82xascygg0b4k915nq8dz4q77j03fr28xfmv550w5y"
+  },
+  "stable": {
+   "version": [
+    2,
+    0,
+    1
+   ],
+   "deps": [
+    "citeproc",
+    "org",
+    "org-re-reveal"
+   ],
+   "commit": "f1f5a00fc8570234a8d421868b170aa9819c792a",
+   "sha256": "0vxyqbh69l82xascygg0b4k915nq8dz4q77j03fr28xfmv550w5y"
   }
  },
  {
@@ -79168,24 +79241,21 @@
   "repo": "jkitchin/org-ref",
   "unstable": {
    "version": [
-    20211008,
-    1334
+    20211024,
+    2329
    ],
    "deps": [
     "bibtex-completion",
+    "citeproc",
     "dash",
     "f",
-    "helm",
-    "helm-bibtex",
     "htmlize",
     "hydra",
-    "ivy",
-    "key-chord",
-    "pdf-tools",
+    "parsebib",
     "s"
    ],
-   "commit": "9556a6c9639f6b32124ec2b8059975b0538625c2",
-   "sha256": "0g7ldyxy1p5r2xrw51h0h4r3kcxncvfb5c0dfaw174r0g2vw4j5d"
+   "commit": "dec2acedecdd1253e8e02b7a4aaeb98cda37b5d4",
+   "sha256": "1q3n08qxry4digpzf4n6gl2bymdg52kxna412acwrpjhbk1q1ca5"
   },
   "stable": {
    "version": [
@@ -79332,8 +79402,8 @@
   "repo": "org-roam/org-roam",
   "unstable": {
    "version": [
-    20211013,
-    1624
+    20211022,
+    815
    ],
    "deps": [
     "dash",
@@ -79343,8 +79413,8 @@
     "magit-section",
     "org"
    ],
-   "commit": "e9299297f9cc1aafda62deb8af7957dc8d56dc04",
-   "sha256": "0cg8kywg8qwr3079k2863gmlpjns6s61r38pc0p4iys1ry02bgxm"
+   "commit": "2c75b194d8f75a8edaec77d503a47d1bf0c58f24",
+   "sha256": "1ykpi5sbipm15y6bfr143vq4xpap0fl6d5w69ll42j2v5lwjh8x8"
   },
   "stable": {
    "version": [
@@ -81062,14 +81132,14 @@
   "repo": "vyorkin/ormolu.el",
   "unstable": {
    "version": [
-    20200930,
-    1406
+    20211020,
+    2229
    ],
    "deps": [
     "reformatter"
    ],
-   "commit": "c40264fb34affeedd260f5da2f7737baee90a780",
-   "sha256": "1w5xia4f539agf62mlhj8c6hh2zadmncr1dby6m6j2qm3ndqfyvk"
+   "commit": "1941a8ce48027b5670d226bacc2fa10b00774b3a",
+   "sha256": "1bs6c6059g585dwsd4ldl49v38l6jlr54z9rj9qhc1a1gg6pzb3b"
   }
  },
  {
@@ -81887,14 +81957,14 @@
   "repo": "kaushalmodi/ox-hugo",
   "unstable": {
    "version": [
-    20210916,
-    1332
+    20211024,
+    1851
    ],
    "deps": [
     "org"
    ],
-   "commit": "f0357fa7449cc8baecee588dab7dcf9ea243f3b4",
-   "sha256": "0rxkdwcl75yn79sxxxprlj2594h2d8cclikqsz8m9pljmqx0wjnk"
+   "commit": "14723c3cb93abec61a8bd35c6e4162754f902a6a",
+   "sha256": "1dlf5iw32lc3lwrh5ssl2cisgd31s688s50z9w37pslqx2mi1nl2"
   },
   "stable": {
    "version": [
@@ -82247,14 +82317,14 @@
   "repo": "yjwen/org-reveal",
   "unstable": {
    "version": [
-    20211010,
-    357
+    20211025,
+    1424
    ],
    "deps": [
     "org"
    ],
-   "commit": "d99311fc5be0a7f0acf2ce9ae2d012a651e1c31d",
-   "sha256": "1ayqi6s4ympskn7iklk2kplnciryfr32yq3r6zm6x091vlayck69"
+   "commit": "a995a9cf4ca578939cc36ea229d5c28ca6a3fd1e",
+   "sha256": "0i6byp5bhlcfidhp5b7ddlm9xnw5rjfnkxvw3gqbwfhgzfdb2jc4"
   }
  },
  {
@@ -82863,20 +82933,20 @@
   "repo": "emacscollective/packed",
   "unstable": {
    "version": [
-    20210503,
-    2046
+    20211021,
+    1753
    ],
-   "commit": "ed63b4803899c3719aeeba461e249c473e5b26f0",
-   "sha256": "06blk8parnpq3qi6y5628q3v59c8dyi41glb289a0l16248qwphk"
+   "commit": "51f22a68e23b87626d162c58a0afbc21ad22f210",
+   "sha256": "1gpv2vaci0m48fzn0sy7iwl1mnkkqc30bf05jjrqlpn9kpbjyf1p"
   },
   "stable": {
    "version": [
     3,
     0,
-    3
+    4
    ],
-   "commit": "ed63b4803899c3719aeeba461e249c473e5b26f0",
-   "sha256": "06blk8parnpq3qi6y5628q3v59c8dyi41glb289a0l16248qwphk"
+   "commit": "51f22a68e23b87626d162c58a0afbc21ad22f210",
+   "sha256": "1gpv2vaci0m48fzn0sy7iwl1mnkkqc30bf05jjrqlpn9kpbjyf1p"
   }
  },
  {
@@ -82949,8 +83019,8 @@
     20210104,
     2224
    ],
-   "commit": "3b8549cd414d4d7ee0168ab9917124133566d3db",
-   "sha256": "1jdr9rl90vs78pjdnxcl2igc1ll97ryxxgbyqxzkhbivixi4v87n"
+   "commit": "28783cd6b86b3cd41e51e6b2486173e2485a76cc",
+   "sha256": "0c9971l4xz2qm6pskad9fga6rcz72lyr2jfzwjxwhqx1v7ss46bc"
   },
   "stable": {
    "version": [
@@ -84715,8 +84785,8 @@
    "deps": [
     "cl-lib"
    ],
-   "commit": "acad4fb2cfe27feb0ecbe07e51c364bfa5ea4f47",
-   "sha256": "05mv85fn6vil8j8xizq0myd9hgy7h94cz89m6i0ia4qs2yf9c29g"
+   "commit": "ca6f778a3f1995600fc3d369bc636888812c80cc",
+   "sha256": "0y1yyp1amvr6v8nji19m7yvksw0pai8ajs73v2345dcdz51flpfc"
   },
   "stable": {
    "version": [
@@ -85926,10 +85996,10 @@
  },
  {
   "ename": "plain-theme",
-  "commit": "d25eb506b358a3c89c950e66200ea52fe3ca9133",
-  "sha256": "16i60lp0af15sw4fbsj37yd4hs6i212smili9mjaqgiai7wxqv4f",
+  "commit": "e170913006b93f4c235c403c5cde64d274b91e1f",
+  "sha256": "11hafn2wsj5dskf18q3jd6vqj20nhzii067ll8l38977c070qqlh",
   "fetcher": "github",
-  "repo": "abelianring/plain-theme",
+  "repo": "alpakido/plain-theme",
   "unstable": {
    "version": [
     20171124,
@@ -86572,15 +86642,15 @@
   "repo": "galaunay/poetry.el",
   "unstable": {
    "version": [
-    20201114,
-    1723
+    20211016,
+    834
    ],
    "deps": [
     "pyvenv",
     "transient"
    ],
-   "commit": "d5163fe065239bb7b46ed8b3ff3b85b1f3229af3",
-   "sha256": "0d84d2ysbb635d9riggvfnpck5qmijaybix3ian8r8ayymn7ajl4"
+   "commit": "5b9ef569d629d79820e73b5380e54e443ba90616",
+   "sha256": "1zk5ps9ax456400aa16hcjygpzq4mlhdnhv1d31yy4agqjql927h"
   },
   "stable": {
    "version": [
@@ -87471,11 +87541,11 @@
   "repo": "tumashu/posframe",
   "unstable": {
    "version": [
-    20210617,
-    42
+    20211025,
+    1411
    ],
-   "commit": "f97c4aff2c2c376ca62276d5597aa108546633a9",
-   "sha256": "18w06fdz63w2arwgbgbl9wghb9fin4cqpxnyajppyqk5lpnsn7iq"
+   "commit": "70ba4e77c114d980c0d87ed1f6b201188a3f8954",
+   "sha256": "048gykchqwfcxnkd3n8f8s1grqg6p2c4wfpj1lfa411k0r9xj8pf"
   },
   "stable": {
    "version": [
@@ -87566,14 +87636,14 @@
   "repo": "milkypostman/powerline",
   "unstable": {
    "version": [
-    20210527,
-    1953
+    20211022,
+    655
    ],
    "deps": [
     "cl-lib"
    ],
-   "commit": "cfba2aa9cfa190e7720900f01a946e1e78aac7e2",
-   "sha256": "1ljyp3a1dhak2h89yabjpf88037c7yhk4naxach1p86x3brwk68q"
+   "commit": "390a95fe5b71cfc20e18d034b4b35b5c159a83fc",
+   "sha256": "0n5fd38qqsj2m6m6dkm11ndk0blxnn5z5rdpb9blrni7p45d6z8b"
   },
   "stable": {
    "version": [
@@ -87822,15 +87892,15 @@
   "repo": "jscheid/prettier.el",
   "unstable": {
    "version": [
-    20210920,
-    1251
+    20211018,
+    955
    ],
    "deps": [
     "iter2",
     "nvm"
    ],
-   "commit": "da32141e78ae59023477d15d56b7a4fca632e5f5",
-   "sha256": "01q0kj6dkqbhy8khjl04a857mb6mpw5dwrhaf81d7jj4vjbldccy"
+   "commit": "485417c0677255249e944b1174225547e4c61c00",
+   "sha256": "17jh6xccqs4z2slj6c3hhdk29nv300d4lmvrgz9cn8cxrk157vcy"
   },
   "stable": {
    "version": [
@@ -87876,6 +87946,26 @@
    "sha256": "0g2bxa7mwfkc8navbi2w28rd4f4zqphxi13kwmd2p83g3wavd99v"
   }
  },
+ {
+  "ename": "prettify-math",
+  "commit": "d35f0bc3077fc53b3e91d8f4129373c10927ffab",
+  "sha256": "1w59kca9if3pnm5aavvkavk6fh97ayl6r4h3prhn4ib4fznxl7b4",
+  "fetcher": "git",
+  "url": "https://gitee.com/shaqxu/prettify-math.git",
+  "unstable": {
+   "version": [
+    20211024,
+    419
+   ],
+   "deps": [
+    "dash",
+    "jsonrpc",
+    "s"
+   ],
+   "commit": "cd5d24d96cf63a2eaea16d5bd616f14d10eac325",
+   "sha256": "16nbp2766yz8bcfakwghgypka8xf9vxq3m5pxwm8jjv2hb5bjcy9"
+  }
+ },
  {
   "ename": "pretty-hydra",
   "commit": "865917fcc75c4118afc89b8bcc20ebdb6302f15d",
@@ -88394,6 +88484,21 @@
    "sha256": "1igs3dr3j9lw8lyww1wp69v5i9k2ifvblmsh862vx7l6rvy98f5h"
   }
  },
+ {
+  "ename": "project-tab-groups",
+  "commit": "83ad01fa762ce395c9c83e83be4bd9d33d868c31",
+  "sha256": "1cbz4fxarch318qnw23gnnvj7if7904siy657n24fcflzfsaniqs",
+  "fetcher": "github",
+  "repo": "fritzgrabo/project-tab-groups",
+  "unstable": {
+   "version": [
+    20211018,
+    2252
+   ],
+   "commit": "f0a6c93c2cefdb781b6f1ef6628aff54aac35e7d",
+   "sha256": "1y8xzabh7n7p4g0b2zhv4z9n771skr1fpxfwlm0lia1g4c37rsyh"
+  }
+ },
  {
   "ename": "projectile",
   "commit": "ca7bf43ef8893bf04e9658390e306ef69e80a156",
@@ -88916,17 +89021,17 @@
     20211013,
     1726
    ],
-   "commit": "c01cd6ec794fd91b316cb236663c81eefa1efa4e",
-   "sha256": "1rqsg37dxglxddipfpph5xv6mlsh73hgy66vlirrvcs0ijiyjj8g"
+   "commit": "0707f2e7f556c8396d6027d0533ec3a56d1061db",
+   "sha256": "0nna3s41hgysa8p4x65nswpxs1fdk5k41gn8vsf0gmaidm6fnh05"
   },
   "stable": {
    "version": [
     3,
-    18,
-    1
+    19,
+    0
    ],
-   "commit": "0dab03ba7bc438d7ba3eac2b2c1eb39ed520f928",
-   "sha256": "0r6bzdlyqz2qgpfk3wcvxqmchwca4x4cnizqbxhyy3ivx6xb9wp4"
+   "commit": "17b30e96476be70b8773b2b807bab857fd3ceb39",
+   "sha256": "0rx4r4d7hqr0gi3v90jbkm2lnkj9p37dhgwx9d0w7kgh3rvr4i7g"
   }
  },
  {
@@ -89786,8 +89891,8 @@
   "repo": "dwcoates/pygn-mode",
   "unstable": {
    "version": [
-    20210922,
-    1338
+    20211021,
+    2325
    ],
    "deps": [
     "ivy",
@@ -89796,8 +89901,8 @@
     "tree-sitter-langs",
     "uci-mode"
    ],
-   "commit": "fed7b84350aab3aba27b0fca2ee53e4094307f7b",
-   "sha256": "1spkxz5ryq4gjqi37d2ci099ww2y1jzk8qv5vl1rzqnhb663hxkr"
+   "commit": "eb1da7e3eb5f5754b60d404b0e341206eebe19ca",
+   "sha256": "1nf5ihyppviwys3qay07v25f96jj5a2yr4qh1iygv2423y63q7gp"
   },
   "stable": {
    "version": [
@@ -89822,15 +89927,15 @@
   "repo": "tumashu/pyim",
   "unstable": {
    "version": [
-    20210803,
-    226
+    20211020,
+    612
    ],
    "deps": [
     "async",
     "xr"
    ],
-   "commit": "c2604a549b26b7a2125f986e9d34f0b58353336d",
-   "sha256": "1ikvg9qk4zzp3ch5glihdzhwhijs3vhrn6y1wc2d68h17j7li1gl"
+   "commit": "d110c46907e3e9b78106498c86193786e49b2897",
+   "sha256": "0ipz8pqqavzfmafbixakd82l4571jc0k9ay5idp3l7kmh4c6z3rd"
   },
   "stable": {
    "version": [
@@ -89992,8 +90097,8 @@
     20210411,
     1931
    ],
-   "commit": "ab775f6f4507a1f0cd9dab0fd027c2f08be06928",
-   "sha256": "0js9addqxk2dchgrjnz2wdxxp7sszq95zvga8j1igihx7w83xp7f"
+   "commit": "b6ca3b9d6f7ad42accdf90044628521bd711d1ec",
+   "sha256": "09y452zk3bk57piqdnyzb7nkp1h540h1sb2rl6cr9rhjwfk60zch"
   },
   "stable": {
    "version": [
@@ -90489,11 +90594,11 @@
   "repo": "ruediger/qrencode-el",
   "unstable": {
    "version": [
-    20211002,
-    1215
+    20211010,
+    1334
    ],
-   "commit": "eb2d5bad076b17a8c431200be7357460a7d3c088",
-   "sha256": "1y7xd2lr88z47s70xaxkd9zl3aqna2d87ad2ism3ywncb1sqmd24"
+   "commit": "fea4e6101f320a95f2a375a5c805911a788f20aa",
+   "sha256": "1dsigkg9zkymazgs24hjnn0f5ywvlxja2ycvqq13q0sb26qsh688"
   },
   "stable": {
    "version": [
@@ -90917,11 +91022,11 @@
   "repo": "greghendershott/racket-mode",
   "unstable": {
    "version": [
-    20211015,
-    1650
+    20211024,
+    1323
    ],
-   "commit": "46bb0bf29f6b2fb571374e1aaf4252bf5f54281f",
-   "sha256": "0hkshj2kf23pqnmwc6d1glcg7my402qqngcn4iliy89rp56xdgqs"
+   "commit": "5b6ac3ff995004bc055c1d33cc65a02558a10599",
+   "sha256": "1r5g9y573hrpgdqypaks3wmf322ff5pilfv2dm01ck9fkiy7rqy1"
   }
  },
  {
@@ -91337,20 +91442,20 @@
   "repo": "thiagoa/rbtagger",
   "unstable": {
    "version": [
-    20210814,
-    1656
+    20211019,
+    1454
    ],
-   "commit": "1cc5e965a221a5987ce0e075825d8002f0862f33",
-   "sha256": "03drdmjkmzsz1cd78k2crlzcvvqqx43dj892n9z52z8ia3c36dvk"
+   "commit": "339ac47fe2448e1d391c9f415c9f701ff999a4b0",
+   "sha256": "13idz1cvynj9y27mahayn33whr05sffa6yfbyzrzj0xk5gb3qrd0"
   },
   "stable": {
    "version": [
     0,
-    3,
+    4,
     4
    ],
-   "commit": "32d1df138a9b70530ec7a71dc85aa6e133a6cd95",
-   "sha256": "0bcd54pfy6sw95nc344ahpd2m7a7w6x2qf7badda2sil3bk6fcd1"
+   "commit": "339ac47fe2448e1d391c9f415c9f701ff999a4b0",
+   "sha256": "13idz1cvynj9y27mahayn33whr05sffa6yfbyzrzj0xk5gb3qrd0"
   }
  },
  {
@@ -92164,11 +92269,19 @@
   "repo": "minad/recursion-indicator",
   "unstable": {
    "version": [
-    20201219,
-    1739
+    20211017,
+    1727
+   ],
+   "commit": "5d98022dee5a5ba3343f1c26e28febc2f095912c",
+   "sha256": "1ksd8p98z5w7kaahwalsmxdb9zvyb1kcr32mcsjqbnxxzagld880"
+  },
+  "stable": {
+   "version": [
+    0,
+    2
    ],
-   "commit": "348030d5d65524b4f6a2dfad1d53f2ca92dbd49c",
-   "sha256": "1h96qy2741vsnrsnq5klxf2swm2kib7lfr3ni1rwsygib10hkqb5"
+   "commit": "5d98022dee5a5ba3343f1c26e28febc2f095912c",
+   "sha256": "1ksd8p98z5w7kaahwalsmxdb9zvyb1kcr32mcsjqbnxxzagld880"
   }
  },
  {
@@ -92826,14 +92939,14 @@
  },
  {
   "ename": "req-package",
-  "commit": "aa5bc1909f807ec03ad441d78013ba8626cd410a",
-  "sha256": "1zjhc6f9qcb3j72k1llp6vym25lxnvq1jgqgmnrjxxwc4fhxx595",
-  "fetcher": "gitlab",
+  "commit": "9bb31fb6eeb41a19b33a9edb86d8a0bd6c962042",
+  "sha256": "1dg670cp7gfb5w0lvyfk3f8b1ch104wd5ld12y568q4i5wkzhfcp",
+  "fetcher": "github",
   "repo": "edvorg/req-package",
   "unstable": {
    "version": [
-    20180122,
-    500
+    20180605,
+    1141
    ],
    "deps": [
     "dash",
@@ -92841,8 +92954,8 @@
     "log4e",
     "use-package"
    ],
-   "commit": "0c0ac7451149dac6bfda2adfe959d1df1c273de6",
-   "sha256": "0sx3kw1gpliifbc0gh2z1lvig68v3gwqjbj0izgn77js8kqxad84"
+   "commit": "a77da72931914ac5f3f64dc61fe9dc3522b2817e",
+   "sha256": "1z27s6f66922jm2nwl3kqwbhdq398d2y6s1sqm2l4f8xmijv2jyq"
   },
   "stable": {
    "version": [
@@ -94497,20 +94610,20 @@
   "repo": "rust-lang/rust-mode",
   "unstable": {
    "version": [
-    20210423,
-    1157
+    20211022,
+    1728
    ],
-   "commit": "494d59f92cbe12533eb89b202fc4f5342afcd543",
-   "sha256": "1g9hch2h3lqdx7ffabikl2ss98akhfpw5las6g5qwyj1l2lcrjbr"
+   "commit": "6e1004490f385d9410e53160204c0760b76b2230",
+   "sha256": "0b94l19grb2w5lmz908sqhv6qmmjg9516hjqcs69n2rk8khxcq18"
   },
   "stable": {
    "version": [
+    1,
     0,
-    5,
     0
    ],
-   "commit": "00177f542976601d7f114fed82caaa3daad7b177",
-   "sha256": "1f3nnl0d7p9b5cv1bpm0hj898qmr2psxfvmqr61bh684z7fgc045"
+   "commit": "d0c1ffa68d0ba0af0b35b761d2d73a2c1b4fc7a3",
+   "sha256": "08gz7wq1las3bqqs8qhmhmncax4j6kjnyxpfzslby3b1dkclc7ig"
   }
  },
  {
@@ -94544,8 +94657,8 @@
   "repo": "brotzeit/rustic",
   "unstable": {
    "version": [
-    20211014,
-    2241
+    20211018,
+    1934
    ],
    "deps": [
     "dash",
@@ -94553,13 +94666,14 @@
     "let-alist",
     "markdown-mode",
     "project",
+    "rust-mode",
     "s",
     "seq",
     "spinner",
     "xterm-color"
    ],
-   "commit": "4f25042b12a782c0acd87fc436de2a1a9140322e",
-   "sha256": "1aq79dijx62y1h8g5kgdbi5xh4w6wdq47m6g5w64c0rr2igziixg"
+   "commit": "d76d4128db2287ed5ff067634aac94970d99f438",
+   "sha256": "078g4ig74y4sy6ki07pkw8n2qivdv6ijwf72i55imw01scpm0k5x"
   }
  },
  {
@@ -95048,8 +95162,8 @@
     20200830,
     301
    ],
-   "commit": "dd7f6c0256ccfbd1e6efa6c06b9a12ef3565c29c",
-   "sha256": "0b5rkj75yxhcdbl7zy008g1n7lwivpnaz78434wb1ljn3l0s56yi"
+   "commit": "5532563a6707187a990409fd5deca3e01a220d24",
+   "sha256": "02664kfad9ahh8b3nlkp7fipkbn0ljryx2j2yx93kbaxi8lbq5zm"
   }
  },
  {
@@ -95175,11 +95289,11 @@
   "repo": "emacs-pe/scihub.el",
   "unstable": {
    "version": [
-    20201009,
+    20211020,
     420
    ],
-   "commit": "4f8852dc675fcf3d20ae6e945f4579890ed81de5",
-   "sha256": "1hgial1zp4i3m2bahy3hz5f8fkj87m1nc3xccavzgcpxrkkbksx6"
+   "commit": "d96c462e7f340f142ce3c5ffd31fa267223fd854",
+   "sha256": "0w8xlnpawkq580gc6cvxzln29x9v5g05ab7i8wwg1r5jhw9bjvgs"
   }
  },
  {
@@ -95432,11 +95546,11 @@
   "repo": "ideasman42/emacs-scroll-on-drag",
   "unstable": {
    "version": [
-    20211006,
-    1410
+    20211022,
+    523
    ],
-   "commit": "6d62a239a9a6295c9c519827019cde8c6c3658fa",
-   "sha256": "1q2hxnsd3an7v2411f86hsgl31m89aybzd7cb6d0x2s32zaqa9ql"
+   "commit": "d8582732d1eb03c7f6bba62f39ba66af365dde2c",
+   "sha256": "19w6hlwm92mp45hrskp324m6qfhqvnpbphgdgkkikdr9n7c8wfg8"
   }
  },
  {
@@ -96811,6 +96925,21 @@
    "sha256": "1nli26llyfkj1cz2dwn18c5pz1pnpz3866hapfibvdmwrg4z6cax"
   }
  },
+ {
+  "ename": "shelldon",
+  "commit": "c050177ae10500ecfc0e5d1859dec2d221c2fe99",
+  "sha256": "1v04y2nxyznymqflfqn2glax4pvsgg01grg1gzzgmjjdflxsmxq3",
+  "fetcher": "github",
+  "repo": "Overdr0ne/shelldon",
+  "unstable": {
+   "version": [
+    20211024,
+    2053
+   ],
+   "commit": "18875b02c43cf88738d25d9fa114aa7c3d905ed3",
+   "sha256": "1maz3adpkh1w0sxivy4fmhvh9a8giv91mbs23kxbc6zgjwnq0q0v"
+  }
+ },
  {
   "ename": "shelltest-mode",
   "commit": "af6dcd4fc0663a255bd85b247bbdf57d425efdb7",
@@ -97753,14 +97882,14 @@
   "repo": "laishulu/emacs-smart-input-source",
   "unstable": {
    "version": [
-    20201223,
-    547
+    20211016,
+    1144
    ],
    "deps": [
     "terminal-focus-reporting"
    ],
-   "commit": "f2d4031711714b100ec81aac321917c40cf20dc9",
-   "sha256": "1b3nav38g95iasm1shsmw2xbw2jkgf1djddaknywcff129faqb9f"
+   "commit": "237fb7029fde7c16a24d2231754d95190c1f03cd",
+   "sha256": "18fnvr7a6zai2nxnv8sq42lgwgfig6ygfkyvcnzn04x7yw7wigxg"
   }
  },
  {
@@ -97809,11 +97938,11 @@
   "repo": "dawranliou/sketch-themes",
   "unstable": {
    "version": [
-    20210826,
-    1816
+    20211022,
+    1915
    ],
-   "commit": "50fd9fe9caf24f42dc481560e1f41addc3a06dbb",
-   "sha256": "0j26a9q271cd8b6vcxs6iyn3a3xz210lgyszxb39715x8lvwhvvy"
+   "commit": "8083d2b3e7834c7e4531a6a7882ffa4058aee4c3",
+   "sha256": "0axdrscidpxr4zj88xj53zjfhd5jxbmsg4la4kwsk4krkywp6fm1"
   },
   "stable": {
    "version": [
@@ -98028,15 +98157,15 @@
   "repo": "slime/slime",
   "unstable": {
    "version": [
-    20211006,
-    1733
+    20211021,
+    807
    ],
    "deps": [
     "cl-lib",
     "macrostep"
    ],
-   "commit": "0470fc048fbd7987a25413be37f4e0efd93c204f",
-   "sha256": "1m46kkqhmgrfydjnh53a3xfk498829m39c60kkafv2qbz4p7mik8"
+   "commit": "1378aa718781ec6d359845f0116e12865261b2ca",
+   "sha256": "0h0bqmvwnddqj0b18kcmn990mmngpnq118h28w28lzr65aa33m2r"
   },
   "stable": {
    "version": [
@@ -98194,11 +98323,11 @@
   "repo": "Fuco1/slovak-holidays",
   "unstable": {
    "version": [
-    20200919,
-    1345
+    20211018,
+    1754
    ],
-   "commit": "4c6f635a2153ecb8f76d566d40ccb9d7b1d5fdc7",
-   "sha256": "05gjpmqxbbppxl2yag1c7shdld22grxqax4kinjs6ydkbd5mv5ai"
+   "commit": "bedd26dd45ca497c0028a11e94a905560fcdb2f1",
+   "sha256": "1g7g0kc36017scyi598x20p45qrj5zjczz2ma2gmlgkj33h3bygl"
   }
  },
  {
@@ -98508,11 +98637,11 @@
   "repo": "hrehfeld/emacs-smart-hungry-delete",
   "unstable": {
    "version": [
-    20170412,
-    1343
+    20211020,
+    1822
    ],
-   "commit": "7c1d56a92481594e14d40b5fdf6c48657a0108a0",
-   "sha256": "0mxaslx5823s68a8ggbbnmfk1jiswjvip5s4sg7ihfagnci72wni"
+   "commit": "78acd1f16fb99b66a6c9bd605a988c3c74280577",
+   "sha256": "0c4yrnngq1m5nwis5y26qf0mfp12qnargh7s4hd3wm5xl4n5369x"
   }
  },
  {
@@ -98684,8 +98813,8 @@
     20200909,
     1412
    ],
-   "commit": "dd52a3e1a7b043fb88f799827c7b3e39f60a14f1",
-   "sha256": "109iygijidw2wljc9i151zh4r0n6ivrakb2p4zdy9cml7dwk3lzk"
+   "commit": "2c140accd576062f69dbe7db1d43ba038b347b9b",
+   "sha256": "135vpzcazb16l99bdw2wnkjq0ysbdyws83w59ksapq5sq7gl9ll7"
   },
   "stable": {
    "version": [
@@ -99391,26 +99520,26 @@
   "repo": "md-arif-shaikh/soccer",
   "unstable": {
    "version": [
-    20211015,
-    934
+    20211023,
+    827
    ],
    "deps": [
     "dash"
    ],
-   "commit": "8547a36789be66ac32caf4c80a330e7bdf9bb5dd",
-   "sha256": "0kddpbha5mlih9rmygkxqm8gs9719ics749p18p2np02pvka3x06"
+   "commit": "d59b7196a62edb0e72eef52772eec42cab8baa45",
+   "sha256": "1hdp7lcr7pdary7qssf2na6a3n0ycijbx3z0ggk37gxzvz59jiv4"
   },
   "stable": {
    "version": [
     1,
-    1,
+    2,
     0
    ],
    "deps": [
     "dash"
    ],
-   "commit": "c486cad32f07db9bd55af08c6b4a6bb0cd481d67",
-   "sha256": "0gsd4mi1nddxn4z9jayi0fhn3bvk9rpj6615ssb5426k0zfhwjsz"
+   "commit": "d59b7196a62edb0e72eef52772eec42cab8baa45",
+   "sha256": "1hdp7lcr7pdary7qssf2na6a3n0ycijbx3z0ggk37gxzvz59jiv4"
   }
  },
  {
@@ -99715,11 +99844,11 @@
   "repo": "mssola/soria",
   "unstable": {
    "version": [
-    20210813,
-    912
+    20211025,
+    1535
    ],
-   "commit": "cc225f51ea724d8767f97249d8c6b3fc5182d331",
-   "sha256": "0k73skf3wmfzbiv6lfb7dlyb6icsk36q0sfz4zwq2fpr4s3qzp73"
+   "commit": "a111e7169405778d95f7a1e61a7d197ca1217edf",
+   "sha256": "130sz27mq3w0svv114qnwqjdbvrnljprab7v0acp5zwj9gqgwkk5"
   },
   "stable": {
    "version": [
@@ -100123,11 +100252,11 @@
   "repo": "alvinfrancis/spark",
   "unstable": {
    "version": [
-    20160415,
-    201
+    20211021,
+    1832
    ],
-   "commit": "0bf148c3ede3b31d56fd75f347cdd0b0eae60025",
-   "sha256": "1ykqr86j17mi95s08d9fp02d7ych1331b04dcqxzxnmpkhwngyj1"
+   "commit": "c9af24a169b1f1aeba175f1f8d51abda113639af",
+   "sha256": "0ap9xq77i7a3cbrz6xiydkzj5k0866jinfnpfa2551r93x06rdh1"
   }
  },
  {
@@ -100344,11 +100473,11 @@
   "repo": "ideasman42/emacs-spell-fu",
   "unstable": {
    "version": [
-    20211008,
-    106
+    20211025,
+    312
    ],
-   "commit": "f38bebefea9d23c2bd4293ecf7100211c1410cd4",
-   "sha256": "0wvg4c1z5y62icagfwl2vb329jprf6si804726mqka92zj4nnn77"
+   "commit": "74079bfbc37cddbd4161f883503bb190d885ae1e",
+   "sha256": "1k9jlhfgvgshhq4kiy87wg4fra70gmm95ws27bmqah8fld719jj8"
   }
  },
  {
@@ -100407,24 +100536,28 @@
   "repo": "Fuco1/sphinx-mode",
   "unstable": {
    "version": [
-    20180620,
-    915
+    20211021,
+    1444
    ],
    "deps": [
     "dash",
     "f"
    ],
-   "commit": "b5ac514e213459dcc57184086f10b5b6be3cecd8",
-   "sha256": "06r50n159g18fi03xyxzkv7zr6cvs29ly1yyrmyjl9m6dn97m9mc"
+   "commit": "9d4075c106fc837006394c4c803281383f2ec6f3",
+   "sha256": "0ngc0b4z0s25l85wk3b4f3ipxnzxl4caiava9kb6jsci0ylap98a"
   },
   "stable": {
    "version": [
-    0,
     1,
-    1
+    0,
+    0
    ],
-   "commit": "3d6e3059350593dc077f06f54c33869b9e28f7bc",
-   "sha256": "0l3a8swmf3sm54ayk2ahh1i5j1hf0hd822dfmx50kgwi4wpv48sp"
+   "deps": [
+    "dash",
+    "f"
+   ],
+   "commit": "9d4075c106fc837006394c4c803281383f2ec6f3",
+   "sha256": "0ngc0b4z0s25l85wk3b4f3ipxnzxl4caiava9kb6jsci0ylap98a"
   }
  },
  {
@@ -100444,10 +100577,10 @@
  },
  {
   "ename": "spiral",
-  "commit": "35763febad20f29320d459394f810668db6c3353",
-  "sha256": "074ymaksb3dgrsrdsi6xdlvigki5l2v66r8204xv50yc88z7l8qr",
+  "commit": "f454d98d219785c98dc9b17cf062ef22fece480d",
+  "sha256": "01jvrgc8wd308r3hwwn08dpyrank17353ybmabvzc90vzc1n0kcd",
   "fetcher": "github",
-  "repo": "Unrepl/spiral",
+  "repo": "volrath/spiral",
   "unstable": {
    "version": [
     20180223,
@@ -101651,11 +101784,11 @@
   "repo": "stepnem/stripes-el",
   "unstable": {
    "version": [
-    20200330,
-    2022
+    20211022,
+    2144
    ],
-   "commit": "7b1d501f44b697a0514ef6759fd126d65867f18d",
-   "sha256": "0mx7l751jiijrjnbn3y6awasjy2c7k4ndgjq5c455vzxrlcbwr25"
+   "commit": "5e7adbd6e19a2d362ba818fdb44ad7744d757df2",
+   "sha256": "0ikhgqwwfbx1zmbx2scvi9cx7wlzwq91pwjydj2vxsg7c03iadd8"
   },
   "stable": {
    "version": [
@@ -101730,11 +101863,11 @@
   "repo": "brianc/jade-mode",
   "unstable": {
    "version": [
-    20210908,
-    2121
+    20211019,
+    2113
    ],
-   "commit": "111460b056838854e470a6383041a99f843b93ee",
-   "sha256": "1v6j0658dch5v0ddkkgw99194jlh28p5cjvkcp6cabwjb7s4pvim"
+   "commit": "1ad7c51f3c6a6ae64550d9510c5e4e8470014375",
+   "sha256": "1n26jlvf0z7h5yq3w2pzznj43g5xknq1icg68pc0ysqdfm4nq51m"
   },
   "stable": {
    "version": [
@@ -101871,14 +102004,14 @@
   "url": "https://git.sr.ht/~amk/subsonic.el",
   "unstable": {
    "version": [
-    20211008,
-    1439
+    20211016,
+    940
    ],
    "deps": [
     "transient"
    ],
-   "commit": "de3d4539dd8dd33c9b9d1a982cfc47c452c612de",
-   "sha256": "0xhggrjq3f9wq5aq69ib2bny36295aw678avgdib2vp1bf9xd73n"
+   "commit": "a070cff3f802796dd0dbab4b2ebfbb9f05c36b0b",
+   "sha256": "12j0czk3hgpkm7sxpabwii67q2gfj97f51akhnysdzrm82yb4p60"
   },
   "stable": {
    "version": [
@@ -102181,11 +102314,11 @@
   "repo": "leafOfTree/svelte-mode",
   "unstable": {
    "version": [
-    20211011,
-    607
+    20211016,
+    652
    ],
-   "commit": "282acf8c01c37899955afe3dc32d9cbfb18065e2",
-   "sha256": "1kjnc7nl5kshy8wjppvjzavv94h4ynwas610g1xqbzfbpirsnz2p"
+   "commit": "6a1d4274af7f4c0f271f77bd96678c3dd1fa68e1",
+   "sha256": "058mxzcrxqzsax21bs50vysr4ia3jcig83xbns0vhziqpj220yl1"
   }
  },
  {
@@ -102434,26 +102567,26 @@
   "repo": "swift-emacs/swift-mode",
   "unstable": {
    "version": [
-    20211009,
-    635
+    20211017,
+    542
    ],
    "deps": [
     "seq"
    ],
-   "commit": "babe36ca93e72c34b2a3856d8fac7e3fc9884f21",
-   "sha256": "133r7isdnz7r7y7pbf239928kjmk9ps2i8zqnxnma9zcmncw88ld"
+   "commit": "e24626440ce350596f4c1676f6644437a0500bbd",
+   "sha256": "09pr8v78nz8nza9l4g87i0xfnp84rmjm2kq1ff6g4a6nisdxyfxm"
   },
   "stable": {
    "version": [
     8,
     4,
-    1
+    2
    ],
    "deps": [
     "seq"
    ],
-   "commit": "babe36ca93e72c34b2a3856d8fac7e3fc9884f21",
-   "sha256": "133r7isdnz7r7y7pbf239928kjmk9ps2i8zqnxnma9zcmncw88ld"
+   "commit": "e24626440ce350596f4c1676f6644437a0500bbd",
+   "sha256": "09pr8v78nz8nza9l4g87i0xfnp84rmjm2kq1ff6g4a6nisdxyfxm"
   }
  },
  {
@@ -102679,8 +102812,8 @@
     20210908,
     2121
    ],
-   "commit": "111460b056838854e470a6383041a99f843b93ee",
-   "sha256": "1v6j0658dch5v0ddkkgw99194jlh28p5cjvkcp6cabwjb7s4pvim"
+   "commit": "1ad7c51f3c6a6ae64550d9510c5e4e8470014375",
+   "sha256": "1n26jlvf0z7h5yq3w2pzznj43g5xknq1icg68pc0ysqdfm4nq51m"
   },
   "stable": {
    "version": [
@@ -102855,8 +102988,8 @@
   "repo": "countvajhula/symex.el",
   "unstable": {
    "version": [
-    20211006,
-    427
+    20211016,
+    51
    ],
    "deps": [
     "evil",
@@ -102868,8 +103001,8 @@
     "seq",
     "undo-tree"
    ],
-   "commit": "71b9ecd2802521f3d48808892ea3f6b5354f8151",
-   "sha256": "0hikl7i4p1g86awdr67pjxfwskifcvcz5b36ahrap7f2fhr10s6q"
+   "commit": "6dab41cf72fb5f25e0de30fde64fee960944a604",
+   "sha256": "1p8x7q1hf3bbblm43b4w3kns8ns6zjsz008x7pgvinqwi78a6nfs"
   },
   "stable": {
    "version": [
@@ -103732,15 +103865,15 @@
   "repo": "zevlg/telega.el",
   "unstable": {
    "version": [
-    20211014,
-    927
+    20211024,
+    712
    ],
    "deps": [
     "rainbow-identifiers",
     "visual-fill-column"
    ],
-   "commit": "744d3698dd27a58822b2edcd4fe9689a701d0c37",
-   "sha256": "1hciz2anrjjrm1nw1j657zgglg4ggf9pkzby96a41s7l6d1qi10a"
+   "commit": "a8ae6b54f047426778b4c72d315c45603c0eb24a",
+   "sha256": "1l6hzrr363l44g54idamcra3rn3wmlkfc545v8lq0rj3gnnpzkd6"
   },
   "stable": {
    "version": [
@@ -103820,11 +103953,11 @@
   "repo": "lassik/emacs-teletext",
   "unstable": {
    "version": [
-    20210312,
-    1951
+    20211016,
+    2156
    ],
-   "commit": "7ec1118b9e4a8663fe9ec933e9e13f7c2d57e986",
-   "sha256": "1ffnxb088kvr3g0kjjwr6hdxd20pmlbi52bhpla3phmyzl8vz38k"
+   "commit": "e6e4ad4231f916d69f34a389f0b4cede6e04c951",
+   "sha256": "06iv3y6ij484n2gx46yby0whb8q99h7gb40rwialravgbpfj4xw9"
   }
  },
  {
@@ -104838,18 +104971,18 @@
     20200212,
     1903
    ],
-   "commit": "9e70d608bf5f80e8ec0132953b91b7fa3d30ca26",
-   "sha256": "0x7hsy9v2py8b5i7pn8v5xymgjg8rixkmsxaxvvsbmr771blpkqm"
+   "commit": "e5e1e1c5506c1bd2c83a3296cacbbb89a045cf36",
+   "sha256": "0glraqhqvvhml8by829cvj5rs9qd674drz0i6jgcqr4kyvvwzw89"
   },
   "stable": {
    "version": [
     2021,
     10,
-    11,
+    25,
     0
    ],
-   "commit": "77016aea52af2156be7c8ebde55b821fe46b7849",
-   "sha256": "1lmh733m0anfny0izi2lc5njqaqdvr2z96lqfkyzsf0ln73ipb9b"
+   "commit": "adb281261e173ad5fa8d04db5bc52b221313f6f8",
+   "sha256": "1k7y24qkvcicmdw1f54ii777yy2qw5czzbyy4rb4aisfq8iygp45"
   }
  },
  {
@@ -104905,8 +105038,8 @@
    "deps": [
     "haskell-mode"
    ],
-   "commit": "5bc0b35756ab14af950aafa5f3d76bae568d3095",
-   "sha256": "13pryqrqk1y9qb5h2pg45hi62w17xnzrlrg471b6ga9r4zwn8vfz"
+   "commit": "15794a97222d45036749bc7ab3a82e81fed12e87",
+   "sha256": "181ixq71pldpivf5qkfyrgpjx1cw5smaagcpayjrdawwrkpfkrm9"
   },
   "stable": {
    "version": [
@@ -105154,11 +105287,11 @@
   "repo": "aimebertrand/timu-spacegrey-theme",
   "unstable": {
    "version": [
-    20210930,
-    1521
+    20211018,
+    2351
    ],
-   "commit": "e7655e95ad48418a3784de4e8a7dc45ed69540ed",
-   "sha256": "05bdavm4a1d0p176b8cnipv6byxlchbbp1fcma67ly5px4wxn0ld"
+   "commit": "653923cd419616dc1486abb919581a99e6d32539",
+   "sha256": "17y7rdb4bn9f44j5k8ixp1cbxn6prh67h4xim8hnypy7q2v4rl10"
   },
   "stable": {
    "version": [
@@ -105673,6 +105806,21 @@
    "sha256": "188cdgic25wrb4jdgdcj070a0pxsh3m0rd9d2r6i1s1n1nalrs6g"
   }
  },
+ {
+  "ename": "totp",
+  "commit": "9c50c8a6cf312696f4bfd4ac8c165b6932d06562",
+  "sha256": "1gfvdglxnmcxk3yggkd8ffb98qmpf2qh4139clwhjr94mpwr0qg9",
+  "fetcher": "github",
+  "repo": "juergenhoetzel/emacs-totp",
+  "unstable": {
+   "version": [
+    20211018,
+    1743
+   ],
+   "commit": "680b2c969823b91e0b35afbe2a35a610cb2fa26a",
+   "sha256": "17ylcrz7gw1hyq9ls5anz7ycd5y6f3j06jxr6i80hj5ccylzy82c"
+  }
+ },
  {
   "ename": "tox",
   "commit": "08a7433e16f2a9a2c04168600a9c99bc21c68ddf",
@@ -105917,17 +106065,17 @@
  },
  {
   "ename": "transient",
-  "commit": "ee7bfefdf4423d63706a6dcf128886ca6b514e6b",
-  "sha256": "04xkdspn475dlch5fcw21phhdhshxlbyznjbi0l7qk8snm130qpv",
+  "commit": "331370880770a0332c35a499ea3044820afb9967",
+  "sha256": "1splwjaf4w9cgmld5c4q7l4kgma8k4ydlgflq14dfpb5pnxcn0rc",
   "fetcher": "github",
   "repo": "magit/transient",
   "unstable": {
    "version": [
-    20211013,
-    2148
+    20211023,
+    2151
    ],
-   "commit": "45975c24e1ab08bb32e9bdc06f5c5efe7c256e16",
-   "sha256": "0prx06z35fdvwbn1k18khw74phvfsa64pfsh4kpyihldj2k5f69j"
+   "commit": "9e60c46f0728beca42e368d55de03e9c7ec62ddc",
+   "sha256": "0r33qf56rdlvf79cxkgymcv5l868xkbhz5smpsa5qms39rs97mna"
   },
   "stable": {
    "version": [
@@ -106307,8 +106455,8 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20211015,
-    1613
+    20211019,
+    1654
    ],
    "deps": [
     "ace-window",
@@ -106320,14 +106468,14 @@
     "pfuture",
     "s"
    ],
-   "commit": "6b71604773f852158f00596776a68a82fb2633bd",
-   "sha256": "0ik7wkv6w5vga29pmj8zzn3lq9a2ww26gkl380hmaak809in6k65"
+   "commit": "4fb0480ae6c110a74b7365fb59b84d31ca38ded2",
+   "sha256": "1v37c0gi2ijibvm5rf9pnk6mazbaiyiraqrqhxpqf6pn31wavcif"
   },
   "stable": {
    "version": [
     2,
     9,
-    3
+    4
    ],
    "deps": [
     "ace-window",
@@ -106339,8 +106487,8 @@
     "pfuture",
     "s"
    ],
-   "commit": "6b71604773f852158f00596776a68a82fb2633bd",
-   "sha256": "0ik7wkv6w5vga29pmj8zzn3lq9a2ww26gkl380hmaak809in6k65"
+   "commit": "cb48a2dc3077064d85aa14e9531b21e27b7183bd",
+   "sha256": "1g2fy2qkscqx01av92hpjbr6qld8s1gk59cdjbff8fm0vlx8xk2p"
   }
  },
  {
@@ -106358,21 +106506,21 @@
     "all-the-icons",
     "treemacs"
    ],
-   "commit": "6b71604773f852158f00596776a68a82fb2633bd",
-   "sha256": "0ik7wkv6w5vga29pmj8zzn3lq9a2ww26gkl380hmaak809in6k65"
+   "commit": "4fb0480ae6c110a74b7365fb59b84d31ca38ded2",
+   "sha256": "1v37c0gi2ijibvm5rf9pnk6mazbaiyiraqrqhxpqf6pn31wavcif"
   },
   "stable": {
    "version": [
     2,
     9,
-    3
+    4
    ],
    "deps": [
     "all-the-icons",
     "treemacs"
    ],
-   "commit": "6b71604773f852158f00596776a68a82fb2633bd",
-   "sha256": "0ik7wkv6w5vga29pmj8zzn3lq9a2ww26gkl380hmaak809in6k65"
+   "commit": "cb48a2dc3077064d85aa14e9531b21e27b7183bd",
+   "sha256": "1g2fy2qkscqx01av92hpjbr6qld8s1gk59cdjbff8fm0vlx8xk2p"
   }
  },
  {
@@ -106383,28 +106531,28 @@
   "repo": "Alexander-Miller/treemacs",
   "unstable": {
    "version": [
-    20211007,
-    1608
+    20211019,
+    1654
    ],
    "deps": [
     "evil",
     "treemacs"
    ],
-   "commit": "6b71604773f852158f00596776a68a82fb2633bd",
-   "sha256": "0ik7wkv6w5vga29pmj8zzn3lq9a2ww26gkl380hmaak809in6k65"
+   "commit": "4fb0480ae6c110a74b7365fb59b84d31ca38ded2",
+   "sha256": "1v37c0gi2ijibvm5rf9pnk6mazbaiyiraqrqhxpqf6pn31wavcif"
   },
   "stable": {
    "version": [
     2,
     9,
-    3
+    4
    ],
    "deps": [
     "evil",
     "treemacs"
    ],
-   "commit": "6b71604773f852158f00596776a68a82fb2633bd",
-   "sha256": "0ik7wkv6w5vga29pmj8zzn3lq9a2ww26gkl380hmaak809in6k65"
+   "commit": "cb48a2dc3077064d85aa14e9531b21e27b7183bd",
+   "sha256": "1g2fy2qkscqx01av92hpjbr6qld8s1gk59cdjbff8fm0vlx8xk2p"
   }
  },
  {
@@ -106421,20 +106569,20 @@
    "deps": [
     "treemacs"
    ],
-   "commit": "6b71604773f852158f00596776a68a82fb2633bd",
-   "sha256": "0ik7wkv6w5vga29pmj8zzn3lq9a2ww26gkl380hmaak809in6k65"
+   "commit": "4fb0480ae6c110a74b7365fb59b84d31ca38ded2",
+   "sha256": "1v37c0gi2ijibvm5rf9pnk6mazbaiyiraqrqhxpqf6pn31wavcif"
   },
   "stable": {
    "version": [
     2,
     9,
-    3
+    4
    ],
    "deps": [
     "treemacs"
    ],
-   "commit": "6b71604773f852158f00596776a68a82fb2633bd",
-   "sha256": "0ik7wkv6w5vga29pmj8zzn3lq9a2ww26gkl380hmaak809in6k65"
+   "commit": "cb48a2dc3077064d85aa14e9531b21e27b7183bd",
+   "sha256": "1g2fy2qkscqx01av92hpjbr6qld8s1gk59cdjbff8fm0vlx8xk2p"
   }
  },
  {
@@ -106453,22 +106601,22 @@
     "pfuture",
     "treemacs"
    ],
-   "commit": "6b71604773f852158f00596776a68a82fb2633bd",
-   "sha256": "0ik7wkv6w5vga29pmj8zzn3lq9a2ww26gkl380hmaak809in6k65"
+   "commit": "4fb0480ae6c110a74b7365fb59b84d31ca38ded2",
+   "sha256": "1v37c0gi2ijibvm5rf9pnk6mazbaiyiraqrqhxpqf6pn31wavcif"
   },
   "stable": {
    "version": [
     2,
     9,
-    3
+    4
    ],
    "deps": [
     "magit",
     "pfuture",
     "treemacs"
    ],
-   "commit": "6b71604773f852158f00596776a68a82fb2633bd",
-   "sha256": "0ik7wkv6w5vga29pmj8zzn3lq9a2ww26gkl380hmaak809in6k65"
+   "commit": "cb48a2dc3077064d85aa14e9531b21e27b7183bd",
+   "sha256": "1g2fy2qkscqx01av92hpjbr6qld8s1gk59cdjbff8fm0vlx8xk2p"
   }
  },
  {
@@ -106487,22 +106635,22 @@
     "persp-mode",
     "treemacs"
    ],
-   "commit": "6b71604773f852158f00596776a68a82fb2633bd",
-   "sha256": "0ik7wkv6w5vga29pmj8zzn3lq9a2ww26gkl380hmaak809in6k65"
+   "commit": "4fb0480ae6c110a74b7365fb59b84d31ca38ded2",
+   "sha256": "1v37c0gi2ijibvm5rf9pnk6mazbaiyiraqrqhxpqf6pn31wavcif"
   },
   "stable": {
    "version": [
     2,
     9,
-    3
+    4
    ],
    "deps": [
     "dash",
     "persp-mode",
     "treemacs"
    ],
-   "commit": "6b71604773f852158f00596776a68a82fb2633bd",
-   "sha256": "0ik7wkv6w5vga29pmj8zzn3lq9a2ww26gkl380hmaak809in6k65"
+   "commit": "cb48a2dc3077064d85aa14e9531b21e27b7183bd",
+   "sha256": "1g2fy2qkscqx01av92hpjbr6qld8s1gk59cdjbff8fm0vlx8xk2p"
   }
  },
  {
@@ -106521,22 +106669,22 @@
     "perspective",
     "treemacs"
    ],
-   "commit": "6b71604773f852158f00596776a68a82fb2633bd",
-   "sha256": "0ik7wkv6w5vga29pmj8zzn3lq9a2ww26gkl380hmaak809in6k65"
+   "commit": "4fb0480ae6c110a74b7365fb59b84d31ca38ded2",
+   "sha256": "1v37c0gi2ijibvm5rf9pnk6mazbaiyiraqrqhxpqf6pn31wavcif"
   },
   "stable": {
    "version": [
     2,
     9,
-    3
+    4
    ],
    "deps": [
     "dash",
     "perspective",
     "treemacs"
    ],
-   "commit": "6b71604773f852158f00596776a68a82fb2633bd",
-   "sha256": "0ik7wkv6w5vga29pmj8zzn3lq9a2ww26gkl380hmaak809in6k65"
+   "commit": "cb48a2dc3077064d85aa14e9531b21e27b7183bd",
+   "sha256": "1g2fy2qkscqx01av92hpjbr6qld8s1gk59cdjbff8fm0vlx8xk2p"
   }
  },
  {
@@ -106554,21 +106702,21 @@
     "projectile",
     "treemacs"
    ],
-   "commit": "6b71604773f852158f00596776a68a82fb2633bd",
-   "sha256": "0ik7wkv6w5vga29pmj8zzn3lq9a2ww26gkl380hmaak809in6k65"
+   "commit": "4fb0480ae6c110a74b7365fb59b84d31ca38ded2",
+   "sha256": "1v37c0gi2ijibvm5rf9pnk6mazbaiyiraqrqhxpqf6pn31wavcif"
   },
   "stable": {
    "version": [
     2,
     9,
-    3
+    4
    ],
    "deps": [
     "projectile",
     "treemacs"
    ],
-   "commit": "6b71604773f852158f00596776a68a82fb2633bd",
-   "sha256": "0ik7wkv6w5vga29pmj8zzn3lq9a2ww26gkl380hmaak809in6k65"
+   "commit": "cb48a2dc3077064d85aa14e9531b21e27b7183bd",
+   "sha256": "1g2fy2qkscqx01av92hpjbr6qld8s1gk59cdjbff8fm0vlx8xk2p"
   }
  },
  {
@@ -107157,11 +107305,11 @@
   "repo": "emacs-typescript/typescript.el",
   "unstable": {
    "version": [
-    20210921,
-    1849
+    20211022,
+    1051
    ],
-   "commit": "c9b22f5f338c4efa138a79d551c4cc4a9e9e7826",
-   "sha256": "0gvh52ms1kg8bjdgnq94fhnvg0h75vp5b97h9g2gcc6kys0r3qbj"
+   "commit": "13e6da6c5746187842d8ebb5323bf2d88d5759c2",
+   "sha256": "1vqx8nzjnjj4980yzlcn2bpph7rjmk0b7nblfspn8xp83iw3cd2m"
   },
   "stable": {
    "version": [
@@ -108373,9 +108521,9 @@
  },
  {
   "ename": "use-package-el-get",
-  "commit": "aca60522257353fbfd9d032f8c3cae7914d6bd36",
-  "sha256": "143vydssjxmkcgs661hz6nhg310r8qypn2a4vyxy5sb31wqcclzg",
-  "fetcher": "gitlab",
+  "commit": "7566d3d57203ab8483d6f7a0e6a10082f106ab80",
+  "sha256": "11n4142zcqpx4jqwrv6s6v2nd7zvfn4h6l4y3rm3v1mxvd9wb730",
+  "fetcher": "github",
   "repo": "edvorg/use-package-el-get",
   "unstable": {
    "version": [
@@ -108878,19 +109026,20 @@
   "repo": "muffinmad/emacs-vc-hgcmd",
   "unstable": {
    "version": [
-    20210608,
-    1030
+    20211021,
+    1704
    ],
-   "commit": "c00d792b34219a387832f8f9b4a689d7972f592a",
-   "sha256": "05gjyq4cpc79ipiyl3j263cw6mdbfxmh7wvsxsxavp21q588fb0y"
+   "commit": "d044448965d31ca8214f8bca48487e4d9b9d9a0f",
+   "sha256": "1nlaicza4ds325827ks5gb7zn0nc536k2chq8jwbq34ybvxi93wj"
   },
   "stable": {
    "version": [
     1,
-    14
+    14,
+    1
    ],
-   "commit": "12e102f8359095953e06ed17c7223cd6638e5cea",
-   "sha256": "1mm8lnwii53j32v54aahl8sf3ciwymrvc1rgy4nw2m7hcrnjsb78"
+   "commit": "d044448965d31ca8214f8bca48487e4d9b9d9a0f",
+   "sha256": "1nlaicza4ds325827ks5gb7zn0nc536k2chq8jwbq34ybvxi93wj"
   }
  },
  {
@@ -110209,16 +110358,16 @@
   "repo": "d12frosted/vulpea",
   "unstable": {
    "version": [
-    20210930,
-    527
+    20211023,
+    1716
    ],
    "deps": [
     "org",
     "org-roam",
     "s"
    ],
-   "commit": "b5cbe33c1891e8e1756da52ff911750c0da00f79",
-   "sha256": "1djc3gmy3xa1vj2g56la67lfvqzzwh86c4cd6qjvfw7xyizzk7a1"
+   "commit": "d6792e95c499a2ee85b0d8b11295b61777a46038",
+   "sha256": "08h26ki2j5nx5rxhgi6vxmxwpisg8d9vg8jsmcczlql2sfmsh8mj"
   },
   "stable": {
    "version": [
@@ -111554,27 +111703,6 @@
    "sha256": "0fqv63m8z5m5ghh4j8ccdnmgcdkvi4jqpg9z7lp17g4p9pq3xfjf"
   }
  },
- {
-  "ename": "widgetjs",
-  "commit": "78d7a15152f45a193384741fa00d0649c4bba91e",
-  "sha256": "0y5h1ag2m7w47l4nx4d18yz3fvd411rm1h5w7zz4xh67bnx4zyy1",
-  "fetcher": "github",
-  "repo": "foretagsplatsen/emacs-js",
-  "unstable": {
-   "version": [
-    20160719,
-    1504
-   ],
-   "deps": [
-    "js2-mode",
-    "js2-refactor",
-    "makey",
-    "s"
-   ],
-   "commit": "58a0e556b4b96e1d23082a7ec2e8c0d4183a1a24",
-   "sha256": "0nvyacv711bb56cj9zrja6svzwhmdw22qg1c1bwprnh4nig43a03"
-  }
- },
  {
   "ename": "wiki-nav",
   "commit": "baa49e7d2d5c07ebf77e7941c240b88fcfd0fc8b",
@@ -112806,168 +112934,6 @@
    "sha256": "16y13bwsfx4mm8p1n09f4443kh03hl7jvfvkbwdrm6dlbywiqq8m"
   }
  },
- {
-  "ename": "xah-css-mode",
-  "commit": "05eed39bae37cc8359d2cc678052cbbcc946e379",
-  "sha256": "1kkwfyf94v3ni3d4szy28v49p6f3hy8ww9mlris2vvgc726wy6hr",
-  "fetcher": "github",
-  "repo": "xahlee/xah-css-mode",
-  "unstable": {
-   "version": [
-    20211008,
-    707
-   ],
-   "commit": "eab9b2c6d7b06c23dcef23b0c1127d76ea7b09ba",
-   "error": [
-    "exited abnormally with code 1\n",
-    "",
-    "warning: unknown setting 'experimental-features'\nwarning: unable to download 'https://github.com/xahlee/xah-css-mode/archive/eab9b2c6d7b06c23dcef23b0c1127d76ea7b09ba.tar.gz': Couldn't resolve host name (6); retrying in 269 ms\nerror: unable to download 'https://github.com/xahlee/xah-css-mode/archive/eab9b2c6d7b06c23dcef23b0c1127d76ea7b09ba.tar.gz': HTTP error 404\n"
-   ]
-  }
- },
- {
-  "ename": "xah-elisp-mode",
-  "commit": "05eed39bae37cc8359d2cc678052cbbcc946e379",
-  "sha256": "0cl07hw1hd3hj7wrzkh20m8vcs7mqsajxjmnlbnk2yg927yyijij",
-  "fetcher": "github",
-  "repo": "xahlee/xah-elisp-mode",
-  "unstable": {
-   "version": [
-    20211008,
-    717
-   ],
-   "commit": "de43714d9d4993b744afc4829d2f29ad1e806342",
-   "error": [
-    "exited abnormally with code 1\n",
-    "",
-    "warning: unknown setting 'experimental-features'\nerror: unable to download 'https://github.com/xahlee/xah-elisp-mode/archive/de43714d9d4993b744afc4829d2f29ad1e806342.tar.gz': HTTP error 404\n"
-   ]
-  }
- },
- {
-  "ename": "xah-find",
-  "commit": "05eed39bae37cc8359d2cc678052cbbcc946e379",
-  "sha256": "1d3x9yhm7my3yhvgqnjxr2v28g5w1h4ri40sy6dqcx09bjf3jhyq",
-  "fetcher": "github",
-  "repo": "xahlee/xah-find",
-  "unstable": {
-   "version": [
-    20210925,
-    1648
-   ],
-   "commit": "4ac27d806b17d646cb46167da30b8163d31d5073",
-   "sha256": "1zww1ycn14jajav9cx71yxn4sdc1hbba9wis8f449ij03cvpbl7y"
-  }
- },
- {
-  "ename": "xah-fly-keys",
-  "commit": "05eed39bae37cc8359d2cc678052cbbcc946e379",
-  "sha256": "0bzfz8q7yd1jai0pgngxwjp82nsfx5ivn24cb20vc5r8hhzj17cs",
-  "fetcher": "github",
-  "repo": "xahlee/xah-fly-keys",
-  "unstable": {
-   "version": [
-    20211009,
-    1810
-   ],
-   "commit": "de43f45e5adc5342937a9bb66f5d00b2c02c16a7",
-   "sha256": "01wj3ii4lacns3ly8f0812sc53spvkqkwf9g7nqyda1laxqsgnic"
-  }
- },
- {
-  "ename": "xah-get-thing",
-  "commit": "05eed39bae37cc8359d2cc678052cbbcc946e379",
-  "sha256": "0m61bmfgqy19h4ivw655mqj547ga8hrpaswcp48hx00hx8mqzcvg",
-  "fetcher": "github",
-  "repo": "xahlee/xah-get-thing-or-selection",
-  "unstable": {
-   "version": [
-    20210909,
-    1528
-   ],
-   "commit": "9610142c9edbeb312f3c510af9e3ccfa85fb0014",
-   "sha256": "036gk93hkllhwl76y284c8nk39r6m1yfsjaj8wbmhgmqz4yidyqi"
-  }
- },
- {
-  "ename": "xah-lookup",
-  "commit": "05eed39bae37cc8359d2cc678052cbbcc946e379",
-  "sha256": "0z0h1myw6wmybyd0z2lw4l59vgm6q6kh492q77kf3s0fssc0facc",
-  "fetcher": "github",
-  "repo": "xahlee/lookup-word-on-internet",
-  "unstable": {
-   "version": [
-    20211008,
-    659
-   ],
-   "commit": "f9c3fda86930bebf718da6e39649500be5628cc5",
-   "error": [
-    "exited abnormally with code 1\n",
-    "",
-    "warning: unknown setting 'experimental-features'\nerror: unable to download 'https://github.com/xahlee/lookup-word-on-internet/archive/f9c3fda86930bebf718da6e39649500be5628cc5.tar.gz': HTTP error 404\n"
-   ]
-  }
- },
- {
-  "ename": "xah-math-input",
-  "commit": "05eed39bae37cc8359d2cc678052cbbcc946e379",
-  "sha256": "1afikjk46sjf97fb5fc8h63h7b9af010wxhsbpnmabsb4j72rx5a",
-  "fetcher": "github",
-  "repo": "xahlee/xah-math-input",
-  "unstable": {
-   "version": [
-    20210901,
-    207
-   ],
-   "commit": "e7aefa49d6335cac5c08c7aeb4f4837e2706ae9d",
-   "sha256": "0rkrz324l0gr1lm4nbwzlfl5cs8xh6dr2hh00shbkjby9fshy8b1"
-  }
- },
- {
-  "ename": "xah-reformat-code",
-  "commit": "05eed39bae37cc8359d2cc678052cbbcc946e379",
-  "sha256": "1sj407nbh4x586hvsq4ycr0ahhxin0wgfwdj0551cz8793wvjpzp",
-  "fetcher": "github",
-  "repo": "xahlee/xah-reformat-code",
-  "unstable": {
-   "version": [
-    20200913,
-    1701
-   ],
-   "commit": "c4682148759051b8c27f7be573981f8fc92447e9",
-   "sha256": "0kj0aj4vqfpxcn84fvl83wh5c96iw5hr1ycq50x65f0zkyxx59gv"
-  }
- },
- {
-  "ename": "xah-replace-pairs",
-  "commit": "05eed39bae37cc8359d2cc678052cbbcc946e379",
-  "sha256": "0r4aq9davh3ypzcjixr3aw9g659dhiblwbmcyhm8iqhkavcpqr1x",
-  "fetcher": "github",
-  "repo": "xahlee/xah-replace-pairs",
-  "unstable": {
-   "version": [
-    20210906,
-    1001
-   ],
-   "commit": "2ae97f13ced5a25881c7d7bca1804259403c1f80",
-   "sha256": "0akyld9fpzw5smgqnqsv7cbqpqah262y2cwpka1di4wdmz8sijdb"
-  }
- },
- {
-  "ename": "xahk-mode",
-  "commit": "05eed39bae37cc8359d2cc678052cbbcc946e379",
-  "sha256": "1bs12z7lnqlhm44hq0l98d0ka1bjgvm2yv97yivaj9akd53znca9",
-  "fetcher": "github",
-  "repo": "xahlee/xahk-mode.el",
-  "unstable": {
-   "version": [
-    20170821,
-    1107
-   ],
-   "commit": "02012b20603c00e3b2ef32159a690ed1e05d12c3",
-   "sha256": "09nakcfczb95vd48f8z77igmi1kbcblmgpzfzm9i7df4jcfkkh3c"
-  }
- },
  {
   "ename": "xbm-life",
   "commit": "20b2cc78b41a26e434b984943681fea774fd3c50",
@@ -113777,21 +113743,6 @@
    "sha256": "1xgqqgg4q3hrhiap8gmr8iifdr1mg4dl0j236b6alhrgmykbhimy"
   }
  },
- {
-  "ename": "yandex-weather",
-  "commit": "dda8b0cb26b8c58ad58d74171821208dc5bfe452",
-  "sha256": "0s9q861cm7qjzzdngk3xm78p2qd4rjbyihw6j92j9x6jdh3p7nd8",
-  "fetcher": "github",
-  "repo": "acme4j/yandex-weather.el",
-  "unstable": {
-   "version": [
-    20160311,
-    2037
-   ],
-   "commit": "6f823fd9e04ff9efb2aa65f333079e9f7e6e5b28",
-   "sha256": "0pw44klm8ldsdjphybzkknv8yh23xhzwg76w3d9cqs79jkd0rw8w"
-  }
- },
  {
   "ename": "yang-mode",
   "commit": "bb42ab9b5f118baaf6766c478046552b686981a1",
@@ -114411,10 +114362,10 @@
  },
  {
   "ename": "ytel",
-  "commit": "a3c6e6adb1a63534275f9d3d3d0fe0f5e85c549b",
-  "sha256": "0xafyxqps4dp44b4jmm69fa5d24df3fkyim7wa9ddgxkcqfl3mpx",
+  "commit": "447dac94507a1fd6791d08e0f8225c261d1fae2b",
+  "sha256": "0adxiw83rah9hln3k8gm6s7ks3xpqfknypjb9j51lxcabc7c1677",
   "fetcher": "github",
-  "repo": "gRastello/ytel",
+  "repo": "grastello/ytel",
   "unstable": {
    "version": [
     20200725,
@@ -114582,10 +114533,10 @@
  },
  {
   "ename": "zeno-theme",
-  "commit": "b0f1866eff58e706c9f97895bcb7c9cf08b104be",
-  "sha256": "0wf6xslnb2avxd4zr1285cb4flwkmwc6j9d8zikrjz7jx3l0xqib",
+  "commit": "8aef13a70809ee1fc00f0e8c2853936380b22422",
+  "sha256": "1hq3yx0l6v2wwgmmsq5c7h5chbila9flpvsr1a9fpq09lbq2yq7g",
   "fetcher": "github",
-  "repo": "1bharat/zeno-theme",
+  "repo": "zenobharat/zeno-theme",
   "unstable": {
    "version": [
     20181027,
