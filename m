From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] terraform-providers.oraclepaas: set provider-source-address, vendorSha256
Date: Fri, 31 Dec 2021 12:35:41 +0000
Message-ID: <152930.patch.a89a204ecc89@nixpkgs.nixlore.dev>
In-Reply-To: <152930@nixpkgs.nixlore.dev>
References: <152930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152930/commits/a89a204ecc899dc8f696aa073fc3d25ee648b7a7
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/terraform-providers/providers.json       | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
index a78f21b5d3a7..0c6ff6e579d0 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/providers.json
+++ b/pkgs/applications/networking/cluster/terraform-providers/providers.json
@@ -859,9 +859,11 @@
   },
   "oraclepaas": {
     "owner": "terraform-providers",
+    "provider-source-address": "registry.terraform.io/hashicorp/oraclepaas",
     "repo": "terraform-provider-oraclepaas",
     "rev": "v1.5.3",
     "sha256": "0xb03b5jgm06rgrllib6zj1nkh54zv2mqjnyfflgnazpf4c1ia15",
+    "vendorSha256": null,
     "version": "1.5.3"
   },
   "ovh": {
