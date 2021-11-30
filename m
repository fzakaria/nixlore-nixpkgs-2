From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] terraform-providers.dhall: init at 0.0.1
Date: Tue, 30 Nov 2021 21:02:59 +0000
Message-ID: <148067.patch.1f1dd16ee847@nixpkgs.nixlore.dev>
In-Reply-To: <148067@nixpkgs.nixlore.dev>
References: <148067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148067/commits/1f1dd16ee8472d9c7ed97f9224a38b7f383a1bfb
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/terraform-providers/providers.json | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
index 03d2797fe391..2a9c14bab806 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/providers.json
+++ b/pkgs/applications/networking/cluster/terraform-providers/providers.json
@@ -268,6 +268,14 @@
     "vendorSha256": null,
     "version": "2.16.0"
   },
+  "dhall": {
+    "owner": "awakesecurity",
+    "repo": "terraform-provider-dhall",
+    "rev": "v0.0.1",
+    "sha256": "1cymabpa03a5avf0j6jj2mpnc62ap9b82zmpsgzwdjrb3mf954fa",
+    "vendorSha256": "0m11cpis171j9aicw0c66y4m1ckg41gjknj86qvblh57ai96gc1n",
+    "version": "0.0.1"
+  },
   "dme": {
     "owner": "terraform-providers",
     "repo": "terraform-provider-dme",
