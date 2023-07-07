From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde/gear: 23.04.1 -> 23.04.2
Date: Fri, 07 Jul 2023 05:04:56 +0000
Message-ID: <242006.patch.1ef961982aaa@nixpkgs.nixlore.dev>
In-Reply-To: <242006@nixpkgs.nixlore.dev>
References: <242006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242006/commits/1ef961982aaad8341e949122c815547e2c783fbe
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 588e307c659fe78c17d9d35e12d5226bfc0d3273)
---
 pkgs/applications/kde/angelfish.nix |    2 +-
 pkgs/applications/kde/fetch.sh      |    2 +-
 pkgs/applications/kde/srcs.nix      | 2048 +++++++++++++--------------
 3 files changed, 1026 insertions(+), 1026 deletions(-)

diff --git a/pkgs/applications/kde/angelfish.nix b/pkgs/applications/kde/angelfish.nix
index 1b8855e3e8d5..7e46fdeb0a59 100644
--- a/pkgs/applications/kde/angelfish.nix
+++ b/pkgs/applications/kde/angelfish.nix
@@ -22,7 +22,7 @@
 , srcs
 
 # provided as callPackage input to enable easier overrides through overlays
-, cargoSha256 ? "sha256-whMfpElpFB7D+dHHJrbwINFL4bVpHTlcZX+mdBfiqEE="
+, cargoSha256 ? "sha256-Cgcat/ZJH8I/RzUVWaO24R2lh+tB5foqDnH8Yjs4K1k="
 }:
 
 mkDerivation rec {
diff --git a/pkgs/applications/kde/fetch.sh b/pkgs/applications/kde/fetch.sh
index 4cc137822336..a7def126a972 100644
--- a/pkgs/applications/kde/fetch.sh
+++ b/pkgs/applications/kde/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/release-service/23.04.1/src -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/release-service/23.04.2/src -A '*.tar.xz' )
diff --git a/pkgs/applications/kde/srcs.nix b/pkgs/applications/kde/srcs.nix
index 25db29ad6499..b557804adf26 100644
--- a/pkgs/applications/kde/srcs.nix
+++ b/pkgs/applications/kde/srcs.nix
@@ -4,2051 +4,2051 @@
 
 {
   akonadi = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/akonadi-23.04.1.tar.xz";
-      sha256 = "0khfg1pdz9kr7wyzq6n1b93v75x04nn6qz35yrx5h8ap5m384r9q";
-      name = "akonadi-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/akonadi-23.04.2.tar.xz";
+      sha256 = "1ad6vxrgq45kk9i1wn4kqakdb6c3rngws00zdxnvfqsji5pbi4ay";
+      name = "akonadi-23.04.2.tar.xz";
     };
   };
   akonadi-calendar = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/akonadi-calendar-23.04.1.tar.xz";
-      sha256 = "1wblc53xv0dyaqxfqz234f47rd9fv3pfxdk4jzw07sz3vq2vc0cf";
-      name = "akonadi-calendar-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/akonadi-calendar-23.04.2.tar.xz";
+      sha256 = "1dsms2bamkm4hjsv8bpzkzrrz9m4qkwasxcms5calg1bk8bfbwsw";
+      name = "akonadi-calendar-23.04.2.tar.xz";
     };
   };
   akonadi-calendar-tools = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/akonadi-calendar-tools-23.04.1.tar.xz";
-      sha256 = "1641sc6xr3pbsj47b62blz0gxqj1s1im9180jw1kd2zqsn86fpcx";
-      name = "akonadi-calendar-tools-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/akonadi-calendar-tools-23.04.2.tar.xz";
+      sha256 = "0h850akabylgzflbj4vnva36rnk6v19s34zan5470wdg58gf3bmz";
+      name = "akonadi-calendar-tools-23.04.2.tar.xz";
     };
   };
   akonadi-contacts = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/akonadi-contacts-23.04.1.tar.xz";
-      sha256 = "02d7c9zmgrxwx1b7m8xdg64r85r1mf7yrr2qa5qv68h9fyz0df10";
-      name = "akonadi-contacts-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/akonadi-contacts-23.04.2.tar.xz";
+      sha256 = "0nsxnj4wl0a6d59mk21cim0ik7dyzmz4gw3qmzpzidi3hql532pl";
+      name = "akonadi-contacts-23.04.2.tar.xz";
     };
   };
   akonadi-import-wizard = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/akonadi-import-wizard-23.04.1.tar.xz";
-      sha256 = "1xmv75b2hj761bi891ww6dmax0xcwjbzmmkvz9w3yvw1v90a5jjm";
-      name = "akonadi-import-wizard-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/akonadi-import-wizard-23.04.2.tar.xz";
+      sha256 = "0sd0ahi034vfdmqz66gv1z2s5mk4237x1r0pb3q8sbzlr44mizj2";
+      name = "akonadi-import-wizard-23.04.2.tar.xz";
     };
   };
   akonadi-mime = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/akonadi-mime-23.04.1.tar.xz";
-      sha256 = "1yc5nk3cxc94rzjy9q70i4nrwx43lfkcp0p86akjqzkf0yp7cjyc";
-      name = "akonadi-mime-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/akonadi-mime-23.04.2.tar.xz";
+      sha256 = "00j8vy5bx55b2lpwsl00gb2sbz7bj0dfjqxiznl6na2vjjdhp9l8";
+      name = "akonadi-mime-23.04.2.tar.xz";
     };
   };
   akonadi-notes = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/akonadi-notes-23.04.1.tar.xz";
-      sha256 = "0f0qp7a93bvnfzjnfsz2r0jl794kb4wbdgmzwyd7k4a64s2pzlj4";
-      name = "akonadi-notes-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/akonadi-notes-23.04.2.tar.xz";
+      sha256 = "10cs1ibj8xlckpp4rc7fsbghzjj8rwkzdl75zwc1vr62gv0d2jmj";
+      name = "akonadi-notes-23.04.2.tar.xz";
     };
   };
   akonadi-search = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/akonadi-search-23.04.1.tar.xz";
-      sha256 = "0lcwshcgy0mnq75kcf172sdniq0smjzqy46icqh7dfd98p9rwd68";
-      name = "akonadi-search-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/akonadi-search-23.04.2.tar.xz";
+      sha256 = "0ms2w9h50jhw283558rh19g8b6j3ma62cp2pnr0j6i6zgdy1fds0";
+      name = "akonadi-search-23.04.2.tar.xz";
     };
   };
   akonadiconsole = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/akonadiconsole-23.04.1.tar.xz";
-      sha256 = "1zy7lzha0fnj307h2im42lyp916cpb1nd1ixlag2n16zx01ibg6y";
-      name = "akonadiconsole-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/akonadiconsole-23.04.2.tar.xz";
+      sha256 = "0pbpqzhzf13dysj9wc9bnraj7c9xmhg1g4lcsbfspbl3dj8965pq";
+      name = "akonadiconsole-23.04.2.tar.xz";
     };
   };
   akregator = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/akregator-23.04.1.tar.xz";
-      sha256 = "1m86sk5wjffyvzqzb86c7bvj6v7glmpkib4dvwrv6dyf80jgb9fl";
-      name = "akregator-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/akregator-23.04.2.tar.xz";
+      sha256 = "079gymxwrcga945101qh6msmi9vm7424znjarq3p6w4hi7y0chy1";
+      name = "akregator-23.04.2.tar.xz";
     };
   };
   alligator = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/alligator-23.04.1.tar.xz";
-      sha256 = "08mc0kdkgkff7ksvwjrmy7h571qy0r48i7hi256z6yysvn31mj3h";
-      name = "alligator-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/alligator-23.04.2.tar.xz";
+      sha256 = "00lb2b3mhwrhisy8djnyf479bic2cj21l3938n256cigl06g4hz2";
+      name = "alligator-23.04.2.tar.xz";
     };
   };
   analitza = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/analitza-23.04.1.tar.xz";
-      sha256 = "1c3liydmpwr64d1iv7m3mrq7v4xkcvl5w60mhw4z2mpzs0pqncpr";
-      name = "analitza-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/analitza-23.04.2.tar.xz";
+      sha256 = "0h7nsl4lss34y838dfl98kjx2kp8vdvn3xrnsvzhnzr1fzffapcv";
+      name = "analitza-23.04.2.tar.xz";
     };
   };
   angelfish = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/angelfish-23.04.1.tar.xz";
-      sha256 = "1x5fqa6i0043lyhh1pz34qmk8dnck43g0ikqcxwa0w4z279fdk46";
-      name = "angelfish-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/angelfish-23.04.2.tar.xz";
+      sha256 = "0lyj8n5w2jnmszms9zrwc3rkhk80ad02x77g181lpcfxgwyy2q0q";
+      name = "angelfish-23.04.2.tar.xz";
     };
   };
   ark = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/ark-23.04.1.tar.xz";
-      sha256 = "1d154gqnkg1rvmcwzzdcs3fca6al3rx5qjaqpy638cv7nafijlj8";
-      name = "ark-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/ark-23.04.2.tar.xz";
+      sha256 = "1b34wh1x5nyqv0zzm2gmrp77b33ihvhi0xqslpxp4rzc5856sf6y";
+      name = "ark-23.04.2.tar.xz";
     };
   };
   artikulate = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/artikulate-23.04.1.tar.xz";
-      sha256 = "1gwgywam39bzfcnrc2z4q4j0flilzhjvb6lm6aanx6zjhfhqr4ni";
-      name = "artikulate-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/artikulate-23.04.2.tar.xz";
+      sha256 = "183lhxvwr58xmrc5mai0ny8syi91xxhj1s389qb5l8vgrbx1yhax";
+      name = "artikulate-23.04.2.tar.xz";
     };
   };
   audiocd-kio = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/audiocd-kio-23.04.1.tar.xz";
-      sha256 = "1ipkc5dajk9qbjf1awk9dgs5hqibbnhkzja9n4z66g5zslhhwa6n";
-      name = "audiocd-kio-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/audiocd-kio-23.04.2.tar.xz";
+      sha256 = "1wjvaz9lg2fjsrj4jhhz56km7dcilh4kf5zbmnlvm75paij0ih1c";
+      name = "audiocd-kio-23.04.2.tar.xz";
     };
   };
   audiotube = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/audiotube-23.04.1.tar.xz";
-      sha256 = "0plvvia88ac1kfp9rmlgpcviknfvymk4v61455pxd0pzn768iik0";
-      name = "audiotube-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/audiotube-23.04.2.tar.xz";
+      sha256 = "1p4dbys64cjaczh6fkli1qkf5g24nqwd594g4246q2gbdwphp3zv";
+      name = "audiotube-23.04.2.tar.xz";
     };
   };
   baloo-widgets = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/baloo-widgets-23.04.1.tar.xz";
-      sha256 = "0iypxszifvy2agqk0mv9w7ss7fm8dpqjaw65ckqpgfj6lyf1wih0";
-      name = "baloo-widgets-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/baloo-widgets-23.04.2.tar.xz";
+      sha256 = "0rlbm49hl4ri75aqrfz2l98as5snm4c8a1g0a3ladc0sh691786k";
+      name = "baloo-widgets-23.04.2.tar.xz";
     };
   };
   blinken = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/blinken-23.04.1.tar.xz";
-      sha256 = "1h86w9ds9dzkj9blx0ksrcyrnj8rwljdk25gw8fgxjp9xim2k370";
-      name = "blinken-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/blinken-23.04.2.tar.xz";
+      sha256 = "1wqwyg2zwap78shw2q75k2cd28v8z0szn67il619bib6a9riyri7";
+      name = "blinken-23.04.2.tar.xz";
     };
   };
   bomber = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/bomber-23.04.1.tar.xz";
-      sha256 = "0z5fiqz6fr6pkxnck0q8xsmd66cd5a5s8967gy47xh88i4w75iq3";
-      name = "bomber-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/bomber-23.04.2.tar.xz";
+      sha256 = "0hbp9gjpwbwxwgszp1ck3nh705bh72h52agcdvxab5i3qclrhsig";
+      name = "bomber-23.04.2.tar.xz";
     };
   };
   bovo = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/bovo-23.04.1.tar.xz";
-      sha256 = "0a3ixz5c1rlndxfmickpb3wmg8m25hnxina8h9mvbbp11zx5694v";
-      name = "bovo-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/bovo-23.04.2.tar.xz";
+      sha256 = "0jjbz57il7cm4qp2s1g9wj36qvmpn48dcyic0yqklqcl4ppiqv9w";
+      name = "bovo-23.04.2.tar.xz";
     };
   };
   calendarsupport = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/calendarsupport-23.04.1.tar.xz";
-      sha256 = "1h4m85fk5kah2nn91irs35nmf3zmgfq99ql3q7qzcbcbnyci0a12";
-      name = "calendarsupport-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/calendarsupport-23.04.2.tar.xz";
+      sha256 = "1pjmr114jjvlkac98nsq06bbh1zl84kvrn4zk9mrhsqxxwd1zbrd";
+      name = "calendarsupport-23.04.2.tar.xz";
     };
   };
   calindori = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/calindori-23.04.1.tar.xz";
-      sha256 = "1ki06m1l0vrszsk4dqfsx7g97id4wjk1ak5n8xpkr0kny82zkqjs";
-      name = "calindori-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/calindori-23.04.2.tar.xz";
+      sha256 = "1fbixskhvsqck7wsqv8qmcg7a9kx1sicdzcwdkbjpq8wzdk8vi5g";
+      name = "calindori-23.04.2.tar.xz";
     };
   };
   cantor = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/cantor-23.04.1.tar.xz";
-      sha256 = "0m7c2lhwyl6p4ajcy4lmv5wqqy6p3xn2phdav12qb953k5y0nh63";
-      name = "cantor-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/cantor-23.04.2.tar.xz";
+      sha256 = "14299x66iqdflpbzx1fjv2nxbhjhlsi380k56z2jvln18zalv1ki";
+      name = "cantor-23.04.2.tar.xz";
     };
   };
   cervisia = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/cervisia-23.04.1.tar.xz";
-      sha256 = "1q3266ql16krhm46y729kn8m67i336bknyi54b8ax9n00pgsrsh7";
-      name = "cervisia-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/cervisia-23.04.2.tar.xz";
+      sha256 = "050aa55kh6wgzq141b0y9cfsdfhrjpwd8xymjgj8p1fwkwhhy62c";
+      name = "cervisia-23.04.2.tar.xz";
     };
   };
   colord-kde = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/colord-kde-23.04.1.tar.xz";
-      sha256 = "03va1w2gdh42jnwpscb7660lmgxgpc913bz3kincpp0gzq269siw";
-      name = "colord-kde-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/colord-kde-23.04.2.tar.xz";
+      sha256 = "0ldm3frxjj3x1xq773mxlbz2af6ffa3rh6azp8jp419skq99j7xq";
+      name = "colord-kde-23.04.2.tar.xz";
     };
   };
   dolphin = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/dolphin-23.04.1.tar.xz";
-      sha256 = "1p856qfjfpaz6fxb8d0lvn4sd0qz6v558rkikq2glbfn0vxx04rq";
-      name = "dolphin-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/dolphin-23.04.2.tar.xz";
+      sha256 = "0iv1gzci2j50ds1m6ln9znbda678swaqrl989qlsf0fi3ag9jkil";
+      name = "dolphin-23.04.2.tar.xz";
     };
   };
   dolphin-plugins = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/dolphin-plugins-23.04.1.tar.xz";
-      sha256 = "1dfx7k82xh9wa5y6rv0i956nr1nz9rnwpjxgr8vxmg6h51fn08jr";
-      name = "dolphin-plugins-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/dolphin-plugins-23.04.2.tar.xz";
+      sha256 = "1psxfnxwf43cq4cswizdl768nbvr4pnbw15nrs6zzqs4jysf1ldw";
+      name = "dolphin-plugins-23.04.2.tar.xz";
     };
   };
   dragon = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/dragon-23.04.1.tar.xz";
-      sha256 = "1xn8mxqkm56dx9qizphvkd0xjg9xjbkhqpn50x26yvym6gsmz93w";
-      name = "dragon-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/dragon-23.04.2.tar.xz";
+      sha256 = "15cxdc86qkyhjv8gr84az7i747jdx9lr8gjc3lfr7dgs8daj7r3g";
+      name = "dragon-23.04.2.tar.xz";
     };
   };
   elisa = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/elisa-23.04.1.tar.xz";
-      sha256 = "0fjkb057zm23rafv5zv0faj73538dm8ldq78rdxg3nm4hf72kaq3";
-      name = "elisa-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/elisa-23.04.2.tar.xz";
+      sha256 = "0ypay50as6iiizpmbz03gjs37fa62js0j77yr98wmma1k9xx8vyi";
+      name = "elisa-23.04.2.tar.xz";
     };
   };
   eventviews = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/eventviews-23.04.1.tar.xz";
-      sha256 = "04i24i2d95gmjhar5r8zpyff02615s2rvz2z5688d1lwjfdhkxnj";
-      name = "eventviews-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/eventviews-23.04.2.tar.xz";
+      sha256 = "02315f7bh9zy4jlw3ry8a89iv7f517m7ks991pabbrssrq5004by";
+      name = "eventviews-23.04.2.tar.xz";
     };
   };
   falkon = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/falkon-23.04.1.tar.xz";
-      sha256 = "00lz04vr54yj35r0q12j4kdp1xayzqfyi3lsjplhmybd9lic0sy5";
-      name = "falkon-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/falkon-23.04.2.tar.xz";
+      sha256 = "1jd2g89nrzm3xgjb6lr4prjhhhddw4x9sc3g8cc3y7c213x04hn1";
+      name = "falkon-23.04.2.tar.xz";
     };
   };
   ffmpegthumbs = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/ffmpegthumbs-23.04.1.tar.xz";
-      sha256 = "0bza8md28d5gy0ykibr0zfhgq6fpkparb0z2axp40s1vk6h769fq";
-      name = "ffmpegthumbs-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/ffmpegthumbs-23.04.2.tar.xz";
+      sha256 = "034ck09snsmf51b407y3wi7cm5c0x7b00cchczi1hq3fv92cb0gv";
+      name = "ffmpegthumbs-23.04.2.tar.xz";
     };
   };
   filelight = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/filelight-23.04.1.tar.xz";
-      sha256 = "0j73bbhqgy8ahjqy9pm0haqxalfpcb0w09kghvsyjvrxf7d0kh3q";
-      name = "filelight-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/filelight-23.04.2.tar.xz";
+      sha256 = "03c5v45mak0wsd2w63wnd8x8a33ac5cs54ri64mip775g42a13rw";
+      name = "filelight-23.04.2.tar.xz";
     };
   };
   ghostwriter = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/ghostwriter-23.04.1.tar.xz";
-      sha256 = "0b4gpkh8k57fr8yawlcl5v1bbpfhbwkgk7cn747h3q54lfkq4wdc";
-      name = "ghostwriter-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/ghostwriter-23.04.2.tar.xz";
+      sha256 = "1nmxxy0q5d8dh9ifjqyr3b0cm55g1hixrq80rnb9afl6f29ir2yv";
+      name = "ghostwriter-23.04.2.tar.xz";
     };
   };
   granatier = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/granatier-23.04.1.tar.xz";
-      sha256 = "1r1vn88kkcrbjd8h81zwpwgxms8pxz8rcqdjv485yaa69lrph97h";
-      name = "granatier-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/granatier-23.04.2.tar.xz";
+      sha256 = "0k130rwdmqals75w2m94ldc2sx8cgqrp6jyp9pkz5s56w27jllyl";
+      name = "granatier-23.04.2.tar.xz";
     };
   };
   grantlee-editor = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/grantlee-editor-23.04.1.tar.xz";
-      sha256 = "0gykv9mf4z5kam03chwmhja58zm09w4fk7kk447bk9ssdn0psiaq";
-      name = "grantlee-editor-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/grantlee-editor-23.04.2.tar.xz";
+      sha256 = "0rb7chgrgk9wcjl01rcy53sfc4db19lfaw0cs1m8mj4h195r2ig5";
+      name = "grantlee-editor-23.04.2.tar.xz";
     };
   };
   grantleetheme = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/grantleetheme-23.04.1.tar.xz";
-      sha256 = "1qg11pq5gaw896si8hka0lpqq0a29xhhs6n7scav8mrb725rd2mz";
-      name = "grantleetheme-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/grantleetheme-23.04.2.tar.xz";
+      sha256 = "06gcgb0k65a2qv6q3wkizwrkwdicw32fm0kkp80hlmjyhgmbda6b";
+      name = "grantleetheme-23.04.2.tar.xz";
     };
   };
   gwenview = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/gwenview-23.04.1.tar.xz";
-      sha256 = "1mdhr3z10lhscpd7d4bs1vy2ibvp78323ll5ijhsl3pjk5cp875i";
-      name = "gwenview-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/gwenview-23.04.2.tar.xz";
+      sha256 = "08kr8wqng3nm2rldi381p56l32vpn8zwd1m1k21fllqsjd4ya7dz";
+      name = "gwenview-23.04.2.tar.xz";
     };
   };
   incidenceeditor = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/incidenceeditor-23.04.1.tar.xz";
-      sha256 = "1l0ipc4vdyri1c72ybmcind6vcsm8gmwsy0s4mh8xgqs52m0w94z";
-      name = "incidenceeditor-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/incidenceeditor-23.04.2.tar.xz";
+      sha256 = "1kd2cwzrhldc4b0j77kwpza5km2k4ql2rqgbxi5c6w64qnpvy0xk";
+      name = "incidenceeditor-23.04.2.tar.xz";
     };
   };
   itinerary = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/itinerary-23.04.1.tar.xz";
-      sha256 = "1l0ab5vc9780fc5mk8sk44ryhd6mj8f314x262mgm5b9y5283wj9";
-      name = "itinerary-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/itinerary-23.04.2.tar.xz";
+      sha256 = "1ssiwv6i2gfvbr08km6maxi47mdsgsdl8h9wl6p2b8pl56qlrqbl";
+      name = "itinerary-23.04.2.tar.xz";
     };
   };
   juk = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/juk-23.04.1.tar.xz";
-      sha256 = "1z38kf7jiwm19qzi662q5l23g86afq61wyvjlfawny851iqxb283";
-      name = "juk-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/juk-23.04.2.tar.xz";
+      sha256 = "16rhaf5m98657vamsy5irkav0y3ivxhl7rmi147b3xqdl2v4mi3a";
+      name = "juk-23.04.2.tar.xz";
     };
   };
   k3b = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/k3b-23.04.1.tar.xz";
-      sha256 = "0s4rbcvqrpjni03nd3njldsyhpvg5pypryjc9blqmr3id5fnkw9q";
-      name = "k3b-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/k3b-23.04.2.tar.xz";
+      sha256 = "0vkr9s4xnyzscnjd7h2z8bs50djdxfn99xyws0pjwi7c7iia4ixx";
+      name = "k3b-23.04.2.tar.xz";
     };
   };
   kaccounts-integration = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kaccounts-integration-23.04.1.tar.xz";
-      sha256 = "0lhfqcqvnw6vaszd1iyifljxx4fzwgikrhpwgavgx4nlkrrc9p05";
-      name = "kaccounts-integration-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kaccounts-integration-23.04.2.tar.xz";
+      sha256 = "0mbdrvhga3xvj7z5nwr8j77yh94r0bl4iivcld1jnhsz1y7wkshh";
+      name = "kaccounts-integration-23.04.2.tar.xz";
     };
   };
   kaccounts-providers = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kaccounts-providers-23.04.1.tar.xz";
-      sha256 = "1vrzd924fl9sdr3kyr88mhr5dsk8avjg00h6jvq91cxl8n94r6wn";
-      name = "kaccounts-providers-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kaccounts-providers-23.04.2.tar.xz";
+      sha256 = "0i8a57cgz0fv1qmd4dbrz1f65h35026nhfmpi5qh4yg9hjh0sd8h";
+      name = "kaccounts-providers-23.04.2.tar.xz";
     };
   };
   kaddressbook = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kaddressbook-23.04.1.tar.xz";
-      sha256 = "1qmzz94q17ljrqm6qmm7jvgbi5ipw4y5s84cya4c2gw78yc0f323";
-      name = "kaddressbook-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kaddressbook-23.04.2.tar.xz";
+      sha256 = "08h5h1jldkxr7chbcxpqdgpzscid35428mx1s80m7qpq4a2ybdlh";
+      name = "kaddressbook-23.04.2.tar.xz";
     };
   };
   kajongg = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kajongg-23.04.1.tar.xz";
-      sha256 = "1jpigjsy4k59kyvmn65qkcv2h5j3jrijjiv7ikxpmpj6fa4babvq";
-      name = "kajongg-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kajongg-23.04.2.tar.xz";
+      sha256 = "1fzm3akl6wjyspqd941nc4anqsk9axpi6g66l89i0vc51rgg8wdh";
+      name = "kajongg-23.04.2.tar.xz";
     };
   };
   kalarm = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kalarm-23.04.1.tar.xz";
-      sha256 = "1skziiw85jizg5k1l0b0hq3l8kcasqmz1b7yi1zmw3n9jj36n11k";
-      name = "kalarm-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kalarm-23.04.2.tar.xz";
+      sha256 = "060fhdxnq3h9vvizgl5a0bkf6wfj9q4kyhip72kb4sgdlqf03ajk";
+      name = "kalarm-23.04.2.tar.xz";
     };
   };
   kalendar = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kalendar-23.04.1.tar.xz";
-      sha256 = "1c5afrmfaci03wzrxv60mwsapcdn17sxqhhp07hfcv5xa6p7cf3p";
-      name = "kalendar-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kalendar-23.04.2.tar.xz";
+      sha256 = "1adwr9s4fmiczw5fsjklxl7sh1qmdfiqj1yd0ikzxh488dr2qmqr";
+      name = "kalendar-23.04.2.tar.xz";
     };
   };
   kalgebra = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kalgebra-23.04.1.tar.xz";
-      sha256 = "0661g7nyv7hmjdmhf2xmslsx5iw7361ih7bavd9w22kpms18nqa6";
-      name = "kalgebra-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kalgebra-23.04.2.tar.xz";
+      sha256 = "1vya7lxwbm7nmh0aj6yxjz8akpw4yf32j9s84zr6lnb3b8drhwlz";
+      name = "kalgebra-23.04.2.tar.xz";
     };
   };
   kalk = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kalk-23.04.1.tar.xz";
-      sha256 = "19lwd1q92h8km1fijgz4xk4vy57zaviylbhr5raxlp8ibfasnj4p";
-      name = "kalk-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kalk-23.04.2.tar.xz";
+      sha256 = "10svgv8qmpxjrzrni3psm959pkak32nbn4mh5nz75lipqg2d3c4h";
+      name = "kalk-23.04.2.tar.xz";
     };
   };
   kalzium = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kalzium-23.04.1.tar.xz";
-      sha256 = "1s8vifs56viiyghc7kvlmbjznwf9brq0q20qjavy9aiq4hnkffc3";
-      name = "kalzium-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kalzium-23.04.2.tar.xz";
+      sha256 = "1lcc1zf2jxl6xwc49k2vp8ai4qmar43iz8qq0ldlaxpxlj30x544";
+      name = "kalzium-23.04.2.tar.xz";
     };
   };
   kamera = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kamera-23.04.1.tar.xz";
-      sha256 = "1z2sdh03hv22rva6v9csm3x54vajlg1p70r8y24fzj75hg83jlwa";
-      name = "kamera-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kamera-23.04.2.tar.xz";
+      sha256 = "07hx7nz5n5n8id2nilrhcln1xjkibcagfbx3i3fgmvwysmygyyfg";
+      name = "kamera-23.04.2.tar.xz";
     };
   };
   kamoso = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kamoso-23.04.1.tar.xz";
-      sha256 = "06hwnashqnq6zag4ymwfk3ll3f7j7xxjqgqpvrvfxfag7fnzgar3";
-      name = "kamoso-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kamoso-23.04.2.tar.xz";
+      sha256 = "0mvbscq492vv9zq84dqy15v0wlg91071dz30lhshpmyilxibivwg";
+      name = "kamoso-23.04.2.tar.xz";
     };
   };
   kanagram = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kanagram-23.04.1.tar.xz";
-      sha256 = "0w830lhqpmi86n37gkg53j57l1ybwrgknginnyd19qlkajxx8v6d";
-      name = "kanagram-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kanagram-23.04.2.tar.xz";
+      sha256 = "0f85flkil6n201h1m22mp7g6hr8b81xyl5gl6a6c26zf5jmc6fsq";
+      name = "kanagram-23.04.2.tar.xz";
     };
   };
   kapman = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kapman-23.04.1.tar.xz";
-      sha256 = "1w2hfd1g1mncwzv3xmgl48flcpp2g42vw9r57rdncrslipincqm6";
-      name = "kapman-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kapman-23.04.2.tar.xz";
+      sha256 = "1021rhfs3akifrnmlsqn0p02jl1bhb700ma19hqwzaw1asy8hazp";
+      name = "kapman-23.04.2.tar.xz";
     };
   };
   kapptemplate = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kapptemplate-23.04.1.tar.xz";
-      sha256 = "1as8nwpxfcaz4sf8l6mb4bbns1m2qja4aqvkplzz1avwhq3pw4p0";
-      name = "kapptemplate-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kapptemplate-23.04.2.tar.xz";
+      sha256 = "102h2s338xbgfb60lch5hhpf0rqkrdccyiim7rywlbvrnyb2j7dy";
+      name = "kapptemplate-23.04.2.tar.xz";
     };
   };
   kasts = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kasts-23.04.1.tar.xz";
-      sha256 = "0ih7mjgbvf8z68sn6ifnhdrmaccsgr9gff61901xwl14rpkqy46m";
-      name = "kasts-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kasts-23.04.2.tar.xz";
+      sha256 = "0sg0xxcsihz48g4fsmsipy3y0xc020i51g7f71f3pm5bwprprif6";
+      name = "kasts-23.04.2.tar.xz";
     };
   };
   kate = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kate-23.04.1.tar.xz";
-      sha256 = "1w0piqxrbmcxpzga5gqiii2a03dqd58a8wac0vj40s3hx47lnf2w";
-      name = "kate-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kate-23.04.2.tar.xz";
+      sha256 = "11a4yyb3wg6q32wn18mr2igq2zbms3g8jcz6siqxf70grfih7cbx";
+      name = "kate-23.04.2.tar.xz";
     };
   };
   katomic = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/katomic-23.04.1.tar.xz";
-      sha256 = "1a639yq1v2glhjmdcwb79mr36pdc12mjfraxzm1lijb8wz0pbxjz";
-      name = "katomic-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/katomic-23.04.2.tar.xz";
+      sha256 = "0f1k55l6fnmadyk2y069n3qiwbx3x3l9i9dwrjnpwrl1icy53j54";
+      name = "katomic-23.04.2.tar.xz";
     };
   };
   kbackup = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kbackup-23.04.1.tar.xz";
-      sha256 = "08zb8hj5b1m0kvx82nz9dsaxzv6a1l7r3fhgbpbyzlrdlhlz79n8";
-      name = "kbackup-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kbackup-23.04.2.tar.xz";
+      sha256 = "1vckim2nn3flvk3in7gcsl5c46q9n5q8kcjcaqsvh9wyfkmifl11";
+      name = "kbackup-23.04.2.tar.xz";
     };
   };
   kblackbox = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kblackbox-23.04.1.tar.xz";
-      sha256 = "0n98wisc0qz7jz7jx5vi20wjap5zxb119ppyfhvwv80z8z3ilcp4";
-      name = "kblackbox-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kblackbox-23.04.2.tar.xz";
+      sha256 = "0p4smv8s8hj9cq7cqh4zw604jnharqv2pcrj27lqzhid6rqraciq";
+      name = "kblackbox-23.04.2.tar.xz";
     };
   };
   kblocks = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kblocks-23.04.1.tar.xz";
-      sha256 = "10555jr2vgp3vgib1088w5sc2nv4wsfd986xylrgpd60gqkqz15k";
-      name = "kblocks-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kblocks-23.04.2.tar.xz";
+      sha256 = "1y6psrvv32mwrff327f7njdv0fyqgyqp23j123lp7822dmq06kax";
+      name = "kblocks-23.04.2.tar.xz";
     };
   };
   kbounce = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kbounce-23.04.1.tar.xz";
-      sha256 = "0mj4jl69xf51y3rvz6w1srqk9v3ykbqfyk15aiavpaj9zlqwy7nv";
-      name = "kbounce-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kbounce-23.04.2.tar.xz";
+      sha256 = "0g8mdwclki82bbjix4qjyq7ncjbnhpk5gjjr0k84wawq7rszknc8";
+      name = "kbounce-23.04.2.tar.xz";
     };
   };
   kbreakout = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kbreakout-23.04.1.tar.xz";
-      sha256 = "158h4j5jfadm5j15a56hh430idds5ys1mmsnwih7d848xd7migks";
-      name = "kbreakout-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kbreakout-23.04.2.tar.xz";
+      sha256 = "14xlmvnfsn54v5g4ik44nxqcw70qx9ra7dhv5aw0xmsmcg1m15mw";
+      name = "kbreakout-23.04.2.tar.xz";
     };
   };
   kbruch = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kbruch-23.04.1.tar.xz";
-      sha256 = "1vdw66qxn1q93w9ji5qiyl26ixdwc1pfvrr94jzblyyh4n7ynp5j";
-      name = "kbruch-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kbruch-23.04.2.tar.xz";
+      sha256 = "07n6bhhxwa2csk0x7xif4w8psrk328lwihcb6a53jm2wnl2z55pk";
+      name = "kbruch-23.04.2.tar.xz";
     };
   };
   kcachegrind = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kcachegrind-23.04.1.tar.xz";
-      sha256 = "1sklcai026ai8kqrmw6zf442zflsc8zkrcmylfibzwcvn6gngm4i";
-      name = "kcachegrind-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kcachegrind-23.04.2.tar.xz";
+      sha256 = "00jrj69zqnjmfyprc1g0ilfnn43g9nbh8vnhj62nwfayx34prccv";
+      name = "kcachegrind-23.04.2.tar.xz";
     };
   };
   kcalc = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kcalc-23.04.1.tar.xz";
-      sha256 = "0crnh0b9zksflrywjnq6ch7qbmch6nqwdiy5ixkhv89pbrmkajly";
-      name = "kcalc-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kcalc-23.04.2.tar.xz";
+      sha256 = "1fzr2nrlzdnm9japxmcd4d90sj3frhham8yidrxzxhnbcry7x5xd";
+      name = "kcalc-23.04.2.tar.xz";
     };
   };
   kcalutils = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kcalutils-23.04.1.tar.xz";
-      sha256 = "0bf09sdfxp6k538086yfqg9c9093jszqnwv56d67gqa2w6wi5by6";
-      name = "kcalutils-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kcalutils-23.04.2.tar.xz";
+      sha256 = "1pbq6vgqv6qpgcrbf7kray5rjnqnpwk7c358k2bcd9zavvv3slq9";
+      name = "kcalutils-23.04.2.tar.xz";
     };
   };
   kcharselect = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kcharselect-23.04.1.tar.xz";
-      sha256 = "00p19r9ybbdbg7mj9jldjb003p1hv2v60xkpsy2r33q68sqjmgj2";
-      name = "kcharselect-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kcharselect-23.04.2.tar.xz";
+      sha256 = "10sgwkxp6d3j52inx18b3gqmcl0jykyb5x4gfx0ds6jci19wafqx";
+      name = "kcharselect-23.04.2.tar.xz";
     };
   };
   kclock = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kclock-23.04.1.tar.xz";
-      sha256 = "0sxs434slvkc93n46n7sgmcahf5yr2ci00v5wj6hfmqwbkb8c795";
-      name = "kclock-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kclock-23.04.2.tar.xz";
+      sha256 = "1d6nsf0qf8w5bvmf4s51qh4rrrg0ypnq64xgfhmjsyawb8r8vx4k";
+      name = "kclock-23.04.2.tar.xz";
     };
   };
   kcolorchooser = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kcolorchooser-23.04.1.tar.xz";
-      sha256 = "0agk945vmp0b7ywlyhrcjszspipr8j0s93pr5p8kvyw1ldl3z6pz";
-      name = "kcolorchooser-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kcolorchooser-23.04.2.tar.xz";
+      sha256 = "17sjwnvp2kz7j578n9l8cpfbvx0pfxqysmkqcfwwk7xjsnmjlxm3";
+      name = "kcolorchooser-23.04.2.tar.xz";
     };
   };
   kcron = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kcron-23.04.1.tar.xz";
-      sha256 = "0nazn3656nqwlk6gzqvl5bhfxilqd0xa8mg2xwx8kn9lm7jn79i0";
-      name = "kcron-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kcron-23.04.2.tar.xz";
+      sha256 = "1lqglsy8q7jfjzq35ix9hrn9gj55b9mzm8h0cijh8hrhf47niwk4";
+      name = "kcron-23.04.2.tar.xz";
     };
   };
   kde-dev-scripts = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kde-dev-scripts-23.04.1.tar.xz";
-      sha256 = "01p5dc55ap54gfz6p7q579pz0sbcmr6xqc41dr1dc46fy4wrd9in";
-      name = "kde-dev-scripts-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kde-dev-scripts-23.04.2.tar.xz";
+      sha256 = "0y72sm2dl392nydwwh71ys4pwcrdxxpiisxshnfgsv6hbximq64f";
+      name = "kde-dev-scripts-23.04.2.tar.xz";
     };
   };
   kde-dev-utils = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kde-dev-utils-23.04.1.tar.xz";
-      sha256 = "06a8avax50lb8y65jsbfk6bmnby6cihswfx3g8jkq2k6jw8ksa81";
-      name = "kde-dev-utils-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kde-dev-utils-23.04.2.tar.xz";
+      sha256 = "03cc347bg0ph30m3wv3gpblihp7hnnp8xhfgb911ws9qwg2ywzky";
+      name = "kde-dev-utils-23.04.2.tar.xz";
     };
   };
   kde-inotify-survey = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kde-inotify-survey-23.04.1.tar.xz";
-      sha256 = "1m5x2v8b2wr74bmcga27dc51r3n8r4j27zc0z9nvgbm9baj902qf";
-      name = "kde-inotify-survey-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kde-inotify-survey-23.04.2.tar.xz";
+      sha256 = "1jlhan5n4rkvbqpb2ppq8qvnas76zwaw2a988317rlwx56ncma3y";
+      name = "kde-inotify-survey-23.04.2.tar.xz";
     };
   };
   kdebugsettings = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kdebugsettings-23.04.1.tar.xz";
-      sha256 = "18pqzrjp8yi874v5arkbr9rw0bg72mh54mlzinyyrjplrv783ihr";
-      name = "kdebugsettings-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kdebugsettings-23.04.2.tar.xz";
+      sha256 = "11jd8rh1ciswy7w9pm3nmc7w0gpyzbg3d5hknrnw6byld92fj6md";
+      name = "kdebugsettings-23.04.2.tar.xz";
     };
   };
   kdeconnect-kde = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kdeconnect-kde-23.04.1.tar.xz";
-      sha256 = "1i09gnbq74y1c7qcqgjzpa5ns4zai7wxsxggikz6ak58pvh382q7";
-      name = "kdeconnect-kde-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kdeconnect-kde-23.04.2.tar.xz";
+      sha256 = "002s8kxmwqnfkq674rd67sjqh0xc2kyp0y1sc0cnwzpg18zbxnrf";
+      name = "kdeconnect-kde-23.04.2.tar.xz";
     };
   };
   kdeedu-data = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kdeedu-data-23.04.1.tar.xz";
-      sha256 = "17n33lbq1hw6dhrwlwv82a3wynz0g8asza16xi398bayavjlsndg";
-      name = "kdeedu-data-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kdeedu-data-23.04.2.tar.xz";
+      sha256 = "1zp897cnb79422nfyg0nxn2z50zsikyppywazkry6s5zf0gnp7ds";
+      name = "kdeedu-data-23.04.2.tar.xz";
     };
   };
   kdegraphics-mobipocket = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kdegraphics-mobipocket-23.04.1.tar.xz";
-      sha256 = "0hb9rhibh093gff3df58c6xwqd4s35rn75mqxmz3jikwnszsgpa8";
-      name = "kdegraphics-mobipocket-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kdegraphics-mobipocket-23.04.2.tar.xz";
+      sha256 = "00nq83sgkfhniqywbl1f7bs45slbr5fajhzh1wdwq5pv3fdg568x";
+      name = "kdegraphics-mobipocket-23.04.2.tar.xz";
     };
   };
   kdegraphics-thumbnailers = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kdegraphics-thumbnailers-23.04.1.tar.xz";
-      sha256 = "1bp3dgg3kjhksnrjvp6i3nm73fkldn6j0fqa99s8zfbavdyx64a5";
-      name = "kdegraphics-thumbnailers-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kdegraphics-thumbnailers-23.04.2.tar.xz";
+      sha256 = "1442ln7aygkqhzhb40blb0s9q83rw6hamslg9gx10nkbp5966i99";
+      name = "kdegraphics-thumbnailers-23.04.2.tar.xz";
     };
   };
   kdenetwork-filesharing = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kdenetwork-filesharing-23.04.1.tar.xz";
-      sha256 = "1hggmk79k1mfsf7l3sx05dh7iahdlfsgq6spidkl026ngmd21nwi";
-      name = "kdenetwork-filesharing-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kdenetwork-filesharing-23.04.2.tar.xz";
+      sha256 = "1wkqv6bh7cr92l77z084gl829c2sw1fgjzkqwd8c62qckbzrxwyc";
+      name = "kdenetwork-filesharing-23.04.2.tar.xz";
     };
   };
   kdenlive = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kdenlive-23.04.1.tar.xz";
-      sha256 = "0jyhwyc1f2fnh2jn0hvhniav87mrda2y2zni1mlm1s0p038g2z4m";
-      name = "kdenlive-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kdenlive-23.04.2.tar.xz";
+      sha256 = "14jr4mx8z5ysk5w9agbg74nrkgksxkrs7xv3ibl3c98d00p4yxcg";
+      name = "kdenlive-23.04.2.tar.xz";
     };
   };
   kdepim-addons = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kdepim-addons-23.04.1.tar.xz";
-      sha256 = "0k0hsj9a234hcy66ppj4alfdn4hnfsd4gfqj2533hh5jkkkki39d";
-      name = "kdepim-addons-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kdepim-addons-23.04.2.tar.xz";
+      sha256 = "167ppghvs4yj24plpd756116jifi0ampd4bmyngini17cihyd6sx";
+      name = "kdepim-addons-23.04.2.tar.xz";
     };
   };
   kdepim-runtime = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kdepim-runtime-23.04.1.tar.xz";
-      sha256 = "0wws45pi3n45jq67svmhwfxqqlr640dmya7jg83md08vsgvg1svl";
-      name = "kdepim-runtime-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kdepim-runtime-23.04.2.tar.xz";
+      sha256 = "0w4gyavraz2i59wvwgr5fl6q79gm7a58a2yp07wj3s7ra0pkfzcq";
+      name = "kdepim-runtime-23.04.2.tar.xz";
     };
   };
   kdesdk-kio = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kdesdk-kio-23.04.1.tar.xz";
-      sha256 = "1qrffia117vrrb4fpg5s39yjdfjjz6iyjybrr2hh8pc9w10q6rkp";
-      name = "kdesdk-kio-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kdesdk-kio-23.04.2.tar.xz";
+      sha256 = "11sbhncbb16ccgg4g0q68xhmmrk93wgdhdq9v54sba52vv19ln1f";
+      name = "kdesdk-kio-23.04.2.tar.xz";
     };
   };
   kdesdk-thumbnailers = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kdesdk-thumbnailers-23.04.1.tar.xz";
-      sha256 = "18p5h0nmpj1ip8ccfm6hajs3b992ara6k1g0dh1wx14hcd1cxvib";
-      name = "kdesdk-thumbnailers-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kdesdk-thumbnailers-23.04.2.tar.xz";
+      sha256 = "19f1mbvr3ji0ar17655g2ksdwd458kxq5fpg036mq25g19yfsx91";
+      name = "kdesdk-thumbnailers-23.04.2.tar.xz";
     };
   };
   kdev-php = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kdev-php-23.04.1.tar.xz";
-      sha256 = "1v4zkzsm9ikq1x3z90mc24243aqjmfr7gmnnbj1warvagm26fv5x";
-      name = "kdev-php-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kdev-php-23.04.2.tar.xz";
+      sha256 = "1j4nc11aqsjihv47wlihswjr2287hjr84bpfj2qkb5a4xa3414w7";
+      name = "kdev-php-23.04.2.tar.xz";
     };
   };
   kdev-python = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kdev-python-23.04.1.tar.xz";
-      sha256 = "0kn8bdb6sgcgp48rm1sgzbjrhvr6kiy4jpckp3qmrlnijl6hkl18";
-      name = "kdev-python-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kdev-python-23.04.2.tar.xz";
+      sha256 = "1d3xrhmdn5ckb5nm6cjvm62ddqbd63wjazqvjv063mykl0xf31l7";
+      name = "kdev-python-23.04.2.tar.xz";
     };
   };
   kdevelop = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kdevelop-23.04.1.tar.xz";
-      sha256 = "15rjcp9yzzh1ls8bzylcvy25rl38zbxv3dckvhyl9njg4sqdklv3";
-      name = "kdevelop-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kdevelop-23.04.2.tar.xz";
+      sha256 = "1ns74hfxrbv0jby1hm4saacvlwr12v2cg1pjyfy3zswbs0s1p9ws";
+      name = "kdevelop-23.04.2.tar.xz";
     };
   };
   kdf = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kdf-23.04.1.tar.xz";
-      sha256 = "1b43izzasbw4nmin314ayrbs0cl0ha1mbmc8hp0vjiic7m33i679";
-      name = "kdf-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kdf-23.04.2.tar.xz";
+      sha256 = "1njvla721gi47lfbmysb2xqpix4s4s6n5whx0klg1lhak55fi8dk";
+      name = "kdf-23.04.2.tar.xz";
     };
   };
   kdialog = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kdialog-23.04.1.tar.xz";
-      sha256 = "0gypmx95df4xdshdlfvcaxhrryf41kym1aq1jrvg3grkmqdyxmw8";
-      name = "kdialog-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kdialog-23.04.2.tar.xz";
+      sha256 = "06jrxs7m79c65gbhsnz1b9vmbh67j5m7kzzcpml1dw0ryg158h7c";
+      name = "kdialog-23.04.2.tar.xz";
     };
   };
   kdiamond = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kdiamond-23.04.1.tar.xz";
-      sha256 = "021m71m1vfkmy93kj5pg8q8yxwicgfxqsbvdw5r8g1igmd54db82";
-      name = "kdiamond-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kdiamond-23.04.2.tar.xz";
+      sha256 = "010l189h5i4j81cawz13935j66rrx6gkdkpgly5ndylfyj0zs86w";
+      name = "kdiamond-23.04.2.tar.xz";
     };
   };
   keditbookmarks = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/keditbookmarks-23.04.1.tar.xz";
-      sha256 = "0cc2fnin1i70ldhl6g2xv36n80s02dl99ga18ykhx4dx4c37q26d";
-      name = "keditbookmarks-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/keditbookmarks-23.04.2.tar.xz";
+      sha256 = "0znwfqz2v5yq97dax8ipyp0d9glq1n7n0dh7lnnrp7mwhw26h0s1";
+      name = "keditbookmarks-23.04.2.tar.xz";
     };
   };
   keysmith = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/keysmith-23.04.1.tar.xz";
-      sha256 = "06qmp1qgv5axaf3fc5ir5yfpjxpdv0aqd5p78pwsqn3k2h3262cf";
-      name = "keysmith-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/keysmith-23.04.2.tar.xz";
+      sha256 = "1fzavm1bhm0x625v0zsjyyvnw5719drjqm2brhifsmxml8ipq5hq";
+      name = "keysmith-23.04.2.tar.xz";
     };
   };
   kfind = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kfind-23.04.1.tar.xz";
-      sha256 = "07ar25hk4ah29ljq3q3mdbxmqiks80z9yjq5hc6fbjw6yy3gbzb1";
-      name = "kfind-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kfind-23.04.2.tar.xz";
+      sha256 = "0f6wjv2h3dlbs2w97k5vjmwkdfin9xqbr8r4509bjicyc7g6vzpr";
+      name = "kfind-23.04.2.tar.xz";
     };
   };
   kfloppy = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kfloppy-23.04.1.tar.xz";
-      sha256 = "0cydxyfj6nz4mm9qq9igx542dr3z37mzl0hw7l35sdryr8j9qhif";
-      name = "kfloppy-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kfloppy-23.04.2.tar.xz";
+      sha256 = "1qmakmkfz8a8b38qb9hd1czrhfhjfi218lnc0x39qj9l7b9h1w9f";
+      name = "kfloppy-23.04.2.tar.xz";
     };
   };
   kfourinline = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kfourinline-23.04.1.tar.xz";
-      sha256 = "0wdsxklk9ijwma81h89n0sgzgcg6sbbm33d3ylq9gvjfzbzm5857";
-      name = "kfourinline-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kfourinline-23.04.2.tar.xz";
+      sha256 = "0n5knx6l1ql6f1vcl1z7cbzvh5z82wvc0nncy70ckh6bdsdip69n";
+      name = "kfourinline-23.04.2.tar.xz";
     };
   };
   kgeography = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kgeography-23.04.1.tar.xz";
-      sha256 = "10fngaassp6z9v14zmcl757lq77nrr51ax09sa3g0fihgdv5nwf5";
-      name = "kgeography-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kgeography-23.04.2.tar.xz";
+      sha256 = "0gra6626ak9k1ysxk1k24jl17l70x1g1zh7gvx4qyvlvmj4rz2w4";
+      name = "kgeography-23.04.2.tar.xz";
     };
   };
   kget = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kget-23.04.1.tar.xz";
-      sha256 = "0vmns0z3319di8ymjl1cswl99kaym8rbsdc2hvzf0mwkhkj987vq";
-      name = "kget-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kget-23.04.2.tar.xz";
+      sha256 = "14hlqfdj4nqd3as7did33rrkskkzx7zsa1i5il8g3s8xv63aahq4";
+      name = "kget-23.04.2.tar.xz";
     };
   };
   kgoldrunner = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kgoldrunner-23.04.1.tar.xz";
-      sha256 = "14xzqlx5v7r47mkrf8c23aa4lldqs6zi4xyfh97hy2v0n7kxlc5n";
-      name = "kgoldrunner-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kgoldrunner-23.04.2.tar.xz";
+      sha256 = "0gpmhl1a4ihb7m16r4dgmm47cdxj3j6422cam9kbfh7x9pk6rv7i";
+      name = "kgoldrunner-23.04.2.tar.xz";
     };
   };
   kgpg = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kgpg-23.04.1.tar.xz";
-      sha256 = "02k8x8q8s77yz2f54b9zag0nvi5c2xkjk70nvblg45rn01sqj03i";
-      name = "kgpg-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kgpg-23.04.2.tar.xz";
+      sha256 = "1li16mmjfsb9s9v11inrpk3z85ca7vkpnxr0nwafcv9vpq86lngy";
+      name = "kgpg-23.04.2.tar.xz";
     };
   };
   khangman = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/khangman-23.04.1.tar.xz";
-      sha256 = "1ir693gr8606p3hj4a81f0pzs98k3hdxwhh6pmq8hprvwl2rpdgj";
-      name = "khangman-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/khangman-23.04.2.tar.xz";
+      sha256 = "0g5781rqmhw403v2mdhjywzisgs8zk4717y2m7h1p0pnnvr4iwwh";
+      name = "khangman-23.04.2.tar.xz";
     };
   };
   khelpcenter = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/khelpcenter-23.04.1.tar.xz";
-      sha256 = "15f8d55jx9xvxg46z5z6lq913c8afz6djy6vv0hqa5fqzkjw23gz";
-      name = "khelpcenter-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/khelpcenter-23.04.2.tar.xz";
+      sha256 = "0qxzlcmgy0bgnjp29rxg9bww935fppi72749b41bmp1r30knxsxq";
+      name = "khelpcenter-23.04.2.tar.xz";
     };
   };
   kidentitymanagement = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kidentitymanagement-23.04.1.tar.xz";
-      sha256 = "0fp2316b26hhhc5y92h08kqcdnmg46h885mcimv4nmk3dq3sirp4";
-      name = "kidentitymanagement-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kidentitymanagement-23.04.2.tar.xz";
+      sha256 = "1mrhwvy4z7bnzp8ybcc8j8bvy0wsc702cbg4ryb947bdjxn2hssj";
+      name = "kidentitymanagement-23.04.2.tar.xz";
     };
   };
   kig = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kig-23.04.1.tar.xz";
-      sha256 = "0m30zvcmx3ay9ac0zypfzsq95dasam58lipxb3y7wisrf3qpgvqf";
-      name = "kig-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kig-23.04.2.tar.xz";
+      sha256 = "0apf4rcl1np9664mm7i8xw0bz7b6qp2p56miii1p1aw55sdqvxr1";
+      name = "kig-23.04.2.tar.xz";
     };
   };
   kigo = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kigo-23.04.1.tar.xz";
-      sha256 = "1kk05hzvgp2bzlqkc92kigr21yxl908pys17dmjpll5rriprfrmc";
-      name = "kigo-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kigo-23.04.2.tar.xz";
+      sha256 = "0lpf6fn7c197rqd9qdcswlyzaz5w73n5gqjz3sbf1rnyq4gl2z22";
+      name = "kigo-23.04.2.tar.xz";
     };
   };
   killbots = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/killbots-23.04.1.tar.xz";
-      sha256 = "0c3lqyw919gpihvx4k9irn4c1kin08glqpqwqkgy34vafyp0661b";
-      name = "killbots-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/killbots-23.04.2.tar.xz";
+      sha256 = "1n335hff3n2a9gw8gjjhxvvkla27psh6qx9g2lzwvr6hm8dakd53";
+      name = "killbots-23.04.2.tar.xz";
     };
   };
   kimagemapeditor = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kimagemapeditor-23.04.1.tar.xz";
-      sha256 = "0dnd2dsisid19jq36nh57a508m6208z4s14ij50y760pd80ikzqq";
-      name = "kimagemapeditor-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kimagemapeditor-23.04.2.tar.xz";
+      sha256 = "0gc1gr8wjqksn1i5sxvdv7bzy9p0clb8pgcyn981k120g16g5cjl";
+      name = "kimagemapeditor-23.04.2.tar.xz";
     };
   };
   kimap = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kimap-23.04.1.tar.xz";
-      sha256 = "0rhnhh7wdzai81xic1fx2jk8mcb3n9mmlrxv2hin3zrn7a6v2qh5";
-      name = "kimap-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kimap-23.04.2.tar.xz";
+      sha256 = "1pl4nw3mk4ixsswgs8ybldhkgqirws7b3kxk0rqmsppmv37a3i5w";
+      name = "kimap-23.04.2.tar.xz";
     };
   };
   kio-admin = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kio-admin-23.04.1.tar.xz";
-      sha256 = "15bcl2idcd42sbhj5w1dp4z3p205y1d8x9z3rbwsbgaxzdr3hv6x";
-      name = "kio-admin-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kio-admin-23.04.2.tar.xz";
+      sha256 = "1llv47a6rry9macqfa2ipdzijy87sf8j46scbmvvff0kpi5nc5hf";
+      name = "kio-admin-23.04.2.tar.xz";
     };
   };
   kio-extras = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kio-extras-23.04.1.tar.xz";
-      sha256 = "1n9a33zma7n5sljwmb7jfgl5xwq5k6773x17bjw6fmx9z626nw6q";
-      name = "kio-extras-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kio-extras-23.04.2.tar.xz";
+      sha256 = "1h8qg94d0baa36gfiy150mm6pgvjwqwng8carx7fqv9psj3hivc8";
+      name = "kio-extras-23.04.2.tar.xz";
     };
   };
   kio-gdrive = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kio-gdrive-23.04.1.tar.xz";
-      sha256 = "0019bw8bhm9h787q87lhjw6b8bib7p59cww16d7ibiixkrmzkcx9";
-      name = "kio-gdrive-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kio-gdrive-23.04.2.tar.xz";
+      sha256 = "0ngb2rk3k5ymwqmm1kw5i3gs1p99j2cmc64rcvsvl3m385gkp0id";
+      name = "kio-gdrive-23.04.2.tar.xz";
     };
   };
   kio-zeroconf = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kio-zeroconf-23.04.1.tar.xz";
-      sha256 = "0i5mvm2ps28jn395ldjj8ff36nybvlzwkximrjbwh5ydy9y4psf6";
-      name = "kio-zeroconf-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kio-zeroconf-23.04.2.tar.xz";
+      sha256 = "0vglal9gfzryhzkm4ivls9zmlc9a2jkwhisas5nyacld9m1ax0dz";
+      name = "kio-zeroconf-23.04.2.tar.xz";
     };
   };
   kipi-plugins = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kipi-plugins-23.04.1.tar.xz";
-      sha256 = "1alqjm95xsd0413icrgkg33wm9gvwvnrv8qpmpw999dyaa6fkfm1";
-      name = "kipi-plugins-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kipi-plugins-23.04.2.tar.xz";
+      sha256 = "06j2b7w5p0jp7c3l7kpyj5xp8h39i3sjzz1ig8pyr1wwqh3pa4dy";
+      name = "kipi-plugins-23.04.2.tar.xz";
     };
   };
   kirigami-gallery = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kirigami-gallery-23.04.1.tar.xz";
-      sha256 = "06x6zv87qvcw71a8vfan5v663s9g68y6gpck6a9hij5dyvvdbv6x";
-      name = "kirigami-gallery-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kirigami-gallery-23.04.2.tar.xz";
+      sha256 = "11j216dmrsvd7y3g00n5v4zr7wc9ax26zpi77xl8985jwxndb4wf";
+      name = "kirigami-gallery-23.04.2.tar.xz";
     };
   };
   kiriki = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kiriki-23.04.1.tar.xz";
-      sha256 = "1ldpmpvkrapwxhky274hr6liycgm06izr96adgv1xizal704p79m";
-      name = "kiriki-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kiriki-23.04.2.tar.xz";
+      sha256 = "124w7kvh7rzv3lzk9bkvdkbwid9kzvd385f86vw3in539l0wynid";
+      name = "kiriki-23.04.2.tar.xz";
     };
   };
   kiten = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kiten-23.04.1.tar.xz";
-      sha256 = "12cfm6nxdrwyvms66lmxmz2l60ipbr1x48hapiyvmyyipcz5vwqa";
-      name = "kiten-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kiten-23.04.2.tar.xz";
+      sha256 = "06fksilzf1vmpv9ffb6ml2by4h195qq9lhqrynpx5bfmjnwdihdy";
+      name = "kiten-23.04.2.tar.xz";
     };
   };
   kitinerary = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kitinerary-23.04.1.tar.xz";
-      sha256 = "0gr53w1jzrlyjllfg6d0bv0x7g3d2fvqgsgbnhnfafm9ipmapmpz";
-      name = "kitinerary-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kitinerary-23.04.2.tar.xz";
+      sha256 = "0dxqi4jrfhvhnivmdckfigp2zbf03gv9y9pjickl5jinm2ijv2ki";
+      name = "kitinerary-23.04.2.tar.xz";
     };
   };
   kjournald = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kjournald-23.04.1.tar.xz";
-      sha256 = "0mkrnflkavbsr0kk1chnkd3y91fp49s6dd518akmgsic24ggsayb";
-      name = "kjournald-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kjournald-23.04.2.tar.xz";
+      sha256 = "0wddjfixd0fcw7abjy4vr5sf6h4hvrip7bn1aqy0mgzh8jhp49y3";
+      name = "kjournald-23.04.2.tar.xz";
     };
   };
   kjumpingcube = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kjumpingcube-23.04.1.tar.xz";
-      sha256 = "07prv17v8p9cxl0akq5gd8g6ld4mypdij91cqd3gd18kmm97wmqv";
-      name = "kjumpingcube-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kjumpingcube-23.04.2.tar.xz";
+      sha256 = "1n3fckb7x3nsr81bgpv7bhgwsj7v7m8d3dfvjg0k12ddshpq6yg9";
+      name = "kjumpingcube-23.04.2.tar.xz";
     };
   };
   kldap = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kldap-23.04.1.tar.xz";
-      sha256 = "1kk4mg9z1b9mg8h0zipma6l7apya2yg64ng3ki8xm3lr7w165200";
-      name = "kldap-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kldap-23.04.2.tar.xz";
+      sha256 = "0hn3w2kjwn3r08p6cbk7xmvlga413ckslyrfnx5r904fkam43kyc";
+      name = "kldap-23.04.2.tar.xz";
     };
   };
   kleopatra = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kleopatra-23.04.1.tar.xz";
-      sha256 = "0agqn8pylc4n62hxxfl8r8imr25n2wbxg29msn3k0yk0fnjsj2gc";
-      name = "kleopatra-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kleopatra-23.04.2.tar.xz";
+      sha256 = "1qx7lvapwjas4xy635krd50d134xcp6mddp77v9664fnns028cnw";
+      name = "kleopatra-23.04.2.tar.xz";
     };
   };
   klettres = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/klettres-23.04.1.tar.xz";
-      sha256 = "06618wznl891gbvjwz4gj3y2bgvqb7px46zka8yn70ripdzcdsyx";
-      name = "klettres-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/klettres-23.04.2.tar.xz";
+      sha256 = "0r7mggfz62wn6kv9qd5sbvxarmchslfvf1m8krdf6ycpid22p16i";
+      name = "klettres-23.04.2.tar.xz";
     };
   };
   klickety = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/klickety-23.04.1.tar.xz";
-      sha256 = "1vc8vp29gg8g57dpy0mg2l0g8sx21v8v4mpmyrndvd7azm268xjv";
-      name = "klickety-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/klickety-23.04.2.tar.xz";
+      sha256 = "180zr2ldk8pbqy8md538kv3gl8b25pjczs2nv4grji32zr5m035x";
+      name = "klickety-23.04.2.tar.xz";
     };
   };
   klines = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/klines-23.04.1.tar.xz";
-      sha256 = "0sxm5nmq7inwbc40zi5lwc5i5ykh33l5lyjljd5vcs26av00yplp";
-      name = "klines-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/klines-23.04.2.tar.xz";
+      sha256 = "1vi4fw9n23qjkxp5acpgqkl7khl9p047bakxqpis163d4xxl7pni";
+      name = "klines-23.04.2.tar.xz";
     };
   };
   kmag = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kmag-23.04.1.tar.xz";
-      sha256 = "16aazm0czvqbq20jdkxrpizl9yipd0jhaghrqrgps35vkrvksy08";
-      name = "kmag-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kmag-23.04.2.tar.xz";
+      sha256 = "022i7p4rs4d4g7hxizms8b8gqgmqdb04cayn47fmlahi9y3m7805";
+      name = "kmag-23.04.2.tar.xz";
     };
   };
   kmahjongg = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kmahjongg-23.04.1.tar.xz";
-      sha256 = "00ihfbvf0k5ralkykj8522nhmd7kyr0n47xpdx77f19w9wf464rw";
-      name = "kmahjongg-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kmahjongg-23.04.2.tar.xz";
+      sha256 = "1k5i56qp44vbawamlm2l18xw7lxrc1dgv5q3cgx3mwv0a8xiv1r8";
+      name = "kmahjongg-23.04.2.tar.xz";
     };
   };
   kmail = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kmail-23.04.1.tar.xz";
-      sha256 = "0bwrlh5i5zxgqji0fk41r59r67aw7nppv1ypk8dkg2k1hmiqgckg";
-      name = "kmail-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kmail-23.04.2.tar.xz";
+      sha256 = "1rp4lpabjy0c5qxdp5yxah53n2bm9h4lw8r78jbph09v2namp808";
+      name = "kmail-23.04.2.tar.xz";
     };
   };
   kmail-account-wizard = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kmail-account-wizard-23.04.1.tar.xz";
-      sha256 = "1g46wpxy2d7s5y38y5vfy71bwrscgr675wbyj040qaqs5jn5wh1y";
-      name = "kmail-account-wizard-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kmail-account-wizard-23.04.2.tar.xz";
+      sha256 = "0ngzggmx17y939c79rl9dydkrq678r1kwkb1is4b0l362xzlchhf";
+      name = "kmail-account-wizard-23.04.2.tar.xz";
     };
   };
   kmailtransport = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kmailtransport-23.04.1.tar.xz";
-      sha256 = "0c6qlaxcmj5iyyvz8zw5829pp81jamfg2rpsp7pgzclwd5p9ry3j";
-      name = "kmailtransport-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kmailtransport-23.04.2.tar.xz";
+      sha256 = "0yrbzdl4l7h9b1jfkafg4v86lj0nkh4ma30w3jllc525g7pldbf1";
+      name = "kmailtransport-23.04.2.tar.xz";
     };
   };
   kmbox = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kmbox-23.04.1.tar.xz";
-      sha256 = "0cml2bm1k18lnhf92x755xn9pbxgy4z7nr0gqqf8zxjym3p3169j";
-      name = "kmbox-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kmbox-23.04.2.tar.xz";
+      sha256 = "1adyir1mnqi1y7hndvigk0vxhqf9r75j2vlk1jlqb1x8b883x2bc";
+      name = "kmbox-23.04.2.tar.xz";
     };
   };
   kmime = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kmime-23.04.1.tar.xz";
-      sha256 = "1mmvzl8w9jkxga7mlj3c3qzmcj3v152bc5rqd9va2bp1lyxvivx0";
-      name = "kmime-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kmime-23.04.2.tar.xz";
+      sha256 = "02kc9rqn163hxsi9v0m0nbiq4akajxmj4fak7aff7fli7m3a59qa";
+      name = "kmime-23.04.2.tar.xz";
     };
   };
   kmines = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kmines-23.04.1.tar.xz";
-      sha256 = "0m1k4nh9wh9qd5xirvv0af5z4fl9klp2j2q2wsr6cxymczlspz9a";
-      name = "kmines-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kmines-23.04.2.tar.xz";
+      sha256 = "1lflb2kq4w3r385m6wsgz7m0mr5l57l2hgs9jydbsldv8bckrz2a";
+      name = "kmines-23.04.2.tar.xz";
     };
   };
   kmix = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kmix-23.04.1.tar.xz";
-      sha256 = "1paln4yynbk97jwld88cdqa6wj3alqqvs1c49c0n2mscnl691j4j";
-      name = "kmix-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kmix-23.04.2.tar.xz";
+      sha256 = "1n5lydagk1i8shk9bl2vph4639503xp5mybb7m82wqbafpf31arc";
+      name = "kmix-23.04.2.tar.xz";
     };
   };
   kmousetool = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kmousetool-23.04.1.tar.xz";
-      sha256 = "1qxbazh14i2w6ll1c980b7qsfj1ls5lj7hjdd0krzxskf999q23a";
-      name = "kmousetool-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kmousetool-23.04.2.tar.xz";
+      sha256 = "0fxrafrypa8iir9008sd6gz8i6xpkrqlgcyswhwmh2rmcdp2m564";
+      name = "kmousetool-23.04.2.tar.xz";
     };
   };
   kmouth = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kmouth-23.04.1.tar.xz";
-      sha256 = "03ppsfac560az572mv5y18bkfxbbaa6nxrssc5l982fjvc3xngw6";
-      name = "kmouth-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kmouth-23.04.2.tar.xz";
+      sha256 = "0vqqac4simnq3g49w9qcn6ycn4gx896sw18sw71jlasm6396y19h";
+      name = "kmouth-23.04.2.tar.xz";
     };
   };
   kmplot = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kmplot-23.04.1.tar.xz";
-      sha256 = "1y3kyd02ksm6hjpyzal5nq4sj8yipnrp0hfdfhqlv79xyyjk200s";
-      name = "kmplot-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kmplot-23.04.2.tar.xz";
+      sha256 = "0cq41x4xxz9aq1lcj6xznh0ivjrfmwi5cgkflq4fvgdf0rm4yg00";
+      name = "kmplot-23.04.2.tar.xz";
     };
   };
   knavalbattle = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/knavalbattle-23.04.1.tar.xz";
-      sha256 = "10h6jhrk676fq7v178hsqmk5yq5sbppm69bh27n2915abm9w5ssd";
-      name = "knavalbattle-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/knavalbattle-23.04.2.tar.xz";
+      sha256 = "1xxig207ly2wi76pcm8zklm640ccm76b8kizbyh3ipfa45jzgmqi";
+      name = "knavalbattle-23.04.2.tar.xz";
     };
   };
   knetwalk = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/knetwalk-23.04.1.tar.xz";
-      sha256 = "1vr9cgp6pm344s7syhxdyl9pgjkyh9h5nh8dsk8mbqs5gbnn3dds";
-      name = "knetwalk-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/knetwalk-23.04.2.tar.xz";
+      sha256 = "14acvvrih83jfll41y6wa22dxbba1v66qk2an3340jn4mhfyl10s";
+      name = "knetwalk-23.04.2.tar.xz";
     };
   };
   knights = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/knights-23.04.1.tar.xz";
-      sha256 = "0yng5vr3g6lalpjkfaxwrihn9x8vs78n6firbvw2hmjlvj4ycybg";
-      name = "knights-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/knights-23.04.2.tar.xz";
+      sha256 = "1s5bznqmr0apnbk52w63qcbdaa8sj3695syi2hmc3ic62mh354zx";
+      name = "knights-23.04.2.tar.xz";
     };
   };
   knotes = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/knotes-23.04.1.tar.xz";
-      sha256 = "0r30qln0hdib5sd6x8qy3r1fn2im55wnim07zvp5wy9a4pynwzzl";
-      name = "knotes-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/knotes-23.04.2.tar.xz";
+      sha256 = "0nib6awq7f44fi8g6fggrzywhapm9r6aqlyfih9v6zwsq4wr8yzq";
+      name = "knotes-23.04.2.tar.xz";
     };
   };
   koko = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/koko-23.04.1.tar.xz";
-      sha256 = "0vdhrw5b20zcp3d83wvk9mcvn04c45v4hpirm01kw5yx998ak9gp";
-      name = "koko-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/koko-23.04.2.tar.xz";
+      sha256 = "0vnghplis166352dq9z6g0m6bfqgaf54ic1a9d4vj4yx3q4iy2s2";
+      name = "koko-23.04.2.tar.xz";
     };
   };
   kolf = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kolf-23.04.1.tar.xz";
-      sha256 = "1cknqhlrnqv4wq1kz6sv5r4xsxk5ndi2izajifixi4n75dq135ad";
-      name = "kolf-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kolf-23.04.2.tar.xz";
+      sha256 = "1231apl6sah1b1nmr8wmp9kj1vq5v2vmlzch1jydxqk44hw5j8vw";
+      name = "kolf-23.04.2.tar.xz";
     };
   };
   kollision = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kollision-23.04.1.tar.xz";
-      sha256 = "0ay1lxpzkrdj0jax0q8nkb49snb9sffrh2gg4fshzblk18b7kzff";
-      name = "kollision-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kollision-23.04.2.tar.xz";
+      sha256 = "136lhbydphpmxyzpsfgz1l69vli1v4nz790g0wa998ky1pl2zqg5";
+      name = "kollision-23.04.2.tar.xz";
     };
   };
   kolourpaint = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kolourpaint-23.04.1.tar.xz";
-      sha256 = "1mpj1dvxjimr43dpblg76bml70dw5z8rs6f8gp71k1i117bvw617";
-      name = "kolourpaint-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kolourpaint-23.04.2.tar.xz";
+      sha256 = "1470plhfrm72j1yyz6shg31c1mcylrv0fb71m5ay3q62w1m6xhpy";
+      name = "kolourpaint-23.04.2.tar.xz";
     };
   };
   kompare = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kompare-23.04.1.tar.xz";
-      sha256 = "0vfikmyin566y2jg4b3iajsywdcl5653g7bai7f619751vhfx4a8";
-      name = "kompare-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kompare-23.04.2.tar.xz";
+      sha256 = "1kslasbg3c4kimza3fc9z52cnylfyzc6ks31km7sb5g8in4xd2mm";
+      name = "kompare-23.04.2.tar.xz";
     };
   };
   kongress = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kongress-23.04.1.tar.xz";
-      sha256 = "0dl6xz4wvbfq2war9vsagl4jscp1db59inhf45iixqy09qkkrfij";
-      name = "kongress-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kongress-23.04.2.tar.xz";
+      sha256 = "1f07r2s5s5c5ng6kawq7w540c0509zbzxmz847mm5w0arz94i33i";
+      name = "kongress-23.04.2.tar.xz";
     };
   };
   konqueror = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/konqueror-23.04.1.tar.xz";
-      sha256 = "10f7j11bmalcp14r27a0f04jlsjmxjksygccls5ls89avzwm2l8d";
-      name = "konqueror-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/konqueror-23.04.2.tar.xz";
+      sha256 = "0s7bwxk758h73ggzcli16syinqigpzimvsg196iaq8nl5hjpxsry";
+      name = "konqueror-23.04.2.tar.xz";
     };
   };
   konquest = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/konquest-23.04.1.tar.xz";
-      sha256 = "1l4lcdhwxcrxbqn0cmw7c6yfyi6q1ncpw8qphnj0hff55wgr5942";
-      name = "konquest-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/konquest-23.04.2.tar.xz";
+      sha256 = "0knrk1fqdhd323b2rqd9nwssplxvmalqhpl68d568x4lggl00vbl";
+      name = "konquest-23.04.2.tar.xz";
     };
   };
   konsole = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/konsole-23.04.1.tar.xz";
-      sha256 = "165n0idnpwdxsf8757wj1pkxawf824an8nvwqp1aqg7rzfd19ldr";
-      name = "konsole-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/konsole-23.04.2.tar.xz";
+      sha256 = "1spc7vr46jb62428lb78zlmahz8q5d6na10v1rv88hl8vrg5djdc";
+      name = "konsole-23.04.2.tar.xz";
     };
   };
   kontact = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kontact-23.04.1.tar.xz";
-      sha256 = "1l433smhldzryphcqyvxy6hmwxdbb3c9077nwni01phfsj2lbiaf";
-      name = "kontact-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kontact-23.04.2.tar.xz";
+      sha256 = "1zjq3kw8589mj2pw8avi4x19ifg0zrjjqpyb06y0ryghzmbvlgjs";
+      name = "kontact-23.04.2.tar.xz";
     };
   };
   kontactinterface = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kontactinterface-23.04.1.tar.xz";
-      sha256 = "1l3xjylf1s12gcmda0cjxwni16mw7v6bcn6rxv19wlq6wcnk5y42";
-      name = "kontactinterface-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kontactinterface-23.04.2.tar.xz";
+      sha256 = "1m5fjx7f2ias7lmqb631dzfa4r43bqygj68lfmkv2drdrahnymir";
+      name = "kontactinterface-23.04.2.tar.xz";
     };
   };
   kontrast = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kontrast-23.04.1.tar.xz";
-      sha256 = "0ls661kzc8c7h95j6wpb7alqqgdb03b8pw2p4prk26fvallhsypv";
-      name = "kontrast-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kontrast-23.04.2.tar.xz";
+      sha256 = "1p21z3wac8w8inrmddn347da2kssind71mwgc1rnikcrsf26cplx";
+      name = "kontrast-23.04.2.tar.xz";
     };
   };
   konversation = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/konversation-23.04.1.tar.xz";
-      sha256 = "13500cr5vlcydsfh891xh6pm0fviwwsgsi03xy06sdrspxp78l1p";
-      name = "konversation-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/konversation-23.04.2.tar.xz";
+      sha256 = "1ml7p0dfn8vkpq6djh5gajbabzg0xbbwg5f2cnagzp7307flz8h1";
+      name = "konversation-23.04.2.tar.xz";
     };
   };
   kopeninghours = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kopeninghours-23.04.1.tar.xz";
-      sha256 = "1ny8v6wmxd4sh25bpr0pyjrcfa225i0qvm2hpr696vffcg3dsz9y";
-      name = "kopeninghours-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kopeninghours-23.04.2.tar.xz";
+      sha256 = "16zswxwjlkbzfcxj8pbwgp1s0ifpp0n597r4c4ina4hmf7c9h0fn";
+      name = "kopeninghours-23.04.2.tar.xz";
     };
   };
   kopete = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kopete-23.04.1.tar.xz";
-      sha256 = "1v76y2n0vgksk5shzymsciy05qsfbv7k2h5gj8rpd9ia5k7m0gdr";
-      name = "kopete-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kopete-23.04.2.tar.xz";
+      sha256 = "0rmdjxgj29241my4ilykf7rqvjm5jq12x1pi24fs4897yly54z8f";
+      name = "kopete-23.04.2.tar.xz";
     };
   };
   korganizer = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/korganizer-23.04.1.tar.xz";
-      sha256 = "1shvd8gghnml7md9sjgicmy8lpza4l0mvkm4nj811hpc1wzkbia6";
-      name = "korganizer-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/korganizer-23.04.2.tar.xz";
+      sha256 = "14pfqprpxwr2gny9v6mdvjsx0fnx2rh836i875a0z8m5ari00fsi";
+      name = "korganizer-23.04.2.tar.xz";
     };
   };
   kosmindoormap = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kosmindoormap-23.04.1.tar.xz";
-      sha256 = "169c97lcj7h25hwkfkgiklb363f8z93bn9azmcndshlqyi4brwhf";
-      name = "kosmindoormap-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kosmindoormap-23.04.2.tar.xz";
+      sha256 = "1vrn0dk2hwj6s423q4z1d07f5r3n7ngskd8yj6pznglgihs9kfy7";
+      name = "kosmindoormap-23.04.2.tar.xz";
     };
   };
   kpat = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kpat-23.04.1.tar.xz";
-      sha256 = "1061rgiq5iz4f54483svwv6cz1cll36d9pw4hsmdq9rv7fs223v5";
-      name = "kpat-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kpat-23.04.2.tar.xz";
+      sha256 = "0hhrjjpcr6qfmn7gp4s1lc81shjc9474w293jiglsm71cgiq658r";
+      name = "kpat-23.04.2.tar.xz";
     };
   };
   kpimtextedit = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kpimtextedit-23.04.1.tar.xz";
-      sha256 = "1akasv0b8m60242r171f76yhx4hp2saf4l0dz3kyyq2zvns2rw4r";
-      name = "kpimtextedit-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kpimtextedit-23.04.2.tar.xz";
+      sha256 = "0jrfnwrywhhjhi7x89xwdz0k71zx9r2yxha03f2caxgy5gi3r11z";
+      name = "kpimtextedit-23.04.2.tar.xz";
     };
   };
   kpkpass = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kpkpass-23.04.1.tar.xz";
-      sha256 = "0lqfml6ibbx8k2hpsf07rxypkpl0s2fck5kfwq26gjizlisxr77v";
-      name = "kpkpass-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kpkpass-23.04.2.tar.xz";
+      sha256 = "1n2wbmhpm33n909yyxi3bj65d51na9bdjak9zx5srkyayirwh3x8";
+      name = "kpkpass-23.04.2.tar.xz";
     };
   };
   kpmcore = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kpmcore-23.04.1.tar.xz";
-      sha256 = "07q80cx7axs02rwzvjgcsdy60rx0d982x6731imglqkh4vq2llil";
-      name = "kpmcore-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kpmcore-23.04.2.tar.xz";
+      sha256 = "1p4a0dv1ffkz35s35vf9xm3bs2hy0wj48vw7v7w2qh2280a9rnqk";
+      name = "kpmcore-23.04.2.tar.xz";
     };
   };
   kpublictransport = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kpublictransport-23.04.1.tar.xz";
-      sha256 = "1slmix7yyh3xmzaxals71yn40mckzxmqb5qjhs0j7cffm2h152yl";
-      name = "kpublictransport-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kpublictransport-23.04.2.tar.xz";
+      sha256 = "077l3x82dzfiysg2jmiw0r129b77bi9zlf8izlxnxm6icf39kc5l";
+      name = "kpublictransport-23.04.2.tar.xz";
     };
   };
   kqtquickcharts = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kqtquickcharts-23.04.1.tar.xz";
-      sha256 = "0xmxz15f2w2xcr3821rkckwph6p59anak24lnc9khcg3qzlzszys";
-      name = "kqtquickcharts-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kqtquickcharts-23.04.2.tar.xz";
+      sha256 = "094ppmk0kzcfigcl71dzkaq8bmw7xgb6njn5dz37rzcd0mhnahdn";
+      name = "kqtquickcharts-23.04.2.tar.xz";
     };
   };
   krdc = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/krdc-23.04.1.tar.xz";
-      sha256 = "0yc8i595bw2bmmc9dy1vscnankrcx9h7k99v727w3gbwnm7yby0i";
-      name = "krdc-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/krdc-23.04.2.tar.xz";
+      sha256 = "170awyj15bbql1vx8wfymn0x52l368wl94hgbkhybydhdyf7g3jv";
+      name = "krdc-23.04.2.tar.xz";
     };
   };
   krecorder = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/krecorder-23.04.1.tar.xz";
-      sha256 = "177sj65i8vlkrkzfbd4rk2gsn6iqrrwiwlhr4p7r3sm0s8zsgg2h";
-      name = "krecorder-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/krecorder-23.04.2.tar.xz";
+      sha256 = "00wa8gqjfg2s27f1kkmm2mgfdx0myc9w3y4gww0dmj0xr422lj73";
+      name = "krecorder-23.04.2.tar.xz";
     };
   };
   kreversi = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kreversi-23.04.1.tar.xz";
-      sha256 = "0ipnz7bil5cqihk7pmig5bh0852yzbik7cawm78229bx434ihihj";
-      name = "kreversi-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kreversi-23.04.2.tar.xz";
+      sha256 = "0kd7z49qa9a9vvkyrq695vgvk3rg39cywdq66yj7q9jnf8i6cikl";
+      name = "kreversi-23.04.2.tar.xz";
     };
   };
   krfb = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/krfb-23.04.1.tar.xz";
-      sha256 = "0b8r00sfnly0raxqcw724fv9llim188s7k6k799g7ibirql9lgvg";
-      name = "krfb-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/krfb-23.04.2.tar.xz";
+      sha256 = "117g2dh0fxm74v69dxhriwjqi6p8vr38djrhy5i07930avjxgjv2";
+      name = "krfb-23.04.2.tar.xz";
     };
   };
   kross-interpreters = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kross-interpreters-23.04.1.tar.xz";
-      sha256 = "03s27hswcgxgmsjv26g2099az8i7hikdb9axf5kmmxlr0yshmfx5";
-      name = "kross-interpreters-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kross-interpreters-23.04.2.tar.xz";
+      sha256 = "06ai28vzp96f692ss03q6i3arfng4lryf763rdchdrdlfbid92w1";
+      name = "kross-interpreters-23.04.2.tar.xz";
     };
   };
   kruler = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kruler-23.04.1.tar.xz";
-      sha256 = "11npnymar2r2h1hij2yxxqbjcvxvf4l6a8sif4hx0n1svb0i4v0l";
-      name = "kruler-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kruler-23.04.2.tar.xz";
+      sha256 = "0j4dwg0rg9i0gcd4r7wq9lnlnjwdz8nmy9ipb9m7443n0qf6j96k";
+      name = "kruler-23.04.2.tar.xz";
     };
   };
   ksanecore = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/ksanecore-23.04.1.tar.xz";
-      sha256 = "13844jarjnsrc99hnh4mw5rkqivhwaqbhp2nb6j8wc0pr8sfs5lj";
-      name = "ksanecore-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/ksanecore-23.04.2.tar.xz";
+      sha256 = "1pk4cigdl5da9i4db4w62g5qapjiiw8jjbk49bgms9skdmmnrkxf";
+      name = "ksanecore-23.04.2.tar.xz";
     };
   };
   kshisen = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kshisen-23.04.1.tar.xz";
-      sha256 = "0xid1019gzjq0sdrh8shln6zxwyqciczwcng0ipj783fi2rsq7n9";
-      name = "kshisen-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kshisen-23.04.2.tar.xz";
+      sha256 = "07qf3lzwjrm8bldrwlx18iyrjn0jgyawxkiavf29mz2h8p4gfs85";
+      name = "kshisen-23.04.2.tar.xz";
     };
   };
   ksirk = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/ksirk-23.04.1.tar.xz";
-      sha256 = "1n02fw6ajdf1649pi246851y8hmx876jzz6624gidablk9715y2v";
-      name = "ksirk-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/ksirk-23.04.2.tar.xz";
+      sha256 = "10jr67c9npmr16nlpxvyqs5rzi8f09c3a9qdqmna5r6hsgz674cv";
+      name = "ksirk-23.04.2.tar.xz";
     };
   };
   ksmtp = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/ksmtp-23.04.1.tar.xz";
-      sha256 = "1x5w3p5acnhyiykrn8d8m27dp268nwrwziqjnmcac0s3irv8fl4q";
-      name = "ksmtp-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/ksmtp-23.04.2.tar.xz";
+      sha256 = "1mxyk2bm0hn282qw92wrp0hj82gkh9aqgp3i56iala9pg5gy3q10";
+      name = "ksmtp-23.04.2.tar.xz";
     };
   };
   ksnakeduel = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/ksnakeduel-23.04.1.tar.xz";
-      sha256 = "1hz0h4n470b8mj34jr7j5wjasbkmr46vxygszblc5cmfzj1vj4j6";
-      name = "ksnakeduel-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/ksnakeduel-23.04.2.tar.xz";
+      sha256 = "08il2vgrvvdi9plh9bs7p4bhnxnj4sa6ks8r1j3q2mg36hghsv53";
+      name = "ksnakeduel-23.04.2.tar.xz";
     };
   };
   kspaceduel = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kspaceduel-23.04.1.tar.xz";
-      sha256 = "1dlyil8w1ry6kn7wsf33fzq3jjylp6lrqvnycsr5rxzfgvgdf2rl";
-      name = "kspaceduel-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kspaceduel-23.04.2.tar.xz";
+      sha256 = "1rxdl8h2rbdg93nnr0rllk0laagb50ya37pyr4pkadms0gfl07nr";
+      name = "kspaceduel-23.04.2.tar.xz";
     };
   };
   ksquares = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/ksquares-23.04.1.tar.xz";
-      sha256 = "0gp5bnhz06c1v6xxw0fdab2kswwmlxlcwd33lhmp4iy9h610cmih";
-      name = "ksquares-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/ksquares-23.04.2.tar.xz";
+      sha256 = "1v7jgxz7g163ahcny7v3lnr6kn9blx75g7av13q1h64hclfldwl0";
+      name = "ksquares-23.04.2.tar.xz";
     };
   };
   ksudoku = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/ksudoku-23.04.1.tar.xz";
-      sha256 = "1rji3hhxxvcxjjndcnn2wfw2d51ypdwl22frgksn9b5962yndbyh";
-      name = "ksudoku-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/ksudoku-23.04.2.tar.xz";
+      sha256 = "069hz42chpff1a9fsi8d2ph6lryq371c625f73s4h4xxv3wqnixb";
+      name = "ksudoku-23.04.2.tar.xz";
     };
   };
   ksystemlog = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/ksystemlog-23.04.1.tar.xz";
-      sha256 = "1jpp0fklg1cn5m8pmch2lrzayijirsg07b3yg3kd73b4p17x5aqm";
-      name = "ksystemlog-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/ksystemlog-23.04.2.tar.xz";
+      sha256 = "12mgh8s3g82ar9jf58pxq22khbcz6j1ar0kyqwrr9m1fq0w0210h";
+      name = "ksystemlog-23.04.2.tar.xz";
     };
   };
   kteatime = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kteatime-23.04.1.tar.xz";
-      sha256 = "0iib2rcw42h6vdzb2l8s33qy618l9a3x05f10kzkw0wq8afvb20v";
-      name = "kteatime-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kteatime-23.04.2.tar.xz";
+      sha256 = "01140k8gabr4lkg3frr91bvckp825mnpzp05pbnfayds8g9x6vrv";
+      name = "kteatime-23.04.2.tar.xz";
     };
   };
   ktimer = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/ktimer-23.04.1.tar.xz";
-      sha256 = "15x88gp3y89iwmi01c20alr8nr164g96lr5xx3gs4rxq2jqa1yyg";
-      name = "ktimer-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/ktimer-23.04.2.tar.xz";
+      sha256 = "0icdjci7qw0fsmdx8hd96x1hd4vljwi6jmmjy3b4f50wm2lks66n";
+      name = "ktimer-23.04.2.tar.xz";
     };
   };
   ktnef = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/ktnef-23.04.1.tar.xz";
-      sha256 = "0mipghpbncr0pk30yv100y4d12gy513jvvbd5fs4s3xg622lnzib";
-      name = "ktnef-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/ktnef-23.04.2.tar.xz";
+      sha256 = "1s1nc6hgmwnmsllic0z6wxadgd3w1zq85skd51b7akxxmay7mlfs";
+      name = "ktnef-23.04.2.tar.xz";
     };
   };
   ktorrent = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/ktorrent-23.04.1.tar.xz";
-      sha256 = "1n156r080mxy7dxfixfc2zld9msqa1f4gy847dazisvag4cv73w4";
-      name = "ktorrent-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/ktorrent-23.04.2.tar.xz";
+      sha256 = "0vfhd0ahxxbg8rcvav4gr1f16v65hx40p0i923jbl8pmhxlla9r1";
+      name = "ktorrent-23.04.2.tar.xz";
     };
   };
   ktouch = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/ktouch-23.04.1.tar.xz";
-      sha256 = "1dawydacvmivqxffr24gp96n2fl8666fm3y1v0iw3wvs3qy2z8z4";
-      name = "ktouch-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/ktouch-23.04.2.tar.xz";
+      sha256 = "0vgm2vvw54wnb6qwqy4hiki7l3rinn486ci6b1y2db0s37p90y61";
+      name = "ktouch-23.04.2.tar.xz";
     };
   };
   ktp-accounts-kcm = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/ktp-accounts-kcm-23.04.1.tar.xz";
-      sha256 = "1d2386r1qfrpzkh9cakzwf131casdmygsn48kwra3ikxjk0zkqqy";
-      name = "ktp-accounts-kcm-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/ktp-accounts-kcm-23.04.2.tar.xz";
+      sha256 = "0zyv0sjjcanl800cfv1kf2j0fsrh8ikv8ma09rv93sqlbm0ls0m7";
+      name = "ktp-accounts-kcm-23.04.2.tar.xz";
     };
   };
   ktp-approver = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/ktp-approver-23.04.1.tar.xz";
-      sha256 = "10dj5ylw7z83c5ix9r8al64gkr1dwhac5zz84993pj69przp4ycr";
-      name = "ktp-approver-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/ktp-approver-23.04.2.tar.xz";
+      sha256 = "1bis9g1dcrs90jz977jav3bwm8g4cl8kjv4kz8bqzwf3zx8c72rf";
+      name = "ktp-approver-23.04.2.tar.xz";
     };
   };
   ktp-auth-handler = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/ktp-auth-handler-23.04.1.tar.xz";
-      sha256 = "1009d90aadli3hqwwjskaslk5z36i9i97z0qqpb8zcsd8a04jyj4";
-      name = "ktp-auth-handler-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/ktp-auth-handler-23.04.2.tar.xz";
+      sha256 = "04v5p0iy1i993ynz7c927acfz54w9345wz589d1yly1k847z73ny";
+      name = "ktp-auth-handler-23.04.2.tar.xz";
     };
   };
   ktp-call-ui = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/ktp-call-ui-23.04.1.tar.xz";
-      sha256 = "03z0j5kf7bvcb2z8700f43c067y2awy24cypakla7r3n1syy81gd";
-      name = "ktp-call-ui-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/ktp-call-ui-23.04.2.tar.xz";
+      sha256 = "1acm6zqn64rn6x8i3fr6aw074s0652ciqag7gny60bf1hcbcgm2g";
+      name = "ktp-call-ui-23.04.2.tar.xz";
     };
   };
   ktp-common-internals = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/ktp-common-internals-23.04.1.tar.xz";
-      sha256 = "13ndn88pk3jqnz90dqmh2zx0qbrcbfvgzww4pf122j7lpmigxyhk";
-      name = "ktp-common-internals-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/ktp-common-internals-23.04.2.tar.xz";
+      sha256 = "1k8b5si1f5y3l8rl7wg2lf0j21gpvzjicv4gxv918ilml984xbi4";
+      name = "ktp-common-internals-23.04.2.tar.xz";
     };
   };
   ktp-contact-list = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/ktp-contact-list-23.04.1.tar.xz";
-      sha256 = "022d33v1h5pxmz1k8knvdfrfg6jqmfsxkvmi4c2xny1ink5857bv";
-      name = "ktp-contact-list-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/ktp-contact-list-23.04.2.tar.xz";
+      sha256 = "1gd7bsmdv8h8m3mjfizfxgpdh8lqsy70g9hgc2b4n0ihsa6jgf7m";
+      name = "ktp-contact-list-23.04.2.tar.xz";
     };
   };
   ktp-contact-runner = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/ktp-contact-runner-23.04.1.tar.xz";
-      sha256 = "0dgf68y0z53fz9h2mrhrijfn0c50f7z72d3p799rfm6kg2p83yx8";
-      name = "ktp-contact-runner-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/ktp-contact-runner-23.04.2.tar.xz";
+      sha256 = "0singwk6vq6b8jqsxfdd2prry5yrkrrklyma09ab6ibmwlx76qqc";
+      name = "ktp-contact-runner-23.04.2.tar.xz";
     };
   };
   ktp-desktop-applets = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/ktp-desktop-applets-23.04.1.tar.xz";
-      sha256 = "0kp5r55gi88jgl9lpyi1bczrl1i6dpd4ry6923f4f0l5gv7pjhzh";
-      name = "ktp-desktop-applets-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/ktp-desktop-applets-23.04.2.tar.xz";
+      sha256 = "0hnpni0qj2f2i4dszjjp7g3wbp3xgn9n9yb0lw2k82yslji95gv3";
+      name = "ktp-desktop-applets-23.04.2.tar.xz";
     };
   };
   ktp-filetransfer-handler = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/ktp-filetransfer-handler-23.04.1.tar.xz";
-      sha256 = "1jaflk4n56pz7x92906lpksl289dxpk6kik3ncr2dm4sc3131c2c";
-      name = "ktp-filetransfer-handler-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/ktp-filetransfer-handler-23.04.2.tar.xz";
+      sha256 = "07addbgl5r8pfx7vdkrhx96gfakgi2ff2751wnpqiy846g4v2myf";
+      name = "ktp-filetransfer-handler-23.04.2.tar.xz";
     };
   };
   ktp-kded-module = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/ktp-kded-module-23.04.1.tar.xz";
-      sha256 = "133rz5ywpd090wgsg45ply21qf3i0vbgimf5zl9irllmjb9wkibp";
-      name = "ktp-kded-module-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/ktp-kded-module-23.04.2.tar.xz";
+      sha256 = "0j86r59cnfkrci5gkiqv0f9a8c9d9sw2lbbzxihyrnjph32wx3x5";
+      name = "ktp-kded-module-23.04.2.tar.xz";
     };
   };
   ktp-send-file = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/ktp-send-file-23.04.1.tar.xz";
-      sha256 = "048mjrj0gx4q9cxc5ysnccdag1bji020p838qc8ax8csqcj2znw6";
-      name = "ktp-send-file-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/ktp-send-file-23.04.2.tar.xz";
+      sha256 = "1s98bgz7lcqxk12s8gxzl2jscbr95wdsjh3wn9xc6nls4h9vl4pn";
+      name = "ktp-send-file-23.04.2.tar.xz";
     };
   };
   ktp-text-ui = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/ktp-text-ui-23.04.1.tar.xz";
-      sha256 = "1nvj3c7kvd44w67nq74j2w0nh9idzmxfr8b67jv6m8zbm6yihj2h";
-      name = "ktp-text-ui-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/ktp-text-ui-23.04.2.tar.xz";
+      sha256 = "1nhsx9pw6plx4jxmw9qhf04dh89fvmbsv06f1zw3phcnfzii81c1";
+      name = "ktp-text-ui-23.04.2.tar.xz";
     };
   };
   ktrip = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/ktrip-23.04.1.tar.xz";
-      sha256 = "05gwhkcwp5mv0iqf8kp0xaikfc7zihqq729jjx7hgwhq30nkg2wm";
-      name = "ktrip-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/ktrip-23.04.2.tar.xz";
+      sha256 = "0npm3xhphd384pv0gyjh2w7ldvdaifzna70vxk5lw9xw6c9l2p7d";
+      name = "ktrip-23.04.2.tar.xz";
     };
   };
   ktuberling = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/ktuberling-23.04.1.tar.xz";
-      sha256 = "0rpb00ag2v8v7cy75vkb5silk84qiqzf6by8dm5fppzbpg4l690n";
-      name = "ktuberling-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/ktuberling-23.04.2.tar.xz";
+      sha256 = "0g9ipgipnpfsc20qvc1pgh9fba093rdmiv4jjmsmggk4k1yrshdh";
+      name = "ktuberling-23.04.2.tar.xz";
     };
   };
   kturtle = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kturtle-23.04.1.tar.xz";
-      sha256 = "0pd8560b5x8x2b760x2jljkz9sq54p2lgrfnsn1x67lh9a66yz8g";
-      name = "kturtle-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kturtle-23.04.2.tar.xz";
+      sha256 = "0l7gjdm306vn66xffg8vx884dv477sxpg4gamqfzbyrqzgmp1600";
+      name = "kturtle-23.04.2.tar.xz";
     };
   };
   kubrick = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kubrick-23.04.1.tar.xz";
-      sha256 = "18s35p7mf3ds3b53miyygix9yj60v6f715ji6lw1c736xv67cnwg";
-      name = "kubrick-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kubrick-23.04.2.tar.xz";
+      sha256 = "0rc23zyl639aj0vykhyr304msr7gbaiw3b1v1vvnnylwq89r5ynr";
+      name = "kubrick-23.04.2.tar.xz";
     };
   };
   kwalletmanager = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kwalletmanager-23.04.1.tar.xz";
-      sha256 = "0jrw4fyg2r4cfl0wfggxxm66xjdmjs5h79b1x60rd7sw8xxdw23h";
-      name = "kwalletmanager-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kwalletmanager-23.04.2.tar.xz";
+      sha256 = "00f1jlyscfp6y7dcdyrs2h4n7dfbdbl8cfl3r65c2d2qyxjp6i7h";
+      name = "kwalletmanager-23.04.2.tar.xz";
     };
   };
   kwave = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kwave-23.04.1.tar.xz";
-      sha256 = "19xfiyrp4ls8qsazm2csh05xg2rqbah1z57bplrfiw61kkn8g26x";
-      name = "kwave-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kwave-23.04.2.tar.xz";
+      sha256 = "0m8rq0x0hlaqwxwjcpqprnm708id4gmnj0vgdhyhl4xd9w52cn6b";
+      name = "kwave-23.04.2.tar.xz";
     };
   };
   kweather = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kweather-23.04.1.tar.xz";
-      sha256 = "1p16k0fjxyw2vc5sgcy6c940p841m0g8s44s6sr3lcyp2rbdhfra";
-      name = "kweather-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kweather-23.04.2.tar.xz";
+      sha256 = "1lcvr22igq5cryjgk53kp3xil3dn8ahag6hn20mha33cvakcapfk";
+      name = "kweather-23.04.2.tar.xz";
     };
   };
   kwordquiz = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/kwordquiz-23.04.1.tar.xz";
-      sha256 = "0b2iq844kcwz6cis5v63lvmd2cfkpqpb848va18c1l07bl61ilmr";
-      name = "kwordquiz-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/kwordquiz-23.04.2.tar.xz";
+      sha256 = "04hdn0x330zrqv37gg2ps7y7gb2d6xvj9lnrkbjv0h5r1vyskw5b";
+      name = "kwordquiz-23.04.2.tar.xz";
     };
   };
   libgravatar = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/libgravatar-23.04.1.tar.xz";
-      sha256 = "17bwsr7ia3rjiwxcs6b8vrxqm32h5hbw43xc2z0b27bf17x0f4cz";
-      name = "libgravatar-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/libgravatar-23.04.2.tar.xz";
+      sha256 = "13skhc3ndpw7ldanc4yxrvc004h4rsvrir6rr9xww5xwf397f03n";
+      name = "libgravatar-23.04.2.tar.xz";
     };
   };
   libkcddb = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/libkcddb-23.04.1.tar.xz";
-      sha256 = "0hp20s9jxxywj6722kr3ys2pv7f8v4qgdxbx3xpf513jyqdglfh9";
-      name = "libkcddb-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/libkcddb-23.04.2.tar.xz";
+      sha256 = "117k4wsdk2w6m1gwh1dkdzyc2yjp731pmwsca6nghyghdhdk57ai";
+      name = "libkcddb-23.04.2.tar.xz";
     };
   };
   libkcompactdisc = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/libkcompactdisc-23.04.1.tar.xz";
-      sha256 = "0vg5nmxd2c6x4ii68ykff41ky4anzw3489zcv6r5p09zpyzrn5j8";
-      name = "libkcompactdisc-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/libkcompactdisc-23.04.2.tar.xz";
+      sha256 = "13smvqx8wswr7vwl0v2cp6xwb4gbyimbmzlyvi5qlyrs7wrmzc93";
+      name = "libkcompactdisc-23.04.2.tar.xz";
     };
   };
   libkdcraw = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/libkdcraw-23.04.1.tar.xz";
-      sha256 = "008pwmyi7p92qfqa8f9v4app3vbq28agdrb6clx8pzs3hj01p9hl";
-      name = "libkdcraw-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/libkdcraw-23.04.2.tar.xz";
+      sha256 = "0sgcjvibciyhmp4jvrgys40qijjzxshq9c4m79faad15sk091mr5";
+      name = "libkdcraw-23.04.2.tar.xz";
     };
   };
   libkdegames = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/libkdegames-23.04.1.tar.xz";
-      sha256 = "0q9fg90f2d6108ai2fgnvv9viqjawpzbrk98iiya6qidl9syr2w9";
-      name = "libkdegames-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/libkdegames-23.04.2.tar.xz";
+      sha256 = "14r5ccgmswqfp2hqifqr79cxjah9q6q45hybvcq0z615fd933v05";
+      name = "libkdegames-23.04.2.tar.xz";
     };
   };
   libkdepim = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/libkdepim-23.04.1.tar.xz";
-      sha256 = "0a5fv8bnjswx5mfr7a70ipmzrhzzzr43dfmk5kls2jf54854lr6h";
-      name = "libkdepim-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/libkdepim-23.04.2.tar.xz";
+      sha256 = "0321vcnl48bjggqnhsrgddffafc7nrz9v9l4zwlbl90girynpi8i";
+      name = "libkdepim-23.04.2.tar.xz";
     };
   };
   libkeduvocdocument = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/libkeduvocdocument-23.04.1.tar.xz";
-      sha256 = "1bzh0scr51xfiifgx42ywbb5sm653myqw5k9jgczw7jjlqmww8mf";
-      name = "libkeduvocdocument-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/libkeduvocdocument-23.04.2.tar.xz";
+      sha256 = "0j832wnsy0wqx0jzrcmglyjk848dvldk9q3fvhm065bmgxmf034w";
+      name = "libkeduvocdocument-23.04.2.tar.xz";
     };
   };
   libkexiv2 = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/libkexiv2-23.04.1.tar.xz";
-      sha256 = "0xg236xgdpr9dh82za37a4migs4pim2798hgraqb78xf1q74259s";
-      name = "libkexiv2-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/libkexiv2-23.04.2.tar.xz";
+      sha256 = "0108i2rkdmfgf9mkrmz6q1apjz9235nrvl8j70zf776z5y86bq64";
+      name = "libkexiv2-23.04.2.tar.xz";
     };
   };
   libkgapi = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/libkgapi-23.04.1.tar.xz";
-      sha256 = "10gqvi9bq55sfv5z2a2bqbjchs72xdxhrbqc52gzzyxqyy7w006x";
-      name = "libkgapi-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/libkgapi-23.04.2.tar.xz";
+      sha256 = "0mlq7s08a1s6szvgrbwafw9ch3rh1gjczsnacz4wagkmbpk8dv8l";
+      name = "libkgapi-23.04.2.tar.xz";
     };
   };
   libkipi = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/libkipi-23.04.1.tar.xz";
-      sha256 = "15hly8gcvja7g1wyhmlz1rkfy9vb5sncklppvh5vijycpg5183vb";
-      name = "libkipi-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/libkipi-23.04.2.tar.xz";
+      sha256 = "0bsjlrghmsln5pgw381xpphbwi70f4h624whvcr2wns64l8nnzwq";
+      name = "libkipi-23.04.2.tar.xz";
     };
   };
   libkleo = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/libkleo-23.04.1.tar.xz";
-      sha256 = "16c4dmlqbxkbs8w855s95hggi559y5g7niw2fc8hw0iry9f3j7xm";
-      name = "libkleo-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/libkleo-23.04.2.tar.xz";
+      sha256 = "1id48i7zgfpn1jhx4fzz3nq1cg9lxc9d1f6jf9rwhbjwfxh8siqv";
+      name = "libkleo-23.04.2.tar.xz";
     };
   };
   libkmahjongg = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/libkmahjongg-23.04.1.tar.xz";
-      sha256 = "1624sqwbqsvwdsz5rglbjp4p25xl7im02hgdqmq758r2yrwcrvdw";
-      name = "libkmahjongg-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/libkmahjongg-23.04.2.tar.xz";
+      sha256 = "19x1a3m202vf6r5v8dmv3vybp6411gclz1lpwv6cfd5lnz3h5rlq";
+      name = "libkmahjongg-23.04.2.tar.xz";
     };
   };
   libkomparediff2 = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/libkomparediff2-23.04.1.tar.xz";
-      sha256 = "1w4bk4an4jcirn37w12yjgfm7yv3p5g39qhhnh9afw7j5ilwif5h";
-      name = "libkomparediff2-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/libkomparediff2-23.04.2.tar.xz";
+      sha256 = "1459v0f8fb8chz11lvj9y899kxny3s3lyq2i6k7ikv4m1v0rb1cm";
+      name = "libkomparediff2-23.04.2.tar.xz";
     };
   };
   libksane = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/libksane-23.04.1.tar.xz";
-      sha256 = "1zx1kskj624cad1qgk35q8kbkav59xrnxcfkw6dixciznadxpbxf";
-      name = "libksane-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/libksane-23.04.2.tar.xz";
+      sha256 = "1xv67y6fnqjrphjkmwr3qc1wi2dd5pciwh9rgybdw26y2k2lyx20";
+      name = "libksane-23.04.2.tar.xz";
     };
   };
   libksieve = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/libksieve-23.04.1.tar.xz";
-      sha256 = "1f91vs0wn32a38qmlf55d0jsgxpszpw233g1zdy1z1samk7yx9n4";
-      name = "libksieve-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/libksieve-23.04.2.tar.xz";
+      sha256 = "119b0xy5j2lgkrg9bdvbs635b5s5vvi3qmbq0jzsalg8m7mhw7yr";
+      name = "libksieve-23.04.2.tar.xz";
     };
   };
   libktorrent = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/libktorrent-23.04.1.tar.xz";
-      sha256 = "1kim80vxar57q4zwm6jbik3bh3pq6ndlaxn1ilnnnb1rchl1bjv3";
-      name = "libktorrent-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/libktorrent-23.04.2.tar.xz";
+      sha256 = "04hnh659rcabjy9f34dx841ybm1b7k1gxca8jn2jcj21fvp78x4y";
+      name = "libktorrent-23.04.2.tar.xz";
     };
   };
   lokalize = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/lokalize-23.04.1.tar.xz";
-      sha256 = "1a7w1vm3mf5wdsq76h8br42a8h11d2hpkxsvnv98lzkxv56rb5dz";
-      name = "lokalize-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/lokalize-23.04.2.tar.xz";
+      sha256 = "044v4h60r88gwwl23nd5ys2rfryds9zczvqzkdcigyccnmvdcc31";
+      name = "lokalize-23.04.2.tar.xz";
     };
   };
   lskat = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/lskat-23.04.1.tar.xz";
-      sha256 = "1p36gmhv9whxn01ia3fip269qibpi75qq0nrs402pq1hz4kh3433";
-      name = "lskat-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/lskat-23.04.2.tar.xz";
+      sha256 = "084p1mqzjvc56jv6gzjq9mz0kxycxd4bpi7fz3qqys43043xh2jj";
+      name = "lskat-23.04.2.tar.xz";
     };
   };
   mailcommon = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/mailcommon-23.04.1.tar.xz";
-      sha256 = "0xypbxknbwivdfnd7315n5dyp1n6yc4lbbkqw2kxxm0k8db8v8qd";
-      name = "mailcommon-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/mailcommon-23.04.2.tar.xz";
+      sha256 = "0mq8wkb44z8wma3ils03dlv9jch7gcj96wsbkrk6vsmsbrrq49fh";
+      name = "mailcommon-23.04.2.tar.xz";
     };
   };
   mailimporter = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/mailimporter-23.04.1.tar.xz";
-      sha256 = "0p0plgzlzv5khxc4vwq94xmsq02djwp81wdbvphmamfg6nmkqsb8";
-      name = "mailimporter-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/mailimporter-23.04.2.tar.xz";
+      sha256 = "0xg7mkgzdzyh2b9wxnb70wn00f2b0adivr1y5lpy7kxk4vkrkrdk";
+      name = "mailimporter-23.04.2.tar.xz";
     };
   };
   marble = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/marble-23.04.1.tar.xz";
-      sha256 = "1lll89zy8cnbb48vvbg31z03ixxwrh5af9wisd3gvh9awy9if7nl";
-      name = "marble-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/marble-23.04.2.tar.xz";
+      sha256 = "16x0knvwd6s9xyjfynrg5fmd3rkvcv7m70bygxrfqwbcvd9qq79v";
+      name = "marble-23.04.2.tar.xz";
     };
   };
   markdownpart = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/markdownpart-23.04.1.tar.xz";
-      sha256 = "1r8qrq7i0rnl8z3g9j53cqq6r83ybr389vr4m2arprc8c7lkfv3y";
-      name = "markdownpart-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/markdownpart-23.04.2.tar.xz";
+      sha256 = "00yhdkc43x2v5kwb50k1k61cl8bin908mpxqb7xn716a03rhj3pw";
+      name = "markdownpart-23.04.2.tar.xz";
     };
   };
   mbox-importer = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/mbox-importer-23.04.1.tar.xz";
-      sha256 = "08pih979gwz7bmas9c652apjriqib0kajxfdv7563wwm56fh0yyb";
-      name = "mbox-importer-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/mbox-importer-23.04.2.tar.xz";
+      sha256 = "1wq37bim4aj3bs7w78iwfbkz5hgsbzfv703723nbigx4sqrwp4pc";
+      name = "mbox-importer-23.04.2.tar.xz";
     };
   };
   messagelib = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/messagelib-23.04.1.tar.xz";
-      sha256 = "1cgvr23p2iwnllbk1a951sv5kl9dv5dqj63xwv4accply7602zib";
-      name = "messagelib-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/messagelib-23.04.2.tar.xz";
+      sha256 = "13nq2kprckw4czmkjbkcyjzshlv9qwvzychbnfcv9i61pvkcr7wv";
+      name = "messagelib-23.04.2.tar.xz";
     };
   };
   minuet = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/minuet-23.04.1.tar.xz";
-      sha256 = "07s6ncs1b4a27djv3qh6dd424rzvfmpmiq9465nlr4jkc2hy5kj8";
-      name = "minuet-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/minuet-23.04.2.tar.xz";
+      sha256 = "0515kjmff2vq23mlr6w9w727rxm68sgjx5f7qn0nh9x7rmpd5yqz";
+      name = "minuet-23.04.2.tar.xz";
     };
   };
   neochat = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/neochat-23.04.1.tar.xz";
-      sha256 = "1ym5q7gy6h86m50ikn1bdnpcqiaghpw285cgic5h71qdw2jbs067";
-      name = "neochat-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/neochat-23.04.2.tar.xz";
+      sha256 = "0q09mw9b04krwls2mz5xnxjxm8lg5gdd5zyigy0kkpxpl5gfs8pl";
+      name = "neochat-23.04.2.tar.xz";
     };
   };
   okular = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/okular-23.04.1.tar.xz";
-      sha256 = "1dqxkhqd6ih9rmb69yvpvw9yivw5i2vsh6h7ccqwb6jxd7w71i0w";
-      name = "okular-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/okular-23.04.2.tar.xz";
+      sha256 = "09d8mcs3lr0638h0slrhi5njrk4jdfy6n6x222pwlzf4f6zg51jz";
+      name = "okular-23.04.2.tar.xz";
     };
   };
   palapeli = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/palapeli-23.04.1.tar.xz";
-      sha256 = "0adj99yas78jkzacyxaafqbzl7fn4jb9ryjsanx00y02l9hz8fs0";
-      name = "palapeli-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/palapeli-23.04.2.tar.xz";
+      sha256 = "0sm4rysv3m10sm4yz7cd4f9f8n0vrff94b53bxv3b3j6zffg323x";
+      name = "palapeli-23.04.2.tar.xz";
     };
   };
   parley = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/parley-23.04.1.tar.xz";
-      sha256 = "0lfx5akl1y7na3jyi94hgshv932amk9pgbl0v3hnd8vsfza3xqan";
-      name = "parley-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/parley-23.04.2.tar.xz";
+      sha256 = "1k92lb953h375qgdjb1ybazf50qgzy6bhjnc8rqv3rpvm8qx9rpf";
+      name = "parley-23.04.2.tar.xz";
     };
   };
   partitionmanager = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/partitionmanager-23.04.1.tar.xz";
-      sha256 = "0prj4p56dc95f25msqibgi0g8rg0n9vq60hb3k5388490gyzmiw8";
-      name = "partitionmanager-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/partitionmanager-23.04.2.tar.xz";
+      sha256 = "1v7wl6w49ihnvk9yq0yvjy5ypjggg5h9fcvqzy5qxfmra4s05aji";
+      name = "partitionmanager-23.04.2.tar.xz";
     };
   };
   picmi = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/picmi-23.04.1.tar.xz";
-      sha256 = "0c8axjwv6bd04adm64iazy23hpxfv1rq3lnqbarzrr54wfhvaqcf";
-      name = "picmi-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/picmi-23.04.2.tar.xz";
+      sha256 = "0hns60wircykckabwlyfrcws7a5aa61s8xw0iaiqvfhxrq52q404";
+      name = "picmi-23.04.2.tar.xz";
     };
   };
   pim-data-exporter = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/pim-data-exporter-23.04.1.tar.xz";
-      sha256 = "1i367m1n7l7xxp9yk6dcjzhdizl54qamba4mw75nrn97dq59fcdk";
-      name = "pim-data-exporter-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/pim-data-exporter-23.04.2.tar.xz";
+      sha256 = "0j9wz2kawjhpg35p9s8mdcycm93kmqp3pd182ic78nl0jq02xgx4";
+      name = "pim-data-exporter-23.04.2.tar.xz";
     };
   };
   pim-sieve-editor = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/pim-sieve-editor-23.04.1.tar.xz";
-      sha256 = "02kmfd97k70wcg967zwvli8fz2pp9i34mjdgj59as0mnmzq9crzc";
-      name = "pim-sieve-editor-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/pim-sieve-editor-23.04.2.tar.xz";
+      sha256 = "0ib1pxwv5ir7gkg3415kyfp84cd7rfl1q66b8wssrl9b2ik0fz6m";
+      name = "pim-sieve-editor-23.04.2.tar.xz";
     };
   };
   pimcommon = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/pimcommon-23.04.1.tar.xz";
-      sha256 = "1lrabkiqqm4g46w1awqll5a0sikhm318i14aszxpiy1vn8kqn12k";
-      name = "pimcommon-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/pimcommon-23.04.2.tar.xz";
+      sha256 = "1vrb6ljfbn056iajnfksisbcvrf9lnvj4rz5fmdfbdcm017mids4";
+      name = "pimcommon-23.04.2.tar.xz";
     };
   };
   plasmatube = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/plasmatube-23.04.1.tar.xz";
-      sha256 = "0c69909my3a7pgvv5vh1c1l57cymvs937lsf0xj3s0ab4bkdkmh2";
-      name = "plasmatube-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/plasmatube-23.04.2.tar.xz";
+      sha256 = "1hcaiynwpya4x7j8cwr6lliph9pv0g1n0sr8wykl97dxmafd8hx0";
+      name = "plasmatube-23.04.2.tar.xz";
     };
   };
   poxml = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/poxml-23.04.1.tar.xz";
-      sha256 = "17jhv0n5mr56ghcdhc6a5qhpxx18c4gkr04nn7qv6c5hr0djfd72";
-      name = "poxml-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/poxml-23.04.2.tar.xz";
+      sha256 = "1b8gj4i9h8pk9rff7sc208n2jfyz696n0wyq72xa929xcf2s6nl5";
+      name = "poxml-23.04.2.tar.xz";
     };
   };
   print-manager = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/print-manager-23.04.1.tar.xz";
-      sha256 = "1xqvslqsqn39hdmw2dyfs7nd5n57zb3xas5lwbqf5na3zswl5h60";
-      name = "print-manager-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/print-manager-23.04.2.tar.xz";
+      sha256 = "02pcgk39vjcs47lxha72w19bq6lsw26x16cm511m8367ak3mnisn";
+      name = "print-manager-23.04.2.tar.xz";
     };
   };
   qmlkonsole = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/qmlkonsole-23.04.1.tar.xz";
-      sha256 = "1n01xikav041wwcgqq3g9i1k5xfqjafk54jfn68lkn00ykrbh2bi";
-      name = "qmlkonsole-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/qmlkonsole-23.04.2.tar.xz";
+      sha256 = "010z6k5h1mlxxk6wy2kvhhkp28iy0lh6nfja21fsby5dly4cl9dz";
+      name = "qmlkonsole-23.04.2.tar.xz";
     };
   };
   rocs = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/rocs-23.04.1.tar.xz";
-      sha256 = "0g2zwhjkjbl8hj9bm8k5xglmcxb87nw04c2hiznh43s5l4clm7sb";
-      name = "rocs-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/rocs-23.04.2.tar.xz";
+      sha256 = "0s1ggzcsps66035innf1cpcszh4aj8ivhw7w1bkddmnwi7h3369h";
+      name = "rocs-23.04.2.tar.xz";
     };
   };
   signon-kwallet-extension = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/signon-kwallet-extension-23.04.1.tar.xz";
-      sha256 = "03bzb4h1dwbkcs1k09w2gj2ddklplgnamhyrdczn69qrk3qyx73r";
-      name = "signon-kwallet-extension-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/signon-kwallet-extension-23.04.2.tar.xz";
+      sha256 = "15na2x7n0zvmi991rc94ddcyczihdr7jrl5vrjb91wxc9sgkyyyj";
+      name = "signon-kwallet-extension-23.04.2.tar.xz";
     };
   };
   skanlite = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/skanlite-23.04.1.tar.xz";
-      sha256 = "0vng8vfk2vfccqqhpw2j16f6dd1wpln4pizrw1hzrvrwfga7aaz6";
-      name = "skanlite-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/skanlite-23.04.2.tar.xz";
+      sha256 = "18faqsn3h8km1py4ixxi33ip4r895y2ac75swz4yyy8zya3y0x3l";
+      name = "skanlite-23.04.2.tar.xz";
     };
   };
   skanpage = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/skanpage-23.04.1.tar.xz";
-      sha256 = "1zc52n24f9c9wyh8ndh4l7y7a1nh2fqi8gi97y0a6q32pkwbnshi";
-      name = "skanpage-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/skanpage-23.04.2.tar.xz";
+      sha256 = "0y4j3s0qsw27lg1544fb4fhsync0ac86dnmrlzqpk4px9dax9516";
+      name = "skanpage-23.04.2.tar.xz";
     };
   };
   spectacle = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/spectacle-23.04.1.tar.xz";
-      sha256 = "0kc24wxsr1q1clzjssqi36afdsbqdl3fcvw2plnaald4cr1jwk06";
-      name = "spectacle-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/spectacle-23.04.2.tar.xz";
+      sha256 = "0ncn62j5v5bpnq49dcpj754qg2i780jayap1fw5jgj3arxrg72r7";
+      name = "spectacle-23.04.2.tar.xz";
     };
   };
   step = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/step-23.04.1.tar.xz";
-      sha256 = "1gcfrk33d3101l8ib9fk121wi8bhj0hgd9w3r8l4nj6s5gx5nj9f";
-      name = "step-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/step-23.04.2.tar.xz";
+      sha256 = "0sbcmif596k9mxy9kmalj1vbaxkmxy7cmv5lizvf7npi8p41944c";
+      name = "step-23.04.2.tar.xz";
     };
   };
   svgpart = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/svgpart-23.04.1.tar.xz";
-      sha256 = "1d31sd00ffjrbsfnmylcr69w84nzag31h65kpjhbymm23mvyl1w1";
-      name = "svgpart-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/svgpart-23.04.2.tar.xz";
+      sha256 = "0jbnywjlq43nw17mgivzwswm9h7vd92zy4xxcwcq4ba40b3q0g69";
+      name = "svgpart-23.04.2.tar.xz";
     };
   };
   sweeper = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/sweeper-23.04.1.tar.xz";
-      sha256 = "1bg573plp9h8lfx65vbwwv3v7hypd9p43v2ivpvlkkvkhgzggigh";
-      name = "sweeper-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/sweeper-23.04.2.tar.xz";
+      sha256 = "0pccqybn382gavv7wngdran11pqzirw6aa45mxq1jbaa79vnz39c";
+      name = "sweeper-23.04.2.tar.xz";
     };
   };
   telly-skout = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/telly-skout-23.04.1.tar.xz";
-      sha256 = "0638bxqdwd2hchz4jfxg7cp5k35sqq5yjh0w4qn0335g0dakcarq";
-      name = "telly-skout-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/telly-skout-23.04.2.tar.xz";
+      sha256 = "07b0vq7l9xq74zmym28lhzvqgmx570ph9wwigijcls714ycskinb";
+      name = "telly-skout-23.04.2.tar.xz";
     };
   };
   tokodon = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/tokodon-23.04.1.tar.xz";
-      sha256 = "1v4h0zfafsgirkvvqdsmz63kbds68s1m6y1695qk48ld620p9qc1";
-      name = "tokodon-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/tokodon-23.04.2.tar.xz";
+      sha256 = "1bv292qzsr4bylwkc0hj3jjdc0qlvb25jyrlngmy36ad9p64zz6c";
+      name = "tokodon-23.04.2.tar.xz";
     };
   };
   umbrello = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/umbrello-23.04.1.tar.xz";
-      sha256 = "16ccl3cx66gmcc4kvfhwnjmxdvdwkwmkb28jzmda1jfx408hasnw";
-      name = "umbrello-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/umbrello-23.04.2.tar.xz";
+      sha256 = "007vnyh3yawimwy5z9xvqqxwv4y2j9gp50hz6909zdvz6h8k2r1f";
+      name = "umbrello-23.04.2.tar.xz";
     };
   };
   yakuake = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/yakuake-23.04.1.tar.xz";
-      sha256 = "08fx90f46vsn2s1zr6g78fnd7cqpqjshb87i4i9401g0l73f5dw9";
-      name = "yakuake-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/yakuake-23.04.2.tar.xz";
+      sha256 = "1r0s16zjlcjrb0y3m4pgrxan2g99k6pciwnajl8x2bfx8wcr6418";
+      name = "yakuake-23.04.2.tar.xz";
     };
   };
   zanshin = {
-    version = "23.04.1";
+    version = "23.04.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/23.04.1/src/zanshin-23.04.1.tar.xz";
-      sha256 = "08a1mbrw1rr774s57i44b0x0flw27hj8g1qvnva96rpyab7zzrbi";
-      name = "zanshin-23.04.1.tar.xz";
+      url = "${mirror}/stable/release-service/23.04.2/src/zanshin-23.04.2.tar.xz";
+      sha256 = "0lp86i94vynflvn6ifzrnbap6kmn4a6ydrxqz73m2y8rgsbxx0sm";
+      name = "zanshin-23.04.2.tar.xz";
     };
   };
 }
