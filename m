From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] configuration-ghc-9.2.x.nix: overrides
Date: Sat, 09 Oct 2021 12:57:35 +0000
Message-ID: <141095.c939293085@nixpkgs.nixlore.dev>
In-Reply-To: <141095@nixpkgs.nixlore.dev>
References: <141095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141095#issuecomment-939293085
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears to be there:

```
vaibhavsagar@nixos-t480:~/repos/nixpkgs$ nix-shell -A pkgs.haskell.packages.ghc921.integer-logarithms.env

[nix-shell:~/repos/nixpkgs]$ ghc-pkg list
/nix/store/4pwkc7lqmds9hbgpjw8rn7mb7rkgidvq-ghc-9.2.0.20210821/lib/ghc-9.2.0.20210821/package.conf.d
    Cabal-3.6.0.0
    array-0.5.4.0
    base-4.16.0.0
    binary-0.8.9.0
    bytestring-0.11.1.0
    containers-0.6.5.1
    deepseq-1.4.6.0
    directory-1.3.6.2
    exceptions-0.10.4
    filepath-1.4.2.1
    ghc-9.2.0.20210821
    ghc-bignum-1.2
    ghc-boot-9.2.0.20210821
    ghc-boot-th-9.2.0.20210821
    ghc-compact-0.1.0.0
    ghc-heap-9.2.0.20210821
    ghc-prim-0.8.0
    ghci-9.2.0.20210821
    haskeline-0.8.2
    hpc-0.6.1.0
    integer-gmp-1.1
    libiserv-9.2.0.20210821
    mtl-2.2.2
    parsec-3.1.14.0
    pretty-1.1.3.6
    process-1.6.13.2
    rts-1.0.2
    stm-2.5.0.0
    template-haskell-2.18.0.0
    terminfo-0.4.1.4
    text-1.2.5.0
    time-1.11.1.1
    transformers-0.5.6.2
    unix-2.7.2.2
    xhtml-3000.2.2.1
```

Edit: Oh, I think the problem is that my bounds are too restrictive.
