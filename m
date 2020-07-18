From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fedora-coreos-config-transpiler: use upstream vendor
Date: Sat, 18 Jul 2020 07:25:05 +0000
Message-ID: <93392.patch.5bb865430768@nixpkgs.nixlore.dev>
In-Reply-To: <93392@nixpkgs.nixlore.dev>
References: <93392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93392/commits/5bb865430768f7181a3237ac2fcbbdcaece475c1
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/fedora-coreos-config-transpiler/default.nix         | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/tools/fedora-coreos-config-transpiler/default.nix b/pkgs/development/tools/fedora-coreos-config-transpiler/default.nix
index 787ca7957914..effa0b2364d0 100644
--- a/pkgs/development/tools/fedora-coreos-config-transpiler/default.nix
+++ b/pkgs/development/tools/fedora-coreos-config-transpiler/default.nix
@@ -13,8 +13,7 @@ buildGoModule rec {
     sha256 = "18hmnip1s0smp58q500p8dfbrmi4i3nsyq22ri5cs53wbvz3ih1l";
   };
 
-  deleteVendor = true;
-  vendorSha256 = "0qqkaskmyxgwv9qg3y5lckqf6nchn3bxp69fyqdbvki65p445608";
+  vendorSha256 = null;
 
   subPackages = [ "internal" ];
 
@@ -34,4 +33,3 @@ buildGoModule rec {
     platforms = platforms.unix;
   };
 }
-
