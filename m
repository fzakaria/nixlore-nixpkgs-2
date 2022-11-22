From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam-reattach: init at 1.3
Date: Tue, 22 Nov 2022 11:41:41 +0000
Message-ID: <178894.c1323537941@nixpkgs.nixlore.dev>
In-Reply-To: <178894@nixpkgs.nixlore.dev>
References: <178894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178894#issuecomment-1323537941
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> -- Build files have been written to: /tmp/nix-build-pam_reattach-1.3.drv-0/source/build
> cmake: enabled parallel building
> building
> build flags: -j1 SHELL=/nix/store/1bsjl5incfnszv7scdh4d02sh45vw2w1-bash-5.1-p16/bin/bash
> [ 16%] Building C object CMakeFiles/reattach.dir/src/reattach.c.o
> In file included from /tmp/nix-build-pam_reattach-1.3.drv-0/source/src/reattach.c:26:
> /tmp/nix-build-pam_reattach-1.3.drv-0/source/src/xpc.h:29:10: fatal error: 'xpc/xpc.h' file not found
> #include <xpc/xpc.h>
>          ^~~~~~~~~~~
> 1 error generated.
> make[2]: *** [CMakeFiles/reattach.dir/build.make:76: CMakeFiles/reattach.dir/src/reattach.c.o] Error 1
> make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/reattach.dir/all] Error 2
> make: *** [Makefile:136: all] Error 2
> ```
Should work now. At least I could build it successfully under both platforms.
If there are any improvements regarding the expressions, please let me know.
