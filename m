From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: luaposix fails to build: required symbol 'socket' not found in any of libc, libsocket
Date: Wed, 09 Sep 2020 12:29:54 +0000
Message-ID: <97535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97535
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`luaPackages.luaposix` fails to build on my unstable NixOS system:
```
[...]
installing

/nix/store/1az3yyk5lybrzlnjqig5qkk8wkryg2jj-lua-5.2.4/bin/lua build-aux/luke package="luaposix" version="34.1.1" PREFIX="/nix/store/m5m2yfh2j9jbm8ja7q81p5gzyi90na25-lua5.2-luaposix-34.1.1-1/luaposix-34.1.1-1-rocks/luaposix/34.1.1-1" LUA="/nix/store/1az3yyk5lybrzlnjqig5qkk8wkryg2jj-lua-5.2.4/bin/lua" LUA_INCDIR="/nix/store/1az3yyk5lybrzlnjqig5qkk8wkryg2jj-lua-5.2.4/include" CFLAGS="-O2 -fPIC" LIBFLAG="-shared" LIB_EXTENSION="so" OBJ_EXTENSION="o" INST_LIBDIR="/nix/store/m5m2yfh2j9jbm8ja7q81p5gzyi90na25-lua5.2-luaposix-34.1.1-1/luaposix-34.1.1-1-rocks/luaposix/34.1.1-1/lib" INST_LUADIR="/nix/store/m5m2yfh2j9jbm8ja7q81p5gzyi90na25-lua5.2-luaposix-34.1.1-1/luaposix-34.1.1-1-rocks/luaposix/34.1.1-1/lua"
luke: fatal: required symbol 'socket' not found in any of libc, libsocket

Error: Build error: Failed building.
note: keeping build directory '/tmp/nix-build-lua5.2-luaposix-34.1.1-1.drv-1'
builder for '/nix/store/91yrg1mqdnjc36rniqf4vphd1nsr6c18-lua5.2-luaposix-34.1.1-1.drv' failed with exit code 1
error: build of '/nix/store/91yrg1mqdnjc36rniqf4vphd1nsr6c18-lua5.2-luaposix-34.1.1-1.drv' failed
```

**Notify maintainers**

@lblasc @vyp 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.6, NixOS, 20.09.git.678a48deaa1 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre242769.61525137fd1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: luaPackages.luaposix
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97535
