From: =?utf-8?q?J=C3=B6rg_Weisbarth?= <joerg.weisbarth@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] version-updates;
Date: Wed, 31 Aug 2022 07:05:58 +0000
Message-ID: <189079.patch.68a7ce984f10@nixpkgs.nixlore.dev>
In-Reply-To: <189079@nixpkgs.nixlore.dev>
References: <189079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189079/commits/68a7ce984f10d1e2db903e5268a98f7cbd8b4e06
X-GitHub-Login: joergdw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/ruby-packages.nix | 41 ++++++++++++++++++++++++--------
 1 file changed, 31 insertions(+), 10 deletions(-)

diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index f717744780b4..3bf08ddf5be8 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -301,10 +301,10 @@
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0mqdgbpcarblrcng66729fp7qi4qvzs0dlaq3dx1jf1pg6mjxh90";
+      sha256 = "f03e5fc4630511d39d42d802715d65997abfc5cdd113564fa21aebb610f63a46";
       type = "gem";
     };
-    version = "4.0.4";
+    version = "4.0.8";
   };
   cf-uaac = {
     dependencies = ["cf-uaa-lib" "em-http-request" "eventmachine" "highline" "json_pure" "launchy" "rack"];
@@ -312,10 +312,10 @@
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "03k1ak8l62y7306q75yqd74b1fvm0666h7jn6apxh2xn90ghh1rc";
+      sha256 = "f31cbbe93f8d791fac8ed6c9ede370f29d58654913b81177b6918c476b675528";
       type = "gem";
     };
-    version = "4.19.0";
+    version = "4.27.0";
   };
   charlock_holmes = {
     groups = ["default"];
@@ -327,6 +327,17 @@
     };
     version = "0.7.7";
   };
+  childprocess = {
+    dependecnies = ["logger"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "9a8d484be2fd4096a0e90a0cd3e449a05bc3aa33f8ac9e4d6dcef6ac1455b6ec";
+      type = "gem";
+    };
+    version = "5.1.0";
+  };
   claide = {
     groups = ["default"];
     platforms = [];
@@ -744,10 +755,10 @@
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0q0kmbks9l3hl0wdq744hzy97ssq9dvlzywyqv9k9y1p3qc9va2a";
+      sha256 = "11b16acfc4baf7a0f463c21a6212005e04e25f5554d4d9f24d97f3492dfda0df";
       type = "gem";
     };
-    version = "0.3.3";
+    version = "0.3.4";
   };
   crass = {
     groups = ["default"];
@@ -974,7 +985,7 @@
       sha256 = "0rk43ywaanfrd8180d98287xv2pxyl7llj291cwy87g1s735d5nk";
       type = "gem";
     };
-    version = "0.3.2";
+    version = "0.3.3";
   };
   elftools = {
     dependencies = ["bindata"];
@@ -2135,15 +2146,15 @@
     version = "1.7.8";
   };
   launchy = {
-    dependencies = ["addressable"];
+    dependencies = ["addressable" "childprocess" "logger"];
     groups = ["default"];
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "06r43899384das2bkbrpsdxsafyyqa94il7111053idfalb4984a";
+      sha256 = "4964ae775cd802f5a57ae5584fbdb1151a8908cb0c626341563430d614a59572";
       type = "gem";
     };
-    version = "2.5.2";
+    version = "3.1.0";
   };
   language_server-protocol = {
     groups = ["default"];
@@ -2237,6 +2248,16 @@
     };
     version = "2.1.4";
   };
+  logger = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "c3cfe56d01656490ddd103d38b8993d73d86296adebc5f58cefc9ec03741e56b";
+      type = "gem";
+    };
+    version = "1.6.5";
+  };
   loofah = {
     dependencies = ["crass" "nokogiri"];
     groups = ["default"];
