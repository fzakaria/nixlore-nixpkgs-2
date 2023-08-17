From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/93] haskellPackages: reflect lsp-types 2.0.1.0 -> 2.0.1.1
Date: Thu, 17 Aug 2023 09:01:26 +0000
Message-ID: <249708.patch.0a088cfd184c@nixpkgs.nixlore.dev>
In-Reply-To: <249708@nixpkgs.nixlore.dev>
References: <249708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249708/commits/0a088cfd184cf2b3f895f112c57024eca21fad7c
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 9951c38a54bb..380d4e94c81e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2565,7 +2565,7 @@ self: super: {
   # Needs lsp >= 2.1
   futhark = super.futhark.overrideScope (fself: _: {
     lsp = fself.lsp_2_1_0_0;
-    lsp-types = fself.lsp-types_2_0_1_0;
+    lsp-types = fself.lsp-types_2_0_1_1;
   });
 
   # Too strict bounds on hspec
