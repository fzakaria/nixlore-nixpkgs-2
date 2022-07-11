From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gifski: mark as unbroken on darwin
Date: Mon, 11 Jul 2022 04:15:29 +0000
Message-ID: <180914.c1179946843@nixpkgs.nixlore.dev>
In-Reply-To: <180914@nixpkgs.nixlore.dev>
References: <180914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180914#issuecomment-1179946843
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mmm, I use Big Sur (too old of a MacBook to upgrade now). I wonder if that matters. It does build on my machine:

Full log
```
gifski> unpacking sources
gifski> unpacking source archive /nix/store/w6irvsw5hjdq0a1nwamzhkly5a94mlr6-source
gifski> source root is source
gifski> Executing cargoSetupPostUnpackHook
gifski> unpacking source archive /nix/store/pwbi91wkw03kmnqnxlvxvbi32aiv79sn-gifski-1.6.4-vendor.tar.gz
gifski> Finished cargoSetupPostUnpackHook
gifski> patching sources
gifski> Executing cargoSetupPostPatchHook
gifski> Validating consistency between /private/tmp/nix-build-gifski-1.6.4.drv-0/source//Cargo.lock and /private/tmp/nix-build-gifski-1.6.4.drv-0/gifski-1.6.4-vendor.tar.gz/Cargo.lock
gifski> Finished cargoSetupPostPatchHook
gifski> configuring
gifski> building
gifski> Executing cargoBuildHook
gifski> ++ env CC_x86_64-apple-darwin=/nix/store/w9nvf63qn54vba3apqdkc4ss5wffaq8q-clang-wrapper-11.1.0/bin/cc CXX_x86_64-apple-darwin=/nix/store/w9nvf63qn54vba3apqdkc4ss5wffaq8q-clang-wrapper-11.1.0/bin/c++ CC_x86_64-apple-darwin=/nix/store/w9nvf63qn54vba3apqdkc4ss5wffaq8q-clang-wrapper-11.1.0/bin/cc CXX_x86_64-apple-darwin=/nix/store/w9nvf63qn54vba3apqdkc4ss5wffaq8q-clang-wrapper-11.1.0/bin/c++ cargo build -j 8 --target x86_64-apple-darwin --frozen --release
gifski>    Compiling autocfg v1.0.1
gifski>    Compiling libc v0.2.112
gifski>    Compiling cfg-if v1.0.0
gifski>    Compiling crossbeam-utils v0.8.6
gifski>    Compiling version_check v0.9.4
gifski>    Compiling lazy_static v1.4.0
gifski>    Compiling once_cell v1.9.0
gifski>    Compiling crossbeam-epoch v0.9.6
gifski>    Compiling rayon-core v1.9.1
gifski>    Compiling scopeguard v1.1.0
gifski>    Compiling bytemuck v1.7.3
gifski>    Compiling crc32fast v1.3.0
gifski>    Compiling cc v1.0.72
gifski>    Compiling adler v1.0.2
gifski>    Compiling either v1.6.1
gifski>    Compiling unicode-width v0.1.9
gifski>    Compiling color_quant v1.1.0
gifski>    Compiling weezl v0.1.5
gifski>    Compiling strsim v0.8.0
gifski>    Compiling bitflags v1.3.2
gifski>    Compiling vec_map v0.8.2
gifski>    Compiling imgref v1.9.1
gifski>    Compiling arrayvec v0.7.2
gifski>    Compiling ansi_term v0.12.1
gifski>    Compiling quick-error v2.0.1
gifski>    Compiling wild v2.0.4
gifski>    Compiling dunce v1.0.2
gifski>    Compiling natord v1.0.9
gifski>    Compiling thread_local v1.1.3
gifski>    Compiling rgb v0.8.31
gifski>    Compiling textwrap v0.11.0
gifski>    Compiling ahash v0.7.6
gifski>    Compiling memoffset v0.6.5
gifski>    Compiling num-traits v0.2.14
gifski>    Compiling miniz_oxide v0.4.4
gifski>    Compiling rayon v1.5.1
gifski>    Compiling gif v0.11.3
gifski>    Compiling crossbeam-channel v0.5.2
gifski>    Compiling gif-dispose v3.1.1
gifski>    Compiling getrandom v0.2.4
gifski>    Compiling num_cpus v1.13.1
gifski>    Compiling time v0.1.43
gifski>    Compiling atty v0.2.14
gifski>    Compiling gifsicle v1.92.5
gifski>    Compiling crossbeam-deque v0.8.1
gifski>    Compiling clap v2.34.0
gifski>    Compiling pbr v1.0.4
gifski>    Compiling flate2 v1.0.22
gifski>    Compiling hashbrown v0.11.2
gifski>    Compiling noisy_float v0.2.0
gifski>    Compiling fallible_collections v0.4.4
gifski>    Compiling resize v0.7.2
gifski>    Compiling lodepng v3.5.0
gifski>    Compiling imagequant v4.0.0-beta.7
gifski>    Compiling gifski v1.6.4 (/private/tmp/nix-build-gifski-1.6.4.drv-0/source)
gifski>     Finished release [optimized] target(s) in 51.84s
gifski> Executing cargoInstallPostBuildHook
gifski> Finished cargoInstallPostBuildHook
gifski> Finished cargoBuildHook
gifski> buildPhase completed in 52 seconds
gifski> running tests
gifski> Executing cargoCheckHook
gifski> ++ cargo test -j 8 --release --target x86_64-apple-darwin --frozen -- --test-threads=8
gifski> warning: output filename collision.
gifski> The lib target `gifski` in package `gifski v1.6.4 (/private/tmp/nix-build-gifski-1.6.4.drv-0/source)` has the same output filename as the lib target `gifski` in package `gifski v1.6.4 (/private/tmp/nix-build-gifski-1.6.4.drv-0/source)`.
gifski> Colliding filename is: /private/tmp/nix-build-gifski-1.6.4.drv-0/source/target/x86_64-apple-darwin/release/deps/libgifski.rlib
gifski> The targets should have unique names.
gifski> Consider changing their names to be unique or compiling them separately.
gifski> This may become a hard error in the future; see <https://github.com/rust-lang/cargo/issues/6313>.
gifski> warning: output filename collision.
gifski> The lib target `gifski` in package `gifski v1.6.4 (/private/tmp/nix-build-gifski-1.6.4.drv-0/source)` has the same output filename as the lib target `gifski` in package `gifski v1.6.4 (/private/tmp/nix-build-gifski-1.6.4.drv-0/source)`.
gifski> Colliding filename is: /private/tmp/nix-build-gifski-1.6.4.drv-0/source/target/x86_64-apple-darwin/release/deps/libgifski.a
gifski> The targets should have unique names.
gifski> Consider changing their names to be unique or compiling them separately.
gifski> This may become a hard error in the future; see <https://github.com/rust-lang/cargo/issues/6313>.
gifski> warning: output filename collision.
gifski> The lib target `gifski` in package `gifski v1.6.4 (/private/tmp/nix-build-gifski-1.6.4.drv-0/source)` has the same output filename as the lib target `gifski` in package `gifski v1.6.4 (/private/tmp/nix-build-gifski-1.6.4.drv-0/source)`.
gifski> Colliding filename is: /private/tmp/nix-build-gifski-1.6.4.drv-0/source/target/x86_64-apple-darwin/release/deps/libgifski.dylib
gifski> The targets should have unique names.
gifski> Consider changing their names to be unique or compiling them separately.
gifski> This may become a hard error in the future; see <https://github.com/rust-lang/cargo/issues/6313>.
gifski> warning: output filename collision.
gifski> The lib target `gifski` in package `gifski v1.6.4 (/private/tmp/nix-build-gifski-1.6.4.drv-0/source)` has the same output filename as the lib target `gifski` in package `gifski v1.6.4 (/private/tmp/nix-build-gifski-1.6.4.drv-0/source)`.
gifski> Colliding filename is: /private/tmp/nix-build-gifski-1.6.4.drv-0/source/target/x86_64-apple-darwin/release/deps/libgifski.dylib.dSYM
gifski> The targets should have unique names.
gifski> Consider changing their names to be unique or compiling them separately.
gifski> This may become a hard error in the future; see <https://github.com/rust-lang/cargo/issues/6313>.
gifski>    Compiling cfg-if v1.0.0
gifski>    Compiling lazy_static v1.4.0
gifski>    Compiling once_cell v1.9.0
gifski>    Compiling scopeguard v1.1.0
gifski>    Compiling bytemuck v1.7.3
gifski>    Compiling adler v1.0.2
gifski>    Compiling either v1.6.1
gifski>    Compiling weezl v0.1.5
gifski>    Compiling color_quant v1.1.0
gifski>    Compiling unicode-width v0.1.9
gifski>    Compiling ansi_term v0.12.1
gifski>    Compiling arrayvec v0.7.2
gifski>    Compiling strsim v0.8.0
gifski>    Compiling bitflags v1.3.2
gifski>    Compiling imgref v1.9.1
gifski>    Compiling vec_map v0.8.2
gifski>    Compiling dunce v1.0.2
gifski>    Compiling wild v2.0.4
gifski>    Compiling natord v1.0.9
gifski>    Compiling quick-error v2.0.1
gifski>    Compiling textwrap v0.11.0
gifski>    Compiling rgb v0.8.31
gifski>    Compiling thread_local v1.1.3
gifski>    Compiling gif v0.11.3
gifski>    Compiling libc v0.2.112
gifski>    Compiling crossbeam-utils v0.8.6
gifski>    Compiling crc32fast v1.3.0
gifski>    Compiling memoffset v0.6.5
gifski>    Compiling num-traits v0.2.14
gifski>    Compiling miniz_oxide v0.4.4
gifski>    Compiling gif-dispose v3.1.1
gifski>    Compiling crossbeam-epoch v0.9.6
gifski>    Compiling crossbeam-channel v0.5.2
gifski>    Compiling getrandom v0.2.4
gifski>    Compiling num_cpus v1.13.1
gifski>    Compiling atty v0.2.14
gifski>    Compiling time v0.1.43
gifski>    Compiling gifsicle v1.92.5
gifski>    Compiling ahash v0.7.6
gifski>    Compiling crossbeam-deque v0.8.1
gifski>    Compiling flate2 v1.0.22
gifski>    Compiling clap v2.34.0
gifski>    Compiling pbr v1.0.4
gifski>    Compiling noisy_float v0.2.0
gifski>    Compiling rayon-core v1.9.1
gifski>    Compiling hashbrown v0.11.2
gifski>    Compiling rayon v1.5.1
gifski>    Compiling gifski v1.6.4 (/private/tmp/nix-build-gifski-1.6.4.drv-0/source)
gifski>    Compiling fallible_collections v0.4.4
gifski>    Compiling lodepng v3.5.0
gifski>    Compiling resize v0.7.2
gifski>    Compiling imagequant v4.0.0-beta.7
gifski>     Finished release [optimized] target(s) in 59.58s
gifski>      Running unittests src/lib.rs (target/x86_64-apple-darwin/release/deps/gifski-b94b409f40d4cea9)
gifski> running 12 tests
gifski> test c_api::cant_write_twice ... ok
gifski> test denoise::five ... ok
gifski> test c_api::c_incomplete ... ok
gifski> test denoise::four ... ok
gifski> test denoise::many ... ok
gifski> test denoise::one ... ok
gifski> test denoise::six ... ok
gifski> test denoise::three ... ok
gifski> test denoise::two ... ok
gifski> test c_api::c_cb ... ok
gifski> test c_api::c_write_failure_propagated ... ok
gifski> test c_api::cant_write_after_finish ... ok
gifski> test result: ok. 12 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
gifski>      Running unittests src/bin/gifski.rs (target/x86_64-apple-darwin/release/deps/gifski-819e8133bf48454b)
gifski> running 0 tests
gifski> test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
gifski>      Running tests/tests.rs (target/x86_64-apple-darwin/release/deps/tests-f10e315e37b3fcab)
gifski> running 3 tests
gifski> test all_dupe_frames ... ok
gifski> test all_but_one_dupe_frames ... ok
gifski> test n_frames ... ok
gifski> test result: ok. 3 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.24s
gifski>    Doc-tests gifski
gifski> running 0 tests
gifski> test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
gifski> Finished cargoCheckHook
gifski> checkPhase completed in 1 minutes 0 seconds
gifski> installing
gifski> Executing cargoInstallHook
gifski> Finished cargoInstallHook
gifski> post-installation fixup
gifski> strip is /nix/store/g1h4ylh7mxinnjkkbb6b0fxyhh89jpff-cctools-binutils-darwin-949.0.1/bin/strip
gifski> stripping (with command strip and flags -S) in /nix/store/f30skxdb9vkfbswzxf5dkwgd4w52bzah-gifski-1.6.4/lib  /nix/store/f30skxdb9vkfbswzxf5dkwgd4w52bzah-gifski-1.6.4/bin
gifski> patching script interpreter paths in /nix/store/f30skxdb9vkfbswzxf5dkwgd4w52bzah-gifski-1.6.4
[{"drvPath":"/nix/store/z4zaw0w2zj3kzy8pjvdjh8dkw8nw1sf2-gifski-1.6.4.drv","outputs":{"out":"/nix/store/f30skxdb9vkfbswzxf5dkwgd4w52bzah-gifski-1.6.4"}}]
```
