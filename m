From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.8.3 -> 0.9.0
Date: Fri, 07 Apr 2023 19:58:17 +0000
Message-ID: <225152.c1500596307@nixpkgs.nixlore.dev>
In-Reply-To: <225152@nixpkgs.nixlore.dev>
References: <225152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225152#issuecomment-1500596307
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [09f4976](https://github.com/NixOS/nixpkgs/pull/225152/commits/09f49769746a9ba87ea3985402615e0f90dc7ffb) built nivm 0.9 with no problems at all for me on `aarch64-darwin`, thanks @GaetanLepage .

Failed to build on mine (M1 macbook pro), though:
```
/nix/store/aj1qd82jb4pipx45pyx16rzbirx5fcza-make-shell-wrapper-hook/nix-support/setup-hook: line 115: /nix/store/29lay5mb4aj501fnxm2hxac12qhndz1w-neovim-0.9.0/bin/nvim-python3: Permission denied
```
(Full log below)

<pre>
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/bin:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/lib:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/lib/nvim:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/man:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/man/man1:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/sk:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/sk/LC_MESSAGES:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/zh_CN.UTF-8:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/zh_CN.UTF-8/LC_MESSAGES:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/vi:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/vi/LC_MESSAGES:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/sv:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/sv/LC_MESSAGES:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/ga:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/ga/LC_MESSAGES:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/cs.cp1250:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/cs.cp1250/LC_MESSAGES:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/da:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/da/LC_MESSAGES:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/no:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/no/LC_MESSAGES:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/ko.UTF-8:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/ko.UTF-8/LC_MESSAGES:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/pt_BR:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/pt_BR/LC_MESSAGES:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/ja:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/ja/LC_MESSAGES:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/it:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/it/LC_MESSAGES:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/ca:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/ca/LC_MESSAGES:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/cs:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/cs/LC_MESSAGES:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/ru:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/ru/LC_MESSAGES:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/ja.euc-jp:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/ja.euc-jp/LC_MESSAGES:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/uk:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/uk/LC_MESSAGES:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/en_GB:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/en_GB/LC_MESSAGES:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/pl.UTF-8:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/pl.UTF-8/LC_MESSAGES:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/zh_TW.UTF-8:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/zh_TW.UTF-8/LC_MESSAGES:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/nl:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/nl/LC_MESSAGES:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/af:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/af/LC_MESSAGES:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/nb:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/nb/LC_MESSAGES:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/de:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/de/LC_MESSAGES:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/fi:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/fi/LC_MESSAGES:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/eo:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/eo/LC_MESSAGES:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/fr:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/fr/LC_MESSAGES:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/es:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/es/LC_MESSAGES:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/sk.cp1250:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/sk.cp1250/LC_MESSAGES:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/tr:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/locale/tr/LC_MESSAGES:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/indent:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/indent/testdir:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/ftplugin:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/tools:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/spell:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/plugin:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/queries:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/queries/vim:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/queries/vimdoc:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/queries/lua:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/queries/query:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/queries/c:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/pack:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/pack/dist:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/pack/dist/opt:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/pack/dist/opt/termdebug:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/pack/dist/opt/termdebug/plugin:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/pack/dist/opt/justify:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/pack/dist/opt/justify/plugin:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/pack/dist/opt/cfilter:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/pack/dist/opt/cfilter/plugin:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/pack/dist/opt/shellmenu:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/pack/dist/opt/shellmenu/plugin:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/pack/dist/opt/swapmouse:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/pack/dist/opt/swapmouse/plugin:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/pack/dist/opt/vimball:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/pack/dist/opt/vimball/plugin:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/pack/dist/opt/vimball/doc:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/pack/dist/opt/vimball/autoload:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/pack/dist/opt/matchit:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/pack/dist/opt/matchit/plugin:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/pack/dist/opt/matchit/doc:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/pack/dist/opt/matchit/autoload:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/lua:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/lua/vim:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/lua/vim/treesitter:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/lua/vim/lsp:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/lua/vim/filetype:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/lua/nvim:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/macros:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/colors:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/tutor:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/tutor/en:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/keymap:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/doc:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/autoload:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/autoload/zig:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/autoload/health:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/autoload/provider:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/autoload/xml:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/autoload/remote:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/syntax:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/syntax/vim:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/syntax/shared:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/nvim/runtime/compiler:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/icons:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/icons/hicolor:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/icons/hicolor/128x128:
symlinkJoin: warning: keeping existing file: /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0/share/icons/hicolor/128x128/apps:
/nix/store/aj1qd82jb4pipx45pyx16rzbirx5fcza-make-shell-wrapper-hook/nix-support/setup-hook: line 115: /nix/store/29lay5mb4aj501fnxm2hxac12qhndz1w-neovim-0.9.0/bin/nvim-python3: Permission denied
</pre>

using:
```diff
diff --git a/flake.lock b/flake.lock
index da93b48..5ecfa7f 100644
--- a/flake.lock
+++ b/flake.lock
@@ -719,6 +719,22 @@
         "type": "github"
       }
     },
+    "nixpkgs-nvim": {
+      "locked": {
+        "lastModified": 1680873626,
+        "narHash": "sha256-ahLLzydOSrdgZzxBzugQL+kiN2Y9/dZ26Itf+ymss/k=",
+        "owner": "GaetanLepage",
+        "repo": "nixpkgs",
+        "rev": "09f49769746a9ba87ea3985402615e0f90dc7ffb",
+        "type": "github"
+      },
+      "original": {
+        "owner": "GaetanLepage",
+        "ref": "neovim",
+        "repo": "nixpkgs",
+        "type": "github"
+      }
+    },
     "nixpkgs-stable": {
       "locked": {
         "lastModified": 1679748960,
```
