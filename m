From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.vim-monokai: init at 2020-06-17
Date: Fri, 03 Jul 2020 23:44:40 +0000
Message-ID: <92237.r442574997@nixpkgs.nixlore.dev>
In-Reply-To: <92237@nixpkgs.nixlore.dev>
References: <92237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92237#pullrequestreview-442574997
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
15 packages marked as broken and skipped:
linuxPackages_hardkernel_4_14.nvidia_x11_beta linuxPackages_hardkernel_4_14.nvidia_x11_legacy390 linuxPackages_hardkernel_4_14.nvidiabl linuxPackages_hardkernel_4_14.prl-tools linuxPackages_hardkernel_4_14.virtualboxGuestAdditions octave-jit php72Packages.phpmd php73Extensions.pcs php73Packages.phpmd php74Extensions.pcs php74Extensions.pthreads php74Extensions.zmq python37Packages.notify python37Packages.pyblock python38Packages.pyblock

1 package failed to build:
vimPlugins.YouCompleteMe

74 packages built:
vimHugeX vimPlugins.NeoSolarized vimPlugins.Syntastic vimPlugins.Tagbar vimPlugins.nerdtree vimPlugins.airline vimPlugins.ale vimPlugins.coc-denite vimPlugins.coc-fzf vimPlugins.coc-nvim vimPlugins.conjure vimPlugins.dart-vim-plugin vimPlugins.defx-nvim vimPlugins.denite vimPlugins.deol-nvim vimPlugins.deoplete-fish vimPlugins.deoplete-khard vimPlugins.deoplete-nvim vimPlugins.ensime-vim vimPlugins.fugitive vimPlugins.ghcid vimPlugins.gitgutter vimPlugins.gruvbox vimPlugins.iceberg-vim vimPlugins.jedi-vim vimPlugins.latex-live-preview vimPlugins.lexima-vim vimPlugins.lh-vim-lib vimPlugins.lightline-bufferline vimPlugins.neocomplete vimPlugins.neoformat vimPlugins.neomake vimPlugins.neosnippet vimPlugins.neosnippet-snippets vimPlugins.neoterm vimPlugins.nvim-lsp vimPlugins.plantuml-syntax vimPlugins.polyglot vimPlugins.seoul256-vim vimPlugins.tender-vim vimPlugins.traces-vim vimPlugins.unite vimPlugins.vim vimPlugins.vim-airline-themes vimPlugins.vim-autoformat vimPlugins.vim-devicons vimPlugins.vim-dirvish vimPlugins.vim-exchange vimPlugins.vim-fireplace vimPlugins.vim-floaterm vimPlugins.vim-go vimPlugins.vim-jsdoc vimPlugins.vim-jsx-pretty vimPlugins.vim-jsx-typescript vimPlugins.vim-liquid vimPlugins.vim-localvimrc vimPlugins.vim-monokai vimPlugins.vim-move vimPlugins.vim-nftables vimPlugins.vim-nix vimPlugins.vim-plug vimPlugins.vim-ruby vimPlugins.vim-sneak vimPlugins.vim-snippets vimPlugins.vim-trailing-whitespace vimPlugins.vinegar vimPlugins.vim-visual-multi vimPlugins.vimproc vimPlugins.vimshell vimPlugins.vimtex vimPlugins.vista-vim vimPlugins.xptemplate vimPlugins.zig-vim vimacs
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
