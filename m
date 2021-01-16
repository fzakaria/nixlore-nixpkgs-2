From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages: update most generated packages
Date: Sat, 16 Jan 2021 10:46:21 +0000
Message-ID: <109487.c761542725@nixpkgs.nixlore.dev>
In-Reply-To: <109487@nixpkgs.nixlore.dev>
References: <109487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109487#issuecomment-761542725
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109487` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

10 packages marked as broken and skipped:

- lua51Packages.digestif
- lua51Packages.lrexlib-posix
- lua52Packages.digestif
- lua52Packages.lrexlib-posix
- lua53Packages.lrexlib-posix
- luaPackages.digestif
- luaPackages.lrexlib-posix
- luajitPackages.digestif
- luajitPackages.lrexlib-posix
- sile

  5 packages failed to build and are new build failures:

- lua51Packages.luaposix: log https://termbin.com/2ukm <https://termbin.com/2ukm>
- lua51Packages.readline: log was empty
- luajitPackages.luaposix: log https://termbin.com/h12y <https://termbin.com/h12y>
- luajitPackages.readline: log was empty
- nvimpager: log https://termbin.com/dhyq <https://termbin.com/dhyq>

106 packages built:

- knot-resolver
- lua51Packages.argparse
- lua51Packages.bit32
- lua51Packages.busted
- lua51Packages.cassowary
- lua51Packages.compat53
- lua51Packages.cqueues
- lua51Packages.http
- lua51Packages.ldoc
- lua51Packages.lrexlib-gnu
- lua51Packages.lrexlib-pcre
- lua51Packages.lua-lsp
- lua51Packages.lua-resty-openidc
- lua51Packages.lua-resty-session
- lua51Packages.lua-zlib
- lua51Packages.luacheck
- lua51Packages.luacov
- lua51Packages.luadoc
- lua51Packages.luaepnf
- lua51Packages.lualogging
- lua51Packages.luaossl
- lua51Packages.luasql-sqlite3
- lua51Packages.luautf8
- lua51Packages.lyaml
- lua51Packages.penlight
- lua51Packages.vstruct
- luaPackages.argparse (lua52Packages.argparse)
- luaPackages.bit32 (lua52Packages.bit32)
- luaPackages.busted (lua52Packages.busted)
- luaPackages.cassowary (lua52Packages.cassowary)
- luaPackages.compat53 (lua52Packages.compat53)
- luaPackages.cqueues (lua52Packages.cqueues)
- luaPackages.http (lua52Packages.http)
- luaPackages.ldoc (lua52Packages.ldoc)
- luaPackages.lrexlib-gnu (lua52Packages.lrexlib-gnu)
- luaPackages.lrexlib-pcre (lua52Packages.lrexlib-pcre)
- luaPackages.lua-lsp (lua52Packages.lua-lsp)
- luaPackages.lua-resty-openidc (lua52Packages.lua-resty-openidc)
- luaPackages.lua-resty-session (lua52Packages.lua-resty-session)
- luaPackages.lua-zlib (lua52Packages.lua-zlib)
- luaPackages.luacheck (lua52Packages.luacheck)
- luaPackages.luacov (lua52Packages.luacov)
- luaPackages.luadoc (lua52Packages.luadoc)
- luaPackages.luaepnf (lua52Packages.luaepnf)
- luaPackages.lualogging (lua52Packages.lualogging)
- luaPackages.luaossl (lua52Packages.luaossl)
- luaPackages.luaposix (lua52Packages.luaposix)
- luaPackages.luasql-sqlite3 (lua52Packages.luasql-sqlite3)
- luaPackages.luautf8 (lua52Packages.luautf8)
- luaPackages.lyaml (lua52Packages.lyaml)
- luaPackages.penlight (lua52Packages.penlight)
- luaPackages.readline (lua52Packages.readline)
- luaPackages.vstruct (lua52Packages.vstruct)
- lua53Packages.argparse
- lua53Packages.bit32
- lua53Packages.busted
- lua53Packages.cassowary
- lua53Packages.compat53
- lua53Packages.cqueues
- lua53Packages.digestif
- lua53Packages.http
- lua53Packages.ldoc
- lua53Packages.lrexlib-gnu
- lua53Packages.lrexlib-pcre
- lua53Packages.lua-lsp
- lua53Packages.lua-resty-openidc
- lua53Packages.lua-resty-session
- lua53Packages.lua-zlib
- lua53Packages.luacheck
- lua53Packages.luacov
- lua53Packages.luadoc
- lua53Packages.luaepnf
- lua53Packages.lualogging
- lua53Packages.luaossl
- lua53Packages.luaposix
- lua53Packages.luasql-sqlite3
- lua53Packages.luautf8
- lua53Packages.lyaml
- lua53Packages.penlight
- lua53Packages.readline
- lua53Packages.vstruct
- luajitPackages.argparse
- luajitPackages.bit32
- luajitPackages.busted
- luajitPackages.cassowary
- luajitPackages.compat53
- luajitPackages.cqueues
- luajitPackages.http
- luajitPackages.ldoc
- luajitPackages.lrexlib-gnu
- luajitPackages.lrexlib-pcre
- luajitPackages.lua-lsp
- luajitPackages.lua-resty-openidc
- luajitPackages.lua-resty-session
- luajitPackages.lua-zlib
- luajitPackages.luacheck
- luajitPackages.luacov
- luajitPackages.luadoc
- luajitPackages.luaepnf
- luajitPackages.lualogging
- luajitPackages.luaossl
- luajitPackages.luasql-sqlite3
- luajitPackages.luautf8
- luajitPackages.lyaml
- luajitPackages.penlight
- luajitPackages.vstruct
