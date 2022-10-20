From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topgrade: 9.0.1 -> 9.1.1
Date: Thu, 20 Oct 2022 02:42:53 +0000
Message-ID: <196807.c1284834576@nixpkgs.nixlore.dev>
In-Reply-To: <196807@nixpkgs.nixlore.dev>
References: <196807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196807#issuecomment-1284834576
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compile failed on darwin.

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/ya26385pxi1q0r9as2dwi4s9zkbk3xds-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/1a5rfslr8jfxj7wyhqja8znpramm8ww2-topgrade-9.1.1-vendor.tar.gz
Finished cargoSetupPostUnpackHook
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
Executing cargoSetupPostPatchHook
Validating consistency between /private/tmp/nix-build-topgrade-9.1.1.drv-0/source/Cargo.lock and /private/tmp/nix-build-topgrade-9.1.1.drv-0/topgrade-9.1.1-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing cargoBuildHook
++ env CC_x86_64-apple-darwin=/nix/store/w20by2g6j2zkckixf1mmj60n3dqm7hc3-clang-wrapper-11.1.0/bin/cc CXX_x86_64-apple-darwin=/nix/store/w20by2g6j2zkckixf1mmj60n3dqm7hc3-clang-wrapper-11.1.0/bin/c++ CC_x86_64-apple-darwin=/nix/store/w20by2g6j2zkckixf1mmj60n3dqm7hc3-clang-wrapper-11.1.0/bin/cc CXX_x86_64-apple-darwin=/nix/store/w20by2g6j2zkckixf1mmj60n3dqm7hc3-clang-wrapper-11.1.0/bin/c++ cargo build -j 12 --target x86_64-apple-darwin --frozen --release
   Compiling libc v0.2.135
   Compiling autocfg v1.1.0
   Compiling proc-macro2 v1.0.47
   Compiling unicode-ident v1.0.5
   Compiling quote v1.0.21
   Compiling cfg-if v1.0.0
   Compiling syn v1.0.102
   Compiling version_check v0.9.4
   Compiling memchr v2.5.0
   Compiling cc v1.0.73
   Compiling futures-core v0.3.24
   Compiling once_cell v1.15.0
   Compiling log v0.4.17
   Compiling futures-channel v0.3.24
   Compiling futures-task v0.3.24
   Compiling futures-util v0.3.24
   Compiling pin-project-lite v0.2.9
   Compiling futures-sink v0.3.24
   Compiling core-foundation-sys v0.8.3
   Compiling rustversion v1.0.9
   Compiling heck v0.4.0
   Compiling serde_derive v1.0.145
   Compiling block v0.1.6
   Compiling regex-syntax v0.6.27
   Compiling termcolor v1.1.3
   Compiling pin-utils v0.1.0
   Compiling serde v1.0.145
   Compiling futures-io v0.3.24
   Compiling quick-error v1.2.3
   Compiling dlv-list v0.3.0
   Compiling semver v1.0.14
   Compiling os_str_bytes v6.3.0
   Compiling bitflags v1.3.2
   Compiling anyhow v1.0.65
   Compiling thiserror v1.0.37
   Compiling fastrand v1.8.0
   Compiling bytes v1.2.1
   Compiling strsim v0.10.0
   Compiling textwrap v0.15.1
   Compiling unicode-width v0.1.10
   Compiling topgrade-rs v9.1.0 (/private/tmp/nix-build-topgrade-9.1.1.drv-0/source)
   Compiling remove_dir_all v0.5.3
   Compiling lazy_static v1.4.0
   Compiling either v1.8.0
   Compiling same-file v1.0.6
   Compiling glob v0.3.0
   Compiling ahash v0.7.6
   Compiling proc-macro-error-attr v1.0.4
   Compiling proc-macro-error v1.0.4
   Compiling slab v0.4.7
   Compiling num-traits v0.2.15
   Compiling indexmap v1.9.1
   Compiling memoffset v0.6.5
   Compiling num-integer v0.1.45
   Compiling tokio v1.21.2
   Compiling humantime v1.3.0
   Compiling clap_lex v0.2.4
   Compiling walkdir v2.3.2
   Compiling sys-info v0.9.1
   Compiling mac-notification-sys v0.5.6
   Compiling getrandom v0.2.7
   Compiling malloc_buf v0.0.6
   Compiling dirs-sys v0.3.7
   Compiling num_threads v0.1.6
   Compiling dirs-sys-next v0.1.2
   Compiling atty v0.2.14
   Compiling terminal_size v0.1.17
   Compiling mio v0.8.4
   Compiling num_cpus v1.13.1
   Compiling signal-hook-registry v1.4.0
   Compiling time v0.1.44
   Compiling which v4.3.0
   Compiling tempfile v3.3.0
   Compiling iana-time-zone v0.1.51
   Compiling aho-corasick v0.7.19
   Compiling objc v0.2.7
   Compiling dirs v4.0.0
   Compiling directories v4.0.1
   Compiling time v0.3.15
   Compiling dirs-next v2.0.0
   Compiling console v0.15.2
   Compiling nix v0.24.2
   Compiling shellexpand v2.1.2
   Compiling objc_id v0.1.1
   Compiling regex v1.6.0
   Compiling hashbrown v0.12.3
   Compiling objc-foundation v0.1.1
   Compiling chrono v0.4.22
   Compiling ordered-multimap v0.4.3
   Compiling notify-rust v4.5.10
   Compiling env_logger v0.7.1
   Compiling rust-ini v0.18.0
   Compiling pretty_env_logger v0.4.0
   Compiling futures-macro v0.3.24
   Compiling thiserror-impl v1.0.37
   Compiling clap_derive v3.2.18
   Compiling strum_macros v0.24.3
   Compiling strum v0.24.1
   Compiling clap v3.2.22
   Compiling futures-executor v0.3.24
   Compiling futures v0.3.24
   Compiling toml v0.5.9
error: linking with `/nix/store/w20by2g6j2zkckixf1mmj60n3dqm7hc3-clang-wrapper-11.1.0/bin/cc` failed: exit status: 1
  |
  = note: "/nix/store/w20by2g6j2zkckixf1mmj60n3dqm7hc3-clang-wrapper-11.1.0/bin/cc" "-m64" "-arch" "x86_64" "/private/tmp/nix-build-topgrade-9.1.1.drv-0/rustc0bR693/symbols.o" "/private/tmp/nix-build-topgrade-9.1.1.drv-0/source/target/x86_64-apple-darwin/release/deps/topgrade_rs-bd1f075ba5541a8e.topgrade_rs.f9119160-cgu.4.rcgu.o" "-L" "/private/tmp/nix-build-topgrade-9.1.1.drv-0/source/target/x86_64-apple-darwin/release/deps" "-L" "/private/tmp/nix-build-topgrade-9.1.1.drv-0/source/target/release/deps" "-L" "/private/tmp/nix-build-topgrade-9.1.1.drv-0/source/target/x86_64-apple-darwin/release/build/mac-notification-sys-422fc344bc7e18f5/out" "-L" "/private/tmp/nix-build-topgrade-9.1.1.drv-0/source/target/x86_64-apple-darwin/release/build/sys-info-c054a749a1be958d/out" "-L" "/nix/store/jd1jw1rk5kj9fqkvcww2dzmvns9z7n70-rustc-1.64.0/lib/rustlib/x86_64-apple-darwin/lib" "/private/tmp/nix-build-topgrade-9.1.1.drv-0/rustc0bR693/libmac_notification_sys-b5c11db8b16831dd.rlib" "/private/tmp/nix-build-topgrade-9.1.1.drv-0/rustc0bR693/libsys_info-db00db49a1b205d7.rlib" "/nix/store/jd1jw1rk5kj9fqkvcww2dzmvns9z7n70-rustc-1.64.0/lib/rustlib/x86_64-apple-darwin/lib/libcompiler_builtins-9442fbd2ac03574e.rlib" "-framework" "Foundation" "-lSystem" "-lobjc" "-framework" "CoreFoundation" "-liconv" "-lSystem" "-lresolv" "-lc" "-lm" "-liconv" "-L" "/nix/store/jd1jw1rk5kj9fqkvcww2dzmvns9z7n70-rustc-1.64.0/lib/rustlib/x86_64-apple-darwin/lib" "-o" "/private/tmp/nix-build-topgrade-9.1.1.drv-0/source/target/x86_64-apple-darwin/release/deps/topgrade_rs-bd1f075ba5541a8e" "-Wl,-dead_strip" "-nodefaultlibs"
  = note: Undefined symbols for architecture x86_64:
            "_OBJC_CLASS_$_NSImage", referenced from:
                objc-class-ref in libmac_notification_sys-b5c11db8b16831dd.rlib(notify.o)
            "_LSCopyApplicationURLsForBundleIdentifier", referenced from:
                _setApplication in libmac_notification_sys-b5c11db8b16831dd.rlib(notify.o)
          ld: symbol(s) not found for architecture x86_64
          clang-11: error: linker command failed with exit code 1 (use -v to see invocation)


error: could not compile `topgrade-rs` due to previous error
```
