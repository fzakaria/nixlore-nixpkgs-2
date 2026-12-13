From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mastodon: 5.0.0 -> 5.0.1
Date: Sun, 13 Dec 2026 05:36:36 +0000
Message-ID: <601702.patch.83723aba63d1@nixpkgs.nixlore.dev>
In-Reply-To: <601702@nixpkgs.nixlore.dev>
References: <601702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601702/commits/83723aba63d19bf93cbb8ce49e0e764362fa0502
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mastodon/mastodon/releases/tag/v5.0.1
---
 pkgs/by-name/ma/mastodon/gemset.nix | 64 ++++++++++++++---------------
 pkgs/by-name/ma/mastodon/source.nix |  6 +--
 2 files changed, 35 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/ma/mastodon/gemset.nix b/pkgs/by-name/ma/mastodon/gemset.nix
index 33776da57a52..0304047e8f6c 100644
--- a/pkgs/by-name/ma/mastodon/gemset.nix
+++ b/pkgs/by-name/ma/mastodon/gemset.nix
@@ -336,10 +336,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1yn1xmsy0gci5cymp9ia7i7sh2gw2hx9msfv0s7pmqv3a3xzsiq8";
+      sha256 = "04gva99cb688yqg7lrchs3kh5k1brhmbabwnq83qyv235la3wcck";
       type = "gem";
     };
-    version = "1.1312.0";
+    version = "1.1316.0";
   };
   aws-sdk-core = {
     dependencies = [
@@ -356,10 +356,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03arjw4za7fpixsdcxibxkc2hipggip95mdkddss0pl6hmiipk6y";
+      sha256 = "0w568cqzkn6q5l5acawxl4c6fx21diz35508lbawzi9aasc151cz";
       type = "gem";
     };
-    version = "3.272.0";
+    version = "3.274.0";
   };
   aws-sdk-kms = {
     dependencies = [
@@ -826,10 +826,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1zjfw8xs3zlqaa07s4m500x84i6437l9r9mk4dwqx7y5lb3la0bs";
+      sha256 = "0p11m8dwdw5vckkw1gkx7rfh3lf0hgkxs25gyfml4b8bdcjd8fax";
       type = "gem";
     };
-    version = "1.0.8";
+    version = "1.0.9";
   };
   css_parser = {
     dependencies = [
@@ -2197,10 +2197,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0mjyxl7c0xzyqdqa8r45hqg7jcw2prp3hkp39mdf223g4hfgdsyw";
+      sha256 = "0r00b6c129g73885ri9kzxsppsjfiwdad75dqvr3z7y0gnc5m64v";
       type = "gem";
     };
-    version = "3.7.0";
+    version = "3.7.1";
   };
   mime-types-data = {
     groups = [
@@ -2210,10 +2210,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0r6w8jg4zdy84wd6qg8yhr61xlvf1s0fmb00w0rzvwcmv2aaz9yd";
+      sha256 = "1jnghvdrmvbpz6zlr3x0vfrzm3h8xzgpm2416s1c9h978lw8j14a";
       type = "gem";
     };
-    version = "3.2026.1103";
+    version = "3.2026.1129";
   };
   mini_mime = {
     groups = [
@@ -2569,10 +2569,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0dk1ly510q0jy3iz0vfy4icvnhs0sismywxc4zaz9rfwaykbvj7d";
+      sha256 = "0g0mg49vi5d6iqk36r9sggx4smzf0b7wl698badzzbv2s194bi9h";
       type = "gem";
     };
-    version = "0.37.0";
+    version = "0.37.1";
   };
   opentelemetry-exporter-otlp-common = {
     dependencies = [
@@ -2588,10 +2588,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1n2wch7wm0vrm0r17s89iq7nvmnnrmsxinq7n5hbjrw2n4sywbm5";
+      sha256 = "014a7vdi7r72qvvbjkqnm6c3sa2i78ywhifl8n6vvvbvy47pgqik";
       type = "gem";
     };
-    version = "0.4.0";
+    version = "0.4.1";
   };
   opentelemetry-helpers-sql = {
     dependencies = [ "opentelemetry-api" ];
@@ -3051,10 +3051,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1yval9rdbc0p01dmf8zwm953w1hk0ggdp1pgr7a87s442983ddgp";
+      sha256 = "0hhglz159vwq02ccc02a8c6n77q8g0l5d6i84cqlnmb738rxyfp0";
       type = "gem";
     };
-    version = "1.7.0";
+    version = "1.7.1";
   };
   pghero = {
     dependencies = [ "activerecord" ];
@@ -3206,10 +3206,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1a63p02hgv785rkvkvhrcy244wdyx93i8nssy8z8l3zjn8gy2bd1";
+      sha256 = "04mrqi38hvxangxydwlanccd6n4vcbmhidh70g8mq18f7zprv1bi";
       type = "gem";
     };
-    version = "8.1.3";
+    version = "8.1.4";
   };
   pundit = {
     dependencies = [ "activesupport" ];
@@ -3464,10 +3464,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1wvcbdslb5gfvs9dw7kscd9da3xfyr3mdh1w4a28vwmy19ngvmaj";
+      sha256 = "0x7qmm0x0z8dgzsvdkxrqq660dhbhg9b3qrb0rlmhzchp2i4y0wy";
       type = "gem";
     };
-    version = "8.1.0";
+    version = "8.1.2";
   };
   railties = {
     dependencies = [
@@ -3714,10 +3714,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0hninnbvqd2pn40h863lbrn9p11gvdxp928izkag5ysx8b1s5q0r";
+      sha256 = "095ysfyffy763maz5mx30vhi67dvym25v1ms2vadyz2sja4k0lv5";
       type = "gem";
     };
-    version = "3.4.4";
+    version = "3.4.5";
   };
   rotp = {
     groups = [ "default" ];
@@ -4105,10 +4105,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "08g1sfv1s8vs9yaz27vjpmgihcycx9nm3wq6j29plabmvaa95hb5";
+      sha256 = "17jyr03d0j1vy15dfp6bg048g05w85pywanz1q62jal2k3va0fj8";
       type = "gem";
     };
-    version = "3.7.0";
+    version = "3.7.1";
   };
   rufus-scheduler = {
     dependencies = [ "fugit" ];
@@ -4141,10 +4141,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15vvlwryigvzndh24r8ac2yr837pw1gfz2nd9kd45vk97z54mhc4";
+      sha256 = "0y4x5w60giq2zq1xd3zqxqd2ibq918v7lnxw4ilv7v23d2sxg4kz";
       type = "gem";
     };
-    version = "7.0.2";
+    version = "7.0.3";
   };
   scenic = {
     dependencies = [
@@ -4202,10 +4202,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "059lvv3qdmgq76shrv9zp54q0xa8g7178nqxpx31hbn3wv3libci";
+      sha256 = "014i3z957r8nw9vv7rv7h3pkfrcvgyik6mr2flxnhfqdn0yy1k97";
       type = "gem";
     };
-    version = "8.1.7";
+    version = "8.1.8";
   };
   sidekiq-bulk = {
     dependencies = [ "sidekiq" ];
@@ -4735,10 +4735,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "02yyhbyzq31vqszc5swaspppgfz1izvyy7n7axyaxn9xq0d3k1cq";
+      sha256 = "06yj2xch6sfmjh9389kfw819x0pam81237rf9gj8rw7krmbxqj98";
       type = "gem";
     };
-    version = "3.5.1";
+    version = "3.5.2";
   };
   webfinger = {
     dependencies = [
@@ -4805,10 +4805,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "07mvc2k0vjiglmz2cr42ga0dyq4xr5hwfv28dnw56zzp6h45qv4b";
+      sha256 = "0xpm74rr517v5j7h3gs0qp9yh6i8yqjgg3pcibjfqivkk3ybf2g2";
       type = "gem";
     };
-    version = "0.9.1";
+    version = "0.9.2";
   };
   websocket-extensions = {
     groups = [
diff --git a/pkgs/by-name/ma/mastodon/source.nix b/pkgs/by-name/ma/mastodon/source.nix
index 64754ccf8996..ab957c44110f 100644
--- a/pkgs/by-name/ma/mastodon/source.nix
+++ b/pkgs/by-name/ma/mastodon/source.nix
@@ -5,17 +5,17 @@
   patches ? [ ],
 }:
 let
-  version = "5.0.0";
+  version = "5.0.1";
 in
 applyPatches {
   src = fetchFromGitHub {
     owner = "mastodon";
     repo = "mastodon";
     rev = "v${version}";
-    hash = "sha256-FoskHCbGCwt6lB26W5lRdxJsFPw2MbY2QJEsc2DfIJ0=";
+    hash = "sha256-sY7i6RfAziX4l3PYZlxjyGX1LC/6Bjjrvp9s4piDOrg=";
     passthru = {
       inherit version;
-      yarnHash = "sha256-eZ/NYPg7SwH4lKmIVZO8uskCmmF6k04HI4+G5MsfP+0=";
+      yarnHash = "sha256-jyo5nad+rj9BwngAtRkbMBvxaxFoPZNYyn3L3C9UzeY=";
       yarnMissingHashes = ./missing-hashes.json;
     };
   };
