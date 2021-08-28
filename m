From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] LuaJIT: bump, fix issue with `pcall` on `aarch64-darwin`
Date: Sat, 28 Aug 2021 00:05:49 +0000
Message-ID: <135672.c907532325@nixpkgs.nixlore.dev>
In-Reply-To: <135672@nixpkgs.nixlore.dev>
References: <135672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135672#issuecomment-907532325
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135672` at 13a1ac54 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.bcc
- linuxPackages_hardkernel_4_14.bpftrace
- linuxPackages_hardkernel_4_14.sysdig
- linuxPackages_hardkernel_latest.bcc
- linuxPackages_hardkernel_latest.bpftrace
- linuxPackages_hardkernel_latest.sysdig

  7 packages failed to build:

- gimpPlugins.texturize <https://gist.github.com/feeab07e48feb070fd7071f85562e200>
- glimpsePlugins.texturize <https://gist.github.com/c087a6dbccf854f057d54e050a65f7b4>
- luajitPackages.digestif <https://gist.github.com/8d02411e01c0e73978547b66c6d663c1>
- luajitPackages.gitsigns-nvim <https://gist.github.com/9a41276704aaae44bec1ddc9f007c6bb>
- luajitPackages.ltermbox <https://gist.github.com/b1d116b6d6d816ebd5ff8fac8e9bc222>
- luajitPackages.luaffi <https://gist.github.com/f60d5831204f33d7b9edd3d467ca407a>
- luajitPackages.plenary-nvim <https://gist.github.com/2b06feda2a48e50608b18ab157b049b6>

  103 packages skipped due to time constraints:

- _90secondportraits
- cgit
- enlightenment.econnman
- enlightenment.efl
- enlightenment.enlightenment
- enlightenment.ephoto
- enlightenment.evisum
- enlightenment.rage
- enlightenment.terminology
- gimp-with-plugins
- ...

  138 packages built successfully:

- arcan.arcan
- arcan.arcan-wrapped
- arcan.durden-wrapped
- arcan.everyone-wrapped
- arcan.pipeworld-wrapped
- arcan.prio-wrapped
- arcan.xarcan
- gegl
- gimp (gimpPlugins.gimp)
- gimpPlugins.exposureBlend
- gimpPlugins.farbfeld
- gimpPlugins.fourier
- gimpPlugins.gimplensfun
- gimpPlugins.lightning
- gimpPlugins.lqrPlugin
- gimpPlugins.resynthesizer
- gimpPlugins.waveletSharpen
- glimpse (glimpsePlugins.gimp)
- glimpsePlugins.exposureBlend
- glimpsePlugins.farbfeld
- glimpsePlugins.fourier
- glimpsePlugins.gap
- glimpsePlugins.gimplensfun
- glimpsePlugins.lightning
- glimpsePlugins.lqrPlugin
- glimpsePlugins.resynthesizer
- glimpsePlugins.waveletSharpen
- gnvim
- knot-resolver
- koreader
- luajit (luajitPackages.lua ,luajit_2_1)
- luajitPackages.alt-getopt
- luajitPackages.ansicolors
- luajitPackages.argparse
- luajitPackages.basexx
- luajitPackages.binaryheap
- luajitPackages.bit32
- luajitPackages.busted
- luajitPackages.cassowary
- luajitPackages.cjson (luajitPackages.lua-cjson)
- luajitPackages.compat53
- luajitPackages.cosmo
- luajitPackages.coxpcall
- luajitPackages.cqueues
- luajitPackages.cyrussasl
- luajitPackages.dkjson
- luajitPackages.fifo
- luajitPackages.http
- luajitPackages.inspect
- luajitPackages.ldbus
- luajitPackages.ldoc
- luajitPackages.lgi
- luajitPackages.linenoise
- luajitPackages.ljsyscall
- luajitPackages.lpeg
- luajitPackages.lpeg_patterns
- luajitPackages.lpeglabel
- luajitPackages.lpty
- luajitPackages.lrexlib-gnu
- luajitPackages.lrexlib-pcre
- luajitPackages.lrexlib-posix
- luajitPackages.lua-cmsgpack
- luajitPackages.lua-iconv
- luajitPackages.lua-lsp
- luajitPackages.lua-messagepack
- luajitPackages.lua-resty-http
- luajitPackages.lua-resty-jwt
- luajitPackages.lua-resty-openidc
- luajitPackages.lua-resty-openssl
- luajitPackages.lua-resty-session
- luajitPackages.lua-term
- luajitPackages.lua-toml
- luajitPackages.lua-yajl
- luajitPackages.lua-zlib
- luajitPackages.lua_cliargs
- luajitPackages.luabitop
- luajitPackages.luacheck
- luajitPackages.luacov
- luajitPackages.luadbi
- luajitPackages.luadbi-mysql
- luajitPackages.luadbi-postgresql
- luajitPackages.luadbi-sqlite3
- luajitPackages.luadoc
- luajitPackages.luaepnf
- luajitPackages.luaevent
- luajitPackages.luaexpat
- luajitPackages.luafilesystem
- luajitPackages.lualogging
- luajitPackages.luaossl
- luajitPackages.luaposix
- luajitPackages.luarepl
- luajitPackages.luarocks
- luajitPackages.luarocks-nix
- luajitPackages.luasec
- luajitPackages.luasocket
- luajitPackages.luasql-sqlite3
- luajitPackages.luassert
- luajitPackages.luasystem
- luajitPackages.luautf8
- luajitPackages.luazip
- luajitPackages.luuid
- luajitPackages.luv
- luajitPackages.luxio
- luajitPackages.lyaml
- luajitPackages.markdown
- luajitPackages.mediator_lua
- luajitPackages.moonscript
- luajitPackages.mpack
- luajitPackages.nvim-client
- luajitPackages.penlight
- luajitPackages.rapidjson
- luajitPackages.readline
- luajitPackages.say
- luajitPackages.std-_debug
- luajitPackages.std-normalize
- luajitPackages.stdlib
- luajitPackages.vicious
- luajitPackages.vstruct
- luajitPackages.wrapLua
- luajit_2_0
- minetest (minetestclient_5)
- minetestserver_5
- neovim-qt
- neovim-qt-unwrapped
- neovim-remote
- neovim-unwrapped
- nvimpager
- obs-studio
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-nvfbc
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.wlrobs
- riko4
- wrk
- wrk2

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/interpreters/luajit/default.nix:45:10:
```
   |
45 |   inherit name version;
   |          ^
```
Near pkgs/development/interpreters/luajit/default.nix:45:10:
```
   |
45 |   inherit name version;
   |          ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
