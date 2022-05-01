From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-wormhole-rs: fix pname
Date: Sun, 01 May 2022 21:27:04 +0000
Message-ID: <170956.c1114340901@nixpkgs.nixlore.dev>
In-Reply-To: <170956@nixpkgs.nixlore.dev>
References: <170956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170956#issuecomment-1114340901
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not as easy as I thought. Going to skip the update.
``` 
unpacking sources
unpacking source archive /nix/store/djvqnjj2faisyk9q7xc75c9apswjn9pz-source
source root is source
patching sources
applying patch /nix/store/06hyzsh6v7gdpx5b88zqrr0h4sx0hlm9-Cargo.toml.patch
patching file Cargo.lock
patching file Cargo.toml
configuring
no configure script, doing nothing
building
warning: patch for `async-std` uses the features mechanism. default-features and features will not take effect because the patch dependency does not support this mechanism
    Updating git repository `https://github.com/async-rs/async-std`
    Updating crates.io index
    Updating git repository `https://github.com/piegamesde/cli-clipboard`
error: failed to sync

Caused by:
  failed to load pkg lockfile

Caused by:
  failed to get `cli-clipboard` as a dependency of package `wormhole-rs v0.4.0 (/build/source/cli)`

Caused by:
  failed to load source for dependency `cli-clipboard`

Caused by:
  Unable to update https://github.com/piegamesde/cli-clipboard#8447bd4a

Caused by:
  object not found - no match for id (8447bd4ac00af578d21ff440752e7aa837c07f30); class=Odb (9); code=NotFound (-3)
Traceback (most recent call last):
  File "/nix/store/r3nwnppm7n0fbnynfrx2q0dzjz5dgfar-cargo-vendor-normalise/bin/.cargo-vendor-normalise-wrapped", line 42, in <module>
    main()
  File "/nix/store/r3nwnppm7n0fbnynfrx2q0dzjz5dgfar-cargo-vendor-normalise/bin/.cargo-vendor-normalise-wrapped", line 17, in main
    assert list(data.keys()) == ["source"]
AssertionError
```
