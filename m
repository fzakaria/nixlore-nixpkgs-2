From: "softsun2" <peyton.okubo13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/32] removed duplicate oldbook
Date: Sun, 04 Sep 2022 21:43:13 +0000
Message-ID: <189775.patch.8473a957ee94@nixpkgs.nixlore.dev>
In-Reply-To: <189775@nixpkgs.nixlore.dev>
References: <189775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189775/commits/8473a957ee947ab39b86f5d39bffc24797bd15e3
X-GitHub-Login: Softsun2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 2de9d8aa457c..1df0de9fc534 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -5362,18 +5362,6 @@ final: prev:
     meta.homepage = "https://github.com/karoliskoncevicius/oldbook-vim/";
   };
 
-  oldbook-vim = buildVimPluginFrom2Nix {
-    pname = "oldbook-vim";
-    version = "2020-09-18";
-    src = fetchFromGitHub {
-      owner = "karoliskoncevicius";
-      repo = "oldbook-vim";
-      rev = "c101733193d8c4cc250d892a69d322b524d6d56f";
-      sha256 = "1jrnl2947kv7gxw6jhybjglxav3w9173lp3421jv59xmi5bw0a9x";
-    };
-    meta.homepage = "https://github.com/karoliskoncevicius/oldbook-vim/";
-  };
-
   one-nvim = buildVimPluginFrom2Nix {
     pname = "one-nvim";
     version = "2021-06-10";
