From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua: support static only builds
Date: Sun, 20 Jun 2021 02:45:20 +0000
Message-ID: <127425.c864491283@nixpkgs.nixlore.dev>
In-Reply-To: <127425@nixpkgs.nixlore.dev>
References: <127425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127425#issuecomment-864491283
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127425` at 5674cff1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- clickshare-csc1
- googleearth-pro
- grass
- scribus
- vdrPlugins.xineliboutput

  8 packages failed to build:

- lua51Packages.digestif <https://gist.github.com/359eecaf2ae03b2fad183e6ca53a7f8f>
- luaPackages.digestif <https://gist.github.com/8251d88d2279c6b28e4910cd8c330c85> (lua52Packages.digestif)
- luaPackages.ltermbox <https://gist.github.com/c8d9341d367b9da067f869e586f9fc8c> (lua52Packages.ltermbox)
- lua53Packages.ljsyscall <https://gist.github.com/a6b5000322f4fc3cb1a04b7f5fb607cc>
- lua53Packages.ltermbox <https://gist.github.com/ba3274eb1e661f7a09b44de7c5946ecd>
- lua53Packages.luabitop <https://gist.github.com/eadcce9f00b7fa073137e916c8ea3a44>
- lua53Packages.vstruct <https://gist.github.com/7a9842d3471b43f5342167ed57d1c87a>
- maxscale <https://gist.github.com/1d5ba581204a991307287da7bb01bca8>

  584 packages skipped due to time constraints:

- EBTKS
- adapta-gtk-theme
- aegisub
- alephone
- alephone-durandal
- alephone-eternal
- alephone-evil
- alephone-infinity
- alephone-marathon
- alephone-pathways-into-darkness
- ...

  315 packages built successfully:

- _90secondportraits
- alpine-make-vm-image
- apk-tools
- asciidoc-full
- asciidoc-full-with-plugins
- bitsnbots
- bozohttpd
- dell-530cdn
- devilspie2
- dtrx
- fcitx5-lua
- fcitx5-with-addons
- grilo-plugins (gnome.grilo-plugins)
- gutenprintBin
- haskellPackages.hslua
- haskellPackages.hslua-module-path
- haskellPackages.hslua-module-system
- haskellPackages.hslua-module-text
- haskellPackages.tasty-lua
- highlight
- imapfilter
- instead
- kakounePlugins.quickscope-kak
- libsolv
- lite
- lsyncd
- lua (lua5 ,lua5_2_compat)
- lua51Packages.alt-getopt
- lua51Packages.ansicolors
- lua51Packages.argparse
- lua51Packages.basexx
- lua51Packages.binaryheap
- lua51Packages.bit32
- lua51Packages.busted
- lua51Packages.cassowary
- lua51Packages.cjson
- lua51Packages.compat53
- lua51Packages.cosmo
- lua51Packages.coxpcall
- lua51Packages.cyrussasl
- lua51Packages.dkjson
- lua51Packages.fifo
- lua51Packages.inspect
- lua51Packages.ldbus
- lua51Packages.ldoc
- lua51Packages.lgi
- lua51Packages.linenoise
- lua51Packages.ljsyscall
- lua51Packages.lpeg
- lua51Packages.lpeg_patterns
- lua51Packages.lpeglabel
- lua51Packages.lpty
- lua51Packages.lrexlib-gnu
- lua51Packages.lrexlib-pcre
- lua51Packages.lrexlib-posix
- lua51Packages.ltermbox
- lua5_1 (lua51Packages.lua)
- lua51Packages.lua-cmsgpack
- lua51Packages.lua-iconv
- lua51Packages.lua-lsp
- lua51Packages.lua-messagepack
- lua51Packages.lua-resty-http
- lua51Packages.lua-resty-jwt
- lua51Packages.lua-resty-openidc
- lua51Packages.lua-resty-openssl
- lua51Packages.lua-resty-session
- lua51Packages.lua-term
- lua51Packages.lua-toml
- lua51Packages.lua-yajl
- lua51Packages.lua-zlib
- lua51Packages.lua_cliargs
- lua51Packages.luabitop
- lua51Packages.luacheck
- lua51Packages.luacov
- lua51Packages.luadbi
- lua51Packages.luadbi-mysql
- lua51Packages.luadbi-postgresql
- lua51Packages.luadbi-sqlite3
- lua51Packages.luadoc
- lua51Packages.luaepnf
- lua51Packages.luaevent
- lua51Packages.luaexpat
- lua51Packages.luaffi
- lua51Packages.luafilesystem
- lua51Packages.lualogging
- lua51Packages.luaossl
- lua51Packages.luaposix
- lua51Packages.luarepl
- lua51Packages.luarocks
- lua51Packages.luarocks-nix
- lua51Packages.luasec
- lua51Packages.luasocket
- lua51Packages.luasql-sqlite3
- lua51Packages.luassert
- lua51Packages.luasystem
- lua51Packages.luautf8
- lua51Packages.luazip
- lua51Packages.luuid
- lua51Packages.luv
- lua51Packages.luxio
- lua51Packages.lyaml
- lua51Packages.markdown
- lua51Packages.mediator_lua
- lua51Packages.moonscript
- lua51Packages.mpack
- lua51Packages.nvim-client
- lua51Packages.penlight
- lua51Packages.readline
- lua51Packages.say
- lua51Packages.std__debug
- lua51Packages.std_normalize
- lua51Packages.stdlib
- lua51Packages.vicious
- lua51Packages.vstruct
- lua51Packages.wrapLua
- luaPackages.alt-getopt (lua52Packages.alt-getopt)
- luaPackages.ansicolors (lua52Packages.ansicolors)
- luaPackages.argparse (lua52Packages.argparse)
- luaPackages.basexx (lua52Packages.basexx)
- luaPackages.binaryheap (lua52Packages.binaryheap)
- luaPackages.bit32 (lua52Packages.bit32)
- luaPackages.busted (lua52Packages.busted)
- luaPackages.cassowary (lua52Packages.cassowary)
- luaPackages.cjson (lua52Packages.cjson)
- luaPackages.compat53 (lua52Packages.compat53)
- luaPackages.cosmo (lua52Packages.cosmo)
- luaPackages.coxpcall (lua52Packages.coxpcall)
- luaPackages.cqueues (lua52Packages.cqueues)
- luaPackages.cyrussasl (lua52Packages.cyrussasl)
- luaPackages.dkjson (lua52Packages.dkjson)
- luaPackages.fifo (lua52Packages.fifo)
- luaPackages.http (lua52Packages.http)
- luaPackages.inspect (lua52Packages.inspect)
- luaPackages.ldbus (lua52Packages.ldbus)
- luaPackages.ldoc (lua52Packages.ldoc)
- luaPackages.lgi (lua52Packages.lgi)
- luaPackages.linenoise (lua52Packages.linenoise)
- luaPackages.ljsyscall (lua52Packages.ljsyscall)
- luaPackages.lpeg (lua52Packages.lpeg)
- luaPackages.lpeg_patterns (lua52Packages.lpeg_patterns)
- luaPackages.lpeglabel (lua52Packages.lpeglabel)
- luaPackages.lpty (lua52Packages.lpty)
- luaPackages.lrexlib-gnu (lua52Packages.lrexlib-gnu)
- luaPackages.lrexlib-pcre (lua52Packages.lrexlib-pcre)
- luaPackages.lrexlib-posix (lua52Packages.lrexlib-posix)
- lua5_2 (lua52Packages.lua ,luaPackages.lua)
- luaPackages.lua-cmsgpack (lua52Packages.lua-cmsgpack)
- luaPackages.lua-iconv (lua52Packages.lua-iconv)
- luaPackages.lua-lsp (lua52Packages.lua-lsp)
- luaPackages.lua-messagepack (lua52Packages.lua-messagepack)
- luaPackages.lua-resty-http (lua52Packages.lua-resty-http)
- luaPackages.lua-resty-jwt (lua52Packages.lua-resty-jwt)
- luaPackages.lua-resty-openidc (lua52Packages.lua-resty-openidc)
- luaPackages.lua-resty-openssl (lua52Packages.lua-resty-openssl)
- luaPackages.lua-resty-session (lua52Packages.lua-resty-session)
- luaPackages.lua-term (lua52Packages.lua-term)
- luaPackages.lua-toml (lua52Packages.lua-toml)
- luaPackages.lua-yajl (lua52Packages.lua-yajl)
- luaPackages.lua-zlib (lua52Packages.lua-zlib)
- luaPackages.lua_cliargs (lua52Packages.lua_cliargs)
- luaPackages.luabitop (lua52Packages.luabitop)
- luaPackages.luacheck (lua52Packages.luacheck)
- luaPackages.luacov (lua52Packages.luacov)
- luaPackages.luadbi (lua52Packages.luadbi)
- luaPackages.luadbi-mysql (lua52Packages.luadbi-mysql)
- luaPackages.luadbi-postgresql (lua52Packages.luadbi-postgresql)
- luaPackages.luadbi-sqlite3 (lua52Packages.luadbi-sqlite3)
- luaPackages.luadoc (lua52Packages.luadoc)
- luaPackages.luaepnf (lua52Packages.luaepnf)
- luaPackages.luaevent (lua52Packages.luaevent)
- luaPackages.luaexpat (lua52Packages.luaexpat)
- luaPackages.luaffi (lua52Packages.luaffi)
- luaPackages.luafilesystem (lua52Packages.luafilesystem)
- luaPackages.lualogging (lua52Packages.lualogging)
- luaPackages.luaossl (lua52Packages.luaossl)
- luaPackages.luaposix (lua52Packages.luaposix)
- luaPackages.luarepl (lua52Packages.luarepl)
- luarocks (luaPackages.luarocks)
- luarocks-nix (luaPackages.luarocks-nix)
- luaPackages.luasec (lua52Packages.luasec)
- luaPackages.luasocket (lua52Packages.luasocket)
- luaPackages.luasql-sqlite3 (lua52Packages.luasql-sqlite3)
- luaPackages.luassert (lua52Packages.luassert)
- luaPackages.luasystem (lua52Packages.luasystem)
- luaPackages.luautf8 (lua52Packages.luautf8)
- luaPackages.luazip (lua52Packages.luazip)
- luaPackages.luuid (lua52Packages.luuid)
- luaPackages.luv (lua52Packages.luv)
- luaPackages.luxio (lua52Packages.luxio)
- luaPackages.lyaml (lua52Packages.lyaml)
- luaPackages.markdown (lua52Packages.markdown)
- luaPackages.mediator_lua (lua52Packages.mediator_lua)
- luaPackages.moonscript (lua52Packages.moonscript)
- luaPackages.mpack (lua52Packages.mpack)
- luaPackages.nvim-client (lua52Packages.nvim-client)
- luaPackages.penlight (lua52Packages.penlight)
- luaPackages.readline (lua52Packages.readline)
- luaPackages.say (lua52Packages.say)
- luaPackages.std__debug (lua52Packages.std__debug)
- luaPackages.std_normalize (lua52Packages.std_normalize)
- luaPackages.stdlib (lua52Packages.stdlib)
- luaPackages.vicious (lua52Packages.vicious)
- luaPackages.vstruct (lua52Packages.vstruct)
- luaPackages.wrapLua (lua52Packages.wrapLua)
- lua53Packages.alt-getopt
- lua53Packages.ansicolors
- lua53Packages.argparse
- lua53Packages.basexx
- lua53Packages.binaryheap
- lua53Packages.bit32
- lua53Packages.busted
- lua53Packages.cassowary
- lua53Packages.cjson
- lua53Packages.compat53
- lua53Packages.cosmo
- lua53Packages.coxpcall
- lua53Packages.cyrussasl
- lua53Packages.digestif
- lua53Packages.dkjson
- lua53Packages.fifo
- lua53Packages.inspect
- lua53Packages.ldbus
- lua53Packages.ldoc
- lua53Packages.lgi
- lua53Packages.linenoise
- lua53Packages.lpeg
- lua53Packages.lpeg_patterns
- lua53Packages.lpeglabel
- lua53Packages.lpty
- lua53Packages.lrexlib-gnu
- lua53Packages.lrexlib-pcre
- lua53Packages.lrexlib-posix
- lua5_3 (lua53Packages.lua)
- lua53Packages.lua-cmsgpack
- lua53Packages.lua-iconv
- lua53Packages.lua-lsp
- lua53Packages.lua-messagepack
- lua53Packages.lua-resty-http
- lua53Packages.lua-resty-jwt
- lua53Packages.lua-resty-openidc
- lua53Packages.lua-resty-openssl
- lua53Packages.lua-resty-session
- lua53Packages.lua-term
- lua53Packages.lua-toml
- lua53Packages.lua-yajl
- lua53Packages.lua-zlib
- lua53Packages.lua_cliargs
- lua53Packages.luacheck
- lua53Packages.luacov
- lua53Packages.luadbi
- lua53Packages.luadbi-mysql
- lua53Packages.luadbi-postgresql
- lua53Packages.luadbi-sqlite3
- lua53Packages.luadoc
- lua53Packages.luaepnf
- lua53Packages.luaevent
- lua53Packages.luaexpat
- lua53Packages.luaffi
- lua53Packages.luafilesystem
- lua53Packages.lualogging
- lua53Packages.luaossl
- lua53Packages.luaposix
- lua53Packages.luarepl
- lua53Packages.luarocks
- lua53Packages.luarocks-nix
- lua53Packages.luasec
- lua53Packages.luasocket
- lua53Packages.luasql-sqlite3
- lua53Packages.luassert
- lua53Packages.luasystem
- lua53Packages.luautf8
- lua53Packages.luazip
- lua53Packages.luuid
- lua53Packages.luv
- lua53Packages.luxio
- lua53Packages.lyaml
- lua53Packages.markdown
- lua53Packages.mediator_lua
- lua53Packages.moonscript
- lua53Packages.mpack
- lua53Packages.nvim-client
- lua53Packages.penlight
- lua53Packages.readline
- lua53Packages.say
- lua53Packages.std__debug
- lua53Packages.std_normalize
- lua53Packages.stdlib
- lua53Packages.vicious
- lua53Packages.wrapLua
- lua5_3_compat
- lua5_4
- lua5_4_compat
- mari0
- mpv
- mpv-unwrapped
- mrrescue
- nice-dcv-client
- nvimpager
- orthorobot
- pandoc
- perl530Packages.RPM2
- perl532Packages.RPM2
- pmix
- prosody
- python38Packages.osc
- rpm (python38Packages.rpm)
- ranger
- rdma-core
- sentry-cli
- sienna
- toluapp
- ucx
- unvanquished
- weechatScripts.weechat-matrix-bridge
- z-lua

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/interpreters/lua-5/interpreter.nix:121:3:
```
    |
121 |   meta = {
    |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
