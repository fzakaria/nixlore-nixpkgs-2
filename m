From: "Aptrug" <aptrug@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.vim-easyclip: init at 2019-02-18
Date: Thu, 29 Oct 2020 06:45:44 +0000
Message-ID: <101998.patch.8bbc13c5e3d6@nixpkgs.nixlore.dev>
In-Reply-To: <101998@nixpkgs.nixlore.dev>
References: <101998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101998/commits/8bbc13c5e3d69c988a74381e3236c82428bc2747
X-GitHub-Login: Aptrug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix    | 12 ++++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index faa950727bdd..419728c9029e 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -4440,6 +4440,18 @@ let
     meta.homepage = "https://github.com/junegunn/vim-easy-align/";
   };
 
+  vim-easyclip = buildVimPluginFrom2Nix {
+    pname = "vim-easyclip";
+    version = "2019-02-18";
+    src = fetchFromGitHub {
+      owner = "svermeulen";
+      repo = "vim-easyclip";
+      rev = "f1a3b95463402b30dd1e22dae7d0b6ea858db2df";
+      sha256 = "1y308y4czdzj9ppb0pnc8mkdd393wpwpncvki88aphicjzvw4498";
+    };
+    meta.homepage = "https://github.com/svermeulen/vim-easyclip/";
+  };
+
   vim-easygit = buildVimPluginFrom2Nix {
     pname = "vim-easygit";
     version = "2018-07-08";
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 0d0eec878e08..05c8251f5896 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -476,6 +476,7 @@ sonph/onehalf
 stefandtw/quickfix-reflector.vim
 stephpy/vim-yaml
 sunaku/vim-dasht
+svermeulen/vim-easyclip
 svermeulen/vim-subversive
 t9md/vim-choosewin
 t9md/vim-smalls
