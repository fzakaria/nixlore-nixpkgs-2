From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amd-blis: 3.0 -> 4.0
Date: Thu, 05 Oct 2023 20:03:20 +0000
Message-ID: <227934.c1749567247@nixpkgs.nixlore.dev>
In-Reply-To: <227934@nixpkgs.nixlore.dev>
References: <227934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227934#issuecomment-1749567247
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

amd-libflame failed to build

after the current staging-next is merged it'll start to fail on master with

```
install: cannot create regular file '/nix/store/-amd-libflame-3.0/include/FLAME.h': File exists
make: *** [Makefile:720: /nix/store/-amd-libflame-3.0/include/lapacke_mangling.h] Error 1
make: *** Waiting for unfinished jobs....
install: cannot create regular file '/nix/store/-amd-libflame-3.0/include/libflame.hh': File exists
install: Installing symlink libflame.so into /nix/9siqm0-amd-libflame-3.0/lib/
cannot change permissions of '/nix/store/-amd-libflame-3.0/include/libflame.hh': No such file or directory
install: cannot create regular file '/nix/store/-amd-libflame-3.0/include/libflame_interface.hh': File exists
install: cannot create regular file '/nix/store/-amd-libflame-3.0/include/lapacke_mangling.h': File exists
make: *** [Makefile:720: /nix/store/-amd-libflame-3.0/include/lapacke.h] Error 1
make: *** [Makefile:720: /nix/store/-amd-libflame-3.0/include/lapack.h] Error 1
make: *** [Makefile:720: /nix/store/-amd-libflame-3.0/include/FLAME.h] Error 1
```

Going to mark it broken on staging-next
