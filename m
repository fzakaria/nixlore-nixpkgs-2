From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-wasi: init at 0.1.26
Date: Mon, 15 Aug 2022 08:47:18 +0000
Message-ID: <186725.c1214764112@nixpkgs.nixlore.dev>
In-Reply-To: <186725@nixpkgs.nixlore.dev>
References: <186725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186725#issuecomment-1214764112
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/k2p9vcny5bm98rmkya07pikki86d5r0l-cargo-wasi-0.1.26.drv' failed with exit code 101;
last 10 log lines:
>
>
>   It looks like you're compiling on Linux and also targeting Linux. Currently this
>   requires the `pkg-config` utility to find OpenSSL but unfortunately `pkg-config`
>   could not be found. If you have OpenSSL installed you can likely fix this by
>   installing `pkg-config`.
>
>   ', /build/cargo-wasi-0.1.26-vendor.tar.gz/openssl-sys/build/find_normal.rs:191:5
>   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
