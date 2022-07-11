From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Install nvidia-driver libraries needed by Proton to support DLSS
Date: Mon, 11 Jul 2022 03:27:15 +0000
Message-ID: <179355.c1179925261@nixpkgs.nixlore.dev>
In-Reply-To: <179355@nixpkgs.nixlore.dev>
References: <179355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179355#issuecomment-1179925261
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build error on the main branch on NixOS x86_64:

```
  LD [M]  /build/NVIDIA-Linux-x86_64-515.57/kernel/nvidia-peermem.ko
make[2]: Leaving directory '/nix/store/njy477ay5zhqwy63y3y1x2vbhla0i63l-linux-5.18.10-dev/lib/modules/5.18.10-hardened1/build'
make[1]: Leaving directory '/nix/store/njy477ay5zhqwy63y3y1x2vbhla0i63l-linux-5.18.10-dev/lib/modules/5.18.10-hardened1/source'
installing
install: cannot create regular file '/nix/store/l484792a8pn4pxyhx6w1z9qngmljpvl1-nvidia-x11-515.57-5.18.10-lib32/lib/nvidia/wine/': Not a directory
error: builder for '/nix/store/bqixlhhcgr5rxj9fxr0h28icagkinhql-nvidia-x11-515.57-5.18.10.drv' failed with exit code 1
(use '--show-trace' to show detailed location information)
```
