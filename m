From: "Walter Meiren" <valters.meirens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulumi: 3.49.0 -> 3.50.2
Date: Tue, 03 Jan 2023 13:00:00 +0000
Message-ID: <208870.patch.7653216e8223@nixpkgs.nixlore.dev>
In-Reply-To: <208870@nixpkgs.nixlore.dev>
References: <208870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208870/commits/7653216e8223252fb2b45de3944b2344e11749df
X-GitHub-Login: meierw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/pulumi/default.nix b/pkgs/tools/admin/pulumi/default.nix
index ddfbfee6107f..2f00ff9a071a 100644
--- a/pkgs/tools/admin/pulumi/default.nix
+++ b/pkgs/tools/admin/pulumi/default.nix
@@ -14,7 +14,7 @@
 
 buildGoModule rec {
   pname = "pulumi";
-  version = "3.49.0";
+  version = "3.50.2";
 
   # Used in pulumi-language packages, which inherit this prop
   sdkVendorHash = "sha256-gM3VpX6r/BScUyvk/XefAfbx0qYzdzSBGaWZN+89BS8=";
