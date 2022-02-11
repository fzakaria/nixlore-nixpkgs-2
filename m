From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] terraform-providers.bitbucket: 1.2.0 -> 2.4.1
Date: Fri, 11 Feb 2022 23:19:33 +0000
Message-ID: <159374.patch.d992d4e3e677@nixpkgs.nixlore.dev>
In-Reply-To: <159374@nixpkgs.nixlore.dev>
References: <159374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159374/commits/d992d4e3e67773a526c19039ac18a6afc5174332
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This changes the upstream to an active fork of the original archived
provider.
---
 .../cluster/terraform-providers/providers.json         | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
index 7038bbe6bc9a..03d8724b0bcd 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/providers.json
+++ b/pkgs/applications/networking/cluster/terraform-providers/providers.json
@@ -145,13 +145,13 @@
     "version": "1.12.2"
   },
   "bitbucket": {
-    "owner": "terraform-providers",
-    "provider-source-address": "registry.terraform.io/nixpkgs/bitbucket",
+    "owner": "DrFaust92",
+    "provider-source-address": "registry.terraform.io/DrFaust92/bitbucket",
     "repo": "terraform-provider-bitbucket",
-    "rev": "v1.2.0",
-    "sha256": "11n4wpvmaab164g6k077n9dbdbhd5lwl7pxpha5492ks468nd95b",
+    "rev": "v2.4.1",
+    "sha256": "07y0biab2g6plkyp8scqf7b12alijnxq2zqqr05lbm6wgrc22kvk",
     "vendorSha256": null,
-    "version": "1.2.0"
+    "version": "2.4.1"
   },
   "brightbox": {
     "owner": "brightbox",
