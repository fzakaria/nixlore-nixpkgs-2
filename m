From: "Hervy Qurrotul Ainur Rozi" <hervyqa@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.julialang.language-julia: init at 1.47.2
Date: Thu, 25 May 2023 14:21:36 +0000
Message-ID: <234002.patch.3d17c2d48ed6@nixpkgs.nixlore.dev>
In-Reply-To: <234002@nixpkgs.nixlore.dev>
References: <234002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234002/commits/3d17c2d48ed6824855ca55dca6d24e90696d2a68
X-GitHub-Login: hervyqa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix       | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index f356047b7489..025834fd6d49 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1716,6 +1716,23 @@ let
         };
       };
 
+      julialang.language-julia = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "language-julia";
+          publisher = "julialang";
+          version = "1.47.2";
+          sha246 = "sha256-e8HneuSGO+QVdQgC6TxJkb+igf5te7M7opMGUE8fq5M=";
+        };
+        meta = {
+          changelog = "https://marketplace.visualstudio.com/items/julialang.language-julia/changelog";
+          description = "Julia Language Support";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=julialang.language-julia";
+          homepage = "https://www.julia-vscode.org";
+          license = lib.licenses.mit;
+          maintainers = [ lib.maintainers.hervyqa ];
+        };
+      };
+
       justusadam.language-haskell = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "language-haskell";
