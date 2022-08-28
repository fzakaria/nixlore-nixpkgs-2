From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mudlet: 4.15.1 -> 4.16.0
Date: Sun, 28 Aug 2022 13:28:25 +0000
Message-ID: <183665.c1229457305@nixpkgs.nixlore.dev>
In-Reply-To: <183665@nixpkgs.nixlore.dev>
References: <183665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183665#issuecomment-1229457305
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When starting the program, the console log prints following info
```
[ ERROR ] - Cannot find Lua module sqlite3.
            Lua error: error loading module 'luasql.sqlite3' from file 
'/nix/store/i5qp2qp6vl556whcyc6raxrrq24fy5w8-lua-5.1.5-env/lib/lua/5.1/luasql/sqlite3.so':
                    /nix/store/i5qp2qp6vl556whcyc6raxrrq24fy5w8-lua-5.1.5-env/lib/lua/5.
1/luasql/sqlite3.so: undefined symbol: lua_isinteger
            Database support will not be available.
```
@pstn
