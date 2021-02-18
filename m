From: "Valentin Chassignol" <Vinetosdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vimPlugins.vifm-vifm: init at 2021-02-11
Date: Thu, 18 Feb 2021 19:37:06 +0000
Message-ID: <113640.patch.8594e2969565@nixpkgs.nixlore.dev>
In-Reply-To: <113640@nixpkgs.nixlore.dev>
References: <113640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113640/commits/8594e2969565ac105de5164670c40473c3b7c426
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 2903469bc6c9..8c920f44c3a8 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -4406,6 +4406,18 @@ let
     meta.homepage = "https://github.com/vhda/verilog_systemverilog.vim/";
   };
 
+  vifm-vim = buildVimPluginFrom2Nix {
+    pname = "vifm-vim";
+    version = "2021-02-11";
+    src = fetchFromGitHub {
+      owner = "vifm";
+      repo = "vifm.vim";
+      rev = "122e1941328070346083fa380dd6fba892fbb836";
+      sha256 = "0mqjcrdjcps8r60p958szbvwzxsqxa98c8r9hc42f0k8vwpfscq6";
+    };
+    meta.homepage = "https://github.com/vifm/vifm.vim/";
+  };
+
   vim-abolish = buildVimPluginFrom2Nix {
     pname = "vim-abolish";
     version = "2020-10-30";
