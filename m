From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moon: v1.5.1
Date: Fri, 05 May 2023 10:27:39 +0000
Message-ID: <229867.c1536051512@nixpkgs.nixlore.dev>
In-Reply-To: <229867@nixpkgs.nixlore.dev>
References: <229867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229867#issuecomment-1536051512
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PS, I get an error trying to build (only parts of the output I think are relevant):

```text
moon-v1.4.0>   running cd "/build/source/target/x86_64-unknown-linux-gnu/release/build/openssl-sys-ab01d5f7a87520dc/out/openssl-build/build/src" && AR="ar" ARFLAGS="" CC="/nix/store/b5mkki8bysygaf7a01jpj88zrxibkrv4-gcc-wrapper-12.2.0/bin/cc" RANLIB="ranlib" RANLIBFLAGS="" "perl" "./Configure" "--prefix=/build/source/target/x86_64-unknown-linux-gnu/release/build/openssl-sys-ab01d5f7a87520dc/out/openssl-build/install" "--openssldir=/usr/local/ssl" "no-dso" "no-shared" "no-ssl3" "no-unit-test" "no-comp" "no-zlib" "no-zlib-dynamic" "no-md2" "no-rc5" "no-weak-ssl-ciphers" "no-camellia" "no-idea" "no-seed" "linux-x86_64" "-O2" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64"
moon-v1.4.0>   --- stderr
moon-v1.4.0>   thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }', /build/moon-v1.4.0-vendor.tar.gz/openssl-src/src/lib.rs:507:39
moon-v1.4.0>   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
moon-v1.4.0> warning: build failed, waiting for other jobs to finish...
```
