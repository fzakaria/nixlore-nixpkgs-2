From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde/gear: 22.12.1 -> 22.12.2
Date: Thu, 02 Feb 2023 12:25:28 +0000
Message-ID: <214169.patch.35a07d6c1d39@nixpkgs.nixlore.dev>
In-Reply-To: <214169@nixpkgs.nixlore.dev>
References: <214169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214169/commits/35a07d6c1d3928d30de240e3be514f692c40416a
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/fetch.sh |    2 +-
 pkgs/applications/kde/srcs.nix | 1872 ++++++++++++++++----------------
 2 files changed, 937 insertions(+), 937 deletions(-)

diff --git a/pkgs/applications/kde/fetch.sh b/pkgs/applications/kde/fetch.sh
index dcea56f16d76..a2e90571e93d 100644
--- a/pkgs/applications/kde/fetch.sh
+++ b/pkgs/applications/kde/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/release-service/22.12.1/src -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/release-service/22.12.2/src -A '*.tar.xz' )
diff --git a/pkgs/applications/kde/srcs.nix b/pkgs/applications/kde/srcs.nix
index 70a00826dc3d..81ae24b71c83 100644
--- a/pkgs/applications/kde/srcs.nix
+++ b/pkgs/applications/kde/srcs.nix
@@ -4,1875 +4,1875 @@
 
 {
   akonadi = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/akonadi-22.12.1.tar.xz";
-      sha256 = "1kb0hf705jqsbv075ja7pfh7yyfnxp5cigcgrdw4i0wh94rr1c3d";
-      name = "akonadi-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/akonadi-22.12.2.tar.xz";
+      sha256 = "19cqzpn28xw8g1m9g4z45wh0z2waygx0cbir8yp6xwl78ax9qss1";
+      name = "akonadi-22.12.2.tar.xz";
     };
   };
   akonadi-calendar = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/akonadi-calendar-22.12.1.tar.xz";
-      sha256 = "07pk2ivfmf4pcmhafs17bvh63rqq70pybrv9qj2p6lih52a9021g";
-      name = "akonadi-calendar-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/akonadi-calendar-22.12.2.tar.xz";
+      sha256 = "0y9dxh3c7044bilky05xhmx15mk3bq1yfpsirn1w6r0pygnrhvgs";
+      name = "akonadi-calendar-22.12.2.tar.xz";
     };
   };
   akonadi-calendar-tools = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/akonadi-calendar-tools-22.12.1.tar.xz";
-      sha256 = "144k1isdb805zp6mrmpx8n8xww4kv0xd6kp4cziwnbwm46iipwqa";
-      name = "akonadi-calendar-tools-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/akonadi-calendar-tools-22.12.2.tar.xz";
+      sha256 = "12p0702gddh0ssz8hnk0vxklj8bpq3n81qz565i4biifamn0zids";
+      name = "akonadi-calendar-tools-22.12.2.tar.xz";
     };
   };
   akonadi-contacts = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/akonadi-contacts-22.12.1.tar.xz";
-      sha256 = "1hzgc1bljjf6ac40fsgv5rgndq7s2hl5kn0hc7lb8vkbaab0zmni";
-      name = "akonadi-contacts-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/akonadi-contacts-22.12.2.tar.xz";
+      sha256 = "04q72c7k5jnwh16sxap3wlany5kl1wcxaidwk8s7zyssf4zpri1h";
+      name = "akonadi-contacts-22.12.2.tar.xz";
     };
   };
   akonadi-import-wizard = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/akonadi-import-wizard-22.12.1.tar.xz";
-      sha256 = "1hlpsnh2v2f5asi07b46n18rhzqcc176n308503xnpmf33iw6dan";
-      name = "akonadi-import-wizard-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/akonadi-import-wizard-22.12.2.tar.xz";
+      sha256 = "1iiagyj1q321vn54azq69fkiqjf1ky01bb2ddd97zzll7z4ly5q0";
+      name = "akonadi-import-wizard-22.12.2.tar.xz";
     };
   };
   akonadi-mime = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/akonadi-mime-22.12.1.tar.xz";
-      sha256 = "0gz7xn1pkiidmhiwnha6a9ffkyihv8dxvdym2k8amsvabp08nxa8";
-      name = "akonadi-mime-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/akonadi-mime-22.12.2.tar.xz";
+      sha256 = "08d8hd5xxmwf2fxnc4g41almcr76pp6gdx54ndxs3n1s3l31mmip";
+      name = "akonadi-mime-22.12.2.tar.xz";
     };
   };
   akonadi-notes = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/akonadi-notes-22.12.1.tar.xz";
-      sha256 = "11m38nc3prfar3430makyg9fa3xc2bflyw99lxbfamvh5sk2miv5";
-      name = "akonadi-notes-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/akonadi-notes-22.12.2.tar.xz";
+      sha256 = "1n61acjdhsr7nhy5jr261x4h97a2fcf3hlrig7vin4sjp263ik6f";
+      name = "akonadi-notes-22.12.2.tar.xz";
     };
   };
   akonadi-search = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/akonadi-search-22.12.1.tar.xz";
-      sha256 = "0hmd6jl3asv4dkicpn05friic61xx0cjz87qznkmknrrlh1hwd8n";
-      name = "akonadi-search-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/akonadi-search-22.12.2.tar.xz";
+      sha256 = "1zg0sqzw4vgxghp32k3yb5kixh4nivzpx3gacr94f22jq8h2pgny";
+      name = "akonadi-search-22.12.2.tar.xz";
     };
   };
   akonadiconsole = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/akonadiconsole-22.12.1.tar.xz";
-      sha256 = "1jgmds3qy74hwcxqnrg9nyndpdp5g9ys83jkjgbf61xzzw83fvgl";
-      name = "akonadiconsole-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/akonadiconsole-22.12.2.tar.xz";
+      sha256 = "158xgm4z9hk8gzf9z8fnf5mqbryhf6rw3d68195gwfp9i0f3b488";
+      name = "akonadiconsole-22.12.2.tar.xz";
     };
   };
   akregator = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/akregator-22.12.1.tar.xz";
-      sha256 = "14fm2qcc87wawhskc31np9s3i87bmjwy2blzzl4430l6jpgqv0q7";
-      name = "akregator-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/akregator-22.12.2.tar.xz";
+      sha256 = "14s2rcfb7p3yyp46lf91a5ssi0bnh5ff2rcq2sd6z9d8yi01vl9s";
+      name = "akregator-22.12.2.tar.xz";
     };
   };
   analitza = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/analitza-22.12.1.tar.xz";
-      sha256 = "0wjry2ls7fpi6jdcar4wr9ric5vgzbwqgjyjz2xkgd54l9sqbllv";
-      name = "analitza-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/analitza-22.12.2.tar.xz";
+      sha256 = "07ch3vsaf9dily42gdyvph52rnvbrcrfnmsav5nvs98ymvkqj241";
+      name = "analitza-22.12.2.tar.xz";
     };
   };
   ark = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/ark-22.12.1.tar.xz";
-      sha256 = "033y3dcxxvkbfqq9ncv0wxnyqdkbg988jn500hvkgzg87ddj8317";
-      name = "ark-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/ark-22.12.2.tar.xz";
+      sha256 = "1hsh1anm555b5mckn60cj9p4sdl5h5g2m01k6ia784l2k4zsrvvb";
+      name = "ark-22.12.2.tar.xz";
     };
   };
   artikulate = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/artikulate-22.12.1.tar.xz";
-      sha256 = "1j7lmvds5lq2g97llszy05khwsjw0ypsay49551pm7awk2hhx38h";
-      name = "artikulate-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/artikulate-22.12.2.tar.xz";
+      sha256 = "1cvs0v0x2g8048ksrb9xb41bsvm7lq1g30gch1rjdj86vv3ysraa";
+      name = "artikulate-22.12.2.tar.xz";
     };
   };
   audiocd-kio = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/audiocd-kio-22.12.1.tar.xz";
-      sha256 = "0m6ik4p3pfw8sdmqiac42v4mi4mrgmx7dsj0n4zzpfa7nn4iiaz5";
-      name = "audiocd-kio-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/audiocd-kio-22.12.2.tar.xz";
+      sha256 = "1z46gk6lnar280chigjbw45l8zsr6majyk1gxd1kfnpyqgfh6pzj";
+      name = "audiocd-kio-22.12.2.tar.xz";
     };
   };
   baloo-widgets = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/baloo-widgets-22.12.1.tar.xz";
-      sha256 = "1s2a7rsm6y5z0p0cp49bv0868di45qrzrkl7s76cnm56bssyrrnw";
-      name = "baloo-widgets-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/baloo-widgets-22.12.2.tar.xz";
+      sha256 = "1041m3r4a3dps5br3m4fmg91fg4d0ww6c6yl2qngyh27arc1ashn";
+      name = "baloo-widgets-22.12.2.tar.xz";
     };
   };
   blinken = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/blinken-22.12.1.tar.xz";
-      sha256 = "1myn9g04dk43gqsahbgqcg5b5vd8yfwaijxyw0pfqllanj7vjlpa";
-      name = "blinken-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/blinken-22.12.2.tar.xz";
+      sha256 = "0hz6sa3g7d5x388arsawspgbjzkhv0p85fpkmm8px8ysqa5vn189";
+      name = "blinken-22.12.2.tar.xz";
     };
   };
   bomber = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/bomber-22.12.1.tar.xz";
-      sha256 = "01d07xi012lq9prs3lr68l5v4m0z31ddmm5rdldxzrx6vwf1233l";
-      name = "bomber-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/bomber-22.12.2.tar.xz";
+      sha256 = "1ipzk0lys8s9wwmb8mrrsi9c7scdak19ggcbazq6dqzb2iqn381m";
+      name = "bomber-22.12.2.tar.xz";
     };
   };
   bovo = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/bovo-22.12.1.tar.xz";
-      sha256 = "134bcjfd4sz2d96nd4yad9hz72nymphgsdkgm81p7w29dmyk8bz3";
-      name = "bovo-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/bovo-22.12.2.tar.xz";
+      sha256 = "12j9g84bi4mkj2gw7jdvbmwf8bmgb4l0imxivifn0i1pz2bjaia1";
+      name = "bovo-22.12.2.tar.xz";
     };
   };
   calendarsupport = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/calendarsupport-22.12.1.tar.xz";
-      sha256 = "1yz95mlqjac9db7v7k953b4zky5369d9yhrr6f2m8950205xdab3";
-      name = "calendarsupport-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/calendarsupport-22.12.2.tar.xz";
+      sha256 = "172j3n6s06aax5p3r49kj1c5mx1hz1zljbhvkjdrm4fj6kxwl829";
+      name = "calendarsupport-22.12.2.tar.xz";
     };
   };
   cantor = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/cantor-22.12.1.tar.xz";
-      sha256 = "0yi2pqh2jarcbx979vgbpm415rbpn5p5q3b6n2276mxq6x338hl6";
-      name = "cantor-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/cantor-22.12.2.tar.xz";
+      sha256 = "0yv8vq6wkybx0qdbkq0d5qm3xzcla80zlppf7wpf7icdvxqa9g76";
+      name = "cantor-22.12.2.tar.xz";
     };
   };
   cervisia = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/cervisia-22.12.1.tar.xz";
-      sha256 = "0v2shjgc8jpzpll00apv2d6lqp08a277pv674skq4fc770aviaxk";
-      name = "cervisia-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/cervisia-22.12.2.tar.xz";
+      sha256 = "0dl16s49msf4z59s3y03c552zkpq9b565fg4yan5950587sbpvfg";
+      name = "cervisia-22.12.2.tar.xz";
     };
   };
   colord-kde = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/colord-kde-22.12.1.tar.xz";
-      sha256 = "0ky3dr60szvg8fq6zlk7gsx997zql6hsfqv8navri3c3nra26r4y";
-      name = "colord-kde-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/colord-kde-22.12.2.tar.xz";
+      sha256 = "028f50ab0w08zg70ckisjdqnii3xs5hx5zgmhvvvfjgcacdpgvvb";
+      name = "colord-kde-22.12.2.tar.xz";
     };
   };
   dolphin = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/dolphin-22.12.1.tar.xz";
-      sha256 = "1slcv108h2i5s9i2hlyiskfpmrc0r4awm3riyw0wa3h902h4lsbz";
-      name = "dolphin-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/dolphin-22.12.2.tar.xz";
+      sha256 = "0gjpvvwpghs7zf8cm1l7y7821459kggh42rc5jv5vybn1v8wzqg0";
+      name = "dolphin-22.12.2.tar.xz";
     };
   };
   dolphin-plugins = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/dolphin-plugins-22.12.1.tar.xz";
-      sha256 = "03bj0jf92s5xb8nzzrh4wkcwm1zp101yg2r624r20djl8rkysivj";
-      name = "dolphin-plugins-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/dolphin-plugins-22.12.2.tar.xz";
+      sha256 = "1y2jkx7rq2kb5zsp5r8d3lhfil3p2nr8vfhlfiaqyisqaj138by1";
+      name = "dolphin-plugins-22.12.2.tar.xz";
     };
   };
   dragon = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/dragon-22.12.1.tar.xz";
-      sha256 = "1rk00h91dhs78h3n97zxj8qxkvs7m94544xhs37qpnm735fdbkv0";
-      name = "dragon-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/dragon-22.12.2.tar.xz";
+      sha256 = "0qbhhl3kpq0syik17xhsfgfym16mw5nkz83c620dl0n5c65dyva9";
+      name = "dragon-22.12.2.tar.xz";
     };
   };
   elisa = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/elisa-22.12.1.tar.xz";
-      sha256 = "1ywi1v2pz9gi3qgdrkcxivcx9sc82swckm1ipaf6x4ygbi5g0r5f";
-      name = "elisa-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/elisa-22.12.2.tar.xz";
+      sha256 = "09kz7k7w6rs419sv6f2z5m5nqz3j3cdlmcn3ig9f5v9hlci1x1sr";
+      name = "elisa-22.12.2.tar.xz";
     };
   };
   eventviews = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/eventviews-22.12.1.tar.xz";
-      sha256 = "1bvlnaknn3jcjwwx9gfsqhq7vywjqbji3zfrmab4hv4v1bp5hgs9";
-      name = "eventviews-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/eventviews-22.12.2.tar.xz";
+      sha256 = "127bxj6pnmkppjchv3pr8wqs75hw2nb3jsx3bgmr11zvm2mbivwc";
+      name = "eventviews-22.12.2.tar.xz";
     };
   };
   falkon = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/falkon-22.12.1.tar.xz";
-      sha256 = "14wngik0hlvj49x0vx2ndyswk3yvh3jc0g21lfrnsvbxsppjvskx";
-      name = "falkon-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/falkon-22.12.2.tar.xz";
+      sha256 = "1d6xxq18lx57aw20pzrv7mh0rdw84sli04l15ingvxj6crqkha4f";
+      name = "falkon-22.12.2.tar.xz";
     };
   };
   ffmpegthumbs = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/ffmpegthumbs-22.12.1.tar.xz";
-      sha256 = "0xf54rzard24az08mb6z9p23173nxsgmyfkriil5f87k67f7cf28";
-      name = "ffmpegthumbs-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/ffmpegthumbs-22.12.2.tar.xz";
+      sha256 = "0ykmlr4acx0lbg255xmhjva5kb448mmsbb8xq1xm763qbf9xkdrr";
+      name = "ffmpegthumbs-22.12.2.tar.xz";
     };
   };
   filelight = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/filelight-22.12.1.tar.xz";
-      sha256 = "1ww6h0p0y9phara8m2l6jbwr6vbhi1zid7xdrhfbg0vwz0ql42sz";
-      name = "filelight-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/filelight-22.12.2.tar.xz";
+      sha256 = "1kapmwhzpsmvs7757lgbm3d7nv7iaarn0vv5w7ndv3aygxf719d7";
+      name = "filelight-22.12.2.tar.xz";
     };
   };
   granatier = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/granatier-22.12.1.tar.xz";
-      sha256 = "17qjf35dzsykn7l5483ccihzqc4wz9p3bn2l3s5yrgizsrgbir0c";
-      name = "granatier-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/granatier-22.12.2.tar.xz";
+      sha256 = "1hngcg7zvgra7j26iksipxg635snmx9bpqxiw7r1v6qfk97hq6a7";
+      name = "granatier-22.12.2.tar.xz";
     };
   };
   grantlee-editor = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/grantlee-editor-22.12.1.tar.xz";
-      sha256 = "11s7kwm0sdcvzf27fx177n2ynklwlkxy8vl4hh42xh9563v9gw67";
-      name = "grantlee-editor-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/grantlee-editor-22.12.2.tar.xz";
+      sha256 = "0fiyinazfmh82rxr97icfs3qgrzgydczicdghr2i1pb7frpgpxh1";
+      name = "grantlee-editor-22.12.2.tar.xz";
     };
   };
   grantleetheme = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/grantleetheme-22.12.1.tar.xz";
-      sha256 = "1xx09jaxg6cwn84svh6wkvxx46qv18rk1dr58dfyxgi3vl3nzihp";
-      name = "grantleetheme-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/grantleetheme-22.12.2.tar.xz";
+      sha256 = "055cff24fbjhlgc5y7501yy3vyfkgqhsqsc10qbfx24xkgbjfb2i";
+      name = "grantleetheme-22.12.2.tar.xz";
     };
   };
   gwenview = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/gwenview-22.12.1.tar.xz";
-      sha256 = "12i7zri7mxhjfbykb1nhsh5acppcql3gkmjif92qp4f4d7fqrgsb";
-      name = "gwenview-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/gwenview-22.12.2.tar.xz";
+      sha256 = "1dkggydnnhn8db2crlxnj7jz47rrrllpjqxg158rgf740dnhdhbx";
+      name = "gwenview-22.12.2.tar.xz";
     };
   };
   incidenceeditor = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/incidenceeditor-22.12.1.tar.xz";
-      sha256 = "1agqkqcksqf992albppijysddyhfgc6l1zxg6qyyvw9iag6p509x";
-      name = "incidenceeditor-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/incidenceeditor-22.12.2.tar.xz";
+      sha256 = "0qy4kd1gf72mpi3kks1acdcqn625gys4hjy98cfgn6hz3vp7dfcb";
+      name = "incidenceeditor-22.12.2.tar.xz";
     };
   };
   itinerary = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/itinerary-22.12.1.tar.xz";
-      sha256 = "1fmsfnjywa0vy91dg2z093x36fcv50gc5xp8hqlrjx4q7hqja13n";
-      name = "itinerary-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/itinerary-22.12.2.tar.xz";
+      sha256 = "13xm73wdwz2fsmmfvikyyq0x98x48j3vzpvijfafj8a1k82zc7g1";
+      name = "itinerary-22.12.2.tar.xz";
     };
   };
   juk = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/juk-22.12.1.tar.xz";
-      sha256 = "066ll1lbmgy9l9bpv7iw75gknjdb92dbaqpsir0a2j4llj40yym1";
-      name = "juk-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/juk-22.12.2.tar.xz";
+      sha256 = "1hi1ywbragllsbx2vf0hmv8a0jnnjnq4jinanxrpkpl2h9hj31bf";
+      name = "juk-22.12.2.tar.xz";
     };
   };
   k3b = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/k3b-22.12.1.tar.xz";
-      sha256 = "0lg8jfgs73j5bfx00g6lbgmmw98l2m5c5g8mkdw5ayr9wg5iwzhl";
-      name = "k3b-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/k3b-22.12.2.tar.xz";
+      sha256 = "08979ns5mm92x5swphd6cf4jvin3nly65h3vzsr85g1h2vi5hywz";
+      name = "k3b-22.12.2.tar.xz";
     };
   };
   kaccounts-integration = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kaccounts-integration-22.12.1.tar.xz";
-      sha256 = "0avy1ld72z5sx7nd78lar54x7a7zb7pa7p62bmxyhkmrvvlj6zjk";
-      name = "kaccounts-integration-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kaccounts-integration-22.12.2.tar.xz";
+      sha256 = "171jz49j565myd3iprhlfxla2pc5rs608w815z84qya8y0s9ji8q";
+      name = "kaccounts-integration-22.12.2.tar.xz";
     };
   };
   kaccounts-providers = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kaccounts-providers-22.12.1.tar.xz";
-      sha256 = "16acbba803i24psyax9xbb82gs0wqwhpml1hrd3nwkdf7irngdna";
-      name = "kaccounts-providers-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kaccounts-providers-22.12.2.tar.xz";
+      sha256 = "0pdkhpprbxd6damdzx4zxd32gs0fdy27s9vhfg79hgb9a94ar8p3";
+      name = "kaccounts-providers-22.12.2.tar.xz";
     };
   };
   kaddressbook = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kaddressbook-22.12.1.tar.xz";
-      sha256 = "100rrb6q63p1qawp9ww9dif06q1f9w02xgfrlhki3xvgdkpfy92r";
-      name = "kaddressbook-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kaddressbook-22.12.2.tar.xz";
+      sha256 = "1vwxfhjh4dk94aijazfnb25fdjwbd7520a90hg59g5cxrd3yrlqb";
+      name = "kaddressbook-22.12.2.tar.xz";
     };
   };
   kajongg = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kajongg-22.12.1.tar.xz";
-      sha256 = "0zc08cgpw0pwbjhrs186m4l5rp61gjbqzh4xh9yg24i3k4yn8z6g";
-      name = "kajongg-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kajongg-22.12.2.tar.xz";
+      sha256 = "1a2ps3vvrh89ryclz4hh072q4mfayys3kgkhp0r9b74yskjln8zv";
+      name = "kajongg-22.12.2.tar.xz";
     };
   };
   kalarm = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kalarm-22.12.1.tar.xz";
-      sha256 = "11h0a1jgp7p0zkyqfd2vmv24nnv02jfcqw1z1pi6qr0ywgn8ba9i";
-      name = "kalarm-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kalarm-22.12.2.tar.xz";
+      sha256 = "16aaxl4j1027p3xwrfilgriddr4dlm33vrbhz26w1kdanq7jicp9";
+      name = "kalarm-22.12.2.tar.xz";
     };
   };
   kalendar = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kalendar-22.12.1.tar.xz";
-      sha256 = "1r4r2pa5p0951vvcvw1gyrs1k41xd4495lb72qkv0nhvvb6lp2aw";
-      name = "kalendar-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kalendar-22.12.2.tar.xz";
+      sha256 = "13wkxl4cv7h0jaf5c973ppkflfy5h8x4njmkzgg01fkb4zaxdkdy";
+      name = "kalendar-22.12.2.tar.xz";
     };
   };
   kalgebra = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kalgebra-22.12.1.tar.xz";
-      sha256 = "0iai8anpxb3qxp927vhz294c3qh2h3fn84l5viry7rsi9wkyckwf";
-      name = "kalgebra-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kalgebra-22.12.2.tar.xz";
+      sha256 = "1c8z2mpk2k737dshsg76bvipd1msf6fbp4zqjm167ar29bn5s52j";
+      name = "kalgebra-22.12.2.tar.xz";
     };
   };
   kalzium = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kalzium-22.12.1.tar.xz";
-      sha256 = "0jnhhy9xilkafmzbbgxp4l3hx6qsrkkwm7yxf2i7jw5wzax98s1y";
-      name = "kalzium-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kalzium-22.12.2.tar.xz";
+      sha256 = "0z0brsxh4ivrna0250j76is9slswmpvkj6n3i6vd9j7x5ayh8kr2";
+      name = "kalzium-22.12.2.tar.xz";
     };
   };
   kamera = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kamera-22.12.1.tar.xz";
-      sha256 = "0sxms7m9mxadf9qcxdlvnrav7lvapgbs3q48c2pydgyszrq54b54";
-      name = "kamera-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kamera-22.12.2.tar.xz";
+      sha256 = "0i8l0happ7sg6ch4jp1680c4ikqvf99dfj6d3cfi0k35wh828x32";
+      name = "kamera-22.12.2.tar.xz";
     };
   };
   kamoso = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kamoso-22.12.1.tar.xz";
-      sha256 = "024j6ijmgxkdjavach6qi6n81g728kd3qs6r6kkm36j3cl19xnpf";
-      name = "kamoso-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kamoso-22.12.2.tar.xz";
+      sha256 = "1x1w0kgf5fh8jj5bha7q5sr7f8q93jr987v40h9h5d4xlj576n7n";
+      name = "kamoso-22.12.2.tar.xz";
     };
   };
   kanagram = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kanagram-22.12.1.tar.xz";
-      sha256 = "0ir8xa826mvnk8s38mb5p61kfx7hfrxzifacv4hpwn7wqgb37986";
-      name = "kanagram-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kanagram-22.12.2.tar.xz";
+      sha256 = "0dgialia8qc09y2gv8031m2g2dn5dhfn5zyvrh3yb7p1bviw301c";
+      name = "kanagram-22.12.2.tar.xz";
     };
   };
   kapman = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kapman-22.12.1.tar.xz";
-      sha256 = "1qjg13vnwdrkfj7p88rlq1b3vhyxsgd7x6amqwd65qhbiiall732";
-      name = "kapman-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kapman-22.12.2.tar.xz";
+      sha256 = "1xm3bkp0l9if06l0mnfyk5ywmdd8q0vvdwgjy9xm12k06jqkyhgh";
+      name = "kapman-22.12.2.tar.xz";
     };
   };
   kapptemplate = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kapptemplate-22.12.1.tar.xz";
-      sha256 = "0ixgfv3q6a1qiggr0r1fnl2frdblb602p3g98mh4yj824ssh950y";
-      name = "kapptemplate-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kapptemplate-22.12.2.tar.xz";
+      sha256 = "0l95qpw7bdj9na5x32glm465rghylxdmjacfc3372k934vm8ckdl";
+      name = "kapptemplate-22.12.2.tar.xz";
     };
   };
   kate = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kate-22.12.1.tar.xz";
-      sha256 = "0r7smfmdfhsfqr102w5di8xx1smbk5z9q6a9fhlplrdxkfckmw33";
-      name = "kate-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kate-22.12.2.tar.xz";
+      sha256 = "199c807yj5vliy1aa0iz3ryymr3zxviakdkidr71imz4bq8v3m70";
+      name = "kate-22.12.2.tar.xz";
     };
   };
   katomic = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/katomic-22.12.1.tar.xz";
-      sha256 = "15sdvyzy36bw6dwj4v2i02qjw7r4m4xfqk16l8sphw67071vppch";
-      name = "katomic-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/katomic-22.12.2.tar.xz";
+      sha256 = "000d28jl01sn6nil1d57j1iy1flmrv7z6yjc3ci7kjmapi1167mc";
+      name = "katomic-22.12.2.tar.xz";
     };
   };
   kbackup = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kbackup-22.12.1.tar.xz";
-      sha256 = "12ms38wv9skzn3dbpdqr1b1rrr2skni4k226sh14l8rlh1phrwx3";
-      name = "kbackup-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kbackup-22.12.2.tar.xz";
+      sha256 = "1vyl303j7fzyay55agisbn5vj73g26hdk8ilnlwm946rg6nrcf67";
+      name = "kbackup-22.12.2.tar.xz";
     };
   };
   kblackbox = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kblackbox-22.12.1.tar.xz";
-      sha256 = "0fs2gdlzxf0xmbvf7l833w053s9rhib0cb9iqg9l1kb83j2x0nfa";
-      name = "kblackbox-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kblackbox-22.12.2.tar.xz";
+      sha256 = "17x4rgji7pnnmnq4dl6mhmdsc8csn3wnwap92jg3lc9r04vpfk5h";
+      name = "kblackbox-22.12.2.tar.xz";
     };
   };
   kblocks = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kblocks-22.12.1.tar.xz";
-      sha256 = "1aq68p5g0khsa3ci6lw1cm2rmrl2lmx7vwyw8idgbpb18b6w211w";
-      name = "kblocks-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kblocks-22.12.2.tar.xz";
+      sha256 = "1qf1qf3r659ya8rr00pqikdxb69c05s0v8dzk2j8ajnbzc19w8sa";
+      name = "kblocks-22.12.2.tar.xz";
     };
   };
   kbounce = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kbounce-22.12.1.tar.xz";
-      sha256 = "0w9p2f3x1jmw6l0im4l3grbm2329rrhs1caf60rzdprkk7xpi5v7";
-      name = "kbounce-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kbounce-22.12.2.tar.xz";
+      sha256 = "1lbdicwnv1zz3jlg4v2yblm2xjxslkb64nq0z94cgfp1nzwavq3n";
+      name = "kbounce-22.12.2.tar.xz";
     };
   };
   kbreakout = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kbreakout-22.12.1.tar.xz";
-      sha256 = "1x5gda3ilsxbsnwgj7mmf20i5i8bw2nnnf8n5wbhi2sqlh05xmpy";
-      name = "kbreakout-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kbreakout-22.12.2.tar.xz";
+      sha256 = "0cx2m4hqw39kpzp4y5rsxa1y264q318q5qsbjwcflbnm50fdbjpd";
+      name = "kbreakout-22.12.2.tar.xz";
     };
   };
   kbruch = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kbruch-22.12.1.tar.xz";
-      sha256 = "1jf4gv7yihfm9djxqxlp90g49zp6j3nxvlgkh3r31ki11a993nha";
-      name = "kbruch-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kbruch-22.12.2.tar.xz";
+      sha256 = "1rc8kjyipknrraiyq7wabjzm3i00jsjkd75d8qfk50i2sdxm47kv";
+      name = "kbruch-22.12.2.tar.xz";
     };
   };
   kcachegrind = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kcachegrind-22.12.1.tar.xz";
-      sha256 = "01ign21xhl5xypxry5jfmay456m64kmsb5292xqrd91kwk56z3ns";
-      name = "kcachegrind-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kcachegrind-22.12.2.tar.xz";
+      sha256 = "065lp2g5cp2pmisjfb2m2m64f20r1c18vridlp7zdkran5d3fq0k";
+      name = "kcachegrind-22.12.2.tar.xz";
     };
   };
   kcalc = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kcalc-22.12.1.tar.xz";
-      sha256 = "17msfxjzyjiq4lfl4p3kxndgplc8q3ghjbvfx8z09r0a0bqd52wl";
-      name = "kcalc-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kcalc-22.12.2.tar.xz";
+      sha256 = "021njz922hah1bwrq2mqc96fzg0ap59ffa3n5ycgb66jld1vnn3n";
+      name = "kcalc-22.12.2.tar.xz";
     };
   };
   kcalutils = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kcalutils-22.12.1.tar.xz";
-      sha256 = "077k3wppnzvpwwzf4n9r81rm996x750npsri4acn94ff7wp98r0r";
-      name = "kcalutils-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kcalutils-22.12.2.tar.xz";
+      sha256 = "1kd2nci8j76r847jh91pjhpcy386ilg82caq0npq2n64li2lq0dq";
+      name = "kcalutils-22.12.2.tar.xz";
     };
   };
   kcharselect = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kcharselect-22.12.1.tar.xz";
-      sha256 = "0c5hswy8vjsbacac3la6n11rf4hr2g79w96qqha4dgjzzparaf4y";
-      name = "kcharselect-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kcharselect-22.12.2.tar.xz";
+      sha256 = "1zhj2yzapcxi4vjx64k8mxqd45qknsb825s1la0bkbilkgzljg3p";
+      name = "kcharselect-22.12.2.tar.xz";
     };
   };
   kcolorchooser = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kcolorchooser-22.12.1.tar.xz";
-      sha256 = "1kkhp7m69jcskpqrf6maw0b3k5wjfham54iwngyzgznz195cmad4";
-      name = "kcolorchooser-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kcolorchooser-22.12.2.tar.xz";
+      sha256 = "0zysz6z08xsxv0psyma0cym57w6fj9j2np14jka097qp58hpjkzi";
+      name = "kcolorchooser-22.12.2.tar.xz";
     };
   };
   kcron = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kcron-22.12.1.tar.xz";
-      sha256 = "0i5pnqb39mgllzxqdyp4pa0109i1q59lx3q0b6445r4lbgxmdd8a";
-      name = "kcron-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kcron-22.12.2.tar.xz";
+      sha256 = "1mnb47igwh3kgy75z0ggizj730wajmc2s6kjxbddc6qj33hlrg1k";
+      name = "kcron-22.12.2.tar.xz";
     };
   };
   kde-dev-scripts = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kde-dev-scripts-22.12.1.tar.xz";
-      sha256 = "0544cjxk8l1hwfzi93xvs0w6fv47dw2s45r5fdzragna3w8nbh9l";
-      name = "kde-dev-scripts-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kde-dev-scripts-22.12.2.tar.xz";
+      sha256 = "1sr8ykj8n2h4hg85zbz5x68m7kq9sb84k1d6wrxy67n3lzsklswj";
+      name = "kde-dev-scripts-22.12.2.tar.xz";
     };
   };
   kde-dev-utils = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kde-dev-utils-22.12.1.tar.xz";
-      sha256 = "0vk9ziz4dim55h93v6bfszr7nanxs6hxap059rmq3y5vd4cv5fys";
-      name = "kde-dev-utils-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kde-dev-utils-22.12.2.tar.xz";
+      sha256 = "1vq1mfys07513gprlj1vmxhl5ijj2p2dxx4ddj2iwg0i9qapjr25";
+      name = "kde-dev-utils-22.12.2.tar.xz";
     };
   };
   kdebugsettings = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kdebugsettings-22.12.1.tar.xz";
-      sha256 = "0fmxh38vc28hjv7brp5khj8mn3k83rwkyjlm6kfxnnxwyp7h3n0a";
-      name = "kdebugsettings-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kdebugsettings-22.12.2.tar.xz";
+      sha256 = "07zw0icfvqg3ispalkyc5h13kln6mpfzgkirwkgnplksd059wzyv";
+      name = "kdebugsettings-22.12.2.tar.xz";
     };
   };
   kdeconnect-kde = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kdeconnect-kde-22.12.1.tar.xz";
-      sha256 = "17yzqibcbab3h1vy88m7wd52gc76j0g5an8mr2xw7nrjl6q7mfm7";
-      name = "kdeconnect-kde-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kdeconnect-kde-22.12.2.tar.xz";
+      sha256 = "09h0by43jrizq2qcmhcr5jbsvhjkcqrgrblzy9i2r0ihhvlkwg87";
+      name = "kdeconnect-kde-22.12.2.tar.xz";
     };
   };
   kdeedu-data = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kdeedu-data-22.12.1.tar.xz";
-      sha256 = "1rfgpb2fa3ivhcicqdb2yvbslgmpw0k1gyrd76awaigymv9hd7l8";
-      name = "kdeedu-data-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kdeedu-data-22.12.2.tar.xz";
+      sha256 = "1nffvgy2imi1csq9z45v2yf7p7d22k8nh25ciiph2dax9w3qlj81";
+      name = "kdeedu-data-22.12.2.tar.xz";
     };
   };
   kdegraphics-mobipocket = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kdegraphics-mobipocket-22.12.1.tar.xz";
-      sha256 = "13iijl2gagnpx55h65mlvq1g2iy8m2d8w5aj1wx3496nxcj0fyl6";
-      name = "kdegraphics-mobipocket-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kdegraphics-mobipocket-22.12.2.tar.xz";
+      sha256 = "1ly3jv64jdzppnipnzr3chm3s8azwfq1pn94pfxm7hj6p6ywn9fn";
+      name = "kdegraphics-mobipocket-22.12.2.tar.xz";
     };
   };
   kdegraphics-thumbnailers = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kdegraphics-thumbnailers-22.12.1.tar.xz";
-      sha256 = "172lv6ysp3b13ks9548iw1s8nw7wi1vxnxsaf97bsirq1by4f42a";
-      name = "kdegraphics-thumbnailers-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kdegraphics-thumbnailers-22.12.2.tar.xz";
+      sha256 = "0rzy6icli31fp5z1l3jvnxgwq3fgfijlb3kfi5ci3d8raddyzf6r";
+      name = "kdegraphics-thumbnailers-22.12.2.tar.xz";
     };
   };
   kdenetwork-filesharing = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kdenetwork-filesharing-22.12.1.tar.xz";
-      sha256 = "0mwczjnj3nsnlsk5y0v26fszs5gfq8g3yki8xgan7hgc14p4ncik";
-      name = "kdenetwork-filesharing-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kdenetwork-filesharing-22.12.2.tar.xz";
+      sha256 = "0z94la60pj8qnsnikr7j297mxhbyd4sdjhyccdix1dxdglskzqpy";
+      name = "kdenetwork-filesharing-22.12.2.tar.xz";
     };
   };
   kdenlive = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kdenlive-22.12.1.tar.xz";
-      sha256 = "1pfp00gkvxmm578fj6a86la1p2iypfgx2j1zk72qdj9kczsnw7mg";
-      name = "kdenlive-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kdenlive-22.12.2.tar.xz";
+      sha256 = "1g5ylks4i1sfpdhzimyvvw6ljawk19b28242zsk8nz9cn8gbr786";
+      name = "kdenlive-22.12.2.tar.xz";
     };
   };
   kdepim-addons = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kdepim-addons-22.12.1.tar.xz";
-      sha256 = "1zxs8n28yl8a1kbm4ndljs4giyj473alkqlzkjgc60cz6g2fq58k";
-      name = "kdepim-addons-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kdepim-addons-22.12.2.tar.xz";
+      sha256 = "059p7bb0rkp1ph7cigyld3777ib3i4likhr3rcr9q843ksbws43m";
+      name = "kdepim-addons-22.12.2.tar.xz";
     };
   };
   kdepim-runtime = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kdepim-runtime-22.12.1.tar.xz";
-      sha256 = "0vghpf5lnl0mfwdac1mghr48bfvqg16az090w6msn0rs77ai1q2s";
-      name = "kdepim-runtime-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kdepim-runtime-22.12.2.tar.xz";
+      sha256 = "16j6w6y0c05w9vni6wa633b6g0j3f7z5algn5y2292zqnfa9apzd";
+      name = "kdepim-runtime-22.12.2.tar.xz";
     };
   };
   kdesdk-kio = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kdesdk-kio-22.12.1.tar.xz";
-      sha256 = "1rzcq0v0faa2ix596c209p108wsrj8p8mnvrgkkz6s5gwswqvi0z";
-      name = "kdesdk-kio-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kdesdk-kio-22.12.2.tar.xz";
+      sha256 = "0nahw5747fcyvgzp0axm8cvhjfnlwjwl1q4020whp95nw9pa5yjz";
+      name = "kdesdk-kio-22.12.2.tar.xz";
     };
   };
   kdesdk-thumbnailers = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kdesdk-thumbnailers-22.12.1.tar.xz";
-      sha256 = "1w09rpri600k6v4z0srw0nfrg0dhqhsvxzj3vmgkksw2rllq7gm2";
-      name = "kdesdk-thumbnailers-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kdesdk-thumbnailers-22.12.2.tar.xz";
+      sha256 = "1d79xrxwi760sfjfbv6pjp2hp7n77r17lm6dyvn9m3i5gakq2njx";
+      name = "kdesdk-thumbnailers-22.12.2.tar.xz";
     };
   };
   kdev-php = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kdev-php-22.12.1.tar.xz";
-      sha256 = "0jna5b9c4ir9x622iivbbz2h6bmp9hbvyxa99h791inpfcgbkxh0";
-      name = "kdev-php-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kdev-php-22.12.2.tar.xz";
+      sha256 = "1ds27qf3dbf4m5i8fp5fljx8z41hmhc2915wwm5cqwpyzzmvvx8d";
+      name = "kdev-php-22.12.2.tar.xz";
     };
   };
   kdev-python = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kdev-python-22.12.1.tar.xz";
-      sha256 = "064897836jgrfwqssk0fkxpc5bw61d41l0wk1qqavzv0bd22ljn8";
-      name = "kdev-python-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kdev-python-22.12.2.tar.xz";
+      sha256 = "0c348lrysz3hnb12763f92xw7p8asihc8qnry4mznk8plzrg4895";
+      name = "kdev-python-22.12.2.tar.xz";
     };
   };
   kdevelop = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kdevelop-22.12.1.tar.xz";
-      sha256 = "0qlhjdaaisjqmf1ss1nwrj8ppqy6z7aq9vzh18sb924y439bnc7k";
-      name = "kdevelop-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kdevelop-22.12.2.tar.xz";
+      sha256 = "1jayqbvwx32n6mskdph2mcxf0azzbyc4qc206hfyf2myn5g5xy2p";
+      name = "kdevelop-22.12.2.tar.xz";
     };
   };
   kdf = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kdf-22.12.1.tar.xz";
-      sha256 = "11hh03mhccwqj141xrpkiz72lg1rwzixr3lsdbkjvx8b7mc2f5rc";
-      name = "kdf-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kdf-22.12.2.tar.xz";
+      sha256 = "0vsy1m7lp7lkqg6pmdl5f351rgpcjdizzvihgc1cr6sr1mw4hsmg";
+      name = "kdf-22.12.2.tar.xz";
     };
   };
   kdialog = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kdialog-22.12.1.tar.xz";
-      sha256 = "1wlmq01a78rw3lkv26wjmbyr56y1k945sdwvl521pz5bzanl2ppa";
-      name = "kdialog-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kdialog-22.12.2.tar.xz";
+      sha256 = "1lr6w8j5c38gzlm9qwbchapgn2bc696w7lz4amxb89ixb45miibj";
+      name = "kdialog-22.12.2.tar.xz";
     };
   };
   kdiamond = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kdiamond-22.12.1.tar.xz";
-      sha256 = "1b0ybhryxkr2p0vbs03pn70w16cpgbps3n1gmf4iqsg4xh86hhcc";
-      name = "kdiamond-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kdiamond-22.12.2.tar.xz";
+      sha256 = "14z8gy1yzwx6cqgx5dsrn4wy7vnwg4ynlxpm4zzqnpn0ry1v5ba3";
+      name = "kdiamond-22.12.2.tar.xz";
     };
   };
   keditbookmarks = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/keditbookmarks-22.12.1.tar.xz";
-      sha256 = "0djcm96hcj7fawyyxg39rnwq01p84c1w7hyrsz6c8cha8875lbr1";
-      name = "keditbookmarks-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/keditbookmarks-22.12.2.tar.xz";
+      sha256 = "0cgc6biqar78f7q355fcf1ds8zsbzvl24376s5ahgzm8ffcl3m6x";
+      name = "keditbookmarks-22.12.2.tar.xz";
     };
   };
   kfind = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kfind-22.12.1.tar.xz";
-      sha256 = "1li89qvfj7d6q3m8clk1sgzlwrgki966yvbvsjj6q49c463gjfla";
-      name = "kfind-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kfind-22.12.2.tar.xz";
+      sha256 = "0p0bgyrxvjryzsr1fwxccv3gdbkbvsdwsc9plq9hq1z2wd078ps4";
+      name = "kfind-22.12.2.tar.xz";
     };
   };
   kfloppy = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kfloppy-22.12.1.tar.xz";
-      sha256 = "0kxx2h4wxpdjzg4nzfj2ws6vs1jbq1l2r1n1zsllbaj7bxy7rif0";
-      name = "kfloppy-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kfloppy-22.12.2.tar.xz";
+      sha256 = "0bv9xkn8wdm4kxb379alx3l6l2l3k5ainmjgwafgz2hwgn52369m";
+      name = "kfloppy-22.12.2.tar.xz";
     };
   };
   kfourinline = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kfourinline-22.12.1.tar.xz";
-      sha256 = "0gag64zbm22mwsqkzip7q2lzwc40vqma6cxlf5m40zxin1p0nk7s";
-      name = "kfourinline-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kfourinline-22.12.2.tar.xz";
+      sha256 = "1cyvpg07y0q8dh1zl7840qkbppx7ndg52v1z95xwcxvggasmgqj6";
+      name = "kfourinline-22.12.2.tar.xz";
     };
   };
   kgeography = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kgeography-22.12.1.tar.xz";
-      sha256 = "0xfyvzkzy5pp1321iyyvjy35ayav0adbyfym00np3a0sglpmb007";
-      name = "kgeography-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kgeography-22.12.2.tar.xz";
+      sha256 = "1qcwdg9qkql7ky9m33fx21d1g6585xbm1z2z179sdsnbcpjmx34c";
+      name = "kgeography-22.12.2.tar.xz";
     };
   };
   kget = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kget-22.12.1.tar.xz";
-      sha256 = "18z2nsr07m4d9ybi4jdv1hvxnf0cpvbyy39znba7r3psr3q9j9sz";
-      name = "kget-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kget-22.12.2.tar.xz";
+      sha256 = "00z3h6b5f78cvczapzvbz8q12lr69668n6sryijsv5a2aykimgs7";
+      name = "kget-22.12.2.tar.xz";
     };
   };
   kgoldrunner = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kgoldrunner-22.12.1.tar.xz";
-      sha256 = "1yrz6iafk01sm4mhjgkz8gsphsaxmrgf0zjjyzqqz4blzhi0fm8w";
-      name = "kgoldrunner-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kgoldrunner-22.12.2.tar.xz";
+      sha256 = "134dp60a86p1a9rn8svzn8ia2ji7kan7bv53gnis4vgric97dm2v";
+      name = "kgoldrunner-22.12.2.tar.xz";
     };
   };
   kgpg = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kgpg-22.12.1.tar.xz";
-      sha256 = "081g3ib0cd9zyg7vlkj1c99z1x5a1r3v3ck2f7xhlq1vgh6b610m";
-      name = "kgpg-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kgpg-22.12.2.tar.xz";
+      sha256 = "02qa3148rkcda21a3n83id1cqkr53y2cilhwlsm52cm5998xr4pd";
+      name = "kgpg-22.12.2.tar.xz";
     };
   };
   khangman = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/khangman-22.12.1.tar.xz";
-      sha256 = "19yqlin45fwf6n9a94cd3h5101cw50rvxsvcx02y9cm405pdnx6l";
-      name = "khangman-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/khangman-22.12.2.tar.xz";
+      sha256 = "1iw40hmxylhgla3cf40c67vcf1whgag18jkvlprbw9pap47qn6ql";
+      name = "khangman-22.12.2.tar.xz";
     };
   };
   khelpcenter = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/khelpcenter-22.12.1.tar.xz";
-      sha256 = "1cwn1mp79lps764vdilrprj99b9vxmqfxz81zk2vsyywnfyq3nly";
-      name = "khelpcenter-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/khelpcenter-22.12.2.tar.xz";
+      sha256 = "1xjmyw92711y5sfdc37q9al6y70css1h914nyn400m93pijl15kp";
+      name = "khelpcenter-22.12.2.tar.xz";
     };
   };
   kidentitymanagement = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kidentitymanagement-22.12.1.tar.xz";
-      sha256 = "0zvp52kmg9mmgfjw01il0j9656gqi854i3dvir0djhqrqfv8ivb0";
-      name = "kidentitymanagement-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kidentitymanagement-22.12.2.tar.xz";
+      sha256 = "08021m509msn4sp7l89lrki0bzqdpnjmix3shg2y86pa7sq3r55h";
+      name = "kidentitymanagement-22.12.2.tar.xz";
     };
   };
   kig = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kig-22.12.1.tar.xz";
-      sha256 = "1mcb98r6j5byvx6bi2rhr3d6c9xdkf9cwnz2wy3v69xsi29var80";
-      name = "kig-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kig-22.12.2.tar.xz";
+      sha256 = "0r7wl2vpg38hyvx865kdfx39yjjijnyd4cyriq82vj6h4s60lkfh";
+      name = "kig-22.12.2.tar.xz";
     };
   };
   kigo = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kigo-22.12.1.tar.xz";
-      sha256 = "1nl0i1qdbfpjp1vmy71zwa6f2yp9vlzvfdfb4rdsqdz23x4irbzg";
-      name = "kigo-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kigo-22.12.2.tar.xz";
+      sha256 = "1wh929p33iq38yw1836zz1hhaz4wyr0834chx9x6zps0f4qbn6f7";
+      name = "kigo-22.12.2.tar.xz";
     };
   };
   killbots = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/killbots-22.12.1.tar.xz";
-      sha256 = "0lmd3cr087jjd4h557rsbjqr15j47wwr2is7vv4l3idl3hn3izak";
-      name = "killbots-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/killbots-22.12.2.tar.xz";
+      sha256 = "1kx4c6gaijfxr7ylazlpr07bbby43fk6x3kgv0n9d9d87fkqwigr";
+      name = "killbots-22.12.2.tar.xz";
     };
   };
   kimagemapeditor = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kimagemapeditor-22.12.1.tar.xz";
-      sha256 = "1shpkn79ag1invsmizz9amz5sbphpasp2a9l86mkzm8bwsrqjihb";
-      name = "kimagemapeditor-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kimagemapeditor-22.12.2.tar.xz";
+      sha256 = "01kmvlir5p3ip7rylvd9j9xg7zdp6b8f8i5b5qn9d5d220p2n59j";
+      name = "kimagemapeditor-22.12.2.tar.xz";
     };
   };
   kimap = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kimap-22.12.1.tar.xz";
-      sha256 = "03fgi82l8zq1r13akvchlymlzc2ivxhw9br75i5j93v3jvfhindx";
-      name = "kimap-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kimap-22.12.2.tar.xz";
+      sha256 = "03qxfybh8wp5pyyympqhzndbv0dxfj141wh7imwazgvhq5hxy1ia";
+      name = "kimap-22.12.2.tar.xz";
     };
   };
   kio-extras = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kio-extras-22.12.1.tar.xz";
-      sha256 = "0g1is8hgy9zjzm7l3msg6shcjvrl0x6wf5gji0c34hkrr5axd0gv";
-      name = "kio-extras-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kio-extras-22.12.2.tar.xz";
+      sha256 = "1420kwhff103h57ii60z23m9w2nr2yqys23faa39b59kg4bx01na";
+      name = "kio-extras-22.12.2.tar.xz";
     };
   };
   kio-gdrive = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kio-gdrive-22.12.1.tar.xz";
-      sha256 = "1p3q17c7f6i7q5k3k5rxckl1wdr8bs9z9v8zz2jwnky3licfhgk8";
-      name = "kio-gdrive-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kio-gdrive-22.12.2.tar.xz";
+      sha256 = "00vfrfd9j5qp6g71a4yz0sqckw2rgwd6l16agqkbvb7adiyhwlax";
+      name = "kio-gdrive-22.12.2.tar.xz";
     };
   };
   kio-zeroconf = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kio-zeroconf-22.12.1.tar.xz";
-      sha256 = "0qhl2yygs2bs56nd3ybwhcd4ry0qls2qzhh3lb8y9xqiakz669sn";
-      name = "kio-zeroconf-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kio-zeroconf-22.12.2.tar.xz";
+      sha256 = "13rbxds754yc7c7pa52am29ynv01dh7v9rl24znnckr674kw532d";
+      name = "kio-zeroconf-22.12.2.tar.xz";
     };
   };
   kipi-plugins = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kipi-plugins-22.12.1.tar.xz";
-      sha256 = "1jgjnc0svjyq3ffgiksxcxk140lk3bligh8501jv5q7sy6flcwba";
-      name = "kipi-plugins-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kipi-plugins-22.12.2.tar.xz";
+      sha256 = "09nk8fg97gjbrv7facdns64i65q0as592wfng8fc1ayr897rlf3i";
+      name = "kipi-plugins-22.12.2.tar.xz";
     };
   };
   kirigami-gallery = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kirigami-gallery-22.12.1.tar.xz";
-      sha256 = "1drbqhcjx6ilqj49y8pghg94hwdwnj08wfl33j9ssn59wh6s282h";
-      name = "kirigami-gallery-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kirigami-gallery-22.12.2.tar.xz";
+      sha256 = "0rx9dvimwb9wyxvamcmx2pndzm4gi23nz7lfsdk21vs61swhff03";
+      name = "kirigami-gallery-22.12.2.tar.xz";
     };
   };
   kiriki = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kiriki-22.12.1.tar.xz";
-      sha256 = "1ad71h5fy6c5826hhdfbzr4x9gbl5z28vqwc9kjhyjvl9x24h264";
-      name = "kiriki-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kiriki-22.12.2.tar.xz";
+      sha256 = "1pvadk48qbc1qbzmdvn70zpr4idvabgw4gddccslgpx1kh1mv6lq";
+      name = "kiriki-22.12.2.tar.xz";
     };
   };
   kiten = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kiten-22.12.1.tar.xz";
-      sha256 = "0cz5whrmzj6yflqw5cfvazmdf66qcgm1wz94h8f283nnglc4vz49";
-      name = "kiten-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kiten-22.12.2.tar.xz";
+      sha256 = "0x7f820r6ql19zrfgmgka4766ni2qp2jrwz3qpz1fidkcxrifnhr";
+      name = "kiten-22.12.2.tar.xz";
     };
   };
   kitinerary = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kitinerary-22.12.1.tar.xz";
-      sha256 = "0i9mbfm5f57hac9rj50474ck05hrdv4m2qdaqi4jm2dr737wmigh";
-      name = "kitinerary-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kitinerary-22.12.2.tar.xz";
+      sha256 = "0773yb328msavm0azlmpfq9f3fnajcnwwz1njw1zxrgcmknx002h";
+      name = "kitinerary-22.12.2.tar.xz";
     };
   };
   kjumpingcube = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kjumpingcube-22.12.1.tar.xz";
-      sha256 = "0cyq25cmcirw7kx6yln1nn0l5va9q7a8ngcldggknlnpap3y5m4q";
-      name = "kjumpingcube-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kjumpingcube-22.12.2.tar.xz";
+      sha256 = "07vcf7n61izfzfpmci82v00k2sbqlj9lpir730cxiq4nxh4z7jqx";
+      name = "kjumpingcube-22.12.2.tar.xz";
     };
   };
   kldap = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kldap-22.12.1.tar.xz";
-      sha256 = "1dyn01jxlh5qidlnhd989c88id6vxfazn9flhlhsklgcaywf73y8";
-      name = "kldap-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kldap-22.12.2.tar.xz";
+      sha256 = "08ij0iv5pk2j7zbnf2dwq20jqcxbmbw8gkpyk45bsw4wv840kspc";
+      name = "kldap-22.12.2.tar.xz";
     };
   };
   kleopatra = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kleopatra-22.12.1.tar.xz";
-      sha256 = "0vg311c1qbvbajb0n46fhy90yafq5rgrh107z172snbvd1v42bj9";
-      name = "kleopatra-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kleopatra-22.12.2.tar.xz";
+      sha256 = "1rk0jpab600hfkw35zj2zv5bi1avix61xjxfwywzh5ql1kyv0cka";
+      name = "kleopatra-22.12.2.tar.xz";
     };
   };
   klettres = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/klettres-22.12.1.tar.xz";
-      sha256 = "1jad7waik1agaih98x9bm6apmm6plz9kpsy3zfcll80vl0p6g8vs";
-      name = "klettres-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/klettres-22.12.2.tar.xz";
+      sha256 = "1cp8w8fy85ij434nrl6ksivd8dw0nkz3vhwhwmwalrx2pj7h6dpa";
+      name = "klettres-22.12.2.tar.xz";
     };
   };
   klickety = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/klickety-22.12.1.tar.xz";
-      sha256 = "004hj4dbwxy9yyjcgc8awjwc45x9gsh5jfs5w8261l0qj4zinj8l";
-      name = "klickety-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/klickety-22.12.2.tar.xz";
+      sha256 = "0zq33801das6l9ph3f20mcx5wfrz10yms11v1dvwnzsjszb4mxb9";
+      name = "klickety-22.12.2.tar.xz";
     };
   };
   klines = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/klines-22.12.1.tar.xz";
-      sha256 = "0jsb5842qmi0ll23x6rmmiv91zwyijnvmq6bvk9fs66i0fczgkj7";
-      name = "klines-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/klines-22.12.2.tar.xz";
+      sha256 = "18p7hls5pns5n6asdm4ccm6540qin8n7w4sbmlhrq2qqk07csq3z";
+      name = "klines-22.12.2.tar.xz";
     };
   };
   kmag = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kmag-22.12.1.tar.xz";
-      sha256 = "09vq93jab8hv918fabz3i50311n6vglpig5nrgdzv72mvy5y86bk";
-      name = "kmag-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kmag-22.12.2.tar.xz";
+      sha256 = "11ar70m4b4s2n30rw7b5a0r4bkasraxqcfzfbafyzh2bk51166m6";
+      name = "kmag-22.12.2.tar.xz";
     };
   };
   kmahjongg = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kmahjongg-22.12.1.tar.xz";
-      sha256 = "0103p982wih0niqpzk464m2nwyfxinzl783qj7liwavrgsv1fkfy";
-      name = "kmahjongg-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kmahjongg-22.12.2.tar.xz";
+      sha256 = "1snkxbdsvc0nzqknsgq7cg42imz9ay43ddxxqzf7d47fqsvwac4f";
+      name = "kmahjongg-22.12.2.tar.xz";
     };
   };
   kmail = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kmail-22.12.1.tar.xz";
-      sha256 = "02qgsyxs4y37ry2xwwc2x541l4l7gfbhq1gmankn1gp6128p9zhi";
-      name = "kmail-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kmail-22.12.2.tar.xz";
+      sha256 = "0cj56i27bkxmnl26r20dp7s9qzihp3nlwhznj2nz1xzk6dri6fhb";
+      name = "kmail-22.12.2.tar.xz";
     };
   };
   kmail-account-wizard = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kmail-account-wizard-22.12.1.tar.xz";
-      sha256 = "0ncwmhz69fja35fg90a7q8m1vv94cbxapr5n69vgb4xlypf9sd38";
-      name = "kmail-account-wizard-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kmail-account-wizard-22.12.2.tar.xz";
+      sha256 = "1ldypandladx520qhbrkasqb775i3ld1jnq8h2cm7549zm8rdjxj";
+      name = "kmail-account-wizard-22.12.2.tar.xz";
     };
   };
   kmailtransport = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kmailtransport-22.12.1.tar.xz";
-      sha256 = "19b6hhgdvnh23v5yl6rz6c0i742lavmmx1xkkkza69ha0nfaphw2";
-      name = "kmailtransport-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kmailtransport-22.12.2.tar.xz";
+      sha256 = "0x34fhn12prrc4l01yiwar0kvjr8mbyg7p1sjqvq1gz7pjqflyfa";
+      name = "kmailtransport-22.12.2.tar.xz";
     };
   };
   kmbox = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kmbox-22.12.1.tar.xz";
-      sha256 = "1g01n0nvvjpds8bh8zg2r97s3xddhcvlxs6hvb2m7xck0x0w0rnq";
-      name = "kmbox-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kmbox-22.12.2.tar.xz";
+      sha256 = "1xk44ndglf15fipd9hpqviv2j46linj41lprj5x84w9i3lxcflrf";
+      name = "kmbox-22.12.2.tar.xz";
     };
   };
   kmime = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kmime-22.12.1.tar.xz";
-      sha256 = "196sipqw1w4v3va4qy3y4369hyd6zgi8w36fqfkismc1z5lbhhi5";
-      name = "kmime-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kmime-22.12.2.tar.xz";
+      sha256 = "1i3cfdh79wnmkrgidfbvgc3mdn3b8cfchy2zlkj1kbigx06l8cbc";
+      name = "kmime-22.12.2.tar.xz";
     };
   };
   kmines = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kmines-22.12.1.tar.xz";
-      sha256 = "1n0wbgxjah0n2mik4x1fkb1n3bq7zkkiklj2qn7l64qszdxjmzq4";
-      name = "kmines-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kmines-22.12.2.tar.xz";
+      sha256 = "0n2nzx6b0fn9kkqiyavnijjgks7jgfpv4smzqrm55jskwcni9vry";
+      name = "kmines-22.12.2.tar.xz";
     };
   };
   kmix = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kmix-22.12.1.tar.xz";
-      sha256 = "00nq47v6h452wymj5bv3h0ava8wx1vg3w5kc43bnw7rfgh1ikpm9";
-      name = "kmix-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kmix-22.12.2.tar.xz";
+      sha256 = "170rdwm18ld4khy3zck8d2936026cc90r1d37y0f70lw4p37lwpm";
+      name = "kmix-22.12.2.tar.xz";
     };
   };
   kmousetool = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kmousetool-22.12.1.tar.xz";
-      sha256 = "0z7ph40zld45pzyyh8naczqzvccra7rjcy9d12phcdmii2x05njw";
-      name = "kmousetool-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kmousetool-22.12.2.tar.xz";
+      sha256 = "0pl0203zl989wjzpqg6rjqhr8k1fw22r7cw3plvbq2sgl1rlk7i2";
+      name = "kmousetool-22.12.2.tar.xz";
     };
   };
   kmouth = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kmouth-22.12.1.tar.xz";
-      sha256 = "0gkq6m3ylcghqsdwv8i8372dsia8cd61s8jfwnw94v41zbi5l6md";
-      name = "kmouth-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kmouth-22.12.2.tar.xz";
+      sha256 = "0cx3lnx9909d630ccv6ln9sahgvpcxrpf56xm77rrrx1a8b7483l";
+      name = "kmouth-22.12.2.tar.xz";
     };
   };
   kmplot = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kmplot-22.12.1.tar.xz";
-      sha256 = "0vvqh5nikfd4lx90c41va6y66iad4dgzcgp1kxwshwlzlkpnd783";
-      name = "kmplot-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kmplot-22.12.2.tar.xz";
+      sha256 = "0nb937war0ss0r4a2hp99qf4y9ac5cp8xfm0abnibsa9fykj9lsa";
+      name = "kmplot-22.12.2.tar.xz";
     };
   };
   knavalbattle = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/knavalbattle-22.12.1.tar.xz";
-      sha256 = "195vqwp3k7dpgkbg43pl5y7vlm6858y1p6wqdz54dam1gcg7185g";
-      name = "knavalbattle-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/knavalbattle-22.12.2.tar.xz";
+      sha256 = "0nkkdzysmhn1a7yadzsd829xpsl3aqmizm5rb8yadspfv2kkf6pb";
+      name = "knavalbattle-22.12.2.tar.xz";
     };
   };
   knetwalk = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/knetwalk-22.12.1.tar.xz";
-      sha256 = "0jf2jk1i3awww6yalb6k5p4c31d323m4f6dj76r5nnalpj81jkiv";
-      name = "knetwalk-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/knetwalk-22.12.2.tar.xz";
+      sha256 = "1a4gv5pb8j2jfavwz2f0qh022ng84ib4851rfzx2piky6wajpx8f";
+      name = "knetwalk-22.12.2.tar.xz";
     };
   };
   knights = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/knights-22.12.1.tar.xz";
-      sha256 = "106kq9ahr000nnakiq9n8by06qq2av4pnlh23y4n0z52rbhq866w";
-      name = "knights-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/knights-22.12.2.tar.xz";
+      sha256 = "1l1igm2fvz9aw2hmpb30cajppdnszhpqya7w980m3snm2br8b45b";
+      name = "knights-22.12.2.tar.xz";
     };
   };
   knotes = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/knotes-22.12.1.tar.xz";
-      sha256 = "180g0j1fhhixm4qm61whbik3z1pvijw33v2pb4jjzzhbxn439xcm";
-      name = "knotes-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/knotes-22.12.2.tar.xz";
+      sha256 = "073az341ycmrls3mv9m0rr1d8jps0yrsp62sawirk6sqy18i4ngw";
+      name = "knotes-22.12.2.tar.xz";
     };
   };
   kolf = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kolf-22.12.1.tar.xz";
-      sha256 = "1v5xkjh6xdfmll7bcqsv1218bvr6q3z3ac1367gd824bcxv5j5np";
-      name = "kolf-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kolf-22.12.2.tar.xz";
+      sha256 = "08kz6gc6dx0v1ldaa518z1sz1n4dilsik2w8f9rggbl6p1ry53bj";
+      name = "kolf-22.12.2.tar.xz";
     };
   };
   kollision = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kollision-22.12.1.tar.xz";
-      sha256 = "0ksq4inaq5a74jxxhsajwxnpgr7wnjgpm70kj0layxvryqjlzmkj";
-      name = "kollision-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kollision-22.12.2.tar.xz";
+      sha256 = "0pkz2lv9pwal4dy9y8bi5vwbp8x9z69g3n9vhwbxc4fv9hcqndnm";
+      name = "kollision-22.12.2.tar.xz";
     };
   };
   kolourpaint = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kolourpaint-22.12.1.tar.xz";
-      sha256 = "0m1p1xdi8ax8zanqgmyqndzz1bngz4bxdv4lxjx4nqimgjjrbmj8";
-      name = "kolourpaint-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kolourpaint-22.12.2.tar.xz";
+      sha256 = "07zpc8fxlvm49v53cprz7syj59d73733vi3372gbmzir03q3xcw0";
+      name = "kolourpaint-22.12.2.tar.xz";
     };
   };
   kompare = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kompare-22.12.1.tar.xz";
-      sha256 = "0g6qw3ajgb71rj99f2sni64i7sqdq586i71pj66pj18kx51m4zsn";
-      name = "kompare-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kompare-22.12.2.tar.xz";
+      sha256 = "14hyp72942alzrqzpv7mig3m4sgh4iivsnvnh1yacd9y4y1sdapy";
+      name = "kompare-22.12.2.tar.xz";
     };
   };
   konqueror = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/konqueror-22.12.1.tar.xz";
-      sha256 = "1nyhrnl0ry5439r75974fy7mks78knxs6m8zg8y24glbmjnb1d0m";
-      name = "konqueror-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/konqueror-22.12.2.tar.xz";
+      sha256 = "1k3vf7sh21iy2v8j8bqxl83nnlpxisj14b6mbi1ldxxgsh6vzyly";
+      name = "konqueror-22.12.2.tar.xz";
     };
   };
   konquest = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/konquest-22.12.1.tar.xz";
-      sha256 = "0nmrxylx1spvp9m3xwy9xgw2nxrv4k68zanr7q7cxlc95wlxdrk6";
-      name = "konquest-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/konquest-22.12.2.tar.xz";
+      sha256 = "1haa4zcfsgm25fcr20nvrr5pmy0ynz261q70qj722qh3ljz8cvgy";
+      name = "konquest-22.12.2.tar.xz";
     };
   };
   konsole = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/konsole-22.12.1.tar.xz";
-      sha256 = "1jyfl6ibcpxphgh5by3501vk519fkvr5y9jhl1wzx6dh4vw7zh9l";
-      name = "konsole-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/konsole-22.12.2.tar.xz";
+      sha256 = "0d9lqq373vxw0fi54ipfll5qi7dz5ylaa7053csnfp26dmmhky9j";
+      name = "konsole-22.12.2.tar.xz";
     };
   };
   kontact = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kontact-22.12.1.tar.xz";
-      sha256 = "1m943xcg4csjvcfm9py7h7cr3f2k3xvlidr75ri4sbwnhkl7494k";
-      name = "kontact-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kontact-22.12.2.tar.xz";
+      sha256 = "11l7zd12yfqw66lak5bvacz7fc6ahv5820vkfx8iacynvm43x94f";
+      name = "kontact-22.12.2.tar.xz";
     };
   };
   kontactinterface = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kontactinterface-22.12.1.tar.xz";
-      sha256 = "13l44jm0rfin0vbm4znjn25igfmgkifi993qcq5pq6fy96cj2g8l";
-      name = "kontactinterface-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kontactinterface-22.12.2.tar.xz";
+      sha256 = "0yxpz4az4988yvjxy6za93ayiz8w6q61cqpgi48az2q74kc99qik";
+      name = "kontactinterface-22.12.2.tar.xz";
     };
   };
   kontrast = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kontrast-22.12.1.tar.xz";
-      sha256 = "0vbqxn73p4d0wlv70gv39pz72lrwc92png14vfwi3ka23751mqai";
-      name = "kontrast-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kontrast-22.12.2.tar.xz";
+      sha256 = "1x8y26g9iy2hmiyadl3w22c5k3jwh9l59747px1nm7rjzsf11hf7";
+      name = "kontrast-22.12.2.tar.xz";
     };
   };
   konversation = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/konversation-22.12.1.tar.xz";
-      sha256 = "12246dlhwak7hxj2p2i1wksijqx0a8iwrk7qyh1543hcjm4mkyyv";
-      name = "konversation-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/konversation-22.12.2.tar.xz";
+      sha256 = "1w12ld2xmncz2bmcsf9k5hxmd2djczbm7y8sh86f512km94m8dzg";
+      name = "konversation-22.12.2.tar.xz";
     };
   };
   kopeninghours = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kopeninghours-22.12.1.tar.xz";
-      sha256 = "198m55gwvv5ig28hibk7gib6wj7rxahngw6ryshqgr0yhrir1bha";
-      name = "kopeninghours-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kopeninghours-22.12.2.tar.xz";
+      sha256 = "10bc9a0nljj345cgwpw676mcybp4mffzl4d6kfhc3qvcypagbnw7";
+      name = "kopeninghours-22.12.2.tar.xz";
     };
   };
   kopete = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kopete-22.12.1.tar.xz";
-      sha256 = "0x7ya19n2wfd7h4h71sqa9kp02qh2sc0r8wy9njjn6basc6cj7yd";
-      name = "kopete-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kopete-22.12.2.tar.xz";
+      sha256 = "0ans8fi0x3n8p13qw6ylviv952zf4i1zwa0m0qb0saqq11my0c1d";
+      name = "kopete-22.12.2.tar.xz";
     };
   };
   korganizer = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/korganizer-22.12.1.tar.xz";
-      sha256 = "11gqa0bxpwra5ml8yb7pp7x4jbn3rndi8c66jhmi89gb33qyfnzh";
-      name = "korganizer-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/korganizer-22.12.2.tar.xz";
+      sha256 = "0gvplwpvrm0ylx75sig9khwpqz5gq7q7qlyjx37r9apd3jgjxmyd";
+      name = "korganizer-22.12.2.tar.xz";
     };
   };
   kosmindoormap = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kosmindoormap-22.12.1.tar.xz";
-      sha256 = "1fb7hbndys6yji6xmdi6qildzr5s5wknr3mzckjc093sqb5q1dv2";
-      name = "kosmindoormap-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kosmindoormap-22.12.2.tar.xz";
+      sha256 = "1nn5jafz2v262kwf45cgcy4hh8r7sccmzm36kjfinsbcjqci1vfq";
+      name = "kosmindoormap-22.12.2.tar.xz";
     };
   };
   kpat = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kpat-22.12.1.tar.xz";
-      sha256 = "0c0sr0lyskhqvyrhjb4x1hwpp4b5d1kxc6lnxz9w2qlgng8mr73l";
-      name = "kpat-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kpat-22.12.2.tar.xz";
+      sha256 = "0qm6xizw8978xwysb0n120nqv4b1m5paw0hakw2v2sv5kn10mrns";
+      name = "kpat-22.12.2.tar.xz";
     };
   };
   kpimtextedit = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kpimtextedit-22.12.1.tar.xz";
-      sha256 = "10r1gmsqf2bd2f0x3x0nwdzwyp3b6zg32fq0jkgwd1j1zyxipmaf";
-      name = "kpimtextedit-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kpimtextedit-22.12.2.tar.xz";
+      sha256 = "1g08j89dfw3444chndqmn9jwpr07k279rry10sd45l8rv77kdwdf";
+      name = "kpimtextedit-22.12.2.tar.xz";
     };
   };
   kpkpass = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kpkpass-22.12.1.tar.xz";
-      sha256 = "1hp5d7yzklyi9fy1d3dn39xiaxrhvxskchdrpjs83q91l8c49750";
-      name = "kpkpass-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kpkpass-22.12.2.tar.xz";
+      sha256 = "1a8jgqyiv721plglvwsn7yj8zwh4rdz33g68qc23ka6g39s05nqn";
+      name = "kpkpass-22.12.2.tar.xz";
     };
   };
   kpmcore = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kpmcore-22.12.1.tar.xz";
-      sha256 = "13dpp7fm2750qbnwrp4rpj9kp9skpqkpq5jkj1s40b6267v7p7b4";
-      name = "kpmcore-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kpmcore-22.12.2.tar.xz";
+      sha256 = "1a7clvrqm7mn4qqxq9qba9lbvsj6y717xzdx8cwhkfkv1wwi92xj";
+      name = "kpmcore-22.12.2.tar.xz";
     };
   };
   kpublictransport = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kpublictransport-22.12.1.tar.xz";
-      sha256 = "1f8imxkdayyp8p30ld80jl5v2wlnajmxl03cysx016lckqzds60l";
-      name = "kpublictransport-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kpublictransport-22.12.2.tar.xz";
+      sha256 = "1r1hrnc17jkdd73qi9hr2f94f1ca19w1vf4hvc51hnzfmf71blqk";
+      name = "kpublictransport-22.12.2.tar.xz";
     };
   };
   kqtquickcharts = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kqtquickcharts-22.12.1.tar.xz";
-      sha256 = "1ys904z1c104zyi1184xj63nzhpgwraakmsgw6wfbfxpw6sjy293";
-      name = "kqtquickcharts-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kqtquickcharts-22.12.2.tar.xz";
+      sha256 = "0m2zapifyi7lxidnhiwic3gp0sz8b5mvhxkz098zzbyygfs8pzwr";
+      name = "kqtquickcharts-22.12.2.tar.xz";
     };
   };
   krdc = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/krdc-22.12.1.tar.xz";
-      sha256 = "1d8lm41i7mwcg5xd9hl9p32kajxz8iv26696f33z9kb5lhh8wv26";
-      name = "krdc-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/krdc-22.12.2.tar.xz";
+      sha256 = "1nalhjx4gjr783vbdf9rq5b7ix4af20sxnq446qmkcj923m5rlpy";
+      name = "krdc-22.12.2.tar.xz";
     };
   };
   kreversi = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kreversi-22.12.1.tar.xz";
-      sha256 = "1aq7qnnmpkkb41znzxvhbfnxr0c60irlirkw7jv2jf7rqlqhahls";
-      name = "kreversi-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kreversi-22.12.2.tar.xz";
+      sha256 = "0hsf6xkhradd5yy22rj338550h4ls058wzx820qbz3is0l7yh515";
+      name = "kreversi-22.12.2.tar.xz";
     };
   };
   krfb = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/krfb-22.12.1.tar.xz";
-      sha256 = "04bjybi15bar21334q9zpscw626fih5vnh1ndrz0q95sgyrcpd4z";
-      name = "krfb-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/krfb-22.12.2.tar.xz";
+      sha256 = "1fxzk5xrg57g84pwd23ibzmp587ly1l8i415mn5kiqkrvqb7i82i";
+      name = "krfb-22.12.2.tar.xz";
     };
   };
   kross-interpreters = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kross-interpreters-22.12.1.tar.xz";
-      sha256 = "1h97d5gn63r34h9hhn37zmwri1z63c1h30ridahqn45sn2pqigz7";
-      name = "kross-interpreters-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kross-interpreters-22.12.2.tar.xz";
+      sha256 = "18i86hh9rcjmmx8j30k5z8k6i56qk6rh1nyz2z8zzlcdmnzcnv36";
+      name = "kross-interpreters-22.12.2.tar.xz";
     };
   };
   kruler = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kruler-22.12.1.tar.xz";
-      sha256 = "18mp51hpqkc9wiwv1zdnx99xjjz58rvk7camz6fj8n4ns1j5q2g1";
-      name = "kruler-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kruler-22.12.2.tar.xz";
+      sha256 = "0pspihnp7bbmb26jzj6d616j8xmly65cs1h4w6mj5727pnprb4hf";
+      name = "kruler-22.12.2.tar.xz";
     };
   };
   ksanecore = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/ksanecore-22.12.1.tar.xz";
-      sha256 = "0cx4n1hdbdfwd86b29risbgg2fijyvjcf29k3qky9gk1c7cfil5d";
-      name = "ksanecore-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/ksanecore-22.12.2.tar.xz";
+      sha256 = "133j2q1dm3lxyq10aflaxbjaprzcg875hpfk59z0214cfgnln6hy";
+      name = "ksanecore-22.12.2.tar.xz";
     };
   };
   kshisen = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kshisen-22.12.1.tar.xz";
-      sha256 = "0phzfzvy8g5dcid92pbx288ix6ri3b9jx6slbqm2wv4p3r96l6hl";
-      name = "kshisen-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kshisen-22.12.2.tar.xz";
+      sha256 = "0siqribywssqkzjglb3vzizibjzxv8rgizjqbzxsf9frvm9pwc8d";
+      name = "kshisen-22.12.2.tar.xz";
     };
   };
   ksirk = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/ksirk-22.12.1.tar.xz";
-      sha256 = "13ykkkygs0xaxd907xq3a9di61p7pnxdggsfmfpz8zk5xawavx2q";
-      name = "ksirk-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/ksirk-22.12.2.tar.xz";
+      sha256 = "0i79iiaxqy0w2ikqx503vkdpf6ipwvhkcghhy8rmcqhvc8d1mglq";
+      name = "ksirk-22.12.2.tar.xz";
     };
   };
   ksmtp = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/ksmtp-22.12.1.tar.xz";
-      sha256 = "0vbwp2r90fxkmw51fjvphigqjj9lhk0dprb2wnfi9ik08iqc1dk7";
-      name = "ksmtp-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/ksmtp-22.12.2.tar.xz";
+      sha256 = "0d04n4i18zglmmdghbzqg75h7qpi19562mgch9aff7jdavx4w582";
+      name = "ksmtp-22.12.2.tar.xz";
     };
   };
   ksnakeduel = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/ksnakeduel-22.12.1.tar.xz";
-      sha256 = "16pismxhrygwcbsricmli91sj86w623wkmbblns3yjw7bxy6gg2m";
-      name = "ksnakeduel-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/ksnakeduel-22.12.2.tar.xz";
+      sha256 = "08wcqi4cwsb2icf40skkkzhvvpr2gshmjaa33al23b4fmmjbfxyq";
+      name = "ksnakeduel-22.12.2.tar.xz";
     };
   };
   kspaceduel = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kspaceduel-22.12.1.tar.xz";
-      sha256 = "0qlc3a05ppny6y2kzxqx817qcjmy5zal78bhhxlykn5l4m8hlis4";
-      name = "kspaceduel-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kspaceduel-22.12.2.tar.xz";
+      sha256 = "0ky59mrph08gpqs2yb6ykxb527qfaj6qgz5hs417a0bripjrznrm";
+      name = "kspaceduel-22.12.2.tar.xz";
     };
   };
   ksquares = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/ksquares-22.12.1.tar.xz";
-      sha256 = "1z52c6m7lx9vg8v7kxnblcpag9l3m0r97rv87s7m2g2d3rw4rfib";
-      name = "ksquares-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/ksquares-22.12.2.tar.xz";
+      sha256 = "1dxnhqr671mb2drzz1ybvg5iqm2sy3b6vmal0xyfda29zfs1pvia";
+      name = "ksquares-22.12.2.tar.xz";
     };
   };
   ksudoku = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/ksudoku-22.12.1.tar.xz";
-      sha256 = "00zylx2gla7c264csyix9z8k1h5zy2l0s9mrb2fds0i7i70gwcsw";
-      name = "ksudoku-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/ksudoku-22.12.2.tar.xz";
+      sha256 = "13s44cq0bz0r914ybll8p2f5jr9nfdvz4jx0inc2wzx58rcf6xw9";
+      name = "ksudoku-22.12.2.tar.xz";
     };
   };
   ksystemlog = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/ksystemlog-22.12.1.tar.xz";
-      sha256 = "0y7xjf8z8myg3yv7rcdrqj15hj74vibn6myhspb2cn300z617rhr";
-      name = "ksystemlog-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/ksystemlog-22.12.2.tar.xz";
+      sha256 = "10ax7x6qy7wnnf4pjazjqw43dp8y8lycibqv3sxqqykwkvvfhmyi";
+      name = "ksystemlog-22.12.2.tar.xz";
     };
   };
   kteatime = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kteatime-22.12.1.tar.xz";
-      sha256 = "0w7kvvs5w6zhahr1gq8gqv5sljfnp1bwznjammvc1hnqy1f4pj3n";
-      name = "kteatime-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kteatime-22.12.2.tar.xz";
+      sha256 = "1pa58lmp7gv8vm34b1pypv4m5rw8xlw6iydbsq0j6g2xlwjypx6f";
+      name = "kteatime-22.12.2.tar.xz";
     };
   };
   ktimer = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/ktimer-22.12.1.tar.xz";
-      sha256 = "0mid32qr2jgn048vsv7j1jljxzwa87lfh0ybxp94c29z2nkxbxnp";
-      name = "ktimer-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/ktimer-22.12.2.tar.xz";
+      sha256 = "1hmg5hni3yqyrz7p1nm54gr14p2iz7q9yr803sh8k5f60xmr58j4";
+      name = "ktimer-22.12.2.tar.xz";
     };
   };
   ktnef = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/ktnef-22.12.1.tar.xz";
-      sha256 = "0pcl7iaq1ipab5gg60w9wczkj8q7mnk62na2kajbgrmaw61slnj0";
-      name = "ktnef-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/ktnef-22.12.2.tar.xz";
+      sha256 = "03rjdpavqvhipla84lr9x9fq5jmx7zvfnngzldn94acra2806sbj";
+      name = "ktnef-22.12.2.tar.xz";
     };
   };
   ktorrent = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/ktorrent-22.12.1.tar.xz";
-      sha256 = "093dc7gd9g05v78l5xq3c4k6kqx3x6c5n4w24mzq88x9ilf19jfw";
-      name = "ktorrent-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/ktorrent-22.12.2.tar.xz";
+      sha256 = "008676q9v9psyb0jdkmbj7zbmp6y1mjn3ihbx4zmxv3swzd95dgz";
+      name = "ktorrent-22.12.2.tar.xz";
     };
   };
   ktouch = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/ktouch-22.12.1.tar.xz";
-      sha256 = "1zw6fkf8kcf1wc63bnc3f2i1ahq7y5vr3068yf49rxvd6dkmwxaw";
-      name = "ktouch-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/ktouch-22.12.2.tar.xz";
+      sha256 = "1f50wm5xqdyk5v15k144dq15schb3l5xfpawqv38n0r16jj3ql1b";
+      name = "ktouch-22.12.2.tar.xz";
     };
   };
   ktp-accounts-kcm = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/ktp-accounts-kcm-22.12.1.tar.xz";
-      sha256 = "00sc1jwrqwvia9mylb1xizq0nvkb2zzh72vh9ycpxbxc59x3jdpa";
-      name = "ktp-accounts-kcm-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/ktp-accounts-kcm-22.12.2.tar.xz";
+      sha256 = "1lcchdhxj9xba2l8sqv6xhan1559asncy753idy95lzbk10algqf";
+      name = "ktp-accounts-kcm-22.12.2.tar.xz";
     };
   };
   ktp-approver = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/ktp-approver-22.12.1.tar.xz";
-      sha256 = "1s26y6wmn1m65rk8v1hd511qk21ll52p62hqp39gy4k2wivs1w5y";
-      name = "ktp-approver-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/ktp-approver-22.12.2.tar.xz";
+      sha256 = "1696p98aarmi8lf9n4pzv6rhpbdzn6gs5ci5ms2ypazv1a6jsi3v";
+      name = "ktp-approver-22.12.2.tar.xz";
     };
   };
   ktp-auth-handler = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/ktp-auth-handler-22.12.1.tar.xz";
-      sha256 = "0qcklfnr5nm8c5x5p52nyjkkl2xjw5jzsnn5wsav8bzcm7pfrvp8";
-      name = "ktp-auth-handler-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/ktp-auth-handler-22.12.2.tar.xz";
+      sha256 = "033g8ail8qkv34g1h2ns9wyp64qmz59v1180n83bc9k3jzsnrk2q";
+      name = "ktp-auth-handler-22.12.2.tar.xz";
     };
   };
   ktp-call-ui = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/ktp-call-ui-22.12.1.tar.xz";
-      sha256 = "1v60czwgiad0psas4ky7psyba75bxlg1xry26qrh3xp0r67a2gg3";
-      name = "ktp-call-ui-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/ktp-call-ui-22.12.2.tar.xz";
+      sha256 = "030rzda1l5vir1hcahdirh5n3d49c74m1ijag3cxjip7mv39q7mq";
+      name = "ktp-call-ui-22.12.2.tar.xz";
     };
   };
   ktp-common-internals = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/ktp-common-internals-22.12.1.tar.xz";
-      sha256 = "0j48s6dk8a0925c84iwwk9j3vyw5lnx7mc9jfwaw523qi3pdhc60";
-      name = "ktp-common-internals-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/ktp-common-internals-22.12.2.tar.xz";
+      sha256 = "1d9kzlbf28gprncw98ldwd32cvi4gpi5njb281z5fn1z8m2q6qxl";
+      name = "ktp-common-internals-22.12.2.tar.xz";
     };
   };
   ktp-contact-list = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/ktp-contact-list-22.12.1.tar.xz";
-      sha256 = "09dhr3vclymbkhl1zcd1gqpln5gdb6x4pa3as9gygqfiginnzbqc";
-      name = "ktp-contact-list-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/ktp-contact-list-22.12.2.tar.xz";
+      sha256 = "1xwx74870gqgamb5j6mnngc9l4vyjplnhi7bjf0ik7srg1lq4f34";
+      name = "ktp-contact-list-22.12.2.tar.xz";
     };
   };
   ktp-contact-runner = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/ktp-contact-runner-22.12.1.tar.xz";
-      sha256 = "0d8fj2lf2h1bi36mv2yakc1nz8wmqd2znjx4vjmj7cf49jpr9jlk";
-      name = "ktp-contact-runner-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/ktp-contact-runner-22.12.2.tar.xz";
+      sha256 = "13j9vjdscdm5ljkqi4hy2kghz5w2r6lha78chyyzg3yjdrwayqp5";
+      name = "ktp-contact-runner-22.12.2.tar.xz";
     };
   };
   ktp-desktop-applets = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/ktp-desktop-applets-22.12.1.tar.xz";
-      sha256 = "1wiwflsavbq971mrycn2qrb5xngd6kmph0xwmxj001r3vj6wmxvx";
-      name = "ktp-desktop-applets-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/ktp-desktop-applets-22.12.2.tar.xz";
+      sha256 = "1dxb0n8lq9d31yqrhx5jrqxj9j69x5qq5yq89lfipjz3xmqvws84";
+      name = "ktp-desktop-applets-22.12.2.tar.xz";
     };
   };
   ktp-filetransfer-handler = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/ktp-filetransfer-handler-22.12.1.tar.xz";
-      sha256 = "0wklr4k2ybbpla0ybnqcj8ms46r14v47ldgy6pkba3lcvydn7zs3";
-      name = "ktp-filetransfer-handler-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/ktp-filetransfer-handler-22.12.2.tar.xz";
+      sha256 = "0dqp2rzld67qlxxj85bi331jn8m6rc7mdd851h3396j6cz6g8bm5";
+      name = "ktp-filetransfer-handler-22.12.2.tar.xz";
     };
   };
   ktp-kded-module = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/ktp-kded-module-22.12.1.tar.xz";
-      sha256 = "123kvzn2cp2gkpgs3wqigzdmxval39jr0xwwr9mrfnbsdyf9cqs1";
-      name = "ktp-kded-module-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/ktp-kded-module-22.12.2.tar.xz";
+      sha256 = "0bpvmf9a9hkiz5f482fnc4qf0imys82ax5iz0rz32blp5j8cydil";
+      name = "ktp-kded-module-22.12.2.tar.xz";
     };
   };
   ktp-send-file = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/ktp-send-file-22.12.1.tar.xz";
-      sha256 = "190gv19fzarj9mm8xp282sqag85hpam9sjiggcixqzcdmwp509z0";
-      name = "ktp-send-file-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/ktp-send-file-22.12.2.tar.xz";
+      sha256 = "0alfkv94s2zxxsxcm67dxvw3j9r5qj8wcn5w40wrp8qw93wigddy";
+      name = "ktp-send-file-22.12.2.tar.xz";
     };
   };
   ktp-text-ui = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/ktp-text-ui-22.12.1.tar.xz";
-      sha256 = "1zdxjf2qvi4cg0hk9x9dv91gay4sqpp6h92vy8pi2fids98b5qa6";
-      name = "ktp-text-ui-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/ktp-text-ui-22.12.2.tar.xz";
+      sha256 = "0ryvi9qsi9bh6c1jjpq69bpgzshp3qi1ap7m9xar8icjbih3nllh";
+      name = "ktp-text-ui-22.12.2.tar.xz";
     };
   };
   ktuberling = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/ktuberling-22.12.1.tar.xz";
-      sha256 = "0y7rf74pqd9cjh59w5hz59lixzx8l3qxaaqjyrbrrhal90yxq1g7";
-      name = "ktuberling-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/ktuberling-22.12.2.tar.xz";
+      sha256 = "13ks4ai28mb3fhjz2nvlwpb1997pp95l7bdw851i9d3lp2rr8bgn";
+      name = "ktuberling-22.12.2.tar.xz";
     };
   };
   kturtle = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kturtle-22.12.1.tar.xz";
-      sha256 = "0w3kki02z0hhldalyf08nnvplska10v7d01bkgx5syrlnq9rvafb";
-      name = "kturtle-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kturtle-22.12.2.tar.xz";
+      sha256 = "18zcq2y48l7nzg20bv8kx370s4rfwl6xix452p6bhbbik7msfr85";
+      name = "kturtle-22.12.2.tar.xz";
     };
   };
   kubrick = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kubrick-22.12.1.tar.xz";
-      sha256 = "0azr8j3070j6h7c3alkb559i2b8zb4kvazn6dqavj9bpwmymlpnk";
-      name = "kubrick-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kubrick-22.12.2.tar.xz";
+      sha256 = "02npa6jlzy73zn10kl6nnglagwpzbynk3m6q4a92897xmlzsx537";
+      name = "kubrick-22.12.2.tar.xz";
     };
   };
   kwalletmanager = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kwalletmanager-22.12.1.tar.xz";
-      sha256 = "0anas3gnkhk1zinjjpixmlcj00bl2q3s5xb21mk1b4wzyz15w20g";
-      name = "kwalletmanager-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kwalletmanager-22.12.2.tar.xz";
+      sha256 = "1khbxnzciyi4l5dv6xkk5pjw1qk2wbn6l5n8v01azwkllh7wps4q";
+      name = "kwalletmanager-22.12.2.tar.xz";
     };
   };
   kwave = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kwave-22.12.1.tar.xz";
-      sha256 = "0cvlyrhfw7mc58c25y9cic6c39jc42h3kygdy0v1fp8bg93xzzg3";
-      name = "kwave-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kwave-22.12.2.tar.xz";
+      sha256 = "0fz23sxn7yp5qvahyjp3ifl7fp7wm18jv20p0fiaq6xsj1q6nf2r";
+      name = "kwave-22.12.2.tar.xz";
     };
   };
   kwordquiz = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/kwordquiz-22.12.1.tar.xz";
-      sha256 = "1xzs0rkmk1mnlss31qhcbwmm6ss9f7my64wsiyfp67rchz9gbl31";
-      name = "kwordquiz-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/kwordquiz-22.12.2.tar.xz";
+      sha256 = "0jadvh00pxjy9bzs2kvn3raywl569rva1n9pa3v0jjgpaa6pkck8";
+      name = "kwordquiz-22.12.2.tar.xz";
     };
   };
   libgravatar = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/libgravatar-22.12.1.tar.xz";
-      sha256 = "0dpvcw5793fsmr23zvnwn2kr194bq880pb3xpq77z9b00yhm6i26";
-      name = "libgravatar-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/libgravatar-22.12.2.tar.xz";
+      sha256 = "1paxv6x8sqzm8xhhnv7f2llk3vyyg9nir2fkdly1gi6b9nl1649q";
+      name = "libgravatar-22.12.2.tar.xz";
     };
   };
   libkcddb = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/libkcddb-22.12.1.tar.xz";
-      sha256 = "0w6d2qn4xzxywqj3khbzz3g9lgq5bvimvwqjs1p7i6hak5y4aa0f";
-      name = "libkcddb-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/libkcddb-22.12.2.tar.xz";
+      sha256 = "1z04y7ybyfpdzapa0i27w5ryymqfbk7p96ifkhmzf79xvl04g805";
+      name = "libkcddb-22.12.2.tar.xz";
     };
   };
   libkcompactdisc = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/libkcompactdisc-22.12.1.tar.xz";
-      sha256 = "1lv94pzyyh90ga18flky096jdbjnf2rl1wn0p17w4lqlhm2n6d40";
-      name = "libkcompactdisc-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/libkcompactdisc-22.12.2.tar.xz";
+      sha256 = "169hbqyxy7nhddv3428ynv487fga2yz1m89cj9gjyhpj07pv3df4";
+      name = "libkcompactdisc-22.12.2.tar.xz";
     };
   };
   libkdcraw = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/libkdcraw-22.12.1.tar.xz";
-      sha256 = "1sv5mkpf9r7vicyn7kxiaa7ykr81c39hnzh45in95m3ygy9p22lb";
-      name = "libkdcraw-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/libkdcraw-22.12.2.tar.xz";
+      sha256 = "11pnbbavviiryyia0ciyfrdhby4f76j988jd91s2hbg2pwh0l1hz";
+      name = "libkdcraw-22.12.2.tar.xz";
     };
   };
   libkdegames = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/libkdegames-22.12.1.tar.xz";
-      sha256 = "0agyf6zvr24h550jagpngndmag6xmkjc7m0qmc9mjjk2yg6ildcm";
-      name = "libkdegames-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/libkdegames-22.12.2.tar.xz";
+      sha256 = "1x5bi4r6lsxrc68swvrapmszb1hi041aim5pkkp96mka3s97ybrz";
+      name = "libkdegames-22.12.2.tar.xz";
     };
   };
   libkdepim = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/libkdepim-22.12.1.tar.xz";
-      sha256 = "1n6v9k1gwgvwjw0fqyj4vq9hw5kzy75dl3h6fmh4cyww9hjrjibl";
-      name = "libkdepim-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/libkdepim-22.12.2.tar.xz";
+      sha256 = "1c3bry6z9qi3fhybv018rbrwy4an5km94gygb5jyrkfgpdy94w7h";
+      name = "libkdepim-22.12.2.tar.xz";
     };
   };
   libkeduvocdocument = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/libkeduvocdocument-22.12.1.tar.xz";
-      sha256 = "08svz6c2w9lyax0x6gj8zxikz3nzna0r2l1s41b3bhpjs3y3jkf4";
-      name = "libkeduvocdocument-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/libkeduvocdocument-22.12.2.tar.xz";
+      sha256 = "1ndzfyf7fn0saska59gvwhidq81arxnxx28ji66fdy7kvbr4a1bg";
+      name = "libkeduvocdocument-22.12.2.tar.xz";
     };
   };
   libkexiv2 = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/libkexiv2-22.12.1.tar.xz";
-      sha256 = "1rxrw0m3wxdjzlc0plh0l0qpia6ipbx562m5dq9b9w2ppyxk8213";
-      name = "libkexiv2-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/libkexiv2-22.12.2.tar.xz";
+      sha256 = "0034lcsgcfdlkmz6vghxbbsvw3cr32hv6vh9hffz033j2035vc8l";
+      name = "libkexiv2-22.12.2.tar.xz";
     };
   };
   libkgapi = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/libkgapi-22.12.1.tar.xz";
-      sha256 = "0i6ip7vrgvfzx27mjr2hyny6yfi622b5q0gp7kpzs95gnfc2f60i";
-      name = "libkgapi-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/libkgapi-22.12.2.tar.xz";
+      sha256 = "1n418dsic6jshqahby5drcngd72z6wg23fa9f1wi3h64z76qdddz";
+      name = "libkgapi-22.12.2.tar.xz";
     };
   };
   libkipi = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/libkipi-22.12.1.tar.xz";
-      sha256 = "01xyglfzlk6aczxqcg51yx723p6i0m6d91kwixbj0nzkmjaafza2";
-      name = "libkipi-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/libkipi-22.12.2.tar.xz";
+      sha256 = "05vrh94vhklyq7bvpfd9wj54hs48zhbn2z17ln75snvzans7mjq9";
+      name = "libkipi-22.12.2.tar.xz";
     };
   };
   libkleo = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/libkleo-22.12.1.tar.xz";
-      sha256 = "13flblvkglj25af4jhn9qd0w2krmmmc9icgrppxi8cnlrjyb579y";
-      name = "libkleo-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/libkleo-22.12.2.tar.xz";
+      sha256 = "10w14qvflqc9cx5wrgapgyidnj43ik6dl6s36y2k2qw691a3jrrx";
+      name = "libkleo-22.12.2.tar.xz";
     };
   };
   libkmahjongg = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/libkmahjongg-22.12.1.tar.xz";
-      sha256 = "1x64iv0c0b1hpn0aj6scq1dz22w95fr1ikq317zvb3vff6wwrbwm";
-      name = "libkmahjongg-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/libkmahjongg-22.12.2.tar.xz";
+      sha256 = "0h09d2zb2lihwvr18vl77k5bl64zrpp5wn2nlf1czwkafna83pzy";
+      name = "libkmahjongg-22.12.2.tar.xz";
     };
   };
   libkomparediff2 = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/libkomparediff2-22.12.1.tar.xz";
-      sha256 = "16bs5ifvprwjk0gkgp3vgqn2mgvzjkv4gm338xn58ziiisk0wq0m";
-      name = "libkomparediff2-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/libkomparediff2-22.12.2.tar.xz";
+      sha256 = "1gwc1dga01f8s2gapngw6zrvns3ks5sdkga0hmv5hrxi2zyx7vm3";
+      name = "libkomparediff2-22.12.2.tar.xz";
     };
   };
   libksane = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/libksane-22.12.1.tar.xz";
-      sha256 = "03kp3jq6y8ia2jshxrq74knazmb2v7i8q5pjv2w11v3gl5m9j0kw";
-      name = "libksane-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/libksane-22.12.2.tar.xz";
+      sha256 = "0xj7vc2hnzgg0z14nh1z5ik4fqkszxjvvjh68qn64xrsf57g4994";
+      name = "libksane-22.12.2.tar.xz";
     };
   };
   libksieve = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/libksieve-22.12.1.tar.xz";
-      sha256 = "0wc505rphvywvixclh17abqla6nnyx8i8j4aysisfzjxkfwi1lsk";
-      name = "libksieve-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/libksieve-22.12.2.tar.xz";
+      sha256 = "16507jn2zzvcg4a4ka870q716m696j1sbjfgnsh46vdy71zkxnrr";
+      name = "libksieve-22.12.2.tar.xz";
     };
   };
   libktorrent = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/libktorrent-22.12.1.tar.xz";
-      sha256 = "14kk8r67v6wssijqlj6p8sah89cxjgn8420pj4m0cvb4bhkf3vjd";
-      name = "libktorrent-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/libktorrent-22.12.2.tar.xz";
+      sha256 = "15npc4n6p5s9z472ww3j8hxbmnvsdjp032zl4004794gwi7iph0r";
+      name = "libktorrent-22.12.2.tar.xz";
     };
   };
   lokalize = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/lokalize-22.12.1.tar.xz";
-      sha256 = "1mkqk6azf2253z0ifj9y0wf8wdbxwhvn4k659cy3hcdfzd9a73nd";
-      name = "lokalize-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/lokalize-22.12.2.tar.xz";
+      sha256 = "1fmi1szwif5absg3czzjzh28nwa6k9j332gsi39c9jrznrkfsmyr";
+      name = "lokalize-22.12.2.tar.xz";
     };
   };
   lskat = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/lskat-22.12.1.tar.xz";
-      sha256 = "0srx44k6zlsskl2mh0xrprxzhfm98ywlvc1br8l639vvr5mx2ms9";
-      name = "lskat-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/lskat-22.12.2.tar.xz";
+      sha256 = "1199glblbi2hbkyr2bd67v7ybsd9qpbmj9nbyswdis9gmk4jd0fp";
+      name = "lskat-22.12.2.tar.xz";
     };
   };
   mailcommon = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/mailcommon-22.12.1.tar.xz";
-      sha256 = "009cgafhq26nqf1km4lcmypw1y0dig06wmy9rby4pis1f3ikvg5w";
-      name = "mailcommon-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/mailcommon-22.12.2.tar.xz";
+      sha256 = "171p4s5mfsa9lib6yk4jinircsz4rgry1x517ixxp8j5y7gm06b7";
+      name = "mailcommon-22.12.2.tar.xz";
     };
   };
   mailimporter = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/mailimporter-22.12.1.tar.xz";
-      sha256 = "1cgpxavsla32081mynmc4jj6xyg1ahwvqpwvllzdgw060m190r5n";
-      name = "mailimporter-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/mailimporter-22.12.2.tar.xz";
+      sha256 = "1mvbvj7h476a3s2nxgzwbpsv48l53h6gvlkwa9lpj0llsl3xzc4z";
+      name = "mailimporter-22.12.2.tar.xz";
     };
   };
   marble = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/marble-22.12.1.tar.xz";
-      sha256 = "1hhsfzcqg7pzj02j56zgz0n36ps7y8rkpnpbnn14c8l1xvic9x2v";
-      name = "marble-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/marble-22.12.2.tar.xz";
+      sha256 = "0fnsxpa75h2s5ak5ydv6v1wpsdxgkq7aqa2ywb65fl2w7knnm6pd";
+      name = "marble-22.12.2.tar.xz";
     };
   };
   markdownpart = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/markdownpart-22.12.1.tar.xz";
-      sha256 = "1c8hacz0rqgawmvg2vk0m9sbz14s9z4h0fxxbism1pn3xs7nxdhm";
-      name = "markdownpart-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/markdownpart-22.12.2.tar.xz";
+      sha256 = "1w1p8q7rzbmw6q16nawiz2pzi1hgz3bsw6gzccwlpz76gsqrlfpy";
+      name = "markdownpart-22.12.2.tar.xz";
     };
   };
   mbox-importer = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/mbox-importer-22.12.1.tar.xz";
-      sha256 = "1wy46bkm69hpv2rl0mcq1xdklr54clnqvskadny58pj8g9krjcnr";
-      name = "mbox-importer-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/mbox-importer-22.12.2.tar.xz";
+      sha256 = "00lccs9jm02j2rr5ia8wamx6y220z8ix5mjn8c3i6gampybv0446";
+      name = "mbox-importer-22.12.2.tar.xz";
     };
   };
   messagelib = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/messagelib-22.12.1.tar.xz";
-      sha256 = "09w2n3wvs5fdbq5nbr9fdigjsxqrsi2dx6zxpgd9jf1m1bmcfd7y";
-      name = "messagelib-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/messagelib-22.12.2.tar.xz";
+      sha256 = "11c199q82w16nkx9mwswzg83lj4mv06vnv9dm4gqsg5rk7vf3jsz";
+      name = "messagelib-22.12.2.tar.xz";
     };
   };
   minuet = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/minuet-22.12.1.tar.xz";
-      sha256 = "0zyrbccs2knzj19gh9ykqcyn5j8z9lxnwy15lb2f7h95hqqkn1xy";
-      name = "minuet-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/minuet-22.12.2.tar.xz";
+      sha256 = "1j9n7wqmvw27zwmk0ayl7jlr2i9wmd25b84m7pa9vhm34kgi1cc3";
+      name = "minuet-22.12.2.tar.xz";
     };
   };
   okular = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/okular-22.12.1.tar.xz";
-      sha256 = "0w0agchkh0fszhvshqkvxs4z0i3q1vnaijqkzm119y1pjwynfkaw";
-      name = "okular-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/okular-22.12.2.tar.xz";
+      sha256 = "0l0iakc8zyj8xnv70hwf9kp1h0ayai7hffwi06p6v6nk5f0wnbjw";
+      name = "okular-22.12.2.tar.xz";
     };
   };
   palapeli = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/palapeli-22.12.1.tar.xz";
-      sha256 = "0r26nlh26f0wwwg19ppq99ljsb0mfpi034h4g7fix5cq5ps0nyk5";
-      name = "palapeli-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/palapeli-22.12.2.tar.xz";
+      sha256 = "19s05d7v1x06ywcdfz5ch61nm4igj1493h9v3vkvp9ky4q6asspi";
+      name = "palapeli-22.12.2.tar.xz";
     };
   };
   parley = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/parley-22.12.1.tar.xz";
-      sha256 = "02gqylb3liynnjq1vl67y3zkcadnpixaz3zlfx7j8zxz2p2zlxlb";
-      name = "parley-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/parley-22.12.2.tar.xz";
+      sha256 = "0sdls4f31k99p3ls3ibg0qqcrgq6c3lf8wmllcj4xaps84y1ar5k";
+      name = "parley-22.12.2.tar.xz";
     };
   };
   partitionmanager = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/partitionmanager-22.12.1.tar.xz";
-      sha256 = "06ja3qnxshcg0hxczh6z6wc76dcsm41in8np07ch4l13d6nkpqpj";
-      name = "partitionmanager-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/partitionmanager-22.12.2.tar.xz";
+      sha256 = "1l3nkk4jbzz4kmv1ibyzji5milnjjnpbq9xblazd8y52knqlaqk0";
+      name = "partitionmanager-22.12.2.tar.xz";
     };
   };
   picmi = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/picmi-22.12.1.tar.xz";
-      sha256 = "06bhkxqhwmk7hpmcsn0s9bql4anlk260dz63g6bcx4c93ln01ypq";
-      name = "picmi-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/picmi-22.12.2.tar.xz";
+      sha256 = "0dhqln0y366jrf5xs9q6ml8cc4rzi3brcaww96i4zhs707xiv8bb";
+      name = "picmi-22.12.2.tar.xz";
     };
   };
   pim-data-exporter = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/pim-data-exporter-22.12.1.tar.xz";
-      sha256 = "1cijyd6qscghppcspimdc7kdvv4la6mbk57z9sj5agx2i05xsda6";
-      name = "pim-data-exporter-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/pim-data-exporter-22.12.2.tar.xz";
+      sha256 = "11qxbvrdcfhfbvnnc7f5v6vmfx04vkavwam60q39bvm5y1qyhnq3";
+      name = "pim-data-exporter-22.12.2.tar.xz";
     };
   };
   pim-sieve-editor = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/pim-sieve-editor-22.12.1.tar.xz";
-      sha256 = "1nx1vahgxr175fplm4rv7frlr53fqn50xmfsaph42idi7nnqcrl4";
-      name = "pim-sieve-editor-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/pim-sieve-editor-22.12.2.tar.xz";
+      sha256 = "0d2hsrp53wv1vzrijnqzx1faz1aqfdkx020v6l132haywz1f44jh";
+      name = "pim-sieve-editor-22.12.2.tar.xz";
     };
   };
   pimcommon = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/pimcommon-22.12.1.tar.xz";
-      sha256 = "128nqsxw275zi6dn3v1pnip9nhraz6pqjlzklkqm5qljfs5z6wk1";
-      name = "pimcommon-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/pimcommon-22.12.2.tar.xz";
+      sha256 = "1d2m256kd8lyv165jvswqw91wkkhxgpxf73hfw1rlwzvdlpyy5qd";
+      name = "pimcommon-22.12.2.tar.xz";
     };
   };
   poxml = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/poxml-22.12.1.tar.xz";
-      sha256 = "0rs0bl0vg8qjaxgxbhlv90rgc7y13xg47j9k6v1q1v0gz07l8ms6";
-      name = "poxml-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/poxml-22.12.2.tar.xz";
+      sha256 = "0n3y1208ffya4p1lbbyj2g2g1mcw63h27wihxijax3iyp6lv6wwx";
+      name = "poxml-22.12.2.tar.xz";
     };
   };
   print-manager = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/print-manager-22.12.1.tar.xz";
-      sha256 = "09y1x6if1cxsb6xh9b9alfxrfpnzymm71v6hjc0b13jalg7bha1b";
-      name = "print-manager-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/print-manager-22.12.2.tar.xz";
+      sha256 = "1w1jrqvw10brn7gcpkzcq5618wcjbl9lqplr9nw5h2ag31b8gzhs";
+      name = "print-manager-22.12.2.tar.xz";
     };
   };
   rocs = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/rocs-22.12.1.tar.xz";
-      sha256 = "032jd0r7wyl33y24wnb95vz70kciyw132ph355ln6vrkkymmfy7w";
-      name = "rocs-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/rocs-22.12.2.tar.xz";
+      sha256 = "0xjxb1hgcyglnycywgq529sh5722chdngmby5cm4bhcjnmysr3vh";
+      name = "rocs-22.12.2.tar.xz";
     };
   };
   signon-kwallet-extension = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/signon-kwallet-extension-22.12.1.tar.xz";
-      sha256 = "1pvm1046mp0dlal9ffr455yhvv0689c4iaiv2vkdz7p2lf3745wh";
-      name = "signon-kwallet-extension-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/signon-kwallet-extension-22.12.2.tar.xz";
+      sha256 = "1b7dhmpycdvvz269kphbddk9xrbhnq3d51mjxvp4aahziyqvjhr2";
+      name = "signon-kwallet-extension-22.12.2.tar.xz";
     };
   };
   skanlite = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/skanlite-22.12.1.tar.xz";
-      sha256 = "1j00z785ajqj61qsdbq7pwnw5pjsfkqpk52s7li2kkmikmfhqsq8";
-      name = "skanlite-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/skanlite-22.12.2.tar.xz";
+      sha256 = "17jjx74syb2j7lrqjwfpym3wlk9cq5adgpf539k4zkszxhcqd4i0";
+      name = "skanlite-22.12.2.tar.xz";
     };
   };
   skanpage = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/skanpage-22.12.1.tar.xz";
-      sha256 = "0wnkw2ybd4x35c1jfx6rmdj4iz4gh9bpfdc5ydri790l7c2zz1w4";
-      name = "skanpage-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/skanpage-22.12.2.tar.xz";
+      sha256 = "0ylh3grlfl77my135lszlz53fbhxvwyazf5aanhj33ryqwwyy925";
+      name = "skanpage-22.12.2.tar.xz";
     };
   };
   spectacle = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/spectacle-22.12.1.tar.xz";
-      sha256 = "05pihywsbml6ncvzd9wih9bm0bwdxvlps9678vai9rdxks7apa78";
-      name = "spectacle-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/spectacle-22.12.2.tar.xz";
+      sha256 = "1gsz3wsir41a8ncyjlmfk8313c88x215myqgs3917wsb9f8x358j";
+      name = "spectacle-22.12.2.tar.xz";
     };
   };
   step = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/step-22.12.1.tar.xz";
-      sha256 = "1k8s8cyfz895sx5b0w4a71nrsx89zkxk7c8a8fr6jxybgf9gnxz2";
-      name = "step-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/step-22.12.2.tar.xz";
+      sha256 = "056lhpnfjayv6qnng0g6pbr91zqhj0vzk2k87kj7k6snbhbvfm1w";
+      name = "step-22.12.2.tar.xz";
     };
   };
   svgpart = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/svgpart-22.12.1.tar.xz";
-      sha256 = "08ffgwm7s8r8yc6j956j08y8dikmgssv0h0xlmk6wlxl0bryb4fr";
-      name = "svgpart-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/svgpart-22.12.2.tar.xz";
+      sha256 = "0c3b3l86a1di6k6jjf359hdrdxpyxj2fif7kci41y1ig4hipra4x";
+      name = "svgpart-22.12.2.tar.xz";
     };
   };
   sweeper = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/sweeper-22.12.1.tar.xz";
-      sha256 = "0an6md9nk8sv2bmjcvghjxydpdz0rf4bhianym22gzsyxxi0bccj";
-      name = "sweeper-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/sweeper-22.12.2.tar.xz";
+      sha256 = "0mj3vhlhjm768zqi0fzs1zwcm566gpr23d36pl436y0rb3d9fm2c";
+      name = "sweeper-22.12.2.tar.xz";
     };
   };
   umbrello = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/umbrello-22.12.1.tar.xz";
-      sha256 = "1d72808jwgjwzjkj5kw7wvkfvk05x8w0x2abzsbzhl9qf06jgn1h";
-      name = "umbrello-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/umbrello-22.12.2.tar.xz";
+      sha256 = "0l5rpi7nmky2q2rcnq66jx7g1wra2a21b2dq0hpnjn1f9fskxa97";
+      name = "umbrello-22.12.2.tar.xz";
     };
   };
   yakuake = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/yakuake-22.12.1.tar.xz";
-      sha256 = "0qh48y2jj7lxn0lqyff5s93s4csyw12da6jcixbmcmnm3z33p09l";
-      name = "yakuake-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/yakuake-22.12.2.tar.xz";
+      sha256 = "07av7ikj70kj4xwjml2him4lin76gqzs3zrrz2w7q75m6m9qqzpj";
+      name = "yakuake-22.12.2.tar.xz";
     };
   };
   zanshin = {
-    version = "22.12.1";
+    version = "22.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/22.12.1/src/zanshin-22.12.1.tar.xz";
-      sha256 = "002smc57r54fs4c2ngk8k20wjjk3khmyfpjlw6hmxbn1hnzl609w";
-      name = "zanshin-22.12.1.tar.xz";
+      url = "${mirror}/stable/release-service/22.12.2/src/zanshin-22.12.2.tar.xz";
+      sha256 = "18df7by60w5vcjy330y10pnzg3xar8i6273q9zba81qkvpvqkwn2";
+      name = "zanshin-22.12.2.tar.xz";
     };
   };
 }
