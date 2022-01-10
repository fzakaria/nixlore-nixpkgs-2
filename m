From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] vimPlugins.vim-svelte-plugin: init at 2021-11-29
Date: Mon, 10 Jan 2022 21:30:58 +0000
Message-ID: <154341.patch.1f1704585483@nixpkgs.nixlore.dev>
In-Reply-To: <154341@nixpkgs.nixlore.dev>
References: <154341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154341/commits/1f1704585483e8e334d0975fb17ba918073985e8
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix    | 12 ++++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index d9343b411db7..a67b8a4bbb55 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -10532,6 +10532,18 @@ final: prev:
     meta.homepage = "https://github.com/evanleck/vim-svelte/";
   };
 
+  vim-svelte-plugin = buildVimPluginFrom2Nix {
+    name = "vim-svelte-plugin";
+    version = "2021-11-29";
+    src = fetchFromGitHub {
+      owner = "leafOfTree";
+      repo = "vim-svelte-plugin";
+      rev = "8b2325b51c7b62493484f0547ff55620af3276ab";
+      sha256 = "1nvqah0jz49wz8gpl9kqbzngn1wcmaks9ilxs69vma6sbjkwwzhh";
+    };
+    meta.homepage = "https://github.com/leafOfTree/vim-svelte-plugin/";
+  };
+
   vim-swap = buildVimPluginFrom2Nix {
     pname = "vim-swap";
     version = "2021-08-08";
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index d7db0a30d439..bd550e4af8b1 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -397,6 +397,7 @@ ldelossa/litee-filetree.nvim
 ldelossa/litee-symboltree.nvim
 ldelossa/litee.nvim
 leafgarland/typescript-vim
+leafOfTree/vim-svelte-plugin
 leanprover/lean.vim
 ledger/vim-ledger
 lepture/vim-jinja
