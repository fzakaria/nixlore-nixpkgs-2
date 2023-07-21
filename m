From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.buildPackages.haskell.compiler.ghc96 fail to build
Date: Fri, 21 Jul 2023 18:37:01 +0000
Message-ID: <208959.c1646098256@nixpkgs.nixlore.dev>
In-Reply-To: <208959@nixpkgs.nixlore.dev>
References: <208959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208959#issuecomment-1646098256
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsStatic.buildPackages.haskell.compiler.gc96` now fails with 

```
x86_64-unknown-linux-musl-ghc> # cabal-copy (for _build/stage1/lib/package.conf.d/haskeline-0.8.2.1.conf)
x86_64-unknown-linux-musl-ghc> | Run GhcPkg Recache Stage1: none => none
x86_64-unknown-linux-musl-ghc> 0;Finished in 25m21sError, rule finished running but did not produce file:
x86_64-unknown-linux-musl-ghc>   _build/stage1/lib/x86_64-linux-ghc-9.6.2/libHSrts-1.0.2_thr_debug-ghc9.6.2.so
x86_64-unknown-linux-musl-ghc> Build failed.
```
