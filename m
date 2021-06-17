From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup
Date: Thu, 17 Jun 2021 10:54:29 +0000
Message-ID: <127203.patch.e95442a5fe6e@nixpkgs.nixlore.dev>
In-Reply-To: <127203@nixpkgs.nixlore.dev>
References: <127203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127203/commits/e95442a5fe6ef348571e29ab0173033bacfde1c2
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dcc27ed68d12..33f429f2015f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -822,15 +822,15 @@ mapAliases ({
     terraform 0.12 (terraform_0_12) has been removed, and replaced with terraform 1.0.0.
     However, terraform 0.12's statefile cannot be directly upgraded to terraform 1.0.0's
     statefile.
-    
+
     Please use the nixos-21.05 channel to upgrade to terraform 0.13 (terraform_0_13) and
     then upgrade again to terraform 1.0 (terraform_1_0).
-    
+
     For help upgrading, see: https://github.com/NixOS/nixpkgs/pull/99198#issuecomment-737361190
   ''; # added 2021-06-15
-  terraform_0_13 = throw "terraform 0.13 (terraform_0_13) has been removed, please upgrade to terraform 1.0.0 (terraform_1_0_0)"; # added 2021-06-15
-  terraform_0_14 = throw "terraform 0.14 (terraform_0_14) has been removed, please upgrade to terraform 1.0.0 (terraform_1_0_0)"; # added 2021-06-15
-  terraform_0_15 = throw "terraform 0.15 (terraform_0_15) has been removed, please upgrade to terraform 1.0.0 (terraform_1_0_0)"; # added 2021-06-15
+  terraform_0_13 = throw "terraform 0.13 (terraform_0_13) has been removed, please upgrade to terraform 1.0 (terraform_1_0)"; # added 2021-06-15
+  terraform_0_14 = throw "terraform 0.14 (terraform_0_14) has been removed, please upgrade to terraform 1.0 (terraform_1_0)"; # added 2021-06-15
+  terraform_0_15 = throw "terraform 0.15 (terraform_0_15) has been removed, please upgrade to terraform 1.0 (terraform_1_0)"; # added 2021-06-15
   terraform-provider-ibm = terraform-providers.ibm; # added 2018-09-28
   terraform-provider-libvirt = terraform-providers.libvirt; # added 2018-09-28
   terraform-provider-lxd = terraform-providers.lxd; # added 2020-03-16
