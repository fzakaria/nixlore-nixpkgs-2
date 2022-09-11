From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/22] haskellPackages.hspec_2_10_5: bump
Date: Sun, 11 Sep 2022 03:57:54 +0000
Message-ID: <190744.patch.801760e9e471@nixpkgs.nixlore.dev>
In-Reply-To: <190744@nixpkgs.nixlore.dev>
References: <190744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190744/commits/801760e9e4712f4ad453ca5dad9e066dc70548a1
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix       | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 4f7689ce77e1..11d3a3c87cc2 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -820,9 +820,9 @@ self: super: {
     testHaskellDepends = drv.testHaskellDepends or [] ++ [ self.hspec-meta_2_9_3 ];
     testToolDepends = drv.testToolDepends or [] ++ [ pkgs.git ];
   }) (super.sensei.override {
-    hspec = self.hspec_2_10_1;
+    hspec = self.hspec_2_10_5;
     hspec-wai = super.hspec-wai.override {
-      hspec = self.hspec_2_10_1;
+      hspec = self.hspec_2_10_5;
     };
   });
 
@@ -1642,14 +1642,14 @@ self: super: {
   servant-openapi3 = dontCheck super.servant-openapi3;
 
   # Give hspec 2.10.* correct dependency versions without overrideScope
-  hspec_2_10_1 = doDistribute (super.hspec_2_10_1.override {
-    hspec-discover = self.hspec-discover_2_10_1;
-    hspec-core = self.hspec-core_2_10_1;
+  hspec_2_10_5 = doDistribute (super.hspec_2_10_5.override {
+    hspec-discover = self.hspec-discover_2_10_5;
+    hspec-core = self.hspec-core_2_10_5;
   });
-  hspec-discover_2_10_1 = super.hspec-discover_2_10_1.override {
+  hspec-discover_2_10_5 = super.hspec-discover_2_10_5.override {
     hspec-meta = self.hspec-meta_2_9_3;
   };
-  hspec-core_2_10_1 = super.hspec-core_2_10_1.override {
+  hspec-core_2_10_5 = super.hspec-core_2_10_5.override {
     hspec-meta = self.hspec-meta_2_9_3;
   };
 
