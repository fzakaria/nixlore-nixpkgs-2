From: "Anton Tayanovskyy" <anton@pulumi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update gcp
Date: Tue, 10 Aug 2021 16:34:01 +0000
Message-ID: <133396.patch.2d14a41346a1@nixpkgs.nixlore.dev>
In-Reply-To: <133396@nixpkgs.nixlore.dev>
References: <133396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133396/commits/2d14a41346a148df455b939a66902313101aee45
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi/data.nix  | 8 ++++----
 pkgs/tools/admin/pulumi/update.sh | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/admin/pulumi/data.nix b/pkgs/tools/admin/pulumi/data.nix
index cc149df995cc..5ab9a3fb90cb 100644
--- a/pkgs/tools/admin/pulumi/data.nix
+++ b/pkgs/tools/admin/pulumi/data.nix
@@ -41,8 +41,8 @@
         sha256 = "0yhdcjscdkvvai95z2v6xabvvsfvaqi38ngpqrb73ahlwqhz3nys";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v5.13.0-linux-amd64.tar.gz";
-        sha256 = "1xdldrsgh52lffbkxwc865qllr5sd9hsqksl55v0gm55acqh8jhd";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v5.14.0-linux-amd64.tar.gz";
+        sha256 = "1sd9b7ms6yvx99mhblb535csf10bv406d2fjzw03xvjqvyk30gs8";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-github-v4.2.0-linux-amd64.tar.gz";
@@ -135,8 +135,8 @@
         sha256 = "1dpsbq3b0fz86355jy7rz4kcsa1lnw4azn25vzlis89ay1ncbblc";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v5.13.0-darwin-amd64.tar.gz";
-        sha256 = "036msa4h2s5glyfh58kgnimzkiyq4m2k8vhq20wj5mgzpza4gp8v";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v5.14.0-darwin-amd64.tar.gz";
+        sha256 = "0xa9lp3k3p5nigxcr1hz0qwbgqijvjdr40d7b25k2c3ggxjxljap";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-github-v4.2.0-darwin-amd64.tar.gz";
diff --git a/pkgs/tools/admin/pulumi/update.sh b/pkgs/tools/admin/pulumi/update.sh
index e85dbead3aab..99d209ad4238 100755
--- a/pkgs/tools/admin/pulumi/update.sh
+++ b/pkgs/tools/admin/pulumi/update.sh
@@ -16,7 +16,7 @@ plugins=(
     "digitalocean=4.5.0"
     "docker=3.0.0"
     "equinix-metal=2.0.0"
-    "gcp=5.13.0"
+    "gcp=5.14.0"
     "github=4.2.0"
     "gitlab=4.2.0"
     "hcloud=1.2.0"
