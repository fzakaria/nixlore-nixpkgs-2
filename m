From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kde/gear: 23.04.0 -> 23.04.1
Date: Fri, 12 May 2023 06:42:50 +0000
Message-ID: <231421.patch.5db8b55e2c10@nixpkgs.nixlore.dev>
In-Reply-To: <231421@nixpkgs.nixlore.dev>
References: <231421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231421/commits/5db8b55e2c10750caad1f3fa394df6981b35cbb7
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/fetch.sh |    2 +-
 pkgs/applications/kde/srcs.nix | 2048 ++++++++++++++++----------------
 2 files changed, 1025 insertions(+), 1025 deletions(-)

diff --git a/pkgs/applications/kde/fetch.sh b/pkgs/applications/kde/fetch.sh
index f5b3561bc3d2..4cc137822336 100644
--- a/pkgs/applications/kde/fetch.sh
+++ b/pkgs/applications/kde/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/release-service/23.04.0/src -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/release-service/23.04.1/src -A '*.tar.xz' )
diff --git a/pkgs/applications/kde/srcs.nix b/pkgs/applications/kde/srcs.nix
index 09fa4856ed93..25db29ad6499 100644
--- a/pkgs/applications/kde/srcs.nix
+++ b/pkgs/applications/kde/srcs.nix
@@ -4,2051 +4,2051 @@
 
 {
   akonadi = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/akonadi-23.04.0.tar.xz";
-      sha256 = "1kjf148mxlsq9gb1civic4vrgmv5izqp2nrlb7iv4hn76zbw6a75";
-      name = "akonadi-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/akonadi-23.04.1.tar.xz";
+      sha256 = "0khfg1pdz9kr7wyzq6n1b93v75x04nn6qz35yrx5h8ap5m384r9q";
+      name = "akonadi-23.04.1.tar.xz";
     };
   };
   akonadi-calendar = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/akonadi-calendar-23.04.0.tar.xz";
-      sha256 = "1nkc1vdsm5mc26hslm96f3pwcwd1wjra88a1s58rrbr0x1vcyn7f";
-      name = "akonadi-calendar-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/akonadi-calendar-23.04.1.tar.xz";
+      sha256 = "1wblc53xv0dyaqxfqz234f47rd9fv3pfxdk4jzw07sz3vq2vc0cf";
+      name = "akonadi-calendar-23.04.1.tar.xz";
     };
   };
   akonadi-calendar-tools = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/akonadi-calendar-tools-23.04.0.tar.xz";
-      sha256 = "1wav48zg9hxh9s80w3096v7528cyskqjr0hq8vizgs3vbhdkk0db";
-      name = "akonadi-calendar-tools-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/akonadi-calendar-tools-23.04.1.tar.xz";
+      sha256 = "1641sc6xr3pbsj47b62blz0gxqj1s1im9180jw1kd2zqsn86fpcx";
+      name = "akonadi-calendar-tools-23.04.1.tar.xz";
     };
   };
   akonadi-contacts = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/akonadi-contacts-23.04.0.tar.xz";
-      sha256 = "0fzqsx0j26hwn8nm55cnd4ibhisdn99g1w31kfkzvm13hw2idn5g";
-      name = "akonadi-contacts-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/akonadi-contacts-23.04.1.tar.xz";
+      sha256 = "02d7c9zmgrxwx1b7m8xdg64r85r1mf7yrr2qa5qv68h9fyz0df10";
+      name = "akonadi-contacts-23.04.1.tar.xz";
     };
   };
   akonadi-import-wizard = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/akonadi-import-wizard-23.04.0.tar.xz";
-      sha256 = "16ym0dsvrrrax3araz0626sh6yja2apw2hv2z4mg2yh2gzcccs89";
-      name = "akonadi-import-wizard-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/akonadi-import-wizard-23.04.1.tar.xz";
+      sha256 = "1xmv75b2hj761bi891ww6dmax0xcwjbzmmkvz9w3yvw1v90a5jjm";
+      name = "akonadi-import-wizard-23.04.1.tar.xz";
     };
   };
   akonadi-mime = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/akonadi-mime-23.04.0.tar.xz";
-      sha256 = "105pjp303jyc5x1j7d8cxvzr1snd50i0qhvnvb4yyzi7rv2pa4m9";
-      name = "akonadi-mime-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/akonadi-mime-23.04.1.tar.xz";
+      sha256 = "1yc5nk3cxc94rzjy9q70i4nrwx43lfkcp0p86akjqzkf0yp7cjyc";
+      name = "akonadi-mime-23.04.1.tar.xz";
     };
   };
   akonadi-notes = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/akonadi-notes-23.04.0.tar.xz";
-      sha256 = "0gzr9zcx1vyl8c273pb9mskfv6qxjyq2mq4kzkc19bhnk3w4zxn4";
-      name = "akonadi-notes-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/akonadi-notes-23.04.1.tar.xz";
+      sha256 = "0f0qp7a93bvnfzjnfsz2r0jl794kb4wbdgmzwyd7k4a64s2pzlj4";
+      name = "akonadi-notes-23.04.1.tar.xz";
     };
   };
   akonadi-search = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/akonadi-search-23.04.0.tar.xz";
-      sha256 = "18bg2qn041skiscqv63273g6hfz6nvl5dcjrnr8l51zc08wqkla6";
-      name = "akonadi-search-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/akonadi-search-23.04.1.tar.xz";
+      sha256 = "0lcwshcgy0mnq75kcf172sdniq0smjzqy46icqh7dfd98p9rwd68";
+      name = "akonadi-search-23.04.1.tar.xz";
     };
   };
   akonadiconsole = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/akonadiconsole-23.04.0.tar.xz";
-      sha256 = "018sdkd6fpca9jcdbapb9582ga3gzv4gxxp7yaxg3a5k03rmbp50";
-      name = "akonadiconsole-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/akonadiconsole-23.04.1.tar.xz";
+      sha256 = "1zy7lzha0fnj307h2im42lyp916cpb1nd1ixlag2n16zx01ibg6y";
+      name = "akonadiconsole-23.04.1.tar.xz";
     };
   };
   akregator = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/akregator-23.04.0.tar.xz";
-      sha256 = "0zh05vbrac59j9fwrsnva0445m6r3345dd96ljyxi5w312nhkv9f";
-      name = "akregator-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/akregator-23.04.1.tar.xz";
+      sha256 = "1m86sk5wjffyvzqzb86c7bvj6v7glmpkib4dvwrv6dyf80jgb9fl";
+      name = "akregator-23.04.1.tar.xz";
     };
   };
   alligator = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/alligator-23.04.0.tar.xz";
-      sha256 = "1zdm37bzbczd5149zynd6wxk51ipccmifr1if0km2igg5ajw687s";
-      name = "alligator-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/alligator-23.04.1.tar.xz";
+      sha256 = "08mc0kdkgkff7ksvwjrmy7h571qy0r48i7hi256z6yysvn31mj3h";
+      name = "alligator-23.04.1.tar.xz";
     };
   };
   analitza = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/analitza-23.04.0.tar.xz";
-      sha256 = "137iq0mwyiy007kbm78xv3szzmr7zp89pc80lajng5q76c6ynybx";
-      name = "analitza-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/analitza-23.04.1.tar.xz";
+      sha256 = "1c3liydmpwr64d1iv7m3mrq7v4xkcvl5w60mhw4z2mpzs0pqncpr";
+      name = "analitza-23.04.1.tar.xz";
     };
   };
   angelfish = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/angelfish-23.04.0.tar.xz";
-      sha256 = "06v9y3fn1i213rffvyrsj68pjpw76b5svlqvqvjkmp6q17rap543";
-      name = "angelfish-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/angelfish-23.04.1.tar.xz";
+      sha256 = "1x5fqa6i0043lyhh1pz34qmk8dnck43g0ikqcxwa0w4z279fdk46";
+      name = "angelfish-23.04.1.tar.xz";
     };
   };
   ark = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/ark-23.04.0.tar.xz";
-      sha256 = "1r9haddbzbqzngv7867v49rffmv0z9w56sbg37y9gi2w1834armf";
-      name = "ark-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/ark-23.04.1.tar.xz";
+      sha256 = "1d154gqnkg1rvmcwzzdcs3fca6al3rx5qjaqpy638cv7nafijlj8";
+      name = "ark-23.04.1.tar.xz";
     };
   };
   artikulate = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/artikulate-23.04.0.tar.xz";
-      sha256 = "0kd1grmbp9q2ax0bzay19xqlv1hb66s58rsxvlhjdyz9lcn6y7fl";
-      name = "artikulate-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/artikulate-23.04.1.tar.xz";
+      sha256 = "1gwgywam39bzfcnrc2z4q4j0flilzhjvb6lm6aanx6zjhfhqr4ni";
+      name = "artikulate-23.04.1.tar.xz";
     };
   };
   audiocd-kio = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/audiocd-kio-23.04.0.tar.xz";
-      sha256 = "11z7kdr4xi3361qds6glhs61i9szm08k2pi5bj07vd8rah5nigzy";
-      name = "audiocd-kio-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/audiocd-kio-23.04.1.tar.xz";
+      sha256 = "1ipkc5dajk9qbjf1awk9dgs5hqibbnhkzja9n4z66g5zslhhwa6n";
+      name = "audiocd-kio-23.04.1.tar.xz";
     };
   };
   audiotube = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/audiotube-23.04.0.tar.xz";
-      sha256 = "0lcxbsajdz34mnjchkbx8nj4iddyqhsjyclyfywknyn8w23vh8mi";
-      name = "audiotube-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/audiotube-23.04.1.tar.xz";
+      sha256 = "0plvvia88ac1kfp9rmlgpcviknfvymk4v61455pxd0pzn768iik0";
+      name = "audiotube-23.04.1.tar.xz";
     };
   };
   baloo-widgets = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/baloo-widgets-23.04.0.tar.xz";
-      sha256 = "15aw2ark1nh99adk49lcj33fpci8g6f9d610xkd77rr786g3pbjf";
-      name = "baloo-widgets-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/baloo-widgets-23.04.1.tar.xz";
+      sha256 = "0iypxszifvy2agqk0mv9w7ss7fm8dpqjaw65ckqpgfj6lyf1wih0";
+      name = "baloo-widgets-23.04.1.tar.xz";
     };
   };
   blinken = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/blinken-23.04.0.tar.xz";
-      sha256 = "03snnh5cdqcjga525bjl5hnnhwbgv9khpqq32z5v9glp97qddp2x";
-      name = "blinken-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/blinken-23.04.1.tar.xz";
+      sha256 = "1h86w9ds9dzkj9blx0ksrcyrnj8rwljdk25gw8fgxjp9xim2k370";
+      name = "blinken-23.04.1.tar.xz";
     };
   };
   bomber = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/bomber-23.04.0.tar.xz";
-      sha256 = "0lrg5agkkxm0xfjgid2y3vvrbyc73vayfd5y5bhmvcc9j4962dqy";
-      name = "bomber-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/bomber-23.04.1.tar.xz";
+      sha256 = "0z5fiqz6fr6pkxnck0q8xsmd66cd5a5s8967gy47xh88i4w75iq3";
+      name = "bomber-23.04.1.tar.xz";
     };
   };
   bovo = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/bovo-23.04.0.tar.xz";
-      sha256 = "1m7wf4mahcn41b3j6inil0wmwhazb96dbwky1czgplhvm3ijpv31";
-      name = "bovo-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/bovo-23.04.1.tar.xz";
+      sha256 = "0a3ixz5c1rlndxfmickpb3wmg8m25hnxina8h9mvbbp11zx5694v";
+      name = "bovo-23.04.1.tar.xz";
     };
   };
   calendarsupport = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/calendarsupport-23.04.0.tar.xz";
-      sha256 = "1jij2a8dqhski6m2rs0r2vpbyn4bpw9m8mysfj5bbn68dv3crw1a";
-      name = "calendarsupport-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/calendarsupport-23.04.1.tar.xz";
+      sha256 = "1h4m85fk5kah2nn91irs35nmf3zmgfq99ql3q7qzcbcbnyci0a12";
+      name = "calendarsupport-23.04.1.tar.xz";
     };
   };
   calindori = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/calindori-23.04.0.tar.xz";
-      sha256 = "0c14gbf3h50g049kl4npirrdb3x20sr23r2la2nbgb2x057b65x6";
-      name = "calindori-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/calindori-23.04.1.tar.xz";
+      sha256 = "1ki06m1l0vrszsk4dqfsx7g97id4wjk1ak5n8xpkr0kny82zkqjs";
+      name = "calindori-23.04.1.tar.xz";
     };
   };
   cantor = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/cantor-23.04.0.tar.xz";
-      sha256 = "19zw91v4snxh18l3n0i8mik8f1rczcd7n520m4rr7kay0v03p7j4";
-      name = "cantor-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/cantor-23.04.1.tar.xz";
+      sha256 = "0m7c2lhwyl6p4ajcy4lmv5wqqy6p3xn2phdav12qb953k5y0nh63";
+      name = "cantor-23.04.1.tar.xz";
     };
   };
   cervisia = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/cervisia-23.04.0.tar.xz";
-      sha256 = "00p4x68zrh6njnaz6pjd0ai3h4z3ax5ic8w195dcymkd1s4jfvdj";
-      name = "cervisia-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/cervisia-23.04.1.tar.xz";
+      sha256 = "1q3266ql16krhm46y729kn8m67i336bknyi54b8ax9n00pgsrsh7";
+      name = "cervisia-23.04.1.tar.xz";
     };
   };
   colord-kde = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/colord-kde-23.04.0.tar.xz";
-      sha256 = "1p4p7j6qswk99xzm99x1s2ci6qsvw38hnxzrp885cpfq85wkl02i";
-      name = "colord-kde-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/colord-kde-23.04.1.tar.xz";
+      sha256 = "03va1w2gdh42jnwpscb7660lmgxgpc913bz3kincpp0gzq269siw";
+      name = "colord-kde-23.04.1.tar.xz";
     };
   };
   dolphin = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/dolphin-23.04.0.tar.xz";
-      sha256 = "0l3c015z737l88m97rpp3nanrci5zvgzn96lhwsja2837f52cjfd";
-      name = "dolphin-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/dolphin-23.04.1.tar.xz";
+      sha256 = "1p856qfjfpaz6fxb8d0lvn4sd0qz6v558rkikq2glbfn0vxx04rq";
+      name = "dolphin-23.04.1.tar.xz";
     };
   };
   dolphin-plugins = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/dolphin-plugins-23.04.0.tar.xz";
-      sha256 = "1mnhmv7zrnai8ns06cwsdmj7afhsbq1d32vsqy3w8h37kh9di938";
-      name = "dolphin-plugins-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/dolphin-plugins-23.04.1.tar.xz";
+      sha256 = "1dfx7k82xh9wa5y6rv0i956nr1nz9rnwpjxgr8vxmg6h51fn08jr";
+      name = "dolphin-plugins-23.04.1.tar.xz";
     };
   };
   dragon = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/dragon-23.04.0.tar.xz";
-      sha256 = "1fx9r74y5hf1w8c9m3z7jk25l5sgx1gb8ji7pzpj7779igbw7if4";
-      name = "dragon-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/dragon-23.04.1.tar.xz";
+      sha256 = "1xn8mxqkm56dx9qizphvkd0xjg9xjbkhqpn50x26yvym6gsmz93w";
+      name = "dragon-23.04.1.tar.xz";
     };
   };
   elisa = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/elisa-23.04.0.tar.xz";
-      sha256 = "0qsdg1bp2l1nb8spla1g200swxncq7kli1qs0x5868gps0n5g1m0";
-      name = "elisa-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/elisa-23.04.1.tar.xz";
+      sha256 = "0fjkb057zm23rafv5zv0faj73538dm8ldq78rdxg3nm4hf72kaq3";
+      name = "elisa-23.04.1.tar.xz";
     };
   };
   eventviews = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/eventviews-23.04.0.tar.xz";
-      sha256 = "03a3yiyljiyzlwrxywyl3lp2fnzwdfs5fszvcmm3cw04ahzq7aqn";
-      name = "eventviews-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/eventviews-23.04.1.tar.xz";
+      sha256 = "04i24i2d95gmjhar5r8zpyff02615s2rvz2z5688d1lwjfdhkxnj";
+      name = "eventviews-23.04.1.tar.xz";
     };
   };
   falkon = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/falkon-23.04.0.tar.xz";
-      sha256 = "0x0jq3vr2w5fkqvbpvpw9zn072b9syf2yvxdy2kqn073x2yj86cz";
-      name = "falkon-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/falkon-23.04.1.tar.xz";
+      sha256 = "00lz04vr54yj35r0q12j4kdp1xayzqfyi3lsjplhmybd9lic0sy5";
+      name = "falkon-23.04.1.tar.xz";
     };
   };
   ffmpegthumbs = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/ffmpegthumbs-23.04.0.tar.xz";
-      sha256 = "0p3giicpp7a5vr7vq4lpsnan47g1k7s0v1jbiq6makjlyzch93fc";
-      name = "ffmpegthumbs-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/ffmpegthumbs-23.04.1.tar.xz";
+      sha256 = "0bza8md28d5gy0ykibr0zfhgq6fpkparb0z2axp40s1vk6h769fq";
+      name = "ffmpegthumbs-23.04.1.tar.xz";
     };
   };
   filelight = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/filelight-23.04.0.tar.xz";
-      sha256 = "09hg0n9bm9v22g48jmfhh69j9dl0a6y56aqgq2hyzbpfsw74baic";
-      name = "filelight-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/filelight-23.04.1.tar.xz";
+      sha256 = "0j73bbhqgy8ahjqy9pm0haqxalfpcb0w09kghvsyjvrxf7d0kh3q";
+      name = "filelight-23.04.1.tar.xz";
     };
   };
   ghostwriter = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/ghostwriter-23.04.0.tar.xz";
-      sha256 = "1ymwsg9a9x7a18kgir5ji76salll39llqkwsd4qwhnb4nfl7q31x";
-      name = "ghostwriter-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/ghostwriter-23.04.1.tar.xz";
+      sha256 = "0b4gpkh8k57fr8yawlcl5v1bbpfhbwkgk7cn747h3q54lfkq4wdc";
+      name = "ghostwriter-23.04.1.tar.xz";
     };
   };
   granatier = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/granatier-23.04.0.tar.xz";
-      sha256 = "0qp7d9hxzjqnr2ap9icbl99r33xn9d6yfzgi640bjri49607c1dh";
-      name = "granatier-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/granatier-23.04.1.tar.xz";
+      sha256 = "1r1vn88kkcrbjd8h81zwpwgxms8pxz8rcqdjv485yaa69lrph97h";
+      name = "granatier-23.04.1.tar.xz";
     };
   };
   grantlee-editor = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/grantlee-editor-23.04.0.tar.xz";
-      sha256 = "0mf2f08i1fabs3s23i1p0014c8rsphnksxq9r79rkmi96dzppg92";
-      name = "grantlee-editor-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/grantlee-editor-23.04.1.tar.xz";
+      sha256 = "0gykv9mf4z5kam03chwmhja58zm09w4fk7kk447bk9ssdn0psiaq";
+      name = "grantlee-editor-23.04.1.tar.xz";
     };
   };
   grantleetheme = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/grantleetheme-23.04.0.tar.xz";
-      sha256 = "15bkmgkkg2paanva0hwgq8dlbqh43041jjfvc454cms8rga64r2w";
-      name = "grantleetheme-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/grantleetheme-23.04.1.tar.xz";
+      sha256 = "1qg11pq5gaw896si8hka0lpqq0a29xhhs6n7scav8mrb725rd2mz";
+      name = "grantleetheme-23.04.1.tar.xz";
     };
   };
   gwenview = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/gwenview-23.04.0.tar.xz";
-      sha256 = "0355fsf5kaiv1p29qz7alp4n0gyzfcrji3ysn0k7blqv8ys82gdn";
-      name = "gwenview-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/gwenview-23.04.1.tar.xz";
+      sha256 = "1mdhr3z10lhscpd7d4bs1vy2ibvp78323ll5ijhsl3pjk5cp875i";
+      name = "gwenview-23.04.1.tar.xz";
     };
   };
   incidenceeditor = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/incidenceeditor-23.04.0.tar.xz";
-      sha256 = "0j0c06yr86l5pmjpsdq144sga31fap51z0f2bp565c89wiia24ci";
-      name = "incidenceeditor-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/incidenceeditor-23.04.1.tar.xz";
+      sha256 = "1l0ipc4vdyri1c72ybmcind6vcsm8gmwsy0s4mh8xgqs52m0w94z";
+      name = "incidenceeditor-23.04.1.tar.xz";
     };
   };
   itinerary = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/itinerary-23.04.0.tar.xz";
-      sha256 = "0zpac80f56bmy90jhv6iwa3qn0vb3kaijyc5imbw4iiqdv1z32j3";
-      name = "itinerary-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/itinerary-23.04.1.tar.xz";
+      sha256 = "1l0ab5vc9780fc5mk8sk44ryhd6mj8f314x262mgm5b9y5283wj9";
+      name = "itinerary-23.04.1.tar.xz";
     };
   };
   juk = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/juk-23.04.0.tar.xz";
-      sha256 = "0ij8galk8g8pcdy9ax4b6cyjrw6gpcwfka7fhj1jnzrxl5c2sbwq";
-      name = "juk-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/juk-23.04.1.tar.xz";
+      sha256 = "1z38kf7jiwm19qzi662q5l23g86afq61wyvjlfawny851iqxb283";
+      name = "juk-23.04.1.tar.xz";
     };
   };
   k3b = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/k3b-23.04.0.tar.xz";
-      sha256 = "0gh1ib5q8l41891ba1lw89xhsfpq90z9dnyzahq9n3850d0i4m4b";
-      name = "k3b-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/k3b-23.04.1.tar.xz";
+      sha256 = "0s4rbcvqrpjni03nd3njldsyhpvg5pypryjc9blqmr3id5fnkw9q";
+      name = "k3b-23.04.1.tar.xz";
     };
   };
   kaccounts-integration = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kaccounts-integration-23.04.0.tar.xz";
-      sha256 = "1676i8fw8cs8ibc09wni1054nm56nah1rqxygai7d8wwazvqq1ls";
-      name = "kaccounts-integration-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kaccounts-integration-23.04.1.tar.xz";
+      sha256 = "0lhfqcqvnw6vaszd1iyifljxx4fzwgikrhpwgavgx4nlkrrc9p05";
+      name = "kaccounts-integration-23.04.1.tar.xz";
     };
   };
   kaccounts-providers = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kaccounts-providers-23.04.0.tar.xz";
-      sha256 = "07kvahlnxgcqmnqb6yzgk2vxgk46y5h5qcfjlvara62vrwx82dyg";
-      name = "kaccounts-providers-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kaccounts-providers-23.04.1.tar.xz";
+      sha256 = "1vrzd924fl9sdr3kyr88mhr5dsk8avjg00h6jvq91cxl8n94r6wn";
+      name = "kaccounts-providers-23.04.1.tar.xz";
     };
   };
   kaddressbook = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kaddressbook-23.04.0.tar.xz";
-      sha256 = "0v69q1s1vwwqrifkwlrs28bbzyjf5dn0s20v0fadz9cq1mn7749w";
-      name = "kaddressbook-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kaddressbook-23.04.1.tar.xz";
+      sha256 = "1qmzz94q17ljrqm6qmm7jvgbi5ipw4y5s84cya4c2gw78yc0f323";
+      name = "kaddressbook-23.04.1.tar.xz";
     };
   };
   kajongg = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kajongg-23.04.0.tar.xz";
-      sha256 = "013p7smfsmdp6j7cwdca0n0616jyn8y2rrq3lxgv997ngb4bsc9h";
-      name = "kajongg-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kajongg-23.04.1.tar.xz";
+      sha256 = "1jpigjsy4k59kyvmn65qkcv2h5j3jrijjiv7ikxpmpj6fa4babvq";
+      name = "kajongg-23.04.1.tar.xz";
     };
   };
   kalarm = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kalarm-23.04.0.tar.xz";
-      sha256 = "0cd1b8jhnkizj9yy77gd0hz8r5ya8fqng91ggxc0xicqk4w4db9s";
-      name = "kalarm-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kalarm-23.04.1.tar.xz";
+      sha256 = "1skziiw85jizg5k1l0b0hq3l8kcasqmz1b7yi1zmw3n9jj36n11k";
+      name = "kalarm-23.04.1.tar.xz";
     };
   };
   kalendar = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kalendar-23.04.0.tar.xz";
-      sha256 = "0rl7yrknvbipn04f4rznqgddic3rhyxip5ljv3qmgis49gxk2qzf";
-      name = "kalendar-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kalendar-23.04.1.tar.xz";
+      sha256 = "1c5afrmfaci03wzrxv60mwsapcdn17sxqhhp07hfcv5xa6p7cf3p";
+      name = "kalendar-23.04.1.tar.xz";
     };
   };
   kalgebra = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kalgebra-23.04.0.tar.xz";
-      sha256 = "16pvs4qbwx7k7sz1wk7dl2p1d90clgzpcn9xg0vwqg9qzs7f31dl";
-      name = "kalgebra-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kalgebra-23.04.1.tar.xz";
+      sha256 = "0661g7nyv7hmjdmhf2xmslsx5iw7361ih7bavd9w22kpms18nqa6";
+      name = "kalgebra-23.04.1.tar.xz";
     };
   };
   kalk = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kalk-23.04.0.tar.xz";
-      sha256 = "1xhz1igya9b3g6p3xs90p6ax663biszh27i5biw954h2vjyx3csb";
-      name = "kalk-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kalk-23.04.1.tar.xz";
+      sha256 = "19lwd1q92h8km1fijgz4xk4vy57zaviylbhr5raxlp8ibfasnj4p";
+      name = "kalk-23.04.1.tar.xz";
     };
   };
   kalzium = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kalzium-23.04.0.tar.xz";
-      sha256 = "0vl17ni60q8y2rh8ihh9gvqq6f231aclvyiv110bqxhhlmy63jrp";
-      name = "kalzium-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kalzium-23.04.1.tar.xz";
+      sha256 = "1s8vifs56viiyghc7kvlmbjznwf9brq0q20qjavy9aiq4hnkffc3";
+      name = "kalzium-23.04.1.tar.xz";
     };
   };
   kamera = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kamera-23.04.0.tar.xz";
-      sha256 = "1a0x92xm9c62mvav2w7iymjyabzw34d6l5ia4p2aji761lynzghj";
-      name = "kamera-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kamera-23.04.1.tar.xz";
+      sha256 = "1z2sdh03hv22rva6v9csm3x54vajlg1p70r8y24fzj75hg83jlwa";
+      name = "kamera-23.04.1.tar.xz";
     };
   };
   kamoso = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kamoso-23.04.0.tar.xz";
-      sha256 = "1whj3h328vmnfxw4fn4g223sia17rjn81z670pi8fq318l76kf3a";
-      name = "kamoso-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kamoso-23.04.1.tar.xz";
+      sha256 = "06hwnashqnq6zag4ymwfk3ll3f7j7xxjqgqpvrvfxfag7fnzgar3";
+      name = "kamoso-23.04.1.tar.xz";
     };
   };
   kanagram = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kanagram-23.04.0.tar.xz";
-      sha256 = "1jhx5l0d15pajpw30v7gpxp9rlhg38sk8sm05lwmzvw41r5jqcas";
-      name = "kanagram-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kanagram-23.04.1.tar.xz";
+      sha256 = "0w830lhqpmi86n37gkg53j57l1ybwrgknginnyd19qlkajxx8v6d";
+      name = "kanagram-23.04.1.tar.xz";
     };
   };
   kapman = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kapman-23.04.0.tar.xz";
-      sha256 = "0d3078sy9zlnqfz1wdvyfcgf09awz3xajm9xyk4bcgk4viyb7748";
-      name = "kapman-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kapman-23.04.1.tar.xz";
+      sha256 = "1w2hfd1g1mncwzv3xmgl48flcpp2g42vw9r57rdncrslipincqm6";
+      name = "kapman-23.04.1.tar.xz";
     };
   };
   kapptemplate = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kapptemplate-23.04.0.tar.xz";
-      sha256 = "0yq3z8mfai1b1h4w59f0nzkr7sxh33cr1zmzmv02rp4i96bvm2ak";
-      name = "kapptemplate-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kapptemplate-23.04.1.tar.xz";
+      sha256 = "1as8nwpxfcaz4sf8l6mb4bbns1m2qja4aqvkplzz1avwhq3pw4p0";
+      name = "kapptemplate-23.04.1.tar.xz";
     };
   };
   kasts = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kasts-23.04.0.tar.xz";
-      sha256 = "0kqkx5i8yw0139kycxy51akrxxi2zikhvqcjzfnncn7pr8bkcpwq";
-      name = "kasts-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kasts-23.04.1.tar.xz";
+      sha256 = "0ih7mjgbvf8z68sn6ifnhdrmaccsgr9gff61901xwl14rpkqy46m";
+      name = "kasts-23.04.1.tar.xz";
     };
   };
   kate = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kate-23.04.0.tar.xz";
-      sha256 = "038w3kyca2dm498g3rg4dis1z8r2bqamq1z3lwvpkylq3x83772q";
-      name = "kate-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kate-23.04.1.tar.xz";
+      sha256 = "1w0piqxrbmcxpzga5gqiii2a03dqd58a8wac0vj40s3hx47lnf2w";
+      name = "kate-23.04.1.tar.xz";
     };
   };
   katomic = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/katomic-23.04.0.tar.xz";
-      sha256 = "16ym7c4w58krdxq0qplfyz9bifdbc5phz4dd69p4zwrl5bq7ibfk";
-      name = "katomic-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/katomic-23.04.1.tar.xz";
+      sha256 = "1a639yq1v2glhjmdcwb79mr36pdc12mjfraxzm1lijb8wz0pbxjz";
+      name = "katomic-23.04.1.tar.xz";
     };
   };
   kbackup = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kbackup-23.04.0.tar.xz";
-      sha256 = "1wzdkcnbqxzwwjvya7ii3fm65p0kmmbsbxpys9cwd5q4cjk9fjvc";
-      name = "kbackup-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kbackup-23.04.1.tar.xz";
+      sha256 = "08zb8hj5b1m0kvx82nz9dsaxzv6a1l7r3fhgbpbyzlrdlhlz79n8";
+      name = "kbackup-23.04.1.tar.xz";
     };
   };
   kblackbox = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kblackbox-23.04.0.tar.xz";
-      sha256 = "1qmkfvgnx9kmvb9cl3jkqpicwxgrvy6irpgbwwxnncphbcpchja9";
-      name = "kblackbox-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kblackbox-23.04.1.tar.xz";
+      sha256 = "0n98wisc0qz7jz7jx5vi20wjap5zxb119ppyfhvwv80z8z3ilcp4";
+      name = "kblackbox-23.04.1.tar.xz";
     };
   };
   kblocks = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kblocks-23.04.0.tar.xz";
-      sha256 = "04kxwsw9xm8a45ynz6ja0zzkgh4wy3kl9ryghhyklffy2q8q3w2j";
-      name = "kblocks-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kblocks-23.04.1.tar.xz";
+      sha256 = "10555jr2vgp3vgib1088w5sc2nv4wsfd986xylrgpd60gqkqz15k";
+      name = "kblocks-23.04.1.tar.xz";
     };
   };
   kbounce = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kbounce-23.04.0.tar.xz";
-      sha256 = "0mdzn74bbg11mzzmgfn7yd97qss8ciqb4cgwpj7y1z4br64k9ywr";
-      name = "kbounce-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kbounce-23.04.1.tar.xz";
+      sha256 = "0mj4jl69xf51y3rvz6w1srqk9v3ykbqfyk15aiavpaj9zlqwy7nv";
+      name = "kbounce-23.04.1.tar.xz";
     };
   };
   kbreakout = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kbreakout-23.04.0.tar.xz";
-      sha256 = "0i5a8zpj3kqcwm3w6ipb2y0030li487wr287ks0gam9wbgmsw2ck";
-      name = "kbreakout-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kbreakout-23.04.1.tar.xz";
+      sha256 = "158h4j5jfadm5j15a56hh430idds5ys1mmsnwih7d848xd7migks";
+      name = "kbreakout-23.04.1.tar.xz";
     };
   };
   kbruch = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kbruch-23.04.0.tar.xz";
-      sha256 = "0mgn7iylpsw2hcy2cqvs4s70jqnf1x0346r2zdsbfv1nzn5g8m3h";
-      name = "kbruch-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kbruch-23.04.1.tar.xz";
+      sha256 = "1vdw66qxn1q93w9ji5qiyl26ixdwc1pfvrr94jzblyyh4n7ynp5j";
+      name = "kbruch-23.04.1.tar.xz";
     };
   };
   kcachegrind = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kcachegrind-23.04.0.tar.xz";
-      sha256 = "1i1840imhh76rwxrw0f404da4k5mj48ra220j5v6hxfajicz88g7";
-      name = "kcachegrind-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kcachegrind-23.04.1.tar.xz";
+      sha256 = "1sklcai026ai8kqrmw6zf442zflsc8zkrcmylfibzwcvn6gngm4i";
+      name = "kcachegrind-23.04.1.tar.xz";
     };
   };
   kcalc = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kcalc-23.04.0.tar.xz";
-      sha256 = "0snsfzlw6nsn01lin9nqg8rpiqwldbsbhyh0l7nnp8lg7kab6sfj";
-      name = "kcalc-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kcalc-23.04.1.tar.xz";
+      sha256 = "0crnh0b9zksflrywjnq6ch7qbmch6nqwdiy5ixkhv89pbrmkajly";
+      name = "kcalc-23.04.1.tar.xz";
     };
   };
   kcalutils = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kcalutils-23.04.0.tar.xz";
-      sha256 = "0yakkg08190ynpxk3q0pbci6dqi3ifiwwvknwhggfla1z21xqqlv";
-      name = "kcalutils-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kcalutils-23.04.1.tar.xz";
+      sha256 = "0bf09sdfxp6k538086yfqg9c9093jszqnwv56d67gqa2w6wi5by6";
+      name = "kcalutils-23.04.1.tar.xz";
     };
   };
   kcharselect = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kcharselect-23.04.0.tar.xz";
-      sha256 = "08jdn9gnvpn3jqflkvk66a46m45n62cz83i2jvj0bfsq8binajs7";
-      name = "kcharselect-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kcharselect-23.04.1.tar.xz";
+      sha256 = "00p19r9ybbdbg7mj9jldjb003p1hv2v60xkpsy2r33q68sqjmgj2";
+      name = "kcharselect-23.04.1.tar.xz";
     };
   };
   kclock = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kclock-23.04.0.tar.xz";
-      sha256 = "17hw14rsv289ri40y0mc240znvyhkyw237qn7jsvg26y6llflxvx";
-      name = "kclock-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kclock-23.04.1.tar.xz";
+      sha256 = "0sxs434slvkc93n46n7sgmcahf5yr2ci00v5wj6hfmqwbkb8c795";
+      name = "kclock-23.04.1.tar.xz";
     };
   };
   kcolorchooser = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kcolorchooser-23.04.0.tar.xz";
-      sha256 = "0hlkr3haq998bqrp8hhidvizbvfp997wl4vb6v5k66x9r8jwz5ir";
-      name = "kcolorchooser-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kcolorchooser-23.04.1.tar.xz";
+      sha256 = "0agk945vmp0b7ywlyhrcjszspipr8j0s93pr5p8kvyw1ldl3z6pz";
+      name = "kcolorchooser-23.04.1.tar.xz";
     };
   };
   kcron = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kcron-23.04.0.tar.xz";
-      sha256 = "0nav7lw81v4nd83nrb7g4526zd31cxfc0ja4d6c35m731jycpd70";
-      name = "kcron-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kcron-23.04.1.tar.xz";
+      sha256 = "0nazn3656nqwlk6gzqvl5bhfxilqd0xa8mg2xwx8kn9lm7jn79i0";
+      name = "kcron-23.04.1.tar.xz";
     };
   };
   kde-dev-scripts = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kde-dev-scripts-23.04.0.tar.xz";
-      sha256 = "1018mlw151bsn9cbxkvalwqwv7r9gyysldzk6mv5xy0y0zvqr04n";
-      name = "kde-dev-scripts-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kde-dev-scripts-23.04.1.tar.xz";
+      sha256 = "01p5dc55ap54gfz6p7q579pz0sbcmr6xqc41dr1dc46fy4wrd9in";
+      name = "kde-dev-scripts-23.04.1.tar.xz";
     };
   };
   kde-dev-utils = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kde-dev-utils-23.04.0.tar.xz";
-      sha256 = "1hqwrx7qf9ff02yk2psn0zsmby3qh7mvlhsw39nnnqr6gy9kcgg2";
-      name = "kde-dev-utils-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kde-dev-utils-23.04.1.tar.xz";
+      sha256 = "06a8avax50lb8y65jsbfk6bmnby6cihswfx3g8jkq2k6jw8ksa81";
+      name = "kde-dev-utils-23.04.1.tar.xz";
     };
   };
   kde-inotify-survey = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kde-inotify-survey-23.04.0.tar.xz";
-      sha256 = "1g8xw6ir75la212mwp5pq3m99qc3x25sdh7hc6k4ilnsarxinn34";
-      name = "kde-inotify-survey-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kde-inotify-survey-23.04.1.tar.xz";
+      sha256 = "1m5x2v8b2wr74bmcga27dc51r3n8r4j27zc0z9nvgbm9baj902qf";
+      name = "kde-inotify-survey-23.04.1.tar.xz";
     };
   };
   kdebugsettings = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kdebugsettings-23.04.0.tar.xz";
-      sha256 = "0sycqjlm1109p2rp8079m9529i0zxjwsmvl1xyh40yw2wy5is5gy";
-      name = "kdebugsettings-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kdebugsettings-23.04.1.tar.xz";
+      sha256 = "18pqzrjp8yi874v5arkbr9rw0bg72mh54mlzinyyrjplrv783ihr";
+      name = "kdebugsettings-23.04.1.tar.xz";
     };
   };
   kdeconnect-kde = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kdeconnect-kde-23.04.0.tar.xz";
-      sha256 = "178139w3y9g9gnqjvjl6dmm3947n9ah2wbl7nwqfx26n7z8f1fl0";
-      name = "kdeconnect-kde-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kdeconnect-kde-23.04.1.tar.xz";
+      sha256 = "1i09gnbq74y1c7qcqgjzpa5ns4zai7wxsxggikz6ak58pvh382q7";
+      name = "kdeconnect-kde-23.04.1.tar.xz";
     };
   };
   kdeedu-data = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kdeedu-data-23.04.0.tar.xz";
-      sha256 = "0njslxdvk9b3h0mpkmck23v6zxy7cz6g42rh2qf1gmhgwkb8p2xg";
-      name = "kdeedu-data-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kdeedu-data-23.04.1.tar.xz";
+      sha256 = "17n33lbq1hw6dhrwlwv82a3wynz0g8asza16xi398bayavjlsndg";
+      name = "kdeedu-data-23.04.1.tar.xz";
     };
   };
   kdegraphics-mobipocket = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kdegraphics-mobipocket-23.04.0.tar.xz";
-      sha256 = "1hmh88ax4d5z12yaqnl39j29j7dz8n8nh783c3y9hh31hfikjy15";
-      name = "kdegraphics-mobipocket-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kdegraphics-mobipocket-23.04.1.tar.xz";
+      sha256 = "0hb9rhibh093gff3df58c6xwqd4s35rn75mqxmz3jikwnszsgpa8";
+      name = "kdegraphics-mobipocket-23.04.1.tar.xz";
     };
   };
   kdegraphics-thumbnailers = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kdegraphics-thumbnailers-23.04.0.tar.xz";
-      sha256 = "0qnm6v8bbpm6zfxnvg74f7a677i0jj5x2qfnmc0093ra81rligxx";
-      name = "kdegraphics-thumbnailers-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kdegraphics-thumbnailers-23.04.1.tar.xz";
+      sha256 = "1bp3dgg3kjhksnrjvp6i3nm73fkldn6j0fqa99s8zfbavdyx64a5";
+      name = "kdegraphics-thumbnailers-23.04.1.tar.xz";
     };
   };
   kdenetwork-filesharing = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kdenetwork-filesharing-23.04.0.tar.xz";
-      sha256 = "0hdw3cis6380l8vvj5gng18qxylpan2i74vq3v1byrdbpzp6f9wl";
-      name = "kdenetwork-filesharing-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kdenetwork-filesharing-23.04.1.tar.xz";
+      sha256 = "1hggmk79k1mfsf7l3sx05dh7iahdlfsgq6spidkl026ngmd21nwi";
+      name = "kdenetwork-filesharing-23.04.1.tar.xz";
     };
   };
   kdenlive = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kdenlive-23.04.0.tar.xz";
-      sha256 = "0slfqjpxkc2nlwshfsw7qrvpcrdhv9cxb69l8fwnxr8l4yv7v8gb";
-      name = "kdenlive-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kdenlive-23.04.1.tar.xz";
+      sha256 = "0jyhwyc1f2fnh2jn0hvhniav87mrda2y2zni1mlm1s0p038g2z4m";
+      name = "kdenlive-23.04.1.tar.xz";
     };
   };
   kdepim-addons = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kdepim-addons-23.04.0.tar.xz";
-      sha256 = "1m9785hy7lfwm4m3499c67vi1c6a23y5dcd5pskhaxg5ii4hdd4z";
-      name = "kdepim-addons-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kdepim-addons-23.04.1.tar.xz";
+      sha256 = "0k0hsj9a234hcy66ppj4alfdn4hnfsd4gfqj2533hh5jkkkki39d";
+      name = "kdepim-addons-23.04.1.tar.xz";
     };
   };
   kdepim-runtime = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kdepim-runtime-23.04.0.tar.xz";
-      sha256 = "0jbrg70949bqbx1mlfqqak21dg81jvbll6wpb0f4fmai4fj3kjvf";
-      name = "kdepim-runtime-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kdepim-runtime-23.04.1.tar.xz";
+      sha256 = "0wws45pi3n45jq67svmhwfxqqlr640dmya7jg83md08vsgvg1svl";
+      name = "kdepim-runtime-23.04.1.tar.xz";
     };
   };
   kdesdk-kio = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kdesdk-kio-23.04.0.tar.xz";
-      sha256 = "1bbrh0zyvkyxfb35hh3qdpnfqgjc1qdyc6z9mrn22bgjb73bd8iz";
-      name = "kdesdk-kio-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kdesdk-kio-23.04.1.tar.xz";
+      sha256 = "1qrffia117vrrb4fpg5s39yjdfjjz6iyjybrr2hh8pc9w10q6rkp";
+      name = "kdesdk-kio-23.04.1.tar.xz";
     };
   };
   kdesdk-thumbnailers = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kdesdk-thumbnailers-23.04.0.tar.xz";
-      sha256 = "1zb341mwra444bg4bgn1dr9kb9di66hv7kr60pvmdkbf8nqk7q6y";
-      name = "kdesdk-thumbnailers-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kdesdk-thumbnailers-23.04.1.tar.xz";
+      sha256 = "18p5h0nmpj1ip8ccfm6hajs3b992ara6k1g0dh1wx14hcd1cxvib";
+      name = "kdesdk-thumbnailers-23.04.1.tar.xz";
     };
   };
   kdev-php = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kdev-php-23.04.0.tar.xz";
-      sha256 = "0zjbv33c8f9z0mcij7r6jm4q41n98c6m2k91dxxhvalvygrxslmy";
-      name = "kdev-php-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kdev-php-23.04.1.tar.xz";
+      sha256 = "1v4zkzsm9ikq1x3z90mc24243aqjmfr7gmnnbj1warvagm26fv5x";
+      name = "kdev-php-23.04.1.tar.xz";
     };
   };
   kdev-python = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kdev-python-23.04.0.tar.xz";
-      sha256 = "0rldq0x019vbp2r490bamqv8cl64zxi15xl3piczqivw01wjvnv5";
-      name = "kdev-python-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kdev-python-23.04.1.tar.xz";
+      sha256 = "0kn8bdb6sgcgp48rm1sgzbjrhvr6kiy4jpckp3qmrlnijl6hkl18";
+      name = "kdev-python-23.04.1.tar.xz";
     };
   };
   kdevelop = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kdevelop-23.04.0.tar.xz";
-      sha256 = "1l5lpmd3q0b5h0r4mfmp3fxmc4hv2hhy8cilzzig5gb8xj3x27wd";
-      name = "kdevelop-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kdevelop-23.04.1.tar.xz";
+      sha256 = "15rjcp9yzzh1ls8bzylcvy25rl38zbxv3dckvhyl9njg4sqdklv3";
+      name = "kdevelop-23.04.1.tar.xz";
     };
   };
   kdf = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kdf-23.04.0.tar.xz";
-      sha256 = "1cksxdm63y0k4vkyvjmrwrzmbh4zf6k90bazmrhl1nmhla5lcvnf";
-      name = "kdf-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kdf-23.04.1.tar.xz";
+      sha256 = "1b43izzasbw4nmin314ayrbs0cl0ha1mbmc8hp0vjiic7m33i679";
+      name = "kdf-23.04.1.tar.xz";
     };
   };
   kdialog = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kdialog-23.04.0.tar.xz";
-      sha256 = "1binhhlj3wazkiyy6sa9vxwqcn2q607gagi97w94sl4in6yim8sa";
-      name = "kdialog-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kdialog-23.04.1.tar.xz";
+      sha256 = "0gypmx95df4xdshdlfvcaxhrryf41kym1aq1jrvg3grkmqdyxmw8";
+      name = "kdialog-23.04.1.tar.xz";
     };
   };
   kdiamond = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kdiamond-23.04.0.tar.xz";
-      sha256 = "1zxdaqyskqr247yd2850y68difr3wmxik6wn5jx5g65wpi5jimqd";
-      name = "kdiamond-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kdiamond-23.04.1.tar.xz";
+      sha256 = "021m71m1vfkmy93kj5pg8q8yxwicgfxqsbvdw5r8g1igmd54db82";
+      name = "kdiamond-23.04.1.tar.xz";
     };
   };
   keditbookmarks = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/keditbookmarks-23.04.0.tar.xz";
-      sha256 = "12jmqccr8j1kn2mxs3gc7ymvdb4q4lrg4vxrxfgf73dchp69c0nx";
-      name = "keditbookmarks-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/keditbookmarks-23.04.1.tar.xz";
+      sha256 = "0cc2fnin1i70ldhl6g2xv36n80s02dl99ga18ykhx4dx4c37q26d";
+      name = "keditbookmarks-23.04.1.tar.xz";
     };
   };
   keysmith = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/keysmith-23.04.0.tar.xz";
-      sha256 = "19vliz3v8ba9i5v8zx5x001xj51z38cfzsap4b1vmyvhni7pywg8";
-      name = "keysmith-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/keysmith-23.04.1.tar.xz";
+      sha256 = "06qmp1qgv5axaf3fc5ir5yfpjxpdv0aqd5p78pwsqn3k2h3262cf";
+      name = "keysmith-23.04.1.tar.xz";
     };
   };
   kfind = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kfind-23.04.0.tar.xz";
-      sha256 = "1ssc6vslqad56wbfqygws78qvqyzh453crh0vmxrls7dx0vz61p8";
-      name = "kfind-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kfind-23.04.1.tar.xz";
+      sha256 = "07ar25hk4ah29ljq3q3mdbxmqiks80z9yjq5hc6fbjw6yy3gbzb1";
+      name = "kfind-23.04.1.tar.xz";
     };
   };
   kfloppy = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kfloppy-23.04.0.tar.xz";
-      sha256 = "0rjz3lw13d9yx0s994fm4lhzb3h3fzcfgxkisjrmgi4dq7x4psd9";
-      name = "kfloppy-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kfloppy-23.04.1.tar.xz";
+      sha256 = "0cydxyfj6nz4mm9qq9igx542dr3z37mzl0hw7l35sdryr8j9qhif";
+      name = "kfloppy-23.04.1.tar.xz";
     };
   };
   kfourinline = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kfourinline-23.04.0.tar.xz";
-      sha256 = "1dic48qy2ppapxy8pn819x0wb6b5hmyp3wlqyqz4a5zsqhz170yc";
-      name = "kfourinline-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kfourinline-23.04.1.tar.xz";
+      sha256 = "0wdsxklk9ijwma81h89n0sgzgcg6sbbm33d3ylq9gvjfzbzm5857";
+      name = "kfourinline-23.04.1.tar.xz";
     };
   };
   kgeography = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kgeography-23.04.0.tar.xz";
-      sha256 = "10mmfpmpazmh7qln1y891h33asqbfrkgpascpi8wyfcfsf1cjgvz";
-      name = "kgeography-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kgeography-23.04.1.tar.xz";
+      sha256 = "10fngaassp6z9v14zmcl757lq77nrr51ax09sa3g0fihgdv5nwf5";
+      name = "kgeography-23.04.1.tar.xz";
     };
   };
   kget = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kget-23.04.0.tar.xz";
-      sha256 = "1wj500xkhlq5kcqnlnn04x3j30p0z1pm7fjpq9j8l64nv3rb451b";
-      name = "kget-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kget-23.04.1.tar.xz";
+      sha256 = "0vmns0z3319di8ymjl1cswl99kaym8rbsdc2hvzf0mwkhkj987vq";
+      name = "kget-23.04.1.tar.xz";
     };
   };
   kgoldrunner = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kgoldrunner-23.04.0.tar.xz";
-      sha256 = "13wvxvjlqxni6kr3n7fsxy17s9cxylnwj2jwbnayhsp8n971gb2h";
-      name = "kgoldrunner-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kgoldrunner-23.04.1.tar.xz";
+      sha256 = "14xzqlx5v7r47mkrf8c23aa4lldqs6zi4xyfh97hy2v0n7kxlc5n";
+      name = "kgoldrunner-23.04.1.tar.xz";
     };
   };
   kgpg = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kgpg-23.04.0.tar.xz";
-      sha256 = "11qh9h65ww419cv4cj9ypbdfmbp783ybjjswsll0kv95r5myz18b";
-      name = "kgpg-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kgpg-23.04.1.tar.xz";
+      sha256 = "02k8x8q8s77yz2f54b9zag0nvi5c2xkjk70nvblg45rn01sqj03i";
+      name = "kgpg-23.04.1.tar.xz";
     };
   };
   khangman = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/khangman-23.04.0.tar.xz";
-      sha256 = "18dqgkylxyicr4d2ycpjy9ap2r4pz69m9zpvpj3mhx51qywb8cd2";
-      name = "khangman-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/khangman-23.04.1.tar.xz";
+      sha256 = "1ir693gr8606p3hj4a81f0pzs98k3hdxwhh6pmq8hprvwl2rpdgj";
+      name = "khangman-23.04.1.tar.xz";
     };
   };
   khelpcenter = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/khelpcenter-23.04.0.tar.xz";
-      sha256 = "1gxm6fm0hr99mb7jphb4hx80k8n8jx8frrawnkw9nwkq0815vq5n";
-      name = "khelpcenter-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/khelpcenter-23.04.1.tar.xz";
+      sha256 = "15f8d55jx9xvxg46z5z6lq913c8afz6djy6vv0hqa5fqzkjw23gz";
+      name = "khelpcenter-23.04.1.tar.xz";
     };
   };
   kidentitymanagement = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kidentitymanagement-23.04.0.tar.xz";
-      sha256 = "167hzf079qi13siy36g4ljjfzirh1182ra63z4lsvpi4sh7nva2r";
-      name = "kidentitymanagement-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kidentitymanagement-23.04.1.tar.xz";
+      sha256 = "0fp2316b26hhhc5y92h08kqcdnmg46h885mcimv4nmk3dq3sirp4";
+      name = "kidentitymanagement-23.04.1.tar.xz";
     };
   };
   kig = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kig-23.04.0.tar.xz";
-      sha256 = "0rb2qfh9l16nk8yfg1xzlc5nf0vdh9mrxi3804h0xcy0ck081np4";
-      name = "kig-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kig-23.04.1.tar.xz";
+      sha256 = "0m30zvcmx3ay9ac0zypfzsq95dasam58lipxb3y7wisrf3qpgvqf";
+      name = "kig-23.04.1.tar.xz";
     };
   };
   kigo = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kigo-23.04.0.tar.xz";
-      sha256 = "0348lmd84gv5qz2d0pk2wrhmkam14737016hdxn8fm1g14q81qgq";
-      name = "kigo-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kigo-23.04.1.tar.xz";
+      sha256 = "1kk05hzvgp2bzlqkc92kigr21yxl908pys17dmjpll5rriprfrmc";
+      name = "kigo-23.04.1.tar.xz";
     };
   };
   killbots = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/killbots-23.04.0.tar.xz";
-      sha256 = "0fpsxs10vx65wk48iskmf3x3spf1zcpjg710lm50anwakc2v4kzp";
-      name = "killbots-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/killbots-23.04.1.tar.xz";
+      sha256 = "0c3lqyw919gpihvx4k9irn4c1kin08glqpqwqkgy34vafyp0661b";
+      name = "killbots-23.04.1.tar.xz";
     };
   };
   kimagemapeditor = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kimagemapeditor-23.04.0.tar.xz";
-      sha256 = "0fagwdhm706lnyrj8q0przpvzas6xsajwwvc2gr3gfc12f2mgv3b";
-      name = "kimagemapeditor-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kimagemapeditor-23.04.1.tar.xz";
+      sha256 = "0dnd2dsisid19jq36nh57a508m6208z4s14ij50y760pd80ikzqq";
+      name = "kimagemapeditor-23.04.1.tar.xz";
     };
   };
   kimap = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kimap-23.04.0.tar.xz";
-      sha256 = "0r5izw3rscmynj72f7a6v3ra5mi6vgw24scvmak6h8ya4zwhzhk4";
-      name = "kimap-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kimap-23.04.1.tar.xz";
+      sha256 = "0rhnhh7wdzai81xic1fx2jk8mcb3n9mmlrxv2hin3zrn7a6v2qh5";
+      name = "kimap-23.04.1.tar.xz";
     };
   };
   kio-admin = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kio-admin-23.04.0.tar.xz";
-      sha256 = "1s5a21biixvcfsdfasfqpig54waifzcyds5w99in1zxd59kg7qwi";
-      name = "kio-admin-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kio-admin-23.04.1.tar.xz";
+      sha256 = "15bcl2idcd42sbhj5w1dp4z3p205y1d8x9z3rbwsbgaxzdr3hv6x";
+      name = "kio-admin-23.04.1.tar.xz";
     };
   };
   kio-extras = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kio-extras-23.04.0.tar.xz";
-      sha256 = "1lb0gfyyqs5d7xxvzxg4x0q063q04jf3zgmc0cn9qq3d4xj73f8d";
-      name = "kio-extras-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kio-extras-23.04.1.tar.xz";
+      sha256 = "1n9a33zma7n5sljwmb7jfgl5xwq5k6773x17bjw6fmx9z626nw6q";
+      name = "kio-extras-23.04.1.tar.xz";
     };
   };
   kio-gdrive = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kio-gdrive-23.04.0.tar.xz";
-      sha256 = "0hjlbdw7cm75hrj5nxxfjn2fxscjqrs9chz2cc4wkk40sf5fx61r";
-      name = "kio-gdrive-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kio-gdrive-23.04.1.tar.xz";
+      sha256 = "0019bw8bhm9h787q87lhjw6b8bib7p59cww16d7ibiixkrmzkcx9";
+      name = "kio-gdrive-23.04.1.tar.xz";
     };
   };
   kio-zeroconf = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kio-zeroconf-23.04.0.tar.xz";
-      sha256 = "0n78qkn9pjm63pb9p2xngyma3aplhhrw47j3g4gq7izhpmwxzisz";
-      name = "kio-zeroconf-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kio-zeroconf-23.04.1.tar.xz";
+      sha256 = "0i5mvm2ps28jn395ldjj8ff36nybvlzwkximrjbwh5ydy9y4psf6";
+      name = "kio-zeroconf-23.04.1.tar.xz";
     };
   };
   kipi-plugins = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kipi-plugins-23.04.0.tar.xz";
-      sha256 = "19jrr20b3h1yh6gvjpbnr9902lwll16pf5m277kin6sc4n1lwlah";
-      name = "kipi-plugins-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kipi-plugins-23.04.1.tar.xz";
+      sha256 = "1alqjm95xsd0413icrgkg33wm9gvwvnrv8qpmpw999dyaa6fkfm1";
+      name = "kipi-plugins-23.04.1.tar.xz";
     };
   };
   kirigami-gallery = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kirigami-gallery-23.04.0.tar.xz";
-      sha256 = "1bfh6ynx5jk5216mmms6ll0md7phcpjwcjs8g3k99cbnccfgh80h";
-      name = "kirigami-gallery-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kirigami-gallery-23.04.1.tar.xz";
+      sha256 = "06x6zv87qvcw71a8vfan5v663s9g68y6gpck6a9hij5dyvvdbv6x";
+      name = "kirigami-gallery-23.04.1.tar.xz";
     };
   };
   kiriki = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kiriki-23.04.0.tar.xz";
-      sha256 = "0ify2g0cd5aagbl3q27k57zlcrcswgsnsp3ii732fywwi6mgllv7";
-      name = "kiriki-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kiriki-23.04.1.tar.xz";
+      sha256 = "1ldpmpvkrapwxhky274hr6liycgm06izr96adgv1xizal704p79m";
+      name = "kiriki-23.04.1.tar.xz";
     };
   };
   kiten = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kiten-23.04.0.tar.xz";
-      sha256 = "1aa37is7l09phn6r8pi6xcdpzmdmd1c1i06cshxnklqsh0186a3f";
-      name = "kiten-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kiten-23.04.1.tar.xz";
+      sha256 = "12cfm6nxdrwyvms66lmxmz2l60ipbr1x48hapiyvmyyipcz5vwqa";
+      name = "kiten-23.04.1.tar.xz";
     };
   };
   kitinerary = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kitinerary-23.04.0.tar.xz";
-      sha256 = "07xb25q4r5w8yzxm1r9x1ra9lffqrh2h29nc9v6r2mcbjm388yds";
-      name = "kitinerary-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kitinerary-23.04.1.tar.xz";
+      sha256 = "0gr53w1jzrlyjllfg6d0bv0x7g3d2fvqgsgbnhnfafm9ipmapmpz";
+      name = "kitinerary-23.04.1.tar.xz";
     };
   };
   kjournald = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kjournald-23.04.0.tar.xz";
-      sha256 = "1dnbpvs3cdj9bbp1xayprhh0y03wlkbxs7ch7j63082dk8ps345s";
-      name = "kjournald-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kjournald-23.04.1.tar.xz";
+      sha256 = "0mkrnflkavbsr0kk1chnkd3y91fp49s6dd518akmgsic24ggsayb";
+      name = "kjournald-23.04.1.tar.xz";
     };
   };
   kjumpingcube = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kjumpingcube-23.04.0.tar.xz";
-      sha256 = "0swgngmqf87d87xrah8ipzr3xljrbm5w4rl2q3sj5l7cw4f09ldw";
-      name = "kjumpingcube-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kjumpingcube-23.04.1.tar.xz";
+      sha256 = "07prv17v8p9cxl0akq5gd8g6ld4mypdij91cqd3gd18kmm97wmqv";
+      name = "kjumpingcube-23.04.1.tar.xz";
     };
   };
   kldap = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kldap-23.04.0.tar.xz";
-      sha256 = "0cafm0llr46lmzravgfkh1rgy55xix4sp3jb6fpqq6820l66jymj";
-      name = "kldap-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kldap-23.04.1.tar.xz";
+      sha256 = "1kk4mg9z1b9mg8h0zipma6l7apya2yg64ng3ki8xm3lr7w165200";
+      name = "kldap-23.04.1.tar.xz";
     };
   };
   kleopatra = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kleopatra-23.04.0.tar.xz";
-      sha256 = "1xpr2q5718jyhdgrnpkq52177fr4nhmskac87p5s2q8yc22m0jwq";
-      name = "kleopatra-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kleopatra-23.04.1.tar.xz";
+      sha256 = "0agqn8pylc4n62hxxfl8r8imr25n2wbxg29msn3k0yk0fnjsj2gc";
+      name = "kleopatra-23.04.1.tar.xz";
     };
   };
   klettres = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/klettres-23.04.0.tar.xz";
-      sha256 = "0a2ifnhnsmvsl8vs118mjb43bfq5hx5c4w3zalx5jlq8f9q7wy7j";
-      name = "klettres-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/klettres-23.04.1.tar.xz";
+      sha256 = "06618wznl891gbvjwz4gj3y2bgvqb7px46zka8yn70ripdzcdsyx";
+      name = "klettres-23.04.1.tar.xz";
     };
   };
   klickety = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/klickety-23.04.0.tar.xz";
-      sha256 = "1addg9797bpzi3a1hnq1xva50bq5vv0w0v97hp1qncg1jh8b0ffk";
-      name = "klickety-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/klickety-23.04.1.tar.xz";
+      sha256 = "1vc8vp29gg8g57dpy0mg2l0g8sx21v8v4mpmyrndvd7azm268xjv";
+      name = "klickety-23.04.1.tar.xz";
     };
   };
   klines = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/klines-23.04.0.tar.xz";
-      sha256 = "087sh57kyq37kmxpxsiqh4yxpv7j59wq69k576bwcl7hlqknbz29";
-      name = "klines-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/klines-23.04.1.tar.xz";
+      sha256 = "0sxm5nmq7inwbc40zi5lwc5i5ykh33l5lyjljd5vcs26av00yplp";
+      name = "klines-23.04.1.tar.xz";
     };
   };
   kmag = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kmag-23.04.0.tar.xz";
-      sha256 = "01xjs7bvdra5gigcvgnx71yqqqhhxjzr5nzrpwlck1z9378xirkg";
-      name = "kmag-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kmag-23.04.1.tar.xz";
+      sha256 = "16aazm0czvqbq20jdkxrpizl9yipd0jhaghrqrgps35vkrvksy08";
+      name = "kmag-23.04.1.tar.xz";
     };
   };
   kmahjongg = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kmahjongg-23.04.0.tar.xz";
-      sha256 = "1r4rwhy3m25002qnc2l35my2hla9xzhmsjbikv6n7r9wfvmyr0nm";
-      name = "kmahjongg-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kmahjongg-23.04.1.tar.xz";
+      sha256 = "00ihfbvf0k5ralkykj8522nhmd7kyr0n47xpdx77f19w9wf464rw";
+      name = "kmahjongg-23.04.1.tar.xz";
     };
   };
   kmail = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kmail-23.04.0.tar.xz";
-      sha256 = "1fyr3w6c1plm41px97vma2yf7n5f6jrh68plk1w507ggvm5ws1ja";
-      name = "kmail-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kmail-23.04.1.tar.xz";
+      sha256 = "0bwrlh5i5zxgqji0fk41r59r67aw7nppv1ypk8dkg2k1hmiqgckg";
+      name = "kmail-23.04.1.tar.xz";
     };
   };
   kmail-account-wizard = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kmail-account-wizard-23.04.0.tar.xz";
-      sha256 = "1i0q6pkfz7lra5921fmcbwli4qna6slhph74f21ggmbhj2zw66hz";
-      name = "kmail-account-wizard-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kmail-account-wizard-23.04.1.tar.xz";
+      sha256 = "1g46wpxy2d7s5y38y5vfy71bwrscgr675wbyj040qaqs5jn5wh1y";
+      name = "kmail-account-wizard-23.04.1.tar.xz";
     };
   };
   kmailtransport = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kmailtransport-23.04.0.tar.xz";
-      sha256 = "1by6jsrry5s8xb510m14bknryviwhsk6yak9igh7s6xlcgbd2723";
-      name = "kmailtransport-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kmailtransport-23.04.1.tar.xz";
+      sha256 = "0c6qlaxcmj5iyyvz8zw5829pp81jamfg2rpsp7pgzclwd5p9ry3j";
+      name = "kmailtransport-23.04.1.tar.xz";
     };
   };
   kmbox = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kmbox-23.04.0.tar.xz";
-      sha256 = "0srq4rf18cs0zmqplf3i6vilsjpavzkfkiwm0izqv3imnmzzi1ym";
-      name = "kmbox-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kmbox-23.04.1.tar.xz";
+      sha256 = "0cml2bm1k18lnhf92x755xn9pbxgy4z7nr0gqqf8zxjym3p3169j";
+      name = "kmbox-23.04.1.tar.xz";
     };
   };
   kmime = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kmime-23.04.0.tar.xz";
-      sha256 = "0jxjj60ba7hvm51lhaamra09qpvgjj7ky8salhrs6q20cjnv1kx3";
-      name = "kmime-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kmime-23.04.1.tar.xz";
+      sha256 = "1mmvzl8w9jkxga7mlj3c3qzmcj3v152bc5rqd9va2bp1lyxvivx0";
+      name = "kmime-23.04.1.tar.xz";
     };
   };
   kmines = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kmines-23.04.0.tar.xz";
-      sha256 = "1hvq88gp3dd2gpklv1zfsr1yskvkr79r2zkmlbwa2fdls5nqlgxf";
-      name = "kmines-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kmines-23.04.1.tar.xz";
+      sha256 = "0m1k4nh9wh9qd5xirvv0af5z4fl9klp2j2q2wsr6cxymczlspz9a";
+      name = "kmines-23.04.1.tar.xz";
     };
   };
   kmix = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kmix-23.04.0.tar.xz";
-      sha256 = "1f3gwkpdn0zzigx1kw74gpxwsvpy72k2pfiy5nb3nhdk5ji0lgjj";
-      name = "kmix-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kmix-23.04.1.tar.xz";
+      sha256 = "1paln4yynbk97jwld88cdqa6wj3alqqvs1c49c0n2mscnl691j4j";
+      name = "kmix-23.04.1.tar.xz";
     };
   };
   kmousetool = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kmousetool-23.04.0.tar.xz";
-      sha256 = "0151fwjzlcpkgiadq18hx6x0rrab2zakd6rzcwvzijqj4hdqlgfd";
-      name = "kmousetool-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kmousetool-23.04.1.tar.xz";
+      sha256 = "1qxbazh14i2w6ll1c980b7qsfj1ls5lj7hjdd0krzxskf999q23a";
+      name = "kmousetool-23.04.1.tar.xz";
     };
   };
   kmouth = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kmouth-23.04.0.tar.xz";
-      sha256 = "0z2xjn1dg15nwxib2lj84k7sjhv8vjddy0m902mw8mfa5hhrd5ic";
-      name = "kmouth-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kmouth-23.04.1.tar.xz";
+      sha256 = "03ppsfac560az572mv5y18bkfxbbaa6nxrssc5l982fjvc3xngw6";
+      name = "kmouth-23.04.1.tar.xz";
     };
   };
   kmplot = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kmplot-23.04.0.tar.xz";
-      sha256 = "1g3n6mwa0ysrm1f0l9j6klm59d8hb9dz93mfzvni5ffj9d0p1ksx";
-      name = "kmplot-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kmplot-23.04.1.tar.xz";
+      sha256 = "1y3kyd02ksm6hjpyzal5nq4sj8yipnrp0hfdfhqlv79xyyjk200s";
+      name = "kmplot-23.04.1.tar.xz";
     };
   };
   knavalbattle = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/knavalbattle-23.04.0.tar.xz";
-      sha256 = "12hqw8p5c5v8vq5y8d3kbxw0jwsnzkszh6b5gpk2xi1jif9r9yih";
-      name = "knavalbattle-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/knavalbattle-23.04.1.tar.xz";
+      sha256 = "10h6jhrk676fq7v178hsqmk5yq5sbppm69bh27n2915abm9w5ssd";
+      name = "knavalbattle-23.04.1.tar.xz";
     };
   };
   knetwalk = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/knetwalk-23.04.0.tar.xz";
-      sha256 = "0b2r4x5lbv9bgxfa4nq0rm0lfcjw9s8gqnpiivxc5m1p61db2cms";
-      name = "knetwalk-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/knetwalk-23.04.1.tar.xz";
+      sha256 = "1vr9cgp6pm344s7syhxdyl9pgjkyh9h5nh8dsk8mbqs5gbnn3dds";
+      name = "knetwalk-23.04.1.tar.xz";
     };
   };
   knights = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/knights-23.04.0.tar.xz";
-      sha256 = "09cqh1m371s021f9pp9bagblbbkxx69v30c9yzhf2s417q64fzq6";
-      name = "knights-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/knights-23.04.1.tar.xz";
+      sha256 = "0yng5vr3g6lalpjkfaxwrihn9x8vs78n6firbvw2hmjlvj4ycybg";
+      name = "knights-23.04.1.tar.xz";
     };
   };
   knotes = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/knotes-23.04.0.tar.xz";
-      sha256 = "148wsjp2m76sh90swrijy4zn5dm0r7ss5jynjwrxdvij6bf700v8";
-      name = "knotes-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/knotes-23.04.1.tar.xz";
+      sha256 = "0r30qln0hdib5sd6x8qy3r1fn2im55wnim07zvp5wy9a4pynwzzl";
+      name = "knotes-23.04.1.tar.xz";
     };
   };
   koko = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/koko-23.04.0.tar.xz";
-      sha256 = "1rk7m9n8icqn5yamfnna491vllmkb15k32vvi4ggp70apxqnv6lk";
-      name = "koko-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/koko-23.04.1.tar.xz";
+      sha256 = "0vdhrw5b20zcp3d83wvk9mcvn04c45v4hpirm01kw5yx998ak9gp";
+      name = "koko-23.04.1.tar.xz";
     };
   };
   kolf = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kolf-23.04.0.tar.xz";
-      sha256 = "19gai1l7wp78gz07ix0d576n0ysr56xavsr11ag9hbs8fzca0zlg";
-      name = "kolf-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kolf-23.04.1.tar.xz";
+      sha256 = "1cknqhlrnqv4wq1kz6sv5r4xsxk5ndi2izajifixi4n75dq135ad";
+      name = "kolf-23.04.1.tar.xz";
     };
   };
   kollision = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kollision-23.04.0.tar.xz";
-      sha256 = "0lnk289967gxgpxk2jzm55vf96znpdpqqd50wshhxybmgg0kcfdc";
-      name = "kollision-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kollision-23.04.1.tar.xz";
+      sha256 = "0ay1lxpzkrdj0jax0q8nkb49snb9sffrh2gg4fshzblk18b7kzff";
+      name = "kollision-23.04.1.tar.xz";
     };
   };
   kolourpaint = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kolourpaint-23.04.0.tar.xz";
-      sha256 = "0s12glgh9sh3k82kk0yh7vkm3gkwyc8dnpllx9kv6qmc8r3l60wf";
-      name = "kolourpaint-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kolourpaint-23.04.1.tar.xz";
+      sha256 = "1mpj1dvxjimr43dpblg76bml70dw5z8rs6f8gp71k1i117bvw617";
+      name = "kolourpaint-23.04.1.tar.xz";
     };
   };
   kompare = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kompare-23.04.0.tar.xz";
-      sha256 = "0qamyq45k25ny2rzw2fg7573509r85mxwyrjrrqmlp291p043bx4";
-      name = "kompare-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kompare-23.04.1.tar.xz";
+      sha256 = "0vfikmyin566y2jg4b3iajsywdcl5653g7bai7f619751vhfx4a8";
+      name = "kompare-23.04.1.tar.xz";
     };
   };
   kongress = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kongress-23.04.0.tar.xz";
-      sha256 = "11lsf9pz0289h650y09b7ivg18kbvsv0cqb4jb437pjz3jmr5yb9";
-      name = "kongress-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kongress-23.04.1.tar.xz";
+      sha256 = "0dl6xz4wvbfq2war9vsagl4jscp1db59inhf45iixqy09qkkrfij";
+      name = "kongress-23.04.1.tar.xz";
     };
   };
   konqueror = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/konqueror-23.04.0.tar.xz";
-      sha256 = "11nv9vn2xzbmvi37v56pbfqmmvwkfsm6jcpvwp5p6wf8sjckfn77";
-      name = "konqueror-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/konqueror-23.04.1.tar.xz";
+      sha256 = "10f7j11bmalcp14r27a0f04jlsjmxjksygccls5ls89avzwm2l8d";
+      name = "konqueror-23.04.1.tar.xz";
     };
   };
   konquest = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/konquest-23.04.0.tar.xz";
-      sha256 = "001zdm2y7358n17h791b5ap4my3nn0694s51vln3ljcdss043pig";
-      name = "konquest-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/konquest-23.04.1.tar.xz";
+      sha256 = "1l4lcdhwxcrxbqn0cmw7c6yfyi6q1ncpw8qphnj0hff55wgr5942";
+      name = "konquest-23.04.1.tar.xz";
     };
   };
   konsole = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/konsole-23.04.0.tar.xz";
-      sha256 = "1755ny73v8n7vv96c9bxdq81q03ibym352kvq8rimpcsphy6zki1";
-      name = "konsole-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/konsole-23.04.1.tar.xz";
+      sha256 = "165n0idnpwdxsf8757wj1pkxawf824an8nvwqp1aqg7rzfd19ldr";
+      name = "konsole-23.04.1.tar.xz";
     };
   };
   kontact = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kontact-23.04.0.tar.xz";
-      sha256 = "0vh0z43yr4j941bjlmc0cmvd6ffwzrsqa1fr551m45mfxf62dnqm";
-      name = "kontact-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kontact-23.04.1.tar.xz";
+      sha256 = "1l433smhldzryphcqyvxy6hmwxdbb3c9077nwni01phfsj2lbiaf";
+      name = "kontact-23.04.1.tar.xz";
     };
   };
   kontactinterface = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kontactinterface-23.04.0.tar.xz";
-      sha256 = "1fww09n3zmry1pvia05ars28s4gmjsnc8y5aynm9x05lpnd5yiyp";
-      name = "kontactinterface-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kontactinterface-23.04.1.tar.xz";
+      sha256 = "1l3xjylf1s12gcmda0cjxwni16mw7v6bcn6rxv19wlq6wcnk5y42";
+      name = "kontactinterface-23.04.1.tar.xz";
     };
   };
   kontrast = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kontrast-23.04.0.tar.xz";
-      sha256 = "0m0j2cmgdiypb292wavln4pw8ddzfbx3lg4cpl0km5i4qh3rs0di";
-      name = "kontrast-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kontrast-23.04.1.tar.xz";
+      sha256 = "0ls661kzc8c7h95j6wpb7alqqgdb03b8pw2p4prk26fvallhsypv";
+      name = "kontrast-23.04.1.tar.xz";
     };
   };
   konversation = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/konversation-23.04.0.tar.xz";
-      sha256 = "0ra7mb461lnxh4liiq9lpqyxsylyp2wf6n9xislml6cwc164qr4v";
-      name = "konversation-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/konversation-23.04.1.tar.xz";
+      sha256 = "13500cr5vlcydsfh891xh6pm0fviwwsgsi03xy06sdrspxp78l1p";
+      name = "konversation-23.04.1.tar.xz";
     };
   };
   kopeninghours = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kopeninghours-23.04.0.tar.xz";
-      sha256 = "0vzsrbkxpz4bqgi6vlvz10q61klrpd9iijkvjwziwjkr51wjc55v";
-      name = "kopeninghours-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kopeninghours-23.04.1.tar.xz";
+      sha256 = "1ny8v6wmxd4sh25bpr0pyjrcfa225i0qvm2hpr696vffcg3dsz9y";
+      name = "kopeninghours-23.04.1.tar.xz";
     };
   };
   kopete = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kopete-23.04.0.tar.xz";
-      sha256 = "0w63si67zm7y9qlakjyywdbwsi5r0s52n79f934239zld3r14piz";
-      name = "kopete-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kopete-23.04.1.tar.xz";
+      sha256 = "1v76y2n0vgksk5shzymsciy05qsfbv7k2h5gj8rpd9ia5k7m0gdr";
+      name = "kopete-23.04.1.tar.xz";
     };
   };
   korganizer = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/korganizer-23.04.0.tar.xz";
-      sha256 = "0fibb2y1j6crj7qj4qjk46chi09irki1m16asqd2a6qyspghidj6";
-      name = "korganizer-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/korganizer-23.04.1.tar.xz";
+      sha256 = "1shvd8gghnml7md9sjgicmy8lpza4l0mvkm4nj811hpc1wzkbia6";
+      name = "korganizer-23.04.1.tar.xz";
     };
   };
   kosmindoormap = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kosmindoormap-23.04.0.tar.xz";
-      sha256 = "1d5i4m1sjr6nx6q8i9hzrp01593nakjlyfas0hmkqgvfl17ky1bf";
-      name = "kosmindoormap-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kosmindoormap-23.04.1.tar.xz";
+      sha256 = "169c97lcj7h25hwkfkgiklb363f8z93bn9azmcndshlqyi4brwhf";
+      name = "kosmindoormap-23.04.1.tar.xz";
     };
   };
   kpat = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kpat-23.04.0.tar.xz";
-      sha256 = "0fajsdm523wad5m8mc5y73ijpvxnaakcwkpia53p2i2bca38pblz";
-      name = "kpat-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kpat-23.04.1.tar.xz";
+      sha256 = "1061rgiq5iz4f54483svwv6cz1cll36d9pw4hsmdq9rv7fs223v5";
+      name = "kpat-23.04.1.tar.xz";
     };
   };
   kpimtextedit = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kpimtextedit-23.04.0.tar.xz";
-      sha256 = "1wcw644zh7mxg0g4bw69p79z2jfgg6dngw5qnglslwsy9l01js6c";
-      name = "kpimtextedit-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kpimtextedit-23.04.1.tar.xz";
+      sha256 = "1akasv0b8m60242r171f76yhx4hp2saf4l0dz3kyyq2zvns2rw4r";
+      name = "kpimtextedit-23.04.1.tar.xz";
     };
   };
   kpkpass = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kpkpass-23.04.0.tar.xz";
-      sha256 = "0f2bgp977i3p4bcvdc1zvj8971dhqw48glnqh8r99kvjbvri0l7n";
-      name = "kpkpass-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kpkpass-23.04.1.tar.xz";
+      sha256 = "0lqfml6ibbx8k2hpsf07rxypkpl0s2fck5kfwq26gjizlisxr77v";
+      name = "kpkpass-23.04.1.tar.xz";
     };
   };
   kpmcore = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kpmcore-23.04.0.tar.xz";
-      sha256 = "0vkiqj203n2s2nlkiiwblnw4zflrfkhbbijd1m72l446ddgn3j0d";
-      name = "kpmcore-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kpmcore-23.04.1.tar.xz";
+      sha256 = "07q80cx7axs02rwzvjgcsdy60rx0d982x6731imglqkh4vq2llil";
+      name = "kpmcore-23.04.1.tar.xz";
     };
   };
   kpublictransport = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kpublictransport-23.04.0.tar.xz";
-      sha256 = "00q6cmjdcjff4xiz4ca0hq45z36ni0nw2v22km75f2jjsnxk040z";
-      name = "kpublictransport-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kpublictransport-23.04.1.tar.xz";
+      sha256 = "1slmix7yyh3xmzaxals71yn40mckzxmqb5qjhs0j7cffm2h152yl";
+      name = "kpublictransport-23.04.1.tar.xz";
     };
   };
   kqtquickcharts = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kqtquickcharts-23.04.0.tar.xz";
-      sha256 = "0bcshq397av63k32ql55c2zrlgwdmjpmds30a0wgx4r3qd97ay91";
-      name = "kqtquickcharts-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kqtquickcharts-23.04.1.tar.xz";
+      sha256 = "0xmxz15f2w2xcr3821rkckwph6p59anak24lnc9khcg3qzlzszys";
+      name = "kqtquickcharts-23.04.1.tar.xz";
     };
   };
   krdc = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/krdc-23.04.0.tar.xz";
-      sha256 = "1njzm3lszdv3jfs4m8sh4pjv7c9a3a518cz9w1063df63cpp4fbi";
-      name = "krdc-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/krdc-23.04.1.tar.xz";
+      sha256 = "0yc8i595bw2bmmc9dy1vscnankrcx9h7k99v727w3gbwnm7yby0i";
+      name = "krdc-23.04.1.tar.xz";
     };
   };
   krecorder = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/krecorder-23.04.0.tar.xz";
-      sha256 = "05npzjm3qpaj6dkffyijmc4kxwpf7hfb7pyc9dxmq1szgd05cz39";
-      name = "krecorder-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/krecorder-23.04.1.tar.xz";
+      sha256 = "177sj65i8vlkrkzfbd4rk2gsn6iqrrwiwlhr4p7r3sm0s8zsgg2h";
+      name = "krecorder-23.04.1.tar.xz";
     };
   };
   kreversi = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kreversi-23.04.0.tar.xz";
-      sha256 = "05sdgjdllqfihirycrd1j90r40cmj2l4fvfphckpjwmlp4x9llcd";
-      name = "kreversi-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kreversi-23.04.1.tar.xz";
+      sha256 = "0ipnz7bil5cqihk7pmig5bh0852yzbik7cawm78229bx434ihihj";
+      name = "kreversi-23.04.1.tar.xz";
     };
   };
   krfb = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/krfb-23.04.0.tar.xz";
-      sha256 = "1dmh4yp4mvx5wk6r6vd5dcvs3and328rriy2ng30xg7lg6bs27rj";
-      name = "krfb-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/krfb-23.04.1.tar.xz";
+      sha256 = "0b8r00sfnly0raxqcw724fv9llim188s7k6k799g7ibirql9lgvg";
+      name = "krfb-23.04.1.tar.xz";
     };
   };
   kross-interpreters = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kross-interpreters-23.04.0.tar.xz";
-      sha256 = "0dyyaj6wdaf0ij1xkf6asxc50nh1wjqlsq3gc4j8s7h1mwbd7asy";
-      name = "kross-interpreters-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kross-interpreters-23.04.1.tar.xz";
+      sha256 = "03s27hswcgxgmsjv26g2099az8i7hikdb9axf5kmmxlr0yshmfx5";
+      name = "kross-interpreters-23.04.1.tar.xz";
     };
   };
   kruler = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kruler-23.04.0.tar.xz";
-      sha256 = "0j8b5y7x117phkc4jhq7k8s8jkfl90hfxrdw7ii9imh3h1h0xn37";
-      name = "kruler-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kruler-23.04.1.tar.xz";
+      sha256 = "11npnymar2r2h1hij2yxxqbjcvxvf4l6a8sif4hx0n1svb0i4v0l";
+      name = "kruler-23.04.1.tar.xz";
     };
   };
   ksanecore = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/ksanecore-23.04.0.tar.xz";
-      sha256 = "1n42yhvq57873mc5f6ka7f6gqbz5w6n6h1f9l69q5wvwwq7lcd14";
-      name = "ksanecore-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/ksanecore-23.04.1.tar.xz";
+      sha256 = "13844jarjnsrc99hnh4mw5rkqivhwaqbhp2nb6j8wc0pr8sfs5lj";
+      name = "ksanecore-23.04.1.tar.xz";
     };
   };
   kshisen = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kshisen-23.04.0.tar.xz";
-      sha256 = "1wmq2b78iqpcg8z1pady3xczqjib6qf71d0d7931lfv4lg145iis";
-      name = "kshisen-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kshisen-23.04.1.tar.xz";
+      sha256 = "0xid1019gzjq0sdrh8shln6zxwyqciczwcng0ipj783fi2rsq7n9";
+      name = "kshisen-23.04.1.tar.xz";
     };
   };
   ksirk = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/ksirk-23.04.0.tar.xz";
-      sha256 = "04qds90n481j8kkgawyplazhfvpz9vqi5hif2jd68svy1f5jyx52";
-      name = "ksirk-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/ksirk-23.04.1.tar.xz";
+      sha256 = "1n02fw6ajdf1649pi246851y8hmx876jzz6624gidablk9715y2v";
+      name = "ksirk-23.04.1.tar.xz";
     };
   };
   ksmtp = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/ksmtp-23.04.0.tar.xz";
-      sha256 = "0lzvg13g6x7gha56f0qvv8wrnrc1wf9mw0mxrb7v4n61bvy8pym0";
-      name = "ksmtp-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/ksmtp-23.04.1.tar.xz";
+      sha256 = "1x5w3p5acnhyiykrn8d8m27dp268nwrwziqjnmcac0s3irv8fl4q";
+      name = "ksmtp-23.04.1.tar.xz";
     };
   };
   ksnakeduel = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/ksnakeduel-23.04.0.tar.xz";
-      sha256 = "06670nks1brkvfvph39qnn48pga1gcwijphpgqxv5rpvcgiapvkd";
-      name = "ksnakeduel-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/ksnakeduel-23.04.1.tar.xz";
+      sha256 = "1hz0h4n470b8mj34jr7j5wjasbkmr46vxygszblc5cmfzj1vj4j6";
+      name = "ksnakeduel-23.04.1.tar.xz";
     };
   };
   kspaceduel = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kspaceduel-23.04.0.tar.xz";
-      sha256 = "0058ixgb0d4slp6nsfd85z5icbh7im0p7dvvw391ixcdf72xgv1r";
-      name = "kspaceduel-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kspaceduel-23.04.1.tar.xz";
+      sha256 = "1dlyil8w1ry6kn7wsf33fzq3jjylp6lrqvnycsr5rxzfgvgdf2rl";
+      name = "kspaceduel-23.04.1.tar.xz";
     };
   };
   ksquares = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/ksquares-23.04.0.tar.xz";
-      sha256 = "0fv9lv6xkmaa9rbwvjlznmahc6yc0v25aca32da0qy9ck68hqd57";
-      name = "ksquares-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/ksquares-23.04.1.tar.xz";
+      sha256 = "0gp5bnhz06c1v6xxw0fdab2kswwmlxlcwd33lhmp4iy9h610cmih";
+      name = "ksquares-23.04.1.tar.xz";
     };
   };
   ksudoku = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/ksudoku-23.04.0.tar.xz";
-      sha256 = "0s0g5x8qp45k3havp48s7bp98afy10dmnlh7n2g54mwn807my55h";
-      name = "ksudoku-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/ksudoku-23.04.1.tar.xz";
+      sha256 = "1rji3hhxxvcxjjndcnn2wfw2d51ypdwl22frgksn9b5962yndbyh";
+      name = "ksudoku-23.04.1.tar.xz";
     };
   };
   ksystemlog = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/ksystemlog-23.04.0.tar.xz";
-      sha256 = "0hkzirpc3mfxm264fm6r51d3qjcs3gn4jqiz7b48g821jr99rxqc";
-      name = "ksystemlog-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/ksystemlog-23.04.1.tar.xz";
+      sha256 = "1jpp0fklg1cn5m8pmch2lrzayijirsg07b3yg3kd73b4p17x5aqm";
+      name = "ksystemlog-23.04.1.tar.xz";
     };
   };
   kteatime = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kteatime-23.04.0.tar.xz";
-      sha256 = "1abwks7hwlcvrzl8j9q4v279kvi99m8vlf2fw371mzv9pxifbwfq";
-      name = "kteatime-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kteatime-23.04.1.tar.xz";
+      sha256 = "0iib2rcw42h6vdzb2l8s33qy618l9a3x05f10kzkw0wq8afvb20v";
+      name = "kteatime-23.04.1.tar.xz";
     };
   };
   ktimer = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/ktimer-23.04.0.tar.xz";
-      sha256 = "1fd8bwj0k5qdppjbx6hhk6cxp1hh9g97cdllbqgy9i8g5n9inzx4";
-      name = "ktimer-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/ktimer-23.04.1.tar.xz";
+      sha256 = "15x88gp3y89iwmi01c20alr8nr164g96lr5xx3gs4rxq2jqa1yyg";
+      name = "ktimer-23.04.1.tar.xz";
     };
   };
   ktnef = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/ktnef-23.04.0.tar.xz";
-      sha256 = "1a3b8j6yhld0jhmblxajjy1f2iqcfnp21cc8cknffyylb0yjbp2a";
-      name = "ktnef-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/ktnef-23.04.1.tar.xz";
+      sha256 = "0mipghpbncr0pk30yv100y4d12gy513jvvbd5fs4s3xg622lnzib";
+      name = "ktnef-23.04.1.tar.xz";
     };
   };
   ktorrent = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/ktorrent-23.04.0.tar.xz";
-      sha256 = "0gmmgy6ypw9y9hw8c3wyifvrd0zbxf9p8ixy7da8mnx0lgp26sm0";
-      name = "ktorrent-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/ktorrent-23.04.1.tar.xz";
+      sha256 = "1n156r080mxy7dxfixfc2zld9msqa1f4gy847dazisvag4cv73w4";
+      name = "ktorrent-23.04.1.tar.xz";
     };
   };
   ktouch = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/ktouch-23.04.0.tar.xz";
-      sha256 = "01fq2lb0kyhh1a7rkxg6mc26ans5vvmqp2icf8bxifvq2ggd17b2";
-      name = "ktouch-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/ktouch-23.04.1.tar.xz";
+      sha256 = "1dawydacvmivqxffr24gp96n2fl8666fm3y1v0iw3wvs3qy2z8z4";
+      name = "ktouch-23.04.1.tar.xz";
     };
   };
   ktp-accounts-kcm = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/ktp-accounts-kcm-23.04.0.tar.xz";
-      sha256 = "1d61fmcs3bsjdnxfpcnsyxfw3lbcsqrx0yjh6a551g2gm1gwf2wn";
-      name = "ktp-accounts-kcm-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/ktp-accounts-kcm-23.04.1.tar.xz";
+      sha256 = "1d2386r1qfrpzkh9cakzwf131casdmygsn48kwra3ikxjk0zkqqy";
+      name = "ktp-accounts-kcm-23.04.1.tar.xz";
     };
   };
   ktp-approver = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/ktp-approver-23.04.0.tar.xz";
-      sha256 = "087psblyqxg4scvwilqb6mva484n5iyzmhyb64hjbhb633vcszhq";
-      name = "ktp-approver-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/ktp-approver-23.04.1.tar.xz";
+      sha256 = "10dj5ylw7z83c5ix9r8al64gkr1dwhac5zz84993pj69przp4ycr";
+      name = "ktp-approver-23.04.1.tar.xz";
     };
   };
   ktp-auth-handler = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/ktp-auth-handler-23.04.0.tar.xz";
-      sha256 = "09fzc8xgj3p4mfha0s2y6hcik28bi3zgf4wd4kz7fdcp06mgim6q";
-      name = "ktp-auth-handler-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/ktp-auth-handler-23.04.1.tar.xz";
+      sha256 = "1009d90aadli3hqwwjskaslk5z36i9i97z0qqpb8zcsd8a04jyj4";
+      name = "ktp-auth-handler-23.04.1.tar.xz";
     };
   };
   ktp-call-ui = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/ktp-call-ui-23.04.0.tar.xz";
-      sha256 = "08pqj2r6dlsa2x92ay1h3956gdxjhajf3rd508dpgkabsiq1d107";
-      name = "ktp-call-ui-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/ktp-call-ui-23.04.1.tar.xz";
+      sha256 = "03z0j5kf7bvcb2z8700f43c067y2awy24cypakla7r3n1syy81gd";
+      name = "ktp-call-ui-23.04.1.tar.xz";
     };
   };
   ktp-common-internals = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/ktp-common-internals-23.04.0.tar.xz";
-      sha256 = "139wfb7mz7d9ikwq5n1y8dcyaa1ysmzvx1fpp180fdzmr277sv15";
-      name = "ktp-common-internals-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/ktp-common-internals-23.04.1.tar.xz";
+      sha256 = "13ndn88pk3jqnz90dqmh2zx0qbrcbfvgzww4pf122j7lpmigxyhk";
+      name = "ktp-common-internals-23.04.1.tar.xz";
     };
   };
   ktp-contact-list = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/ktp-contact-list-23.04.0.tar.xz";
-      sha256 = "0hpnlpailgx4wkbb78fp4738qj63a308405grpckf39jwfz2pz4c";
-      name = "ktp-contact-list-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/ktp-contact-list-23.04.1.tar.xz";
+      sha256 = "022d33v1h5pxmz1k8knvdfrfg6jqmfsxkvmi4c2xny1ink5857bv";
+      name = "ktp-contact-list-23.04.1.tar.xz";
     };
   };
   ktp-contact-runner = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/ktp-contact-runner-23.04.0.tar.xz";
-      sha256 = "0s00g6dqh6rpz2is7hyjx2piblpd1m60v7hi03zjihnwyq8a3iq4";
-      name = "ktp-contact-runner-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/ktp-contact-runner-23.04.1.tar.xz";
+      sha256 = "0dgf68y0z53fz9h2mrhrijfn0c50f7z72d3p799rfm6kg2p83yx8";
+      name = "ktp-contact-runner-23.04.1.tar.xz";
     };
   };
   ktp-desktop-applets = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/ktp-desktop-applets-23.04.0.tar.xz";
-      sha256 = "0d60fcyhaq2cjllc8xsrn3xa4wpd617a6x5zs150pj97vavf9dks";
-      name = "ktp-desktop-applets-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/ktp-desktop-applets-23.04.1.tar.xz";
+      sha256 = "0kp5r55gi88jgl9lpyi1bczrl1i6dpd4ry6923f4f0l5gv7pjhzh";
+      name = "ktp-desktop-applets-23.04.1.tar.xz";
     };
   };
   ktp-filetransfer-handler = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/ktp-filetransfer-handler-23.04.0.tar.xz";
-      sha256 = "147vq0cf5a0hb8ybl773q9v6wlhz5gwcqhf5hg2cbz86w4gdb4pm";
-      name = "ktp-filetransfer-handler-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/ktp-filetransfer-handler-23.04.1.tar.xz";
+      sha256 = "1jaflk4n56pz7x92906lpksl289dxpk6kik3ncr2dm4sc3131c2c";
+      name = "ktp-filetransfer-handler-23.04.1.tar.xz";
     };
   };
   ktp-kded-module = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/ktp-kded-module-23.04.0.tar.xz";
-      sha256 = "1grs5sqznsqq7aawp99mxgc9y5h387fgm11w7kmkab89md1g01rh";
-      name = "ktp-kded-module-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/ktp-kded-module-23.04.1.tar.xz";
+      sha256 = "133rz5ywpd090wgsg45ply21qf3i0vbgimf5zl9irllmjb9wkibp";
+      name = "ktp-kded-module-23.04.1.tar.xz";
     };
   };
   ktp-send-file = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/ktp-send-file-23.04.0.tar.xz";
-      sha256 = "145c80d4wjzq9s9iqnygxg0l8ddx0q0svlmwg2cyy66bqrxl7052";
-      name = "ktp-send-file-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/ktp-send-file-23.04.1.tar.xz";
+      sha256 = "048mjrj0gx4q9cxc5ysnccdag1bji020p838qc8ax8csqcj2znw6";
+      name = "ktp-send-file-23.04.1.tar.xz";
     };
   };
   ktp-text-ui = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/ktp-text-ui-23.04.0.tar.xz";
-      sha256 = "11r4f23k0ag9gyqlacmkk2r5jnvdd4z998104a44jmxjd4kg2cfb";
-      name = "ktp-text-ui-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/ktp-text-ui-23.04.1.tar.xz";
+      sha256 = "1nvj3c7kvd44w67nq74j2w0nh9idzmxfr8b67jv6m8zbm6yihj2h";
+      name = "ktp-text-ui-23.04.1.tar.xz";
     };
   };
   ktrip = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/ktrip-23.04.0.tar.xz";
-      sha256 = "1xi3lk142cgx3l04w1p891k77zgn8mz91qmbr1qbzx66nw5d5psf";
-      name = "ktrip-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/ktrip-23.04.1.tar.xz";
+      sha256 = "05gwhkcwp5mv0iqf8kp0xaikfc7zihqq729jjx7hgwhq30nkg2wm";
+      name = "ktrip-23.04.1.tar.xz";
     };
   };
   ktuberling = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/ktuberling-23.04.0.tar.xz";
-      sha256 = "04fv6izvi9n5xill120934miacf1p707mqw4wv3cr5aj7nz6n9sz";
-      name = "ktuberling-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/ktuberling-23.04.1.tar.xz";
+      sha256 = "0rpb00ag2v8v7cy75vkb5silk84qiqzf6by8dm5fppzbpg4l690n";
+      name = "ktuberling-23.04.1.tar.xz";
     };
   };
   kturtle = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kturtle-23.04.0.tar.xz";
-      sha256 = "12r5hm9s78pwpwc9ira3ymh93pl7fg7fb5agyrjml3yx4h1mimcf";
-      name = "kturtle-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kturtle-23.04.1.tar.xz";
+      sha256 = "0pd8560b5x8x2b760x2jljkz9sq54p2lgrfnsn1x67lh9a66yz8g";
+      name = "kturtle-23.04.1.tar.xz";
     };
   };
   kubrick = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kubrick-23.04.0.tar.xz";
-      sha256 = "153g46alm996pndnl3vw7bibikgb5cs2kv1ipwwjclk0sp584hha";
-      name = "kubrick-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kubrick-23.04.1.tar.xz";
+      sha256 = "18s35p7mf3ds3b53miyygix9yj60v6f715ji6lw1c736xv67cnwg";
+      name = "kubrick-23.04.1.tar.xz";
     };
   };
   kwalletmanager = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kwalletmanager-23.04.0.tar.xz";
-      sha256 = "1262mjg6vyf2bb2xw34dpy3f7pd0i0rn46jdy07dqbrslpm45n7y";
-      name = "kwalletmanager-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kwalletmanager-23.04.1.tar.xz";
+      sha256 = "0jrw4fyg2r4cfl0wfggxxm66xjdmjs5h79b1x60rd7sw8xxdw23h";
+      name = "kwalletmanager-23.04.1.tar.xz";
     };
   };
   kwave = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kwave-23.04.0.tar.xz";
-      sha256 = "0c6kiah32v3pjrkjl8wy2wfkd7a4ap3gdqzir1xaqlk1rq7jscw8";
-      name = "kwave-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kwave-23.04.1.tar.xz";
+      sha256 = "19xfiyrp4ls8qsazm2csh05xg2rqbah1z57bplrfiw61kkn8g26x";
+      name = "kwave-23.04.1.tar.xz";
     };
   };
   kweather = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kweather-23.04.0.tar.xz";
-      sha256 = "130wiwss0plls5rrla5csjxsmd9c7vv5rcpislpk1vv683ndip9h";
-      name = "kweather-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kweather-23.04.1.tar.xz";
+      sha256 = "1p16k0fjxyw2vc5sgcy6c940p841m0g8s44s6sr3lcyp2rbdhfra";
+      name = "kweather-23.04.1.tar.xz";
     };
   };
   kwordquiz = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/kwordquiz-23.04.0.tar.xz";
-      sha256 = "170zkc2lw141wxp7jwjz6i9sx483xyf6yhy16gghsp3bxrjcdlqh";
-      name = "kwordquiz-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/kwordquiz-23.04.1.tar.xz";
+      sha256 = "0b2iq844kcwz6cis5v63lvmd2cfkpqpb848va18c1l07bl61ilmr";
+      name = "kwordquiz-23.04.1.tar.xz";
     };
   };
   libgravatar = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/libgravatar-23.04.0.tar.xz";
-      sha256 = "096gwscc4mddhyb9b1ir8s9d2bml4309d8iqz5v6dnpfxghbr4b8";
-      name = "libgravatar-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/libgravatar-23.04.1.tar.xz";
+      sha256 = "17bwsr7ia3rjiwxcs6b8vrxqm32h5hbw43xc2z0b27bf17x0f4cz";
+      name = "libgravatar-23.04.1.tar.xz";
     };
   };
   libkcddb = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/libkcddb-23.04.0.tar.xz";
-      sha256 = "052rwidi1i2k49qqs4jyin403f5fcyq88jjcmq2z7ixd2gh781cq";
-      name = "libkcddb-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/libkcddb-23.04.1.tar.xz";
+      sha256 = "0hp20s9jxxywj6722kr3ys2pv7f8v4qgdxbx3xpf513jyqdglfh9";
+      name = "libkcddb-23.04.1.tar.xz";
     };
   };
   libkcompactdisc = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/libkcompactdisc-23.04.0.tar.xz";
-      sha256 = "05d24a2za2692v7qgvbhz9vc9xf7hql8504pcb6x12z7w1y8q80v";
-      name = "libkcompactdisc-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/libkcompactdisc-23.04.1.tar.xz";
+      sha256 = "0vg5nmxd2c6x4ii68ykff41ky4anzw3489zcv6r5p09zpyzrn5j8";
+      name = "libkcompactdisc-23.04.1.tar.xz";
     };
   };
   libkdcraw = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/libkdcraw-23.04.0.tar.xz";
-      sha256 = "1a0vj0m5hw3l9mhn85dfx8is4sxdyxlsjxd8dhim520wf98mvbzp";
-      name = "libkdcraw-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/libkdcraw-23.04.1.tar.xz";
+      sha256 = "008pwmyi7p92qfqa8f9v4app3vbq28agdrb6clx8pzs3hj01p9hl";
+      name = "libkdcraw-23.04.1.tar.xz";
     };
   };
   libkdegames = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/libkdegames-23.04.0.tar.xz";
-      sha256 = "1wjmpy05l6d5krdiwa4hnb7gxmybgsxdlfdqxd0zw7jbsbzszhr6";
-      name = "libkdegames-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/libkdegames-23.04.1.tar.xz";
+      sha256 = "0q9fg90f2d6108ai2fgnvv9viqjawpzbrk98iiya6qidl9syr2w9";
+      name = "libkdegames-23.04.1.tar.xz";
     };
   };
   libkdepim = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/libkdepim-23.04.0.tar.xz";
-      sha256 = "1jzb83a86a3mvmwxxrsmwnwswk1m34qnx89yzwb60rfwq8jifnv0";
-      name = "libkdepim-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/libkdepim-23.04.1.tar.xz";
+      sha256 = "0a5fv8bnjswx5mfr7a70ipmzrhzzzr43dfmk5kls2jf54854lr6h";
+      name = "libkdepim-23.04.1.tar.xz";
     };
   };
   libkeduvocdocument = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/libkeduvocdocument-23.04.0.tar.xz";
-      sha256 = "1y2bsmc34vlags1l99xxll1rj4y9vgyndwcpyv8mn4vf0j7bf3vp";
-      name = "libkeduvocdocument-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/libkeduvocdocument-23.04.1.tar.xz";
+      sha256 = "1bzh0scr51xfiifgx42ywbb5sm653myqw5k9jgczw7jjlqmww8mf";
+      name = "libkeduvocdocument-23.04.1.tar.xz";
     };
   };
   libkexiv2 = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/libkexiv2-23.04.0.tar.xz";
-      sha256 = "14fkh1dmbnrvrnl1jvl5s1va3aq5wf3riv9lhhfy7lgrdp8fxlqq";
-      name = "libkexiv2-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/libkexiv2-23.04.1.tar.xz";
+      sha256 = "0xg236xgdpr9dh82za37a4migs4pim2798hgraqb78xf1q74259s";
+      name = "libkexiv2-23.04.1.tar.xz";
     };
   };
   libkgapi = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/libkgapi-23.04.0.tar.xz";
-      sha256 = "0lb5kmqb2vc9qcha9r4n87lh0hp90qz7p98yzn4fxjn7nxnibsxc";
-      name = "libkgapi-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/libkgapi-23.04.1.tar.xz";
+      sha256 = "10gqvi9bq55sfv5z2a2bqbjchs72xdxhrbqc52gzzyxqyy7w006x";
+      name = "libkgapi-23.04.1.tar.xz";
     };
   };
   libkipi = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/libkipi-23.04.0.tar.xz";
-      sha256 = "19ncx8np5ji6krhbw4sxfcpa75f83s61n7xwd851776bspp5jy50";
-      name = "libkipi-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/libkipi-23.04.1.tar.xz";
+      sha256 = "15hly8gcvja7g1wyhmlz1rkfy9vb5sncklppvh5vijycpg5183vb";
+      name = "libkipi-23.04.1.tar.xz";
     };
   };
   libkleo = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/libkleo-23.04.0.tar.xz";
-      sha256 = "0sbfvank4j9jlf8wja19fa8vw2g28qkvkiwcfyz48l1r94w0w8df";
-      name = "libkleo-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/libkleo-23.04.1.tar.xz";
+      sha256 = "16c4dmlqbxkbs8w855s95hggi559y5g7niw2fc8hw0iry9f3j7xm";
+      name = "libkleo-23.04.1.tar.xz";
     };
   };
   libkmahjongg = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/libkmahjongg-23.04.0.tar.xz";
-      sha256 = "1yn3krnm21vch9ggnxamwsanrfqgkxyjbh4d5w4xx4sjl674snwr";
-      name = "libkmahjongg-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/libkmahjongg-23.04.1.tar.xz";
+      sha256 = "1624sqwbqsvwdsz5rglbjp4p25xl7im02hgdqmq758r2yrwcrvdw";
+      name = "libkmahjongg-23.04.1.tar.xz";
     };
   };
   libkomparediff2 = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/libkomparediff2-23.04.0.tar.xz";
-      sha256 = "0591h5l64mn44sfs6y4jk92kndf57hx91h53qndm8gr0cgv58nih";
-      name = "libkomparediff2-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/libkomparediff2-23.04.1.tar.xz";
+      sha256 = "1w4bk4an4jcirn37w12yjgfm7yv3p5g39qhhnh9afw7j5ilwif5h";
+      name = "libkomparediff2-23.04.1.tar.xz";
     };
   };
   libksane = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/libksane-23.04.0.tar.xz";
-      sha256 = "0pn7mqfrr6v2hdxw0czmxkbmaf9pi9iqkhj407j9zc1lzjd6w3cy";
-      name = "libksane-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/libksane-23.04.1.tar.xz";
+      sha256 = "1zx1kskj624cad1qgk35q8kbkav59xrnxcfkw6dixciznadxpbxf";
+      name = "libksane-23.04.1.tar.xz";
     };
   };
   libksieve = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/libksieve-23.04.0.tar.xz";
-      sha256 = "06szca9s6vflas5q71hiy121mfdfhp9lm8v6frpinw8csfmfjsql";
-      name = "libksieve-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/libksieve-23.04.1.tar.xz";
+      sha256 = "1f91vs0wn32a38qmlf55d0jsgxpszpw233g1zdy1z1samk7yx9n4";
+      name = "libksieve-23.04.1.tar.xz";
     };
   };
   libktorrent = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/libktorrent-23.04.0.tar.xz";
-      sha256 = "16ks5wwmxpyl7is7s2ralfa3yaqbzl58aid34akjympx4jf8lhlj";
-      name = "libktorrent-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/libktorrent-23.04.1.tar.xz";
+      sha256 = "1kim80vxar57q4zwm6jbik3bh3pq6ndlaxn1ilnnnb1rchl1bjv3";
+      name = "libktorrent-23.04.1.tar.xz";
     };
   };
   lokalize = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/lokalize-23.04.0.tar.xz";
-      sha256 = "01q7r4m4yl08jhnx4vblcfrv6fpbfm7ppq9zkkx2s4zjb3102rgv";
-      name = "lokalize-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/lokalize-23.04.1.tar.xz";
+      sha256 = "1a7w1vm3mf5wdsq76h8br42a8h11d2hpkxsvnv98lzkxv56rb5dz";
+      name = "lokalize-23.04.1.tar.xz";
     };
   };
   lskat = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/lskat-23.04.0.tar.xz";
-      sha256 = "13krjmlnpyrln6h4ky9inlhdcfs688d0lyaiszz57v5ql9lsnwh9";
-      name = "lskat-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/lskat-23.04.1.tar.xz";
+      sha256 = "1p36gmhv9whxn01ia3fip269qibpi75qq0nrs402pq1hz4kh3433";
+      name = "lskat-23.04.1.tar.xz";
     };
   };
   mailcommon = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/mailcommon-23.04.0.tar.xz";
-      sha256 = "0larqz7m39458s1n3rnn5flw4h3fip502kipdswmrhzmrb64vspl";
-      name = "mailcommon-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/mailcommon-23.04.1.tar.xz";
+      sha256 = "0xypbxknbwivdfnd7315n5dyp1n6yc4lbbkqw2kxxm0k8db8v8qd";
+      name = "mailcommon-23.04.1.tar.xz";
     };
   };
   mailimporter = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/mailimporter-23.04.0.tar.xz";
-      sha256 = "1k020h86lwzjs0fpryls6q5qfkf00xrxq9jah9av3ydil4kqkbaj";
-      name = "mailimporter-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/mailimporter-23.04.1.tar.xz";
+      sha256 = "0p0plgzlzv5khxc4vwq94xmsq02djwp81wdbvphmamfg6nmkqsb8";
+      name = "mailimporter-23.04.1.tar.xz";
     };
   };
   marble = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/marble-23.04.0.tar.xz";
-      sha256 = "0m5ffy187syah4qxphkz417h95yd8nzp6h6zs7i99x0n3j97spqr";
-      name = "marble-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/marble-23.04.1.tar.xz";
+      sha256 = "1lll89zy8cnbb48vvbg31z03ixxwrh5af9wisd3gvh9awy9if7nl";
+      name = "marble-23.04.1.tar.xz";
     };
   };
   markdownpart = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/markdownpart-23.04.0.tar.xz";
-      sha256 = "1h2vknqmc8fngwpki97crq3spg5dlpbswwhcasizqsdanbkg8h6v";
-      name = "markdownpart-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/markdownpart-23.04.1.tar.xz";
+      sha256 = "1r8qrq7i0rnl8z3g9j53cqq6r83ybr389vr4m2arprc8c7lkfv3y";
+      name = "markdownpart-23.04.1.tar.xz";
     };
   };
   mbox-importer = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/mbox-importer-23.04.0.tar.xz";
-      sha256 = "1xa3i9g7rfimxlw5aa9sg51li89m2k9fq59xz18da08135fpkmak";
-      name = "mbox-importer-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/mbox-importer-23.04.1.tar.xz";
+      sha256 = "08pih979gwz7bmas9c652apjriqib0kajxfdv7563wwm56fh0yyb";
+      name = "mbox-importer-23.04.1.tar.xz";
     };
   };
   messagelib = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/messagelib-23.04.0.tar.xz";
-      sha256 = "1pmgy501iircnrznpx1001rap1vm8xpxls3fryi3vyg86bq66qlz";
-      name = "messagelib-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/messagelib-23.04.1.tar.xz";
+      sha256 = "1cgvr23p2iwnllbk1a951sv5kl9dv5dqj63xwv4accply7602zib";
+      name = "messagelib-23.04.1.tar.xz";
     };
   };
   minuet = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/minuet-23.04.0.tar.xz";
-      sha256 = "01wbfsrqrxnnka536k12rzfhm9py752zy5yg8r6k3w4drhr0bwd1";
-      name = "minuet-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/minuet-23.04.1.tar.xz";
+      sha256 = "07s6ncs1b4a27djv3qh6dd424rzvfmpmiq9465nlr4jkc2hy5kj8";
+      name = "minuet-23.04.1.tar.xz";
     };
   };
   neochat = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/neochat-23.04.0.tar.xz";
-      sha256 = "1a6pmqim9xdxy73h7xdk1d37c5my4yam55zxdk858x727zi9lh5s";
-      name = "neochat-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/neochat-23.04.1.tar.xz";
+      sha256 = "1ym5q7gy6h86m50ikn1bdnpcqiaghpw285cgic5h71qdw2jbs067";
+      name = "neochat-23.04.1.tar.xz";
     };
   };
   okular = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/okular-23.04.0.tar.xz";
-      sha256 = "036lpjply4557jmh3a6cl9skfqy2vb8k2zbfv24dz1mzk8lzy3bc";
-      name = "okular-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/okular-23.04.1.tar.xz";
+      sha256 = "1dqxkhqd6ih9rmb69yvpvw9yivw5i2vsh6h7ccqwb6jxd7w71i0w";
+      name = "okular-23.04.1.tar.xz";
     };
   };
   palapeli = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/palapeli-23.04.0.tar.xz";
-      sha256 = "0vn9128fsvb3vmcap7v2l6az6ljq8nl79g06md5z4sp60v80wwyi";
-      name = "palapeli-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/palapeli-23.04.1.tar.xz";
+      sha256 = "0adj99yas78jkzacyxaafqbzl7fn4jb9ryjsanx00y02l9hz8fs0";
+      name = "palapeli-23.04.1.tar.xz";
     };
   };
   parley = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/parley-23.04.0.tar.xz";
-      sha256 = "159x0a4fjiql72ifcmyhqzxp5hnfjyld4pl55wkm37jxwn7zwjy2";
-      name = "parley-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/parley-23.04.1.tar.xz";
+      sha256 = "0lfx5akl1y7na3jyi94hgshv932amk9pgbl0v3hnd8vsfza3xqan";
+      name = "parley-23.04.1.tar.xz";
     };
   };
   partitionmanager = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/partitionmanager-23.04.0.tar.xz";
-      sha256 = "0xqha9bai2hrl12w3xi7xjs8lyn0krzzc7s3l8hwmwvg3ds909ds";
-      name = "partitionmanager-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/partitionmanager-23.04.1.tar.xz";
+      sha256 = "0prj4p56dc95f25msqibgi0g8rg0n9vq60hb3k5388490gyzmiw8";
+      name = "partitionmanager-23.04.1.tar.xz";
     };
   };
   picmi = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/picmi-23.04.0.tar.xz";
-      sha256 = "12fwv2blpavf8mcc1w3cj6wk7wqzksm2hapmmbfad2p7nrcssc4p";
-      name = "picmi-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/picmi-23.04.1.tar.xz";
+      sha256 = "0c8axjwv6bd04adm64iazy23hpxfv1rq3lnqbarzrr54wfhvaqcf";
+      name = "picmi-23.04.1.tar.xz";
     };
   };
   pim-data-exporter = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/pim-data-exporter-23.04.0.tar.xz";
-      sha256 = "17xf5ghsxbqv0mr1pjx07lzrbqlrdanykqk39l5hk40izwmxn8a1";
-      name = "pim-data-exporter-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/pim-data-exporter-23.04.1.tar.xz";
+      sha256 = "1i367m1n7l7xxp9yk6dcjzhdizl54qamba4mw75nrn97dq59fcdk";
+      name = "pim-data-exporter-23.04.1.tar.xz";
     };
   };
   pim-sieve-editor = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/pim-sieve-editor-23.04.0.tar.xz";
-      sha256 = "179cy1a7saqq1ryxxvq7c0qqkv9z5dcgwm5fvglm8wndf01ym21d";
-      name = "pim-sieve-editor-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/pim-sieve-editor-23.04.1.tar.xz";
+      sha256 = "02kmfd97k70wcg967zwvli8fz2pp9i34mjdgj59as0mnmzq9crzc";
+      name = "pim-sieve-editor-23.04.1.tar.xz";
     };
   };
   pimcommon = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/pimcommon-23.04.0.tar.xz";
-      sha256 = "1b41csnqw1ws7nqcda9hr8df5a3dprl778pyis249r2g2m5k8iil";
-      name = "pimcommon-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/pimcommon-23.04.1.tar.xz";
+      sha256 = "1lrabkiqqm4g46w1awqll5a0sikhm318i14aszxpiy1vn8kqn12k";
+      name = "pimcommon-23.04.1.tar.xz";
     };
   };
   plasmatube = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/plasmatube-23.04.0.tar.xz";
-      sha256 = "0zjvlgv7jf476lk31ahb0hrj840kcgbz7vcqinn05dd5m135hglq";
-      name = "plasmatube-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/plasmatube-23.04.1.tar.xz";
+      sha256 = "0c69909my3a7pgvv5vh1c1l57cymvs937lsf0xj3s0ab4bkdkmh2";
+      name = "plasmatube-23.04.1.tar.xz";
     };
   };
   poxml = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/poxml-23.04.0.tar.xz";
-      sha256 = "1y8kn6cjqlc2hxw2bi5fc9j8dgwrkg08rc3zjarzwclvrxcljj3a";
-      name = "poxml-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/poxml-23.04.1.tar.xz";
+      sha256 = "17jhv0n5mr56ghcdhc6a5qhpxx18c4gkr04nn7qv6c5hr0djfd72";
+      name = "poxml-23.04.1.tar.xz";
     };
   };
   print-manager = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/print-manager-23.04.0.tar.xz";
-      sha256 = "1gf5ia39nq5vnmh6casgjvdd73sd17z2ikiqhjw0ma2kyvn2dqxb";
-      name = "print-manager-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/print-manager-23.04.1.tar.xz";
+      sha256 = "1xqvslqsqn39hdmw2dyfs7nd5n57zb3xas5lwbqf5na3zswl5h60";
+      name = "print-manager-23.04.1.tar.xz";
     };
   };
   qmlkonsole = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/qmlkonsole-23.04.0.tar.xz";
-      sha256 = "0ninw5bvdrgq72vc5m0q342jv25gf3w2f6n8jxw1rl1ixfhbs910";
-      name = "qmlkonsole-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/qmlkonsole-23.04.1.tar.xz";
+      sha256 = "1n01xikav041wwcgqq3g9i1k5xfqjafk54jfn68lkn00ykrbh2bi";
+      name = "qmlkonsole-23.04.1.tar.xz";
     };
   };
   rocs = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/rocs-23.04.0.tar.xz";
-      sha256 = "1mlzxqm47ia391xb4imih91xb40r9gwsdgbw0f3cl6rxzjzmv83h";
-      name = "rocs-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/rocs-23.04.1.tar.xz";
+      sha256 = "0g2zwhjkjbl8hj9bm8k5xglmcxb87nw04c2hiznh43s5l4clm7sb";
+      name = "rocs-23.04.1.tar.xz";
     };
   };
   signon-kwallet-extension = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/signon-kwallet-extension-23.04.0.tar.xz";
-      sha256 = "1yz85pdps997bm2074n9gq3xbg5dla716q8np3hx930d8zjdpj87";
-      name = "signon-kwallet-extension-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/signon-kwallet-extension-23.04.1.tar.xz";
+      sha256 = "03bzb4h1dwbkcs1k09w2gj2ddklplgnamhyrdczn69qrk3qyx73r";
+      name = "signon-kwallet-extension-23.04.1.tar.xz";
     };
   };
   skanlite = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/skanlite-23.04.0.tar.xz";
-      sha256 = "136xswpr98xd9cd19rg82iv1243lzyy2rgwplmgf6xdjbv99i0cz";
-      name = "skanlite-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/skanlite-23.04.1.tar.xz";
+      sha256 = "0vng8vfk2vfccqqhpw2j16f6dd1wpln4pizrw1hzrvrwfga7aaz6";
+      name = "skanlite-23.04.1.tar.xz";
     };
   };
   skanpage = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/skanpage-23.04.0.tar.xz";
-      sha256 = "1r149qkjvxs3ywdqjhb52d66j9dllbn3fd3s9dkaqr89hib9yfcr";
-      name = "skanpage-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/skanpage-23.04.1.tar.xz";
+      sha256 = "1zc52n24f9c9wyh8ndh4l7y7a1nh2fqi8gi97y0a6q32pkwbnshi";
+      name = "skanpage-23.04.1.tar.xz";
     };
   };
   spectacle = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/spectacle-23.04.0.tar.xz";
-      sha256 = "05sbs4qq2s99zr0fp12h1dh2sgf889xh6f0h0fq4fa2kidk4m3fv";
-      name = "spectacle-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/spectacle-23.04.1.tar.xz";
+      sha256 = "0kc24wxsr1q1clzjssqi36afdsbqdl3fcvw2plnaald4cr1jwk06";
+      name = "spectacle-23.04.1.tar.xz";
     };
   };
   step = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/step-23.04.0.tar.xz";
-      sha256 = "0jnv8y5lb0bfszx4yrl2bm480js6njjb9db7qzhgdbyh2r0lqgpx";
-      name = "step-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/step-23.04.1.tar.xz";
+      sha256 = "1gcfrk33d3101l8ib9fk121wi8bhj0hgd9w3r8l4nj6s5gx5nj9f";
+      name = "step-23.04.1.tar.xz";
     };
   };
   svgpart = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/svgpart-23.04.0.tar.xz";
-      sha256 = "1jwqna54852pa3zjmcayvkwf64cgh4r4238kipf4x2yin47g5j2i";
-      name = "svgpart-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/svgpart-23.04.1.tar.xz";
+      sha256 = "1d31sd00ffjrbsfnmylcr69w84nzag31h65kpjhbymm23mvyl1w1";
+      name = "svgpart-23.04.1.tar.xz";
     };
   };
   sweeper = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/sweeper-23.04.0.tar.xz";
-      sha256 = "0zzc78g4ka4jvnmjkf3yqcni58gy6cjm795nhf6s5yjjgfg436vj";
-      name = "sweeper-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/sweeper-23.04.1.tar.xz";
+      sha256 = "1bg573plp9h8lfx65vbwwv3v7hypd9p43v2ivpvlkkvkhgzggigh";
+      name = "sweeper-23.04.1.tar.xz";
     };
   };
   telly-skout = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/telly-skout-23.04.0.tar.xz";
-      sha256 = "148smsx6sz5zlsa27g3qqzq8qzw0a1pd2a9kagdiarfcv9ifhhc2";
-      name = "telly-skout-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/telly-skout-23.04.1.tar.xz";
+      sha256 = "0638bxqdwd2hchz4jfxg7cp5k35sqq5yjh0w4qn0335g0dakcarq";
+      name = "telly-skout-23.04.1.tar.xz";
     };
   };
   tokodon = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/tokodon-23.04.0.tar.xz";
-      sha256 = "1ajqf0irjlvmqzlw2v4ybl79g3j4qc9fclh6dillxakwdcn76j40";
-      name = "tokodon-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/tokodon-23.04.1.tar.xz";
+      sha256 = "1v4h0zfafsgirkvvqdsmz63kbds68s1m6y1695qk48ld620p9qc1";
+      name = "tokodon-23.04.1.tar.xz";
     };
   };
   umbrello = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/umbrello-23.04.0.tar.xz";
-      sha256 = "0id4cjs7pc0b5j901gnnj8cai9x0c6ly7nplw4b3164yazc9w878";
-      name = "umbrello-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/umbrello-23.04.1.tar.xz";
+      sha256 = "16ccl3cx66gmcc4kvfhwnjmxdvdwkwmkb28jzmda1jfx408hasnw";
+      name = "umbrello-23.04.1.tar.xz";
     };
   };
   yakuake = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/yakuake-23.04.0.tar.xz";
-      sha256 = "0qf02amikwwdviaw5yr5bgww2s1s83q1bd42sh1gai3g4axrnxhg";
-      name = "yakuake-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/yakuake-23.04.1.tar.xz";
+      sha256 = "08fx90f46vsn2s1zr6g78fnd7cqpqjshb87i4i9401g0l73f5dw9";
+      name = "yakuake-23.04.1.tar.xz";
     };
   };
   zanshin = {
-    version = "23.04.0";
+    version = "23.04.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.0/src/zanshin-23.04.0.tar.xz";
-      sha256 = "1g8bngw3xllw8wgvc2f8qnkgg2kxnfhmfzk6f54h798ynva13vvn";
-      name = "zanshin-23.04.0.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.1/src/zanshin-23.04.1.tar.xz";
+      sha256 = "08a1mbrw1rr774s57i44b0x0flw27hj8g1qvnva96rpyab7zzrbi";
+      name = "zanshin-23.04.1.tar.xz";
     };
   };
 }
