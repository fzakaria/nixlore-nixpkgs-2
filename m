From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vimPlugins.surround-nvim: remove
Date: Tue, 22 Feb 2022 13:44:52 +0000
Message-ID: <161371.patch.456280dbbde4@nixpkgs.nixlore.dev>
In-Reply-To: <161371@nixpkgs.nixlore.dev>
References: <161371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161371/commits/456280dbbde4528845e0e28bcc8391f112c9b37a
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix    | 12 ------------
 pkgs/misc/vim-plugins/vim-plugin-names |  1 -
 2 files changed, 13 deletions(-)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 395fb6711d4d..4774f0616dcf 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -6241,18 +6241,6 @@ final: prev:
     meta.homepage = "https://github.com/ervandew/supertab/";
   };
 
-  surround-nvim = buildVimPluginFrom2Nix {
-    pname = "surround.nvim";
-    version = "2022-02-01";
-    src = fetchFromGitHub {
-      owner = "blackCauldron7";
-      repo = "surround.nvim";
-      rev = "549045828bbd9de0746b411a762fa8c382fb10ff";
-      sha256 = "0dw10lk7vd2axdd8kf532x9q5hrj6b8qcazni456qy2vrbipyx2x";
-    };
-    meta.homepage = "https://github.com/blackCauldron7/surround.nvim/";
-  };
-
   sved = buildVimPluginFrom2Nix {
     pname = "sved";
     version = "2021-10-22";
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 098530dcf31f..439846b93ae9 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -52,7 +52,6 @@ benizi/vim-automkdir
 bhurlow/vim-parinfer
 bitc/vim-hdevtools
 bkad/camelcasemotion
-blackCauldron7/surround.nvim
 bling/vim-bufferline
 blueballs-theme/blueballs-neovim
 blueyed/vim-diminactive
