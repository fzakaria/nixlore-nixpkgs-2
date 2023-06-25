From: "mpilgrem" <mpilgrem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing pkgsMusl.haskell.compiler.ghc927 to .ghc945: segmentation fault with hsc2hs-created executable
Date: Sun, 25 Jun 2023 19:53:32 +0000
Message-ID: <239357.c1606242312@nixpkgs.nixlore.dev>
In-Reply-To: <239357@nixpkgs.nixlore.dev>
References: <239357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239357#issuecomment-1606242312
X-GitHub-Login: mpilgrem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a third step, I tried applying `hsc2hs` directly to `Lib.hsc`, both using the `cc` on the `PATH` (`cc (Alpine 12.2.1_git20220924-r4) 12.2.1 20220924`) and the ones used by Cabal (the library):
* GHC 9.2.7: /nix/store/hx7djyc7ll74gj0ansrs92p59n7y2578-gcc-wrapper-12.2.0/bin/cc (`gcc (GCC) 12.2.0`)
* GHC 9.4.5: /nix/store/lb6ppdjg4wrpzdk994pnp53xhjrn53qa-gcc-wrapper-12.3.0/bin/cc (`gcc (GCC) 12.3.0`)

In all cases, there was no problem.
