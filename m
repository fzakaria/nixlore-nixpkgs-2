From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update luajit
Date: Wed, 07 Jul 2021 16:02:45 +0000
Message-ID: <129542.c875728721@nixpkgs.nixlore.dev>
In-Reply-To: <129542@nixpkgs.nixlore.dev>
References: <129542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129542#issuecomment-875728721
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129542` at 7992d315 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.bcc
- linuxPackages_hardkernel_4_14.bpftrace
- linuxPackages_hardkernel_4_14.sysdig
- linuxPackages_hardkernel_latest.bcc
- linuxPackages_hardkernel_latest.bpftrace
- linuxPackages_hardkernel_latest.sysdig

  5 packages failed to build:

- gimpPlugins.texturize <https://gist.github.com/984dd957a0d2ff09cd25985ca4a591fc>
- glimpsePlugins.texturize <https://gist.github.com/31d4d3750d5c2d97a46dd58dbd4f8aa6>
- luajitPackages.digestif <https://gist.github.com/0e5ce5e339ea67ad84b0cb00b34a28de>
- luajitPackages.ltermbox <https://gist.github.com/e304b0067d31efcebc3744dd776c24be>
- luajitPackages.luaffi <https://gist.github.com/32ef6ab981796595f70d63a8152246c5>

  99 packages skipped due to time constraints:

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

  130 packages built successfully:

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
- luabind_luajit
- luajit (luajitPackages.lua ,luajit_2_1)
- luajitPackages.alt-getopt
- luajitPackages.ansicolors
- luajitPackages.argparse
- luajitPackages.basexx
- luajitPackages.binaryheap
- luajitPackages.bit32
- luajitPackages.busted
- luajitPackages.cassowary
- luajitPackages.cjson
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
- luajitPackages.std__debug
- luajitPackages.std_normalize
- luajitPackages.stdlib
- luajitPackages.vicious
- luajitPackages.vstruct
- luajitPackages.wrapLua
- luakit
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
- obs-studio-plugins.wlrobs
- riko4
- wrk
- wrk2

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
