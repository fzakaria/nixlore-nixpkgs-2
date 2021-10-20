From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luaPackages.lgi fails to find cairo
Date: Wed, 20 Oct 2021 08:05:27 +0000
Message-ID: <139159.c947426653@nixpkgs.nixlore.dev>
In-Reply-To: <139159@nixpkgs.nixlore.dev>
References: <139159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139159#issuecomment-947426653
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly no. The error still persists:
```
×  nix run
warning: Git tree '/home/pinpox/code/github.com/pinpox/wallpaper-generator' is dirty

(process:2798810): GLib-GObject-WARNING **: 10:04:36.263: cannot retrieve class for invalid (unclassed) type '<invalid>'

(process:2798810): GLib-GObject-WARNING **: 10:04:36.265: cannot retrieve class for invalid (unclassed) type '<invalid>'
/nix/store/pl60bqsgp9klgf2aqzgv24pdzwdynysc-lua-5.2.4/bin/lua: ...1ac2yj52607kpqs9-lua-5.2.4-env/share/lua/5.2/lgi/ffi.lua:84: bad argument #1 to 'cast' (lgi.record expected, got nil)
stack traceback:
        [C]: in function 'cast'
        ...1ac2yj52607kpqs9-lua-5.2.4-env/share/lua/5.2/lgi/ffi.lua:84: in function 'load_enum'
        ...kpqs9-lua-5.2.4-env/share/lua/5.2/lgi/override/cairo.lua:45: in main chunk
        [C]: in function 'require'
        ...52607kpqs9-lua-5.2.4-env/share/lua/5.2/lgi/namespace.lua:183: in function <...52607kpqs9-lua-5.2.4-env/share/lua/5.2/lgi/namespace.lua:155>
        (...tail calls...)
        ...wallpaper-generator-1.0/bin/.wallpaper-generator-wrapped:4: in main chunk
        [C]: in ?
```
