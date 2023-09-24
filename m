From: =?utf-8?q?Corn=C3=A9_Dorrestijn?= <contact@corne.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] vimPlugins: update
Date: Sun, 24 Sep 2023 19:30:25 +0000
Message-ID: <257125.patch.34d4e60e5877@nixpkgs.nixlore.dev>
In-Reply-To: <257125@nixpkgs.nixlore.dev>
References: <257125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257125/commits/34d4e60e587707ed460b020997250f38c9d71e06
X-GitHub-Login: cornedor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix         | 130 ++++++++----------
 1 file changed, 59 insertions(+), 71 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 49ef85c27f03..829501717cdf 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -185,12 +185,12 @@ final: prev:
 
   LeaderF = buildVimPlugin {
     pname = "LeaderF";
-    version = "2023-09-20";
+    version = "2023-09-25";
     src = fetchFromGitHub {
       owner = "Yggdroot";
       repo = "LeaderF";
-      rev = "191acc11311aacac2a0c5bef15f3326ac3381c8c";
-      sha256 = "159c3q2rcbb382f523awl58vmjyzwdzl0pkv81cbg5ym9w4k5i7l";
+      rev = "a77f45791edeaa82fa75c5959ca73a59d7549549";
+      sha256 = "1pw6jk6qlgba87gcdr7iawmbyfa48qy5zf63ghrrddfh1850gxsj";
     };
     meta.homepage = "https://github.com/Yggdroot/LeaderF/";
   };
@@ -2431,12 +2431,12 @@ final: prev:
 
   crates-nvim = buildVimPlugin {
     pname = "crates.nvim";
-    version = "2023-09-11";
+    version = "2023-09-24";
     src = fetchFromGitHub {
       owner = "saecki";
       repo = "crates.nvim";
-      rev = "db629b5cfb2aa8de9e44efb795657297ee95ca91";
-      sha256 = "00ndgfa070044sqjg41lxv26vvjahfa6b1ysydyccln9wa27n6nc";
+      rev = "04a06cee3fb9c584de4f5481eb4080bd6c759336";
+      sha256 = "0lmf0anca9aqgx432sl56lvy4s0avbmlw4srfa906jn3jlk1h73l";
     };
     meta.homepage = "https://github.com/saecki/crates.nvim/";
   };
@@ -3033,12 +3033,12 @@ final: prev:
 
   dropbar-nvim = buildVimPlugin {
     pname = "dropbar.nvim";
-    version = "2023-09-22";
+    version = "2023-09-25";
     src = fetchFromGitHub {
       owner = "Bekaboo";
       repo = "dropbar.nvim";
-      rev = "54813b42387535413c5b9f8bd175810559e81d32";
-      sha256 = "03szb8w9d7d459bkj73mzi2lqxbdknb4gszgp6a3jlm6ndfg4rxp";
+      rev = "8da155550dbd4d2da6740a4a8d6bddb75d6964dd";
+      sha256 = "0jc5skhfgah3svw8glvw0xlajvbiphyppimrcf6ssx4aqcpvhc1a";
     };
     meta.homepage = "https://github.com/Bekaboo/dropbar.nvim/";
   };
@@ -3396,12 +3396,12 @@ final: prev:
 
   flatten-nvim = buildVimPlugin {
     pname = "flatten.nvim";
-    version = "2023-09-22";
+    version = "2023-09-24";
     src = fetchFromGitHub {
       owner = "willothy";
       repo = "flatten.nvim";
-      rev = "fcedccd983bdc8b3c01c44ce4b2d73e512f1a36e";
-      sha256 = "07w87zpg1fc90ks0yl6fvv9yc2rqhmzgyq6yskba5hj9lcysha35";
+      rev = "67c70f0be3bc536850e1c224a39aef075d23344f";
+      sha256 = "09dsal7a95z62f7nw8rjllm102z1112rfxbkj6fxvbw0y5gxmplk";
     };
     meta.homepage = "https://github.com/willothy/flatten.nvim/";
   };
@@ -3624,12 +3624,12 @@ final: prev:
 
   fzf-lua = buildVimPlugin {
     pname = "fzf-lua";
-    version = "2023-09-17";
+    version = "2023-09-25";
     src = fetchFromGitHub {
       owner = "ibhagwan";
       repo = "fzf-lua";
-      rev = "335f908b912504015fefeeccacb4c325029d2bfc";
-      sha256 = "0lhsyv0ajcfshvhkbrbi3qyq0chrd691aj991r57y3gz0iaq8s5h";
+      rev = "ed3c8dea946017eca9835a7150ec85acfc22bb7a";
+      sha256 = "1l1jxk0jg66xlchh51gql8x53gfi5cb6ddj3g2qd8syzm857rjxf";
     };
     meta.homepage = "https://github.com/ibhagwan/fzf-lua/";
   };
@@ -4342,12 +4342,12 @@ final: prev:
 
   image-nvim = buildVimPlugin {
     pname = "image.nvim";
-    version = "2023-09-22";
+    version = "2023-09-24";
     src = fetchFromGitHub {
       owner = "3rd";
       repo = "image.nvim";
-      rev = "b6057c5022a08e3ed37b6d8c26be63661d1cc482";
-      sha256 = "0q84avhykfy9710xir8h54mdgklw47jbf7vlgx3nxwl6dvbhxbgb";
+      rev = "961e5a68998dd76bf5e25ae2d96fcf3bb1ee22ae";
+      sha256 = "0k1gj83w3lqx9dass0mff1yhzn9p0ln96sz0cds14kkgyzfq6dw4";
     };
     meta.homepage = "https://github.com/3rd/image.nvim/";
   };
@@ -5254,12 +5254,12 @@ final: prev:
 
   lspsaga-nvim = buildVimPlugin {
     pname = "lspsaga.nvim";
-    version = "2023-09-21";
+    version = "2023-09-25";
     src = fetchFromGitHub {
       owner = "nvimdev";
       repo = "lspsaga.nvim";
-      rev = "14f0c87db4c52d0b9e92d8c1a1fece10a00f6f91";
-      sha256 = "0f41n776narvsxziklspzpz5dbnfgc02791fv19xiwvy5r1gw223";
+      rev = "5fa17a8e9f0f1921b81bbdd49c330b2afea3aeca";
+      sha256 = "1pqhvnlm3har5grc54snsbm05a9adad09nhm646pbflwxpqbm7rs";
     };
     meta.homepage = "https://github.com/nvimdev/lspsaga.nvim/";
   };
@@ -5302,12 +5302,12 @@ final: prev:
 
   luasnip = buildVimPlugin {
     pname = "luasnip";
-    version = "2023-09-24";
+    version = "2023-09-25";
     src = fetchFromGitHub {
       owner = "l3mon4d3";
       repo = "luasnip";
-      rev = "1fd22fa96c11573248f9fdd09f25e724c7bb3dd4";
-      sha256 = "1mbimx3c7krjxvpsbg3df6r7wxx1irai9jr65xyj4chv6wxhjxrd";
+      rev = "480b032f6708573334f4437d3f83307d143f1a72";
+      sha256 = "0jb4aaspl3xcqafqych973qrgnnp5bqhvinf03id8494da8zf9z7";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/l3mon4d3/luasnip/";
@@ -5531,12 +5531,12 @@ final: prev:
 
   mini-nvim = buildVimPlugin {
     pname = "mini.nvim";
-    version = "2023-09-24";
+    version = "2023-09-25";
     src = fetchFromGitHub {
       owner = "echasnovski";
       repo = "mini.nvim";
-      rev = "59471709c32645b5017d8ab7a868582444b50e38";
-      sha256 = "08hww4bk12ihfcav6g1zy384jz617k47bqlyna83y80irfqw1aqw";
+      rev = "ec8cb73100c1efde00def81b56a5c907fbf508de";
+      sha256 = "1pdqblhz3ann5j7zqr2c8y10clqy1k6ylq8mb2fvzmvg28dajvwx";
     };
     meta.homepage = "https://github.com/echasnovski/mini.nvim/";
   };
@@ -5915,12 +5915,12 @@ final: prev:
 
   neo-tree-nvim = buildVimPlugin {
     pname = "neo-tree.nvim";
-    version = "2023-09-24";
+    version = "2023-09-25";
     src = fetchFromGitHub {
       owner = "nvim-neo-tree";
       repo = "neo-tree.nvim";
-      rev = "f71df9f17e16504492e368011f6d78c7268b836b";
-      sha256 = "0p3yhhn25p0m0mfh2002gnk4gn8axjn5fdy2274r5q7s2zkam1sp";
+      rev = "a73b92c504ebfbbc3be522209ac60949942057c6";
+      sha256 = "1amxljg4c1vhddmrxjw00dm685vd4zsj2r3gf0yk14nl8y7yj3b6";
     };
     meta.homepage = "https://github.com/nvim-neo-tree/neo-tree.nvim/";
   };
@@ -5939,12 +5939,12 @@ final: prev:
 
   neoconf-nvim = buildVimPlugin {
     pname = "neoconf.nvim";
-    version = "2023-09-23";
+    version = "2023-09-25";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "neoconf.nvim";
-      rev = "360805250fe45391d30b96b6640d03e2c35597ee";
-      sha256 = "05fn8s9mifan01gxdqvxq8w1r883bd55b5s8l8jl9cid47nnq0ha";
+      rev = "30568339f16df66fc26ac8c8a661047259683912";
+      sha256 = "0wz57jgayrcvmmmilzdvw6iavrcrpax6ijmayfp5cvqs85asjc8s";
     };
     meta.homepage = "https://github.com/folke/neoconf.nvim/";
   };
@@ -5963,12 +5963,12 @@ final: prev:
 
   neodev-nvim = buildVimPlugin {
     pname = "neodev.nvim";
-    version = "2023-09-24";
+    version = "2023-09-25";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "neodev.nvim";
-      rev = "ddf29935af5a510307850919d6772ea6a4e2c008";
-      sha256 = "1nd2fpdrzgxcqky8pj5clcg06klb1hym4b4cvncs380fzrcp6lhc";
+      rev = "a0c787d1a190e0111975ce6fb60c71973c159e87";
+      sha256 = "1mds05glim5s9rmya4yh052gyw9dbmlhqyl7jhbdscdyij7c9s1p";
     };
     meta.homepage = "https://github.com/folke/neodev.nvim/";
   };
@@ -6564,12 +6564,12 @@ final: prev:
 
   noice-nvim = buildVimPlugin {
     pname = "noice.nvim";
-    version = "2023-08-30";
+    version = "2023-09-25";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "noice.nvim";
-      rev = "74c2902146b080035beb19944baf6f014a954720";
-      sha256 = "10sjrxvnhrx1bi77lcdn5qz9kww4qcanajqzp2v8d3jlm5p2cc2c";
+      rev = "396f9146529130904e07c45e90ecdbfa607534f3";
+      sha256 = "0n7z491mg9wlr9vhpzanly9ywykbjavv04qk1f5msj5i5r613jh9";
     };
     meta.homepage = "https://github.com/folke/noice.nvim/";
   };
@@ -7547,12 +7547,12 @@ final: prev:
 
   nvim-treesitter = buildVimPlugin {
     pname = "nvim-treesitter";
-    version = "2023-09-24";
+    version = "2023-09-25";
     src = fetchFromGitHub {
       owner = "nvim-treesitter";
       repo = "nvim-treesitter";
-      rev = "0960322686bfa38afd4f1e0b9660473cf77e24b6";
-      sha256 = "0gzj6k34h0847sf382dfc0q2cjs7qd2v2192rniijiy4hy1scv6m";
+      rev = "73fbc807ebfbb8b0729f984b279ad4a863293a08";
+      sha256 = "1dv9cwq7rhikyqfmfir722hxq0wif7sfadzvhw1ls90ipkh9rqqb";
     };
     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter/";
   };
@@ -7706,8 +7706,8 @@ final: prev:
     src = fetchFromGitHub {
       owner = "nvim-tree";
       repo = "nvim-web-devicons";
-      rev = "480a756df82a0c231622c9bf2173bb6634713716";
-      sha256 = "05b1gflnk4252x8m5w9v3dmahg3sncdx3z1lhgw0z7425ascxnyw";
+      rev = "45d0237c427baba8cd05e0ab26d30e2ee58c2c82";
+      sha256 = "0cbp2xv6gnjd1plc8psj0qgwxfrfqw7qg8jn1cgr1la563jjlnlk";
     };
     meta.homepage = "https://github.com/nvim-tree/nvim-web-devicons/";
   };
@@ -8474,11 +8474,11 @@ final: prev:
 
   rainbow-delimiters-nvim = buildVimPlugin {
     pname = "rainbow-delimiters.nvim";
-    version = "2023-09-20";
+    version = "2023-09-25";
     src = fetchgit {
       url = "https://gitlab.com/HiPhish/rainbow-delimiters.nvim";
-      rev = "e9843e7ae870ec9a72b6816836dfcff8570f3381";
-      sha256 = "0cdhwznyjw7ldqn88qfw85v3p36vv5j49ii617cqr0rl8hfkb4q1";
+      rev = "22d1f5ef10a8b49ba20a4bbf15fec36d4c750e5c";
+      sha256 = "0nl5ghvqgrzai4xxmllzh65w5kcq441jyn9jp7g3lkln92cpdx14";
     };
     meta.homepage = "https://gitlab.com/HiPhish/rainbow-delimiters.nvim";
   };
@@ -10161,12 +10161,12 @@ final: prev:
 
   tokyonight-nvim = buildVimPlugin {
     pname = "tokyonight.nvim";
-    version = "2023-08-29";
+    version = "2023-09-25";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "tokyonight.nvim";
-      rev = "9a01eada39558dc3243278e6805d90e8dff45dc0";
-      sha256 = "1rd7d16gqy9g2dixnsk186lqc17a4d1h5c2409s0xi7wzj7czw68";
+      rev = "8e670218651eaf02bf61c68ecdfdaa572bc14b47";
+      sha256 = "0mgn4gxgxxxpsfm2466rbqwnw8fq65wp84nb9zs8wcgy5va0yqsy";
     };
     meta.homepage = "https://github.com/folke/tokyonight.nvim/";
   };
@@ -10281,12 +10281,12 @@ final: prev:
 
   twilight-nvim = buildVimPlugin {
     pname = "twilight.nvim";
-    version = "2023-05-22";
+    version = "2023-09-25";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "twilight.nvim";
-      rev = "a4843e6e67092a1e6fa9666f02bf0ab59174c1df";
-      sha256 = "1d9c77kq55nyl5jlma4m1qg69hldm6zm75d0sjzc3ifq6f82ai0g";
+      rev = "8b7b50c0cb2dc781b2f4262a5ddd57571556d1e4";
+      sha256 = "0j3vvj1hdsxj36pi4fnfcnj34hk26igicnvzk6xch4rwjlakqlaq";
     };
     meta.homepage = "https://github.com/folke/twilight.nvim/";
   };
@@ -12851,12 +12851,12 @@ final: prev:
 
   vim-latex-live-preview = buildVimPlugin {
     pname = "vim-latex-live-preview";
-    version = "2023-04-01";
+    version = "2023-09-25";
     src = fetchFromGitHub {
       owner = "xuhdev";
       repo = "vim-latex-live-preview";
-      rev = "e1a6a31b123bf6b15635cac6d391afcb2670187a";
-      sha256 = "163zvzchxmpff2slj769bqagfblq6n7h3gyxn557dfl7hj5bfs2y";
+      rev = "e1906cd4930a58ebaa5eb446436df23522eafb51";
+      sha256 = "1adfyk96prwbf8dmznnfqvz27jxq0fpjygdhbrcc8b2i93i2dia2";
     };
     meta.homepage = "https://github.com/xuhdev/vim-latex-live-preview/";
   };
@@ -13858,18 +13858,6 @@ final: prev:
     meta.homepage = "https://github.com/sheerun/vim-polyglot/";
   };
 
-  vim-pony = buildVimPlugin {
-    pname = "vim-pony";
-    version = "2019-07-07";
-    src = fetchFromGitHub {
-      owner = "wsdjeg";
-      repo = "vim-pony";
-      rev = "3b1df61c504daa8d9e0c66c08f045286104682ed";
-      sha256 = "0n5zqvb1vpbjgqikq6jmpr0p9qy1swsj8vj4rks6g8namlp9jlg9";
-    };
-    meta.homepage = "https://github.com/wsdjeg/vim-pony/";
-  };
-
   vim-poweryank = buildVimPlugin {
     pname = "vim-poweryank";
     version = "2017-08-13";
@@ -15674,12 +15662,12 @@ final: prev:
 
   wiki-vim = buildVimPlugin {
     pname = "wiki.vim";
-    version = "2023-09-18";
+    version = "2023-09-25";
     src = fetchFromGitHub {
       owner = "lervag";
       repo = "wiki.vim";
-      rev = "21d642dae134748257c7202f4c3fa5f61e607efd";
-      sha256 = "0hsffys510q59js11fgn3zlprds5ank06kx4l34639zj3925zr8q";
+      rev = "65b67f3669a0db078dab2750d3c51c680ee14df1";
+      sha256 = "1j6bkk2gqmdaszs6q97yxjqnp3akl1wrlbvs6r31pz0faaswaqb8";
     };
     meta.homepage = "https://github.com/lervag/wiki.vim/";
   };
