From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sentry-cli: init at 1.66.0
Date: Tue, 08 Jun 2021 18:25:51 +0000
Message-ID: <126228.c856995896@nixpkgs.nixlore.dev>
In-Reply-To: <126228@nixpkgs.nixlore.dev>
References: <126228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126228#issuecomment-856995896
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126228` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sentry-cli
```
error: builder for '/nix/store/v2g9w2cm77nn3lms0hs7czcais5scyp8-sentry-cli-1.66.0.d                                                              rv' failed with exit code 101;                                                                                                                   
       last 10 log lines:                                                                                                                        
       >   CRATE_CC_NO_DEFAULTS = None                                                                                                           
       >   DEBUG = Some("false")                                                                                                                 
       >   CARGO_CFG_TARGET_FEATURE = Some("fxsr,sse,sse2")                                                                                      
       >   running "perl" "./Configure" "--prefix=/build/source/target/x86_64-unkno                                                              wn-linux-gnu/release/build/openssl-sys-ba365b48fc04cc60/out/openssl-build/install"                                                               "no-dso" "no-shared" "no-ssl3" "no-unit-test" "no-comp" "no-zlib" "no-zlib-dynamic"                                                               "no-md2" "no-rc5" "no-weak-ssl-ciphers" "no-camellia" "no-idea" "no-seed" "linux-x                                                              86_64" "-O2" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64"                                                                              
       >                                                                                                            
       >   --- stderr                                                                                                                            
       >   thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value:                                                               Os { code: 2, kind: NotFound, message: "No such file or directory" }', /build/sentry-cli-1.66.0-vendor.tar.gz/openssl-src/src/lib.rs:469:39
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
       > error: build failed
       For full logs, run 'nix log /nix/store/v2g9w2cm77nn3lms0hs7czcais5scyp8-sentry-cli-1.66.0.drv'.
error: 1 dependencies of derivation '/nix/store/f64ky7nyp9c1ir8xq54a6gi476xjiyq0-review-shell.drv' failed to build
```
