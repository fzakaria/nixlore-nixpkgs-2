From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] duckdb: run unit tests
Date: Sun, 01 May 2022 21:50:52 +0000
Message-ID: <171142.c1114344215@nixpkgs.nixlore.dev>
In-Reply-To: <171142@nixpkgs.nixlore.dev>
References: <171142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171142#issuecomment-1114344215
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
builder for '/nix/store/aszdg3bx3pn5kpsvky4s03xzvhacx04n-duckdb-0.3.4.drv' failed with exit code 134; last 10 log lines:
  -- Installing: /nix/store/jc88vdpkq2370mqikiv9cq55b2gfal61-duckdb-0.3.4/lib/libduckdb_fastpforlib.a
  post-installation fixup
  strip is /nix/store/fjd0p8rk93db76l7wnk2jxh32x9yadfw-cctools-binutils-darwin-949.0.1/bin/strip
  stripping (with command strip and flags -S) in /nix/store/jc88vdpkq2370mqikiv9cq55b2gfal61-duckdb-0.3.4/lib  /nix/store/jc88vdpkq2370mqikiv9cq55b2gfal61-duckdb-0.3.4/bin 
  patching script interpreter paths in /nix/store/jc88vdpkq2370mqikiv9cq55b2gfal61-duckdb-0.3.4
  running install tests
  dyld: Library not loaded: libduckdb.dylib
    Referenced from: /private/tmp/nix-build-duckdb-0.3.4.drv-0/source/build/test/unittest
    Reason: image not found
  /nix/store/3kqqqy9gkl25r3g631yikv08l6wgsblx-stdenv-darwin/setup: line 1383: 62109 Abort trap: 6           $PWD/test/unittest exclude:'*test_slow' exclude:'Test file buffers for reading/writing to file' exclude:'[test_slow]' exclude:'test/common/test_cast_hugeint.test' exclude:'test/sql/copy/csv/test_csv_remote.test' exclude:'test/sql/copy/parquet/test_parquet_remote.test'
```
