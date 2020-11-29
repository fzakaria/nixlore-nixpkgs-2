From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.blis: 0.7.2 -> 0.7.3
Date: Sun, 29 Nov 2020 07:42:57 +0000
Message-ID: <105327.c735356512@nixpkgs.nixlore.dev>
In-Reply-To: <105327@nixpkgs.nixlore.dev>
References: <105327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105327#issuecomment-735356512
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think openblas likes my 128 cores

```
  Setting up data for gemm. 1000 iters,  nO=384 nI=384 batch_size=2000
  Blis gemm...
  Total: 11032014.6484375
  5.18 seconds
  Numpy (lapack) gemm...
  BLAS : Program is Terminated. Because you tried to allocate too many memory regions.
  BLAS : Program is Terminated. Because you tried to allocate too many memory regions.
  /nix/store/xpc8bwik5ksb21if0viwmvz13rns3kld-setuptools-check-hook/nix-support/setup-hook: line 4:  9565 Segmentation fault      (core dumped) /nix/store/5aq2ix4vmk8bxs20ddqi48vc4bnk8zr5-python3-3.8.6/bin/python3.8 nix_run_setup test
cannot build derivation '/nix/store/mvyffba0hc5cdcj11ixq7zc69mcpql66-python3.8-thinc-7.4.3.drv':
```
