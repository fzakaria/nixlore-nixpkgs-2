From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlab 3.2.0 build failed
Date: Sat, 23 Oct 2021 06:13:58 +0000
Message-ID: <140369.c950098080@nixpkgs.nixlore.dev>
In-Reply-To: <140369@nixpkgs.nixlore.dev>
References: <140369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140369#issuecomment-950098080
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kira-bruneau still not work
```console
building '/nix/store/c8c6p5kgs9ahwmi6m5vwfgmmi2652cq5-texlab-3.3.0.drv'...
texlab> unpacking sources
texlab> unpacking source archive /nix/store/hyv6s5cmp97qky6p6q74nl9bxr5r4mcv-source
texlab> source root is source
texlab> Executing cargoSetupPostUnpackHook
texlab> unpacking source archive /nix/store/j5zq1j66anmnl0vb9sm7y6766ybnq632-texlab-3.3.0-vendor.tar.gz
texlab> Finished cargoSetupPostUnpackHook
texlab> patching sources
texlab> Executing cargoSetupPostPatchHook
texlab> Validating consistency between /private/tmp/nix-build-texlab-3.3.0.drv-0/source//Cargo.lock and /private/tmp/nix-build-texlab-3.3.0.drv-0/texlab-3.3.0-vendor.tar.gz/Cargo.lock
texlab> Finished cargoSetupPostPatchHook
texlab> configuring
texlab> building
texlab> Executing cargoBuildHook
texlab> ++ env CC_x86_64-apple-darwin=/nix/store/s5yid9p7xgdn2bnh6yys2817y1a71jpr-clang-wrapper-7.1.0/bin/cc CXX_x86_64-apple-darwin=/nix/store/s5yid9p7xgdn2bnh6yys2817y1a71jpr-clang-wrapper-7.1.0/bin/c++ CC_x86_64-apple-darwin=/nix/store/s5yid9p7xgdn2bnh6yys2817y1a71jpr-clang-wrapper-7.1.0/bin/cc CXX_x86_64-apple-darwin=/nix/store/s5yid9p7xgdn2bnh6yys2817y1a71jpr-clang-wrapper-7.1.0/bin/c++ cargo build -j 12 --target x86_64-apple-darwin --frozen --release
texlab>    Compiling libc v0.2.97
texlab>    Compiling proc-macro2 v1.0.27
texlab>    Compiling unicode-xid v0.2.2
texlab>    Compiling syn v1.0.73
texlab>    Compiling cfg-if v1.0.0
texlab>    Compiling autocfg v1.0.1
texlab>    Compiling serde_derive v1.0.130
texlab>    Compiling getrandom v0.1.16
texlab>    Compiling serde v1.0.130
texlab>    Compiling version_check v0.9.3
texlab>    Compiling lazy_static v1.4.0
texlab>    Compiling memchr v2.4.0
texlab>    Compiling ppv-lite86 v0.2.10
texlab>    Compiling siphasher v0.3.5
texlab>    Compiling log v0.4.14
texlab>    Compiling new_debug_unreachable v1.0.4
texlab>    Compiling proc-macro-hack v0.5.19
texlab>    Compiling crossbeam-utils v0.8.5
texlab>    Compiling precomputed-hash v0.1.1
texlab>    Compiling unicode-segmentation v1.7.1
texlab>    Compiling mac v0.1.1
texlab>    Compiling scopeguard v1.1.0
texlab>    Compiling matches v0.1.8
texlab>    Compiling tinyvec_macros v0.1.0
texlab>    Compiling utf-8 v0.7.6
texlab>    Compiling once_cell v1.8.0
texlab>    Compiling version_check v0.1.5
texlab>    Compiling ahash v0.4.7
texlab>    Compiling radium v0.5.3
texlab>    Compiling percent-encoding v2.1.0
texlab>    Compiling unic-char-range v0.9.0
texlab>    Compiling bitflags v1.2.1
texlab>    Compiling unic-common v0.9.0
texlab>    Compiling ucd-trie v0.1.3
texlab>    Compiling bytes v0.5.6
texlab>    Compiling either v1.6.1
texlab>    Compiling v_escape v0.13.2
texlab>    Compiling crossbeam-epoch v0.9.5
texlab>    Compiling tap v1.0.1
texlab>    Compiling funty v1.1.0
texlab>    Compiling regex-syntax v0.6.25
texlab>    Compiling wyz v0.2.0
texlab>    Compiling static_assertions v1.1.0
texlab>    Compiling smallvec v1.6.1
texlab>    Compiling xmlparser v0.13.3
texlab>    Compiling rayon-core v1.9.1
texlab>    Compiling v_htmlescape v0.10.4
texlab>    Compiling maybe-uninit v2.0.0
texlab>    Compiling fnv v1.0.7
texlab>    Compiling strum v0.19.5
texlab>    Compiling cfg-if v0.1.10
texlab>    Compiling ryu v1.0.5
texlab>    Compiling stable_deref_trait v1.2.0
texlab>    Compiling gnaw v0.0.2
texlab>    Compiling serde_json v1.0.68
texlab>    Compiling stringreader v0.1.1
texlab>    Compiling oorandom v11.1.3
texlab>    Compiling rustc-hash v1.1.0
texlab>    Compiling unicode-width v0.1.8
texlab>    Compiling itoa v0.4.7
texlab>    Compiling any_ascii v0.1.7
texlab>    Compiling crc32fast v1.2.1
texlab>    Compiling cc v1.0.68
texlab>    Compiling encoding_rs v0.8.28
texlab>    Compiling fixedbitset v0.2.0
texlab>    Compiling anyhow v1.0.44
texlab>    Compiling strsim v0.8.0
texlab>    Compiling indextree v4.3.1
texlab>    Compiling same-file v1.0.6
texlab>    Compiling ansi_term v0.11.0
texlab>    Compiling beef v0.5.0
texlab>    Compiling vec_map v0.8.2
texlab>    Compiling adler v1.0.2
texlab>    Compiling byteorder v1.4.3
texlab>    Compiling utf8-ranges v1.0.4
texlab>    Compiling text-size v1.1.0
texlab>    Compiling remove_dir_all v0.5.3
texlab>    Compiling convert_case v0.4.0
texlab>    Compiling fixedbitset v0.4.0
texlab>    Compiling cancellation v0.1.0
texlab>    Compiling instant v0.1.9
texlab>    Compiling phf_shared v0.8.0
texlab>    Compiling futf v0.1.4
texlab>    Compiling unicode-bidi v0.3.5
texlab>    Compiling tinyvec v1.2.0
texlab>    Compiling nom v6.1.2
texlab>    Compiling ahash v0.7.4
texlab>    Compiling proc-macro-error-attr v1.0.4
texlab>    Compiling proc-macro-error v1.0.4
texlab>    Compiling lock_api v0.4.4
texlab>    Compiling memoffset v0.6.4
texlab>    Compiling num-traits v0.2.14
texlab>    Compiling indexmap v1.6.2
texlab>    Compiling num-integer v0.1.44
texlab>    Compiling crossbeam-utils v0.7.2
texlab>    Compiling rayon v1.5.1
texlab>    Compiling miniz_oxide v0.4.4
texlab>    Compiling unic-char-property v0.9.0
texlab>    Compiling form_urlencoded v1.0.1
texlab>    Compiling thread_local v1.1.3
texlab>    Compiling hashbrown v0.9.1
texlab>    Compiling unic-ucd-version v0.9.0
texlab>    Compiling pest v2.1.3
texlab>    Compiling itertools v0.9.0
texlab>    Compiling itertools v0.10.1
texlab>    Compiling nom v4.2.3
texlab>    Compiling heck v0.3.3
texlab>    Compiling buf-min v0.1.1
texlab>    Compiling owning_ref v0.3.3
texlab>    Compiling roxmltree v0.13.1
texlab>    Compiling textwrap v0.11.0
texlab>    Compiling lexical-sort v0.3.1
texlab>    Compiling walkdir v2.3.2
texlab>    Compiling fxhash v0.2.1
texlab>    Compiling bibutils-sys v0.1.1
texlab>    Compiling tendril v0.4.2
texlab>    Compiling unicode-normalization v0.1.19
texlab>    Compiling unic-ucd-segment v0.9.0
texlab>    Compiling unic-ucd-category v0.9.0
texlab>    Compiling fuzzy-matcher v0.3.7
texlab>    Compiling semver-parser v0.10.2
texlab>    Compiling aho-corasick v0.7.18
texlab>    Compiling time v0.1.44
texlab>    Compiling getrandom v0.2.3
texlab>    Compiling parking_lot_core v0.8.3
texlab>    Compiling num_cpus v1.13.0
texlab>    Compiling rand v0.4.6
texlab>    Compiling atty v0.2.14
texlab>    Compiling fsevent-sys v4.0.0
texlab>    Compiling filetime v0.2.14
texlab>    Compiling fern v0.6.0
texlab>    Compiling idna v0.2.3
texlab>    Compiling unic-segment v0.9.0
texlab>    Compiling quote v1.0.9
texlab>    Compiling crossbeam-channel v0.5.1
texlab>    Compiling bitvec v0.19.5
texlab>    Compiling smallvec v0.6.14
texlab>    Compiling rand_core v0.6.3
texlab>    Compiling uuid v0.8.2
texlab>    Compiling threadpool v1.8.1
texlab>    Compiling parking_lot v0.11.1
texlab>    Compiling rand_core v0.5.1
texlab>    Compiling clap v2.33.3
texlab>    Compiling regex v1.5.4
texlab>    Compiling notify v5.0.0-pre.10
texlab>    Compiling parking_lot_core v0.2.14
texlab>    Compiling petgraph v0.5.1
texlab>    Compiling petgraph v0.6.0
texlab>    Compiling hashbrown v0.11.2
texlab>    Compiling encoding_rs_io v0.1.7
texlab>    Compiling rand_chacha v0.3.1
texlab>    Compiling rand_pcg v0.2.1
texlab>    Compiling rand_chacha v0.2.2
texlab>    Compiling flate2 v1.0.22
texlab>    Compiling crossbeam-deque v0.8.0
texlab>    Compiling titlecase v1.1.0
texlab>    Compiling parking_lot v0.4.8
texlab>    Compiling lasso v0.5.1
texlab>    Compiling rand v0.8.4
texlab>    Compiling rand v0.7.3
texlab>    Compiling chashmap v2.2.2
texlab>    Compiling tempfile v3.2.0
texlab>    Compiling phf_generator v0.8.0
texlab>    Compiling phf_codegen v0.8.0
texlab>    Compiling string_cache_codegen v0.5.1
texlab>    Compiling markup5ever v0.10.1
texlab>    Compiling phf_macros v0.8.0
texlab>    Compiling html5ever v0.25.1
texlab>    Compiling v_escape_derive v0.8.4
texlab>    Compiling thiserror-impl v1.0.25
texlab>    Compiling strum_macros v0.19.4
texlab>    Compiling salsa-macros v0.15.2
texlab>    Compiling serde_repr v0.1.7
texlab>    Compiling structopt-derive v0.4.16
texlab>    Compiling logos-derive v0.12.0
texlab>    Compiling derive_more v0.99.16
texlab>    Compiling phf v0.8.0
texlab>    Compiling thiserror v1.0.25
texlab>    Compiling salsa v0.15.2
texlab>    Compiling structopt v0.3.23
texlab>    Compiling logos v0.12.0
texlab>    Compiling string_cache v0.8.1
texlab>    Compiling smartstring v0.2.6
texlab>    Compiling url v2.2.2
texlab>    Compiling cervine v0.0.6
texlab>    Compiling chrono v0.4.19
texlab>    Compiling semver v0.11.0
texlab>    Compiling string-interner v0.12.2
texlab>    Compiling triomphe v0.1.3
texlab>    Compiling smol_str v0.1.18
texlab>    Compiling multimap v0.8.3
texlab>    Compiling cstree v0.6.1
texlab>    Compiling lazy-transform-str v0.0.6
texlab>    Compiling csl v0.0.1 (https://github.com/cormacrelf/citeproc-rs?rev=5252fbd8d2046a5a7d5cdcee6c6cb39bd0f1a7f3#5252fbd8)
texlab>    Compiling lsp-types v0.90.0
texlab>    Compiling lsp-server v0.5.2
texlab>    Compiling xml5ever v0.16.1
texlab>    Compiling markup5ever_rcdom v0.1.0
texlab>    Compiling html2md v0.2.13
texlab>    Compiling citeproc-io v0.1.0 (https://github.com/cormacrelf/citeproc-rs?rev=5252fbd8d2046a5a7d5cdcee6c6cb39bd0f1a7f3#5252fbd8)
texlab>    Compiling citeproc-db v0.1.0 (https://github.com/cormacrelf/citeproc-rs?rev=5252fbd8d2046a5a7d5cdcee6c6cb39bd0f1a7f3#5252fbd8)
texlab>    Compiling citeproc-proc v0.1.0 (https://github.com/cormacrelf/citeproc-rs?rev=5252fbd8d2046a5a7d5cdcee6c6cb39bd0f1a7f3#5252fbd8)
texlab>    Compiling citeproc v0.0.1 (https://github.com/cormacrelf/citeproc-rs?rev=5252fbd8d2046a5a7d5cdcee6c6cb39bd0f1a7f3#5252fbd8)
texlab>    Compiling texlab v3.3.0 (/private/tmp/nix-build-texlab-3.3.0.drv-0/source)
texlab>     Finished release [optimized] target(s) in 3m 06s
texlab> Executing cargoInstallPostBuildHook
texlab> Finished cargoInstallPostBuildHook
texlab> Finished cargoBuildHook
texlab> running tests
texlab> Executing cargoCheckHook
texlab> ++ cargo test -j 12 --release --target x86_64-apple-darwin --frozen -- --test-threads=12
texlab>    Compiling matches v0.1.8
texlab>    Compiling scopeguard v1.1.0
texlab>    Compiling once_cell v1.8.0
texlab>    Compiling tinyvec_macros v0.1.0
texlab>    Compiling ahash v0.4.7
texlab>    Compiling ucd-trie v0.1.3
texlab>    Compiling unic-common v0.9.0
texlab>    Compiling unic-char-range v0.9.0
texlab>    Compiling funty v1.1.0
texlab>    Compiling smallvec v1.6.1
texlab>    Compiling bytes v0.5.6
texlab>    Compiling either v1.6.1
texlab>    Compiling wyz v0.2.0
texlab>    Compiling static_assertions v1.1.0
texlab>    Compiling tap v1.0.1
texlab>    Compiling ppv-lite86 v0.2.10
texlab>    Compiling xmlparser v0.13.3
texlab>    Compiling gnaw v0.0.2
texlab>    Compiling strum v0.19.5
texlab>    Compiling fnv v1.0.7
texlab>    Compiling cfg-if v0.1.10
texlab>    Compiling stable_deref_trait v1.2.0
texlab>    Compiling oorandom v11.1.3
texlab>    Compiling stringreader v0.1.1
texlab>    Compiling rustc-hash v1.1.0
texlab>    Compiling itoa v0.4.7
texlab>    Compiling any_ascii v0.1.7
texlab>    Compiling unicode-width v0.1.8
texlab>    Compiling fixedbitset v0.2.0
texlab>    Compiling strsim v0.8.0
texlab>    Compiling adler v1.0.2
texlab>    Compiling ansi_term v0.11.0
texlab>    Compiling indextree v4.3.1
texlab>    Compiling byteorder v1.4.3
texlab>    Compiling same-file v1.0.6
texlab>    Compiling vec_map v0.8.2
texlab>    Compiling fixedbitset v0.4.0
texlab>    Compiling text-size v1.1.0
texlab>    Compiling remove_dir_all v0.5.3
texlab>    Compiling linked-hash-map v0.5.4
texlab>    Compiling dtoa v0.4.8
texlab>    Compiling cancellation v0.1.0
texlab>    Compiling unindent v0.1.7
texlab>    Compiling similar v1.3.0
texlab>    Compiling instant v0.1.9
texlab>    Compiling tinyvec v1.2.0
texlab>    Compiling unicode-bidi v0.3.5
texlab>    Compiling form_urlencoded v1.0.1
texlab>    Compiling lock_api v0.4.4
texlab>    Compiling unic-char-property v0.9.0
texlab>    Compiling unic-ucd-version v0.9.0
texlab>    Compiling pest v2.1.3
texlab>    Compiling itertools v0.9.0
texlab>    Compiling itertools v0.10.1
texlab>    Compiling thread_local v1.1.3
texlab>    Compiling hashbrown v0.9.1
texlab>    Compiling owning_ref v0.3.3
texlab>    Compiling textwrap v0.11.0
texlab>    Compiling buf-min v0.1.1
texlab>    Compiling lexical-sort v0.3.1
texlab>    Compiling roxmltree v0.13.1
texlab>    Compiling walkdir v2.3.2
texlab>    Compiling fxhash v0.2.1
texlab>    Compiling yaml-rust v0.4.5
texlab>    Compiling crossbeam-utils v0.8.5
texlab>    Compiling radium v0.5.3
texlab>    Compiling bitflags v1.2.1
texlab>    Compiling indoc v1.0.3
texlab>    Compiling unic-ucd-segment v0.9.0
texlab>    Compiling unic-ucd-category v0.9.0
texlab>    Compiling ryu v1.0.5
texlab>    Compiling maybe-uninit v2.0.0
texlab>    Compiling fuzzy-matcher v0.3.7
texlab>    Compiling crc32fast v1.2.1
texlab>    Compiling encoding_rs v0.8.28
texlab>    Compiling anyhow v1.0.44
texlab>    Compiling unicode-normalization v0.1.19
texlab>    Compiling getrandom v0.2.3
texlab>    Compiling parking_lot_core v0.8.3
texlab>    Compiling num_cpus v1.13.0
texlab>    Compiling getrandom v0.1.16
texlab>    Compiling rand v0.4.6
texlab>    Compiling atty v0.2.14
texlab>    Compiling fsevent-sys v4.0.0
texlab>    Compiling filetime v0.2.14
texlab>    Compiling terminal_size v0.1.17
texlab>    Compiling memoffset v0.6.4
texlab>    Compiling num-traits v0.2.14
texlab>    Compiling indexmap v1.6.2
texlab>    Compiling crossbeam-utils v0.7.2
texlab>    Compiling miniz_oxide v0.4.4
texlab>    Compiling fern v0.6.0
texlab>    Compiling bitvec v0.19.5
texlab>    Compiling crossbeam-channel v0.5.1
texlab> error: could not compile `bitvec`
texlab> Caused by:
texlab>   process didn't exit successfully: `rustc --crate-name bitvec --edition=2018 /private/tmp/nix-build-texlab-3.3.0.drv-0/texlab-3.3.0-vendor.tar.gz/bitvec/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts --crate-type lib --emit=dep-info,metadata,link -C opt-level=3 --cfg 'feature="alloc"' --cfg 'feature="std"' -C metadata=4724639679c5a21b -C extra-filename=-4724639679c5a21b --out-dir /private/tmp/nix-build-texlab-3.3.0.drv-0/source/target/x86_64-apple-darwin/release/deps --target x86_64-apple-darwin -C linker=/nix/store/s5yid9p7xgdn2bnh6yys2817y1a71jpr-clang-wrapper-7.1.0/bin/cc -L dependency=/private/tmp/nix-build-texlab-3.3.0.drv-0/source/target/x86_64-apple-darwin/release/deps -L dependency=/private/tmp/nix-build-texlab-3.3.0.drv-0/source/target/release/deps --extern funty=/private/tmp/nix-build-texlab-3.3.0.drv-0/source/target/x86_64-apple-darwin/release/deps/libfunty-92e2c2c741f4ae60.rmeta --extern radium=/private/tmp/nix-build-texlab-3.3.0.drv-0/source/target/x86_64-apple-darwin/release/deps/libradium-45c00e9e333fd999.rmeta --extern tap=/private/tmp/nix-build-texlab-3.3.0.drv-0/source/target/x86_64-apple-darwin/release/deps/libtap-d288bc4e2d972218.rmeta --extern wyz=/private/tmp/nix-build-texlab-3.3.0.drv-0/source/target/x86_64-apple-darwin/release/deps/libwyz-288e005017ec1c00.rmeta --cap-lints allow` (signal: 6, SIGABRT: process abort signal)
texlab> warning: build failed, waiting for other jobs to finish...
texlab> error: build failed
error: builder for '/nix/store/c8c6p5kgs9ahwmi6m5vwfgmmi2652cq5-texlab-3.3.0.drv' failed with exit code 101;
       last 10 log lines:
       >    Compiling miniz_oxide v0.4.4
       >    Compiling fern v0.6.0
       >    Compiling bitvec v0.19.5
       >    Compiling crossbeam-channel v0.5.1
       > error: could not compile `bitvec`
       >
       > Caused by:
       >   process didn't exit successfully: `rustc --crate-name bitvec --edition=2018 /private/tmp/nix-build-texlab-3.3.0.drv-0/texlab-3.3.0-vendor.tar.gz/bitvec/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts --crate-type lib --emit=dep-info,metadata,link -C opt-level=3 --cfg 'feature="alloc"' --cfg 'feature="std"' -C metadata=4724639679c5a21b -C extra-filename=-4724639679c5a21b --out-dir /private/tmp/nix-build-texlab-3.3.0.drv-0/source/target/x86_64-apple-darwin/release/deps --target x86_64-apple-darwin -C linker=/nix/store/s5yid9p7xgdn2bnh6yys2817y1a71jpr-clang-wrapper-7.1.0/bin/cc -L dependency=/private/tmp/nix-build-texlab-3.3.0.drv-0/source/target/x86_64-apple-darwin/release/deps -L dependency=/private/tmp/nix-build-texlab-3.3.0.drv-0/source/target/release/deps --extern funty=/private/tmp/nix-build-texlab-3.3.0.drv-0/source/target/x86_64-apple-darwin/release/deps/libfunty-92e2c2c741f4ae60.rmeta --extern radium=/private/tmp/nix-build-texlab-3.3.0.drv-0/source/target/x86_64-apple-darwin/release/deps/libradium-45c00e9e333fd999.rmeta --extern tap=/private/tmp/nix-build-texlab-3.3.0.drv-0/source/target/x86_64-apple-darwin/release/deps/libtap-d288bc4e2d972218.rmeta --extern wyz=/private/tmp/nix-build-texlab-3.3.0.drv-0/source/target/x86_64-apple-darwin/release/deps/libwyz-288e005017ec1c00.rmeta --cap-lints allow` (signal: 6, SIGABRT: process abort signal)
       > warning: build failed, waiting for other jobs to finish...
       > error: build failed
       For full logs, run 'nix log /nix/store/c8c6p5kgs9ahwmi6m5vwfgmmi2652cq5-texlab-3.3.0.drv'.
error: 1 dependencies of derivation '/nix/store/qdk5rmxvzci0qwpivc4xgpwsa790vd7n-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lszilsc8cmrvgjzwls2mh042x3gl2vzz-darwin-system-21.11.20211022.1cab3e2+darwin4.e1a3f72.drv' failed to build
```
