From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] terraform-providers.kubernetes: 2.5.0 -> 2.6.0
Date: Tue, 26 Oct 2021 15:01:24 +0000
Message-ID: <143024.patch.a8b37b3c8123@nixpkgs.nixlore.dev>
In-Reply-To: <143024@nixpkgs.nixlore.dev>
References: <143024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143024/commits/a8b37b3c8123b50901e377e1fa89489bfc6e9145
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMPROVEMENTS:

    kubernetes_manifest is now GA and enabled by default

BUG FIXES:

    kubernetes_manifest now correctly handles empty blocks as attribute values (#1352)
    kubernetes_manifest now correctly handles multiple CRDs with different number of schema versions (#1460)
---
 .../networking/cluster/terraform-providers/providers.json   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
index 5770d815f0d4..5f29593ace31 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/providers.json
+++ b/pkgs/applications/networking/cluster/terraform-providers/providers.json
@@ -563,10 +563,10 @@
     "owner": "hashicorp",
     "provider-source-address": "registry.terraform.io/hashicorp/kubernetes",
     "repo": "terraform-provider-kubernetes",
-    "rev": "v2.5.0",
-    "sha256": "1hp3bwhlfiwf1a4l6xfldwdxmyjs4nq3n8g343grjya7ibbhh4sg",
+    "rev": "v2.6.0",
+    "sha256": "1hq7qs7ki08nsk8by32d8c50zlwvcbczq3zrq2ld6mznz3j2cf4i",
     "vendorSha256": null,
-    "version": "2.5.0"
+    "version": "2.6.0"
   },
   "launchdarkly": {
     "owner": "terraform-providers",
