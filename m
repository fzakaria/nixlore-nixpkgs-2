From: =?utf-8?q?Andr=C3=A9_Vitor_de_Lima_Matos?= <andre.vmatos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] kde/gear: 22.04.3 -> 22.08.0
Date: Fri, 19 Aug 2022 13:58:23 +0000
Message-ID: <187453.patch.05d3540262a2@nixpkgs.nixlore.dev>
In-Reply-To: <187453@nixpkgs.nixlore.dev>
References: <187453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187453/commits/05d3540262a2e34cf621a9d0d592f3aeec340940
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/fetch.sh |    2 +-
 pkgs/applications/kde/srcs.nix | 1874 ++++++++++++++++----------------
 2 files changed, 942 insertions(+), 934 deletions(-)

diff --git a/pkgs/applications/kde/fetch.sh b/pkgs/applications/kde/fetch.sh
index 730989fc59e2..540500529890 100644
--- a/pkgs/applications/kde/fetch.sh
+++ b/pkgs/applications/kde/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/release-service/22.04.3/src -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/release-service/22.08.0/src -A '*.tar.xz' )
diff --git a/pkgs/applications/kde/srcs.nix b/pkgs/applications/kde/srcs.nix
index b3e0ab16926d..7795913f4e24 100644
--- a/pkgs/applications/kde/srcs.nix
+++ b/pkgs/applications/kde/srcs.nix
@@ -4,1859 +4,1867 @@
 
 {
   akonadi = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/akonadi-22.04.3.tar.xz";
-      sha256 = "0g277jl2ay00p4yhkadvzjn1k2rkriz90ql2qcp5d4fjgs0220ky";
-      name = "akonadi-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/akonadi-22.08.0.tar.xz";
+      sha256 = "1ggvyxrkc76yjmyl1q23gdsar9sp7ijz13hznsdpj5pmbwixlszd";
+      name = "akonadi-22.08.0.tar.xz";
     };
   };
   akonadi-calendar = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/akonadi-calendar-22.04.3.tar.xz";
-      sha256 = "0hcc2hpyhpd7219my7hpjcl24gsr9g8d2bwhlc66da96ray0pzg4";
-      name = "akonadi-calendar-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/akonadi-calendar-22.08.0.tar.xz";
+      sha256 = "0bxkx7jp406g9a1cwnshpf8ij2dkii7jwzmh1rmvwlywmp3pbjaq";
+      name = "akonadi-calendar-22.08.0.tar.xz";
     };
   };
   akonadi-calendar-tools = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/akonadi-calendar-tools-22.04.3.tar.xz";
-      sha256 = "0x68zfradfw6gxc5ph1s9i9kpj9h5klibn5a5pyfq5p487qnm131";
-      name = "akonadi-calendar-tools-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/akonadi-calendar-tools-22.08.0.tar.xz";
+      sha256 = "07lgkiz64h30irv5a3fkdncx66dh03cz2hs1wgbzfkiw1z4cyyh8";
+      name = "akonadi-calendar-tools-22.08.0.tar.xz";
     };
   };
   akonadi-contacts = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/akonadi-contacts-22.04.3.tar.xz";
-      sha256 = "080ba08sxb79il7na97m56k3gpwc8pj4bljca3qgw5kwhswj6gnx";
-      name = "akonadi-contacts-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/akonadi-contacts-22.08.0.tar.xz";
+      sha256 = "1npkpxgn56yd15bbhq32h6dv0bi5z9nr0493dl9mggba7qmfd6lz";
+      name = "akonadi-contacts-22.08.0.tar.xz";
     };
   };
   akonadi-import-wizard = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/akonadi-import-wizard-22.04.3.tar.xz";
-      sha256 = "0cyzkmbfwfs66bm6xvv2wgiyh2bhiykdf9i0g7ys33pabsparw7d";
-      name = "akonadi-import-wizard-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/akonadi-import-wizard-22.08.0.tar.xz";
+      sha256 = "0bhl673dl66lnsljgpb1nrnaza91dpxqqk8lf5frwi4q8i9zpan5";
+      name = "akonadi-import-wizard-22.08.0.tar.xz";
     };
   };
   akonadi-mime = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/akonadi-mime-22.04.3.tar.xz";
-      sha256 = "1qggacdhj5b5vrhwp1srlrhapl13hcc5d1ff5wlsdip87in4jad1";
-      name = "akonadi-mime-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/akonadi-mime-22.08.0.tar.xz";
+      sha256 = "02q4cg5cayzx3y6rph1nhpppf0x79v1gacfalcnkakb9c1za5yd7";
+      name = "akonadi-mime-22.08.0.tar.xz";
     };
   };
   akonadi-notes = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/akonadi-notes-22.04.3.tar.xz";
-      sha256 = "0ps99717hvsq62fh3zagn5xgw5sc99naiiay5ym9wmfjvhr5slml";
-      name = "akonadi-notes-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/akonadi-notes-22.08.0.tar.xz";
+      sha256 = "0hv7b77608sa5ly26lccd55js6kflkbdh5hak5q2n9ql2g2r9gjh";
+      name = "akonadi-notes-22.08.0.tar.xz";
     };
   };
   akonadi-search = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/akonadi-search-22.04.3.tar.xz";
-      sha256 = "0jpirnnpab6ki2gf5vlzklp04rwm05l8phlzajp2apcddb84lqvm";
-      name = "akonadi-search-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/akonadi-search-22.08.0.tar.xz";
+      sha256 = "1makxy4xc0xaq9xd2msra8qpazgzmj0cqbw1wnhgjsrin0x3mrgg";
+      name = "akonadi-search-22.08.0.tar.xz";
     };
   };
   akonadiconsole = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/akonadiconsole-22.04.3.tar.xz";
-      sha256 = "18lnxy8sagl5fwf56xlwkqyxkkxwajqjp0dp3yxi95p97zm8w1ip";
-      name = "akonadiconsole-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/akonadiconsole-22.08.0.tar.xz";
+      sha256 = "00ilplawr9w20qd8x8hyfii8l559jy2kjcc5kk98srmcqls8l63m";
+      name = "akonadiconsole-22.08.0.tar.xz";
     };
   };
   akregator = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/akregator-22.04.3.tar.xz";
-      sha256 = "08n713271i7ifnbrgwrqmxvcpvj45wfqjiidw8zf9rpwxg2m2m9g";
-      name = "akregator-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/akregator-22.08.0.tar.xz";
+      sha256 = "0iisl2djkv26dxki81xy85jdmg4yljxnm9gh73cyy76wmwmky6g6";
+      name = "akregator-22.08.0.tar.xz";
     };
   };
   analitza = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/analitza-22.04.3.tar.xz";
-      sha256 = "08m9alxzwflhklizwi87z42jm2p188v48b7y81ki5rh9as76r2xc";
-      name = "analitza-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/analitza-22.08.0.tar.xz";
+      sha256 = "1n2p4a2v1zxapcmpgg7c1im6kn333x0vz2cz6f0g7nlxn57vxl3a";
+      name = "analitza-22.08.0.tar.xz";
     };
   };
   ark = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/ark-22.04.3.tar.xz";
-      sha256 = "1wjy90qkkzafwcw8d4v9cyhmc3sgfipc1085hq2ghqhvrgdyzs00";
-      name = "ark-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/ark-22.08.0.tar.xz";
+      sha256 = "0iz82w77z1nrxr76ymv3c3kidnlqw6rhbwcxsazfshrjgimpdpfr";
+      name = "ark-22.08.0.tar.xz";
     };
   };
   artikulate = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/artikulate-22.04.3.tar.xz";
-      sha256 = "0qls3xdv01a65c7l84hrw80gs5vi9mfbqj00lbznnvpgh66s1ar3";
-      name = "artikulate-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/artikulate-22.08.0.tar.xz";
+      sha256 = "1w7alnqn8hvmniahv06wadikxjs6v80vljz0fbl5zjf8wi9lkmxr";
+      name = "artikulate-22.08.0.tar.xz";
     };
   };
   audiocd-kio = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/audiocd-kio-22.04.3.tar.xz";
-      sha256 = "0d6pbsh1fbhwwr2c4kf9b17dhzzx2jsmgamawcp4kn7pw9i7i8ql";
-      name = "audiocd-kio-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/audiocd-kio-22.08.0.tar.xz";
+      sha256 = "14qlkdyy853cp0i6gg6pkh7yyqy2xmr6awfqszdg58sgmmqq5avq";
+      name = "audiocd-kio-22.08.0.tar.xz";
     };
   };
   baloo-widgets = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/baloo-widgets-22.04.3.tar.xz";
-      sha256 = "0084bnrlbdypdwzxi9gfxcywhyjd1z2cmh7p6gv0zhc9f7h6ffnp";
-      name = "baloo-widgets-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/baloo-widgets-22.08.0.tar.xz";
+      sha256 = "1yl9jq65mslngpph41pyrk12dliqfglswg2r46nky78bwzyrkxrq";
+      name = "baloo-widgets-22.08.0.tar.xz";
     };
   };
   blinken = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/blinken-22.04.3.tar.xz";
-      sha256 = "0rq4f1s7kb3gfsxs9fnhrgdsrmlw5746bh5720m84mp6nafpvd37";
-      name = "blinken-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/blinken-22.08.0.tar.xz";
+      sha256 = "12bi5zvd1zzs2xh2205kckp341wgpxnqgp9z31yr7ld2p00i0593";
+      name = "blinken-22.08.0.tar.xz";
     };
   };
   bomber = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/bomber-22.04.3.tar.xz";
-      sha256 = "0cxyp5c119r0bkqzx0mnbfdb2i1h0ra0kp30zx0nmvma1rxrrvgf";
-      name = "bomber-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/bomber-22.08.0.tar.xz";
+      sha256 = "1sgg5d3r1cncb8z7zb1wy182yagxaixbkjbpdrf4z9ncd4h6dr2a";
+      name = "bomber-22.08.0.tar.xz";
     };
   };
   bovo = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/bovo-22.04.3.tar.xz";
-      sha256 = "1yz4x7fmllmp57yxfipqkldgf38haldah81d2qmc5jlahvy3j23p";
-      name = "bovo-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/bovo-22.08.0.tar.xz";
+      sha256 = "0d9lw90w900q6j96w3mwj1b2wlykvjrhy6yj599njryqj6sbcwf7";
+      name = "bovo-22.08.0.tar.xz";
     };
   };
   calendarsupport = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/calendarsupport-22.04.3.tar.xz";
-      sha256 = "05x5ps15hkbv0cm4am859wzf6r5yiyaadidw3617qcim4sh5smqd";
-      name = "calendarsupport-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/calendarsupport-22.08.0.tar.xz";
+      sha256 = "02z0c4apqxk8dgn39ipj7g1lqc9yqavpaw38g91d7xbpvygasqrx";
+      name = "calendarsupport-22.08.0.tar.xz";
     };
   };
   cantor = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/cantor-22.04.3.tar.xz";
-      sha256 = "007x06fi9wbw7f0bwry8aj5khynma3zw5gmllwz1lgn3zhpxqih3";
-      name = "cantor-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/cantor-22.08.0.tar.xz";
+      sha256 = "015myrrr8gk1lhgxh8wkalac4v0180nf48nb7cbsyb4y9c00gw87";
+      name = "cantor-22.08.0.tar.xz";
     };
   };
   cervisia = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/cervisia-22.04.3.tar.xz";
-      sha256 = "16fgqyw3jlz2np9gx8vrpxmrlrw4hc7il4yn7402rqwfl8ln6ihh";
-      name = "cervisia-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/cervisia-22.08.0.tar.xz";
+      sha256 = "0ck9ra0qldky9hn8gk8j8nfjjrgvpd7h4h23shq6g72pi07k4swj";
+      name = "cervisia-22.08.0.tar.xz";
     };
   };
   dolphin = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/dolphin-22.04.3.tar.xz";
-      sha256 = "07ian9aai9mjygn6bgxanv8h16i83wf69nkl8c9qynwbz4fkwmwf";
-      name = "dolphin-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/dolphin-22.08.0.tar.xz";
+      sha256 = "10k6y78qp20hnd1gncbxwxkyi6s0wyzv0srral52zn3hif3qyi83";
+      name = "dolphin-22.08.0.tar.xz";
     };
   };
   dolphin-plugins = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/dolphin-plugins-22.04.3.tar.xz";
-      sha256 = "1ii1xrz22caxcgrr9ibzkh7nvw1h9d8xb5a2fadni0makk02qjif";
-      name = "dolphin-plugins-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/dolphin-plugins-22.08.0.tar.xz";
+      sha256 = "1ls3wdkh060j70lg5fdyi0xqk09awsp42kzvsdpjnxpdibar6965";
+      name = "dolphin-plugins-22.08.0.tar.xz";
     };
   };
   dragon = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/dragon-22.04.3.tar.xz";
-      sha256 = "0284shnqwbh1953ym197qaqgjwrnva77zi55lvvykg5cq42x512s";
-      name = "dragon-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/dragon-22.08.0.tar.xz";
+      sha256 = "1w40yjf5zy1libh4ranka3z6gqv12szdi92bm3pislc80vmb565n";
+      name = "dragon-22.08.0.tar.xz";
     };
   };
   elisa = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/elisa-22.04.3.tar.xz";
-      sha256 = "1v2h7ayyrv6f6hdkl78x1nrv5x0l6n8dh0xrfm5fnii4f694iik8";
-      name = "elisa-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/elisa-22.08.0.tar.xz";
+      sha256 = "14x1jmgzwga6j7482n9k6acshdwxk5wagvqc7cj1gqjn1lns2w1y";
+      name = "elisa-22.08.0.tar.xz";
     };
   };
   eventviews = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/eventviews-22.04.3.tar.xz";
-      sha256 = "1346k5fvjdgxhfjhf0mbc7s559ampxc2vfg0i4wk1a6n6d4jpmcr";
-      name = "eventviews-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/eventviews-22.08.0.tar.xz";
+      sha256 = "14hy6mkh9vmmxpcwrmfcp7zalcpznylqina9r844ap82w8xdhqaj";
+      name = "eventviews-22.08.0.tar.xz";
     };
   };
   falkon = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/falkon-22.04.3.tar.xz";
-      sha256 = "1zv1kbzwhwplmvkvjaj6mwb8xj51snsskavq179w0800bd0a2wcp";
-      name = "falkon-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/falkon-22.08.0.tar.xz";
+      sha256 = "1jqvr6b3jakdazr9iykfn4d1dwclm0h0m487i03nxmn1svg2nihd";
+      name = "falkon-22.08.0.tar.xz";
     };
   };
   ffmpegthumbs = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/ffmpegthumbs-22.04.3.tar.xz";
-      sha256 = "1jl7l3n2lfg71kbzwjn5nrm3qlgilhnvs67iil162mnv52gf3c0v";
-      name = "ffmpegthumbs-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/ffmpegthumbs-22.08.0.tar.xz";
+      sha256 = "1v98mggg9zjzzzycwwr8k4p9imj2phx534h69vczliwbjw015x43";
+      name = "ffmpegthumbs-22.08.0.tar.xz";
     };
   };
   filelight = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/filelight-22.04.3.tar.xz";
-      sha256 = "1xrgay50r9cq6xqcf51zqpz6dvlmqai78gfn0j05myq67xc4rvh0";
-      name = "filelight-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/filelight-22.08.0.tar.xz";
+      sha256 = "1dq4a2ggppf7b1095i0dmz4mvs2m3b1lxlnbx3c5jksar0810mkh";
+      name = "filelight-22.08.0.tar.xz";
     };
   };
   granatier = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/granatier-22.04.3.tar.xz";
-      sha256 = "1ylywj579j252hj6lz5ghvmiiqf9yb2lncqbypbibdr34irs5if9";
-      name = "granatier-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/granatier-22.08.0.tar.xz";
+      sha256 = "0j7bz44pmamy5knijw02pcpay0f86967gmv762x0wgfbcgkylvz1";
+      name = "granatier-22.08.0.tar.xz";
     };
   };
   grantlee-editor = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/grantlee-editor-22.04.3.tar.xz";
-      sha256 = "1dzr789mmgs3f0j82vmahg2l0h5j4m1s09ngw6iif4p5l7jk0p8d";
-      name = "grantlee-editor-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/grantlee-editor-22.08.0.tar.xz";
+      sha256 = "1cdj144rc14nzxsg13srh0xd9wngphffc03a34gd5b5366km0cc5";
+      name = "grantlee-editor-22.08.0.tar.xz";
     };
   };
   grantleetheme = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/grantleetheme-22.04.3.tar.xz";
-      sha256 = "10c6s1g3vp5sdhpiciz1j6rsryld7hcc6lvmxdlsvms2bbcmnj7l";
-      name = "grantleetheme-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/grantleetheme-22.08.0.tar.xz";
+      sha256 = "19xc0ajdjskrkj255nzhc7k46p92nh2fksh7wl98mrlvk7qg1j1c";
+      name = "grantleetheme-22.08.0.tar.xz";
     };
   };
   gwenview = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/gwenview-22.04.3.tar.xz";
-      sha256 = "01dwayxc06k89n25d4b1vj0r9zfg79svd1g10vcm0c5dy8lkjycc";
-      name = "gwenview-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/gwenview-22.08.0.tar.xz";
+      sha256 = "05ppkxw89m3hiz9amiz2z5crpxvagmnl0klshz16yiqr1j51wza4";
+      name = "gwenview-22.08.0.tar.xz";
     };
   };
   incidenceeditor = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/incidenceeditor-22.04.3.tar.xz";
-      sha256 = "0bm25r3l9d1qhlkxz7pd5hmg6xd0y651q8any4q71bd6a023ps0b";
-      name = "incidenceeditor-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/incidenceeditor-22.08.0.tar.xz";
+      sha256 = "07zq8y0h9cwxp2kgkdhqpqd48n667mn0p0w19zd8x6h11ijwga2n";
+      name = "incidenceeditor-22.08.0.tar.xz";
     };
   };
   itinerary = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/itinerary-22.04.3.tar.xz";
-      sha256 = "1f6s5fs8l5mzf0ryg4z97mww5abdzb8h00mfrypvwk4r9243l0rk";
-      name = "itinerary-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/itinerary-22.08.0.tar.xz";
+      sha256 = "0jpjlb7jawr4k2g8khjvzi7j0zl29l77qcbc9l83i7gykiqkzmkp";
+      name = "itinerary-22.08.0.tar.xz";
     };
   };
   juk = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/juk-22.04.3.tar.xz";
-      sha256 = "12pnbx17r1103w39gglybdzs8kcpwghy5lc4q9fqk89s1r7l3c7h";
-      name = "juk-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/juk-22.08.0.tar.xz";
+      sha256 = "10h19k6iysyywgm8vb2mjrslmh7j3kdcdhi3d9hk1yiv4dazsvbg";
+      name = "juk-22.08.0.tar.xz";
     };
   };
   k3b = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/k3b-22.04.3.tar.xz";
-      sha256 = "1bizk66ad2yq8xszjqvv2ghk069d0l6iczn5rlna1p3zigr43ysl";
-      name = "k3b-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/k3b-22.08.0.tar.xz";
+      sha256 = "1cxd872x2jsf6r2hgfz3av22mwbs19cshp803fw515gx46h3d2g5";
+      name = "k3b-22.08.0.tar.xz";
     };
   };
   kaccounts-integration = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kaccounts-integration-22.04.3.tar.xz";
-      sha256 = "16v12l56wix9sarxyi0qvjrkj6g3hnac6s13x99zj05hhj4rpnqy";
-      name = "kaccounts-integration-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kaccounts-integration-22.08.0.tar.xz";
+      sha256 = "0xhs0334hrxkcq8jk1pr9nrixkdfr9ifqrjw9rad2z3fj7xqapwf";
+      name = "kaccounts-integration-22.08.0.tar.xz";
     };
   };
   kaccounts-providers = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kaccounts-providers-22.04.3.tar.xz";
-      sha256 = "1s028j1q9z1x52bjblix9m3fag283s7yqzil3xszf1kkgiycbipj";
-      name = "kaccounts-providers-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kaccounts-providers-22.08.0.tar.xz";
+      sha256 = "1cafslsmk3blvy60ai35lbjgfyhvfmzi25hy6jcxhn0b99022wcx";
+      name = "kaccounts-providers-22.08.0.tar.xz";
     };
   };
   kaddressbook = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kaddressbook-22.04.3.tar.xz";
-      sha256 = "18f6xjcmqgslrw12dik9immw3mw0krvzi6y6f0ryr2ry1shqvivb";
-      name = "kaddressbook-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kaddressbook-22.08.0.tar.xz";
+      sha256 = "1s1dhnikh0q668b63s9ry5b8lwhn9f93x34k1w35c2xj9mg888yq";
+      name = "kaddressbook-22.08.0.tar.xz";
     };
   };
   kajongg = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kajongg-22.04.3.tar.xz";
-      sha256 = "15b2l0zsyzrir791w9sdf65kvn6528b8vxdrya3f425nvsxsx7ix";
-      name = "kajongg-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kajongg-22.08.0.tar.xz";
+      sha256 = "0rysk99y98wm07ad3m2q02jp0w3jdjwak3j3fik6rnswvq7pgy3y";
+      name = "kajongg-22.08.0.tar.xz";
     };
   };
   kalarm = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kalarm-22.04.3.tar.xz";
-      sha256 = "1n5arkqys4yflw3s1mylfqa332s0qggrifp03lqjdlp6cjmqfnav";
-      name = "kalarm-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kalarm-22.08.0.tar.xz";
+      sha256 = "0ffj8dpnw11dgrsz6qzq2nzmmwrq580274mqli32impnks0gy9fr";
+      name = "kalarm-22.08.0.tar.xz";
     };
   };
   kalendar = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kalendar-22.04.3.tar.xz";
-      sha256 = "0zgngxym5r6ndibhz04d66r9mlvl8x2hcla6qng8ym0r0x1lirl4";
-      name = "kalendar-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kalendar-22.08.0.tar.xz";
+      sha256 = "1dqysfh8lqznvrdcc22xc7ig63zjhkdb09bf5v99mfjhskabg14l";
+      name = "kalendar-22.08.0.tar.xz";
     };
   };
   kalgebra = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kalgebra-22.04.3.tar.xz";
-      sha256 = "054d7kjk1n2z506iwjjp3d93y0zz4xa5rmmapg9zax0acag33lfh";
-      name = "kalgebra-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kalgebra-22.08.0.tar.xz";
+      sha256 = "1g50j09agz0hm6lxxr7jlqqh27wxv6dq0h24pf59h04h8idxarsg";
+      name = "kalgebra-22.08.0.tar.xz";
     };
   };
   kalzium = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kalzium-22.04.3.tar.xz";
-      sha256 = "0h1yk0da6z0y52z1hk5z4x2a22krcgxzg57jc2my2vgbrbhcrh26";
-      name = "kalzium-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kalzium-22.08.0.tar.xz";
+      sha256 = "114y1clhn5dan4jyjwdm5ggns3zr47vbmmpmh1w25xrnkgznr7ig";
+      name = "kalzium-22.08.0.tar.xz";
     };
   };
   kamera = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kamera-22.04.3.tar.xz";
-      sha256 = "09sc80vkyx3rkj1p44djyjq9pnm9fafsbibk5d48glbbd845rhhi";
-      name = "kamera-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kamera-22.08.0.tar.xz";
+      sha256 = "18fmrl75aw9yh19jysmcgry5iw6sjrn32m7s6dq7w7vgv7m46hrd";
+      name = "kamera-22.08.0.tar.xz";
     };
   };
   kamoso = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kamoso-22.04.3.tar.xz";
-      sha256 = "0br7dbnm2ypdl55pscp8wr0vwrgprycrxxj206b5r1l9ysx9aqip";
-      name = "kamoso-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kamoso-22.08.0.tar.xz";
+      sha256 = "1k09kkxs4agqzl0whhdr5fb53x92bkbfykjjzldybxk6yya4ri9x";
+      name = "kamoso-22.08.0.tar.xz";
     };
   };
   kanagram = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kanagram-22.04.3.tar.xz";
-      sha256 = "1bx5ns6a1rz3f433drlhzsphsxqrwnvxl6bx09jhldccx42p3a3y";
-      name = "kanagram-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kanagram-22.08.0.tar.xz";
+      sha256 = "18qd71lrw57lzfpwvk26wxrrg4vi3rfb2hnqyqzbcjbhkl9b5x6w";
+      name = "kanagram-22.08.0.tar.xz";
     };
   };
   kapman = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kapman-22.04.3.tar.xz";
-      sha256 = "0clh3nyc3kan0hbbzzca3sd09nl2hd36y7f6g5pv2cp6i1m4757y";
-      name = "kapman-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kapman-22.08.0.tar.xz";
+      sha256 = "1r347dmc82wr1gnswkhlbdf2x4iny5vm6z35bz688lpa1vfml05p";
+      name = "kapman-22.08.0.tar.xz";
     };
   };
   kapptemplate = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kapptemplate-22.04.3.tar.xz";
-      sha256 = "06ignrkd8csri0lzxpx1qhpvk0z79w0ypfql6s40nhlr53i6ra1g";
-      name = "kapptemplate-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kapptemplate-22.08.0.tar.xz";
+      sha256 = "1jkamjy7jvr57j81r90wf0x1aycpx561z25v0rgfl942dgz9rqmn";
+      name = "kapptemplate-22.08.0.tar.xz";
     };
   };
   kate = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kate-22.04.3.tar.xz";
-      sha256 = "0dnlr1cld6lqanqv98bss66w2bi2y78vqb8jx26addn2r1w4ygkf";
-      name = "kate-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kate-22.08.0.tar.xz";
+      sha256 = "125pdf42fj1kj5b8mq8w19sfcv557siym9aqhfmri59sw4qv3n9g";
+      name = "kate-22.08.0.tar.xz";
     };
   };
   katomic = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/katomic-22.04.3.tar.xz";
-      sha256 = "0d5vm69zv7596r7wc19ignx3k6hnc1b34swpn8d4klc38frx20w4";
-      name = "katomic-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/katomic-22.08.0.tar.xz";
+      sha256 = "0vc0c7kcxccwgxi3w3l87b3dka6scj3iv5rhvzhb3syvv3qwqafw";
+      name = "katomic-22.08.0.tar.xz";
     };
   };
   kbackup = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kbackup-22.04.3.tar.xz";
-      sha256 = "1v87lxbwbbcd51iw1hj84hr9qkxaiaazy4p3qzs8cjnx0rn244ia";
-      name = "kbackup-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kbackup-22.08.0.tar.xz";
+      sha256 = "1jqk09lzmv7xqnz4c4vr2mzbh1xxi4ciasvymgzjlgya4jfr3fd6";
+      name = "kbackup-22.08.0.tar.xz";
     };
   };
   kblackbox = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kblackbox-22.04.3.tar.xz";
-      sha256 = "0im7mb93yrbliavil5bcqymcq6a4sjq1pj52ysq8gqqwf7jrw1gx";
-      name = "kblackbox-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kblackbox-22.08.0.tar.xz";
+      sha256 = "07d45jzcgrnx2c85vmgw0kl0fc98barhyiclk99bihbycd9s2698";
+      name = "kblackbox-22.08.0.tar.xz";
     };
   };
   kblocks = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kblocks-22.04.3.tar.xz";
-      sha256 = "18hdzkwv8lscm9xsi0d99pq219y0m9bqdqv3k15g7gz0sryxvyva";
-      name = "kblocks-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kblocks-22.08.0.tar.xz";
+      sha256 = "1cpam66jrfkyc0jcgf3jvd46c5ffk1frvajngijff9svxrxf0dbm";
+      name = "kblocks-22.08.0.tar.xz";
     };
   };
   kbounce = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kbounce-22.04.3.tar.xz";
-      sha256 = "187f0hz19xj17h5dzj0nw3r9zas3sppiswhgnzma9snl1w0rfzwh";
-      name = "kbounce-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kbounce-22.08.0.tar.xz";
+      sha256 = "0dl29iph9924lwlsybaks042ia7cxxj3x91mi2yn1y09kncss50m";
+      name = "kbounce-22.08.0.tar.xz";
     };
   };
   kbreakout = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kbreakout-22.04.3.tar.xz";
-      sha256 = "1pvxxl7m46ihjkzaq261xfsynikyrbrr67d4vh5pxfj6pipzrgkp";
-      name = "kbreakout-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kbreakout-22.08.0.tar.xz";
+      sha256 = "1n21h981i9h4sa68d1mrv21q22q34vnxjljmj914ydzvkmkdjyyb";
+      name = "kbreakout-22.08.0.tar.xz";
     };
   };
   kbruch = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kbruch-22.04.3.tar.xz";
-      sha256 = "1r0m9zyxnvnsxv1rys34a8g14ppw5h4nrs9k85wxdbvizp6xnm54";
-      name = "kbruch-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kbruch-22.08.0.tar.xz";
+      sha256 = "18bw6cr9wmb9rpw0faa2mdqvzjzcjmbbpqdgxb3kym2prjzar3d0";
+      name = "kbruch-22.08.0.tar.xz";
     };
   };
   kcachegrind = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kcachegrind-22.04.3.tar.xz";
-      sha256 = "12ckn90hqm2c5c58xqkzgcih64jk4kwkgz4q0f5ns1rxv3pidz5n";
-      name = "kcachegrind-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kcachegrind-22.08.0.tar.xz";
+      sha256 = "1mkn5wiz42i3y9ss55r2hirdkpnffswzgs2zgg9z1c5karnhlkb7";
+      name = "kcachegrind-22.08.0.tar.xz";
     };
   };
   kcalc = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kcalc-22.04.3.tar.xz";
-      sha256 = "1pb0bwmxr9z2qvr7rnnpjg6p87s38ifmr6gi4h37ps9jyhfh74pr";
-      name = "kcalc-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kcalc-22.08.0.tar.xz";
+      sha256 = "0jyp6n46z8bx8dq3zavnszg480bx7d9s1y5fzdby5g6h00g4vgnn";
+      name = "kcalc-22.08.0.tar.xz";
     };
   };
   kcalutils = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kcalutils-22.04.3.tar.xz";
-      sha256 = "1vv2nv4yc2hwi31b9k0jcxmxgbpaalmdc06jhbcq8qbi20pj70kh";
-      name = "kcalutils-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kcalutils-22.08.0.tar.xz";
+      sha256 = "169ii8vw9wnsrisbjmn4ak9g7r4l9jss6lg574k7vl7jj354dw3q";
+      name = "kcalutils-22.08.0.tar.xz";
     };
   };
   kcharselect = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kcharselect-22.04.3.tar.xz";
-      sha256 = "0wbg9zpcgblb8x3rx2s6bk7fd3jiy9hlwnb6mypb0nwkrw62z0r6";
-      name = "kcharselect-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kcharselect-22.08.0.tar.xz";
+      sha256 = "10cmd735vanmrx4h593qp2735i380r4dx32f8492ngrzlsbmxw0b";
+      name = "kcharselect-22.08.0.tar.xz";
     };
   };
   kcolorchooser = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kcolorchooser-22.04.3.tar.xz";
-      sha256 = "1g1gd99r9h0rrgaqx37vl7h0fjxbr9j68gjqbdz24fa5wvp86z7q";
-      name = "kcolorchooser-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kcolorchooser-22.08.0.tar.xz";
+      sha256 = "006xdjrk93xqfr42s1lfkz55ylrn4g5awzfq0xahs3jhbnrd0yl2";
+      name = "kcolorchooser-22.08.0.tar.xz";
     };
   };
   kcron = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kcron-22.04.3.tar.xz";
-      sha256 = "1z1p1hfql5d94bfz0kqf439i6wyhifyv0vzlni42hns49zgdkxrm";
-      name = "kcron-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kcron-22.08.0.tar.xz";
+      sha256 = "14qa9mlqbaqzakpgmd8qbjspqsicd3yy6a23f9z1k3svdxcnmz9m";
+      name = "kcron-22.08.0.tar.xz";
     };
   };
   kde-dev-scripts = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kde-dev-scripts-22.04.3.tar.xz";
-      sha256 = "0xqkk700ih8mfwgz0dms706acy1s5xvm1lc3gsmkiml4142cnhjj";
-      name = "kde-dev-scripts-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kde-dev-scripts-22.08.0.tar.xz";
+      sha256 = "1xkpc92kyxz2m1gv84h272159960rb2biw7c9yi12sar7mgs2p7r";
+      name = "kde-dev-scripts-22.08.0.tar.xz";
     };
   };
   kde-dev-utils = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kde-dev-utils-22.04.3.tar.xz";
-      sha256 = "1j6vqaqdb4c3jqrk0vyg7gqrz8hh0ss4kyrp6vxpa1c169c73d88";
-      name = "kde-dev-utils-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kde-dev-utils-22.08.0.tar.xz";
+      sha256 = "1y3wvvnb0p0v04dxh860knm58plwwjm34g1wsgkz33vn5wpg83wj";
+      name = "kde-dev-utils-22.08.0.tar.xz";
     };
   };
   kdebugsettings = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kdebugsettings-22.04.3.tar.xz";
-      sha256 = "1q0yf2dv2rmb5mpmxc2s5ixw4xjrp4f604j8chf9rxk3xraia5md";
-      name = "kdebugsettings-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kdebugsettings-22.08.0.tar.xz";
+      sha256 = "03d1gicnbgl9f6kfq9jcqnniw6cb36q6lzf4zqhn73q2yap52i7s";
+      name = "kdebugsettings-22.08.0.tar.xz";
     };
   };
   kdeconnect-kde = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kdeconnect-kde-22.04.3.tar.xz";
-      sha256 = "015gxglclds2vmjr4bv51yfv840bafzgrl71cnwgnwwy8rrh9x4x";
-      name = "kdeconnect-kde-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kdeconnect-kde-22.08.0.tar.xz";
+      sha256 = "080r8xclkvnayjnr20pllj8s3pkxmrkav2m8720ac160c3x93xf1";
+      name = "kdeconnect-kde-22.08.0.tar.xz";
     };
   };
   kdeedu-data = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kdeedu-data-22.04.3.tar.xz";
-      sha256 = "1r5kbyxb0c85zsdl6wvl8y8z0wdlhc6qjzvlnkzljzhp6bz6611j";
-      name = "kdeedu-data-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kdeedu-data-22.08.0.tar.xz";
+      sha256 = "00pk7j44vr2smai06as75amz4iicj80zh6qpdl7c3355haq1a6k6";
+      name = "kdeedu-data-22.08.0.tar.xz";
     };
   };
   kdegraphics-mobipocket = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kdegraphics-mobipocket-22.04.3.tar.xz";
-      sha256 = "12yrwa22c4qxsf10fv76fzaaj5xlv5lmrwcqvf6qhgr6f9qsw7sj";
-      name = "kdegraphics-mobipocket-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kdegraphics-mobipocket-22.08.0.tar.xz";
+      sha256 = "06fpr06pblflld6i7cvl4gk4h1pfqmin2nfpygfffzns3v1h2wp9";
+      name = "kdegraphics-mobipocket-22.08.0.tar.xz";
     };
   };
   kdegraphics-thumbnailers = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kdegraphics-thumbnailers-22.04.3.tar.xz";
-      sha256 = "0dlwr8hahifr4akxq5dr05s921a2nzw08jwsrnc63gbqd6lr5f1z";
-      name = "kdegraphics-thumbnailers-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kdegraphics-thumbnailers-22.08.0.tar.xz";
+      sha256 = "0x5lsdmyp338nc4mdvyw6b2zcf3in63wgk8jz6dsycj3a5fg5d7h";
+      name = "kdegraphics-thumbnailers-22.08.0.tar.xz";
     };
   };
   kdenetwork-filesharing = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kdenetwork-filesharing-22.04.3.tar.xz";
-      sha256 = "1815gp8rgas5m2ysq94rz3q35dmz2igaz7a82hhs728db9biw7w5";
-      name = "kdenetwork-filesharing-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kdenetwork-filesharing-22.08.0.tar.xz";
+      sha256 = "0xykgmp42cdbanrvnkr490w756gjnh3rv5aa49bjkmhrrk5w33q1";
+      name = "kdenetwork-filesharing-22.08.0.tar.xz";
     };
   };
   kdenlive = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kdenlive-22.04.3.tar.xz";
-      sha256 = "142p6hy51bqphf2zlgf9y5w5lfz7fs4r12zl5xaq37isxpwjzrky";
-      name = "kdenlive-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kdenlive-22.08.0.tar.xz";
+      sha256 = "0h48mjlasc2xscvqk446gwdi6727sjzdcwqsg4wrhx9pzf4ryqx2";
+      name = "kdenlive-22.08.0.tar.xz";
     };
   };
   kdepim-addons = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kdepim-addons-22.04.3.tar.xz";
-      sha256 = "1l8v7n7m61jk8hzqp4q9xrii1jd6ajqcpgwralw20sq3w15swcvq";
-      name = "kdepim-addons-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kdepim-addons-22.08.0.tar.xz";
+      sha256 = "1n7f7z7knxal4vq7b6i4hp69vryj4sldkc66ckm0hdxzhq889bdr";
+      name = "kdepim-addons-22.08.0.tar.xz";
     };
   };
   kdepim-runtime = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kdepim-runtime-22.04.3.tar.xz";
-      sha256 = "1lhkcfdjnxlm8amfczw4pi41grlq951pd67cj1z51whs6b84an27";
-      name = "kdepim-runtime-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kdepim-runtime-22.08.0.tar.xz";
+      sha256 = "0abcnfa3zm6gsiq2z2l1vif6whmyf3al21vns0jx4gd2m4a2m9qq";
+      name = "kdepim-runtime-22.08.0.tar.xz";
     };
   };
-  kdesdk-kioslaves = {
-    version = "22.04.3";
+  kdesdk-kio = {
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kdesdk-kioslaves-22.04.3.tar.xz";
-      sha256 = "07z565i3hydfnnd1xlq6k7lhpw4s10pslxqmibd94frzbp3n1yqk";
-      name = "kdesdk-kioslaves-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kdesdk-kio-22.08.0.tar.xz";
+      sha256 = "0jhg2iran86m3zgvcxn4885cwrxbpbma002dmr7qfh46adii0dmh";
+      name = "kdesdk-kio-22.08.0.tar.xz";
     };
   };
   kdesdk-thumbnailers = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kdesdk-thumbnailers-22.04.3.tar.xz";
-      sha256 = "00vqanpln8z9vdfrd9j0xzpqxcwlfcaisqq83vx8p6njjfhj7nns";
-      name = "kdesdk-thumbnailers-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kdesdk-thumbnailers-22.08.0.tar.xz";
+      sha256 = "0lfbi1clv1sjgw4dlydi2swvgicmbx6bajwlyajimjnz07gxzk0n";
+      name = "kdesdk-thumbnailers-22.08.0.tar.xz";
     };
   };
   kdev-php = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kdev-php-22.04.3.tar.xz";
-      sha256 = "05f94y7qcalm84q7pxdcidhbgsk7d2ajik6snb08lrfkmqp7q9hs";
-      name = "kdev-php-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kdev-php-22.08.0.tar.xz";
+      sha256 = "1my0z318y4zwkv5kshmv50fjm6w4ff25x7xaqrcnq43qrnm40k43";
+      name = "kdev-php-22.08.0.tar.xz";
     };
   };
   kdev-python = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kdev-python-22.04.3.tar.xz";
-      sha256 = "1d58dzdrh61xa4w04h6nirfxczf5vg2q5cwb68l66sfc5n9sqqx0";
-      name = "kdev-python-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kdev-python-22.08.0.tar.xz";
+      sha256 = "10dm0alfayzwgbifg9vmd4kig9wa7wvd5msibmrfclv9hjqv1n5m";
+      name = "kdev-python-22.08.0.tar.xz";
     };
   };
   kdevelop = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kdevelop-22.04.3.tar.xz";
-      sha256 = "03dwllxy96sy20kdsc3sll0n6bhh6gdmpjl821flsxv0jb5naplv";
-      name = "kdevelop-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kdevelop-22.08.0.tar.xz";
+      sha256 = "02pqylysxx4zfzp9zvd1r5snd9gh52fr4a0zwfj54fwxd5lrcnjz";
+      name = "kdevelop-22.08.0.tar.xz";
     };
   };
   kdf = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kdf-22.04.3.tar.xz";
-      sha256 = "1m0dwk3inqzk9kjjzgsaam15lnpbhzjfmwrzv8sazfk44scnr2v1";
-      name = "kdf-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kdf-22.08.0.tar.xz";
+      sha256 = "05jii5ic9ihhlv6wkjfyapxrg6s49dxh3n3vlpxh3vdpgiqh1klq";
+      name = "kdf-22.08.0.tar.xz";
     };
   };
   kdialog = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kdialog-22.04.3.tar.xz";
-      sha256 = "0czzdz9wjhgxkzphh8l1nj1dpq1mcyngzb2fqmph3ykzn449gzf0";
-      name = "kdialog-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kdialog-22.08.0.tar.xz";
+      sha256 = "1jv3s7dv0sz2gw57qpci0panp5alh7pf4qxzgqw9ayhfvvzy5pbm";
+      name = "kdialog-22.08.0.tar.xz";
     };
   };
   kdiamond = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kdiamond-22.04.3.tar.xz";
-      sha256 = "1ca1hxzzvpwm3ms9m0xd7x4r011n7bjlsc4l333q0xjy5vwlrz3s";
-      name = "kdiamond-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kdiamond-22.08.0.tar.xz";
+      sha256 = "1nkhjvlbxnvx0b699g9qzx4kgvs2ks47i9bs6915wyjmw68bjzr3";
+      name = "kdiamond-22.08.0.tar.xz";
     };
   };
   keditbookmarks = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/keditbookmarks-22.04.3.tar.xz";
-      sha256 = "0bykkazjac801iikyvy6x4sd93awywxbm3jmzlyiffkg0ssccqp7";
-      name = "keditbookmarks-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/keditbookmarks-22.08.0.tar.xz";
+      sha256 = "19llhh6kf182dgd81wp6m8d5i5zzz3czgqihb5rq21rg0fv7nhwg";
+      name = "keditbookmarks-22.08.0.tar.xz";
     };
   };
   kfind = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kfind-22.04.3.tar.xz";
-      sha256 = "0zkyrg39m76r0s0ibqnfddplxcnydmxy0bic6g3s0vz9f1r4gqbn";
-      name = "kfind-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kfind-22.08.0.tar.xz";
+      sha256 = "1vsvhz2r486ay76m3lrs1yf8140cn5chqd7fb9k8qqj14pj86pbi";
+      name = "kfind-22.08.0.tar.xz";
     };
   };
   kfloppy = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kfloppy-22.04.3.tar.xz";
-      sha256 = "1afin4hvg2p0pnc5jzckyj67x17j9kqk523lb2v20qxdiwp5f8xr";
-      name = "kfloppy-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kfloppy-22.08.0.tar.xz";
+      sha256 = "1dcbi8q8irqh0plfmqf3zzc0qwvncsq4nqjl2780zp7mh0dmkxzy";
+      name = "kfloppy-22.08.0.tar.xz";
     };
   };
   kfourinline = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kfourinline-22.04.3.tar.xz";
-      sha256 = "163aii9bala14bhc9j503xk86jcnmnn327fmx3c68ryp0s89rx97";
-      name = "kfourinline-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kfourinline-22.08.0.tar.xz";
+      sha256 = "0jqnsml7g8l15b85ylvga0ibf0yccd1l373hhwmi7m927sx2h9rr";
+      name = "kfourinline-22.08.0.tar.xz";
     };
   };
   kgeography = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kgeography-22.04.3.tar.xz";
-      sha256 = "02a4xz4xh11gl1fhq5dbh7d5i2hvm8kxm9r4kmrjv5hryv9n732s";
-      name = "kgeography-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kgeography-22.08.0.tar.xz";
+      sha256 = "0gip8z15kbb5kqm3qrcdxbmb2nla1dfbz3lfbav44nry951rzfaa";
+      name = "kgeography-22.08.0.tar.xz";
     };
   };
   kget = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kget-22.04.3.tar.xz";
-      sha256 = "0rqznsyphnq0zi65wvrl9mwqm9268wgihkr104i87pp5kfiah5yp";
-      name = "kget-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kget-22.08.0.tar.xz";
+      sha256 = "0h84skrn7r657hnsb1kf8wk5dfyrfy1hplsq3fhmsvbvcdmk3fxh";
+      name = "kget-22.08.0.tar.xz";
     };
   };
   kgoldrunner = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kgoldrunner-22.04.3.tar.xz";
-      sha256 = "1ga0djplhgqbfrvq0m7ymd30lsi7kc23chaqmc0vy3g61y9274da";
-      name = "kgoldrunner-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kgoldrunner-22.08.0.tar.xz";
+      sha256 = "0xci7l5ng6gn1v2hxi1gi4hkz3raqz8r26mbsnsajv61ylxg3lxw";
+      name = "kgoldrunner-22.08.0.tar.xz";
     };
   };
   kgpg = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kgpg-22.04.3.tar.xz";
-      sha256 = "196xgbvc68jzacal4wwxgdrwxyiyr49hq0h2dwpzq5yhpfh3fcrw";
-      name = "kgpg-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kgpg-22.08.0.tar.xz";
+      sha256 = "1zv5nzbqnng7xlqm56xgpi8s8k1hv5npanys3fy10dwaywyrd15x";
+      name = "kgpg-22.08.0.tar.xz";
     };
   };
   khangman = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/khangman-22.04.3.tar.xz";
-      sha256 = "00xanpzkd7r41bn5pp44jnyvwvdygsx7j6l454pp32m8a2d9iala";
-      name = "khangman-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/khangman-22.08.0.tar.xz";
+      sha256 = "0lrh5gkqavwwbnsm7nxvzhbiq5l91rq8ald5cj4wkj0m316iyvrd";
+      name = "khangman-22.08.0.tar.xz";
     };
   };
   khelpcenter = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/khelpcenter-22.04.3.tar.xz";
-      sha256 = "0ga270imh1ssifj0w3434z9hgrmn0dqrschygywy1z2hcpyx991d";
-      name = "khelpcenter-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/khelpcenter-22.08.0.tar.xz";
+      sha256 = "1f0w7c1cnydqbdyiqviw1kbr7ha4bl590x8fnsdbv8xsaf6ysdqf";
+      name = "khelpcenter-22.08.0.tar.xz";
     };
   };
   kidentitymanagement = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kidentitymanagement-22.04.3.tar.xz";
-      sha256 = "0z1ixwlrdm7dzfxszphf2wma0gjprr0143c46li79g5gzvcrid8w";
-      name = "kidentitymanagement-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kidentitymanagement-22.08.0.tar.xz";
+      sha256 = "0yfrn8bvrqc6vlfr31vj0c3lwzhqjxc74035n5b0l28b2j19krh8";
+      name = "kidentitymanagement-22.08.0.tar.xz";
     };
   };
   kig = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kig-22.04.3.tar.xz";
-      sha256 = "0a8cyn6lx6gm23mmsxp12i4wlj55a9naqscxxpfwrya9k30k33b1";
-      name = "kig-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kig-22.08.0.tar.xz";
+      sha256 = "1armddz92qnhds59rh8jjk87v2lyd2gpiqk2w5hgna5ib53lp6bn";
+      name = "kig-22.08.0.tar.xz";
     };
   };
   kigo = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kigo-22.04.3.tar.xz";
-      sha256 = "0wav6pmljbki2ipgzp82gb2j861b2bj1c2x4ydqn106aqcm0ci71";
-      name = "kigo-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kigo-22.08.0.tar.xz";
+      sha256 = "16rq75pbvsrpff112pdyk18f5g33agrw1k7c85drvy7l4i7wsp71";
+      name = "kigo-22.08.0.tar.xz";
     };
   };
   killbots = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/killbots-22.04.3.tar.xz";
-      sha256 = "07ak86a4v0v8b0nny8n246j3lab5zr8sq0ra9k48cdy53xmq909j";
-      name = "killbots-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/killbots-22.08.0.tar.xz";
+      sha256 = "169fyrv4372bbjggjaamrxyzmzrxnxsp1vn1myja807c43jbvcrg";
+      name = "killbots-22.08.0.tar.xz";
     };
   };
   kimagemapeditor = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kimagemapeditor-22.04.3.tar.xz";
-      sha256 = "0w8ihv4mz9dqkpmk8n6qm569j6ihsgqhqc9f2kagnqarsqkvqz7a";
-      name = "kimagemapeditor-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kimagemapeditor-22.08.0.tar.xz";
+      sha256 = "18y0d0i7bm02mzqcclpz0lvgb7d4niz357v25wzccdl714m420gn";
+      name = "kimagemapeditor-22.08.0.tar.xz";
     };
   };
   kimap = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kimap-22.04.3.tar.xz";
-      sha256 = "1k5h7jmzxg8wq58iqk0f1gx5r45pr2895vl7y5ihyav9w0qfqcn0";
-      name = "kimap-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kimap-22.08.0.tar.xz";
+      sha256 = "1vdgk7rm3k89ci86m8f1y1a17d86a9ii2bhca913dxpjw6qjqxmc";
+      name = "kimap-22.08.0.tar.xz";
     };
   };
   kio-extras = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kio-extras-22.04.3.tar.xz";
-      sha256 = "0v5p7zc0wmv4k48wb1j8z3gym23fn5wrf9qk5g3504m2kgym64jb";
-      name = "kio-extras-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kio-extras-22.08.0.tar.xz";
+      sha256 = "0gzna2ps2qd2js28c97kjpcbah7zz8n4s4932faggc2nz5z5wnyn";
+      name = "kio-extras-22.08.0.tar.xz";
     };
   };
   kio-gdrive = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kio-gdrive-22.04.3.tar.xz";
-      sha256 = "0h9sc2dw7qzr2xc82hkqvfahdjg6h2lgirznqdbylazjvywm66k2";
-      name = "kio-gdrive-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kio-gdrive-22.08.0.tar.xz";
+      sha256 = "0x9pxvljci5qg4xagr54njmgabcxjmpx24qlg6ilmajg1f7jvmvp";
+      name = "kio-gdrive-22.08.0.tar.xz";
+    };
+  };
+  kio-zeroconf = {
+    version = "22.08.0";
+    src = fetchurl {
+      url = "${mirror}/stable/release-service/22.08.0/src/kio-zeroconf-22.08.0.tar.xz";
+      sha256 = "122j340zav5wqha5cphrh1jizzs31s3bvf82w8dk4jrk7ymprcjs";
+      name = "kio-zeroconf-22.08.0.tar.xz";
     };
   };
   kipi-plugins = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kipi-plugins-22.04.3.tar.xz";
-      sha256 = "1picx4hfb7ckcnmcg14ksv6kdsaww34x00m40v1b1fgg126hfkya";
-      name = "kipi-plugins-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kipi-plugins-22.08.0.tar.xz";
+      sha256 = "1rjiy57x18ivhqablgzxcba26gm67x11i7mg5gwzw9rbd5bnj0sn";
+      name = "kipi-plugins-22.08.0.tar.xz";
     };
   };
   kirigami-gallery = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kirigami-gallery-22.04.3.tar.xz";
-      sha256 = "131z7hhyd52yf3qx0ld7p01ksbpn6b0jcjz9zfhpykn31n5gjvmh";
-      name = "kirigami-gallery-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kirigami-gallery-22.08.0.tar.xz";
+      sha256 = "1j0hh33f7x0zibdpjqp9w9cxic2x7m08y0fscwh8ffwvimzkswhz";
+      name = "kirigami-gallery-22.08.0.tar.xz";
     };
   };
   kiriki = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kiriki-22.04.3.tar.xz";
-      sha256 = "1ijl4hjck4wvxplcjzqw9ahadnbvd8hk61qn04kbyz6mrp67xgrn";
-      name = "kiriki-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kiriki-22.08.0.tar.xz";
+      sha256 = "0gh9a50pmk4cyhy7h9yf2q56m7hi9fjizqldy0dg51gjs5249am0";
+      name = "kiriki-22.08.0.tar.xz";
     };
   };
   kiten = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kiten-22.04.3.tar.xz";
-      sha256 = "1ayf2nz1vrcvvq25wcpg4749icp99749fpwwqhrksmqcy9zn4473";
-      name = "kiten-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kiten-22.08.0.tar.xz";
+      sha256 = "15mq6hm7m6nin45sx84w824nh7lraxw5rx2yhhrjlg2z80ij9sx9";
+      name = "kiten-22.08.0.tar.xz";
     };
   };
   kitinerary = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kitinerary-22.04.3.tar.xz";
-      sha256 = "1jxkd9x90z96qvcsnacj8c2gff2679fjmpc3aa6ci11mcc79gilz";
-      name = "kitinerary-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kitinerary-22.08.0.tar.xz";
+      sha256 = "1jrkh4b3azfh24frg4qg6qlgbshh038s41l0r5hknwj85hr5zlrg";
+      name = "kitinerary-22.08.0.tar.xz";
     };
   };
   kjumpingcube = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kjumpingcube-22.04.3.tar.xz";
-      sha256 = "0m9ajl9lq52yn498g0kvsbwa0xmihlqli7zw644c282ni934bwhn";
-      name = "kjumpingcube-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kjumpingcube-22.08.0.tar.xz";
+      sha256 = "1pd5ji8wp1yjdad1q0spqg79mfi0syb8vv2syhav8n5mahkjfbyh";
+      name = "kjumpingcube-22.08.0.tar.xz";
     };
   };
   kldap = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kldap-22.04.3.tar.xz";
-      sha256 = "024xgjffz5n8zz6js06i78pf8s3nd5sbmvhzz7bm3qc05xqxyp75";
-      name = "kldap-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kldap-22.08.0.tar.xz";
+      sha256 = "042agvl62hpl7lazw77q58jbfbm4410r50nf2by8s1jn5kg0wkmv";
+      name = "kldap-22.08.0.tar.xz";
     };
   };
   kleopatra = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kleopatra-22.04.3.tar.xz";
-      sha256 = "1dp421hniyknggirpqqdb7pmsrbidz9qshmd3qnsqvcr9pz301d5";
-      name = "kleopatra-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kleopatra-22.08.0.tar.xz";
+      sha256 = "1nw8jlnqcha4hmchrqcf9z9na8lkywbq0b2jj5dnyinjaibzd1ig";
+      name = "kleopatra-22.08.0.tar.xz";
     };
   };
   klettres = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/klettres-22.04.3.tar.xz";
-      sha256 = "1j96d76x744mr916jcfacrqj7vsks2xnbnf7rzpsfipm75klhgyp";
-      name = "klettres-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/klettres-22.08.0.tar.xz";
+      sha256 = "0wm5fg8l75kwb0cbm3qsdq3f0sdb3401184s6r0cxgiq8hlkrvfp";
+      name = "klettres-22.08.0.tar.xz";
     };
   };
   klickety = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/klickety-22.04.3.tar.xz";
-      sha256 = "1nflz48lnr5ww837vzfkz4wp7qr9zyg06fmv2wbx88h1d86k5i6x";
-      name = "klickety-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/klickety-22.08.0.tar.xz";
+      sha256 = "11d55hfhs5m87j91naj86wzqnikw0v0nbncd3j47r0spywyv52d0";
+      name = "klickety-22.08.0.tar.xz";
     };
   };
   klines = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/klines-22.04.3.tar.xz";
-      sha256 = "15z5gcncyr1i7xipnsvr2lvdi9wdqm8if3ylimksxhgr5dkvz9vz";
-      name = "klines-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/klines-22.08.0.tar.xz";
+      sha256 = "153ly2pxfb9n0s42c829vqcpddy0xignxmhkrfqiyxixfx11m8p9";
+      name = "klines-22.08.0.tar.xz";
     };
   };
   kmag = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kmag-22.04.3.tar.xz";
-      sha256 = "08jwv2wnb67vjgz5pv1nn6rwl9ldj8dfd74l6va9vz4x5pk7d859";
-      name = "kmag-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kmag-22.08.0.tar.xz";
+      sha256 = "0fl11nm5j9487kc9wlg74mldfpcmxhzdp3qpxxxsbcm6sl1n18dr";
+      name = "kmag-22.08.0.tar.xz";
     };
   };
   kmahjongg = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kmahjongg-22.04.3.tar.xz";
-      sha256 = "0lvia7ghnp8wx2xndzipv8grdsdn3i96xlsy6wspna1k884x8ylw";
-      name = "kmahjongg-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kmahjongg-22.08.0.tar.xz";
+      sha256 = "0hmq99sv0n3lwizfzr299gp8pz056c5zk5mg1i7im8s5kizp98r0";
+      name = "kmahjongg-22.08.0.tar.xz";
     };
   };
   kmail = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kmail-22.04.3.tar.xz";
-      sha256 = "0x2d8w8hlb62h9q9qkh3cwyg7pwwl7px1rf89vyfp9arfbs030dq";
-      name = "kmail-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kmail-22.08.0.tar.xz";
+      sha256 = "1ymv7z95k1v31pvaq678n9l873l3rb2ys8n1mxnng4sf0sqd4pkl";
+      name = "kmail-22.08.0.tar.xz";
     };
   };
   kmail-account-wizard = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kmail-account-wizard-22.04.3.tar.xz";
-      sha256 = "1lqi0x7rdr5zib1xmrvmbx5jvxr14if1jj6as4b4gvd5z4gx8xav";
-      name = "kmail-account-wizard-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kmail-account-wizard-22.08.0.tar.xz";
+      sha256 = "03m8glx627kkyxgcpkvh667cxh78l0nw50cqxsrb5x9amhi02fm6";
+      name = "kmail-account-wizard-22.08.0.tar.xz";
     };
   };
   kmailtransport = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kmailtransport-22.04.3.tar.xz";
-      sha256 = "0fcgwln40d9h3r4m58mp4m79k425hianjz0ambqckdzp0aspkhzp";
-      name = "kmailtransport-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kmailtransport-22.08.0.tar.xz";
+      sha256 = "0zsmhnvm1jpixj9nwl67ijaq62ywgq3v5zw7g6hb99vb1qc6pjr0";
+      name = "kmailtransport-22.08.0.tar.xz";
     };
   };
   kmbox = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kmbox-22.04.3.tar.xz";
-      sha256 = "0d3i36zkn3apcjqkbsq633mgrk382xgx8knfg6fkyyc8i55p3dig";
-      name = "kmbox-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kmbox-22.08.0.tar.xz";
+      sha256 = "0lrw415691lfqv8igw6jsbzf4xqcq9xzf56j542q3wv1bxi1p399";
+      name = "kmbox-22.08.0.tar.xz";
     };
   };
   kmime = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kmime-22.04.3.tar.xz";
-      sha256 = "1k9lvq3a728015laj7rklg136hgg256l4snarnc5cw97ijqdm5ng";
-      name = "kmime-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kmime-22.08.0.tar.xz";
+      sha256 = "1ymcd443sk448wgyvqsw79nqznm72kq0gdl4s0mfwbwg2gd696x6";
+      name = "kmime-22.08.0.tar.xz";
     };
   };
   kmines = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kmines-22.04.3.tar.xz";
-      sha256 = "1w6bqlzhbm3vc09jyxfg8vgn0a2nknfz1shbsfamc36jsy2sr758";
-      name = "kmines-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kmines-22.08.0.tar.xz";
+      sha256 = "190cmbkp00mzdsxnhgpb0pw5p2qcccn8k6lqf3ia81h5vhmbs9j6";
+      name = "kmines-22.08.0.tar.xz";
     };
   };
   kmix = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kmix-22.04.3.tar.xz";
-      sha256 = "0zc96l9mnn763pw54ki715sw3wm4z6rjdz2zzsjc6l5iwcqzwqq8";
-      name = "kmix-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kmix-22.08.0.tar.xz";
+      sha256 = "0rqb647w60r0m1l1c9ag50rh1bl026apf6k8y7vqhvwfssmj9a25";
+      name = "kmix-22.08.0.tar.xz";
     };
   };
   kmousetool = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kmousetool-22.04.3.tar.xz";
-      sha256 = "13pvdhhf3fdkaiyjp0ijqm5qdffabyw7qq2051l1nqv6i7w6lgwx";
-      name = "kmousetool-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kmousetool-22.08.0.tar.xz";
+      sha256 = "1icrya0zicj06amb0gr26z2m4sq9vqvkxhpi0j4m7l0xj72k68vf";
+      name = "kmousetool-22.08.0.tar.xz";
     };
   };
   kmouth = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kmouth-22.04.3.tar.xz";
-      sha256 = "0lzaw7qqvpqzfz4nb2lk8l06c4yxacfg5982yk33g5q0j7r19bpy";
-      name = "kmouth-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kmouth-22.08.0.tar.xz";
+      sha256 = "0ia4i07gdgc2sa7s550xwj4ba2cw8kl4mfb1s65sy2g39s7c6m1d";
+      name = "kmouth-22.08.0.tar.xz";
     };
   };
   kmplot = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kmplot-22.04.3.tar.xz";
-      sha256 = "0k8n3jjj30hzcp3kmi1ygi36bv3zkgnwrv5xbxf40k62x3v32rdq";
-      name = "kmplot-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kmplot-22.08.0.tar.xz";
+      sha256 = "1i7pxxzjykwcqi2fgyfddimvrfpan6wyrwv109va8nhah23h53lp";
+      name = "kmplot-22.08.0.tar.xz";
     };
   };
   knavalbattle = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/knavalbattle-22.04.3.tar.xz";
-      sha256 = "0i7hf58b3gylld6d7q2aq5w6dksa32z5y1dcaj8nm1lpgcndmj0s";
-      name = "knavalbattle-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/knavalbattle-22.08.0.tar.xz";
+      sha256 = "1vnjl8zcq5fqd37gvy0l4623r5lzfjbdz90n2byxs41jypq2nvl7";
+      name = "knavalbattle-22.08.0.tar.xz";
     };
   };
   knetwalk = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/knetwalk-22.04.3.tar.xz";
-      sha256 = "0w1bpx04yn7xsyf4h8ymw887ir9ifbwxynqllh8xn4chwd21ipgp";
-      name = "knetwalk-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/knetwalk-22.08.0.tar.xz";
+      sha256 = "1ywrjp1ffagyyqzwliqpansnw11vvaa0w7k7idqb923p2pqd23ah";
+      name = "knetwalk-22.08.0.tar.xz";
     };
   };
   knights = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/knights-22.04.3.tar.xz";
-      sha256 = "1hi19f7z64wz9izpnvfwn78kd9xkaisfyw2ydpchrsnwcdppvwfc";
-      name = "knights-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/knights-22.08.0.tar.xz";
+      sha256 = "16fz6l9dpsd3w7g3pxam2w2d3xlnz0ldqn4ss526ml7ndn4p3lqw";
+      name = "knights-22.08.0.tar.xz";
     };
   };
   knotes = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/knotes-22.04.3.tar.xz";
-      sha256 = "1bbrcr2s5am7gq3im5s9kk63nrsgz0kfkm3qzhasafnz06zhf1vf";
-      name = "knotes-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/knotes-22.08.0.tar.xz";
+      sha256 = "12y0r2i62w9233xp2alcgdi39yw63sgrvziv1asrfrw106w5s0n6";
+      name = "knotes-22.08.0.tar.xz";
     };
   };
   kolf = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kolf-22.04.3.tar.xz";
-      sha256 = "0mmmj9rxrbpf9clj49zgflrlic8qafzw2r2by5knhsn15mq59bd3";
-      name = "kolf-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kolf-22.08.0.tar.xz";
+      sha256 = "00xki17sninfn0mcfz9i6vijbwb31hj8zrisgr4c46vqpv3mplqx";
+      name = "kolf-22.08.0.tar.xz";
     };
   };
   kollision = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kollision-22.04.3.tar.xz";
-      sha256 = "0ra83qmvzd4n6d7df2i8bh81y70lxa48i115x9h9ik52b2a48mxf";
-      name = "kollision-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kollision-22.08.0.tar.xz";
+      sha256 = "1x6xxdan276v3d6nkdi4b0i3g05a16jy0hfj5631q4v25w4pyw1y";
+      name = "kollision-22.08.0.tar.xz";
     };
   };
   kolourpaint = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kolourpaint-22.04.3.tar.xz";
-      sha256 = "0zbmqs09nnfpf2ayb0kg993d5srkkvidfjrijgadn9kjip9z1ifh";
-      name = "kolourpaint-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kolourpaint-22.08.0.tar.xz";
+      sha256 = "13ja5z17via16gwzxlcm5v1f1iy51lziazkj7jwpj4pm2abbizvv";
+      name = "kolourpaint-22.08.0.tar.xz";
     };
   };
   kompare = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kompare-22.04.3.tar.xz";
-      sha256 = "14kd9v8srz5m3ayr32vfmq9b1biggfzzs45nm3n1ddhgqmlg4z0a";
-      name = "kompare-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kompare-22.08.0.tar.xz";
+      sha256 = "14sxxjpg3h021vkr5d5qrx7xrn4gfnjrljy9pkm1s31mycks8fn9";
+      name = "kompare-22.08.0.tar.xz";
     };
   };
   konqueror = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/konqueror-22.04.3.tar.xz";
-      sha256 = "1bixiqdkm4qfgv1xi8aibd8gn48y6z3dyz5kqk1bbmg2bkhs0jm6";
-      name = "konqueror-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/konqueror-22.08.0.tar.xz";
+      sha256 = "0vk23w07823dzr7nv8hzj6m1hlsyhzdf434ylml79jdv0h1wy4sa";
+      name = "konqueror-22.08.0.tar.xz";
     };
   };
   konquest = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/konquest-22.04.3.tar.xz";
-      sha256 = "1kylv730plii7grzccaclg5lkmgwhdgh2ya7h7lpnb8zaapy3kbr";
-      name = "konquest-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/konquest-22.08.0.tar.xz";
+      sha256 = "1pjsd3cjfgjyirfvjm7l38785qhbrd47j3c7785drf1r8nvim8qa";
+      name = "konquest-22.08.0.tar.xz";
     };
   };
   konsole = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/konsole-22.04.3.tar.xz";
-      sha256 = "19yrhjjbwq7kaip05ig8raqnh87k5dg57jck2zrsdrhq2f4nb3ql";
-      name = "konsole-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/konsole-22.08.0.tar.xz";
+      sha256 = "1mji6nfq11jb5zmnwavadjxm8awgns13dr1gfakaxzyvczjmrk5v";
+      name = "konsole-22.08.0.tar.xz";
     };
   };
   kontact = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kontact-22.04.3.tar.xz";
-      sha256 = "1izv4whvl26ncbsf948kxr5kql5sfdajl4nk7xcp27kwclpfgvkq";
-      name = "kontact-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kontact-22.08.0.tar.xz";
+      sha256 = "0k29kln9fgchqf0z3cn11jcwpnfc3k8m346kb1pvl3m62l3graqw";
+      name = "kontact-22.08.0.tar.xz";
     };
   };
   kontactinterface = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kontactinterface-22.04.3.tar.xz";
-      sha256 = "0npaxlrvgpg2p8wdaqs03k2gyppbid81k64q6cawin6wrn6zzc9m";
-      name = "kontactinterface-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kontactinterface-22.08.0.tar.xz";
+      sha256 = "1j49s4jpddvvx6qfq07s9ajz858vzihs580kyhpjn1fdjgdcbsl3";
+      name = "kontactinterface-22.08.0.tar.xz";
     };
   };
   kontrast = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kontrast-22.04.3.tar.xz";
-      sha256 = "0q1fgqzzzf5jmj0vhvmskj2ypjy4kr9qjg9dq1inwdmh367lx7sc";
-      name = "kontrast-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kontrast-22.08.0.tar.xz";
+      sha256 = "076rs9wmk7km9jv7wvg0ryxpbl8kvmj90x1r8c3mirf37ba9vja6";
+      name = "kontrast-22.08.0.tar.xz";
     };
   };
   konversation = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/konversation-22.04.3.tar.xz";
-      sha256 = "08b4vnm66hbbnvkkh1p0a82pd2aj4zy5a8indfv3fzczsfpx6gp0";
-      name = "konversation-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/konversation-22.08.0.tar.xz";
+      sha256 = "10pddgmvx4npasyhry35n5q81izhfzyayc3f1ajkmcqgw51all0k";
+      name = "konversation-22.08.0.tar.xz";
     };
   };
   kopeninghours = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kopeninghours-22.04.3.tar.xz";
-      sha256 = "1h44x335gmaq940d6i9pgpgviixykp5fbv7pw06ahaiq7pylznkz";
-      name = "kopeninghours-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kopeninghours-22.08.0.tar.xz";
+      sha256 = "1fz2yzdp8i9f1j6faj7gxqv56ika559sr3hh1r2c0rfqcwdwznj8";
+      name = "kopeninghours-22.08.0.tar.xz";
     };
   };
   kopete = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kopete-22.04.3.tar.xz";
-      sha256 = "0fc9m2xgsjmsypqllqb3cp1y2m28dqh48r1qg2xgkfyqa70dnvp9";
-      name = "kopete-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kopete-22.08.0.tar.xz";
+      sha256 = "1pw65b7cfmzvcrpya74j64slk4r2am1ry0dp1c749llqmjdjknil";
+      name = "kopete-22.08.0.tar.xz";
     };
   };
   korganizer = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/korganizer-22.04.3.tar.xz";
-      sha256 = "0ypscdr0la4pdxz491mryjmg535d0g7c4r62y0l7an5g1ribrjq9";
-      name = "korganizer-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/korganizer-22.08.0.tar.xz";
+      sha256 = "0zzl4ji265353gihl1z5y7pfprs8gbdy82s7jhfkqbyivlac7hbf";
+      name = "korganizer-22.08.0.tar.xz";
     };
   };
   kosmindoormap = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kosmindoormap-22.04.3.tar.xz";
-      sha256 = "0xahj5zwpjlnx1makn2d27sxkl04zry1zi2gjqp9dma2kh43pd1s";
-      name = "kosmindoormap-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kosmindoormap-22.08.0.tar.xz";
+      sha256 = "15i4hmaw68cmv6s4bbvbn954q8v9bz2hb6ir8nbqxplqpgaawhkf";
+      name = "kosmindoormap-22.08.0.tar.xz";
     };
   };
   kpat = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kpat-22.04.3.tar.xz";
-      sha256 = "13blzclcl51ypp2szayyjg3lsn2hqpqvisqb0hlizy49ca7f6lz3";
-      name = "kpat-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kpat-22.08.0.tar.xz";
+      sha256 = "1rd98d83xwmqkrr58vp0zn36s9l37ymwkaswzjwy5i9rfdlzi8b6";
+      name = "kpat-22.08.0.tar.xz";
     };
   };
   kpimtextedit = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kpimtextedit-22.04.3.tar.xz";
-      sha256 = "1gb0n8nrx673ya3mgkjs6khjlz7472a932lgpy5pwir48mc57g1d";
-      name = "kpimtextedit-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kpimtextedit-22.08.0.tar.xz";
+      sha256 = "0zh93bf7g2afd379c81cwg3n6f0mvj9vzhgf82l4yfnl83m1b393";
+      name = "kpimtextedit-22.08.0.tar.xz";
     };
   };
   kpkpass = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kpkpass-22.04.3.tar.xz";
-      sha256 = "05jka6yi3d75hrx6yjrbqs75y5c9d999vns054zvv48hnmyjbsq3";
-      name = "kpkpass-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kpkpass-22.08.0.tar.xz";
+      sha256 = "112yqpdxvmcrrvbs38fy05685a54wpamgsjpn5c3a5hy35m01a3h";
+      name = "kpkpass-22.08.0.tar.xz";
     };
   };
   kpmcore = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kpmcore-22.04.3.tar.xz";
-      sha256 = "04qslli4vnbnl329zynbinlwaigxr9xpswra5n0v710p92as0qif";
-      name = "kpmcore-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kpmcore-22.08.0.tar.xz";
+      sha256 = "0vig2wszlmjqqak56zybx7h06mcixsjh90cwgdj3g27nln2b9kas";
+      name = "kpmcore-22.08.0.tar.xz";
     };
   };
   kpublictransport = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kpublictransport-22.04.3.tar.xz";
-      sha256 = "05s8mpqn74vz1daim3qdyfg8n7b7n8f18hzcybiim4zxcy2k71rz";
-      name = "kpublictransport-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kpublictransport-22.08.0.tar.xz";
+      sha256 = "11khg73lcwfs346laqvia3g6z6zrwa8vn1a5h51k3x5vwpm0cbr4";
+      name = "kpublictransport-22.08.0.tar.xz";
     };
   };
   kqtquickcharts = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kqtquickcharts-22.04.3.tar.xz";
-      sha256 = "0bm7rdysvlfnfnvy87ii3kxl238q83vw0ia58zsnwjmkxmlgf6mp";
-      name = "kqtquickcharts-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kqtquickcharts-22.08.0.tar.xz";
+      sha256 = "0har9xd0s22nh685zmr9vvjyr3ddwi19hy30jd43x504f8304v5f";
+      name = "kqtquickcharts-22.08.0.tar.xz";
     };
   };
   krdc = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/krdc-22.04.3.tar.xz";
-      sha256 = "0bs8q3na924lnmra5608jwnn0dqczvh0f72nn43673ib3m1mddlr";
-      name = "krdc-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/krdc-22.08.0.tar.xz";
+      sha256 = "0rsw54gsqr60y67ja5rnhf5cy9scvq8gq85ddv6rw5yz92mzxwwc";
+      name = "krdc-22.08.0.tar.xz";
     };
   };
   kreversi = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kreversi-22.04.3.tar.xz";
-      sha256 = "0gyj0a6hj6jps5z97wdw0nwp0mvnib6v062bcy4dp3c14lhl9r4p";
-      name = "kreversi-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kreversi-22.08.0.tar.xz";
+      sha256 = "1vdq7959v9iccvwd007qh68hrq1qljda9phlzv2s9qhm8x4b29c0";
+      name = "kreversi-22.08.0.tar.xz";
     };
   };
   krfb = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/krfb-22.04.3.tar.xz";
-      sha256 = "09h05al7ivf9pzf2p6mnja1124746fawmr3vdk6rggjjw0p0wgn1";
-      name = "krfb-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/krfb-22.08.0.tar.xz";
+      sha256 = "012bjqkf96zq1lnga1xk5vqzl0hj4a3m4kqnvz5jwyx0b4apb8yy";
+      name = "krfb-22.08.0.tar.xz";
     };
   };
   kross-interpreters = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kross-interpreters-22.04.3.tar.xz";
-      sha256 = "1yw6642q5fnql6p9dajjv2130xl9ck2fh8gnqfq0dr8jb1v29nym";
-      name = "kross-interpreters-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kross-interpreters-22.08.0.tar.xz";
+      sha256 = "1f616zzdgi4iqidj85sq468idchhad9f7db8jxx7wly48pwfzmlh";
+      name = "kross-interpreters-22.08.0.tar.xz";
     };
   };
   kruler = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kruler-22.04.3.tar.xz";
-      sha256 = "0yswzy67wcmay10sg00fzlkc8k9s7vdqidf8lh9h46x81z88bia3";
-      name = "kruler-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kruler-22.08.0.tar.xz";
+      sha256 = "0686129fnyjhkg5kj39b9dqwxkg3988hcsvp9ir5mxxschinh2vq";
+      name = "kruler-22.08.0.tar.xz";
+    };
+  };
+  ksanecore = {
+    version = "22.08.0";
+    src = fetchurl {
+      url = "${mirror}/stable/release-service/22.08.0/src/ksanecore-22.08.0.tar.xz";
+      sha256 = "17r0yxji190vyzc1bilm9563igsjrdjm874p7ql13z4nfdzf0jkz";
+      name = "ksanecore-22.08.0.tar.xz";
     };
   };
   kshisen = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kshisen-22.04.3.tar.xz";
-      sha256 = "004qr0kmw0c6ahif1mf2f88a849ws3kap7p2ksvljmyyl38x2sbs";
-      name = "kshisen-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kshisen-22.08.0.tar.xz";
+      sha256 = "19jv90vj1z0rwjiqc0zhqlmypzx7wi5g507rgihvx7c6agfdq7mx";
+      name = "kshisen-22.08.0.tar.xz";
     };
   };
   ksirk = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/ksirk-22.04.3.tar.xz";
-      sha256 = "0c1ls3i2jqcrmdy3zhb25ml9lhdy4gjdcvv4j5z8x5wig265qbwx";
-      name = "ksirk-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/ksirk-22.08.0.tar.xz";
+      sha256 = "0pdz09w206lrb0v0i2i4glvq9sly20asxcijkz6sp9xj8jvh0zp1";
+      name = "ksirk-22.08.0.tar.xz";
     };
   };
   ksmtp = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/ksmtp-22.04.3.tar.xz";
-      sha256 = "1l0w7yxmmvkj2wbv49yf73b2ca7k0yxrishkdqgm3q5crahg8l4z";
-      name = "ksmtp-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/ksmtp-22.08.0.tar.xz";
+      sha256 = "0dsibgmhpbxmn4307yqqw5vbasip66pxp846gr9ixn09r9p2b29z";
+      name = "ksmtp-22.08.0.tar.xz";
     };
   };
   ksnakeduel = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/ksnakeduel-22.04.3.tar.xz";
-      sha256 = "0hi812hsjnyp1ds3wwv2wr58az6m2zsq97nywsncc0d3b5cxzsza";
-      name = "ksnakeduel-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/ksnakeduel-22.08.0.tar.xz";
+      sha256 = "1as0xrj0drdyh2ys57m2qwsrw63c6ml44013lwhnr2mcc310qpqv";
+      name = "ksnakeduel-22.08.0.tar.xz";
     };
   };
   kspaceduel = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kspaceduel-22.04.3.tar.xz";
-      sha256 = "1yb7y1f5rcw4jacpf9vpzbragm2ywwb3mkjhq67x7x99q6r9iz55";
-      name = "kspaceduel-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kspaceduel-22.08.0.tar.xz";
+      sha256 = "1bfskv91szml7wx6d3gzgaa0da5nqrasfgd3si869xx16fjx02wz";
+      name = "kspaceduel-22.08.0.tar.xz";
     };
   };
   ksquares = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/ksquares-22.04.3.tar.xz";
-      sha256 = "05cz0d83570awnh0faam3y5fxzafzkxaj3wijka1vcbigxk350c5";
-      name = "ksquares-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/ksquares-22.08.0.tar.xz";
+      sha256 = "15hc1lly1v6a60sd7yiqp0jprfz95mhf6hfmn2i5rqfq1cs5fm7s";
+      name = "ksquares-22.08.0.tar.xz";
     };
   };
   ksudoku = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/ksudoku-22.04.3.tar.xz";
-      sha256 = "116dgc9hh6fq6x0w4rd4kjd2qy93hq6bmxwk5jmm21lqwrszr6hw";
-      name = "ksudoku-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/ksudoku-22.08.0.tar.xz";
+      sha256 = "0vkvrvk1bi4rmygfswg1l2lxy7mywrba34nsq6dapraf1ak9nflh";
+      name = "ksudoku-22.08.0.tar.xz";
     };
   };
   ksystemlog = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/ksystemlog-22.04.3.tar.xz";
-      sha256 = "0x9j3m0kndbaxldsk2rh8zawz0nqqdpn1xf36m4zzymm3b034glv";
-      name = "ksystemlog-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/ksystemlog-22.08.0.tar.xz";
+      sha256 = "00qvsjh4awrp0c9kcy0byz4mkfkb7bs2dd5d9izhn8dd8r80i22r";
+      name = "ksystemlog-22.08.0.tar.xz";
     };
   };
   kteatime = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kteatime-22.04.3.tar.xz";
-      sha256 = "0h289x2jbfn6jm14b8pqxqiwr4wqdpkk5yf1cx65nh7nzc3lg6pc";
-      name = "kteatime-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kteatime-22.08.0.tar.xz";
+      sha256 = "0wxh6ywzkm5w43h0h96ydvk168mjb0887qi0yxnflwdqpf8r4abj";
+      name = "kteatime-22.08.0.tar.xz";
     };
   };
   ktimer = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/ktimer-22.04.3.tar.xz";
-      sha256 = "1mvgyfwwcm6ylg9bj4jw6cbjgx6yczxzv78n2c624aa0fmy7l5dz";
-      name = "ktimer-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/ktimer-22.08.0.tar.xz";
+      sha256 = "1da2h4ayfiql23vsfnc0gx149hlivikfzb9fm6vac694dm3fsi2s";
+      name = "ktimer-22.08.0.tar.xz";
     };
   };
   ktnef = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/ktnef-22.04.3.tar.xz";
-      sha256 = "0nvvaakjhciqdn0v1697d559p0py5v41iyd0ix2z8sqgw7lb7nkh";
-      name = "ktnef-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/ktnef-22.08.0.tar.xz";
+      sha256 = "04smqz0chlx9m66pa6jdbzvp0mb1kdxpl5bcp2njk5dkx7h8dflk";
+      name = "ktnef-22.08.0.tar.xz";
     };
   };
   ktorrent = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/ktorrent-22.04.3.tar.xz";
-      sha256 = "1h95hf4ki2xi2c9bzdg18p6d1757gzqknf6gn1ls6lwqy6p0pr4h";
-      name = "ktorrent-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/ktorrent-22.08.0.tar.xz";
+      sha256 = "197cpqj4vwsn1wc2arprf6zpag7g36krnkml0xvhhmb6xpllg0rx";
+      name = "ktorrent-22.08.0.tar.xz";
     };
   };
   ktouch = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/ktouch-22.04.3.tar.xz";
-      sha256 = "01kzn5nvsqc1p81v0qx2h67v0kiyygjsciyi4x60fkkxgzabsrxi";
-      name = "ktouch-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/ktouch-22.08.0.tar.xz";
+      sha256 = "158p2z5kcxlg3mrw2nc6qx5qbcjc1rr34yhnmc37gay0yvcds2r9";
+      name = "ktouch-22.08.0.tar.xz";
     };
   };
   ktp-accounts-kcm = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/ktp-accounts-kcm-22.04.3.tar.xz";
-      sha256 = "1lrmpsqnsg7zr7s8p0hv9lnm60rrckkd4z028aisgmwy9s3zlc50";
-      name = "ktp-accounts-kcm-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/ktp-accounts-kcm-22.08.0.tar.xz";
+      sha256 = "0il64ys0dfr0kzj5as7vzggcf702h4545icfip5q8ik3dpsa47w7";
+      name = "ktp-accounts-kcm-22.08.0.tar.xz";
     };
   };
   ktp-approver = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/ktp-approver-22.04.3.tar.xz";
-      sha256 = "0cyk447dlwrmn8diahlmqhr4c1y62ilm4x2nk606wdh8n840rqnp";
-      name = "ktp-approver-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/ktp-approver-22.08.0.tar.xz";
+      sha256 = "1y1g6q41yh6kizqmz2ka7n755h8zz44icq4dy9hy19263hnqmhj3";
+      name = "ktp-approver-22.08.0.tar.xz";
     };
   };
   ktp-auth-handler = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/ktp-auth-handler-22.04.3.tar.xz";
-      sha256 = "1hnjz4lzhav4w2wlc097pciy725xbagvx58dwnp9j6c9a0g03bmb";
-      name = "ktp-auth-handler-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/ktp-auth-handler-22.08.0.tar.xz";
+      sha256 = "1iwclkvvgh211jdmxsivi4k1g1ip20kxd34lx33llgbyjsdkqjrd";
+      name = "ktp-auth-handler-22.08.0.tar.xz";
     };
   };
   ktp-call-ui = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/ktp-call-ui-22.04.3.tar.xz";
-      sha256 = "1kggh9jsi5s9dqs4jyzd31ka4g0fdlfxag9dj7pgl305pnx15mgk";
-      name = "ktp-call-ui-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/ktp-call-ui-22.08.0.tar.xz";
+      sha256 = "057d6hk9ci683hd9gf8lzjvq4mqsh7rslgi6c3cp49pfcpkb1y30";
+      name = "ktp-call-ui-22.08.0.tar.xz";
     };
   };
   ktp-common-internals = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/ktp-common-internals-22.04.3.tar.xz";
-      sha256 = "06ndj8n9c23hi0k0lrii7jam8ilxmjr89vcamixc0smfxrnrxmsp";
-      name = "ktp-common-internals-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/ktp-common-internals-22.08.0.tar.xz";
+      sha256 = "1a2ryscpgn45l9wivc4zzwqflvv2q6d1qj7hqndbk9l2wiinvl49";
+      name = "ktp-common-internals-22.08.0.tar.xz";
     };
   };
   ktp-contact-list = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/ktp-contact-list-22.04.3.tar.xz";
-      sha256 = "00qph13c801sk8rcmsx44dw72a6rdkgjq2h22nkrramcw8j8sap6";
-      name = "ktp-contact-list-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/ktp-contact-list-22.08.0.tar.xz";
+      sha256 = "0is8b7yh5s0521ribfc9jj3jbax00625kaii67gjp674ss1a4ngc";
+      name = "ktp-contact-list-22.08.0.tar.xz";
     };
   };
   ktp-contact-runner = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/ktp-contact-runner-22.04.3.tar.xz";
-      sha256 = "0wwwdd36j26jd9w7hw66kcn41bp9xyivh8dbsfab06lzms3zgbd8";
-      name = "ktp-contact-runner-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/ktp-contact-runner-22.08.0.tar.xz";
+      sha256 = "1fw2z131dpscbr97nr8znbsv3d7rf25g63l4afybpjhxqh6cawp5";
+      name = "ktp-contact-runner-22.08.0.tar.xz";
     };
   };
   ktp-desktop-applets = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/ktp-desktop-applets-22.04.3.tar.xz";
-      sha256 = "03k27jxg2cdzw5xdypwhl11pqj1qz69cvzg9lwnryf0ybb3i29dj";
-      name = "ktp-desktop-applets-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/ktp-desktop-applets-22.08.0.tar.xz";
+      sha256 = "0pqjrx9vzf2bdbj8iav89bppdx6fnczpjg3h9h0cpsazwb9jbp9s";
+      name = "ktp-desktop-applets-22.08.0.tar.xz";
     };
   };
   ktp-filetransfer-handler = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/ktp-filetransfer-handler-22.04.3.tar.xz";
-      sha256 = "0m5831r3wpphjlsnxqdyjx6ll8yk4lyf4qxyqpbsqb7d0z0dd6a7";
-      name = "ktp-filetransfer-handler-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/ktp-filetransfer-handler-22.08.0.tar.xz";
+      sha256 = "008pknj0fb9scb6anbfc7yr9xy1g8kb8bpixv0vq6pnli39n9915";
+      name = "ktp-filetransfer-handler-22.08.0.tar.xz";
     };
   };
   ktp-kded-module = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/ktp-kded-module-22.04.3.tar.xz";
-      sha256 = "09mainmyiphf9j139b4v0fx422azimwpjk7v5yc9sxq78lnq10ig";
-      name = "ktp-kded-module-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/ktp-kded-module-22.08.0.tar.xz";
+      sha256 = "0mkwcvs1ps29hhksxz4kwlkxmnrmql2934rf63d6q4s39a32l6ab";
+      name = "ktp-kded-module-22.08.0.tar.xz";
     };
   };
   ktp-send-file = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/ktp-send-file-22.04.3.tar.xz";
-      sha256 = "1ak50infh64q7acb7lfdgccfbpalx59svsnc31ar5v1yhdykmkni";
-      name = "ktp-send-file-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/ktp-send-file-22.08.0.tar.xz";
+      sha256 = "1kw53mvihjch29lf7dcdk31h55qh6zl3xdrl1a8v8xkyypi701jn";
+      name = "ktp-send-file-22.08.0.tar.xz";
     };
   };
   ktp-text-ui = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/ktp-text-ui-22.04.3.tar.xz";
-      sha256 = "0p5bjsv6cksv8h7c9rajlpjp5mx3x4n5lj9ha93fl2q0s2i7cqr7";
-      name = "ktp-text-ui-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/ktp-text-ui-22.08.0.tar.xz";
+      sha256 = "01aqp00gcm696bbd4gzgj3nf0zxvjiv95k1gav5n25z64ncxbhld";
+      name = "ktp-text-ui-22.08.0.tar.xz";
     };
   };
   ktuberling = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/ktuberling-22.04.3.tar.xz";
-      sha256 = "19kyk7r7lkzwcvhhn1jjgrcdkq8gfmzgyrvvcbm4qkx7jd27v1ia";
-      name = "ktuberling-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/ktuberling-22.08.0.tar.xz";
+      sha256 = "07164nd4xd4nzb8blxxcp6706azf0g99h4ypyq4lyjl5iplyw7cz";
+      name = "ktuberling-22.08.0.tar.xz";
     };
   };
   kturtle = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kturtle-22.04.3.tar.xz";
-      sha256 = "09a928zizpsnjgcdaz4737whbdqn79ajdczscqvi2m624hb626hv";
-      name = "kturtle-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kturtle-22.08.0.tar.xz";
+      sha256 = "0h9si8dq9wxrl827xp487brxfh8py1h45dijlv4r7mm0skz88hyc";
+      name = "kturtle-22.08.0.tar.xz";
     };
   };
   kubrick = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kubrick-22.04.3.tar.xz";
-      sha256 = "09hxrigckvpxw1ipzlhq5fb5hpzrb5h65b55m6di3nj6ys2x50v9";
-      name = "kubrick-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kubrick-22.08.0.tar.xz";
+      sha256 = "01gp74p65hcrg21084zbk08yihjwszfqp85z1j738djq89mam5fr";
+      name = "kubrick-22.08.0.tar.xz";
     };
   };
   kwalletmanager = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kwalletmanager-22.04.3.tar.xz";
-      sha256 = "0f1777dyzjsnh2xspnak236fg9wrxp061psdzc6n5p7c7v69h50b";
-      name = "kwalletmanager-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kwalletmanager-22.08.0.tar.xz";
+      sha256 = "175w8blvl70nx7708ggkhyw7v9vp4nc2vgfl2gjd1g5hd0rb1zfn";
+      name = "kwalletmanager-22.08.0.tar.xz";
     };
   };
   kwave = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kwave-22.04.3.tar.xz";
-      sha256 = "0j6ck44lkfcnaa0rymv2aqvdcy0zbybbklm1s6mvbgdpfsh0rhkm";
-      name = "kwave-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kwave-22.08.0.tar.xz";
+      sha256 = "0rn6ikbfl6fcxrb49ch8pcxrfj5wq9i17iabshc7r2179srwiwag";
+      name = "kwave-22.08.0.tar.xz";
     };
   };
   kwordquiz = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/kwordquiz-22.04.3.tar.xz";
-      sha256 = "1v2vwii0l51rimcnspq0aykczpndkf410pk9f3n4xnsd4cl2g5ah";
-      name = "kwordquiz-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/kwordquiz-22.08.0.tar.xz";
+      sha256 = "1hb4zvys2pk7jba3r5gyk9az3h6f2l0ggpbdvm5i01krkjmmrr6q";
+      name = "kwordquiz-22.08.0.tar.xz";
     };
   };
   libgravatar = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/libgravatar-22.04.3.tar.xz";
-      sha256 = "1zik4y1micgqyz2y6cj5w5sjccm69d49svl72bdjcj5n3r6xl9iq";
-      name = "libgravatar-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/libgravatar-22.08.0.tar.xz";
+      sha256 = "1q4nmr4iz0jgw9fq3xnz5fw1wvslx538x6ds1k5ddavhwjz8j0zx";
+      name = "libgravatar-22.08.0.tar.xz";
     };
   };
   libkcddb = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/libkcddb-22.04.3.tar.xz";
-      sha256 = "1js5r8hxqabnygmavfjvjbfy5c7978bmwm2rqlgsfyn17fkmf2y8";
-      name = "libkcddb-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/libkcddb-22.08.0.tar.xz";
+      sha256 = "0rgw1c9ygpdas7ihwggi94kqdkap37lanw207dcsny896gy9c4wy";
+      name = "libkcddb-22.08.0.tar.xz";
     };
   };
   libkcompactdisc = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/libkcompactdisc-22.04.3.tar.xz";
-      sha256 = "0fv9dbx74xs42iiw67bvjpxga0d126q2nfs8n4hiv3z2xda9n4ic";
-      name = "libkcompactdisc-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/libkcompactdisc-22.08.0.tar.xz";
+      sha256 = "0f6zij81d4j1hfidpbrllkdv4g3mckv6s3ngnsr3fblypaicp60j";
+      name = "libkcompactdisc-22.08.0.tar.xz";
     };
   };
   libkdcraw = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/libkdcraw-22.04.3.tar.xz";
-      sha256 = "1694g9v5wvylkcxp15xca380zg231zvxv5q3wxy72p3vd96ff15x";
-      name = "libkdcraw-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/libkdcraw-22.08.0.tar.xz";
+      sha256 = "1kxn0zfayi8yimw7bcq35fkf0rsar5zd8372ralg8396xwxh9b9a";
+      name = "libkdcraw-22.08.0.tar.xz";
     };
   };
   libkdegames = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/libkdegames-22.04.3.tar.xz";
-      sha256 = "0igq87anam9x2mclb0lkvwhrxk62y1f4xl14a4dhd97mqsc5pbzn";
-      name = "libkdegames-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/libkdegames-22.08.0.tar.xz";
+      sha256 = "107dp3sq020i1mlbf8w6w1y49ixqx7ggf8ryn7j51pmqyqyq61db";
+      name = "libkdegames-22.08.0.tar.xz";
     };
   };
   libkdepim = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/libkdepim-22.04.3.tar.xz";
-      sha256 = "1r6hbj3rgma1q1fxmi982widvnq1dajslhwmd21aknnnryspfx7s";
-      name = "libkdepim-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/libkdepim-22.08.0.tar.xz";
+      sha256 = "0jrb8m6d17i2ccamcxzaj08c0af4ng8z18430116avsldxywz7ck";
+      name = "libkdepim-22.08.0.tar.xz";
     };
   };
   libkeduvocdocument = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/libkeduvocdocument-22.04.3.tar.xz";
-      sha256 = "0cv0gphcmj68f5gn3ffxsvrfc4zng1kxksdqhjbi334kbjabb902";
-      name = "libkeduvocdocument-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/libkeduvocdocument-22.08.0.tar.xz";
+      sha256 = "1ic8agzkz832dgs494f2411r99qbppkikdhkwiji1sjbw0v62gdj";
+      name = "libkeduvocdocument-22.08.0.tar.xz";
     };
   };
   libkexiv2 = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/libkexiv2-22.04.3.tar.xz";
-      sha256 = "0p43z69yh5jk8m1hn3xynjpgzxpkc89h0dafj5964qx4xp4vxl19";
-      name = "libkexiv2-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/libkexiv2-22.08.0.tar.xz";
+      sha256 = "0ak2p7z95fffxlj7py74cy2qjbwqfjmv81mw0ardbps3ndcsfkgr";
+      name = "libkexiv2-22.08.0.tar.xz";
     };
   };
   libkgapi = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/libkgapi-22.04.3.tar.xz";
-      sha256 = "0m47wqr2m147csypzm38i29msm1mcnn6mx3l0nwfhwsmycf6lsr7";
-      name = "libkgapi-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/libkgapi-22.08.0.tar.xz";
+      sha256 = "0fhrw80d1z1vj7vp6f9d9hncglww0s9jik16z5iqbgdmffjnx0zd";
+      name = "libkgapi-22.08.0.tar.xz";
     };
   };
   libkipi = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/libkipi-22.04.3.tar.xz";
-      sha256 = "0x87d0b7v9x48zaaprsi7j2sprbypjscxy708r5xyq3b0cai527h";
-      name = "libkipi-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/libkipi-22.08.0.tar.xz";
+      sha256 = "0rdahb2cl7wdv2mdaanlnydp15dgi0sxfhmrjymlnmpgw15w2dh0";
+      name = "libkipi-22.08.0.tar.xz";
     };
   };
   libkleo = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/libkleo-22.04.3.tar.xz";
-      sha256 = "0nk6bi2z4s0rf0qim00xcmvxyzwax4bjn1f4f6iyw5qdfkc6yvnp";
-      name = "libkleo-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/libkleo-22.08.0.tar.xz";
+      sha256 = "1f356dhks3ayxrz28sav68hf5d8xrn64ybqpfmw7zsqy0c7hrwxi";
+      name = "libkleo-22.08.0.tar.xz";
     };
   };
   libkmahjongg = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/libkmahjongg-22.04.3.tar.xz";
-      sha256 = "1y123bygi4iil8qglv2fx81qnlqpjpx3s4fmq8sffkilcz875nw8";
-      name = "libkmahjongg-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/libkmahjongg-22.08.0.tar.xz";
+      sha256 = "1raxwnh6b20k11hiv3mx87m3q3r24nv95dan2vb7yaynnj2f0qzh";
+      name = "libkmahjongg-22.08.0.tar.xz";
     };
   };
   libkomparediff2 = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/libkomparediff2-22.04.3.tar.xz";
-      sha256 = "1vaxbx7c6r7skh3452blxyrngfcsdyjmmvcg6j2wcsn04m01mw8k";
-      name = "libkomparediff2-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/libkomparediff2-22.08.0.tar.xz";
+      sha256 = "1s7d1c19hfdknfkh4nhbg2fspcvavhp4bfx5yki25r89v691r12x";
+      name = "libkomparediff2-22.08.0.tar.xz";
     };
   };
   libksane = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/libksane-22.04.3.tar.xz";
-      sha256 = "0h3761h2b4lm3kg9if4yq3fsagq2v67asp7jvhsv487fqybvjm33";
-      name = "libksane-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/libksane-22.08.0.tar.xz";
+      sha256 = "12v5hfx40x66h7lrxp0z0dgwgl9fi3z04gi9y7jjqkd64r2655ng";
+      name = "libksane-22.08.0.tar.xz";
     };
   };
   libksieve = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/libksieve-22.04.3.tar.xz";
-      sha256 = "0s5c49vgsqmbpyk1bhwjb04v6v6vb9xlcms8dvc6f3gyjdchk5lc";
-      name = "libksieve-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/libksieve-22.08.0.tar.xz";
+      sha256 = "1nrmcvrgrm5v2dra9vrcichfmiphdw9c3g7xn8f37q4085xah1kv";
+      name = "libksieve-22.08.0.tar.xz";
     };
   };
   libktorrent = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/libktorrent-22.04.3.tar.xz";
-      sha256 = "098ac7b5wa7v6svqv4rx1w44j18pr22qgr236fj94r2kpl2nq79q";
-      name = "libktorrent-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/libktorrent-22.08.0.tar.xz";
+      sha256 = "1zkd0bbl33718w11g3xx7043p662srqz5yjzlkmksilr8swxw56y";
+      name = "libktorrent-22.08.0.tar.xz";
     };
   };
   lokalize = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/lokalize-22.04.3.tar.xz";
-      sha256 = "1yx1rc21m66jnqbfbrpw7bdvppjbgk9hc97a62j3qm5qpphnd0rx";
-      name = "lokalize-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/lokalize-22.08.0.tar.xz";
+      sha256 = "0sp555i2i0z246hnd9rqcfkz8impadiiaw7f2iqyh64617gn409x";
+      name = "lokalize-22.08.0.tar.xz";
     };
   };
   lskat = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/lskat-22.04.3.tar.xz";
-      sha256 = "07pkrgn9pgwwcc903iqmdp49i26ijkkb795jbwyhdg3nqgck9ar9";
-      name = "lskat-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/lskat-22.08.0.tar.xz";
+      sha256 = "0mbixqg8z0qccwfggfkgrpm58ic8kj29y91c47k6g464m48flqps";
+      name = "lskat-22.08.0.tar.xz";
     };
   };
   mailcommon = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/mailcommon-22.04.3.tar.xz";
-      sha256 = "0vir2p7akihfzb86iwspz3k6j3psc6xxyak4x738dw3lhn22nfzb";
-      name = "mailcommon-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/mailcommon-22.08.0.tar.xz";
+      sha256 = "1baxhfcmrp5l5x77jq7bd4zc0f6wvc7swxw705cknz6gp0ldjzq9";
+      name = "mailcommon-22.08.0.tar.xz";
     };
   };
   mailimporter = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/mailimporter-22.04.3.tar.xz";
-      sha256 = "0hb4ba8vr7wrw8mcrc7hicl8f9r6ihsbwkxxr1qkzk0310yjmcbf";
-      name = "mailimporter-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/mailimporter-22.08.0.tar.xz";
+      sha256 = "0w7z4wy2ak69xm5d21ghfslagir08zsbbhg7760qpkcv5bkcqpz0";
+      name = "mailimporter-22.08.0.tar.xz";
     };
   };
   marble = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/marble-22.04.3.tar.xz";
-      sha256 = "0wgppsds6dfysz4ha4dp7w86krlw4klvykpnfwiqy6r32zrlx3a3";
-      name = "marble-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/marble-22.08.0.tar.xz";
+      sha256 = "0vmbzb8496z23hh33bg8v79hvhs06ywpbq3hd2n76kwd0xvqma02";
+      name = "marble-22.08.0.tar.xz";
     };
   };
   markdownpart = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/markdownpart-22.04.3.tar.xz";
-      sha256 = "192jrwcvmm7h97cd3jlf5y82ydsrb9r02qs8ir0bijx613qa22yn";
-      name = "markdownpart-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/markdownpart-22.08.0.tar.xz";
+      sha256 = "1c4p8cq605sh2ryvpp7yqbi0qfrc8aw6mbpkw2xsi20z89x33irw";
+      name = "markdownpart-22.08.0.tar.xz";
     };
   };
   mbox-importer = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/mbox-importer-22.04.3.tar.xz";
-      sha256 = "1h2kg8qkcv9y61w9ibls6wjfv6rjd6bckvahid43n8432m2g4fja";
-      name = "mbox-importer-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/mbox-importer-22.08.0.tar.xz";
+      sha256 = "16icnri9967mhzf6rc28qkx9kzc3cvjjr3sz9bs3wx9z8a9rxqx2";
+      name = "mbox-importer-22.08.0.tar.xz";
     };
   };
   messagelib = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/messagelib-22.04.3.tar.xz";
-      sha256 = "06vsba8r9sh94y59hmkh8nbg8xhib83sv80qnfw4g9fv5gfjppjh";
-      name = "messagelib-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/messagelib-22.08.0.tar.xz";
+      sha256 = "0xyrwqqinrzr7i9c64rnnahlkm88jjf85n7z20bzdvr1cq1y5b0l";
+      name = "messagelib-22.08.0.tar.xz";
     };
   };
   minuet = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/minuet-22.04.3.tar.xz";
-      sha256 = "07aammhxiaq8kjg52iiy3qhpc4p6h4kxfz26sln3az94byvhzp27";
-      name = "minuet-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/minuet-22.08.0.tar.xz";
+      sha256 = "1bxwbh6bwwcf5ffjqx7x2jz57jzdj19mj2hc89a0fa31914b4wwa";
+      name = "minuet-22.08.0.tar.xz";
     };
   };
   okular = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/okular-22.04.3.tar.xz";
-      sha256 = "03jpwgrhjgyx14g1h3lxhnyib88ck0qkqcxh4fpc398xwdr3amkw";
-      name = "okular-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/okular-22.08.0.tar.xz";
+      sha256 = "1dszyi6m37b3jdk6pxdahh33dqqyxqgrc603mkll7428z9f3ih3j";
+      name = "okular-22.08.0.tar.xz";
     };
   };
   palapeli = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/palapeli-22.04.3.tar.xz";
-      sha256 = "0bwi5y5mrf6h1vhyhs5sxwx8hdv0hkknpscpg5q54f6hw6cwf4qv";
-      name = "palapeli-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/palapeli-22.08.0.tar.xz";
+      sha256 = "1jcg6s2f26lshqnpnlb41hxhjns811drv2h5sqvmvd463s131mcv";
+      name = "palapeli-22.08.0.tar.xz";
     };
   };
   parley = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/parley-22.04.3.tar.xz";
-      sha256 = "1ks8p5px8ii5v1invxz24vqb0b0qyvznfwg0fr6i2rbrp1jkpdxs";
-      name = "parley-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/parley-22.08.0.tar.xz";
+      sha256 = "05xamssa940gna6gq891q5ckq0i64a925sbvz83y60fxlx7zm355";
+      name = "parley-22.08.0.tar.xz";
     };
   };
   partitionmanager = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/partitionmanager-22.04.3.tar.xz";
-      sha256 = "1s442rnh5l4r85ka82145z2m8kmfzjf8li4jw0ra34qf5x065pn2";
-      name = "partitionmanager-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/partitionmanager-22.08.0.tar.xz";
+      sha256 = "1vny4g4rrhmpbkn964n738bk0crl6s3bdb2cw8mgf6hi5wcphl46";
+      name = "partitionmanager-22.08.0.tar.xz";
     };
   };
   picmi = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/picmi-22.04.3.tar.xz";
-      sha256 = "0nn00sila4zn4r28dh84jvqqrrs31sh9vwd76nalm7y14xrxwn46";
-      name = "picmi-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/picmi-22.08.0.tar.xz";
+      sha256 = "088ygxx8w2vahhq7mkl5g79x9w6nwn1d2n6gs9m64qyl37c3xf9a";
+      name = "picmi-22.08.0.tar.xz";
     };
   };
   pim-data-exporter = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/pim-data-exporter-22.04.3.tar.xz";
-      sha256 = "1ffs89dzl83ims6b5fn1ff1gcd773q2d73dza8bbhayyh75gi01n";
-      name = "pim-data-exporter-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/pim-data-exporter-22.08.0.tar.xz";
+      sha256 = "1rzn0pq84b1c3dcw6bg4sbzz2ffb15yq5ck13c3xa4n2pidyaasz";
+      name = "pim-data-exporter-22.08.0.tar.xz";
     };
   };
   pim-sieve-editor = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/pim-sieve-editor-22.04.3.tar.xz";
-      sha256 = "0smxv88jzwwnn8q0hgwcac8nxssh3637cv66j8yq6ijih0gxra1m";
-      name = "pim-sieve-editor-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/pim-sieve-editor-22.08.0.tar.xz";
+      sha256 = "03j5miinmm1ffwjdcbw4n5qswr4i9v5hvw6i2b9rwg1b7f1lrha3";
+      name = "pim-sieve-editor-22.08.0.tar.xz";
     };
   };
   pimcommon = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/pimcommon-22.04.3.tar.xz";
-      sha256 = "1xns3qc5n5fig898bsj3kzda6484n0r406km43gicnly1m7jpar9";
-      name = "pimcommon-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/pimcommon-22.08.0.tar.xz";
+      sha256 = "1ykmm91kdwxi7rvkq76lg8bxiynbjmvf52gmlhwqj38d72ap52il";
+      name = "pimcommon-22.08.0.tar.xz";
     };
   };
   poxml = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/poxml-22.04.3.tar.xz";
-      sha256 = "1nrp0i3a39pw4pzcanpmjyks3pl1lyfj3zq61ii8xx402xw1ip2w";
-      name = "poxml-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/poxml-22.08.0.tar.xz";
+      sha256 = "1wg9x86663zlhivvbzm9j3j3q2qr06avszmbadvi3a6yhs8ijkpf";
+      name = "poxml-22.08.0.tar.xz";
     };
   };
   print-manager = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/print-manager-22.04.3.tar.xz";
-      sha256 = "07knxvqf3q2pb057k7k0pniyfkqh280wx4qfkj60iv69s1a54cr4";
-      name = "print-manager-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/print-manager-22.08.0.tar.xz";
+      sha256 = "1abwj1ccm70adzx07ykqjlb4f6y55k2rv1j861dl0822187vl799";
+      name = "print-manager-22.08.0.tar.xz";
     };
   };
   rocs = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/rocs-22.04.3.tar.xz";
-      sha256 = "1rvv8n86p7gq8a0npyv6dk2101bzkwhdbpkrw1f3xgfrxbsfqyw3";
-      name = "rocs-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/rocs-22.08.0.tar.xz";
+      sha256 = "06xcil9ddp75c9qzgq50acp0gq3afjw1b5vsx085kd1zyqs1k0xk";
+      name = "rocs-22.08.0.tar.xz";
     };
   };
   signon-kwallet-extension = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/signon-kwallet-extension-22.04.3.tar.xz";
-      sha256 = "0vms9ykj39x7zmdjasv6mn0gxf7v11jws6ma7zhir3akvkw8i451";
-      name = "signon-kwallet-extension-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/signon-kwallet-extension-22.08.0.tar.xz";
+      sha256 = "0hhpninlj7pdlvhiys88da0v3l0rjz1aq2gjicqdv2cczv73ggil";
+      name = "signon-kwallet-extension-22.08.0.tar.xz";
     };
   };
   skanlite = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/skanlite-22.04.3.tar.xz";
-      sha256 = "1v1jk40pxzsnhqv2vk770xrab9gay7z9bybfvn1kvjlpjzvbmz3n";
-      name = "skanlite-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/skanlite-22.08.0.tar.xz";
+      sha256 = "1cajwgwc3h097vndcg7a4b10g24fzad7gf3c2pd75m31y3031bsf";
+      name = "skanlite-22.08.0.tar.xz";
     };
   };
   skanpage = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/skanpage-22.04.3.tar.xz";
-      sha256 = "11qn1iymncv83cj93q6z4y617az2p9gbwjlgzgz53j3r2m6hp56k";
-      name = "skanpage-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/skanpage-22.08.0.tar.xz";
+      sha256 = "13gjy379x1frwvr8yis4hc30vpyfqb3wyqfv4cgx00g7g4mz7j39";
+      name = "skanpage-22.08.0.tar.xz";
     };
   };
   spectacle = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/spectacle-22.04.3.tar.xz";
-      sha256 = "17bbpcd5haa66cdp17yvykqrwjai7v4n6hj13qrycvn2pj2pifwn";
-      name = "spectacle-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/spectacle-22.08.0.tar.xz";
+      sha256 = "1dmmvrkkczfnmp24nx0yc3r12mi2xijzks61sdss3bg89m1xa6jd";
+      name = "spectacle-22.08.0.tar.xz";
     };
   };
   step = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/step-22.04.3.tar.xz";
-      sha256 = "1agv3c6ixgmg8yd48ss6s6kpi8x5aqqrsl5ml74kgqcbmxar32cg";
-      name = "step-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/step-22.08.0.tar.xz";
+      sha256 = "1hqsv77kb22zw02x13ip3cfa163qn6kigsrs2k0pb03dmwhl5hzy";
+      name = "step-22.08.0.tar.xz";
     };
   };
   svgpart = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/svgpart-22.04.3.tar.xz";
-      sha256 = "166m7dqhyhqd5znh14fk39yynj6q7w9vikngrvf110ilmvrr6lvq";
-      name = "svgpart-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/svgpart-22.08.0.tar.xz";
+      sha256 = "10z2mkw05zfhvi44yj5gavv2gd5lxcir4qjiyi5m9cwv918kdysx";
+      name = "svgpart-22.08.0.tar.xz";
     };
   };
   sweeper = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/sweeper-22.04.3.tar.xz";
-      sha256 = "0kda4a5d9a11am2y6f91bx8v3nb8mw9qh671nskvgkx46x1pww21";
-      name = "sweeper-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/sweeper-22.08.0.tar.xz";
+      sha256 = "07mhkshqhynmrc34gf48rqg0iixpn800i1xhwba0axx3isrkcssf";
+      name = "sweeper-22.08.0.tar.xz";
     };
   };
   umbrello = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/umbrello-22.04.3.tar.xz";
-      sha256 = "0hr2pb1w9amphk857yyz5inkfyfchdi0kdwfyhndsg0lv02i581w";
-      name = "umbrello-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/umbrello-22.08.0.tar.xz";
+      sha256 = "0cl909q89rqk53773bi43zzgmds17zh2rvkas7ls1yphk91qkgv5";
+      name = "umbrello-22.08.0.tar.xz";
     };
   };
   yakuake = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/yakuake-22.04.3.tar.xz";
-      sha256 = "0h5c8j65m6gylvwrj4sag4rlx92brbfllyrwpi7kwfjbwf7a5j1k";
-      name = "yakuake-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/yakuake-22.08.0.tar.xz";
+      sha256 = "1w9g2nn9bc0p01sxpnpmd4vkz7rrywrfc2y9nr61qah9hda2mv6y";
+      name = "yakuake-22.08.0.tar.xz";
     };
   };
   zanshin = {
-    version = "22.04.3";
-    src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/zanshin-22.04.3.tar.xz";
-      sha256 = "1nadwmcvixhcbjq2q8rvmyxyzvv4cds3d2kkkjhgz374b4308f5y";
-      name = "zanshin-22.04.3.tar.xz";
-    };
-  };
-  zeroconf-ioslave = {
-    version = "22.04.3";
+    version = "22.08.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.04.3/src/zeroconf-ioslave-22.04.3.tar.xz";
-      sha256 = "0jbrdbphxn77dg2a4wzsm7q24455j4d1xhd4rj5iwhq4ywiig9i1";
-      name = "zeroconf-ioslave-22.04.3.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.0/src/zanshin-22.08.0.tar.xz";
+      sha256 = "1irw9qpl3r9zy7a09nqib7pdi2g1rghxwkqg78djdc84qbzhaskq";
+      name = "zanshin-22.08.0.tar.xz";
     };
   };
 }
