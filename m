From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wapm-cli: 0.5.5 -> 0.5.6
Date: Fri, 04 Nov 2022 00:26:15 +0000
Message-ID: <197350.c1302819284@nixpkgs.nixlore.dev>
In-Reply-To: <197350@nixpkgs.nixlore.dev>
References: <197350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197350#issuecomment-1302819284
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and fails to build:

```
  --- stderr
  thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }', /build/wapm-cli-0.5.6-vendor.tar.gz/openssl-src/src/lib.rs:488:39
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
error: builder for '/nix/store/yj6lj5hxiczgcsrq2wmf8dschl3arrrf-wapm-cli-0.5.6.drv' failed with exit code 101;
```

openssl-sys missing?
