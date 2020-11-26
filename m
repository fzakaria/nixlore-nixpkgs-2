From: "mudrii" <mudreac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pulumi: 2.14.0 -> 2.15.4
Date: Thu, 26 Nov 2020 10:16:24 +0000
Message-ID: <105010.patch.135853d22caf@nixpkgs.nixlore.dev>
In-Reply-To: <105010@nixpkgs.nixlore.dev>
References: <105010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105010/commits/135853d22caf09247915a61626db89afa0c2b56c
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi/data.nix  | 106 +++++++++++++++---------------
 pkgs/tools/admin/pulumi/update.sh |  26 ++++----
 2 files changed, 66 insertions(+), 66 deletions(-)

diff --git a/pkgs/tools/admin/pulumi/data.nix b/pkgs/tools/admin/pulumi/data.nix
index 36d90cdc6c4d..62c13dd09626 100644
--- a/pkgs/tools/admin/pulumi/data.nix
+++ b/pkgs/tools/admin/pulumi/data.nix
@@ -1,56 +1,56 @@
 # DO NOT EDIT! This file is generated automatically by update.sh
 { }:
 {
-  version = "2.15.1";
+  version = "2.15.4";
   pulumiPkgs = {
     x86_64-linux = [
       {
-        url = "https://get.pulumi.com/releases/sdk/pulumi-v2.15.1-linux-x64.tar.gz";
-        sha256 = "1g5xqv55g589igpc1ivrc2phw5zl1j58apa7x8fjzr5pgpzfgivv";
+        url = "https://get.pulumi.com/releases/sdk/pulumi-v2.15.4-linux-x64.tar.gz";
+        sha256 = "0fv00sfqlj1qx32wi4wxjb5g3g70pc6pic7bjivq4xzqxq0qwm6h";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-auth0-v1.3.0-linux-amd64.tar.gz";
-        sha256 = "1rpmzra42kx2jnhdbnqg120lbnpw86y00vkqbqc3qyagi260f01g";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-auth0-v1.4.0-linux-amd64.tar.gz";
+        sha256 = "19qbsz40qw7x74ix62id0skqqcyd9rggwrjkfqgjic014s44kxwb";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v3.19.0-linux-amd64.tar.gz";
-        sha256 = "0y0j1aflrfas9sfr4g7jbn2cnhlz9hpz5il6qykz0m01v6sv604w";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v3.19.2-linux-amd64.tar.gz";
+        sha256 = "0wccacpzgc6cndhc63z65clm5qcx2vf894y4i1bimr45r7w2raq9";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-azure-v3.32.0-linux-amd64.tar.gz";
-        sha256 = "06d79m8s60zx0axld2ba9xpaxjsqbgzxkq9v9sj73q5s3kb1gdva";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-azure-v3.33.2-linux-amd64.tar.gz";
+        sha256 = "1s9j11fq9p75idpypdvf9pkwplmrp34ivr6sipn19gppv19n947g";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-cloudflare-v2.8.0-linux-amd64.tar.gz";
-        sha256 = "174b6r2vhbf9svknidd05sccjzihp97wcd8jwy6dll83d8f8v2xn";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-cloudflare-v2.9.0-linux-amd64.tar.gz";
+        sha256 = "1812pxiy4w50j05aascpvn4rada72qy5g3y9dh0szzvkad96qb38";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-consul-v2.6.2-linux-amd64.tar.gz";
         sha256 = "0xq36wh57w7b7l5skx173lj3chl4rfgbfdivsvyjlnfahh2fmfr4";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-datadog-v2.11.0-linux-amd64.tar.gz";
-        sha256 = "0p2i0k0js3js35jcphf64rzxs7zg9wq25yfzd9q6b2kp2vyqbvjs";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-datadog-v2.12.0-linux-amd64.tar.gz";
+        sha256 = "0crd3xcw9cx7ls33s0l2pgp2ysv8jmmvhn3yfavjm447kswkkkh1";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-digitalocean-v3.1.1-linux-amd64.tar.gz";
-        sha256 = "1hzf4668sljy2g6s9xz6lvn8cbjy8bb2flhdmc4ln69xxcsslj9z";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-digitalocean-v3.2.0-linux-amd64.tar.gz";
+        sha256 = "1qipbpp74690w7n42dfsp8524gdjvm8z5665rmsy7mbdi2bd2x5v";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-docker-v2.4.1-linux-amd64.tar.gz";
-        sha256 = "0fr8ac7864ph02hhl3f08xjyk626c4zbcf8nr7xhmh2ifz6sj9sl";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-docker-v2.5.0-linux-amd64.tar.gz";
+        sha256 = "02pr6qdy2hvaayp50is4c5c1mhf5pzs5258jj23rnswhj7yr5b9k";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v4.4.0-linux-amd64.tar.gz";
-        sha256 = "0zx9yy97n0wk87ylgq67nphagfp1gas5z99mcfmlh9rf4mj8fhpz";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v4.5.2-linux-amd64.tar.gz";
+        sha256 = "16vn42hn2l1gi37bs1w29n0lmhdqlrjzz3wr3bj12yh7a6kcjny7";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-github-v2.3.0-linux-amd64.tar.gz";
-        sha256 = "02c0nmnk27q9ssv7wv8s30ysxnkqbq7sd004gia4wxf97fhlhl5x";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-github-v2.4.0-linux-amd64.tar.gz";
+        sha256 = "0yq0bhlbc36qj1hxw5agr4wm90hbfwz7dmp9dwpyfafvlqqlqj9x";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gitlab-v3.3.0-linux-amd64.tar.gz";
-        sha256 = "01rpv9m6mj8yqz302g15x4yp37pp4ghdc686n4l7xz08xdb209xi";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gitlab-v3.4.0-linux-amd64.tar.gz";
+        sha256 = "0diylv5kbxjhwvwmwil6l8ln9lijmjnxwgf4yd0rhad118zpibnp";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-hcloud-v0.4.0-linux-amd64.tar.gz";
@@ -61,8 +61,8 @@
         sha256 = "1mnpnh1vmn0rj3d8hfxz4vrh5n9qqa6r02l3ndg63q33473idalm";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kubernetes-v2.7.3-linux-amd64.tar.gz";
-        sha256 = "0imqwx4v6qsk10anxvnaxpxg87mm34x0qcq30c435mcfrly728sp";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kubernetes-v2.7.4-linux-amd64.tar.gz";
+        sha256 = "1fgjlvwjmhymvd23fi122771c5xkdhj8zxihwfddi9vb8s52bhdk";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-mailgun-v2.3.1-linux-amd64.tar.gz";
@@ -85,8 +85,8 @@
         sha256 = "1xxhc5sy3z391dgzzb4s6wzad2n2j3f5g158wffcj8jss2ylbh1x";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-random-v2.4.2-linux-amd64.tar.gz";
-        sha256 = "02xq4mph35fnziz6fb230cvd828yfs030nmi3a4hwh4w1xbr24iw";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-random-v2.4.4-linux-amd64.tar.gz";
+        sha256 = "16cwf8kxfszxfb7j9mhgggwsjcfjryp2vvmrqrr133s01mlg6b33";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-tls-v2.4.2-linux-amd64.tar.gz";
@@ -103,52 +103,52 @@
     ];
     x86_64-darwin = [
       {
-        url = "https://get.pulumi.com/releases/sdk/pulumi-v2.15.1-darwin-x64.tar.gz";
-        sha256 = "0i1g0byyyrc55n8448bh80s2xicc8yjkjm6cvwnk1rbbp2ngmhqs";
+        url = "https://get.pulumi.com/releases/sdk/pulumi-v2.15.4-darwin-x64.tar.gz";
+        sha256 = "12ikd179c3mshlf9833z7f65kx99lkmdng6fap2blp5rrr6zc3sw";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-auth0-v1.3.0-darwin-amd64.tar.gz";
-        sha256 = "0ih9l3pkqxfslc11qcgwshxqxbcwy5wfpjczahny6mkgqwmxixnx";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-auth0-v1.4.0-darwin-amd64.tar.gz";
+        sha256 = "16y380vf4bzjlcxv52xbhdjhjdc7v8qnj9ixyvf48d3fb6fcba72";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v3.19.0-darwin-amd64.tar.gz";
-        sha256 = "0yqm66av2yb9qndpkxxisjml66dyg3zhzkb9fr6kywx8xar4gfdp";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v3.19.2-darwin-amd64.tar.gz";
+        sha256 = "0rr9jx6h4xilprcpragkx9bdsadwn19mjvcvg5ymvdgw17d1hgsn";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-azure-v3.32.0-darwin-amd64.tar.gz";
-        sha256 = "0248w2y2wvaw37qpcx2wpi1rzbnmns24xf42nsbpa38cws3m5h16";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-azure-v3.33.2-darwin-amd64.tar.gz";
+        sha256 = "0y6j2qijr1gm0b64h0wz9a792k69zr41340c1c5gyrd38j9djq4m";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-cloudflare-v2.8.0-darwin-amd64.tar.gz";
-        sha256 = "02is7mfbzhv8bkyn4vk1x9b6m1v9c21chihpry6cjdhpq46bfssf";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-cloudflare-v2.9.0-darwin-amd64.tar.gz";
+        sha256 = "1j58mxlgdiha8b7p5r4sd5yfjrpd6da6wwaiyw3ia6pavlavw1lj";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-consul-v2.6.2-darwin-amd64.tar.gz";
         sha256 = "09z1kn5gbgda0d4sfyd17qv1p9ldvxn8jbd049s46gvalmqbfwpd";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-datadog-v2.11.0-darwin-amd64.tar.gz";
-        sha256 = "1r0r6hpchkiq6bg3z6bqnqqz8s96pijsp6rn1dby9f2kaqmar23c";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-datadog-v2.12.0-darwin-amd64.tar.gz";
+        sha256 = "1wmzz9yk1qw834v8wrg8k1s449iqas51idp0g4j7g8y2jr792bjx";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-digitalocean-v3.1.1-darwin-amd64.tar.gz";
-        sha256 = "1nrj3lh2asw6169pddjp83q6ll3w5fjp854bdrx99zajpv7gd0gm";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-digitalocean-v3.2.0-darwin-amd64.tar.gz";
+        sha256 = "01z8hwlw5i19rpcjk03iw12q2j9xy5in60d6y70v2n4nsmpqhlmq";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-docker-v2.4.1-darwin-amd64.tar.gz";
-        sha256 = "0y76cy3h0n004lfch37gf9vi8glxnxixwmf1zby3izxd34pyri17";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-docker-v2.5.0-darwin-amd64.tar.gz";
+        sha256 = "0bid6bv4j674ixzblj1qqnyjxmp4xvs4hn4gmc83ialvwksrflz2";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v4.4.0-darwin-amd64.tar.gz";
-        sha256 = "09zc0sg2h07c97bqbh3ma4pgs232nbd0q5l43992nqa4mn5b8w14";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v4.5.2-darwin-amd64.tar.gz";
+        sha256 = "0kwg68v34x4qslnmxbjwxnp2v2hvqxnb4zh5g831cnp933s0jp53";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-github-v2.3.0-darwin-amd64.tar.gz";
-        sha256 = "08crawyaa26llqc3hj2grba0546ny8zwj8dfg6i46ad3kx1nmycq";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-github-v2.4.0-darwin-amd64.tar.gz";
+        sha256 = "08dza9mnyi3n3xsq0vhy0zlf1v6lj483zccmbf27f5vcn6cqvp95";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gitlab-v3.3.0-darwin-amd64.tar.gz";
-        sha256 = "12ny0kmly1blj8hd8dlzqbg1pbfh37259x3k2kxx2zcqvcw9y4z9";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gitlab-v3.4.0-darwin-amd64.tar.gz";
+        sha256 = "01vpfn62gnklamn2s17icdvzl25d9d97g0mdz955vwqhjsx7man3";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-hcloud-v0.4.0-darwin-amd64.tar.gz";
@@ -159,8 +159,8 @@
         sha256 = "12mlk35d7xg9zp8i4hz17jlbpzbgbq982gfnx2vql9a5jmcwx0pp";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kubernetes-v2.7.3-darwin-amd64.tar.gz";
-        sha256 = "1viwi0ji1qqy4ysl4a9dhv8sfpg8sp3w4i9ndvxs2m7zq0hbndbs";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kubernetes-v2.7.4-darwin-amd64.tar.gz";
+        sha256 = "193szsngqi2c0w11mlk2pf7dnp7i0a0vxr93hs2dib06gjn5wgz7";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-mailgun-v2.3.1-darwin-amd64.tar.gz";
@@ -183,8 +183,8 @@
         sha256 = "0mf7a33ldvfx3yiprprh0cdb4bcnjcp7dhl0bifwyi644v94ffm1";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-random-v2.4.2-darwin-amd64.tar.gz";
-        sha256 = "0f77ja9cvhcl86654a3gmb399c7ybigznmxxd8f6f2m7x44pih4q";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-random-v2.4.4-darwin-amd64.tar.gz";
+        sha256 = "0s9vf6im0xbqbiy1rdzvvnxxbwnm1p48pvmnlnzsz33xf0qm5yl3";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-tls-v2.4.2-darwin-amd64.tar.gz";
diff --git a/pkgs/tools/admin/pulumi/update.sh b/pkgs/tools/admin/pulumi/update.sh
index 42da0de8a832..9a9a00605fca 100755
--- a/pkgs/tools/admin/pulumi/update.sh
+++ b/pkgs/tools/admin/pulumi/update.sh
@@ -3,31 +3,31 @@
 
 # Version of Pulumi from
 # https://www.pulumi.com/docs/get-started/install/versions/
-VERSION="2.15.1"
+VERSION="2.15.4"
 
 # Grab latest release ${VERSION} from
 # https://github.com/pulumi/pulumi-${NAME}/releases
 plugins=(
-    "auth0=1.3.0"
-    "aws=3.19.0"
-    "azure=3.32.0"
-    "cloudflare=2.8.0"
+    "auth0=1.4.0"
+    "aws=3.19.2"
+    "azure=3.33.2"
+    "cloudflare=2.9.0"
     "consul=2.6.2"
-    "datadog=2.11.0"
-    "digitalocean=3.1.1"
-    "docker=2.4.1"
-    "gcp=4.4.0"
-    "github=2.3.0"
-    "gitlab=3.3.0"
+    "datadog=2.12.0"
+    "digitalocean=3.2.0"
+    "docker=2.5.0"
+    "gcp=4.5.2"
+    "github=2.4.0"
+    "gitlab=3.4.0"
     "hcloud=0.4.0"
     "kafka=2.4.2"
-    "kubernetes=2.7.3"
+    "kubernetes=2.7.4"
     "mailgun=2.3.1"
     "mysql=2.3.2"
     "openstack=2.9.0"
     "packet=3.2.2"
     "postgresql=2.5.2"
-    "random=2.4.2"
+    "random=2.4.4"
     "tls=2.4.2"
     "vault=3.1.0"
     "vsphere=2.11.2"
