From: "Timothy Stott" <stott.timothy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/63] terraform-providers.google: 3.18.0 -> 3.47.0
Date: Wed, 27 Jan 2021 22:42:47 +0000
Message-ID: <110964.patch.ac237a9fd4db@nixpkgs.nixlore.dev>
In-Reply-To: <110964@nixpkgs.nixlore.dev>
References: <110964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110964/commits/ac237a9fd4db5929b60e56ffe00965671997b30e
X-GitHub-Login: anandsuresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0fc33746c63ce1aa8d62b34c65bedbf82e95c779)
---
 .../networking/cluster/terraform-providers/default.nix |  1 -
 .../cluster/terraform-providers/providers.json         | 10 ++++++----
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
index 5cd6408017ba..e798dbbc41f4 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/default.nix
@@ -74,7 +74,6 @@ let
   # These are the providers that don't fall in line with the default model
   special-providers = {
     # Override providers that use Go modules + vendor/ folder
-    google = patchGoModVendor automated-providers.google;
     google-beta = patchGoModVendor automated-providers.google-beta;
 
     acme = automated-providers.acme.overrideAttrs (attrs: {
diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
index af6a46c3185c..7e25ede39beb 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/providers.json
+++ b/pkgs/applications/networking/cluster/terraform-providers/providers.json
@@ -347,11 +347,13 @@
     "version": "3.1.0"
   },
   "google": {
-    "owner": "terraform-providers",
+    "owner": "hashicorp",
+    "provider-source-address": "registry.terraform.io/hashicorp/google",
     "repo": "terraform-provider-google",
-    "rev": "v3.18.0",
-    "sha256": "18cxl1qw1wyvzvhgjm1s3c19hbi5z9s6mipgazhrac70myw8dmy7",
-    "version": "3.18.0"
+    "rev": "v3.47.0",
+    "sha256": "05xb0q56y9088qbyaf3vzjm9im1s2azxffhjffjpzi0i79k0g2p0",
+    "vendorSha256": "1h83p7ncv7b4ci7qdig7hb81zk9458fq9aqqbkryawf1w7wbaq2a",
+    "version": "3.47.0"
   },
   "google-beta": {
     "owner": "terraform-providers",
