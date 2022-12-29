From: "harryprayiv" <harryprayiv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell packages: multistate-0.8.0.4 broken
Date: Thu, 29 Dec 2022 19:09:20 +0000
Message-ID: <207971.c1367529268@nixpkgs.nixlore.dev>
In-Reply-To: <207971@nixpkgs.nixlore.dev>
References: <207971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207971#issuecomment-1367529268
X-GitHub-Login: harryprayiv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

log
```
@nix { "action": "setPhase", "phase": "setupCompilerEnvironmentPhase" }
setupCompilerEnvironmentPhase
Build with /nix/store/50h3rrcly4gvxh6xi2g16yxm7zv7ihvr-ghc-9.2.4.
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/bc9qan1q4m7q2rl6qwr2jhbsxmj06qsb-multistate-0.8.0.4.tar.gz
source root is multistate-0.8.0.4
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file multistate-0.8.0.4/test/Test.hs
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "compileBuildDriverPhase" }
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/tmp.CTThTqwJmA/setup-package.conf.d -j8 +RTS -A64M -RTS -threaded -rtsopts
[1 of 1] Compiling Main             ( Setup.hs, /build/tmp.CTThTqwJmA/Main.o )
Linking Setup ...
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
configureFlags: --verbose --prefix=/nix/store/s511i11qc0b9gcbjxwvq42a3dp6hld0d-multistate-0.8.0.4 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --d>
Using Parsec parser
Configuring multistate-0.8.0.4...

Setup: Encountered missing or private dependencies:
hspec >=2 && <2.9
```
