From: "bandithedoge" <bandithedoge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] vimPlugins.coq_nvim: init at 2021-12-18
Date: Thu, 16 Dec 2021 15:19:15 +0000
Message-ID: <150977.patch.a2fa3e3f5457@nixpkgs.nixlore.dev>
In-Reply-To: <150977@nixpkgs.nixlore.dev>
References: <150977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150977/commits/a2fa3e3f545748306ef35386a1683f2f7603bbc3
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix    | 12 ++++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index cadce80d6908..5503f42217c1 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -1144,6 +1144,18 @@ final: prev:
     meta.homepage = "https://github.com/jvoorhis/coq.vim/";
   };
 
+  coq_nvim = buildVimPluginFrom2Nix {
+    pname = "coq_nvim";
+    version = "2021-12-18";
+    src = fetchFromGitHub {
+      owner = "ms-jpq";
+      repo = "coq_nvim";
+      rev = "a79d2be6f682c0494f78963a28237b61cba3fec8";
+      sha256 = "08xx37dpssk6d6phyzirlg2q7rfnc2vla79qpd192hckgj61ph5p";
+    };
+    meta.homepage = "https://github.com/ms-jpq/coq_nvim/";
+  };
+
   Coqtail = buildVimPluginFrom2Nix {
     pname = "Coqtail";
     version = "2021-12-16";
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index de50826ce70e..f5b8480ca8e8 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -485,6 +485,7 @@ morhetz/gruvbox
 motus/pig.vim
 mpickering/hlint-refactor-vim
 ms-jpq/chadtree@chad
+ms-jpq/coq_nvim
 mtikekar/vim-bsv
 MunifTanjim/nui.nvim
 mzlogin/vim-markdown-toc
