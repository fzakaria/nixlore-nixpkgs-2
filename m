From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add lua plugins
Date: Wed, 07 Sep 2022 22:27:54 +0000
Message-ID: <190067.c1239971241@nixpkgs.nixlore.dev>
In-Reply-To: <190067@nixpkgs.nixlore.dev>
References: <190067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190067#issuecomment-1239971241
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like I need to fix rest.nvim's rockspec :'(
```
luarocks install rest.nvim --tree /tmp
Warning: Lua 5.1 interpreter not found at lua

Modules may not install with the correct configurations. You may want to configure the path prefix to your build of Lua 5.1 using

   luarocks config --local lua_dir <your-lua-prefix>

sh: line 1: lua/lua: No such file or directory
Installing https://luarocks.org/rest.nvim-0.1-1.rockspec

Error: Error fetching file: Failed downloading http://github.com/rest-nvim/rest.nvim/archive/v0.1.zip - failed downloading http://github.com/rest-nvim/rest.nvim/archive/v0.1.zip
```
