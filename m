From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwuzla: 0.9.1 -> 0.10.0
Date: Sat, 12 Dec 2026 22:21:05 +0000
Message-ID: <588102.c7661039363@nixpkgs.nixlore.dev>
In-Reply-To: <588102@nixpkgs.nixlore.dev>
References: <588102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588102#issuecomment-7661039363
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 588102`
Commit: `b5c64218100d8b8bbd5bb43a62d776cb9db46351`

---
### `x86_64-linux`

  ❌ 7 packages failed to build:

- haskellPackages.keiki
- haskellPackages.grisette
- haskellPackages.keiki-codec-json
- haskellPackages.keiki-codec-json-test
- haskellPackages.lattest-lib
- haskellPackages.quick-process
- haskellPackages.cryptol

  ✅ 4 packages built:

- bitwuzla
- haskellPackages.linearEqSolver
- haskellPackages.sbv
- haskellPackages.crackNum

---

haskellPackages.keiki
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Converting the following .cabal files to UNIX line endings: keiki.cabal
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.l96SdgKfxa/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.l96SdgKfxa/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/10c9gsjz5fa8j0k22yy8ch0axsna0kpy-keiki-0.9.1.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/07ccxm7b404f4s15gcc13sw413pzxjc4-keiki-0.9.1.0-doc/share/doc/keiki-0.9.1.0 --with-gcc=gcc --package-db=/build/tmp.l96SdgKfxa/package.conf.d --ghc-option=-j12 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/bqjm20hrkjmrpi41mlf3iw5rqxasmivf-ncurses-6.6/lib --extra-lib-dirs=/nix/store/sbkixlys5sf8y4lkq497bpaw0knijcdk-libffi-3.8.1/lib --extra-lib-dirs=/nix/store/y9h6fxrvng2xia7a6pj77svk51zh6hh7-elfutils-0.195/lib --extra-lib-dirs=/nix/store/lxqzn2v9c86rc5v2jjsayq4zxfbwxym5-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/wv3vnclvpqlxngqvk0mh7ypz3smkyl0z-numactl-2.0.18/lib
Using Parsec parser
Configuring keiki-0.9.1.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    QuickCheck &gt;=2.15 &amp;&amp; &lt;2.16
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-19fe:Distribution.Simple.Configure
</pre>

haskellPackages.grisette
<pre>Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.sQV2ICyhG3/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.sQV2ICyhG3/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/pf64f524jx4m1k0j18nzsj6dnnjpi3xk-grisette-0.13.0.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/l12yd1pz6w562b0c6ddb1q4mcljg0m5q-grisette-0.13.0.1-doc/share/doc/grisette-0.13.0.1 --with-gcc=gcc --package-db=/build/tmp.sQV2ICyhG3/package.conf.d --ghc-option=-j12 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/bqjm20hrkjmrpi41mlf3iw5rqxasmivf-ncurses-6.6/lib --extra-lib-dirs=/nix/store/sbkixlys5sf8y4lkq497bpaw0knijcdk-libffi-3.8.1/lib --extra-lib-dirs=/nix/store/y9h6fxrvng2xia7a6pj77svk51zh6hh7-elfutils-0.195/lib --extra-lib-dirs=/nix/store/lxqzn2v9c86rc5v2jjsayq4zxfbwxym5-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/wv3vnclvpqlxngqvk0mh7ypz3smkyl0z-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/a5vvxz9z91ldhvb3094b5z8yr6kyag05-ghc-9.12.4.20261102/lib
Using Parsec parser
Configuring grisette-0.13.0.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    doctest &gt;=0.18.2 &amp;&amp; &lt;0.25,
    parallel &gt;=3.2.2 &amp;&amp; &lt;3.3,
    sbv &gt;=8.17 &amp;&amp; &lt;13
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-19fe:Distribution.Simple.Configure
</pre>
