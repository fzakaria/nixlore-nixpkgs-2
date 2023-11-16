From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq_kernel: init at 1.6.0
Date: Thu, 16 Nov 2023 05:58:01 +0000
Message-ID: <171202.c1813834301@nixpkgs.nixlore.dev>
In-Reply-To: <171202@nixpkgs.nixlore.dev>
References: <171202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171202#issuecomment-1813834301
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Test: `nix run --impure --expr 'with import ./. {}; jupyter-console.withSingleKernel (coq-kernel.definitionWithPackages [coqPackages.bignums])'`

```
nix run --impure --expr 'with import ./. {}; jupyter-console.withSingleKernel (coq-kernel.definitionWithPackages [coqPackages.bignums])'
Jupyter console 6.6.3

The Coq Proof Assistant, version 8.18.0
compiled with OCaml 4.14.1

In [1]: Compute (1 + 1).
Out[2]:
     = 2
     : nat
```
Thanks, LGTM
