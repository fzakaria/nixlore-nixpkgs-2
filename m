From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vimPlugins.cmp-git: init at 2021-11-29
Date: Sat, 25 Dec 2021 00:03:44 +0000
Message-ID: <152047.patch.f049e17558f8@nixpkgs.nixlore.dev>
In-Reply-To: <152047@nixpkgs.nixlore.dev>
References: <152047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152047/commits/f049e17558f8c94bb31b9b8cf731c76cbec6d1ff
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix    | 12 ++++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 6e02cd022e88..74490599fc1b 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -639,6 +639,18 @@ final: prev:
     meta.homepage = "https://github.com/hrsh7th/cmp-emoji/";
   };
 
+  cmp-git = buildVimPluginFrom2Nix {
+    pname = "cmp-git";
+    version = "2021-11-29";
+    src = fetchFromGitHub {
+      owner = "petertriho";
+      repo = "cmp-git";
+      rev = "2d78e6e66130af1a19f8fd15e9d123ed000d633c";
+      sha256 = "0v1h16r2ll6bv20j94padbmxgr8jjr86ll07z1lzy5lk8dndpakx";
+    };
+    meta.homepage = "https://github.com/petertriho/cmp-git/";
+  };
+
   cmp-latex-symbols = buildVimPluginFrom2Nix {
     pname = "cmp-latex-symbols";
     version = "2021-09-10";
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 24ac08d76391..ce0eb0f0eab1 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -597,6 +597,7 @@ peitalin/vim-jsx-typescript
 peterbjorgensen/sved
 peterhoeg/vim-qml
 PeterRincker/vim-argumentative
+petertriho/cmp-git
 petRUShka/vim-opencl
 phaazon/hop.nvim
 phanviet/vim-monokai-pro
