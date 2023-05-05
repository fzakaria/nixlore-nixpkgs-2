From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tests.cc-multilib-clang fails
Date: Fri, 05 May 2023 20:52:59 +0000
Message-ID: <221891.c1536768358@nixpkgs.nixlore.dev>
In-Reply-To: <221891@nixpkgs.nixlore.dev>
References: <221891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221891#issuecomment-1536768358
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the error has changed to

```
cc-multilib-test> checking whether compiler builds valid C binaries...
/nix/store/ybw485608d7f1yv1v071j2052q64mvla-binutils-2.40/bin/ld: cannot find -lgcc_s: No such file or directory
cc-multilib-test> clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```

@amjoseph-nixpkgs any ideas?

perhaps a issue here
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/llvm/multi.nix
