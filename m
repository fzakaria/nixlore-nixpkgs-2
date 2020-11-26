From: "mudrii" <mudreac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pulumi: 2.15.4 -> 2.16.2
Date: Thu, 26 Nov 2020 10:16:25 +0000
Message-ID: <105010.patch.801cbd91d3be@nixpkgs.nixlore.dev>
In-Reply-To: <105010@nixpkgs.nixlore.dev>
References: <105010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105010/commits/801cbd91d3be1bd7e808b6ca74b95a5f5563e588
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi/data.nix  | 98 +++++++++++++++----------------
 pkgs/tools/admin/pulumi/update.sh | 24 ++++----
 2 files changed, 61 insertions(+), 61 deletions(-)

diff --git a/pkgs/tools/admin/pulumi/data.nix b/pkgs/tools/admin/pulumi/data.nix
index 62c13dd09626..9c9aa91d0f58 100644
--- a/pkgs/tools/admin/pulumi/data.nix
+++ b/pkgs/tools/admin/pulumi/data.nix
@@ -1,24 +1,24 @@
 # DO NOT EDIT! This file is generated automatically by update.sh
 { }:
 {
-  version = "2.15.4";
+  version = "2.16.2";
   pulumiPkgs = {
     x86_64-linux = [
       {
-        url = "https://get.pulumi.com/releases/sdk/pulumi-v2.15.4-linux-x64.tar.gz";
-        sha256 = "0fv00sfqlj1qx32wi4wxjb5g3g70pc6pic7bjivq4xzqxq0qwm6h";
+        url = "https://get.pulumi.com/releases/sdk/pulumi-v2.16.2-linux-x64.tar.gz";
+        sha256 = "1xpw6s9r9zr314xg535fpxxn287y4a67s65jwxvr0jf7gkqka3k9";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-auth0-v1.4.0-linux-amd64.tar.gz";
         sha256 = "19qbsz40qw7x74ix62id0skqqcyd9rggwrjkfqgjic014s44kxwb";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v3.19.2-linux-amd64.tar.gz";
-        sha256 = "0wccacpzgc6cndhc63z65clm5qcx2vf894y4i1bimr45r7w2raq9";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v3.22.0-linux-amd64.tar.gz";
+        sha256 = "1g7j9f61ld3aziwv3jhjppzdih58ryml8bqmmc6sxmiir716p8iv";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-azure-v3.33.2-linux-amd64.tar.gz";
-        sha256 = "1s9j11fq9p75idpypdvf9pkwplmrp34ivr6sipn19gppv19n947g";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-azure-v3.41.0-linux-amd64.tar.gz";
+        sha256 = "175zbp7p4mdavj18z2nvj9896km8vjjw1f28njsil2dg8cgkiy18";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-cloudflare-v2.9.0-linux-amd64.tar.gz";
@@ -29,8 +29,8 @@
         sha256 = "0xq36wh57w7b7l5skx173lj3chl4rfgbfdivsvyjlnfahh2fmfr4";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-datadog-v2.12.0-linux-amd64.tar.gz";
-        sha256 = "0crd3xcw9cx7ls33s0l2pgp2ysv8jmmvhn3yfavjm447kswkkkh1";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-datadog-v2.13.0-linux-amd64.tar.gz";
+        sha256 = "1bv5xg45saii9hkdagbk6n15yl8bx0aqf04kiv4vy9jm12b7dfwd";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-digitalocean-v3.2.0-linux-amd64.tar.gz";
@@ -41,8 +41,8 @@
         sha256 = "02pr6qdy2hvaayp50is4c5c1mhf5pzs5258jj23rnswhj7yr5b9k";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v4.5.2-linux-amd64.tar.gz";
-        sha256 = "16vn42hn2l1gi37bs1w29n0lmhdqlrjzz3wr3bj12yh7a6kcjny7";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v4.6.0-linux-amd64.tar.gz";
+        sha256 = "0a3drjx258i1lhaq28yb7rx49gz4fyymrdpv8k8j1zckqwx1dk3a";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-github-v2.4.0-linux-amd64.tar.gz";
@@ -57,12 +57,12 @@
         sha256 = "1w4cjgccm29ncqb7jfsf9ajlvq0q8h5mnz4v5lxwyx21n80kq34p";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kafka-v2.4.2-linux-amd64.tar.gz";
-        sha256 = "1mnpnh1vmn0rj3d8hfxz4vrh5n9qqa6r02l3ndg63q33473idalm";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kafka-v2.4.3-linux-amd64.tar.gz";
+        sha256 = "09l27aflcpzffqhr4aaq78g40adr8zqay46znkyvx7rwibcv31wh";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kubernetes-v2.7.4-linux-amd64.tar.gz";
-        sha256 = "1fgjlvwjmhymvd23fi122771c5xkdhj8zxihwfddi9vb8s52bhdk";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kubernetes-v2.7.5-linux-amd64.tar.gz";
+        sha256 = "0f90v8q00hhqrnmwa17gl9sas61bzqsgblpaw1p48agnjxa76vnz";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-mailgun-v2.3.1-linux-amd64.tar.gz";
@@ -73,8 +73,8 @@
         sha256 = "12gs049074vn5s0njza0r48bk5z8d7bfc50j2mbbylkdrlrl87ci";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-openstack-v2.9.0-linux-amd64.tar.gz";
-        sha256 = "1vqzl72q939i381vy6dkn75xv09vjs2mg2prbmx63j3hylgb9m6r";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-openstack-v2.10.1-linux-amd64.tar.gz";
+        sha256 = "16mq1ymvkql3l6f3rsinm4yfxfl9qcpwfmhc8k1vj79h6gkd29cz";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-packet-v3.2.2-linux-amd64.tar.gz";
@@ -85,38 +85,38 @@
         sha256 = "1xxhc5sy3z391dgzzb4s6wzad2n2j3f5g158wffcj8jss2ylbh1x";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-random-v2.4.4-linux-amd64.tar.gz";
-        sha256 = "16cwf8kxfszxfb7j9mhgggwsjcfjryp2vvmrqrr133s01mlg6b33";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-random-v3.0.0-linux-amd64.tar.gz";
+        sha256 = "1q8ifm8xmny04y38bswclaa065x657sjq9b573fxrnv9gv9nx5sy";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-tls-v2.4.2-linux-amd64.tar.gz";
-        sha256 = "0hr2wc2w46nrlhwg7k8bdzi7xvajnz5rfx71z2cpy69gkq02ddfr";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-tls-v3.0.0-linux-amd64.tar.gz";
+        sha256 = "1mbmdhn5rixhhgmfc9z6x6whkqj7kwnnhikldm3ymx5cpx601fcc";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vault-v3.1.0-linux-amd64.tar.gz";
-        sha256 = "0avlf8gyh52zc11a87izy2v8iy4zvbfv6zrm8zg1i5ar43xqg3pm";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vault-v3.2.0-linux-amd64.tar.gz";
+        sha256 = "047izxnmsykmk3dpm2q4zxhi575hiqlb1l7xx6sy43dh6ink16jb";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vsphere-v2.11.2-linux-amd64.tar.gz";
-        sha256 = "1wb953vm990c4dsb757msmz7ws844alad3g68sfy029cgmnf8q5i";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vsphere-v2.11.3-linux-amd64.tar.gz";
+        sha256 = "1g32kjvh7zp6f4n4qy457s45qf9ddrzyd5ncfdvpsd0dirjf4crg";
       }
     ];
     x86_64-darwin = [
       {
-        url = "https://get.pulumi.com/releases/sdk/pulumi-v2.15.4-darwin-x64.tar.gz";
-        sha256 = "12ikd179c3mshlf9833z7f65kx99lkmdng6fap2blp5rrr6zc3sw";
+        url = "https://get.pulumi.com/releases/sdk/pulumi-v2.16.2-darwin-x64.tar.gz";
+        sha256 = "0c80mdm568nahfbwx5yb5bfn9r19h53jyms50lfgp599zr1719rm";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-auth0-v1.4.0-darwin-amd64.tar.gz";
         sha256 = "16y380vf4bzjlcxv52xbhdjhjdc7v8qnj9ixyvf48d3fb6fcba72";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v3.19.2-darwin-amd64.tar.gz";
-        sha256 = "0rr9jx6h4xilprcpragkx9bdsadwn19mjvcvg5ymvdgw17d1hgsn";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v3.22.0-darwin-amd64.tar.gz";
+        sha256 = "1b0vdm2qyryqx1l5ysyh7q88wag7mwd1pzqsjh4157ll9h8x419c";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-azure-v3.33.2-darwin-amd64.tar.gz";
-        sha256 = "0y6j2qijr1gm0b64h0wz9a792k69zr41340c1c5gyrd38j9djq4m";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-azure-v3.41.0-darwin-amd64.tar.gz";
+        sha256 = "09r0a6dp2k13kdb224hpvaa3w53fpxn0xcv38yxn3wl7grzkil2q";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-cloudflare-v2.9.0-darwin-amd64.tar.gz";
@@ -127,8 +127,8 @@
         sha256 = "09z1kn5gbgda0d4sfyd17qv1p9ldvxn8jbd049s46gvalmqbfwpd";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-datadog-v2.12.0-darwin-amd64.tar.gz";
-        sha256 = "1wmzz9yk1qw834v8wrg8k1s449iqas51idp0g4j7g8y2jr792bjx";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-datadog-v2.13.0-darwin-amd64.tar.gz";
+        sha256 = "0p69cdqj5p6zf832awwl2w2pqmhs7kyik3g5jv9sw7vy8cb5lz9p";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-digitalocean-v3.2.0-darwin-amd64.tar.gz";
@@ -139,8 +139,8 @@
         sha256 = "0bid6bv4j674ixzblj1qqnyjxmp4xvs4hn4gmc83ialvwksrflz2";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v4.5.2-darwin-amd64.tar.gz";
-        sha256 = "0kwg68v34x4qslnmxbjwxnp2v2hvqxnb4zh5g831cnp933s0jp53";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v4.6.0-darwin-amd64.tar.gz";
+        sha256 = "19b2mmgkfikzcgazayw23c5igyk4iabnwaqvsrb96cnm40bl0wzk";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-github-v2.4.0-darwin-amd64.tar.gz";
@@ -155,12 +155,12 @@
         sha256 = "0svbnv3axy397w2hi3g1mghcahq88aj4jsnipn3lyxrm29n4wna7";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kafka-v2.4.2-darwin-amd64.tar.gz";
-        sha256 = "12mlk35d7xg9zp8i4hz17jlbpzbgbq982gfnx2vql9a5jmcwx0pp";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kafka-v2.4.3-darwin-amd64.tar.gz";
+        sha256 = "1hwc52y99lm1f0v6fxdyfmq9wv1az4zw367kndcm93bp63jqf18j";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kubernetes-v2.7.4-darwin-amd64.tar.gz";
-        sha256 = "193szsngqi2c0w11mlk2pf7dnp7i0a0vxr93hs2dib06gjn5wgz7";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kubernetes-v2.7.5-darwin-amd64.tar.gz";
+        sha256 = "0lhvv5d2v21b0sqcy6wabjlqwg9qx9gxbysnkx3c5f5iwk1hrj8g";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-mailgun-v2.3.1-darwin-amd64.tar.gz";
@@ -171,8 +171,8 @@
         sha256 = "1fb6p0nafs3s0kablwyq8v5kf5bs0fi9hkgwkz8hl0ydijzpasl4";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-openstack-v2.9.0-darwin-amd64.tar.gz";
-        sha256 = "0dhxhsjb3vbc1bq4pgidadiyfr3gasj0h344prcjzcaxymb3609f";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-openstack-v2.10.1-darwin-amd64.tar.gz";
+        sha256 = "0s6iaqn1jfm7glfnmdps6rk4iqrq2xspmbn4dmqj6q9w9ig1wab6";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-packet-v3.2.2-darwin-amd64.tar.gz";
@@ -183,20 +183,20 @@
         sha256 = "0mf7a33ldvfx3yiprprh0cdb4bcnjcp7dhl0bifwyi644v94ffm1";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-random-v2.4.4-darwin-amd64.tar.gz";
-        sha256 = "0s9vf6im0xbqbiy1rdzvvnxxbwnm1p48pvmnlnzsz33xf0qm5yl3";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-random-v3.0.0-darwin-amd64.tar.gz";
+        sha256 = "192a9zkc0yz44jzx3b7xcfy1xdw2blfsmqqvy7dqjhg029nfjfzp";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-tls-v2.4.2-darwin-amd64.tar.gz";
-        sha256 = "1rawsb0j0r927yxj3i1kqx7cr2alfyv6cnlrxjk65z1msxmlydyc";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-tls-v3.0.0-darwin-amd64.tar.gz";
+        sha256 = "13ada6spvliiadia5dv364hp20118q2p97gnn5dy0j4fx243vvrw";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vault-v3.1.0-darwin-amd64.tar.gz";
-        sha256 = "18i81mdws02kfil8zcrnjl3i4gjxqix9n04flz67mqw730mhr3ss";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vault-v3.2.0-darwin-amd64.tar.gz";
+        sha256 = "1x5avdbfsrxs98lz20vyl1vyz2dnkz6cdix3yqm4nnyllin34pps";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vsphere-v2.11.2-darwin-amd64.tar.gz";
-        sha256 = "1mw70j1iky98k09739mq1b7lsarvlqp2kcm26555520z78ifiibh";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-vsphere-v2.11.3-darwin-amd64.tar.gz";
+        sha256 = "1hzcy1mxvcv9nm5jf6dy96ha3f29kcnbidfw01qc4smy8hc40f66";
       }
     ];
   };
diff --git a/pkgs/tools/admin/pulumi/update.sh b/pkgs/tools/admin/pulumi/update.sh
index 9a9a00605fca..81dd052316e0 100755
--- a/pkgs/tools/admin/pulumi/update.sh
+++ b/pkgs/tools/admin/pulumi/update.sh
@@ -3,34 +3,34 @@
 
 # Version of Pulumi from
 # https://www.pulumi.com/docs/get-started/install/versions/
-VERSION="2.15.4"
+VERSION="2.16.2"
 
 # Grab latest release ${VERSION} from
 # https://github.com/pulumi/pulumi-${NAME}/releases
 plugins=(
     "auth0=1.4.0"
-    "aws=3.19.2"
-    "azure=3.33.2"
+    "aws=3.22.0"
+    "azure=3.41.0"
     "cloudflare=2.9.0"
     "consul=2.6.2"
-    "datadog=2.12.0"
+    "datadog=2.13.0"
     "digitalocean=3.2.0"
     "docker=2.5.0"
-    "gcp=4.5.2"
+    "gcp=4.6.0"
     "github=2.4.0"
     "gitlab=3.4.0"
     "hcloud=0.4.0"
-    "kafka=2.4.2"
-    "kubernetes=2.7.4"
+    "kafka=2.4.3"
+    "kubernetes=2.7.5"
     "mailgun=2.3.1"
     "mysql=2.3.2"
-    "openstack=2.9.0"
+    "openstack=2.10.1"
     "packet=3.2.2"
     "postgresql=2.5.2"
-    "random=2.4.4"
-    "tls=2.4.2"
-    "vault=3.1.0"
-    "vsphere=2.11.2"
+    "random=3.0.0"
+    "tls=3.0.0"
+    "vault=3.2.0"
+    "vsphere=2.11.3"
     );
 
 function genMainSrc() {
