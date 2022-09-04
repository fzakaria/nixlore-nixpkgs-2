From: "softsun2" <peyton.okubo13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/32] vimPlugins: update
Date: Sun, 04 Sep 2022 21:43:02 +0000
Message-ID: <189775.patch.7ae5d341e80b@nixpkgs.nixlore.dev>
In-Reply-To: <189775@nixpkgs.nixlore.dev>
References: <189775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189775/commits/7ae5d341e80b22ee963bdb67bff9aaa39835985c
X-GitHub-Login: Softsun2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index b537589b4584..eeeb95d0c52d 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -5350,6 +5350,18 @@ final: prev:
     meta.homepage = "https://github.com/pwntester/octo.nvim/";
   };
 
+  oldbook-vim = buildVimPluginFrom2Nix {
+    pname = "oldbook-vim";
+    version = "2020-09-18";
+    src = fetchFromGitHub {
+      owner = "karoliskoncevicius";
+      repo = "oldbook-vim";
+      rev = "c101733193d8c4cc250d892a69d322b524d6d56f";
+      sha256 = "1jrnl2947kv7gxw6jhybjglxav3w9173lp3421jv59xmi5bw0a9x";
+    };
+    meta.homepage = "https://github.com/karoliskoncevicius/oldbook-vim/";
+  };
+
   one-nvim = buildVimPluginFrom2Nix {
     pname = "one-nvim";
     version = "2021-06-10";
