From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kustomize: remove deleteVendor, enable checks
Date: Wed, 12 Aug 2020 10:19:07 +0000
Message-ID: <95247.patch.ffc53f66dccc@nixpkgs.nixlore.dev>
In-Reply-To: <95247@nixpkgs.nixlore.dev>
References: <95247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95247/commits/ffc53f66dcccea28af848c44e515cce5dacbd712
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/kustomize/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/tools/kustomize/default.nix b/pkgs/development/tools/kustomize/default.nix
index 9acd3cd0f50e..63a3c7746688 100644
--- a/pkgs/development/tools/kustomize/default.nix
+++ b/pkgs/development/tools/kustomize/default.nix
@@ -23,11 +23,8 @@ buildGoModule rec {
   # avoid finding test and development commands
   sourceRoot = "source/kustomize";
 
-  deleteVendor = true;
   vendorSha256 = "01ff3w4hwp4ynqhg8cplv0i2ixs811d2x2j6xbh1lslyyh3z3wc5";
 
-  doCheck = false;
-
   meta = with lib; {
     description = "Customization of kubernetes YAML configurations";
     longDescription = ''
