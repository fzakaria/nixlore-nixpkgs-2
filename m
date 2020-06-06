From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lyaml: init at 6.2.5-1, update almost all luarocks generated packages
Date: Sat, 06 Jun 2020 14:21:20 +0000
Message-ID: <89632.c640068508@nixpkgs.nixlore.dev>
In-Reply-To: <89632@nixpkgs.nixlore.dev>
References: <89632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89632#issuecomment-640068508
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builds look ok but at runtime there may be issues. I will merge anyway. 
```
100 packages built:
awesome gnvim knot-resolver lua51Packages.argparse lua51Packages.busted lua51Packages.cassowary lua51Packages.cqueues lua51Packages.http lua51Packages.ldoc lua51Packages.lpeglabel lua51Packages.lua-lsp lua51Packages.lua-messagepack lua51Packages.luacheck lua51Packages.luacov lua51Packages.luaposix lua51Packages.luasec lua51Packages.luasql-sqlite3 lua51Packages.luassert lua51Packages.luautf8 lua51Packages.lyaml lua51Packages.mpack lua51Packages.nvim-client lua51Packages.penlight lua51Packages.pulseaudio lua51Packages.rapidjson lua51Packages.std_normalize luaPackages.argparse luaPackages.busted luaPackages.cassowary luaPackages.cqueues luaPackages.http luaPackages.ldoc luaPackages.lpeglabel luaPackages.lua-lsp luaPackages.lua-messagepack luaPackages.luacheck luaPackages.luacov luaPackages.luaposix luaPackages.luasec luaPackages.luasql-sqlite3 luaPackages.luassert luaPackages.luautf8 luaPackages.lyaml luaPackages.mpack luaPackages.nvim-client luaPackages.penlight luaPackages.pulseaudio luaPackages.rapidjson luaPackages.std_normalize lua53Packages.argparse lua53Packages.busted lua53Packages.cassowary lua53Packages.cqueues lua53Packages.http lua53Packages.ldoc lua53Packages.lpeglabel lua53Packages.lua-lsp lua53Packages.lua-messagepack lua53Packages.luacheck lua53Packages.luacov lua53Packages.luaposix lua53Packages.luasec lua53Packages.luasql-sqlite3 lua53Packages.luassert lua53Packages.luautf8 lua53Packages.lyaml lua53Packages.mpack lua53Packages.nvim-client lua53Packages.penlight lua53Packages.pulseaudio lua53Packages.rapidjson lua53Packages.std_normalize luajitPackages.argparse luajitPackages.busted luajitPackages.cassowary luajitPackages.cqueues luajitPackages.http luajitPackages.ldoc luajitPackages.lpeglabel luajitPackages.lua-lsp luajitPackages.lua-messagepack luajitPackages.luacheck luajitPackages.luacov luajitPackages.luaposix luajitPackages.luasec luajitPackages.luasql-sqlite3 luajitPackages.luassert luajitPackages.luautf8 luajitPackages.lyaml luajitPackages.mpack luajitPackages.nvim-client luajitPackages.penlight luajitPackages.pulseaudio luajitPackages.rapidjson luajitPackages.std_normalize mudlet neovim-qt neovim-unwrapped prosody sile
```

I will try to update the lua documentation https://github.com/NixOS/nixpkgs/pull/55302 this WE.
