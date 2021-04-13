From: "Keith Bauson" <kwbauson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remove coc-explorer from generated.nix
Date: Tue, 13 Apr 2021 14:05:20 +0000
Message-ID: <119336.patch.29ceebbedc01@nixpkgs.nixlore.dev>
In-Reply-To: <119336@nixpkgs.nixlore.dev>
References: <119336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119336/commits/29ceebbedc01035a219c533e71e4e5fd5985c8a0
X-GitHub-Login: kwbauson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 7f4cf8646d58..dfed2004abde 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -483,18 +483,6 @@ let
     meta.homepage = "https://github.com/neoclide/coc-denite/";
   };
 
-  coc-explorer = buildVimPluginFrom2Nix {
-    pname = "coc-explorer";
-    version = "2021-04-12";
-    src = fetchFromGitHub {
-      owner = "weirongxu";
-      repo = "coc-explorer";
-      rev = "252b48bdd55e494fae8dce07526c0efa33ad069d";
-      sha256 = "1f6pxszy7gvlz2sh9477gbxhkvjrl0ni3l8n2d6109k7lww40a3n";
-    };
-    meta.homepage = "https://github.com/weirongxu/coc-explorer/";
-  };
-
   coc-fzf = buildVimPluginFrom2Nix {
     pname = "coc-fzf";
     version = "2021-03-21";
