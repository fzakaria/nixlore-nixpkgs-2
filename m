From: "softsun2" <peyton.okubo13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/32] vimPlugins: update
Date: Sun, 04 Sep 2022 21:43:05 +0000
Message-ID: <189775.patch.cb17aa2b654c@nixpkgs.nixlore.dev>
In-Reply-To: <189775@nixpkgs.nixlore.dev>
References: <189775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189775/commits/cb17aa2b654c8cbf2bec711896667ee0c0fd95e7
X-GitHub-Login: Softsun2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix            | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index eeeb95d0c52d..8fa28325b8c1 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -5362,6 +5362,18 @@ final: prev:
     meta.homepage = "https://github.com/karoliskoncevicius/oldbook-vim/";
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
@@ -12198,8 +12210,8 @@ final: prev:
     src = fetchFromGitHub {
       owner = "catppuccin";
       repo = "nvim";
-      rev = "6bc6e6ab783e041135a95c4b9fc67fcbcaa73e0d";
-      sha256 = "0qcaawyh3aia88i2gmgn41g36idxabasvqvj46a47z0p5fyxz2c2";
+      rev = "8e94e04a72edfe148d1112586cdae77ef997c305";
+      sha256 = "0g6qy8k96dxf61hhm9b2gygqzp8zp1cn39q69lj2akc2rlsrzmv6";
     };
     meta.homepage = "https://github.com/catppuccin/nvim/";
   };
