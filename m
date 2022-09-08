From: =?utf-8?q?Andr=C3=A9_Vitor_de_Lima_Matos?= <andre.vmatos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kde/gear: 22.08.0 -> 22.08.1
Date: Thu, 08 Sep 2022 13:20:31 +0000
Message-ID: <190334.patch.f5e995a8d61c@nixpkgs.nixlore.dev>
In-Reply-To: <190334@nixpkgs.nixlore.dev>
References: <190334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190334/commits/f5e995a8d61c1d52f41da72fb5e14b6b16e4728b
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/fetch.sh |    2 +-
 pkgs/applications/kde/srcs.nix | 1864 ++++++++++++++++----------------
 2 files changed, 933 insertions(+), 933 deletions(-)

diff --git a/pkgs/applications/kde/fetch.sh b/pkgs/applications/kde/fetch.sh
index 540500529890..05159b39bb81 100644
--- a/pkgs/applications/kde/fetch.sh
+++ b/pkgs/applications/kde/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/release-service/22.08.0/src -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/release-service/22.08.1/src -A '*.tar.xz' )
diff --git a/pkgs/applications/kde/srcs.nix b/pkgs/applications/kde/srcs.nix
index 7795913f4e24..d199db1ca980 100644
--- a/pkgs/applications/kde/srcs.nix
+++ b/pkgs/applications/kde/srcs.nix
@@ -4,1867 +4,1867 @@
 
 {
   akonadi = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/akonadi-22.08.0.tar.xz";
-      sha256 = "1ggvyxrkc76yjmyl1q23gdsar9sp7ijz13hznsdpj5pmbwixlszd";
-      name = "akonadi-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/akonadi-22.08.1.tar.xz";
+      sha256 = "1yfy0b6kyiq82zkfkx9ldgjlbwg3lgg4di53fqjllmqhzaj1xy91";
+      name = "akonadi-22.08.1.tar.xz";
     };
   };
   akonadi-calendar = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/akonadi-calendar-22.08.0.tar.xz";
-      sha256 = "0bxkx7jp406g9a1cwnshpf8ij2dkii7jwzmh1rmvwlywmp3pbjaq";
-      name = "akonadi-calendar-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/akonadi-calendar-22.08.1.tar.xz";
+      sha256 = "1xcnlkipy2rq0bsm811y9khw7dmsgkqxgw18b3lmy29xs7wcsiv5";
+      name = "akonadi-calendar-22.08.1.tar.xz";
     };
   };
   akonadi-calendar-tools = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/akonadi-calendar-tools-22.08.0.tar.xz";
-      sha256 = "07lgkiz64h30irv5a3fkdncx66dh03cz2hs1wgbzfkiw1z4cyyh8";
-      name = "akonadi-calendar-tools-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/akonadi-calendar-tools-22.08.1.tar.xz";
+      sha256 = "1h3gh8n2hwasb1grmmy1vwlym12d0awhncnb2zy8iyvky47psj8a";
+      name = "akonadi-calendar-tools-22.08.1.tar.xz";
     };
   };
   akonadi-contacts = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/akonadi-contacts-22.08.0.tar.xz";
-      sha256 = "1npkpxgn56yd15bbhq32h6dv0bi5z9nr0493dl9mggba7qmfd6lz";
-      name = "akonadi-contacts-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/akonadi-contacts-22.08.1.tar.xz";
+      sha256 = "1mzlv124wa135xfbxl2ghl4n8pi1a6zd64195px1v90qnhjljw28";
+      name = "akonadi-contacts-22.08.1.tar.xz";
     };
   };
   akonadi-import-wizard = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/akonadi-import-wizard-22.08.0.tar.xz";
-      sha256 = "0bhl673dl66lnsljgpb1nrnaza91dpxqqk8lf5frwi4q8i9zpan5";
-      name = "akonadi-import-wizard-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/akonadi-import-wizard-22.08.1.tar.xz";
+      sha256 = "1m3qfxbwiwskcyin44mrnm6lfplw4f1payc2s6w93k9lgz5j9cpd";
+      name = "akonadi-import-wizard-22.08.1.tar.xz";
     };
   };
   akonadi-mime = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/akonadi-mime-22.08.0.tar.xz";
-      sha256 = "02q4cg5cayzx3y6rph1nhpppf0x79v1gacfalcnkakb9c1za5yd7";
-      name = "akonadi-mime-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/akonadi-mime-22.08.1.tar.xz";
+      sha256 = "19wbfkvhkyzlz5r49y7rzbn4ay7rm8zyj7d4j3x9j79nprjr4zw0";
+      name = "akonadi-mime-22.08.1.tar.xz";
     };
   };
   akonadi-notes = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/akonadi-notes-22.08.0.tar.xz";
-      sha256 = "0hv7b77608sa5ly26lccd55js6kflkbdh5hak5q2n9ql2g2r9gjh";
-      name = "akonadi-notes-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/akonadi-notes-22.08.1.tar.xz";
+      sha256 = "05sx7h1aw4mx93l4krv4574zpjf63vdrhaiwayqz11wrdpvdq7ww";
+      name = "akonadi-notes-22.08.1.tar.xz";
     };
   };
   akonadi-search = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/akonadi-search-22.08.0.tar.xz";
-      sha256 = "1makxy4xc0xaq9xd2msra8qpazgzmj0cqbw1wnhgjsrin0x3mrgg";
-      name = "akonadi-search-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/akonadi-search-22.08.1.tar.xz";
+      sha256 = "06apb5lx7bs0lfvsnbf8kyxk7yyjrzb1f1wfckfsjaysf0xmdvfg";
+      name = "akonadi-search-22.08.1.tar.xz";
     };
   };
   akonadiconsole = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/akonadiconsole-22.08.0.tar.xz";
-      sha256 = "00ilplawr9w20qd8x8hyfii8l559jy2kjcc5kk98srmcqls8l63m";
-      name = "akonadiconsole-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/akonadiconsole-22.08.1.tar.xz";
+      sha256 = "06pnp57hgi972s2kkxi5na07zss3rv2lzlknbnd75j2gmfn04zrp";
+      name = "akonadiconsole-22.08.1.tar.xz";
     };
   };
   akregator = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/akregator-22.08.0.tar.xz";
-      sha256 = "0iisl2djkv26dxki81xy85jdmg4yljxnm9gh73cyy76wmwmky6g6";
-      name = "akregator-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/akregator-22.08.1.tar.xz";
+      sha256 = "01rgyl2hwjprq4z5yjc99j6jk9vrhjy608ha72j470pw6g47ac5s";
+      name = "akregator-22.08.1.tar.xz";
     };
   };
   analitza = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/analitza-22.08.0.tar.xz";
-      sha256 = "1n2p4a2v1zxapcmpgg7c1im6kn333x0vz2cz6f0g7nlxn57vxl3a";
-      name = "analitza-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/analitza-22.08.1.tar.xz";
+      sha256 = "032mbws2cv6kgxcnghcxj8jwm1k8miq9r21vdqx9i00yxvh83qys";
+      name = "analitza-22.08.1.tar.xz";
     };
   };
   ark = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/ark-22.08.0.tar.xz";
-      sha256 = "0iz82w77z1nrxr76ymv3c3kidnlqw6rhbwcxsazfshrjgimpdpfr";
-      name = "ark-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/ark-22.08.1.tar.xz";
+      sha256 = "05qsiplkcz6fn6wdrnyliif8qzdy3kcc4nx8y8mrh6kbpv94q39r";
+      name = "ark-22.08.1.tar.xz";
     };
   };
   artikulate = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/artikulate-22.08.0.tar.xz";
-      sha256 = "1w7alnqn8hvmniahv06wadikxjs6v80vljz0fbl5zjf8wi9lkmxr";
-      name = "artikulate-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/artikulate-22.08.1.tar.xz";
+      sha256 = "0xpznzfzqj12izr2pjddb26mmmj7k9mc8kmgvgs71r86ca0yx8i2";
+      name = "artikulate-22.08.1.tar.xz";
     };
   };
   audiocd-kio = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/audiocd-kio-22.08.0.tar.xz";
-      sha256 = "14qlkdyy853cp0i6gg6pkh7yyqy2xmr6awfqszdg58sgmmqq5avq";
-      name = "audiocd-kio-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/audiocd-kio-22.08.1.tar.xz";
+      sha256 = "0an98whnn4dzn1n06dch8q4cr31l4lyfzvmb2q08sli8s1bdl59z";
+      name = "audiocd-kio-22.08.1.tar.xz";
     };
   };
   baloo-widgets = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/baloo-widgets-22.08.0.tar.xz";
-      sha256 = "1yl9jq65mslngpph41pyrk12dliqfglswg2r46nky78bwzyrkxrq";
-      name = "baloo-widgets-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/baloo-widgets-22.08.1.tar.xz";
+      sha256 = "02p4v8g4syk908mg7f0l5fpqn7ddsxqji1n8jqghsdkkdsvry7mn";
+      name = "baloo-widgets-22.08.1.tar.xz";
     };
   };
   blinken = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/blinken-22.08.0.tar.xz";
-      sha256 = "12bi5zvd1zzs2xh2205kckp341wgpxnqgp9z31yr7ld2p00i0593";
-      name = "blinken-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/blinken-22.08.1.tar.xz";
+      sha256 = "1qc9c91y7rp882dpjz94yn8aqhbnf5ax955q99hrkpzmg6mkvpg2";
+      name = "blinken-22.08.1.tar.xz";
     };
   };
   bomber = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/bomber-22.08.0.tar.xz";
-      sha256 = "1sgg5d3r1cncb8z7zb1wy182yagxaixbkjbpdrf4z9ncd4h6dr2a";
-      name = "bomber-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/bomber-22.08.1.tar.xz";
+      sha256 = "14zbmwznz1hi51gyd4l767ilgp3ydvrc3b2nvn4029qhihjpaanm";
+      name = "bomber-22.08.1.tar.xz";
     };
   };
   bovo = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/bovo-22.08.0.tar.xz";
-      sha256 = "0d9lw90w900q6j96w3mwj1b2wlykvjrhy6yj599njryqj6sbcwf7";
-      name = "bovo-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/bovo-22.08.1.tar.xz";
+      sha256 = "1r1qbrxs9i2lv7gbi6w0672dd9gq44bncdda26b3fn4s4pv2xnzr";
+      name = "bovo-22.08.1.tar.xz";
     };
   };
   calendarsupport = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/calendarsupport-22.08.0.tar.xz";
-      sha256 = "02z0c4apqxk8dgn39ipj7g1lqc9yqavpaw38g91d7xbpvygasqrx";
-      name = "calendarsupport-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/calendarsupport-22.08.1.tar.xz";
+      sha256 = "09fs15qckydmbs6idl5k1b6gyhjkygsa1r8frlysn1ahhfmxr33p";
+      name = "calendarsupport-22.08.1.tar.xz";
     };
   };
   cantor = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/cantor-22.08.0.tar.xz";
-      sha256 = "015myrrr8gk1lhgxh8wkalac4v0180nf48nb7cbsyb4y9c00gw87";
-      name = "cantor-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/cantor-22.08.1.tar.xz";
+      sha256 = "1c99xqf8jdbcyippd3kag31p0050s875fmc6l2zhr4icmxwbz3v7";
+      name = "cantor-22.08.1.tar.xz";
     };
   };
   cervisia = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/cervisia-22.08.0.tar.xz";
-      sha256 = "0ck9ra0qldky9hn8gk8j8nfjjrgvpd7h4h23shq6g72pi07k4swj";
-      name = "cervisia-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/cervisia-22.08.1.tar.xz";
+      sha256 = "1iqpr90n7k6gnv9y0sqp11928b8yjrff6w6f7nql20rh59x8j039";
+      name = "cervisia-22.08.1.tar.xz";
     };
   };
   dolphin = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/dolphin-22.08.0.tar.xz";
-      sha256 = "10k6y78qp20hnd1gncbxwxkyi6s0wyzv0srral52zn3hif3qyi83";
-      name = "dolphin-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/dolphin-22.08.1.tar.xz";
+      sha256 = "1scv3jd5qxzspvgvsk0q8d64qn6x23nn5viamlmvl4f44hfyyyq6";
+      name = "dolphin-22.08.1.tar.xz";
     };
   };
   dolphin-plugins = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/dolphin-plugins-22.08.0.tar.xz";
-      sha256 = "1ls3wdkh060j70lg5fdyi0xqk09awsp42kzvsdpjnxpdibar6965";
-      name = "dolphin-plugins-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/dolphin-plugins-22.08.1.tar.xz";
+      sha256 = "0xdwyyr812c88n1fk8y1ykgbrsq0drr9r0jl3yjqgkx0rczk8y53";
+      name = "dolphin-plugins-22.08.1.tar.xz";
     };
   };
   dragon = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/dragon-22.08.0.tar.xz";
-      sha256 = "1w40yjf5zy1libh4ranka3z6gqv12szdi92bm3pislc80vmb565n";
-      name = "dragon-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/dragon-22.08.1.tar.xz";
+      sha256 = "1x6ryll5q911a5yahnj9almrzisbvrc88cw7izd091p94bg7ishr";
+      name = "dragon-22.08.1.tar.xz";
     };
   };
   elisa = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/elisa-22.08.0.tar.xz";
-      sha256 = "14x1jmgzwga6j7482n9k6acshdwxk5wagvqc7cj1gqjn1lns2w1y";
-      name = "elisa-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/elisa-22.08.1.tar.xz";
+      sha256 = "05al0nh88zggg8rabzh31sp5kds61rd0zpaxg2arrza7c6cfz39p";
+      name = "elisa-22.08.1.tar.xz";
     };
   };
   eventviews = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/eventviews-22.08.0.tar.xz";
-      sha256 = "14hy6mkh9vmmxpcwrmfcp7zalcpznylqina9r844ap82w8xdhqaj";
-      name = "eventviews-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/eventviews-22.08.1.tar.xz";
+      sha256 = "0bkidva045q85z4ymhj4m9ayfbsckjl4cl7nncl48yk2dmanfg51";
+      name = "eventviews-22.08.1.tar.xz";
     };
   };
   falkon = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/falkon-22.08.0.tar.xz";
-      sha256 = "1jqvr6b3jakdazr9iykfn4d1dwclm0h0m487i03nxmn1svg2nihd";
-      name = "falkon-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/falkon-22.08.1.tar.xz";
+      sha256 = "1lgb626jidyxf2a0xm87y144c72hfrdh40c31jfsx4mnf6igjamh";
+      name = "falkon-22.08.1.tar.xz";
     };
   };
   ffmpegthumbs = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/ffmpegthumbs-22.08.0.tar.xz";
-      sha256 = "1v98mggg9zjzzzycwwr8k4p9imj2phx534h69vczliwbjw015x43";
-      name = "ffmpegthumbs-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/ffmpegthumbs-22.08.1.tar.xz";
+      sha256 = "032ccgz11yf0fwdmwadbdy10afkmxnk1l0kcf5sbm4szd8klq18d";
+      name = "ffmpegthumbs-22.08.1.tar.xz";
     };
   };
   filelight = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/filelight-22.08.0.tar.xz";
-      sha256 = "1dq4a2ggppf7b1095i0dmz4mvs2m3b1lxlnbx3c5jksar0810mkh";
-      name = "filelight-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/filelight-22.08.1.tar.xz";
+      sha256 = "1fqgmpq5dznbn5lalx1j6dyynhylijrcqw3x9hrwxcqwr275h9iw";
+      name = "filelight-22.08.1.tar.xz";
     };
   };
   granatier = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/granatier-22.08.0.tar.xz";
-      sha256 = "0j7bz44pmamy5knijw02pcpay0f86967gmv762x0wgfbcgkylvz1";
-      name = "granatier-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/granatier-22.08.1.tar.xz";
+      sha256 = "1gd2bbdnhklqr3vdc51xf9dq80f99rq937kbgijykqh8l9jayi81";
+      name = "granatier-22.08.1.tar.xz";
     };
   };
   grantlee-editor = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/grantlee-editor-22.08.0.tar.xz";
-      sha256 = "1cdj144rc14nzxsg13srh0xd9wngphffc03a34gd5b5366km0cc5";
-      name = "grantlee-editor-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/grantlee-editor-22.08.1.tar.xz";
+      sha256 = "1qf5dhqbmgg67y2jwbxhf33d63cv1sv9qilszskv809gd8z8x0vd";
+      name = "grantlee-editor-22.08.1.tar.xz";
     };
   };
   grantleetheme = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/grantleetheme-22.08.0.tar.xz";
-      sha256 = "19xc0ajdjskrkj255nzhc7k46p92nh2fksh7wl98mrlvk7qg1j1c";
-      name = "grantleetheme-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/grantleetheme-22.08.1.tar.xz";
+      sha256 = "01ls16x6ngi43lcwffav9qig3afakrs04v4wvyfb8lm7sd65hgf9";
+      name = "grantleetheme-22.08.1.tar.xz";
     };
   };
   gwenview = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/gwenview-22.08.0.tar.xz";
-      sha256 = "05ppkxw89m3hiz9amiz2z5crpxvagmnl0klshz16yiqr1j51wza4";
-      name = "gwenview-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/gwenview-22.08.1.tar.xz";
+      sha256 = "171avx587fib1ajp8spcnbi76p4gam346hxan660ix4m0g2r6iav";
+      name = "gwenview-22.08.1.tar.xz";
     };
   };
   incidenceeditor = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/incidenceeditor-22.08.0.tar.xz";
-      sha256 = "07zq8y0h9cwxp2kgkdhqpqd48n667mn0p0w19zd8x6h11ijwga2n";
-      name = "incidenceeditor-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/incidenceeditor-22.08.1.tar.xz";
+      sha256 = "1znbpqpxkbn79pzhcg5v77bqr345lcmy2h0a6d90rzdmnlh303ln";
+      name = "incidenceeditor-22.08.1.tar.xz";
     };
   };
   itinerary = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/itinerary-22.08.0.tar.xz";
-      sha256 = "0jpjlb7jawr4k2g8khjvzi7j0zl29l77qcbc9l83i7gykiqkzmkp";
-      name = "itinerary-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/itinerary-22.08.1.tar.xz";
+      sha256 = "1w1gl4lz8gwf8cmxhsfyp4afiaq9anc8glrxay407bqp28andp3a";
+      name = "itinerary-22.08.1.tar.xz";
     };
   };
   juk = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/juk-22.08.0.tar.xz";
-      sha256 = "10h19k6iysyywgm8vb2mjrslmh7j3kdcdhi3d9hk1yiv4dazsvbg";
-      name = "juk-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/juk-22.08.1.tar.xz";
+      sha256 = "0p9mkw13csxm9vp62kp657a096ncix72bsahzca9k9r4wwjwkzxa";
+      name = "juk-22.08.1.tar.xz";
     };
   };
   k3b = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/k3b-22.08.0.tar.xz";
-      sha256 = "1cxd872x2jsf6r2hgfz3av22mwbs19cshp803fw515gx46h3d2g5";
-      name = "k3b-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/k3b-22.08.1.tar.xz";
+      sha256 = "0m4qzxcy8gd6knsiz6kjf77q156j4js2g2w2pjhapjzdwh28kbzi";
+      name = "k3b-22.08.1.tar.xz";
     };
   };
   kaccounts-integration = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kaccounts-integration-22.08.0.tar.xz";
-      sha256 = "0xhs0334hrxkcq8jk1pr9nrixkdfr9ifqrjw9rad2z3fj7xqapwf";
-      name = "kaccounts-integration-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kaccounts-integration-22.08.1.tar.xz";
+      sha256 = "1q1d2a1qknfkgm63gji6ijji35d0b1jy1kvf10a7ac4l1z1fvnpl";
+      name = "kaccounts-integration-22.08.1.tar.xz";
     };
   };
   kaccounts-providers = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kaccounts-providers-22.08.0.tar.xz";
-      sha256 = "1cafslsmk3blvy60ai35lbjgfyhvfmzi25hy6jcxhn0b99022wcx";
-      name = "kaccounts-providers-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kaccounts-providers-22.08.1.tar.xz";
+      sha256 = "08k627ybavyagf4iqsmzx4rp7aqkwblyvfw90y7ibm4d2mjxxbmd";
+      name = "kaccounts-providers-22.08.1.tar.xz";
     };
   };
   kaddressbook = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kaddressbook-22.08.0.tar.xz";
-      sha256 = "1s1dhnikh0q668b63s9ry5b8lwhn9f93x34k1w35c2xj9mg888yq";
-      name = "kaddressbook-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kaddressbook-22.08.1.tar.xz";
+      sha256 = "177zgbpgignvglpvbis1q9d36pi1dvyckv3q2gcgd9425gpm0vmb";
+      name = "kaddressbook-22.08.1.tar.xz";
     };
   };
   kajongg = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kajongg-22.08.0.tar.xz";
-      sha256 = "0rysk99y98wm07ad3m2q02jp0w3jdjwak3j3fik6rnswvq7pgy3y";
-      name = "kajongg-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kajongg-22.08.1.tar.xz";
+      sha256 = "0k1028a2mn15197w0f7bnanmx4in6qm7zj27az1w8kp87p725vqi";
+      name = "kajongg-22.08.1.tar.xz";
     };
   };
   kalarm = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kalarm-22.08.0.tar.xz";
-      sha256 = "0ffj8dpnw11dgrsz6qzq2nzmmwrq580274mqli32impnks0gy9fr";
-      name = "kalarm-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kalarm-22.08.1.tar.xz";
+      sha256 = "1kbybncccvbvmjnzdl2lrcxy34ayxcx1jwfja64sbii0lrivm25k";
+      name = "kalarm-22.08.1.tar.xz";
     };
   };
   kalendar = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kalendar-22.08.0.tar.xz";
-      sha256 = "1dqysfh8lqznvrdcc22xc7ig63zjhkdb09bf5v99mfjhskabg14l";
-      name = "kalendar-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kalendar-22.08.1.tar.xz";
+      sha256 = "0slk9z7p1z5m2kbb8kq05afslxad8w5pjsajxawckcx0mlsd3apj";
+      name = "kalendar-22.08.1.tar.xz";
     };
   };
   kalgebra = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kalgebra-22.08.0.tar.xz";
-      sha256 = "1g50j09agz0hm6lxxr7jlqqh27wxv6dq0h24pf59h04h8idxarsg";
-      name = "kalgebra-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kalgebra-22.08.1.tar.xz";
+      sha256 = "02rni6w5x4qrd2xzvbh55fxma307pn8pkx705y00kimk07hlnvzx";
+      name = "kalgebra-22.08.1.tar.xz";
     };
   };
   kalzium = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kalzium-22.08.0.tar.xz";
-      sha256 = "114y1clhn5dan4jyjwdm5ggns3zr47vbmmpmh1w25xrnkgznr7ig";
-      name = "kalzium-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kalzium-22.08.1.tar.xz";
+      sha256 = "0albsch6j1jdhq14cw70g6wsj85as74ni2ds373402va03ssl5as";
+      name = "kalzium-22.08.1.tar.xz";
     };
   };
   kamera = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kamera-22.08.0.tar.xz";
-      sha256 = "18fmrl75aw9yh19jysmcgry5iw6sjrn32m7s6dq7w7vgv7m46hrd";
-      name = "kamera-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kamera-22.08.1.tar.xz";
+      sha256 = "1dc3wwl63a56az2g8swbfpfk1dnc88g4i4s2dbbnfx78shs2zg8m";
+      name = "kamera-22.08.1.tar.xz";
     };
   };
   kamoso = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kamoso-22.08.0.tar.xz";
-      sha256 = "1k09kkxs4agqzl0whhdr5fb53x92bkbfykjjzldybxk6yya4ri9x";
-      name = "kamoso-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kamoso-22.08.1.tar.xz";
+      sha256 = "17cha6rg9v8x4iyshxmd1ahfl7cn6c090si8ga879k8h54wgzp9q";
+      name = "kamoso-22.08.1.tar.xz";
     };
   };
   kanagram = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kanagram-22.08.0.tar.xz";
-      sha256 = "18qd71lrw57lzfpwvk26wxrrg4vi3rfb2hnqyqzbcjbhkl9b5x6w";
-      name = "kanagram-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kanagram-22.08.1.tar.xz";
+      sha256 = "1rdqxz0diag4aw54fwawsa2nngkacs5fqqfq7ysvm08g21icl3qp";
+      name = "kanagram-22.08.1.tar.xz";
     };
   };
   kapman = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kapman-22.08.0.tar.xz";
-      sha256 = "1r347dmc82wr1gnswkhlbdf2x4iny5vm6z35bz688lpa1vfml05p";
-      name = "kapman-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kapman-22.08.1.tar.xz";
+      sha256 = "0rxw397rgnqnbqd9h1vfpidw80zsmhaa8mlgq3vb89nh638c7y83";
+      name = "kapman-22.08.1.tar.xz";
     };
   };
   kapptemplate = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kapptemplate-22.08.0.tar.xz";
-      sha256 = "1jkamjy7jvr57j81r90wf0x1aycpx561z25v0rgfl942dgz9rqmn";
-      name = "kapptemplate-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kapptemplate-22.08.1.tar.xz";
+      sha256 = "1vgxfcyzvrdhv930z2ywn51d954gjadj5z4isbqfs7x7gcdyygq7";
+      name = "kapptemplate-22.08.1.tar.xz";
     };
   };
   kate = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kate-22.08.0.tar.xz";
-      sha256 = "125pdf42fj1kj5b8mq8w19sfcv557siym9aqhfmri59sw4qv3n9g";
-      name = "kate-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kate-22.08.1.tar.xz";
+      sha256 = "0bs8qvvfqk86gi4r18jibnvb323942ix6d8mi5rksyn8xy7w0mc3";
+      name = "kate-22.08.1.tar.xz";
     };
   };
   katomic = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/katomic-22.08.0.tar.xz";
-      sha256 = "0vc0c7kcxccwgxi3w3l87b3dka6scj3iv5rhvzhb3syvv3qwqafw";
-      name = "katomic-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/katomic-22.08.1.tar.xz";
+      sha256 = "10hrfzfqmi76ck9i0zi4583mg7znb8z8czw70pj8v47g8h13023z";
+      name = "katomic-22.08.1.tar.xz";
     };
   };
   kbackup = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kbackup-22.08.0.tar.xz";
-      sha256 = "1jqk09lzmv7xqnz4c4vr2mzbh1xxi4ciasvymgzjlgya4jfr3fd6";
-      name = "kbackup-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kbackup-22.08.1.tar.xz";
+      sha256 = "0c0zdk00j9qssjdb5dg5hwc5mx7h5kvriyszia2xizqjq2m53c3k";
+      name = "kbackup-22.08.1.tar.xz";
     };
   };
   kblackbox = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kblackbox-22.08.0.tar.xz";
-      sha256 = "07d45jzcgrnx2c85vmgw0kl0fc98barhyiclk99bihbycd9s2698";
-      name = "kblackbox-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kblackbox-22.08.1.tar.xz";
+      sha256 = "15cd267xy6kibm3lj4m127pimzrrixlccbw4c840vf783mp31yyr";
+      name = "kblackbox-22.08.1.tar.xz";
     };
   };
   kblocks = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kblocks-22.08.0.tar.xz";
-      sha256 = "1cpam66jrfkyc0jcgf3jvd46c5ffk1frvajngijff9svxrxf0dbm";
-      name = "kblocks-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kblocks-22.08.1.tar.xz";
+      sha256 = "1dy3fyhjcfib67awjpxcf5444jl2yp4j5da2gq5zydff1ibwn3rd";
+      name = "kblocks-22.08.1.tar.xz";
     };
   };
   kbounce = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kbounce-22.08.0.tar.xz";
-      sha256 = "0dl29iph9924lwlsybaks042ia7cxxj3x91mi2yn1y09kncss50m";
-      name = "kbounce-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kbounce-22.08.1.tar.xz";
+      sha256 = "0z4lnkiqdyby25l7ksac9g3s7b7780ikysja45g5x7y28sp64iw5";
+      name = "kbounce-22.08.1.tar.xz";
     };
   };
   kbreakout = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kbreakout-22.08.0.tar.xz";
-      sha256 = "1n21h981i9h4sa68d1mrv21q22q34vnxjljmj914ydzvkmkdjyyb";
-      name = "kbreakout-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kbreakout-22.08.1.tar.xz";
+      sha256 = "0xksmxiq9zdqakw8kvkdkdr6kp0jcdbvhqgbkir342pf2vffbdxl";
+      name = "kbreakout-22.08.1.tar.xz";
     };
   };
   kbruch = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kbruch-22.08.0.tar.xz";
-      sha256 = "18bw6cr9wmb9rpw0faa2mdqvzjzcjmbbpqdgxb3kym2prjzar3d0";
-      name = "kbruch-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kbruch-22.08.1.tar.xz";
+      sha256 = "0hany9jskr0bbdp10knh17wkk7gvsk892kkkdy3jjvk7dhc2lyr9";
+      name = "kbruch-22.08.1.tar.xz";
     };
   };
   kcachegrind = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kcachegrind-22.08.0.tar.xz";
-      sha256 = "1mkn5wiz42i3y9ss55r2hirdkpnffswzgs2zgg9z1c5karnhlkb7";
-      name = "kcachegrind-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kcachegrind-22.08.1.tar.xz";
+      sha256 = "05wcnfqs0fdfhfpagn0pqky0l7014nblv8r9fv1khy4g5mdlm4hs";
+      name = "kcachegrind-22.08.1.tar.xz";
     };
   };
   kcalc = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kcalc-22.08.0.tar.xz";
-      sha256 = "0jyp6n46z8bx8dq3zavnszg480bx7d9s1y5fzdby5g6h00g4vgnn";
-      name = "kcalc-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kcalc-22.08.1.tar.xz";
+      sha256 = "01rn6qy40q4b90i5mysrygkqh5fzq885dgcd11l6r8s59ijjcjlk";
+      name = "kcalc-22.08.1.tar.xz";
     };
   };
   kcalutils = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kcalutils-22.08.0.tar.xz";
-      sha256 = "169ii8vw9wnsrisbjmn4ak9g7r4l9jss6lg574k7vl7jj354dw3q";
-      name = "kcalutils-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kcalutils-22.08.1.tar.xz";
+      sha256 = "1y25csn37lp14ba18gqmw9ssimy4dqi55irx8c89p4p1lypjwfzq";
+      name = "kcalutils-22.08.1.tar.xz";
     };
   };
   kcharselect = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kcharselect-22.08.0.tar.xz";
-      sha256 = "10cmd735vanmrx4h593qp2735i380r4dx32f8492ngrzlsbmxw0b";
-      name = "kcharselect-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kcharselect-22.08.1.tar.xz";
+      sha256 = "1gs9jkq76dkhjgjqpl5dcsx0l2qi6i0pk122y1qmwgyd6f8af35b";
+      name = "kcharselect-22.08.1.tar.xz";
     };
   };
   kcolorchooser = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kcolorchooser-22.08.0.tar.xz";
-      sha256 = "006xdjrk93xqfr42s1lfkz55ylrn4g5awzfq0xahs3jhbnrd0yl2";
-      name = "kcolorchooser-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kcolorchooser-22.08.1.tar.xz";
+      sha256 = "0chxldb8m8ciivnhd1p51ag6s0s232xbmb3b5a1gmkb0hy005js7";
+      name = "kcolorchooser-22.08.1.tar.xz";
     };
   };
   kcron = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kcron-22.08.0.tar.xz";
-      sha256 = "14qa9mlqbaqzakpgmd8qbjspqsicd3yy6a23f9z1k3svdxcnmz9m";
-      name = "kcron-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kcron-22.08.1.tar.xz";
+      sha256 = "0f3lwa15d81bbr3yxg94yvp0h6x4ncmx0ya0jzkc86x5xbb3wcw9";
+      name = "kcron-22.08.1.tar.xz";
     };
   };
   kde-dev-scripts = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kde-dev-scripts-22.08.0.tar.xz";
-      sha256 = "1xkpc92kyxz2m1gv84h272159960rb2biw7c9yi12sar7mgs2p7r";
-      name = "kde-dev-scripts-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kde-dev-scripts-22.08.1.tar.xz";
+      sha256 = "1l06yk9rsrk4xhvidwlhywdvw9mji205cayd1fzcdz7ibzfydgs4";
+      name = "kde-dev-scripts-22.08.1.tar.xz";
     };
   };
   kde-dev-utils = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kde-dev-utils-22.08.0.tar.xz";
-      sha256 = "1y3wvvnb0p0v04dxh860knm58plwwjm34g1wsgkz33vn5wpg83wj";
-      name = "kde-dev-utils-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kde-dev-utils-22.08.1.tar.xz";
+      sha256 = "07jj08gwbsqjvpzw7pqq6sqs6idg7qn4ainxq3jya3nrqs30bqdk";
+      name = "kde-dev-utils-22.08.1.tar.xz";
     };
   };
   kdebugsettings = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kdebugsettings-22.08.0.tar.xz";
-      sha256 = "03d1gicnbgl9f6kfq9jcqnniw6cb36q6lzf4zqhn73q2yap52i7s";
-      name = "kdebugsettings-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kdebugsettings-22.08.1.tar.xz";
+      sha256 = "0l9q7cmzc93zz2zc5ncq3q7q6jil6ai36n2vh70s2wsi8b0gsms8";
+      name = "kdebugsettings-22.08.1.tar.xz";
     };
   };
   kdeconnect-kde = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kdeconnect-kde-22.08.0.tar.xz";
-      sha256 = "080r8xclkvnayjnr20pllj8s3pkxmrkav2m8720ac160c3x93xf1";
-      name = "kdeconnect-kde-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kdeconnect-kde-22.08.1.tar.xz";
+      sha256 = "1yzx49gcm7x2wdk53iznyjz09y2a6mrrhh68xilbcsafyiw3l3zr";
+      name = "kdeconnect-kde-22.08.1.tar.xz";
     };
   };
   kdeedu-data = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kdeedu-data-22.08.0.tar.xz";
-      sha256 = "00pk7j44vr2smai06as75amz4iicj80zh6qpdl7c3355haq1a6k6";
-      name = "kdeedu-data-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kdeedu-data-22.08.1.tar.xz";
+      sha256 = "1zbssqzkbwry4f9ffl1j92wp4j740vbvb05ksgbg9ys0zx4zk25y";
+      name = "kdeedu-data-22.08.1.tar.xz";
     };
   };
   kdegraphics-mobipocket = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kdegraphics-mobipocket-22.08.0.tar.xz";
-      sha256 = "06fpr06pblflld6i7cvl4gk4h1pfqmin2nfpygfffzns3v1h2wp9";
-      name = "kdegraphics-mobipocket-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kdegraphics-mobipocket-22.08.1.tar.xz";
+      sha256 = "1kxvzgmq83hml10pc4j66r59dsar7h92w2i0cs1nhar781mz666n";
+      name = "kdegraphics-mobipocket-22.08.1.tar.xz";
     };
   };
   kdegraphics-thumbnailers = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kdegraphics-thumbnailers-22.08.0.tar.xz";
-      sha256 = "0x5lsdmyp338nc4mdvyw6b2zcf3in63wgk8jz6dsycj3a5fg5d7h";
-      name = "kdegraphics-thumbnailers-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kdegraphics-thumbnailers-22.08.1.tar.xz";
+      sha256 = "0akl217rw0yzqmfq339ymxkh5rgbc6l2ayhlf7kbyxwsqffqdf0r";
+      name = "kdegraphics-thumbnailers-22.08.1.tar.xz";
     };
   };
   kdenetwork-filesharing = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kdenetwork-filesharing-22.08.0.tar.xz";
-      sha256 = "0xykgmp42cdbanrvnkr490w756gjnh3rv5aa49bjkmhrrk5w33q1";
-      name = "kdenetwork-filesharing-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kdenetwork-filesharing-22.08.1.tar.xz";
+      sha256 = "1245mvljlwxhbd4li6myipa2b43abq6z3lvj6cmxxp9g80qp2r41";
+      name = "kdenetwork-filesharing-22.08.1.tar.xz";
     };
   };
   kdenlive = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kdenlive-22.08.0.tar.xz";
-      sha256 = "0h48mjlasc2xscvqk446gwdi6727sjzdcwqsg4wrhx9pzf4ryqx2";
-      name = "kdenlive-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kdenlive-22.08.1.tar.xz";
+      sha256 = "0h5zc0npx6vwjjz1m38y5r4ic0c8djjmq7iskxlxzjcpk0rgz7na";
+      name = "kdenlive-22.08.1.tar.xz";
     };
   };
   kdepim-addons = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kdepim-addons-22.08.0.tar.xz";
-      sha256 = "1n7f7z7knxal4vq7b6i4hp69vryj4sldkc66ckm0hdxzhq889bdr";
-      name = "kdepim-addons-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kdepim-addons-22.08.1.tar.xz";
+      sha256 = "140kqxr3mw78nbmiaplf968xl5hkcmrsi6si899csh0l83vm4vzk";
+      name = "kdepim-addons-22.08.1.tar.xz";
     };
   };
   kdepim-runtime = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kdepim-runtime-22.08.0.tar.xz";
-      sha256 = "0abcnfa3zm6gsiq2z2l1vif6whmyf3al21vns0jx4gd2m4a2m9qq";
-      name = "kdepim-runtime-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kdepim-runtime-22.08.1.tar.xz";
+      sha256 = "1g6bq27s7nf9rmrbl5kwycl4lzjpp3m088mji3p7qrrv01ywp4mn";
+      name = "kdepim-runtime-22.08.1.tar.xz";
     };
   };
   kdesdk-kio = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kdesdk-kio-22.08.0.tar.xz";
-      sha256 = "0jhg2iran86m3zgvcxn4885cwrxbpbma002dmr7qfh46adii0dmh";
-      name = "kdesdk-kio-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kdesdk-kio-22.08.1.tar.xz";
+      sha256 = "1sgfddkbydgihiz5w3p55508r3l4nmq2drx2vsg54plvznyqkmcv";
+      name = "kdesdk-kio-22.08.1.tar.xz";
     };
   };
   kdesdk-thumbnailers = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kdesdk-thumbnailers-22.08.0.tar.xz";
-      sha256 = "0lfbi1clv1sjgw4dlydi2swvgicmbx6bajwlyajimjnz07gxzk0n";
-      name = "kdesdk-thumbnailers-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kdesdk-thumbnailers-22.08.1.tar.xz";
+      sha256 = "1nzxyv9f4l0x2sglr32qb0gry1fijpgrfc8lpjx3l06b0mclnxy3";
+      name = "kdesdk-thumbnailers-22.08.1.tar.xz";
     };
   };
   kdev-php = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kdev-php-22.08.0.tar.xz";
-      sha256 = "1my0z318y4zwkv5kshmv50fjm6w4ff25x7xaqrcnq43qrnm40k43";
-      name = "kdev-php-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kdev-php-22.08.1.tar.xz";
+      sha256 = "1w9abs0rmsy8915y874iaadmqmn5w3027qav4zk9kx239n26dc6x";
+      name = "kdev-php-22.08.1.tar.xz";
     };
   };
   kdev-python = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kdev-python-22.08.0.tar.xz";
-      sha256 = "10dm0alfayzwgbifg9vmd4kig9wa7wvd5msibmrfclv9hjqv1n5m";
-      name = "kdev-python-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kdev-python-22.08.1.tar.xz";
+      sha256 = "15i6q10rvwkv59nx1yncrmigf7sxnblhlbl1l9dghc058ndl9c7b";
+      name = "kdev-python-22.08.1.tar.xz";
     };
   };
   kdevelop = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kdevelop-22.08.0.tar.xz";
-      sha256 = "02pqylysxx4zfzp9zvd1r5snd9gh52fr4a0zwfj54fwxd5lrcnjz";
-      name = "kdevelop-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kdevelop-22.08.1.tar.xz";
+      sha256 = "14a80z4sahxyzssrz605zp7ah5xdjbc22ccv0vwcnhr5lzr76v31";
+      name = "kdevelop-22.08.1.tar.xz";
     };
   };
   kdf = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kdf-22.08.0.tar.xz";
-      sha256 = "05jii5ic9ihhlv6wkjfyapxrg6s49dxh3n3vlpxh3vdpgiqh1klq";
-      name = "kdf-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kdf-22.08.1.tar.xz";
+      sha256 = "0p7iqld2phc74pmhyb8bqqg9clnc7l2rh6hd0i6jcsp266cgg205";
+      name = "kdf-22.08.1.tar.xz";
     };
   };
   kdialog = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kdialog-22.08.0.tar.xz";
-      sha256 = "1jv3s7dv0sz2gw57qpci0panp5alh7pf4qxzgqw9ayhfvvzy5pbm";
-      name = "kdialog-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kdialog-22.08.1.tar.xz";
+      sha256 = "1lqzhfn5g16qr6ada9i0i3kshna1zxp1y20ylwmmsa82bgmyblhx";
+      name = "kdialog-22.08.1.tar.xz";
     };
   };
   kdiamond = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kdiamond-22.08.0.tar.xz";
-      sha256 = "1nkhjvlbxnvx0b699g9qzx4kgvs2ks47i9bs6915wyjmw68bjzr3";
-      name = "kdiamond-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kdiamond-22.08.1.tar.xz";
+      sha256 = "1r4w0b41gl96i319vsph5rs5r43kkpbbzhy5k26ps6cgppzl074v";
+      name = "kdiamond-22.08.1.tar.xz";
     };
   };
   keditbookmarks = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/keditbookmarks-22.08.0.tar.xz";
-      sha256 = "19llhh6kf182dgd81wp6m8d5i5zzz3czgqihb5rq21rg0fv7nhwg";
-      name = "keditbookmarks-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/keditbookmarks-22.08.1.tar.xz";
+      sha256 = "0dhr17qqq9bkj1cyrxgjjrxg95mnkb4dmlhvdmr33ngm5rhi5jv3";
+      name = "keditbookmarks-22.08.1.tar.xz";
     };
   };
   kfind = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kfind-22.08.0.tar.xz";
-      sha256 = "1vsvhz2r486ay76m3lrs1yf8140cn5chqd7fb9k8qqj14pj86pbi";
-      name = "kfind-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kfind-22.08.1.tar.xz";
+      sha256 = "0py6ygnj7qxbwrldf2a3hqc1cqd5yvyfi1l0nji0hwn8lvidnjhc";
+      name = "kfind-22.08.1.tar.xz";
     };
   };
   kfloppy = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kfloppy-22.08.0.tar.xz";
-      sha256 = "1dcbi8q8irqh0plfmqf3zzc0qwvncsq4nqjl2780zp7mh0dmkxzy";
-      name = "kfloppy-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kfloppy-22.08.1.tar.xz";
+      sha256 = "1mb64yqrag7bvrdj4gh4vp58yw8362vpa4ga7rbbmiqllks4iy58";
+      name = "kfloppy-22.08.1.tar.xz";
     };
   };
   kfourinline = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kfourinline-22.08.0.tar.xz";
-      sha256 = "0jqnsml7g8l15b85ylvga0ibf0yccd1l373hhwmi7m927sx2h9rr";
-      name = "kfourinline-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kfourinline-22.08.1.tar.xz";
+      sha256 = "1ir3bbxfg07apykfryl8dsd5fdv0dnm2v3ni3qmmx1ap514qjq0a";
+      name = "kfourinline-22.08.1.tar.xz";
     };
   };
   kgeography = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kgeography-22.08.0.tar.xz";
-      sha256 = "0gip8z15kbb5kqm3qrcdxbmb2nla1dfbz3lfbav44nry951rzfaa";
-      name = "kgeography-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kgeography-22.08.1.tar.xz";
+      sha256 = "1ya4briidmypckncnrvzmh00zy2avybaray72003y08vg6jh1had";
+      name = "kgeography-22.08.1.tar.xz";
     };
   };
   kget = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kget-22.08.0.tar.xz";
-      sha256 = "0h84skrn7r657hnsb1kf8wk5dfyrfy1hplsq3fhmsvbvcdmk3fxh";
-      name = "kget-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kget-22.08.1.tar.xz";
+      sha256 = "13pya07hz0i596bk8jp6j3f24jllr9jbnpv3hr5k3nbnm6yyp8h2";
+      name = "kget-22.08.1.tar.xz";
     };
   };
   kgoldrunner = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kgoldrunner-22.08.0.tar.xz";
-      sha256 = "0xci7l5ng6gn1v2hxi1gi4hkz3raqz8r26mbsnsajv61ylxg3lxw";
-      name = "kgoldrunner-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kgoldrunner-22.08.1.tar.xz";
+      sha256 = "0hlqw2c25zdiybjzb9snv59l9ckwbm7ishhk1wrnnind0kdm9rxk";
+      name = "kgoldrunner-22.08.1.tar.xz";
     };
   };
   kgpg = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kgpg-22.08.0.tar.xz";
-      sha256 = "1zv5nzbqnng7xlqm56xgpi8s8k1hv5npanys3fy10dwaywyrd15x";
-      name = "kgpg-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kgpg-22.08.1.tar.xz";
+      sha256 = "1xs0w6lxwq3hzs8r1cwmygcjilbgwa8zpjxwj6zz1wmbg04gqk36";
+      name = "kgpg-22.08.1.tar.xz";
     };
   };
   khangman = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/khangman-22.08.0.tar.xz";
-      sha256 = "0lrh5gkqavwwbnsm7nxvzhbiq5l91rq8ald5cj4wkj0m316iyvrd";
-      name = "khangman-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/khangman-22.08.1.tar.xz";
+      sha256 = "12m15kpr32svmfzvfwvp2k0hcgb8i4i0mv37vc4x2ln4cjmz7p68";
+      name = "khangman-22.08.1.tar.xz";
     };
   };
   khelpcenter = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/khelpcenter-22.08.0.tar.xz";
-      sha256 = "1f0w7c1cnydqbdyiqviw1kbr7ha4bl590x8fnsdbv8xsaf6ysdqf";
-      name = "khelpcenter-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/khelpcenter-22.08.1.tar.xz";
+      sha256 = "14di37qndpk4caxcqnjfsvl8rjvjcnbf8mgmsb8bq34l01qzjfv6";
+      name = "khelpcenter-22.08.1.tar.xz";
     };
   };
   kidentitymanagement = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kidentitymanagement-22.08.0.tar.xz";
-      sha256 = "0yfrn8bvrqc6vlfr31vj0c3lwzhqjxc74035n5b0l28b2j19krh8";
-      name = "kidentitymanagement-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kidentitymanagement-22.08.1.tar.xz";
+      sha256 = "1h76c8k6lvf4dlh9awd4z71hkikm7x71760gljybd6fkygxpm992";
+      name = "kidentitymanagement-22.08.1.tar.xz";
     };
   };
   kig = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kig-22.08.0.tar.xz";
-      sha256 = "1armddz92qnhds59rh8jjk87v2lyd2gpiqk2w5hgna5ib53lp6bn";
-      name = "kig-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kig-22.08.1.tar.xz";
+      sha256 = "1zi0faypg4n3rh6w8cpnkdawcsk23h1cnxgw6nai39x9slv9lnqp";
+      name = "kig-22.08.1.tar.xz";
     };
   };
   kigo = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kigo-22.08.0.tar.xz";
-      sha256 = "16rq75pbvsrpff112pdyk18f5g33agrw1k7c85drvy7l4i7wsp71";
-      name = "kigo-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kigo-22.08.1.tar.xz";
+      sha256 = "1061fb5kllh7gsab82p6n8micy9f7wnlkzvbnf1wp1dcydb03qg8";
+      name = "kigo-22.08.1.tar.xz";
     };
   };
   killbots = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/killbots-22.08.0.tar.xz";
-      sha256 = "169fyrv4372bbjggjaamrxyzmzrxnxsp1vn1myja807c43jbvcrg";
-      name = "killbots-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/killbots-22.08.1.tar.xz";
+      sha256 = "1mw78a867kip26k92aqmi1yzpbx10bj1iqm63a6pwadyigzir83g";
+      name = "killbots-22.08.1.tar.xz";
     };
   };
   kimagemapeditor = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kimagemapeditor-22.08.0.tar.xz";
-      sha256 = "18y0d0i7bm02mzqcclpz0lvgb7d4niz357v25wzccdl714m420gn";
-      name = "kimagemapeditor-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kimagemapeditor-22.08.1.tar.xz";
+      sha256 = "09b8mn1kar5hghkd73vi3qjx4y0kr0dcsbsck52z2g1vlb3md8bc";
+      name = "kimagemapeditor-22.08.1.tar.xz";
     };
   };
   kimap = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kimap-22.08.0.tar.xz";
-      sha256 = "1vdgk7rm3k89ci86m8f1y1a17d86a9ii2bhca913dxpjw6qjqxmc";
-      name = "kimap-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kimap-22.08.1.tar.xz";
+      sha256 = "1a3wwzwlp0zsj4brhs22sygfxh65slikapa4iipxjw78mkwhiq8h";
+      name = "kimap-22.08.1.tar.xz";
     };
   };
   kio-extras = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kio-extras-22.08.0.tar.xz";
-      sha256 = "0gzna2ps2qd2js28c97kjpcbah7zz8n4s4932faggc2nz5z5wnyn";
-      name = "kio-extras-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kio-extras-22.08.1.tar.xz";
+      sha256 = "0f1hlmngx51ns46n0rdd1zzgl7cd21sm72v8rfw591v6wvhl1qc9";
+      name = "kio-extras-22.08.1.tar.xz";
     };
   };
   kio-gdrive = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kio-gdrive-22.08.0.tar.xz";
-      sha256 = "0x9pxvljci5qg4xagr54njmgabcxjmpx24qlg6ilmajg1f7jvmvp";
-      name = "kio-gdrive-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kio-gdrive-22.08.1.tar.xz";
+      sha256 = "19ms3siziyx0yf663p5s4vanqn80lx16l4yph4ymdby6bys3axii";
+      name = "kio-gdrive-22.08.1.tar.xz";
     };
   };
   kio-zeroconf = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kio-zeroconf-22.08.0.tar.xz";
-      sha256 = "122j340zav5wqha5cphrh1jizzs31s3bvf82w8dk4jrk7ymprcjs";
-      name = "kio-zeroconf-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kio-zeroconf-22.08.1.tar.xz";
+      sha256 = "19dpnxrlpqx94xn2z8w53nz89hn55favk50igf1vphxlm3c4xzli";
+      name = "kio-zeroconf-22.08.1.tar.xz";
     };
   };
   kipi-plugins = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kipi-plugins-22.08.0.tar.xz";
-      sha256 = "1rjiy57x18ivhqablgzxcba26gm67x11i7mg5gwzw9rbd5bnj0sn";
-      name = "kipi-plugins-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kipi-plugins-22.08.1.tar.xz";
+      sha256 = "14v56h5209jmpgwhhg57dnv7jyxi6j0nsvyjdihfw7swk69hp3hf";
+      name = "kipi-plugins-22.08.1.tar.xz";
     };
   };
   kirigami-gallery = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kirigami-gallery-22.08.0.tar.xz";
-      sha256 = "1j0hh33f7x0zibdpjqp9w9cxic2x7m08y0fscwh8ffwvimzkswhz";
-      name = "kirigami-gallery-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kirigami-gallery-22.08.1.tar.xz";
+      sha256 = "0nngnnmh6ywj3vndz76954l3abk51jfylrs76206ad7h6v50ly1s";
+      name = "kirigami-gallery-22.08.1.tar.xz";
     };
   };
   kiriki = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kiriki-22.08.0.tar.xz";
-      sha256 = "0gh9a50pmk4cyhy7h9yf2q56m7hi9fjizqldy0dg51gjs5249am0";
-      name = "kiriki-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kiriki-22.08.1.tar.xz";
+      sha256 = "0hjvyslw2qxf9sf6350mg2k8813rdq5wklh2q4p7dndq73k6ba97";
+      name = "kiriki-22.08.1.tar.xz";
     };
   };
   kiten = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kiten-22.08.0.tar.xz";
-      sha256 = "15mq6hm7m6nin45sx84w824nh7lraxw5rx2yhhrjlg2z80ij9sx9";
-      name = "kiten-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kiten-22.08.1.tar.xz";
+      sha256 = "1f208z37cx202wqpnviipd9vdgj9l3pwc33mxrpx2khv1yh3869q";
+      name = "kiten-22.08.1.tar.xz";
     };
   };
   kitinerary = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kitinerary-22.08.0.tar.xz";
-      sha256 = "1jrkh4b3azfh24frg4qg6qlgbshh038s41l0r5hknwj85hr5zlrg";
-      name = "kitinerary-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kitinerary-22.08.1.tar.xz";
+      sha256 = "1knxyn9imj4vfvsqya740l36d8sczj2fh35qfnqh88j5xjbhiys3";
+      name = "kitinerary-22.08.1.tar.xz";
     };
   };
   kjumpingcube = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kjumpingcube-22.08.0.tar.xz";
-      sha256 = "1pd5ji8wp1yjdad1q0spqg79mfi0syb8vv2syhav8n5mahkjfbyh";
-      name = "kjumpingcube-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kjumpingcube-22.08.1.tar.xz";
+      sha256 = "1s88s0z4j9d20lnfmf3zsn96hgvydghr9j2yycsbr7gk6s6wzp2l";
+      name = "kjumpingcube-22.08.1.tar.xz";
     };
   };
   kldap = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kldap-22.08.0.tar.xz";
-      sha256 = "042agvl62hpl7lazw77q58jbfbm4410r50nf2by8s1jn5kg0wkmv";
-      name = "kldap-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kldap-22.08.1.tar.xz";
+      sha256 = "0hqvf939d2sqb2frizw9pnhgpc8vi627882d30ssymw5p5nm58il";
+      name = "kldap-22.08.1.tar.xz";
     };
   };
   kleopatra = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kleopatra-22.08.0.tar.xz";
-      sha256 = "1nw8jlnqcha4hmchrqcf9z9na8lkywbq0b2jj5dnyinjaibzd1ig";
-      name = "kleopatra-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kleopatra-22.08.1.tar.xz";
+      sha256 = "1vay6cdrx1l7qyg0rrc7z7rwv1jjpwksqzadka7rpshfqhf3r9y8";
+      name = "kleopatra-22.08.1.tar.xz";
     };
   };
   klettres = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/klettres-22.08.0.tar.xz";
-      sha256 = "0wm5fg8l75kwb0cbm3qsdq3f0sdb3401184s6r0cxgiq8hlkrvfp";
-      name = "klettres-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/klettres-22.08.1.tar.xz";
+      sha256 = "1441smdlbx8vmpf98acclmbpsivbwzzi2fh8kca3ph4szz8jnq0i";
+      name = "klettres-22.08.1.tar.xz";
     };
   };
   klickety = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/klickety-22.08.0.tar.xz";
-      sha256 = "11d55hfhs5m87j91naj86wzqnikw0v0nbncd3j47r0spywyv52d0";
-      name = "klickety-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/klickety-22.08.1.tar.xz";
+      sha256 = "1mfwjcaq9bf41mfsfv6ycjf5a99xmx860bw4q3f6d5hay5wjif9f";
+      name = "klickety-22.08.1.tar.xz";
     };
   };
   klines = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/klines-22.08.0.tar.xz";
-      sha256 = "153ly2pxfb9n0s42c829vqcpddy0xignxmhkrfqiyxixfx11m8p9";
-      name = "klines-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/klines-22.08.1.tar.xz";
+      sha256 = "1hvmh0ycjb4vf4gamw4yzp5c4rvvxrb078iqq3h90jvczal8zd1j";
+      name = "klines-22.08.1.tar.xz";
     };
   };
   kmag = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kmag-22.08.0.tar.xz";
-      sha256 = "0fl11nm5j9487kc9wlg74mldfpcmxhzdp3qpxxxsbcm6sl1n18dr";
-      name = "kmag-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kmag-22.08.1.tar.xz";
+      sha256 = "09g1r88dbkzwv8imhxx0mfp0b3r7w68yn94iac2gsi461zwp3bzs";
+      name = "kmag-22.08.1.tar.xz";
     };
   };
   kmahjongg = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kmahjongg-22.08.0.tar.xz";
-      sha256 = "0hmq99sv0n3lwizfzr299gp8pz056c5zk5mg1i7im8s5kizp98r0";
-      name = "kmahjongg-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kmahjongg-22.08.1.tar.xz";
+      sha256 = "1qjjxblzspp874smg75d3xx3mkqjjvv61q7fydd7isp2q52kmwi6";
+      name = "kmahjongg-22.08.1.tar.xz";
     };
   };
   kmail = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kmail-22.08.0.tar.xz";
-      sha256 = "1ymv7z95k1v31pvaq678n9l873l3rb2ys8n1mxnng4sf0sqd4pkl";
-      name = "kmail-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kmail-22.08.1.tar.xz";
+      sha256 = "1q7d2jazc6792dhwxb2zx66bghdnn43sw6lvdg44a7d9zgik1qzb";
+      name = "kmail-22.08.1.tar.xz";
     };
   };
   kmail-account-wizard = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kmail-account-wizard-22.08.0.tar.xz";
-      sha256 = "03m8glx627kkyxgcpkvh667cxh78l0nw50cqxsrb5x9amhi02fm6";
-      name = "kmail-account-wizard-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kmail-account-wizard-22.08.1.tar.xz";
+      sha256 = "0mmlximx6406gwpg004dms3d8i76x0jxq3wngw0qfi7wl2irmk3b";
+      name = "kmail-account-wizard-22.08.1.tar.xz";
     };
   };
   kmailtransport = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kmailtransport-22.08.0.tar.xz";
-      sha256 = "0zsmhnvm1jpixj9nwl67ijaq62ywgq3v5zw7g6hb99vb1qc6pjr0";
-      name = "kmailtransport-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kmailtransport-22.08.1.tar.xz";
+      sha256 = "0hhd1m1kfagyiwwfmsxhpin5c25dsiwbzg188khppn6fp2dh79dg";
+      name = "kmailtransport-22.08.1.tar.xz";
     };
   };
   kmbox = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kmbox-22.08.0.tar.xz";
-      sha256 = "0lrw415691lfqv8igw6jsbzf4xqcq9xzf56j542q3wv1bxi1p399";
-      name = "kmbox-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kmbox-22.08.1.tar.xz";
+      sha256 = "0n49xqgyx40hml9554zvnycff26qki9fdy32awx9v9l8jbnrmm6p";
+      name = "kmbox-22.08.1.tar.xz";
     };
   };
   kmime = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kmime-22.08.0.tar.xz";
-      sha256 = "1ymcd443sk448wgyvqsw79nqznm72kq0gdl4s0mfwbwg2gd696x6";
-      name = "kmime-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kmime-22.08.1.tar.xz";
+      sha256 = "1vz5gw33ncc5lx8fx2nnp8ayxpdhfjwwx226gwa94vhxxkfcnmh4";
+      name = "kmime-22.08.1.tar.xz";
     };
   };
   kmines = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kmines-22.08.0.tar.xz";
-      sha256 = "190cmbkp00mzdsxnhgpb0pw5p2qcccn8k6lqf3ia81h5vhmbs9j6";
-      name = "kmines-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kmines-22.08.1.tar.xz";
+      sha256 = "019mgqf20ygmi0ibqjh4idw5ff8wmdxg82c4c3djljv6ir15i59i";
+      name = "kmines-22.08.1.tar.xz";
     };
   };
   kmix = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kmix-22.08.0.tar.xz";
-      sha256 = "0rqb647w60r0m1l1c9ag50rh1bl026apf6k8y7vqhvwfssmj9a25";
-      name = "kmix-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kmix-22.08.1.tar.xz";
+      sha256 = "1dmcch538vi0inxs6gv4va31g22255bb9c5rvpf81ivmjcsfczqd";
+      name = "kmix-22.08.1.tar.xz";
     };
   };
   kmousetool = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kmousetool-22.08.0.tar.xz";
-      sha256 = "1icrya0zicj06amb0gr26z2m4sq9vqvkxhpi0j4m7l0xj72k68vf";
-      name = "kmousetool-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kmousetool-22.08.1.tar.xz";
+      sha256 = "12gh8k4zmysw97n9dxn2158xcwn5s4wxmnj9x1kcfqi29p5pgjpn";
+      name = "kmousetool-22.08.1.tar.xz";
     };
   };
   kmouth = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kmouth-22.08.0.tar.xz";
-      sha256 = "0ia4i07gdgc2sa7s550xwj4ba2cw8kl4mfb1s65sy2g39s7c6m1d";
-      name = "kmouth-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kmouth-22.08.1.tar.xz";
+      sha256 = "0m5h0fiqvqjlip8pzxcmda0mzdaga7ymdqb0kwyiwprrn1f6bj0x";
+      name = "kmouth-22.08.1.tar.xz";
     };
   };
   kmplot = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kmplot-22.08.0.tar.xz";
-      sha256 = "1i7pxxzjykwcqi2fgyfddimvrfpan6wyrwv109va8nhah23h53lp";
-      name = "kmplot-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kmplot-22.08.1.tar.xz";
+      sha256 = "0aa7h9bf2pwnp1w2gaa7fxcrmqdi8zpmrrzhizdibmy3yvniagbg";
+      name = "kmplot-22.08.1.tar.xz";
     };
   };
   knavalbattle = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/knavalbattle-22.08.0.tar.xz";
-      sha256 = "1vnjl8zcq5fqd37gvy0l4623r5lzfjbdz90n2byxs41jypq2nvl7";
-      name = "knavalbattle-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/knavalbattle-22.08.1.tar.xz";
+      sha256 = "0ka1ciydyk8icwypq4kwd57hhgagj7knfrzlf3yjm2f033mwfy8c";
+      name = "knavalbattle-22.08.1.tar.xz";
     };
   };
   knetwalk = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/knetwalk-22.08.0.tar.xz";
-      sha256 = "1ywrjp1ffagyyqzwliqpansnw11vvaa0w7k7idqb923p2pqd23ah";
-      name = "knetwalk-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/knetwalk-22.08.1.tar.xz";
+      sha256 = "17l0mrp900r50s4xa6n3i9hcpp3xyk2pqfzgbaj2plbkgkx2mf5h";
+      name = "knetwalk-22.08.1.tar.xz";
     };
   };
   knights = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/knights-22.08.0.tar.xz";
-      sha256 = "16fz6l9dpsd3w7g3pxam2w2d3xlnz0ldqn4ss526ml7ndn4p3lqw";
-      name = "knights-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/knights-22.08.1.tar.xz";
+      sha256 = "0ilcswywgwfqp9nfd1na737258y6n882ni3k2259rh3gbv3rdwyi";
+      name = "knights-22.08.1.tar.xz";
     };
   };
   knotes = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/knotes-22.08.0.tar.xz";
-      sha256 = "12y0r2i62w9233xp2alcgdi39yw63sgrvziv1asrfrw106w5s0n6";
-      name = "knotes-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/knotes-22.08.1.tar.xz";
+      sha256 = "076rwgkwx67rn6z0mj0sj77h1jngcpbvrwka3ijg2309r9f2wg8h";
+      name = "knotes-22.08.1.tar.xz";
     };
   };
   kolf = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kolf-22.08.0.tar.xz";
-      sha256 = "00xki17sninfn0mcfz9i6vijbwb31hj8zrisgr4c46vqpv3mplqx";
-      name = "kolf-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kolf-22.08.1.tar.xz";
+      sha256 = "0mbgddjjakj41pmirsrjxz6845ps3jb5v581hhjrwnca96vix616";
+      name = "kolf-22.08.1.tar.xz";
     };
   };
   kollision = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kollision-22.08.0.tar.xz";
-      sha256 = "1x6xxdan276v3d6nkdi4b0i3g05a16jy0hfj5631q4v25w4pyw1y";
-      name = "kollision-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kollision-22.08.1.tar.xz";
+      sha256 = "1f35jqpvma701kxpgg1i5qi8f0jif3df0w7ja8x1j102q1h92xks";
+      name = "kollision-22.08.1.tar.xz";
     };
   };
   kolourpaint = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kolourpaint-22.08.0.tar.xz";
-      sha256 = "13ja5z17via16gwzxlcm5v1f1iy51lziazkj7jwpj4pm2abbizvv";
-      name = "kolourpaint-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kolourpaint-22.08.1.tar.xz";
+      sha256 = "02qny9r2h9g9arfwb5s0gcmydmmb0lblv37ngcfg5kjy4ila3j3s";
+      name = "kolourpaint-22.08.1.tar.xz";
     };
   };
   kompare = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kompare-22.08.0.tar.xz";
-      sha256 = "14sxxjpg3h021vkr5d5qrx7xrn4gfnjrljy9pkm1s31mycks8fn9";
-      name = "kompare-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kompare-22.08.1.tar.xz";
+      sha256 = "0qrj91vjpajx7qlx6fw05mppxsh3iw2jyvd115qn6l01jx08cw4m";
+      name = "kompare-22.08.1.tar.xz";
     };
   };
   konqueror = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/konqueror-22.08.0.tar.xz";
-      sha256 = "0vk23w07823dzr7nv8hzj6m1hlsyhzdf434ylml79jdv0h1wy4sa";
-      name = "konqueror-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/konqueror-22.08.1.tar.xz";
+      sha256 = "0qf113ji4479ymmbj2fgwpikmbsgssz1a4qdyavr2rahrzw4a4yz";
+      name = "konqueror-22.08.1.tar.xz";
     };
   };
   konquest = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/konquest-22.08.0.tar.xz";
-      sha256 = "1pjsd3cjfgjyirfvjm7l38785qhbrd47j3c7785drf1r8nvim8qa";
-      name = "konquest-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/konquest-22.08.1.tar.xz";
+      sha256 = "1gxg5h9bvnif8dkrq48a94yzpbf7gq0c3pz3ghz121m0qy6pq2nq";
+      name = "konquest-22.08.1.tar.xz";
     };
   };
   konsole = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/konsole-22.08.0.tar.xz";
-      sha256 = "1mji6nfq11jb5zmnwavadjxm8awgns13dr1gfakaxzyvczjmrk5v";
-      name = "konsole-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/konsole-22.08.1.tar.xz";
+      sha256 = "0091vi7ihqgrpvw77biccld450zgxkm00d8anx28pifdg54ra97i";
+      name = "konsole-22.08.1.tar.xz";
     };
   };
   kontact = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kontact-22.08.0.tar.xz";
-      sha256 = "0k29kln9fgchqf0z3cn11jcwpnfc3k8m346kb1pvl3m62l3graqw";
-      name = "kontact-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kontact-22.08.1.tar.xz";
+      sha256 = "0g86qkkqsi6scff17dgw5xv0vynfmzf37ahcfchc8wpy5f0h66jv";
+      name = "kontact-22.08.1.tar.xz";
     };
   };
   kontactinterface = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kontactinterface-22.08.0.tar.xz";
-      sha256 = "1j49s4jpddvvx6qfq07s9ajz858vzihs580kyhpjn1fdjgdcbsl3";
-      name = "kontactinterface-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kontactinterface-22.08.1.tar.xz";
+      sha256 = "0j7cck262j8z7m7fm55qa5i936x81ljn3cijrk5c5h881152h4fs";
+      name = "kontactinterface-22.08.1.tar.xz";
     };
   };
   kontrast = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kontrast-22.08.0.tar.xz";
-      sha256 = "076rs9wmk7km9jv7wvg0ryxpbl8kvmj90x1r8c3mirf37ba9vja6";
-      name = "kontrast-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kontrast-22.08.1.tar.xz";
+      sha256 = "03y3y5p29zx4nmqi7hp3abxq2n2bgwbz2knhn9vhl3im3ghp7lmp";
+      name = "kontrast-22.08.1.tar.xz";
     };
   };
   konversation = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/konversation-22.08.0.tar.xz";
-      sha256 = "10pddgmvx4npasyhry35n5q81izhfzyayc3f1ajkmcqgw51all0k";
-      name = "konversation-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/konversation-22.08.1.tar.xz";
+      sha256 = "0aa71wxznd4js9f653f2x72k4cbzpspbq5p0lzx8sk5xf31pl4kv";
+      name = "konversation-22.08.1.tar.xz";
     };
   };
   kopeninghours = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kopeninghours-22.08.0.tar.xz";
-      sha256 = "1fz2yzdp8i9f1j6faj7gxqv56ika559sr3hh1r2c0rfqcwdwznj8";
-      name = "kopeninghours-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kopeninghours-22.08.1.tar.xz";
+      sha256 = "03hslgx4zgg7gsnz2xhx4wnchvqfc5n8c6ihgwz3972fkxsjfdvq";
+      name = "kopeninghours-22.08.1.tar.xz";
     };
   };
   kopete = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kopete-22.08.0.tar.xz";
-      sha256 = "1pw65b7cfmzvcrpya74j64slk4r2am1ry0dp1c749llqmjdjknil";
-      name = "kopete-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kopete-22.08.1.tar.xz";
+      sha256 = "0r9pqfv0vndaz8x3f9x1ik4xa0mr9scjqnkp6v0jfcnnzmwagvwm";
+      name = "kopete-22.08.1.tar.xz";
     };
   };
   korganizer = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/korganizer-22.08.0.tar.xz";
-      sha256 = "0zzl4ji265353gihl1z5y7pfprs8gbdy82s7jhfkqbyivlac7hbf";
-      name = "korganizer-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/korganizer-22.08.1.tar.xz";
+      sha256 = "0pcyij50k96mrm9vkq0pzr7n0nrgy1d51zrcb3hly7fpl4gvkx4x";
+      name = "korganizer-22.08.1.tar.xz";
     };
   };
   kosmindoormap = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kosmindoormap-22.08.0.tar.xz";
-      sha256 = "15i4hmaw68cmv6s4bbvbn954q8v9bz2hb6ir8nbqxplqpgaawhkf";
-      name = "kosmindoormap-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kosmindoormap-22.08.1.tar.xz";
+      sha256 = "042axwxa1497snr8f0m6a61gl9ypdkvllnhnlw4h5ffah7yl5n3s";
+      name = "kosmindoormap-22.08.1.tar.xz";
     };
   };
   kpat = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kpat-22.08.0.tar.xz";
-      sha256 = "1rd98d83xwmqkrr58vp0zn36s9l37ymwkaswzjwy5i9rfdlzi8b6";
-      name = "kpat-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kpat-22.08.1.tar.xz";
+      sha256 = "1bmwha8smi6ibg4q7rbwrl5vzavgkg657h6wx0h1vr59w10vf90d";
+      name = "kpat-22.08.1.tar.xz";
     };
   };
   kpimtextedit = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kpimtextedit-22.08.0.tar.xz";
-      sha256 = "0zh93bf7g2afd379c81cwg3n6f0mvj9vzhgf82l4yfnl83m1b393";
-      name = "kpimtextedit-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kpimtextedit-22.08.1.tar.xz";
+      sha256 = "1dxdlspqssxnvha202bgh9yaszs77cph5qd9wcbd45xj07dqgbw1";
+      name = "kpimtextedit-22.08.1.tar.xz";
     };
   };
   kpkpass = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kpkpass-22.08.0.tar.xz";
-      sha256 = "112yqpdxvmcrrvbs38fy05685a54wpamgsjpn5c3a5hy35m01a3h";
-      name = "kpkpass-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kpkpass-22.08.1.tar.xz";
+      sha256 = "09l6c7nsgfnffgkm0yzjhsfkm79fv9izasislrlzdvca5xninrgb";
+      name = "kpkpass-22.08.1.tar.xz";
     };
   };
   kpmcore = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kpmcore-22.08.0.tar.xz";
-      sha256 = "0vig2wszlmjqqak56zybx7h06mcixsjh90cwgdj3g27nln2b9kas";
-      name = "kpmcore-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kpmcore-22.08.1.tar.xz";
+      sha256 = "1y28dnmbnkkjar4kl033fkmcnazgczc3pgdac2q1ry2hjzkcbnpa";
+      name = "kpmcore-22.08.1.tar.xz";
     };
   };
   kpublictransport = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kpublictransport-22.08.0.tar.xz";
-      sha256 = "11khg73lcwfs346laqvia3g6z6zrwa8vn1a5h51k3x5vwpm0cbr4";
-      name = "kpublictransport-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kpublictransport-22.08.1.tar.xz";
+      sha256 = "0z7zyyiq4815m74s6p841k1c4pxbrss7hnkag8kr5qa3q4264kg9";
+      name = "kpublictransport-22.08.1.tar.xz";
     };
   };
   kqtquickcharts = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kqtquickcharts-22.08.0.tar.xz";
-      sha256 = "0har9xd0s22nh685zmr9vvjyr3ddwi19hy30jd43x504f8304v5f";
-      name = "kqtquickcharts-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kqtquickcharts-22.08.1.tar.xz";
+      sha256 = "0x92wgw2ghafwy1bpdl2nfwxr2vqmdjgqljszhhlx3hys500zbr8";
+      name = "kqtquickcharts-22.08.1.tar.xz";
     };
   };
   krdc = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/krdc-22.08.0.tar.xz";
-      sha256 = "0rsw54gsqr60y67ja5rnhf5cy9scvq8gq85ddv6rw5yz92mzxwwc";
-      name = "krdc-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/krdc-22.08.1.tar.xz";
+      sha256 = "04mr75qxjnwxxycarmlvhgv05rkqwmb6y8g1c8ssqppafnknf006";
+      name = "krdc-22.08.1.tar.xz";
     };
   };
   kreversi = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kreversi-22.08.0.tar.xz";
-      sha256 = "1vdq7959v9iccvwd007qh68hrq1qljda9phlzv2s9qhm8x4b29c0";
-      name = "kreversi-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kreversi-22.08.1.tar.xz";
+      sha256 = "00wp7nhvkpz0vq41kjhnnbb8mxh56sy50fmvigjqcckb269gqlkl";
+      name = "kreversi-22.08.1.tar.xz";
     };
   };
   krfb = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/krfb-22.08.0.tar.xz";
-      sha256 = "012bjqkf96zq1lnga1xk5vqzl0hj4a3m4kqnvz5jwyx0b4apb8yy";
-      name = "krfb-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/krfb-22.08.1.tar.xz";
+      sha256 = "17bb7dmp1xzmxk3hm2jf6ag4vz8plhkpxsvij9nhqvib17i5qas5";
+      name = "krfb-22.08.1.tar.xz";
     };
   };
   kross-interpreters = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kross-interpreters-22.08.0.tar.xz";
-      sha256 = "1f616zzdgi4iqidj85sq468idchhad9f7db8jxx7wly48pwfzmlh";
-      name = "kross-interpreters-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kross-interpreters-22.08.1.tar.xz";
+      sha256 = "0kkk9k8fxrxy8xh5pxh8zvn23b04vyml5w15x7hwx2g3w2gizn5r";
+      name = "kross-interpreters-22.08.1.tar.xz";
     };
   };
   kruler = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kruler-22.08.0.tar.xz";
-      sha256 = "0686129fnyjhkg5kj39b9dqwxkg3988hcsvp9ir5mxxschinh2vq";
-      name = "kruler-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kruler-22.08.1.tar.xz";
+      sha256 = "02fi07ygl9i6r5r9xa8zknh2rd6d7mw4drayz8sw8bpdbg418lwf";
+      name = "kruler-22.08.1.tar.xz";
     };
   };
   ksanecore = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/ksanecore-22.08.0.tar.xz";
-      sha256 = "17r0yxji190vyzc1bilm9563igsjrdjm874p7ql13z4nfdzf0jkz";
-      name = "ksanecore-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/ksanecore-22.08.1.tar.xz";
+      sha256 = "1rfj36d95g6yynr2f1jvdw50waliajzpj2ralvnn2afq6fk7mjzm";
+      name = "ksanecore-22.08.1.tar.xz";
     };
   };
   kshisen = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kshisen-22.08.0.tar.xz";
-      sha256 = "19jv90vj1z0rwjiqc0zhqlmypzx7wi5g507rgihvx7c6agfdq7mx";
-      name = "kshisen-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kshisen-22.08.1.tar.xz";
+      sha256 = "0plhf018x1lzpgalkgbp4cc9ymgrhm1p9bx9ghrxq0nclyl4pg6d";
+      name = "kshisen-22.08.1.tar.xz";
     };
   };
   ksirk = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/ksirk-22.08.0.tar.xz";
-      sha256 = "0pdz09w206lrb0v0i2i4glvq9sly20asxcijkz6sp9xj8jvh0zp1";
-      name = "ksirk-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/ksirk-22.08.1.tar.xz";
+      sha256 = "1rl1517jinnmbq1khjy2bvv6jd9llhfmaq7n91iq80ccg58hrncb";
+      name = "ksirk-22.08.1.tar.xz";
     };
   };
   ksmtp = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/ksmtp-22.08.0.tar.xz";
-      sha256 = "0dsibgmhpbxmn4307yqqw5vbasip66pxp846gr9ixn09r9p2b29z";
-      name = "ksmtp-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/ksmtp-22.08.1.tar.xz";
+      sha256 = "13ybnr39pim3r83p56wj98fwj0yk1rspd9g24a8d0qykmnbx57l3";
+      name = "ksmtp-22.08.1.tar.xz";
     };
   };
   ksnakeduel = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/ksnakeduel-22.08.0.tar.xz";
-      sha256 = "1as0xrj0drdyh2ys57m2qwsrw63c6ml44013lwhnr2mcc310qpqv";
-      name = "ksnakeduel-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/ksnakeduel-22.08.1.tar.xz";
+      sha256 = "07qfrhxnsrv96x97lqbm0pm4wgvc0v3lrlgddaz7srk0b157yqrz";
+      name = "ksnakeduel-22.08.1.tar.xz";
     };
   };
   kspaceduel = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kspaceduel-22.08.0.tar.xz";
-      sha256 = "1bfskv91szml7wx6d3gzgaa0da5nqrasfgd3si869xx16fjx02wz";
-      name = "kspaceduel-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kspaceduel-22.08.1.tar.xz";
+      sha256 = "155syd31vmj6rjlhkpscy8fszinx5b5gv0vjlapg9l48cvv1hrwa";
+      name = "kspaceduel-22.08.1.tar.xz";
     };
   };
   ksquares = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/ksquares-22.08.0.tar.xz";
-      sha256 = "15hc1lly1v6a60sd7yiqp0jprfz95mhf6hfmn2i5rqfq1cs5fm7s";
-      name = "ksquares-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/ksquares-22.08.1.tar.xz";
+      sha256 = "1xp7kc8x2624p67wl13s5sayw7xf0d44jzl6x03wd80lsckji9rm";
+      name = "ksquares-22.08.1.tar.xz";
     };
   };
   ksudoku = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/ksudoku-22.08.0.tar.xz";
-      sha256 = "0vkvrvk1bi4rmygfswg1l2lxy7mywrba34nsq6dapraf1ak9nflh";
-      name = "ksudoku-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/ksudoku-22.08.1.tar.xz";
+      sha256 = "0afhffdly2233a3gzlslwybsyiww1zgx6gf94j43rl9jskwr2hn4";
+      name = "ksudoku-22.08.1.tar.xz";
     };
   };
   ksystemlog = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/ksystemlog-22.08.0.tar.xz";
-      sha256 = "00qvsjh4awrp0c9kcy0byz4mkfkb7bs2dd5d9izhn8dd8r80i22r";
-      name = "ksystemlog-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/ksystemlog-22.08.1.tar.xz";
+      sha256 = "0k1n5804j4bgh0bd87dcx3rbw328ih0dzzwjqk7c08vf5pwyibcy";
+      name = "ksystemlog-22.08.1.tar.xz";
     };
   };
   kteatime = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kteatime-22.08.0.tar.xz";
-      sha256 = "0wxh6ywzkm5w43h0h96ydvk168mjb0887qi0yxnflwdqpf8r4abj";
-      name = "kteatime-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kteatime-22.08.1.tar.xz";
+      sha256 = "0mgvncr9pvmgwkzn9vfi8zcf40bdncn2j781gfnsv2blpz96mahz";
+      name = "kteatime-22.08.1.tar.xz";
     };
   };
   ktimer = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/ktimer-22.08.0.tar.xz";
-      sha256 = "1da2h4ayfiql23vsfnc0gx149hlivikfzb9fm6vac694dm3fsi2s";
-      name = "ktimer-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/ktimer-22.08.1.tar.xz";
+      sha256 = "0nplfpxws178r7lrvr24pf2gxw387h9s91gmqfbf8zrk4pcqsr22";
+      name = "ktimer-22.08.1.tar.xz";
     };
   };
   ktnef = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/ktnef-22.08.0.tar.xz";
-      sha256 = "04smqz0chlx9m66pa6jdbzvp0mb1kdxpl5bcp2njk5dkx7h8dflk";
-      name = "ktnef-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/ktnef-22.08.1.tar.xz";
+      sha256 = "05rcs0m4dr4p4wxigcnhjmmp15nlf36ka85v8b8gd8630v61w6y6";
+      name = "ktnef-22.08.1.tar.xz";
     };
   };
   ktorrent = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/ktorrent-22.08.0.tar.xz";
-      sha256 = "197cpqj4vwsn1wc2arprf6zpag7g36krnkml0xvhhmb6xpllg0rx";
-      name = "ktorrent-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/ktorrent-22.08.1.tar.xz";
+      sha256 = "1din8qkjhq8nx20g1v2ib4zb7yj63qps3y18lbcdxqbdx6hx7pw2";
+      name = "ktorrent-22.08.1.tar.xz";
     };
   };
   ktouch = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/ktouch-22.08.0.tar.xz";
-      sha256 = "158p2z5kcxlg3mrw2nc6qx5qbcjc1rr34yhnmc37gay0yvcds2r9";
-      name = "ktouch-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/ktouch-22.08.1.tar.xz";
+      sha256 = "023vsrxz19z0jy04fnknp9mwqf06rcizn5vwdbl5lzicj5dkmwws";
+      name = "ktouch-22.08.1.tar.xz";
     };
   };
   ktp-accounts-kcm = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/ktp-accounts-kcm-22.08.0.tar.xz";
-      sha256 = "0il64ys0dfr0kzj5as7vzggcf702h4545icfip5q8ik3dpsa47w7";
-      name = "ktp-accounts-kcm-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/ktp-accounts-kcm-22.08.1.tar.xz";
+      sha256 = "0a6ij11wpz4j9g1sajxm6hrwyyzindkn23ri5qh1q7y2frml3c2l";
+      name = "ktp-accounts-kcm-22.08.1.tar.xz";
     };
   };
   ktp-approver = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/ktp-approver-22.08.0.tar.xz";
-      sha256 = "1y1g6q41yh6kizqmz2ka7n755h8zz44icq4dy9hy19263hnqmhj3";
-      name = "ktp-approver-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/ktp-approver-22.08.1.tar.xz";
+      sha256 = "15m4y01vq3xkw9n1cww19p1ccqjaq4jsyxnkh7xmw7ivwjmqr96h";
+      name = "ktp-approver-22.08.1.tar.xz";
     };
   };
   ktp-auth-handler = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/ktp-auth-handler-22.08.0.tar.xz";
-      sha256 = "1iwclkvvgh211jdmxsivi4k1g1ip20kxd34lx33llgbyjsdkqjrd";
-      name = "ktp-auth-handler-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/ktp-auth-handler-22.08.1.tar.xz";
+      sha256 = "1ssrpgx8lb1926l5a52y7gr8k5vndrjn89hmghqzhc5gs7f4blzp";
+      name = "ktp-auth-handler-22.08.1.tar.xz";
     };
   };
   ktp-call-ui = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/ktp-call-ui-22.08.0.tar.xz";
-      sha256 = "057d6hk9ci683hd9gf8lzjvq4mqsh7rslgi6c3cp49pfcpkb1y30";
-      name = "ktp-call-ui-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/ktp-call-ui-22.08.1.tar.xz";
+      sha256 = "1k7jk9fcxl829d09lbri1filr9jk5fii5n53jc7sfmwyzksdi5s8";
+      name = "ktp-call-ui-22.08.1.tar.xz";
     };
   };
   ktp-common-internals = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/ktp-common-internals-22.08.0.tar.xz";
-      sha256 = "1a2ryscpgn45l9wivc4zzwqflvv2q6d1qj7hqndbk9l2wiinvl49";
-      name = "ktp-common-internals-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/ktp-common-internals-22.08.1.tar.xz";
+      sha256 = "15hwf04bhay16zpfznylnvz36bfklq7aydpq1ss66cszgrnc82yk";
+      name = "ktp-common-internals-22.08.1.tar.xz";
     };
   };
   ktp-contact-list = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/ktp-contact-list-22.08.0.tar.xz";
-      sha256 = "0is8b7yh5s0521ribfc9jj3jbax00625kaii67gjp674ss1a4ngc";
-      name = "ktp-contact-list-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/ktp-contact-list-22.08.1.tar.xz";
+      sha256 = "1svbqqzxamv5zr9aal7556sfykvr898x9p1kyh6523dcbj360r3w";
+      name = "ktp-contact-list-22.08.1.tar.xz";
     };
   };
   ktp-contact-runner = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/ktp-contact-runner-22.08.0.tar.xz";
-      sha256 = "1fw2z131dpscbr97nr8znbsv3d7rf25g63l4afybpjhxqh6cawp5";
-      name = "ktp-contact-runner-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/ktp-contact-runner-22.08.1.tar.xz";
+      sha256 = "0fb36v47vh6gsk8zcmrk0qfzdxbdvd7pvh4zl6cbw16xrn5h7lsr";
+      name = "ktp-contact-runner-22.08.1.tar.xz";
     };
   };
   ktp-desktop-applets = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/ktp-desktop-applets-22.08.0.tar.xz";
-      sha256 = "0pqjrx9vzf2bdbj8iav89bppdx6fnczpjg3h9h0cpsazwb9jbp9s";
-      name = "ktp-desktop-applets-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/ktp-desktop-applets-22.08.1.tar.xz";
+      sha256 = "179nb7b72nl6vxlqy2s3s06n0nlnhl0dn9java2kslf0197sy71y";
+      name = "ktp-desktop-applets-22.08.1.tar.xz";
     };
   };
   ktp-filetransfer-handler = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/ktp-filetransfer-handler-22.08.0.tar.xz";
-      sha256 = "008pknj0fb9scb6anbfc7yr9xy1g8kb8bpixv0vq6pnli39n9915";
-      name = "ktp-filetransfer-handler-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/ktp-filetransfer-handler-22.08.1.tar.xz";
+      sha256 = "08bs3sarjbrx180vjjr2z0d5r95i2vdmnry65b84nnxykmclaspf";
+      name = "ktp-filetransfer-handler-22.08.1.tar.xz";
     };
   };
   ktp-kded-module = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/ktp-kded-module-22.08.0.tar.xz";
-      sha256 = "0mkwcvs1ps29hhksxz4kwlkxmnrmql2934rf63d6q4s39a32l6ab";
-      name = "ktp-kded-module-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/ktp-kded-module-22.08.1.tar.xz";
+      sha256 = "0yx1nr9lzijbiz47ni3livzazzapp9bxj14jnl9jczlgi4sq94q3";
+      name = "ktp-kded-module-22.08.1.tar.xz";
     };
   };
   ktp-send-file = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/ktp-send-file-22.08.0.tar.xz";
-      sha256 = "1kw53mvihjch29lf7dcdk31h55qh6zl3xdrl1a8v8xkyypi701jn";
-      name = "ktp-send-file-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/ktp-send-file-22.08.1.tar.xz";
+      sha256 = "19wdffn4ylf3sx0cl8sbccnmi78finms52ncjbkfb5akg6hl6sq4";
+      name = "ktp-send-file-22.08.1.tar.xz";
     };
   };
   ktp-text-ui = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/ktp-text-ui-22.08.0.tar.xz";
-      sha256 = "01aqp00gcm696bbd4gzgj3nf0zxvjiv95k1gav5n25z64ncxbhld";
-      name = "ktp-text-ui-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/ktp-text-ui-22.08.1.tar.xz";
+      sha256 = "1sh5b4vk4lwngka328651mqr19ypip6f0wnqc74ymcf6n62v6wsf";
+      name = "ktp-text-ui-22.08.1.tar.xz";
     };
   };
   ktuberling = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/ktuberling-22.08.0.tar.xz";
-      sha256 = "07164nd4xd4nzb8blxxcp6706azf0g99h4ypyq4lyjl5iplyw7cz";
-      name = "ktuberling-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/ktuberling-22.08.1.tar.xz";
+      sha256 = "1rgh0bkm6hm1wg2bsh6y59pbdwvlj8ps32hympazfav8njy3skqf";
+      name = "ktuberling-22.08.1.tar.xz";
     };
   };
   kturtle = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kturtle-22.08.0.tar.xz";
-      sha256 = "0h9si8dq9wxrl827xp487brxfh8py1h45dijlv4r7mm0skz88hyc";
-      name = "kturtle-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kturtle-22.08.1.tar.xz";
+      sha256 = "0419wwrmlg2b7zrgkss1wv22q7wlbic0gx84iybzwhn62vfhggq6";
+      name = "kturtle-22.08.1.tar.xz";
     };
   };
   kubrick = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kubrick-22.08.0.tar.xz";
-      sha256 = "01gp74p65hcrg21084zbk08yihjwszfqp85z1j738djq89mam5fr";
-      name = "kubrick-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kubrick-22.08.1.tar.xz";
+      sha256 = "14r7jznfgn9q71ldbf1nrdmy8l15lcclcvra7g515b94cxx7kbp9";
+      name = "kubrick-22.08.1.tar.xz";
     };
   };
   kwalletmanager = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kwalletmanager-22.08.0.tar.xz";
-      sha256 = "175w8blvl70nx7708ggkhyw7v9vp4nc2vgfl2gjd1g5hd0rb1zfn";
-      name = "kwalletmanager-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kwalletmanager-22.08.1.tar.xz";
+      sha256 = "1d07z1dmkz5h7amixp9d8cwpzgd3zm58gw8d9qax53zk0qh4a3n0";
+      name = "kwalletmanager-22.08.1.tar.xz";
     };
   };
   kwave = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kwave-22.08.0.tar.xz";
-      sha256 = "0rn6ikbfl6fcxrb49ch8pcxrfj5wq9i17iabshc7r2179srwiwag";
-      name = "kwave-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kwave-22.08.1.tar.xz";
+      sha256 = "0a0cmpvp1s70c1fhrqhdzqhzdx2bsvgnkjdhyrggmj61iflkb5gh";
+      name = "kwave-22.08.1.tar.xz";
     };
   };
   kwordquiz = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/kwordquiz-22.08.0.tar.xz";
-      sha256 = "1hb4zvys2pk7jba3r5gyk9az3h6f2l0ggpbdvm5i01krkjmmrr6q";
-      name = "kwordquiz-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/kwordquiz-22.08.1.tar.xz";
+      sha256 = "0vv60gdy6l5ysaxf7qwacsbjv689g2qa414hfxn54zbrq5lgdah1";
+      name = "kwordquiz-22.08.1.tar.xz";
     };
   };
   libgravatar = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/libgravatar-22.08.0.tar.xz";
-      sha256 = "1q4nmr4iz0jgw9fq3xnz5fw1wvslx538x6ds1k5ddavhwjz8j0zx";
-      name = "libgravatar-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/libgravatar-22.08.1.tar.xz";
+      sha256 = "1yhmxl2gqwrn5flr5qm56aqg6rgmqbgcr3pyb4d0vshdfksjr4rc";
+      name = "libgravatar-22.08.1.tar.xz";
     };
   };
   libkcddb = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/libkcddb-22.08.0.tar.xz";
-      sha256 = "0rgw1c9ygpdas7ihwggi94kqdkap37lanw207dcsny896gy9c4wy";
-      name = "libkcddb-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/libkcddb-22.08.1.tar.xz";
+      sha256 = "129qm4hz48fq7s573zgnm0zl9z887zc4lx1znqfbbpj53igd1xm0";
+      name = "libkcddb-22.08.1.tar.xz";
     };
   };
   libkcompactdisc = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/libkcompactdisc-22.08.0.tar.xz";
-      sha256 = "0f6zij81d4j1hfidpbrllkdv4g3mckv6s3ngnsr3fblypaicp60j";
-      name = "libkcompactdisc-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/libkcompactdisc-22.08.1.tar.xz";
+      sha256 = "12lw9dmp7sj3f6zdqw9hlxy7an4vj4lbli888456h8sfxq3ydd4z";
+      name = "libkcompactdisc-22.08.1.tar.xz";
     };
   };
   libkdcraw = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/libkdcraw-22.08.0.tar.xz";
-      sha256 = "1kxn0zfayi8yimw7bcq35fkf0rsar5zd8372ralg8396xwxh9b9a";
-      name = "libkdcraw-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/libkdcraw-22.08.1.tar.xz";
+      sha256 = "12w48dz0s0k5qn029kzp8qbz06kqn9hpxsq00bj5q99ir1lzf3hf";
+      name = "libkdcraw-22.08.1.tar.xz";
     };
   };
   libkdegames = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/libkdegames-22.08.0.tar.xz";
-      sha256 = "107dp3sq020i1mlbf8w6w1y49ixqx7ggf8ryn7j51pmqyqyq61db";
-      name = "libkdegames-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/libkdegames-22.08.1.tar.xz";
+      sha256 = "1aihbha073fw2bxmdk4l768716kvrlyjd72x2nfx0vvr0ngc5wx9";
+      name = "libkdegames-22.08.1.tar.xz";
     };
   };
   libkdepim = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/libkdepim-22.08.0.tar.xz";
-      sha256 = "0jrb8m6d17i2ccamcxzaj08c0af4ng8z18430116avsldxywz7ck";
-      name = "libkdepim-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/libkdepim-22.08.1.tar.xz";
+      sha256 = "07ihnps983x3sp74yq5glsq3h3jw4k80mnc4xxzm6ps2vgswah12";
+      name = "libkdepim-22.08.1.tar.xz";
     };
   };
   libkeduvocdocument = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/libkeduvocdocument-22.08.0.tar.xz";
-      sha256 = "1ic8agzkz832dgs494f2411r99qbppkikdhkwiji1sjbw0v62gdj";
-      name = "libkeduvocdocument-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/libkeduvocdocument-22.08.1.tar.xz";
+      sha256 = "0f99xqhz1rk0m2mw7n2jxbx4iv2a9mlr87q9fj1b607i2sg119bz";
+      name = "libkeduvocdocument-22.08.1.tar.xz";
     };
   };
   libkexiv2 = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/libkexiv2-22.08.0.tar.xz";
-      sha256 = "0ak2p7z95fffxlj7py74cy2qjbwqfjmv81mw0ardbps3ndcsfkgr";
-      name = "libkexiv2-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/libkexiv2-22.08.1.tar.xz";
+      sha256 = "0iwpy79ppv4bbsqrszp9kmghgjvkl13gdpnafsbikh4wy1ch4cv9";
+      name = "libkexiv2-22.08.1.tar.xz";
     };
   };
   libkgapi = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/libkgapi-22.08.0.tar.xz";
-      sha256 = "0fhrw80d1z1vj7vp6f9d9hncglww0s9jik16z5iqbgdmffjnx0zd";
-      name = "libkgapi-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/libkgapi-22.08.1.tar.xz";
+      sha256 = "065441mbl67wyp4nz03jdygkn5wmnmkj4fiql4mnq99k2v80y0ka";
+      name = "libkgapi-22.08.1.tar.xz";
     };
   };
   libkipi = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/libkipi-22.08.0.tar.xz";
-      sha256 = "0rdahb2cl7wdv2mdaanlnydp15dgi0sxfhmrjymlnmpgw15w2dh0";
-      name = "libkipi-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/libkipi-22.08.1.tar.xz";
+      sha256 = "14pywsi08p94hkk48iynlk7g36lch6ljqq80xmi8rpdh8zsmsg86";
+      name = "libkipi-22.08.1.tar.xz";
     };
   };
   libkleo = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/libkleo-22.08.0.tar.xz";
-      sha256 = "1f356dhks3ayxrz28sav68hf5d8xrn64ybqpfmw7zsqy0c7hrwxi";
-      name = "libkleo-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/libkleo-22.08.1.tar.xz";
+      sha256 = "05ypgrwynm1hr32hj35faj3sxabi46x8slnbs3pxwz2f2z2ry58a";
+      name = "libkleo-22.08.1.tar.xz";
     };
   };
   libkmahjongg = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/libkmahjongg-22.08.0.tar.xz";
-      sha256 = "1raxwnh6b20k11hiv3mx87m3q3r24nv95dan2vb7yaynnj2f0qzh";
-      name = "libkmahjongg-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/libkmahjongg-22.08.1.tar.xz";
+      sha256 = "0ilviq0lvnqf9fi32r3jqapf4zhciy4fb900005zs32vqpbk6v31";
+      name = "libkmahjongg-22.08.1.tar.xz";
     };
   };
   libkomparediff2 = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/libkomparediff2-22.08.0.tar.xz";
-      sha256 = "1s7d1c19hfdknfkh4nhbg2fspcvavhp4bfx5yki25r89v691r12x";
-      name = "libkomparediff2-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/libkomparediff2-22.08.1.tar.xz";
+      sha256 = "0hjxxhfv0ds05l821avq787sfdy0afr595xx266c20x8fxgm6kv9";
+      name = "libkomparediff2-22.08.1.tar.xz";
     };
   };
   libksane = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/libksane-22.08.0.tar.xz";
-      sha256 = "12v5hfx40x66h7lrxp0z0dgwgl9fi3z04gi9y7jjqkd64r2655ng";
-      name = "libksane-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/libksane-22.08.1.tar.xz";
+      sha256 = "1m9jx3k2k0p7n4s4w1czlxhlxqsrsghk8da40arbkqmpal93j8yn";
+      name = "libksane-22.08.1.tar.xz";
     };
   };
   libksieve = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/libksieve-22.08.0.tar.xz";
-      sha256 = "1nrmcvrgrm5v2dra9vrcichfmiphdw9c3g7xn8f37q4085xah1kv";
-      name = "libksieve-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/libksieve-22.08.1.tar.xz";
+      sha256 = "1ia1gjx8x9ym3dml3y403kif50jhcsrqmhivn3j5yxf8abc3rnk6";
+      name = "libksieve-22.08.1.tar.xz";
     };
   };
   libktorrent = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/libktorrent-22.08.0.tar.xz";
-      sha256 = "1zkd0bbl33718w11g3xx7043p662srqz5yjzlkmksilr8swxw56y";
-      name = "libktorrent-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/libktorrent-22.08.1.tar.xz";
+      sha256 = "0gsmvblszsvwp6dpyax36ahd2n5bqbbv49zfnq8x8h5fpaf415db";
+      name = "libktorrent-22.08.1.tar.xz";
     };
   };
   lokalize = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/lokalize-22.08.0.tar.xz";
-      sha256 = "0sp555i2i0z246hnd9rqcfkz8impadiiaw7f2iqyh64617gn409x";
-      name = "lokalize-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/lokalize-22.08.1.tar.xz";
+      sha256 = "0gmnis0b1628b5429s8mgd8y9kxdxx466k5xpw2634phrgc0i19c";
+      name = "lokalize-22.08.1.tar.xz";
     };
   };
   lskat = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/lskat-22.08.0.tar.xz";
-      sha256 = "0mbixqg8z0qccwfggfkgrpm58ic8kj29y91c47k6g464m48flqps";
-      name = "lskat-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/lskat-22.08.1.tar.xz";
+      sha256 = "08ijscnvm0dywnjahzrpnicjnh5gb1l8cwzac4qh42pj7hds1mzc";
+      name = "lskat-22.08.1.tar.xz";
     };
   };
   mailcommon = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/mailcommon-22.08.0.tar.xz";
-      sha256 = "1baxhfcmrp5l5x77jq7bd4zc0f6wvc7swxw705cknz6gp0ldjzq9";
-      name = "mailcommon-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/mailcommon-22.08.1.tar.xz";
+      sha256 = "1lpnfcj2p58lhgcjg6ray5b9ygz7gpb8xh8qkakn4m7cpjhgcj5j";
+      name = "mailcommon-22.08.1.tar.xz";
     };
   };
   mailimporter = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/mailimporter-22.08.0.tar.xz";
-      sha256 = "0w7z4wy2ak69xm5d21ghfslagir08zsbbhg7760qpkcv5bkcqpz0";
-      name = "mailimporter-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/mailimporter-22.08.1.tar.xz";
+      sha256 = "1k7gwagcvhj733c48ayxwi1gf37y6w5g6n2b9fknhfs40kqpdri9";
+      name = "mailimporter-22.08.1.tar.xz";
     };
   };
   marble = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/marble-22.08.0.tar.xz";
-      sha256 = "0vmbzb8496z23hh33bg8v79hvhs06ywpbq3hd2n76kwd0xvqma02";
-      name = "marble-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/marble-22.08.1.tar.xz";
+      sha256 = "1ry3svfbj2frbbfiix77p8822w48ayf5jkmrz8lagayqqvah7dlh";
+      name = "marble-22.08.1.tar.xz";
     };
   };
   markdownpart = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/markdownpart-22.08.0.tar.xz";
-      sha256 = "1c4p8cq605sh2ryvpp7yqbi0qfrc8aw6mbpkw2xsi20z89x33irw";
-      name = "markdownpart-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/markdownpart-22.08.1.tar.xz";
+      sha256 = "0v4lkzd7hmb7gzxscr02pcsd13bsnvyvd5k0l4s3lzyb0ik3ygb3";
+      name = "markdownpart-22.08.1.tar.xz";
     };
   };
   mbox-importer = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/mbox-importer-22.08.0.tar.xz";
-      sha256 = "16icnri9967mhzf6rc28qkx9kzc3cvjjr3sz9bs3wx9z8a9rxqx2";
-      name = "mbox-importer-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/mbox-importer-22.08.1.tar.xz";
+      sha256 = "1lcjybmjwkvfsldfrr6fqxc93plch65q3qsz8ccig0j3ar2msi66";
+      name = "mbox-importer-22.08.1.tar.xz";
     };
   };
   messagelib = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/messagelib-22.08.0.tar.xz";
-      sha256 = "0xyrwqqinrzr7i9c64rnnahlkm88jjf85n7z20bzdvr1cq1y5b0l";
-      name = "messagelib-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/messagelib-22.08.1.tar.xz";
+      sha256 = "0xq1a064g3h3igrqanfald9n21nnrsg16a4kmn9vn1k03qv1vlp2";
+      name = "messagelib-22.08.1.tar.xz";
     };
   };
   minuet = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/minuet-22.08.0.tar.xz";
-      sha256 = "1bxwbh6bwwcf5ffjqx7x2jz57jzdj19mj2hc89a0fa31914b4wwa";
-      name = "minuet-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/minuet-22.08.1.tar.xz";
+      sha256 = "1r4c057d5pqmk5gzd2abpf15471vfx65m57ssjgi2pwbql95frkr";
+      name = "minuet-22.08.1.tar.xz";
     };
   };
   okular = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/okular-22.08.0.tar.xz";
-      sha256 = "1dszyi6m37b3jdk6pxdahh33dqqyxqgrc603mkll7428z9f3ih3j";
-      name = "okular-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/okular-22.08.1.tar.xz";
+      sha256 = "0f98kfsb6sirpym27j2wwz4qr4p5vl4pbnckxd3gmgyfpz8mszln";
+      name = "okular-22.08.1.tar.xz";
     };
   };
   palapeli = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/palapeli-22.08.0.tar.xz";
-      sha256 = "1jcg6s2f26lshqnpnlb41hxhjns811drv2h5sqvmvd463s131mcv";
-      name = "palapeli-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/palapeli-22.08.1.tar.xz";
+      sha256 = "0gz3wsl0896wn5mfrm2dyvgxqsqkwbs28vgnf2lwndj8gljvkm9z";
+      name = "palapeli-22.08.1.tar.xz";
     };
   };
   parley = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/parley-22.08.0.tar.xz";
-      sha256 = "05xamssa940gna6gq891q5ckq0i64a925sbvz83y60fxlx7zm355";
-      name = "parley-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/parley-22.08.1.tar.xz";
+      sha256 = "1ri4vz1a3v0baxdwg4krn5j9wmndjbxp33p7j2d9ksxiawipma99";
+      name = "parley-22.08.1.tar.xz";
     };
   };
   partitionmanager = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/partitionmanager-22.08.0.tar.xz";
-      sha256 = "1vny4g4rrhmpbkn964n738bk0crl6s3bdb2cw8mgf6hi5wcphl46";
-      name = "partitionmanager-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/partitionmanager-22.08.1.tar.xz";
+      sha256 = "0ggh3pmvqvi01shzkk4zir7kdh7cgksr41ywqr7mqn4b22v7kj2w";
+      name = "partitionmanager-22.08.1.tar.xz";
     };
   };
   picmi = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/picmi-22.08.0.tar.xz";
-      sha256 = "088ygxx8w2vahhq7mkl5g79x9w6nwn1d2n6gs9m64qyl37c3xf9a";
-      name = "picmi-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/picmi-22.08.1.tar.xz";
+      sha256 = "0s7q020l1lb3jmvgrrw9gq9h78bb0n9n5hm2r8087fx75ncbnrjp";
+      name = "picmi-22.08.1.tar.xz";
     };
   };
   pim-data-exporter = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/pim-data-exporter-22.08.0.tar.xz";
-      sha256 = "1rzn0pq84b1c3dcw6bg4sbzz2ffb15yq5ck13c3xa4n2pidyaasz";
-      name = "pim-data-exporter-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/pim-data-exporter-22.08.1.tar.xz";
+      sha256 = "0lmmkmlhnc6v910r22dzip5vd53q63zjf6n538jvj6j1qsnm3fa7";
+      name = "pim-data-exporter-22.08.1.tar.xz";
     };
   };
   pim-sieve-editor = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/pim-sieve-editor-22.08.0.tar.xz";
-      sha256 = "03j5miinmm1ffwjdcbw4n5qswr4i9v5hvw6i2b9rwg1b7f1lrha3";
-      name = "pim-sieve-editor-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/pim-sieve-editor-22.08.1.tar.xz";
+      sha256 = "0hdrp1nvxmmxybrm6m8qhklfp1w4ym4ck939cn47lhffdpr0i9vy";
+      name = "pim-sieve-editor-22.08.1.tar.xz";
     };
   };
   pimcommon = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/pimcommon-22.08.0.tar.xz";
-      sha256 = "1ykmm91kdwxi7rvkq76lg8bxiynbjmvf52gmlhwqj38d72ap52il";
-      name = "pimcommon-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/pimcommon-22.08.1.tar.xz";
+      sha256 = "00gxv1028xdp7ag44z9h6cpmlw55f3rk7i6msymga3pdq639c19y";
+      name = "pimcommon-22.08.1.tar.xz";
     };
   };
   poxml = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/poxml-22.08.0.tar.xz";
-      sha256 = "1wg9x86663zlhivvbzm9j3j3q2qr06avszmbadvi3a6yhs8ijkpf";
-      name = "poxml-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/poxml-22.08.1.tar.xz";
+      sha256 = "13jp5g5la3kq9i3qybdvwfl4vgqz3hxf64qzmh7kl71ykas7s5vi";
+      name = "poxml-22.08.1.tar.xz";
     };
   };
   print-manager = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/print-manager-22.08.0.tar.xz";
-      sha256 = "1abwj1ccm70adzx07ykqjlb4f6y55k2rv1j861dl0822187vl799";
-      name = "print-manager-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/print-manager-22.08.1.tar.xz";
+      sha256 = "0rligj48l3wc6712wmbhy8h6xig34mjh2mpj39lxzvgsmpkqbb4h";
+      name = "print-manager-22.08.1.tar.xz";
     };
   };
   rocs = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/rocs-22.08.0.tar.xz";
-      sha256 = "06xcil9ddp75c9qzgq50acp0gq3afjw1b5vsx085kd1zyqs1k0xk";
-      name = "rocs-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/rocs-22.08.1.tar.xz";
+      sha256 = "1646w4a3y2gkl3a71mrxk5v9nw23sy5vdf54y0b476xgyiry5jqx";
+      name = "rocs-22.08.1.tar.xz";
     };
   };
   signon-kwallet-extension = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/signon-kwallet-extension-22.08.0.tar.xz";
-      sha256 = "0hhpninlj7pdlvhiys88da0v3l0rjz1aq2gjicqdv2cczv73ggil";
-      name = "signon-kwallet-extension-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/signon-kwallet-extension-22.08.1.tar.xz";
+      sha256 = "0352qh3ck8rfz9s0iys9235m7z36jsz91hav0g4qzjx7bjq90aqy";
+      name = "signon-kwallet-extension-22.08.1.tar.xz";
     };
   };
   skanlite = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/skanlite-22.08.0.tar.xz";
-      sha256 = "1cajwgwc3h097vndcg7a4b10g24fzad7gf3c2pd75m31y3031bsf";
-      name = "skanlite-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/skanlite-22.08.1.tar.xz";
+      sha256 = "10h8ln3avdynjf1zanmrxrwwr72xa08s251jh2qhny2j8mlxqi9s";
+      name = "skanlite-22.08.1.tar.xz";
     };
   };
   skanpage = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/skanpage-22.08.0.tar.xz";
-      sha256 = "13gjy379x1frwvr8yis4hc30vpyfqb3wyqfv4cgx00g7g4mz7j39";
-      name = "skanpage-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/skanpage-22.08.1.tar.xz";
+      sha256 = "1b9mfb9bdgdbsnzmisifp4cyrw3n9mbfjcrynd3w355x208bxqnh";
+      name = "skanpage-22.08.1.tar.xz";
     };
   };
   spectacle = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/spectacle-22.08.0.tar.xz";
-      sha256 = "1dmmvrkkczfnmp24nx0yc3r12mi2xijzks61sdss3bg89m1xa6jd";
-      name = "spectacle-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/spectacle-22.08.1.tar.xz";
+      sha256 = "1248b8bm5c39xfssdcr4gc9id7hs1bkv7dy5bzqki6k850hvpzkc";
+      name = "spectacle-22.08.1.tar.xz";
     };
   };
   step = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/step-22.08.0.tar.xz";
-      sha256 = "1hqsv77kb22zw02x13ip3cfa163qn6kigsrs2k0pb03dmwhl5hzy";
-      name = "step-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/step-22.08.1.tar.xz";
+      sha256 = "0mmgwi1pb8x73jmi8bd9v76z7a8mmvnb61xlpf2z1ixvqwd7m09k";
+      name = "step-22.08.1.tar.xz";
     };
   };
   svgpart = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/svgpart-22.08.0.tar.xz";
-      sha256 = "10z2mkw05zfhvi44yj5gavv2gd5lxcir4qjiyi5m9cwv918kdysx";
-      name = "svgpart-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/svgpart-22.08.1.tar.xz";
+      sha256 = "14g2k55sj53xcx8z7n4bjag266yjdqs1wn7nig9iwjrswwiq2yj4";
+      name = "svgpart-22.08.1.tar.xz";
     };
   };
   sweeper = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/sweeper-22.08.0.tar.xz";
-      sha256 = "07mhkshqhynmrc34gf48rqg0iixpn800i1xhwba0axx3isrkcssf";
-      name = "sweeper-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/sweeper-22.08.1.tar.xz";
+      sha256 = "0sg8myfw8jn5iqqag3nddy5iab351d39j09nf0dk2pjs8jjs7bbw";
+      name = "sweeper-22.08.1.tar.xz";
     };
   };
   umbrello = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/umbrello-22.08.0.tar.xz";
-      sha256 = "0cl909q89rqk53773bi43zzgmds17zh2rvkas7ls1yphk91qkgv5";
-      name = "umbrello-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/umbrello-22.08.1.tar.xz";
+      sha256 = "0qgl7n4g6h7bab9smjn0ay8ss31drsg0dgyv11l5m0r88q0vy9fx";
+      name = "umbrello-22.08.1.tar.xz";
     };
   };
   yakuake = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/yakuake-22.08.0.tar.xz";
-      sha256 = "1w9g2nn9bc0p01sxpnpmd4vkz7rrywrfc2y9nr61qah9hda2mv6y";
-      name = "yakuake-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/yakuake-22.08.1.tar.xz";
+      sha256 = "1q9a6zg4mmsyih8pyggfq6ln5mpcl5bh92z6pkx0l80zkj9hnfp3";
+      name = "yakuake-22.08.1.tar.xz";
     };
   };
   zanshin = {
-    version = "22.08.0";
+    version = "22.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.08.0/src/zanshin-22.08.0.tar.xz";
-      sha256 = "1irw9qpl3r9zy7a09nqib7pdi2g1rghxwkqg78djdc84qbzhaskq";
-      name = "zanshin-22.08.0.tar.xz";
+      url = "${mirror}/stable/release-service/22.08.1/src/zanshin-22.08.1.tar.xz";
+      sha256 = "1fayh3f7kkwy16c9l07l0giwzzxxfmakj10w5hqmxmgambf3ml0x";
+      name = "zanshin-22.08.1.tar.xz";
     };
   };
 }
