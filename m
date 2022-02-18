From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mudlet: 4.12.0 -> 4.15.1
Date: Fri, 18 Feb 2022 10:09:07 +0000
Message-ID: <159587.c1044268539@nixpkgs.nixlore.dev>
In-Reply-To: <159587@nixpkgs.nixlore.dev>
References: <159587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159587#issuecomment-1044268539
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the build, starting avalon:
```
[ ERROR ] - Cannot find Lua module sqlite3.
            Lua error: error loading module 'luasql.sqlite3' from file 
'/nix/store/qcvmfvvxf0grjg7h7a89fvwrmkqsw7xk-lua-5.1.5-env/lib/lua/5.1/luasql/sqlite3.so':
                    /nix/store/qcvmfvvxf0grjg7h7a89fvwrmkqsw7xk-lua-5.1.5-env/lib/lua/5.
1/luasql/sqlite3.so: undefined symbol: lua_isinteger
            Database support will not be available.
```

Don't know where that's coming from now. @teto is that a common issue we have with the wrappers? The other modules seem to load fine.

Otherwise lgtm and this issue shouldn't block the merge here. It's a pretty minor one and we really should update mudlet.
