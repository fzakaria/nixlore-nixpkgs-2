From: "bradrn" <bradrn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Libraries_built_with_GHCJS_aren=E2=80=99t_registered_in_nix?= =?utf-8?q?-shell?=
Date: Tue, 05 Oct 2021 09:10:21 +0000
Message-ID: <140583.c934218496@nixpkgs.nixlore.dev>
In-Reply-To: <140583@nixpkgs.nixlore.dev>
References: <140583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140583#issuecomment-934218496
X-GitHub-Login: bradrn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, that looks better:

```
$ ghcjs-pkg list
/nix/store/wfs5dhszyy3l7dc992ddld1ckz3vql98-ghcjs-8.10.7-with-packages/lib/ghcjs-8.10.7/package.conf.d
    Cabal-3.2.1.0
    array-0.5.4.0
    base-4.14.3.0
    binary-0.8.8.0
    bytestring-0.10.12.0
    containers-0.6.5.1
    deepseq-1.4.4.0
    directory-1.3.6.0
    filepath-1.4.2.1
    finite-typelits-0.1.4.2
    (ghc-8.10.7)
    ghc-boot-8.10.7
    ghc-boot-th-8.10.7
    ghc-compact-0.1.0.0
    ghc-heap-8.10.7
    ghc-prim-0.6.1
    ghci-8.10.7
    ghcjs-prim-0.1.1.0
    ghcjs-th-0.1.0.0
    integer-gmp-1.0.3.0
    mtl-2.2.2
    parsec-3.1.14.0
    pretty-1.1.3.6
    process-1.6.13.2
    rts-1.0
    template-haskell-2.16.0.0
    text-1.2.4.1
    time-1.9.3
    transformers-0.5.6.2
    unix-2.7.2.2
```
