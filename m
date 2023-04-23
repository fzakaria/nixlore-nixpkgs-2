From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lua.lib: use toLua in generateLuarocksConfig
Date: Sun, 23 Apr 2023 07:41:14 +0000
Message-ID: <227714.c1518982383@nixpkgs.nixlore.dev>
In-Reply-To: <227714@nixpkgs.nixlore.dev>
References: <227714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227714#issuecomment-1518982383
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
nix shell nixpkgs\#nixpkgs-review
nixpkgs-review rev --package-regex 'lua.*Package' HEAD
```
*(limited to Lua packages alone since otherwise it planned to download ~16GiB)*

Content of `report.md`:

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  60 packages marked as broken and skipped:

- lua51Packages.digestif
- lua51Packages.lmpfrlib
- lua51Packages.lua-resty-openidc
- lua51Packages.lua-resty-session
- lua52Packages.digestif
- lua52Packages.gitsigns-nvim
- lua52Packages.lmpfrlib
- lua52Packages.lua-resty-openidc
- lua52Packages.lua-resty-session
- lua52Packages.nfd
- lua52Packages.telescope-manix
- lua52Packages.telescope-nvim
- lua53Packages.gitsigns-nvim
- lua53Packages.ljsyscall
- lua53Packages.lua-resty-openidc
- lua53Packages.lua-resty-session
- lua53Packages.luabitop
- lua53Packages.nfd
- lua53Packages.telescope-manix
- lua53Packages.telescope-nvim
- lua54Packages.alt-getopt
- lua54Packages.compat53
- lua54Packages.cqueues
- lua54Packages.cyan
- lua54Packages.gitsigns-nvim
- lua54Packages.haskell-tools-nvim
- lua54Packages.http
- lua54Packages.ldoc
- lua54Packages.ljsyscall
- lua54Packages.lua-lsp
- lua54Packages.lua-resty-openidc
- lua54Packages.lua-resty-session
- lua54Packages.lua-zlib
- lua54Packages.luabitop
- lua54Packages.luadbi
- lua54Packages.luadbi-mysql
- lua54Packages.luadbi-postgresql
- lua54Packages.luadbi-sqlite3
- lua54Packages.luaevent
- lua54Packages.luaffi
- lua54Packages.luaposix
- lua54Packages.luazip
- lua54Packages.lush-nvim
- lua54Packages.luuid
- lua54Packages.markdown
- lua54Packages.nfd
- lua54Packages.nvim-cmp
- lua54Packages.plenary-nvim
- lua54Packages.readline
- lua54Packages.rest-nvim
- lua54Packages.sqlite
- lua54Packages.teal-language-server
- lua54Packages.telescope-manix
- lua54Packages.telescope-nvim
- lua54Packages.tl
- luajitPackages.digestif
- luajitPackages.lmpfrlib
- luajitPackages.lua-resty-openidc
- luajitPackages.lua-resty-session
- luajitPackages.luaffi

  5 packages failed to build:

- lua54Packages.bit32
- lua54Packages.lgi
- lua54Packages.lpty
- lua54Packages.lua-subprocess
- lua54Packages.vstruct

  490 packages built:

- lua51Packages.alt-getopt
- lua51Packages.argparse
- lua51Packages.basexx
- lua51Packages.binaryheap
- lua51Packages.bit32
- lua51Packages.busted
- lua51Packages.cassowary
- lua51Packages.cjson
- lua51Packages.cldr
- lua51Packages.compat53
- lua51Packages.cosmo
- lua51Packages.coxpcall
- lua51Packages.cqueues
- lua51Packages.cyan
- lua51Packages.cyrussasl
- lua51Packages.dkjson
- lua51Packages.fennel
- lua51Packages.fifo
- lua51Packages.fluent
- lua51Packages.gitsigns-nvim
- lua51Packages.haskell-tools-nvim
- lua51Packages.http
- lua51Packages.inspect
- lua51Packages.jsregexp
- lua51Packages.ldbus
- lua51Packages.ldoc
- lua51Packages.lgi
- lua51Packages.linenoise
- lua51Packages.ljsyscall
- lua51Packages.lmathx
- lua51Packages.loadkit
- lua51Packages.lpeg
- lua51Packages.lpeg_patterns
- lua51Packages.lpeglabel
- lua51Packages.lpty
- lua51Packages.lrexlib-gnu
- lua51Packages.lrexlib-pcre
- lua51Packages.lrexlib-posix
- lua51Packages.lua-cmsgpack
- lua51Packages.lua-curl
- lua51Packages.lua-iconv
- lua51Packages.lua-lsp
- lua51Packages.lua-messagepack
- lua51Packages.lua-protobuf
- lua51Packages.lua-resty-http
- lua51Packages.lua-resty-jwt
- lua51Packages.lua-resty-openssl
- lua51Packages.lua-subprocess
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
- lua51Packages.luaepnf
- lua51Packages.luaevent
- lua51Packages.luaexpat
- lua51Packages.luaffi
- lua51Packages.luafilesystem
- lua51Packages.lualdap
- lua51Packages.lualogging
- lua51Packages.luaossl
- lua51Packages.luaposix
- lua51Packages.luarepl
- lua51Packages.luasec
- lua51Packages.luasocket
- lua51Packages.luasql-sqlite3
- lua51Packages.luassert
- lua51Packages.luasystem
- lua51Packages.luaunbound
- lua51Packages.luaunit
- lua51Packages.luautf8
- lua51Packages.luazip
- lua51Packages.lush-nvim
- lua51Packages.luuid
- lua51Packages.luv
- lua51Packages.lyaml
- lua51Packages.markdown
- lua51Packages.mediator_lua
- lua51Packages.moonscript
- lua51Packages.mpack
- lua51Packages.nfd
- lua51Packages.nvim-client
- lua51Packages.nvim-cmp
- lua51Packages.penlight
- lua51Packages.plenary-nvim
- lua51Packages.rapidjson
- lua51Packages.readline
- lua51Packages.rest-nvim
- lua51Packages.say
- lua51Packages.serpent
- lua51Packages.sqlite
- lua51Packages.std-_debug
- lua51Packages.std-normalize
- lua51Packages.stdlib
- lua51Packages.teal-language-server
- lua51Packages.telescope-manix
- lua51Packages.telescope-nvim
- lua51Packages.tl
- lua51Packages.vstruct
- lua51Packages.vusted
- lua52Packages.alt-getopt
- lua52Packages.argparse
- lua52Packages.basexx
- lua52Packages.binaryheap
- lua52Packages.bit32
- lua52Packages.busted
- lua52Packages.cassowary
- lua52Packages.cjson
- lua52Packages.cldr
- lua52Packages.compat53
- lua52Packages.cosmo
- lua52Packages.coxpcall
- lua52Packages.cqueues
- lua52Packages.cyan
- lua52Packages.cyrussasl
- lua52Packages.dkjson
- lua52Packages.fennel
- lua52Packages.fifo
- lua52Packages.fluent
- lua52Packages.haskell-tools-nvim
- lua52Packages.http
- lua52Packages.inspect
- lua52Packages.jsregexp
- lua52Packages.ldbus
- lua52Packages.ldoc
- lua52Packages.lgi
- lua52Packages.linenoise
- lua52Packages.ljsyscall
- lua52Packages.lmathx
- lua52Packages.loadkit
- lua52Packages.lpeg
- lua52Packages.lpeg_patterns
- lua52Packages.lpeglabel
- lua52Packages.lpty
- lua52Packages.lrexlib-gnu
- lua52Packages.lrexlib-pcre
- lua52Packages.lrexlib-posix
- lua52Packages.lua-cmsgpack
- lua52Packages.lua-curl
- lua52Packages.lua-iconv
- lua52Packages.lua-lsp
- lua52Packages.lua-messagepack
- lua52Packages.lua-protobuf
- lua52Packages.lua-resty-http
- lua52Packages.lua-resty-jwt
- lua52Packages.lua-resty-openssl
- lua52Packages.lua-subprocess
- lua52Packages.lua-term
- lua52Packages.lua-toml
- lua52Packages.lua-yajl
- lua52Packages.lua-zlib
- lua52Packages.lua_cliargs
- lua52Packages.luabitop
- lua52Packages.luacheck
- lua52Packages.luacov
- lua52Packages.luadbi
- lua52Packages.luadbi-mysql
- lua52Packages.luadbi-postgresql
- lua52Packages.luadbi-sqlite3
- lua52Packages.luaepnf
- lua52Packages.luaevent
- lua52Packages.luaexpat
- lua52Packages.luaffi
- lua52Packages.luafilesystem
- lua52Packages.lualdap
- lua52Packages.lualogging
- lua52Packages.luaossl
- lua52Packages.luaposix
- lua52Packages.luarepl
- lua52Packages.luasec
- lua52Packages.luasocket
- lua52Packages.luasql-sqlite3
- lua52Packages.luassert
- lua52Packages.luasystem
- lua52Packages.luaunbound
- lua52Packages.luaunit
- lua52Packages.luautf8
- lua52Packages.luazip
- lua52Packages.lush-nvim
- lua52Packages.luuid
- lua52Packages.luv
- lua52Packages.lyaml
- lua52Packages.markdown
- lua52Packages.mediator_lua
- lua52Packages.moonscript
- lua52Packages.mpack
- lua52Packages.nvim-client
- lua52Packages.nvim-cmp
- lua52Packages.penlight
- lua52Packages.plenary-nvim
- lua52Packages.rapidjson
- lua52Packages.readline
- lua52Packages.rest-nvim
- lua52Packages.say
- lua52Packages.serpent
- lua52Packages.sqlite
- lua52Packages.std-_debug
- lua52Packages.std-normalize
- lua52Packages.stdlib
- lua52Packages.teal-language-server
- lua52Packages.tl
- lua52Packages.vstruct
- lua52Packages.vusted
- lua53Packages.alt-getopt
- lua53Packages.argparse
- lua53Packages.basexx
- lua53Packages.binaryheap
- lua53Packages.bit32
- lua53Packages.busted
- lua53Packages.cassowary
- lua53Packages.cjson
- lua53Packages.cldr
- lua53Packages.compat53
- lua53Packages.cosmo
- lua53Packages.coxpcall
- lua53Packages.cqueues
- lua53Packages.cyan
- lua53Packages.cyrussasl
- lua53Packages.digestif
- lua53Packages.dkjson
- lua53Packages.fennel
- lua53Packages.fifo
- lua53Packages.fluent
- lua53Packages.haskell-tools-nvim
- lua53Packages.http
- lua53Packages.inspect
- lua53Packages.jsregexp
- lua53Packages.ldbus
- lua53Packages.ldoc
- lua53Packages.lgi
- lua53Packages.linenoise
- lua53Packages.lmathx
- lua53Packages.lmpfrlib
- lua53Packages.loadkit
- lua53Packages.lpeg
- lua53Packages.lpeg_patterns
- lua53Packages.lpeglabel
- lua53Packages.lpty
- lua53Packages.lrexlib-gnu
- lua53Packages.lrexlib-pcre
- lua53Packages.lrexlib-posix
- lua53Packages.lua-cmsgpack
- lua53Packages.lua-curl
- lua53Packages.lua-iconv
- lua53Packages.lua-lsp
- lua53Packages.lua-messagepack
- lua53Packages.lua-protobuf
- lua53Packages.lua-resty-http
- lua53Packages.lua-resty-jwt
- lua53Packages.lua-resty-openssl
- lua53Packages.lua-subprocess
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
- lua53Packages.luaepnf
- lua53Packages.luaevent
- lua53Packages.luaexpat
- lua53Packages.luaffi
- lua53Packages.luafilesystem
- lua53Packages.lualdap
- lua53Packages.lualogging
- lua53Packages.luaossl
- lua53Packages.luaposix
- lua53Packages.luarepl
- lua53Packages.luasec
- lua53Packages.luasocket
- lua53Packages.luasql-sqlite3
- lua53Packages.luassert
- lua53Packages.luasystem
- lua53Packages.luaunbound
- lua53Packages.luaunit
- lua53Packages.luautf8
- lua53Packages.luazip
- lua53Packages.lush-nvim
- lua53Packages.luuid
- lua53Packages.luv
- lua53Packages.lyaml
- lua53Packages.markdown
- lua53Packages.mediator_lua
- lua53Packages.moonscript
- lua53Packages.mpack
- lua53Packages.nvim-client
- lua53Packages.nvim-cmp
- lua53Packages.penlight
- lua53Packages.plenary-nvim
- lua53Packages.rapidjson
- lua53Packages.readline
- lua53Packages.rest-nvim
- lua53Packages.say
- lua53Packages.serpent
- lua53Packages.sqlite
- lua53Packages.std-_debug
- lua53Packages.std-normalize
- lua53Packages.stdlib
- lua53Packages.teal-language-server
- lua53Packages.tl
- lua53Packages.vstruct
- lua53Packages.vusted
- lua54Packages.argparse
- lua54Packages.basexx
- lua54Packages.binaryheap
- lua54Packages.busted
- lua54Packages.cassowary
- lua54Packages.cjson
- lua54Packages.cldr
- lua54Packages.cosmo
- lua54Packages.coxpcall
- lua54Packages.cyrussasl
- lua54Packages.digestif
- lua54Packages.dkjson
- lua54Packages.fennel
- lua54Packages.fifo
- lua54Packages.fluent
- lua54Packages.inspect
- lua54Packages.jsregexp
- lua54Packages.ldbus
- lua54Packages.linenoise
- lua54Packages.lmathx
- lua54Packages.lmpfrlib
- lua54Packages.loadkit
- lua54Packages.lpeg
- lua54Packages.lpeg_patterns
- lua54Packages.lpeglabel
- lua54Packages.lrexlib-gnu
- lua54Packages.lrexlib-pcre
- lua54Packages.lrexlib-posix
- lua54Packages.lua-cmsgpack
- lua54Packages.lua-curl
- lua54Packages.lua-iconv
- lua54Packages.lua-messagepack
- lua54Packages.lua-protobuf
- lua54Packages.lua-resty-http
- lua54Packages.lua-resty-jwt
- lua54Packages.lua-resty-openssl
- lua54Packages.lua-term
- lua54Packages.lua-toml
- lua54Packages.lua-yajl
- lua54Packages.lua_cliargs
- lua54Packages.luacheck
- lua54Packages.luacov
- lua54Packages.luaepnf
- lua54Packages.luaexpat
- lua54Packages.luafilesystem
- lua54Packages.lualdap
- lua54Packages.lualogging
- lua54Packages.luaossl
- lua54Packages.luarepl
- lua54Packages.luasec
- lua54Packages.luasocket
- lua54Packages.luasql-sqlite3
- lua54Packages.luassert
- lua54Packages.luasystem
- lua54Packages.luaunbound
- lua54Packages.luaunit
- lua54Packages.luautf8
- lua54Packages.luv
- lua54Packages.lyaml
- lua54Packages.mediator_lua
- lua54Packages.moonscript
- lua54Packages.mpack
- lua54Packages.nvim-client
- lua54Packages.penlight
- lua54Packages.rapidjson
- lua54Packages.say
- lua54Packages.serpent
- lua54Packages.std-_debug
- lua54Packages.std-normalize
- lua54Packages.stdlib
- lua54Packages.vusted
- luajitPackages.alt-getopt
- luajitPackages.argparse
- luajitPackages.basexx
- luajitPackages.binaryheap
- luajitPackages.bit32
- luajitPackages.busted
- luajitPackages.cassowary
- luajitPackages.cjson
- luajitPackages.cldr
- luajitPackages.compat53
- luajitPackages.cosmo
- luajitPackages.coxpcall
- luajitPackages.cqueues
- luajitPackages.cyan
- luajitPackages.cyrussasl
- luajitPackages.dkjson
- luajitPackages.fennel
- luajitPackages.fifo
- luajitPackages.fluent
- luajitPackages.gitsigns-nvim
- luajitPackages.haskell-tools-nvim
- luajitPackages.http
- luajitPackages.inspect
- luajitPackages.jsregexp
- luajitPackages.ldbus
- luajitPackages.ldoc
- luajitPackages.lgi
- luajitPackages.linenoise
- luajitPackages.ljsyscall
- luajitPackages.lmathx
- luajitPackages.loadkit
- luajitPackages.lpeg
- luajitPackages.lpeg_patterns
- luajitPackages.lpeglabel
- luajitPackages.lpty
- luajitPackages.lrexlib-gnu
- luajitPackages.lrexlib-pcre
- luajitPackages.lrexlib-posix
- luajitPackages.lua-cmsgpack
- luajitPackages.lua-curl
- luajitPackages.lua-iconv
- luajitPackages.lua-lsp
- luajitPackages.lua-messagepack
- luajitPackages.lua-protobuf
- luajitPackages.lua-resty-http
- luajitPackages.lua-resty-jwt
- luajitPackages.lua-resty-openssl
- luajitPackages.lua-subprocess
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
- luajitPackages.luaepnf
- luajitPackages.luaevent
- luajitPackages.luaexpat
- luajitPackages.luafilesystem
- luajitPackages.lualdap
- luajitPackages.lualogging
- luajitPackages.luaossl
- luajitPackages.luaposix
- luajitPackages.luarepl
- luajitPackages.luasec
- luajitPackages.luasocket
- luajitPackages.luasql-sqlite3
- luajitPackages.luassert
- luajitPackages.luasystem
- luajitPackages.luaunbound
- luajitPackages.luaunit
- luajitPackages.luautf8
- luajitPackages.luazip
- luajitPackages.lush-nvim
- luajitPackages.luuid
- luajitPackages.luv
- luajitPackages.lyaml
- luajitPackages.markdown
- luajitPackages.mediator_lua
- luajitPackages.moonscript
- luajitPackages.mpack
- luajitPackages.nfd
- luajitPackages.nvim-client
- luajitPackages.nvim-cmp
- luajitPackages.penlight
- luajitPackages.plenary-nvim
- luajitPackages.rapidjson
- luajitPackages.readline
- luajitPackages.rest-nvim
- luajitPackages.say
- luajitPackages.serpent
- luajitPackages.sqlite
- luajitPackages.std-_debug
- luajitPackages.std-normalize
- luajitPackages.stdlib
- luajitPackages.teal-language-server
- luajitPackages.telescope-manix
- luajitPackages.telescope-nvim
- luajitPackages.tl
- luajitPackages.vstruct
- luajitPackages.vusted

Manually checked out those 5 failing packages for lua 5.4 on top of current master and they fail too. See:

  `nix build nixpkgs/master\#lua54Packages.bit32` (highest supported lua is 5.3)
<pre>
       > Missing dependencies for bit32 5.3.0-1:
       >    lua >= 5.1, <= 5.3 (not installed)
       >
       > bit32 5.3.0-1 depends on lua >= 5.1, <= 5.3 (not installed)
       >
       > Error: Could not satisfy dependency lua >= 5.1, <= 5.3: Rock lua 5.4-1 is already provided by VM or via 'rocks_provided' in the config file.
  </pre>

  `nix build nixpkgs/master\#lua54Packages.lgi` (sources not compatible with lua 5.4)
<pre>
callable.c: In function 'closure_callback':
callable.c:1237:13: error: too few arguments to function 'lua_resume'
 1237 |       res = lua_resume (L, NULL, npos);
      |             ^~~~~~~~~~
In file included from lgi.h:11,
                 from callable.c:12:
/nix/store/m29gj0xgm2lf9rmqhiz4m2cblshc8h5x-lua-5.4.4/include/lua.h:300:15: note: declared here
  300 | LUA_API int  (lua_resume)     (lua_State *L, lua_State *from, int narg,
      |               ^~~~~~~~~~
make[1]: *** [Makefile:63: callable.o] Error 1
  </pre>

  `nix build nixpkgs/master\#lua54Packages.lpty` (expects lua 5.3 at most)
<pre>
       > Missing dependencies for lpty 1.2.2-1:
       >    lua >= 5.1, <= 5.3 (not installed)
       >
       > lpty 1.2.2-1 depends on lua >= 5.1, <= 5.3 (not installed)
       >
       > Error: Could not satisfy dependency lua >= 5.1, <= 5.3: Rock lua 5.4-1 is already provided by VM or via 'rocks_provided' in the config file.
  </pre>

  `nix build nixpkgs/master\#lua54Packages.lua-subprocess` (also expects max lua 5.3)
<pre>
       > Missing dependencies for subprocess scm-1:
       >    lua >= 5.1, <= 5.3 (not installed)
       >
       > subprocess scm-1 depends on lua >= 5.1, <= 5.3 (not installed)
       >
       > Error: Could not satisfy dependency lua >= 5.1, <= 5.3: Rock lua 5.4-1 is already provided by VM or via 'rocks_provided' in the config file.
  </pre>

  `nix build nixpkgs/master\#lua54Packages.vstruct` (also expects lua 5.3 at most)
<pre>
       > Missing dependencies for vstruct 2.1.1-1:
       >    lua >= 5.1, <= 5.3 (not installed)
       >
       > vstruct 2.1.1-1 depends on lua >= 5.1, <= 5.3 (not installed)
       >
       > Error: Could not satisfy dependency lua >= 5.1, <= 5.3: Rock lua 5.4-1 is already provided by VM or via 'rocks_provided' in the config file.
  </pre>
