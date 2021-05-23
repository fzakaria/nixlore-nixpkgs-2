From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luajit_2_0: 2.0.5-2020-12-28 -> 2.0.5-2021-05-17, luajit_2_1: 2.1.0-2020-12-28 -> 2.1.0-2021-05-22
Date: Sun, 23 May 2021 10:02:05 +0000
Message-ID: <124110.c846536604@nixpkgs.nixlore.dev>
In-Reply-To: <124110@nixpkgs.nixlore.dev>
References: <124110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124110#issuecomment-846536604
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124110` at e7a2af95 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  25 packages marked as broken and skipped:

- gimpPlugins.exposureBlend
- gimpPlugins.texturize
- glimpsePlugins.exposureBlend
- glimpsePlugins.texturize
- hawkthorne
- linuxPackages-libre.bcc
- linuxPackages-libre.bpftrace
- linuxPackages-libre.oci-seccomp-bpf-hook
- linuxPackages-libre.sysdig
- linuxPackages_4_4.sysdig
- ...

  1 package failed to build:

- obs-ndi <https://gist.github.com/abf47451d793893f226ef553d3236811>

  85 packages skipped due to time constraints:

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
- gimpPlugins.farbfeld
- gimpPlugins.fourier
- gimpPlugins.gimplensfun
- gimpPlugins.lightning
- gimpPlugins.lqrPlugin
- gimpPlugins.resynthesizer
- gimpPlugins.waveletSharpen
- knot-resolver
- koreader
- linuxPackages.bcc (linuxPackages_5_10.bcc)
- linuxPackages.oci-seccomp-bpf-hook (linuxPackages_5_10.oci-seccomp-bpf-hook)
- linuxPackages_5_11.bcc (linuxPackages_latest.bcc)
- linuxPackages_5_11.oci-seccomp-bpf-hook (linuxPackages_latest.oci-seccomp-bpf-hook)
- linuxPackages_lqx.bcc
- linuxPackages_lqx.oci-seccomp-bpf-hook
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
- mrrescue
- neovim-qt
- neovim-qt-unwrapped
- neovim-remote
- neovim-unwrapped
- nvimpager
- obs-gstreamer
- obs-move-transition
- obs-multi-rtmp
- obs-studio
- obs-v4l2sink
- obs-wlrobs
- orthorobot
- osmscout-server
- riko4
- sienna
- valhalla
- wrk
- wrk2

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
