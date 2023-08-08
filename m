From: "Glenn Pratt" <glennpratt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pulumi: 3.72.2 -> 3.77.1
Date: Tue, 08 Aug 2023 03:36:06 +0000
Message-ID: <247857.patch.e2683e010a5a@nixpkgs.nixlore.dev>
In-Reply-To: <247857@nixpkgs.nixlore.dev>
References: <247857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247857/commits/e2683e010a5abed194cc5dfb379203b3de34c163
X-GitHub-Login: glennpratt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/admin/pulumi/default.nix b/pkgs/tools/admin/pulumi/default.nix
index 7f724d8b4c7e..6e4feb3e01ef 100644
--- a/pkgs/tools/admin/pulumi/default.nix
+++ b/pkgs/tools/admin/pulumi/default.nix
@@ -14,7 +14,7 @@
 
 buildGoModule rec {
   pname = "pulumi";
-  version = "3.72.2";
+  version = "3.77.1";
 
   # Used in pulumi-language packages, which inherit this prop
   sdkVendorHash = "sha256-S8eb2V7ZHhQ0xas+88lwxjL50+22dbyJ0aM60dAtb5k=";
@@ -23,12 +23,12 @@ buildGoModule rec {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-g/8l/ebtb1Gs6TKtg0joe55TyWj1/SAiA4Ds1NHKLFI=";
+    hash = "sha256-PZqtCwgA020C6etw/9ChDvn7wFtBpk/pypNBZStDfCQ=";
     # Some tests rely on checkout directory name
     name = "pulumi";
   };
 
-  vendorHash = "sha256-eOxlTsvC/B+YTFlmT7MtiBBSJIntI4vogdiZ1gOkehw=";
+  vendorHash = "sha256-rApXZUwbrcnXCohhM6Dc7L5AUC4qtmQEG3FM6vkFTMc=";
 
   sourceRoot = "${src.name}/pkg";
 
