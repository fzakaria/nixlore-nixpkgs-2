From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-providers: set empty spdx string for new providers
Date: Sat, 17 Jun 2023 00:26:53 +0000
Message-ID: <238172.patch.c596b8ddd26e@nixpkgs.nixlore.dev>
In-Reply-To: <238172@nixpkgs.nixlore.dev>
References: <238172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238172/commits/c596b8ddd26e4889372d5eaea69027dc770b2fdf
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

follow up from 4b5f5fff362a95e4dd36472d6a48d8d76bf2ae32
---
 .../networking/cluster/terraform-providers/update-provider       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/update-provider b/pkgs/applications/networking/cluster/terraform-providers/update-provider
index 411f84f86b16..8c6d0b07e862 100755
--- a/pkgs/applications/networking/cluster/terraform-providers/update-provider
+++ b/pkgs/applications/networking/cluster/terraform-providers/update-provider
@@ -107,6 +107,7 @@ if [[ ${provider} =~ ^[^/]+/[^/]+$ ]]; then
   # create empty stings so nix-prefetch works
   update_attr hash ""
   update_attr vendorHash ""
+  update_attr spdx ""
 fi
 
 homepage="$(read_attr homepage)"
