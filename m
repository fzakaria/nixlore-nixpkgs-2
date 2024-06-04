From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.buildPackages.haskell.compiler.ghc96 fail to build
Date: Tue, 04 Jun 2024 00:20:11 +0000
Message-ID: <208959.c2146339961@nixpkgs.nixlore.dev>
In-Reply-To: <208959@nixpkgs.nixlore.dev>
References: <208959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208959#issuecomment-2146339961
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't going to say anything, but there is a small chance it's relevant. I have a devenv (not pure nix) project I was trying to build with ghc 9.8 today and despite having postgresql in the dependencies I get:

```
`cc' failed in phase `Linker'. (Exit code: 1) /nix/store/v71nlgkf8g6d36gac9r44pmlx54mdql3-binutils-2.41/bin/ld.gold: error: cannot find -lpq
```

It seems possible this is related to dynamic/static libs, but I haven't tried reproducing with vanilla nix to verify.
