From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/38] haskellPackages.graphql-engine: adjust to hspec hackage update
Date: Thu, 02 Dec 2021 23:54:13 +0000
Message-ID: <148359.patch.dccf15a33cfb@nixpkgs.nixlore.dev>
In-Reply-To: <148359@nixpkgs.nixlore.dev>
References: <148359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148359/commits/dccf15a33cfb2511044e0f9480c2287c8370f475
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix   | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b6898f22e982..db506b25df9a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1348,21 +1348,21 @@ self: super: {
     resource-pool = self.hasura-resource-pool;
     ekg-core = self.hasura-ekg-core;
     ekg-json = self.hasura-ekg-json;
-    hspec = dontCheck self.hspec_2_9_1;
-    hspec-core = dontCheck self.hspec-core_2_9_1;
-    hspec-discover = dontCheck super.hspec-discover_2_9_1;
+    hspec = dontCheck self.hspec_2_9_2;
+    hspec-core = dontCheck self.hspec-core_2_9_2;
+    hspec-discover = dontCheck super.hspec-discover_2_9_2;
     tasty-hspec = self.tasty-hspec_1_2;
   }));
   hasura-ekg-core = doJailbreak (super.hasura-ekg-core.overrideScope (self: super: {
-    hspec = dontCheck self.hspec_2_9_1;
-    hspec-core = dontCheck self.hspec-core_2_9_1;
-    hspec-discover = dontCheck super.hspec-discover_2_9_1;
+    hspec = dontCheck self.hspec_2_9_2;
+    hspec-core = dontCheck self.hspec-core_2_9_2;
+    hspec-discover = dontCheck super.hspec-discover_2_9_2;
   }));
   hasura-ekg-json = super.hasura-ekg-json.overrideScope (self: super: {
     ekg-core = self.hasura-ekg-core;
-    hspec = dontCheck self.hspec_2_9_1;
-    hspec-core = dontCheck self.hspec-core_2_9_1;
-    hspec-discover = dontCheck super.hspec-discover_2_9_1;
+    hspec = dontCheck self.hspec_2_9_2;
+    hspec-core = dontCheck self.hspec-core_2_9_2;
+    hspec-discover = dontCheck super.hspec-discover_2_9_2;
   });
   pg-client = overrideCabal (drv: {
     librarySystemDepends = with pkgs; [ postgresql krb5.dev openssl.dev ];
