From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/47] haskell-configuration-common: cosmetic
Date: Thu, 20 Aug 2020 16:53:53 +0000
Message-ID: <95866.patch.7682995e84b4@nixpkgs.nixlore.dev>
In-Reply-To: <95866@nixpkgs.nixlore.dev>
References: <95866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95866/commits/7682995e84b4e0d6ba23872184e10474285da41c
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix           | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index fabd05f586a8..5eb95757d3a2 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1452,9 +1452,9 @@ self: super: {
     # brittany has an aeson upper bound of 1.5
     brittany = doJailbreak super.brittany;
   };
-in {
-  haskell-language-server = dontCheck (super.haskell-language-server.overrideScope hlsScopeOverride);
-  hls-ghcide = dontCheck (super.hls-ghcide.overrideScope hlsScopeOverride);
-  fourmolu = super.fourmolu.overrideScope hlsScopeOverride;
-}
+  in {
+    haskell-language-server = dontCheck (super.haskell-language-server.overrideScope hlsScopeOverride);
+    hls-ghcide = dontCheck (super.hls-ghcide.overrideScope hlsScopeOverride);
+    fourmolu = super.fourmolu.overrideScope hlsScopeOverride;
+  }
 )  // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
