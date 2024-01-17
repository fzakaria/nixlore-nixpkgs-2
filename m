From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim.rubyEnv: fix cross
Date: Wed, 17 Jan 2024 17:24:12 +0000
Message-ID: <245477.c1896265097@nixpkgs.nixlore.dev>
In-Reply-To: <245477@nixpkgs.nixlore.dev>
References: <245477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245477#issuecomment-1896265097
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also failing for armv6l:
```
[ 92%] Building C object src/nvim/CMakeFiles/nvim.dir/__/mpack/object.c.o
[ 92%] Building C object src/nvim/CMakeFiles/nvim.dir/__/mpack/rpc.c.o
[ 92%] Building C object src/nvim/CMakeFiles/nvim.dir/__/xdiff/xdiffi.c.o
[ 92%] Building C object src/nvim/CMakeFiles/nvim.dir/__/xdiff/xemit.c.o
[ 92%] Building C object src/nvim/CMakeFiles/nvim.dir/__/xdiff/xhistogram.c.o
[ 92%] Building C object src/nvim/CMakeFiles/nvim.dir/__/xdiff/xprepare.c.o
[ 92%] Building C object src/nvim/CMakeFiles/nvim.dir/__/xdiff/xpatience.c.o
[ 92%] Building C object src/nvim/CMakeFiles/nvim.dir/__/xdiff/xutils.c.o
[ 92%] Linking C executable ../../bin/nvim
[ 92%] Built target nvim
[ 92%] Generating syntax/vim/generated.vim
[ 92%] Generating nvim.pot
[ 92%] Generating pack/dist/opt/vimball/doc/tags
[ 92%] Generating pack/dist/opt/matchit/doc/tags
[ 92%] Generating doc/tags
vim/_init_packages.lua: cannot load incompatible bytecode
stack traceback:
        [C]: at 0x001dfcd4
        [C]: at 0x40915e50
E970: Failed to initialize builtin lua modules
make[2]: *** [src/nvim/po/CMakeFiles/translations.dir/build.make:415: src/nvim/po/nvim.pot] Error 1
make[1]: *** [CMakeFiles/Makefile2:2429: src/nvim/po/CMakeFiles/translations.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
vim/_init_packages.lua: cannot load incompatible bytecode
stack traceback:
        [C]: at 0x001dfcd4
        [C]: at 0x40915e50
E970: Failed to initialize builtin lua modules
make[2]: *** [runtime/CMakeFiles/runtime.dir/build.make:83: runtime/pack/dist/opt/matchit/doc/tags] Error 1
make[2]: *** Waiting for unfinished jobs....
vim/_init_packages.lua: cannot load incompatible bytecode
stack traceback:
        [C]: at 0x001dfcd4
        [C]: at 0x40915e50
E970: Failed to initialize builtin lua modules
vim/_init_packages.lua: cannot load incompatible bytecode
stack traceback:
        [C]: at 0x001dfcd4
        [C]: at 0x40915e50
E970: Failed to initialize builtin lua modules
make[2]: *** [runtime/CMakeFiles/runtime.dir/build.make:78: runtime/doc/tags] Error 1
make[2]: *** [runtime/CMakeFiles/runtime.dir/build.make:88: runtime/pack/dist/opt/vimball/doc/tags] Error 1
make[1]: *** [CMakeFiles/Makefile2:2538: runtime/CMakeFiles/runtime.dir/all] Error 2
make: *** [Makefile:156: all] Error 2
```
