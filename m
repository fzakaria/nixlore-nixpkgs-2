From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refactor: clean up neovim file
Date: Sun, 01 Oct 2023 18:54:07 +0000
Message-ID: <258407.c1742167687@nixpkgs.nixlore.dev>
In-Reply-To: <258407@nixpkgs.nixlore.dev>
References: <258407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258407#issuecomment-1742167687
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

have you tried building the package beforehand ?
I get
```
$ nix build .#neovim-unwrapped
       >         no file '/nix/store/vn7d5ds1c5h2800fl3zp6pfgjbvcnxbc-luajit-2.1.1693350652-env/lib/lua/5.1/mpack.so'
       > stack traceback:
       >         [C]: at 0x0045ee50
       >     [C]: at 0x004062d0
       > -- [/nix/store/vn7d5ds1c5h2800fl3zp6pfgjbvcnxbc-luajit-2.1.1693350652-env/bin/luajit] The 'mpack' lua package is required for building Neovim
       > CMake Error at CMakeLists.txt:191 (message):
       >   Failed to find a Lua 5.1-compatible interpreter
       ```
