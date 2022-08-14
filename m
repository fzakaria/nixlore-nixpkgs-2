From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] randomx: 1.1.9 -> 1.1.10
Date: Sun, 14 Aug 2022 08:27:23 +0000
Message-ID: <186502.c1214310441@nixpkgs.nixlore.dev>
In-Reply-To: <186502@nixpkgs.nixlore.dev>
References: <186502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186502#issuecomment-1214310441
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on darwin intel fails with:
```
/tmp/nix-build-randomX-1.1.10.drv-0/source/src/virtual_memory.cpp:118:2: error: use of undeclared identifier 'pthread_jit_write_protect_np'
        pthread_jit_write_protect_np(false);
        ^
/tmp/nix-build-randomX-1.1.10.drv-0/source/src/virtual_memory.cpp:138:2: error: use of undeclared identifier 'pthread_jit_write_protect_np'
        pthread_jit_write_protect_np(false);
        ^
/tmp/nix-build-randomX-1.1.10.drv-0/source/src/virtual_memory.cpp:146:2: error: use of undeclared identifier 'pthread_jit_write_protect_np'
        pthread_jit_write_protect_np(true);
        ^
3 errors generated.
make[2]: *** [CMakeFiles/randomx.dir/build.make:188: CMakeFiles/randomx.dir/src/virtual_memory.cpp.o] Error 1
```
