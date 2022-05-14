From: "Malte Brandy" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/35] haskellPackages.hspec-core: bump version pin
Date: Sat, 14 May 2022 05:58:34 +0000
Message-ID: <172982.patch.5fab45719eb7@nixpkgs.nixlore.dev>
In-Reply-To: <172982@nixpkgs.nixlore.dev>
References: <172982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172982/commits/5fab45719eb7a4b536216148addff3e7705f0ac7
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index de08b4f11497..b7a11370efe6 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -852,7 +852,7 @@ self: super: {
   }) (super.sensei.overrideScope (self: super: {
     hspec-meta = self.hspec-meta_2_9_3;
     hspec = self.hspec_2_10_0;
-    hspec-core = dontCheck self.hspec-core_2_9_7;
+    hspec-core = dontCheck self.hspec-core_2_10_0;
     hspec-discover = self.hspec-discover_2_9_7;
   }));
 
