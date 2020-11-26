From: "mudrii" <mudreac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pulumi: 2.14.0 -> 2.15.1
Date: Thu, 26 Nov 2020 10:16:23 +0000
Message-ID: <105010.patch.e3cd5d6af214@nixpkgs.nixlore.dev>
In-Reply-To: <105010@nixpkgs.nixlore.dev>
References: <105010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105010/commits/e3cd5d6af21407329e9067eaef90b7e4aaedcc09
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi/data.nix  | 52 +++++++++++++++----------------
 pkgs/tools/admin/pulumi/update.sh | 12 +++----
 2 files changed, 32 insertions(+), 32 deletions(-)

diff --git a/pkgs/tools/admin/pulumi/data.nix b/pkgs/tools/admin/pulumi/data.nix
index 8ebee2af28fc..36d90cdc6c4d 100644
--- a/pkgs/tools/admin/pulumi/data.nix
+++ b/pkgs/tools/admin/pulumi/data.nix
@@ -1,20 +1,20 @@
 # DO NOT EDIT! This file is generated automatically by update.sh
-{}:
+{ }:
 {
-  version = "2.14.0";
+  version = "2.15.1";
   pulumiPkgs = {
     x86_64-linux = [
       {
-        url = "https://get.pulumi.com/releases/sdk/pulumi-v2.14.0-linux-x64.tar.gz";
-        sha256 = "0cj86b29jjzbcnhbcpz0ywp7kfh28j4ypav3y8r7pknnk87dd3n1";
+        url = "https://get.pulumi.com/releases/sdk/pulumi-v2.15.1-linux-x64.tar.gz";
+        sha256 = "1g5xqv55g589igpc1ivrc2phw5zl1j58apa7x8fjzr5pgpzfgivv";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-auth0-v1.3.0-linux-amd64.tar.gz";
         sha256 = "1rpmzra42kx2jnhdbnqg120lbnpw86y00vkqbqc3qyagi260f01g";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v3.14.0-linux-amd64.tar.gz";
-        sha256 = "1sjnb12khwrccdrh8df02xm1mjrasvlrsdb64s8xk39nqy5m6way";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v3.19.0-linux-amd64.tar.gz";
+        sha256 = "0y0j1aflrfas9sfr4g7jbn2cnhlz9hpz5il6qykz0m01v6sv604w";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-azure-v3.32.0-linux-amd64.tar.gz";
@@ -45,12 +45,12 @@
         sha256 = "0zx9yy97n0wk87ylgq67nphagfp1gas5z99mcfmlh9rf4mj8fhpz";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-github-v2.2.0-linux-amd64.tar.gz";
-        sha256 = "1hbcjwlhb9v794g8ywfc65lrnfmp5j8rajyiid3rd8zzf4hmzy7l";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-github-v2.3.0-linux-amd64.tar.gz";
+        sha256 = "02c0nmnk27q9ssv7wv8s30ysxnkqbq7sd004gia4wxf97fhlhl5x";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gitlab-v3.2.2-linux-amd64.tar.gz";
-        sha256 = "1gxxbqn9w5bfwc7x3jqjkjkasihvm0wcgs3ahsp5rgs6dhjibsia";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gitlab-v3.3.0-linux-amd64.tar.gz";
+        sha256 = "01rpv9m6mj8yqz302g15x4yp37pp4ghdc686n4l7xz08xdb209xi";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-hcloud-v0.4.0-linux-amd64.tar.gz";
@@ -61,8 +61,8 @@
         sha256 = "1mnpnh1vmn0rj3d8hfxz4vrh5n9qqa6r02l3ndg63q33473idalm";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kubernetes-v2.7.2-linux-amd64.tar.gz";
-        sha256 = "1m2b8fzmxxlczam5q5vxskpz0ia8iqa47cbwvfwyynw3sh84149p";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kubernetes-v2.7.3-linux-amd64.tar.gz";
+        sha256 = "0imqwx4v6qsk10anxvnaxpxg87mm34x0qcq30c435mcfrly728sp";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-mailgun-v2.3.1-linux-amd64.tar.gz";
@@ -93,8 +93,8 @@
         sha256 = "0hr2wc2w46nrlhwg7k8bdzi7xvajnz5rfx71z2cpy69gkq02ddfr";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vault-v3.0.2-linux-amd64.tar.gz";
-        sha256 = "0zxw15fjsfrg6cp1jr2cx9m4g031197g0dd835mkxw6qrlvx8dzh";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vault-v3.1.0-linux-amd64.tar.gz";
+        sha256 = "0avlf8gyh52zc11a87izy2v8iy4zvbfv6zrm8zg1i5ar43xqg3pm";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vsphere-v2.11.2-linux-amd64.tar.gz";
@@ -103,16 +103,16 @@
     ];
     x86_64-darwin = [
       {
-        url = "https://get.pulumi.com/releases/sdk/pulumi-v2.14.0-darwin-x64.tar.gz";
-        sha256 = "0c8a03v2mw6kgsxar601xm7ag392p5z5afilim0l423xlafd05f2";
+        url = "https://get.pulumi.com/releases/sdk/pulumi-v2.15.1-darwin-x64.tar.gz";
+        sha256 = "0i1g0byyyrc55n8448bh80s2xicc8yjkjm6cvwnk1rbbp2ngmhqs";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-auth0-v1.3.0-darwin-amd64.tar.gz";
         sha256 = "0ih9l3pkqxfslc11qcgwshxqxbcwy5wfpjczahny6mkgqwmxixnx";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v3.14.0-darwin-amd64.tar.gz";
-        sha256 = "0kpmlr4bjv4y6adh5afb1lbkp65b44szjsf80crxsc53yfpqm91a";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v3.19.0-darwin-amd64.tar.gz";
+        sha256 = "0yqm66av2yb9qndpkxxisjml66dyg3zhzkb9fr6kywx8xar4gfdp";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-azure-v3.32.0-darwin-amd64.tar.gz";
@@ -143,12 +143,12 @@
         sha256 = "09zc0sg2h07c97bqbh3ma4pgs232nbd0q5l43992nqa4mn5b8w14";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-github-v2.2.0-darwin-amd64.tar.gz";
-        sha256 = "1pj44g0b01mbvdjdbva0aliclrw1d3ahkvblb3iqqazs94kmlyxg";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-github-v2.3.0-darwin-amd64.tar.gz";
+        sha256 = "08crawyaa26llqc3hj2grba0546ny8zwj8dfg6i46ad3kx1nmycq";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gitlab-v3.2.2-darwin-amd64.tar.gz";
-        sha256 = "12xcjgb5pdgxfsi2hppsi8cggmkly3l205z6lnbfvswyjic9cn1v";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gitlab-v3.3.0-darwin-amd64.tar.gz";
+        sha256 = "12ny0kmly1blj8hd8dlzqbg1pbfh37259x3k2kxx2zcqvcw9y4z9";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-hcloud-v0.4.0-darwin-amd64.tar.gz";
@@ -159,8 +159,8 @@
         sha256 = "12mlk35d7xg9zp8i4hz17jlbpzbgbq982gfnx2vql9a5jmcwx0pp";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kubernetes-v2.7.2-darwin-amd64.tar.gz";
-        sha256 = "1ln0z70zk0mh1ng9pca43isy3x3w0l3ri9qi9by7z1c4j80ky0wc";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kubernetes-v2.7.3-darwin-amd64.tar.gz";
+        sha256 = "1viwi0ji1qqy4ysl4a9dhv8sfpg8sp3w4i9ndvxs2m7zq0hbndbs";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-mailgun-v2.3.1-darwin-amd64.tar.gz";
@@ -191,8 +191,8 @@
         sha256 = "1rawsb0j0r927yxj3i1kqx7cr2alfyv6cnlrxjk65z1msxmlydyc";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vault-v3.0.2-darwin-amd64.tar.gz";
-        sha256 = "1hlj8n46529m0w0r6rjrqffqj8xn4xaq5ln3gsi2yvmy62ckd21i";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vault-v3.1.0-darwin-amd64.tar.gz";
+        sha256 = "18i81mdws02kfil8zcrnjl3i4gjxqix9n04flz67mqw730mhr3ss";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vsphere-v2.11.2-darwin-amd64.tar.gz";
diff --git a/pkgs/tools/admin/pulumi/update.sh b/pkgs/tools/admin/pulumi/update.sh
index f6847ec37d94..42da0de8a832 100755
--- a/pkgs/tools/admin/pulumi/update.sh
+++ b/pkgs/tools/admin/pulumi/update.sh
@@ -3,13 +3,13 @@
 
 # Version of Pulumi from
 # https://www.pulumi.com/docs/get-started/install/versions/
-VERSION="2.14.0"
+VERSION="2.15.1"
 
 # Grab latest release ${VERSION} from
 # https://github.com/pulumi/pulumi-${NAME}/releases
 plugins=(
     "auth0=1.3.0"
-    "aws=3.14.0"
+    "aws=3.19.0"
     "azure=3.32.0"
     "cloudflare=2.8.0"
     "consul=2.6.2"
@@ -17,11 +17,11 @@ plugins=(
     "digitalocean=3.1.1"
     "docker=2.4.1"
     "gcp=4.4.0"
-    "github=2.2.0"
-    "gitlab=3.2.2"
+    "github=2.3.0"
+    "gitlab=3.3.0"
     "hcloud=0.4.0"
     "kafka=2.4.2"
-    "kubernetes=2.7.2"
+    "kubernetes=2.7.3"
     "mailgun=2.3.1"
     "mysql=2.3.2"
     "openstack=2.9.0"
@@ -29,7 +29,7 @@ plugins=(
     "postgresql=2.5.2"
     "random=2.4.2"
     "tls=2.4.2"
-    "vault=3.0.2"
+    "vault=3.1.0"
     "vsphere=2.11.2"
     );
 
