From: "softsun2" <peyton.okubo13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/32] vimPlugins: update
Date: Sun, 04 Sep 2022 21:43:10 +0000
Message-ID: <189775.patch.ac6f00425f60@nixpkgs.nixlore.dev>
In-Reply-To: <189775@nixpkgs.nixlore.dev>
References: <189775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189775/commits/ac6f00425f60da6713c79dfe59e33d079a7d9d0c
X-GitHub-Login: Softsun2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix         | 76 +++++++++++--------
 1 file changed, 44 insertions(+), 32 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 85a3d4ecb90b..1861c26110c9 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -1338,12 +1338,12 @@ final: prev:
 
   coc-lua = buildVimPluginFrom2Nix {
     pname = "coc-lua";
-    version = "2022-08-13";
+    version = "2022-09-07";
     src = fetchFromGitHub {
       owner = "josa42";
       repo = "coc-lua";
-      rev = "183214d6c56f45a5d74a4d8b6387404e9634f113";
-      sha256 = "0970yda1ilqfwz38yg2r40h1rbjnda67sjlbn131566dybpdl648";
+      rev = "d5cae4cdff02f5e839ac7ec051bc477b5eb299cb";
+      sha256 = "0dx9x8bv65d4pgm2p3fggh167g3d7hjfic1ykpfxyqvrabrkppn2";
     };
     meta.homepage = "https://github.com/josa42/coc-lua/";
   };
@@ -1650,12 +1650,12 @@ final: prev:
 
   coq_nvim = buildVimPluginFrom2Nix {
     pname = "coq_nvim";
-    version = "2022-09-06";
+    version = "2022-09-07";
     src = fetchFromGitHub {
       owner = "ms-jpq";
       repo = "coq_nvim";
-      rev = "9292ba47236f8dd72292fa1c1e4c077c67452e7e";
-      sha256 = "0krnjn9sx5zr57rnv73cyggafwwrvyq176kv06dbcyfbnydhf1xj";
+      rev = "508e0abc7ded084ec107391f00f0d3fa95d3ffc5";
+      sha256 = "1mp9z3pwljr7z2c6cdisn87z3m789abzq9acyaff18csiigygvs6";
     };
     meta.homepage = "https://github.com/ms-jpq/coq_nvim/";
   };
@@ -3516,12 +3516,12 @@ final: prev:
 
   lightline-bufferline = buildVimPluginFrom2Nix {
     pname = "lightline-bufferline";
-    version = "2022-08-16";
+    version = "2022-09-06";
     src = fetchFromGitHub {
       owner = "mengelbrecht";
       repo = "lightline-bufferline";
-      rev = "f838276ce0a29518b8c7fdecf6d6e61c53eb73ef";
-      sha256 = "0d346kbdyziawzhdxszwlvmii4s1cbcxphihrwwjrnma37xz2byg";
+      rev = "8b6e29e65e9711b75df289879186ff3888feed00";
+      sha256 = "0lmrqv20qxiiipljkybpv3m1jsskddks6h92i6hrfldvpn1a8vx3";
     };
     meta.homepage = "https://github.com/mengelbrecht/lightline-bufferline/";
   };
@@ -3767,12 +3767,12 @@ final: prev:
 
   lua-dev-nvim = buildVimPluginFrom2Nix {
     pname = "lua-dev.nvim";
-    version = "2022-09-05";
+    version = "2022-09-07";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "lua-dev.nvim";
-      rev = "b24f22588eab04d604be7816cf5dfe09f96e7245";
-      sha256 = "1wp5wvbh5a9lsrr7b5n9sgz2wh7y0hsa9kvah8jbrpkhj97cb2a9";
+      rev = "9381ad0805260dbeb5ff6a6d4d9eb9b664d3ec76";
+      sha256 = "02gmdbkllidzh3k8q3izp535n7rs74rbdi9j11nkp4hk91w19qsk";
     };
     meta.homepage = "https://github.com/folke/lua-dev.nvim/";
   };
@@ -4624,8 +4624,8 @@ final: prev:
     src = fetchFromGitHub {
       owner = "jose-elias-alvarez";
       repo = "null-ls.nvim";
-      rev = "1e59a77cf9db24a713d85525f4b55e3a6b5d115f";
-      sha256 = "146jqs5ngv17qjgq2cqvj4kbanr92kpm3nfpgyccn3ni12xx059f";
+      rev = "1569ad4817492e0daefa4e1bcf55f8280cdc82db";
+      sha256 = "0mavxj5p80aywvxy03rm6b4cnzagn9dn555axwp3qyxqgli9s01d";
     };
     meta.homepage = "https://github.com/jose-elias-alvarez/null-ls.nvim/";
   };
@@ -4824,12 +4824,12 @@ final: prev:
 
   nvim-dap-ui = buildVimPluginFrom2Nix {
     pname = "nvim-dap-ui";
-    version = "2022-09-04";
+    version = "2022-09-06";
     src = fetchFromGitHub {
       owner = "rcarriga";
       repo = "nvim-dap-ui";
-      rev = "01ddba4b12d8e29d8909aa6b0237c48f062d22cb";
-      sha256 = "01ywbyg713cj25xr0yp2jlvm07f436n96gyyn16pl05184yj51x4";
+      rev = "ce8894c586e904ce0d00fcae1a7124132810a206";
+      sha256 = "154l60q9p65cxwjx8wmp55waa39f86pn5cbqxm5cnjxjpwgh0gv9";
     };
     meta.homepage = "https://github.com/rcarriga/nvim-dap-ui/";
   };
@@ -5080,8 +5080,8 @@ final: prev:
     src = fetchFromGitHub {
       owner = "rcarriga";
       repo = "nvim-notify";
-      rev = "dd007d2d0326c9a76e0aee8cb9e95c22e274be66";
-      sha256 = "1k6jqld4y6phnh0zxs219rdw6zw6krvzl09d0w499vk3v6whzaq9";
+      rev = "7076ce8e8f042e193668b7ac67f776858df5206b";
+      sha256 = "0403zcnwlarh3ixdznmiw9w236cdlf5ycna5606s1rxpqa29604n";
     };
     meta.homepage = "https://github.com/rcarriga/nvim-notify/";
   };
@@ -5100,12 +5100,12 @@ final: prev:
 
   nvim-scrollview = buildVimPluginFrom2Nix {
     pname = "nvim-scrollview";
-    version = "2022-09-06";
+    version = "2022-09-07";
     src = fetchFromGitHub {
       owner = "dstein64";
       repo = "nvim-scrollview";
-      rev = "7847c4b3ff0912457d0c794aef86529afbc8654e";
-      sha256 = "1hdymggdjdb3np2mr1j54hv6w5ys9971pdq655l6a6cd16mn20bp";
+      rev = "7fbcc602627d30122560f4eaecf6851a3ecb173a";
+      sha256 = "1pnbyqg50d20wqvj6y9b105q1gky2qkv0qw5c9jwy9l7lbsd7qsb";
     };
     meta.homepage = "https://github.com/dstein64/nvim-scrollview/";
   };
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
@@ -11993,8 +12005,8 @@ final: prev:
     src = fetchFromGitHub {
       owner = "folke";
       repo = "which-key.nvim";
-      rev = "5eed13d4ee17ae7b6cabff25a1366054fab79eba";
-      sha256 = "1qhx9fpwixnim6jq44cwqhyw691w295mc0m6zrafxngli9mxb6j5";
+      rev = "439637d6a75fe27e369190df7910ed2a454109f6";
+      sha256 = "1xhcwnsk4s6ay00w8vicdjh93nrjd0n4sd46m0j6ihwvyc9gfz24";
     };
     meta.homepage = "https://github.com/folke/which-key.nvim/";
   };
@@ -12210,20 +12222,20 @@ final: prev:
     src = fetchFromGitHub {
       owner = "catppuccin";
       repo = "nvim";
-      rev = "8e94e04a72edfe148d1112586cdae77ef997c305";
-      sha256 = "0g6qy8k96dxf61hhm9b2gygqzp8zp1cn39q69lj2akc2rlsrzmv6";
+      rev = "e531881a0a75dfb51ccb777c7fd851976c9ecf97";
+      sha256 = "0pzv2szfdxfsvxbzrkjx6rzs8vxg96dvsasn27jj2sppwz6x0vm2";
     };
     meta.homepage = "https://github.com/catppuccin/nvim/";
   };
 
   chad = buildVimPluginFrom2Nix {
     pname = "chad";
-    version = "2022-09-06";
+    version = "2022-09-07";
     src = fetchFromGitHub {
       owner = "ms-jpq";
       repo = "chadtree";
-      rev = "f3c2861afaa024d013faf51751e8a691fccf1ccd";
-      sha256 = "138glmja4nz4m5sjascqw860408a1ln4cqiwn0znj64352h1kclq";
+      rev = "fddc91251031e288dd4a2b252c9a54903fdf54a1";
+      sha256 = "0xgrj1fvbw18xrbiqfpadpifx6i0m5rqwdw4810ql4f33nxffdwj";
     };
     meta.homepage = "https://github.com/ms-jpq/chadtree/";
   };
@@ -12290,12 +12302,12 @@ final: prev:
 
   rose-pine = buildVimPluginFrom2Nix {
     pname = "rose-pine";
-    version = "2022-08-14";
+    version = "2022-09-06";
     src = fetchFromGitHub {
       owner = "rose-pine";
       repo = "neovim";
-      rev = "0f3ea8162459da82440c22ce0c9b0562e53f6a10";
-      sha256 = "0rv0f9c38h4lz1h3dq44v08qm8awknfxclrwb0k664xbsk1d9w97";
+      rev = "f739adcaf81ee8cba04b67d287b231c70416b779";
+      sha256 = "0hdnlriy3rsv628jfxy59a19dav75wigmyk7dmsb95861fysr2wa";
     };
     meta.homepage = "https://github.com/rose-pine/neovim/";
   };
