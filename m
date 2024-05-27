From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luaPackages.lgi fails to find cairo
Date: Mon, 27 May 2024 10:40:09 +0000
Message-ID: <139159.c2133195242@nixpkgs.nixlore.dev>
In-Reply-To: <139159@nixpkgs.nixlore.dev>
References: <139159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139159#issuecomment-2133195242
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure it is the same problem, havn't touched the code in a while. But after updating the flake.lock file, I get this error now from the software that I was trying to run:
```
❯ nix run 'github:pinpox/wallpaper-generator' 
/nix/store/f4kccbmzw55jcx17kjjaa05v8kmxz5v6-lua-5.2.4/bin/lua: ...4iqw50kc3xsmh8dz-lua-5.2.4-env/share/lua/5.2/lgi/ffi.lua:31: attempt to index local 'gobject' (a boolean value)
stack traceback:
	...4iqw50kc3xsmh8dz-lua-5.2.4-env/share/lua/5.2/lgi/ffi.lua:31: in main chunk
	[C]: in function 'require'
	...qw50kc3xsmh8dz-lua-5.2.4-env/share/lua/5.2/lgi/class.lua:21: in main chunk
	[C]: in function 'require'
	...kc3xsmh8dz-lua-5.2.4-env/share/lua/5.2/lgi/namespace.lua:18: in main chunk
	[C]: in function 'require'
	...iqw50kc3xsmh8dz-lua-5.2.4-env/share/lua/5.2/lgi/init.lua:47: in main chunk
	[C]: in function 'require'
	...vk324iqw50kc3xsmh8dz-lua-5.2.4-env/share/lua/5.2/lgi.lua:19: in main chunk
	[C]: in function 'require'
	...wallpaper-generator-1.0/bin/.wallpaper-generator-wrapped:2: in main chunk
	[C]: in ?
```
I'm not sure it is the same problem though, maybe you know what is missing or if the error is related.
