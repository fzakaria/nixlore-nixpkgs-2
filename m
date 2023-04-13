From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] haskellPackages: Remove trailing whitespace
Date: Thu, 13 Apr 2023 10:20:52 +0000
Message-ID: <226000.patch.f7eee9453835@nixpkgs.nixlore.dev>
In-Reply-To: <226000@nixpkgs.nixlore.dev>
References: <226000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226000/commits/f7eee9453835e5effc4fb02a31a2b89b677198e3
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 180fd5f4f40a..1c220525ef7c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1437,7 +1437,7 @@ self: super: {
           sed -i 's/bytestring.*0.11/bytestring/' jsaddle-webkit2gtk.cabal
         '';
       }))
-    ]; 
+    ];
 
   # 2022-03-16: lens bound can be loosened https://github.com/ghcjs/jsaddle-dom/issues/19
   jsaddle-dom = overrideCabal (old: {
