From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vimPlugins.coc-ultisnips: init at 1.2.3
Date: Sun, 14 Nov 2021 09:52:30 +0000
Message-ID: <145887.patch.1a2019bd83de@nixpkgs.nixlore.dev>
In-Reply-To: <145887@nixpkgs.nixlore.dev>
References: <145887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145887/commits/1a2019bd83de1d5eb0ce3576f1bc31ed0435e408
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/node-packages.json | 1 +
 pkgs/misc/vim-plugins/overrides.nix               | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index af67ffadf763..ce30a571d86d 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -72,6 +72,7 @@
 , "coc-tslint"
 , "coc-tslint-plugin"
 , "coc-tsserver"
+, "coc-ultisnips"
 , "coc-vetur"
 , "coc-vimlsp"
 , "coc-vimtex"
diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index d9a0adcdbb18..497c64c7c2c8 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -1037,6 +1037,7 @@ self: super: {
       "coc-tslint"
       "coc-tslint-plugin"
       "coc-tsserver"
+      "coc-ultisnips"
       "coc-vetur"
       "coc-vimlsp"
       "coc-vimtex"
