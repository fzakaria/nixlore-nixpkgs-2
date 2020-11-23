From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fix typo
Date: Mon, 23 Nov 2020 13:07:36 +0000
Message-ID: <104667.patch.071f99560451@nixpkgs.nixlore.dev>
In-Reply-To: <104667@nixpkgs.nixlore.dev>
References: <104667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104667/commits/071f9956045114bef7fd9b08915885b3a275c8cf
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/terraform-providers/update-provider      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/update-provider b/pkgs/applications/networking/cluster/terraform-providers/update-provider
index 20cd6d1026be..e1f1a0ef38a5 100755
--- a/pkgs/applications/networking/cluster/terraform-providers/update-provider
+++ b/pkgs/applications/networking/cluster/terraform-providers/update-provider
@@ -21,7 +21,7 @@ For example to update 'terraform-providers.aws' run:
 If the provider is not in the list already, use the form '<owner>/<provider>'
 to add the provider to the list:
 
-    ./update-provider hetnercloud/hcloud
+    ./update-provider hetznercloud/hcloud
 
 Options:
 
