From: =?utf-8?q?Andr=C3=A9_Vitor_de_Lima_Matos?= <andre.vmatos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] plasma/mobileGear: 21.08 -> 22.02
Date: Mon, 16 May 2022 12:56:55 +0000
Message-ID: <173264.patch.5fc59468ee1a@nixpkgs.nixlore.dev>
In-Reply-To: <173264@nixpkgs.nixlore.dev>
References: <173264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173264/commits/5fc59468ee1a54730e618adee3c67b925773afeb
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needed to compile against kf5.94
---
 pkgs/applications/plasma-mobile/fetch.sh |   2 +-
 pkgs/applications/plasma-mobile/srcs.nix | 184 +++++++++++++----------
 2 files changed, 109 insertions(+), 77 deletions(-)

diff --git a/pkgs/applications/plasma-mobile/fetch.sh b/pkgs/applications/plasma-mobile/fetch.sh
index 14995aeb2b7f..0cd616ed16fd 100644
--- a/pkgs/applications/plasma-mobile/fetch.sh
+++ b/pkgs/applications/plasma-mobile/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/plasma-mobile/21.08/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/plasma-mobile/22.02/ -A '*.tar.xz' )
diff --git a/pkgs/applications/plasma-mobile/srcs.nix b/pkgs/applications/plasma-mobile/srcs.nix
index 06b551a94cf4..acb454ca640f 100644
--- a/pkgs/applications/plasma-mobile/srcs.nix
+++ b/pkgs/applications/plasma-mobile/srcs.nix
@@ -4,155 +4,187 @@
 
 {
   alligator = {
-    version = "21.08";
+    version = "22.02";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.08/alligator-21.08.tar.xz";
-      sha256 = "1dhwfwd1v5wmx3sldpygb79kz87j13wd0arhlkm94z1whsixan0q";
-      name = "alligator-21.08.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.02/alligator-22.02.tar.xz";
+      sha256 = "0dwb102wrmgnk5grrdb21m0xw9d9sjkmr55csr3c59bffh2pyvpa";
+      name = "alligator-22.02.tar.xz";
     };
   };
   angelfish = {
-    version = "21.08";
+    version = "22.02";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.08/angelfish-21.08.tar.xz";
-      sha256 = "1gzvlha159bw767mj8lisn89592j4j4dazzfws3v4anddjh60xnh";
-      name = "angelfish-21.08.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.02/angelfish-22.02.tar.xz";
+      sha256 = "0v0fvv1y0n0ajnz9mv6rqhqxdncq0bfxggxjg7b5wixv028zb3zp";
+      name = "angelfish-22.02.tar.xz";
     };
   };
   audiotube = {
-    version = "21.08";
+    version = "22.02";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.08/audiotube-21.08.tar.xz";
-      sha256 = "14h4xna9v70lmp7cfpvdnz0f5a4gwgj0q3byccmawm38xsv15v8c";
-      name = "audiotube-21.08.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.02/audiotube-22.02.tar.xz";
+      sha256 = "1gr2i3kxxb97jvjjb5chflwmniysisr3ivqxhpl3qwryxy04lfy4";
+      name = "audiotube-22.02.tar.xz";
     };
   };
   calindori = {
-    version = "21.08";
+    version = "22.02";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.08/calindori-21.08.tar.xz";
-      sha256 = "08s16a8skh02n8ygqwryxpzczj5aqr5k58aijaz2gzx45m7ym31b";
-      name = "calindori-21.08.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.02/calindori-22.02.tar.xz";
+      sha256 = "1byyw3mi0hip5xv9rkzrwcfppdpiwf8nqbm54sacljlh7vmr32ix";
+      name = "calindori-22.02.tar.xz";
     };
   };
   kalk = {
-    version = "21.08";
+    version = "22.02";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.08/kalk-21.08.tar.xz";
-      sha256 = "0xzrahpz47yajalsfmpzmavxjwmr4bgljwyz2dhxdg40ryjxdy23";
-      name = "kalk-21.08.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.02/kalk-22.02.tar.xz";
+      sha256 = "1847qzy5cyxsy02q2h1w3bfnkic0m3g97l8p1l10a4v6fq4zc2dw";
+      name = "kalk-22.02.tar.xz";
     };
   };
   kasts = {
-    version = "21.08";
+    version = "22.02";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.08/kasts-21.08.tar.xz";
-      sha256 = "10v6icxwv46nihzbdi0n2w71bsg7l166z7jf9rb7vf2mjh1gqavn";
-      name = "kasts-21.08.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.02/kasts-22.02.tar.xz";
+      sha256 = "08vrppx7ajd5jw8129c7n8shmmv4s6jh2vf63008qxdg5qhm7d31";
+      name = "kasts-22.02.tar.xz";
     };
   };
   kclock = {
-    version = "21.08";
+    version = "22.02";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.08/kclock-21.08.tar.xz";
-      sha256 = "1zq0fxlwd7l3b6dgfqsmv1x4wvhmrjz5r0a38hbd7j7pzgyix47d";
-      name = "kclock-21.08.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.02/kclock-22.02.tar.xz";
+      sha256 = "10m15addcw6llikd3b1x583hyc077pkbmvh3zpadym0d26gdzjgf";
+      name = "kclock-22.02.tar.xz";
     };
   };
   keysmith = {
-    version = "21.08";
+    version = "22.02";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.08/keysmith-21.08.tar.xz";
-      sha256 = "0fa8inli7cwmb75af0mr2cflng0r6k3pd6ckih6ph7szqbpg2x90";
-      name = "keysmith-21.08.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.02/keysmith-22.02.tar.xz";
+      sha256 = "0zxb01gd7ja9q7h0fhisfdzb1wijbl5yxaxzwj6lyw3vc20v5yfy";
+      name = "keysmith-22.02.tar.xz";
+    };
+  };
+  khealthcertificate = {
+    version = "22.02";
+    src = fetchurl {
+      url = "${mirror}/stable/plasma-mobile/22.02/khealthcertificate-22.02.tar.xz";
+      sha256 = "1d4npy38qma8jgb0l358py9vazxanc7affqj8c3b2qdwiz01kip3";
+      name = "khealthcertificate-22.02.tar.xz";
     };
   };
   koko = {
-    version = "21.08";
+    version = "22.02";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.08/koko-21.08.tar.xz";
-      sha256 = "1sqlcl871m6dlrnkkhqa3xfwix01d74d7jf94r1a3p32hqljv76p";
-      name = "koko-21.08.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.02/koko-22.02.tar.xz";
+      sha256 = "0nfwcl3368bdl3sks2yg3pmqck1ab7pp1hcng2pkyyxf2kqivjlm";
+      name = "koko-22.02.tar.xz";
     };
   };
   kongress = {
-    version = "21.08";
+    version = "22.02";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.08/kongress-21.08.tar.xz";
-      sha256 = "099ds4bv4ngx21f28hxcvc17wd2nk786kydwf2h5n3mdd2mgz3ka";
-      name = "kongress-21.08.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.02/kongress-22.02.tar.xz";
+      sha256 = "0kcrdpav2vb4ql57hh7gnp7j65plashwi92xib43f4j376bm2pn7";
+      name = "kongress-22.02.tar.xz";
     };
   };
   krecorder = {
-    version = "21.08";
+    version = "22.02";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.08/krecorder-21.08.tar.xz";
-      sha256 = "1381x889h37saf6k875iqhwz5vbixrp7650smxp31r56ycrqq26i";
-      name = "krecorder-21.08.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.02/krecorder-22.02.tar.xz";
+      sha256 = "0m6cck9mhf0kin88khaj9afwwczij606di7vkbswszzikypd8b80";
+      name = "krecorder-22.02.tar.xz";
     };
   };
   ktrip = {
-    version = "21.08";
+    version = "22.02";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.08/ktrip-21.08.tar.xz";
-      sha256 = "0ipxi3pqd7mznq3qjf9j9w3wyck85lxnr81ay6b3ricfb08ry68x";
-      name = "ktrip-21.08.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.02/ktrip-22.02.tar.xz";
+      sha256 = "0an5lvvivbdm5fqzv8akv8mqb0lfm60k88pgakm9a5f6vd00kzrx";
+      name = "ktrip-22.02.tar.xz";
     };
   };
   kweather = {
-    version = "21.08";
+    version = "22.02";
+    src = fetchurl {
+      url = "${mirror}/stable/plasma-mobile/22.02/kweather-22.02.tar.xz";
+      sha256 = "07hsibs4b2pzj1fvs4wp4wyphimdwss9jbxrkmll223qbxag28vg";
+      name = "kweather-22.02.tar.xz";
+    };
+  };
+  neochat = {
+    version = "22.02";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.08/kweather-21.08.tar.xz";
-      sha256 = "0b1zjwsakwsnh6827zjhypvb04c78gwwygr7k1cy2x3finrp5if5";
-      name = "kweather-21.08.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.02/neochat-22.02.tar.xz";
+      sha256 = "16k0hxbkijydz1xr2hqqxs9r4rlija2ndmp39d0bxiqsracahm5y";
+      name = "neochat-22.02.tar.xz";
     };
   };
   plasma-dialer = {
-    version = "21.08";
+    version = "22.02";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.08/plasma-dialer-21.08.tar.xz";
-      sha256 = "14vgjg0nihhm446cfrrld1l43r50dlah5xs2ypdnm68618bdc7p1";
-      name = "plasma-dialer-21.08.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.02/plasma-dialer-22.02.tar.xz";
+      sha256 = "1dlcp12bzj4p4k228siz273gsw7yr2lpc3gnbfj3gvjhqj5qlvzz";
+      name = "plasma-dialer-22.02.tar.xz";
     };
   };
   plasma-phonebook = {
-    version = "21.08";
+    version = "22.02";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.08/plasma-phonebook-21.08.tar.xz";
-      sha256 = "09gr5mkwhayx6k6bhm29bmcvdlqqw8jj7gydh5fz40g9z98c84km";
-      name = "plasma-phonebook-21.08.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.02/plasma-phonebook-22.02.tar.xz";
+      sha256 = "1c0yz7by6ylr5n0zwb69m265bhy71nj7zx8h49i9gfh1z4ysh2wl";
+      name = "plasma-phonebook-22.02.tar.xz";
     };
   };
   plasma-settings = {
-    version = "21.08";
+    version = "22.02";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.08/plasma-settings-21.08.tar.xz";
-      sha256 = "005v1gyrzl9b0k875p2wipja3l8l4awp8nl2d1jx7c28lqaspz2j";
-      name = "plasma-settings-21.08.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.02/plasma-settings-22.02.tar.xz";
+      sha256 = "0b7lj3r9z9cz2vr0h15sqqxdaa7m07hsk8i2p8nf4a3yh02ywsxy";
+      name = "plasma-settings-22.02.tar.xz";
+    };
+  };
+  plasmatube = {
+    version = "22.02";
+    src = fetchurl {
+      url = "${mirror}/stable/plasma-mobile/22.02/plasmatube-22.02.tar.xz";
+      sha256 = "04mab63518y4ypd3vwyipifafnqhf8f928xzdqyz2b8gqyiz6db7";
+      name = "plasmatube-22.02.tar.xz";
     };
   };
   qmlkonsole = {
-    version = "21.08";
+    version = "22.02";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.08/qmlkonsole-21.08.tar.xz";
-      sha256 = "1p3ysf6sgiji86400523hm67rvw3znj3a7k6g6s83dxynxdh2faq";
-      name = "qmlkonsole-21.08.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.02/qmlkonsole-22.02.tar.xz";
+      sha256 = "0mvdmp6fxsbxmf3gaa2hi3dbjnd4xnx8gk1vbv5w246f8qakjflq";
+      name = "qmlkonsole-22.02.tar.xz";
     };
   };
   spacebar = {
-    version = "21.08";
+    version = "22.02.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.08/spacebar-21.08.tar.xz";
-      sha256 = "1cg36iys4x7p97ywilnp2lzz1ry5a1m7jz38yh2yiw6m8wvzfqff";
-      name = "spacebar-21.08.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.02/spacebar-22.02.2.tar.xz";
+      sha256 = "04vbb290fzwqbin6hck49kkh90j4dm3d9rqjlvb4y0pi32alpc10";
+      name = "spacebar-22.02.2.tar.xz";
     };
   };
   tokodon = {
-    version = "21.08";
+    version = "22.02";
+    src = fetchurl {
+      url = "${mirror}/stable/plasma-mobile/22.02/tokodon-22.02.tar.xz";
+      sha256 = "04hjvmp4lfd4bl9ic1irsrp9rbc8lhdm8bwlqrc1j8mlj5lb62pp";
+      name = "tokodon-22.02.tar.xz";
+    };
+  };
+  vakzination = {
+    version = "22.02";
     src = fetchurl {
-      url = "${mirror}/stable/plasma-mobile/21.08/tokodon-21.08.tar.xz";
-      sha256 = "0j9zfcdss1872hv8xxrmy0jjmcz3y5kdz8gdrd6qmig5scrzjvnf";
-      name = "tokodon-21.08.tar.xz";
+      url = "${mirror}/stable/plasma-mobile/22.02/vakzination-22.02.tar.xz";
+      sha256 = "0k59c2a1hl38afpkwiv8y5xbz4sxb96x8qkqadg6x2fag5vhlmaz";
+      name = "vakzination-22.02.tar.xz";
     };
   };
 }
