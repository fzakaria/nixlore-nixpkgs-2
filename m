From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luajit: fix stack corruption with pcall
Date: Sun, 30 May 2021 15:44:24 +0000
Message-ID: <124959.c851019741@nixpkgs.nixlore.dev>
In-Reply-To: <124959@nixpkgs.nixlore.dev>
References: <124959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124959#issuecomment-851019741
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124959` at caafaedc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.bcc
- linuxPackages_hardkernel_4_14.bpftrace
- linuxPackages_hardkernel_4_14.sysdig
- linuxPackages_hardkernel_latest.bcc
- linuxPackages_hardkernel_latest.bpftrace
- linuxPackages_hardkernel_latest.sysdig

  7 packages failed to build:

- gimpPlugins.texturize <https://gist.github.com/dac583e53b33d75169ab25a0d6d607c2>
- glimpsePlugins.texturize <https://gist.github.com/0fb62607a16ed8a849bcef03ec2a0d76>
- hawkthorne <https://gist.github.com/8686dbcf302e01ddf3acacb6435a9040>
- love_0_9 <https://gist.github.com/ff49ccc1bbaaaa832265ccef96895d98>
- luajitPackages.digestif <https://gist.github.com/08ee5c1e7486d7d9f5507e3e6baa5150>
- luajitPackages.ltermbox <https://gist.github.com/448be6c5081dc6b35e60f5b778384fd5>
- luajitPackages.luaffi <https://gist.github.com/7dafddfd8eadf3120672a7d5e730f5b6>

  98 packages skipped due to time constraints:

- cgit
- enlightenment.econnman
- enlightenment.efl
- enlightenment.enlightenment
- enlightenment.ephoto
- enlightenment.evisum
- enlightenment.rage
- enlightenment.terminology
- gimp-with-plugins
- gimpPlugins.gap
- ...

  129 packages built successfully:

- _90secondportraits
- gegl_0_4 (gnome.gegl_0_4)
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
- love (love_0_10)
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
- luajit_2_0
- minetest (minetestclient_5)
- minetestserver_5
- mrrescue
- neovim-qt
- neovim-qt-unwrapped
- neovim-remote
- neovim-unwrapped
- nvimpager
- orthorobot
- riko4
- sienna
- wrk
- wrk2

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
