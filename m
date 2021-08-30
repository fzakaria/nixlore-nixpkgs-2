From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-providers: Update alicloud to v1.133.0
Date: Mon, 30 Aug 2021 08:31:29 +0000
Message-ID: <136149.patch.6ceaf2f47e7c@nixpkgs.nixlore.dev>
In-Reply-To: <136149@nixpkgs.nixlore.dev>
References: <136149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136149/commits/6ceaf2f47e7c75e63764c1c63fa9367e0c9c8521
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The alicloud provider move to aliyun/alicloud, update to the latest
version.
---
 .../cluster/terraform-providers/providers.json         | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
index 3071bba71f60..1231fb14d5bf 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/providers.json
+++ b/pkgs/applications/networking/cluster/terraform-providers/providers.json
@@ -33,11 +33,13 @@
     "version": "0.7.1"
   },
   "alicloud": {
-    "owner": "terraform-providers",
+    "owner": "aliyun",
+    "provider-source-address": "registry.terraform.io/aliyun/alicloud",
     "repo": "terraform-provider-alicloud",
-    "rev": "v1.86.0",
-    "sha256": "1hbv9ah7fd173sapwgsbg7790piwxw9zx90wfj5vz5b96ggbg28d",
-    "version": "1.86.0"
+    "rev": "v1.133.0",
+    "sha256": "1f8hrvvlmjiw9kh11vv1w9yrq3pw2x7zxpawpfpr1913bq0jcpfw",
+    "vendorSha256": null,
+    "version": "1.133.0"
   },
   "archive": {
     "owner": "hashicorp",
