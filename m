From: "Jonathan Wilkins" <jonathan@wilkins.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.barbar-nvim: upgrade to fix issue
Date: Fri, 14 May 2021 19:23:39 +0000
Message-ID: <123022.patch.dff11cf0c923@nixpkgs.nixlore.dev>
In-Reply-To: <123022@nixpkgs.nixlore.dev>
References: <123022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123022/commits/dff11cf0c923ee46b7bbb5057392d4943ab95be2
X-GitHub-Login: evalexpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing build in https://hydra.nixos.org/build/142933317/nixlog/1
was fixed in https://github.com/romgrk/barbar.nvim/commit/439abe601107b6e346be2c90ad54bb876d907156
---
 pkgs/misc/vim-plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index e2ec999e3cea..3130a8dc0b36 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -269,12 +269,12 @@ let
 
   barbar-nvim = buildVimPluginFrom2Nix {
     pname = "barbar-nvim";
-    version = "2021-05-11";
+    version = "2021-05-13";
     src = fetchFromGitHub {
       owner = "romgrk";
       repo = "barbar.nvim";
-      rev = "78ab34de8c77e2e230502945bd4d156af5d54ab8";
-      sha256 = "0smbf73i0ingvagxyjk6lb6g2axr6mgqk74c8w27504bnvay7y0w";
+      rev = "fa07efc01700896f1b52d11a237e16aacebac443";
+      sha256 = "sha256-JTnk0KKlL5Zmo042oNhQmoHABfjQJgx6jSGsCt7zIPQ=";
     };
     meta.homepage = "https://github.com/romgrk/barbar.nvim/";
   };
