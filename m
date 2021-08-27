From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] psst: init at 318e069
Date: Fri, 27 Aug 2021 18:25:51 +0000
Message-ID: <134921.c907391276@nixpkgs.nixlore.dev>
In-Reply-To: <134921@nixpkgs.nixlore.dev>
References: <134921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134921#issuecomment-907391276
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix script attempts to do a fetch for jpochyla/druid. Should be packaged.
```
building
    Updating crates.io index
    Updating git repository `https://github.com/jpochyla/miniaudio-rs`
    Updating git submodule `https://github.com/dr-soft/miniaudio.git`
    Updating git repository `https://github.com/jpochyla/druid`
error: failed to sync

Caused by:
  failed to load pkg lockfile

Caused by:
  failed to get `druid` as a dependency of package `psst-gui v0.1.0 (/build/source/psst-gui)`

Caused by:
  failed to load source for dependency `druid`

Caused by:
  Unable to update https://github.com/jpochyla/druid?branch=psst#30aa0baa

Caused by:
  object not found - no match for id (30aa0baab6f9801aba16db48793d97a23839856a); class=Odb (9); code=NotFound (-3)
Traceback (most recent call last):
  File "/nix/store/968v27xk234hnqghbg4lb0giwbjs0i6n-cargo-vendor-normalise/bin/.cargo-vendor-normalise-wrapped", line 42, in <module>
    main()
  File "/nix/store/968v27xk234hnqghbg4lb0giwbjs0i6n-cargo-vendor-normalise/bin/.cargo-vendor-normalise-wrapped", line 17, in main
    assert list(data.keys()) == ["source"]
AssertionError
builder for '/nix/store/60jkgrg56dr0a5pkh6w0sg8v9ia00gs1-psst-unstable-2021-08-19-vendor.tar.gz.drv' failed with exit code 1
```
