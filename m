From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sequoia: 0.19.0 -> 0.20.0
Date: Tue, 27 Oct 2020 07:08:50 +0000
Message-ID: <101753.c717036607@nixpkgs.nixlore.dev>
In-Reply-To: <101753@nixpkgs.nixlore.dev>
References: <101753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101753#issuecomment-717036607
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
sequoia>    Compiling nettle-sys v2.0.4
sequoia> error: failed to run custom build command for `nettle-sys v2.0.4`
sequoia> Caused by:
sequoia> process didn't exit successfully: `/build/source/target/release/build/nettle-sys-1fcae42ffc344f15/build-script-build` (exit code: 101)
sequoia> --- stdout
sequoia> cargo:rerun-if-env-changed=NETTLE_STATIC
sequoia> cargo:rerun-if-env-changed=NETTLE_PREGENERATED_BINDINGS
sequoia> cargo:rerun-if-env-changed=NETTLE HOGWEED_NO_PKG_CONFIG
sequoia> cargo:rerun-if-env-changed=PKG_CONFIG
sequoia> cargo:rerun-if-env-changed=NETTLE HOGWEED_STATIC
sequoia> cargo:rerun-if-env-changed=NETTLE HOGWEED_DYNAMIC
sequoia> cargo:rerun-if-env-changed=PKG_CONFIG_ALL_STATIC
sequoia> cargo:rerun-if-env-changed=PKG_CONFIG_ALL_DYNAMIC
sequoia> cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64-unknown-linux-gnu
sequoia> cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64_unknown_linux_gnu
sequoia> cargo:rerun-if-env-changed=HOST_PKG_CONFIG_PATH
sequoia> cargo:rerun-if-env-changed=PKG_CONFIG_PATH
sequoia> cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64-unknown-linux-gnu
sequoia> cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64_unknown_linux_gnu
sequoia> cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
sequoia> cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
sequoia> cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
sequoia> cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
sequoia> cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
sequoia> cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
sequoia> cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
sequoia> cargo:rerun-if-env-changed=SYSROOT
sequoia> cargo:rerun-if-env-changed=NETTLE HOGWEED_STATIC
sequoia> cargo:rerun-if-env-changed=NETTLE HOGWEED_DYNAMIC
sequoia> cargo:rerun-if-env-changed=PKG_CONFIG_ALL_STATIC
sequoia> cargo:rerun-if-env-changed=PKG_CONFIG_ALL_DYNAMIC
sequoia> cargo:rustc-link-search=native=/nix/store/6qp2gdi9jc3hcjpa4bqmxalzxwvgb7sa-nettle-3.6/lib
sequoia> cargo:rustc-link-lib=nettle
sequoia> cargo:rustc-link-lib=hogweed
sequoia> cargo:rerun-if-env-changed=PKG_CONFIG
sequoia> cargo:rerun-if-env-changed=NETTLE HOGWEED_STATIC
sequoia> cargo:rerun-if-env-changed=NETTLE HOGWEED_DYNAMIC
sequoia> cargo:rerun-if-env-changed=PKG_CONFIG_ALL_STATIC
sequoia> cargo:rerun-if-env-changed=PKG_CONFIG_ALL_DYNAMIC
sequoia> cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64-unknown-linux-gnu
sequoia> cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64_unknown_linux_gnu
sequoia> cargo:rerun-if-env-changed=HOST_PKG_CONFIG_PATH
sequoia> cargo:rerun-if-env-changed=PKG_CONFIG_PATH
sequoia> cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64-unknown-linux-gnu
sequoia> cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64_unknown_linux_gnu
sequoia> cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
sequoia> cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
sequoia> cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
sequoia> cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
sequoia> cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
sequoia> cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
sequoia> cargo:include=/nix/store/bfsnmn88nf3b54fh1n884lq6wp99j3ba-nettle-3.6-dev/include
sequoia> cargo:rustc-link-lib=dylib=nettle
sequoia> cargo:rustc-link-lib=dylib=hogweed
sequoia> cargo:rustc-link-search=native=/nix/store/6qp2gdi9jc3hcjpa4bqmxalzxwvgb7sa-nettle-3.6/lib
sequoia> cargo:rustc-link-lib=dylib=gmp
sequoia> --- stderr
sequoia> thread 'main' panicked at 'Unable to find libclang: "couldn\'t find any valid shared libraries matching: [\'libclang.so\', \'libclng-*.so\', \'libclang.so.*\'], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])"'
 /build/sequoia-0.20.0-vendor.tar.gz/bindgen/src/lib.rs:1731:31
sequoia> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
sequoia> warning: build failed, waiting for other jobs to finish...
sequoia> error: build failed
sequoia> make[1]: *** [Makefile:74: build-release] Error 101
sequoia> make[1]: Leaving directory '/build/source/openpgp-ffi'
sequoia> make: *** [Makefile:100: build-release] Error 2
```
