From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: v8 fails to build on darwin
Date: Sun, 13 Feb 2022 23:38:51 +0000
Message-ID: <158076.c1038477532@nixpkgs.nixlore.dev>
In-Reply-To: <158076@nixpkgs.nixlore.dev>
References: <158076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158076#issuecomment-1038477532
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `NIX_DEBUG` something adjacent seems to break so I don't even get to the LINK stage:
```
../../../../../../nix/store/8d4x83q2l01szzcb4azp2lns0yna0yw8-llvmCcAndBintools/bin/clang++: /nix/store/z6rd8wq02azalrlm2m5k08iy53klg624-bash-5.1-p12/bin/bash: bad interpreter: No such file or directory
```
but:
```
$ ls -la /nix/store/z6rd8wq02azalrlm2m5k08iy53klg624-bash-5.1-p12/bin/bash
-r-xr-xr-x  1 root  nixbld  839536  1 Jan  1970 /nix/store/z6rd8wq02azalrlm2m5k08iy53klg624-bash-5.1-p12/bin/bash
```
trying other things...
