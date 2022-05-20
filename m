From: "Jente Hidskes" <dev@hjdskes.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-providers.b2: init at 0.8.0
Date: Fri, 20 May 2022 19:28:36 +0000
Message-ID: <173796.patch.4aa8eba88d2e@nixpkgs.nixlore.dev>
In-Reply-To: <173796@nixpkgs.nixlore.dev>
References: <173796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173796/commits/4aa8eba88d2e01c7aea7946d0481371fba88710f
X-GitHub-Login: Hjdskes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/terraform-providers/providers.json           | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
index db7ca3cf3864..d013eae75502 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/providers.json
+++ b/pkgs/applications/networking/cluster/terraform-providers/providers.json
@@ -135,6 +135,15 @@
     "vendorSha256": null,
     "version": "0.10.0"
   },
+  "b2": {
+    "owner": "Backblaze",
+    "provider-source-address": "registry.terraform.io/Backblaze/b2",
+    "repo": "terraform-provider-b2",
+    "rev": "v0.8.0",
+    "sha256": "sha256-2yyAKrDO7X5yujfrHhYuvXbuKk3yY1sCXRZ8U/9OnrM=",
+    "vendorSha256": "sha256-f5bvk0p7AU1i/xeapxyVRXIUARju6mNQokejaDnT/GI=",
+    "version": "0.8.0"
+  },
   "baiducloud": {
     "owner": "baidubce",
     "provider-source-address": "registry.terraform.io/baidubce/baiducloud",
