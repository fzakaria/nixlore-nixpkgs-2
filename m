From: "bandithedoge" <bandithedoge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vimPlugins: update
Date: Wed, 15 Dec 2021 10:30:33 +0000
Message-ID: <150823.patch.2edd8e6c73e7@nixpkgs.nixlore.dev>
In-Reply-To: <150823@nixpkgs.nixlore.dev>
References: <150823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150823/commits/2edd8e6c73e79844714915798772c6f4b7b4a9e4
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix | 76 ++++++++++++++---------------
 1 file changed, 38 insertions(+), 38 deletions(-)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index e30124e1005e..ce46a3099672 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -413,12 +413,12 @@ final: prev:
 
   bufferline-nvim = buildVimPluginFrom2Nix {
     pname = "bufferline.nvim";
-    version = "2021-12-14";
+    version = "2021-12-15";
     src = fetchFromGitHub {
       owner = "akinsho";
       repo = "bufferline.nvim";
-      rev = "e18653ef48f917774d28b125216566f8c46afe0a";
-      sha256 = "1041hxhdsa4iwn61zi26j3mdzg58v9i6z1cqfm5ca6mcaf1ab1k0";
+      rev = "de66766716ab29414c7dd078d16b4773ab53a0bd";
+      sha256 = "0aixlx4yjl1mzj5rgsxxkvkrhivisp28ds5afbi8cizrg5r6l1cx";
     };
     meta.homepage = "https://github.com/akinsho/bufferline.nvim/";
   };
@@ -2928,12 +2928,12 @@ final: prev:
 
   lean-nvim = buildVimPluginFrom2Nix {
     pname = "lean.nvim";
-    version = "2021-12-14";
+    version = "2021-12-15";
     src = fetchFromGitHub {
       owner = "Julian";
       repo = "lean.nvim";
-      rev = "279c3003ff88b3c6fbf07fa90967536a87e2df28";
-      sha256 = "0dfq14jcbbiasr6zzq6jdcll5wx2wkrg6i9qzxrjd981ysyydy35";
+      rev = "b74370552cfeb5da1bc3a2eef527cac33494c21e";
+      sha256 = "0i2warnzyvnjcgl9pcvnadpp53z83rvvxvqlbjgxdk3lrcqqffsl";
     };
     meta.homepage = "https://github.com/Julian/lean.nvim/";
   };
@@ -3072,12 +3072,12 @@ final: prev:
 
   lightspeed-nvim = buildVimPluginFrom2Nix {
     pname = "lightspeed.nvim";
-    version = "2021-12-13";
+    version = "2021-12-15";
     src = fetchFromGitHub {
       owner = "ggandor";
       repo = "lightspeed.nvim";
-      rev = "5255d8c42c6f328504d8164ceb8dee12e9fc8aac";
-      sha256 = "0bwml3n2w3995akjil8mib22qm4rvgq9ng6x487xyrwd6iycmh54";
+      rev = "b28fa0816f961225f4478acb0299e93effcabadc";
+      sha256 = "0g8yrhvy4dzfvvwikv6qyfcld9ds4bpdif6pinihffpkh5kjmccz";
     };
     meta.homepage = "https://github.com/ggandor/lightspeed.nvim/";
   };
@@ -3244,8 +3244,8 @@ final: prev:
     src = fetchFromGitHub {
       owner = "l3mon4d3";
       repo = "luasnip";
-      rev = "89f87121b251c363c34a12d232c1a2c2e41cb532";
-      sha256 = "123hby5mvl5p3g2i6qcx11gvgprlwdpygp5gahlmxw7k2xq36qsi";
+      rev = "09e3bc6da5376aa87a29fde222f321f518e6c120";
+      sha256 = "1rnhdyw87zswk6b799vq90a1ak2iv3crvspghdw40x2ssafb5g0d";
     };
     meta.homepage = "https://github.com/l3mon4d3/luasnip/";
   };
@@ -3360,12 +3360,12 @@ final: prev:
 
   minimap-vim = buildVimPluginFrom2Nix {
     pname = "minimap.vim";
-    version = "2021-12-14";
+    version = "2021-12-15";
     src = fetchFromGitHub {
       owner = "wfxr";
       repo = "minimap.vim";
-      rev = "14ebf0948e8f3fedd7beccf5dcac809a71f8ffb9";
-      sha256 = "04swm7a8kbhlmswdv6pr9m5hsayb4l1wg60biphrls9n0dqj1gdf";
+      rev = "332a598b9f1174d139dc6569229d5f3b489c6843";
+      sha256 = "0rrvk3yga1ijfw34xvvlrxc1raz516ij58npx0lijjb7g54vmqy8";
     };
     meta.homepage = "https://github.com/wfxr/minimap.vim/";
   };
@@ -3760,8 +3760,8 @@ final: prev:
     src = fetchFromGitHub {
       owner = "nvim-neorg";
       repo = "neorg";
-      rev = "62f5c912e7674b15e1365ab211d13aabf52f4047";
-      sha256 = "0xcv7bb70mw47a6ixmcb7d4qjc9w262d7y6r62vpqz9cvcndaid1";
+      rev = "ca8a500e3f3a3ed4b9b125d90f1360a3729af33a";
+      sha256 = "0p3pwazwx26il9qd9dqay5r6jfm850926x9zximr61d5xlbjgvbk";
     };
     meta.homepage = "https://github.com/nvim-neorg/neorg/";
   };
@@ -4056,12 +4056,12 @@ final: prev:
 
   null-ls-nvim = buildVimPluginFrom2Nix {
     pname = "null-ls.nvim";
-    version = "2021-12-14";
+    version = "2021-12-15";
     src = fetchFromGitHub {
       owner = "jose-elias-alvarez";
       repo = "null-ls.nvim";
-      rev = "18179a561f3587a7ea17310cd0bb1dc4be557f04";
-      sha256 = "1wh7igfr5zkvcyn2yprv9ycmzzs193y0023br1sjd4hdbp3wzw01";
+      rev = "10a1c36e894a6793e92731d9e8bb3e6baad14e27";
+      sha256 = "0ndadzj8ws8nnf7hj0csy1axkwx11q1k98nnmq8fm5n1rsbbhkh9";
     };
     meta.homepage = "https://github.com/jose-elias-alvarez/null-ls.nvim/";
   };
@@ -4320,12 +4320,12 @@ final: prev:
 
   nvim-hlslens = buildVimPluginFrom2Nix {
     pname = "nvim-hlslens";
-    version = "2021-12-12";
+    version = "2021-12-15";
     src = fetchFromGitHub {
       owner = "kevinhwang91";
       repo = "nvim-hlslens";
-      rev = "749b6706a889d0b5a14adc6ce6ec772ebdee3316";
-      sha256 = "1dfhbdh2nrbv47kcpp2wxabwz1rycbwk792qpmj9si9lszmh3mz5";
+      rev = "8119b7b846a21e87b2d6c2168f57d79540b2d304";
+      sha256 = "0mjakd4d4w680qn82s59352w275k40nimxs2g2x0b0gzqlk3wlwg";
     };
     meta.homepage = "https://github.com/kevinhwang91/nvim-hlslens/";
   };
@@ -4404,12 +4404,12 @@ final: prev:
 
   nvim-lspconfig = buildVimPluginFrom2Nix {
     pname = "nvim-lspconfig";
-    version = "2021-12-14";
+    version = "2021-12-15";
     src = fetchFromGitHub {
       owner = "neovim";
       repo = "nvim-lspconfig";
-      rev = "dd15974986619b1f3143a9e666e36f41763ccdb4";
-      sha256 = "0fm89s27gmd8v6k2qc672impyhs3pjyjijmw4li127czrw9w64k4";
+      rev = "193a799861960c2505dceea4077da589ee954380";
+      sha256 = "0f7952apghx2mbwxqchvr11yp85sa9l9rqsjv991k0d346ja2p6a";
     };
     meta.homepage = "https://github.com/neovim/nvim-lspconfig/";
   };
@@ -4548,12 +4548,12 @@ final: prev:
 
   nvim-treesitter = buildVimPluginFrom2Nix {
     pname = "nvim-treesitter";
-    version = "2021-12-14";
+    version = "2021-12-15";
     src = fetchFromGitHub {
       owner = "nvim-treesitter";
       repo = "nvim-treesitter";
-      rev = "be741e256895c5ead5254b85366a136382c64ba8";
-      sha256 = "1racn4b0pc5bk5960ywy7p3kd8hcja3sn86kwsbqa6jvxrly4zn6";
+      rev = "d3833c037042c7ac31f54d297578653257772a6d";
+      sha256 = "0xr755lr0lnjx96fn7x4xb20av72fjpd3wgz1zyxi785yj9bbxcc";
     };
     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter/";
   };
@@ -4920,12 +4920,12 @@ final: prev:
 
   plenary-nvim = buildVimPluginFrom2Nix {
     pname = "plenary.nvim";
-    version = "2021-12-14";
+    version = "2021-12-15";
     src = fetchFromGitHub {
       owner = "nvim-lua";
       repo = "plenary.nvim";
-      rev = "d90956ba6b7cce0b30350cf365e57c915004a31e";
-      sha256 = "1ccc3mrx07y0423ky7cf33fpc3sw73py17q2mmmbi24hrv0rajz3";
+      rev = "a672e11c816d4a91ef01253ba1a2567d20e08e55";
+      sha256 = "1kqzspclkx7mpcpm2xb0fvzhv02wj7vms7xh9fjh64hvg2r2q21v";
     };
     meta.homepage = "https://github.com/nvim-lua/plenary.nvim/";
   };
@@ -5860,12 +5860,12 @@ final: prev:
 
   tabline-nvim = buildVimPluginFrom2Nix {
     pname = "tabline.nvim";
-    version = "2021-11-10";
+    version = "2021-12-15";
     src = fetchFromGitHub {
       owner = "kdheepak";
       repo = "tabline.nvim";
-      rev = "3bac71db4e99b5af9a5fbfd1d134031aea4f01ab";
-      sha256 = "1fzmcfvp7bxskmb18885pmnyyfcir7z20zgz7ffw98rq97rdf02r";
+      rev = "08022d401cb158ff949c3e00ce46c7a9d7d11357";
+      sha256 = "0c9hqi5a6xbbb4xk8smaw019g484wkigswm05ayfnk7xb0bg7drl";
     };
     meta.homepage = "https://github.com/kdheepak/tabline.nvim/";
   };
@@ -7260,7 +7260,7 @@ final: prev:
       owner = "flazz";
       repo = "vim-colorschemes";
       rev = "fd8f122cef604330c96a6a6e434682dbdfb878c9";
-      sha256 = "1cg8q7w0vgl73aw1b9zz0zh5vw5d2pm8pm54fhfzva4azg56f416";
+      sha256 = "0kpsf6j20fgblc8vhqn7ymr52v2d1h52vc7rbxmxfwdm80nvv3g5";
     };
     meta.homepage = "https://github.com/flazz/vim-colorschemes/";
   };
@@ -10319,12 +10319,12 @@ final: prev:
 
   vim-test = buildVimPluginFrom2Nix {
     pname = "vim-test";
-    version = "2021-12-14";
+    version = "2021-12-15";
     src = fetchFromGitHub {
       owner = "vim-test";
       repo = "vim-test";
-      rev = "9895268249f88ef67d10a20cc1a020a40096a1d9";
-      sha256 = "1q0544vlp55l4cpb7f6ifmf3f8vw8zd0ra2ly21q562rxdd3l1zw";
+      rev = "8baf452190d9fa851577cdf6df7c6489bd621827";
+      sha256 = "0gxk2644n33j26wlnacj22ilhhlxkcid2vici9qkbx8wi8wgrlbv";
     };
     meta.homepage = "https://github.com/vim-test/vim-test/";
   };
