From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlab 3.2.0 build failed
Date: Sun, 03 Oct 2021 12:46:10 +0000
Message-ID: <140369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140369
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
build failed

### Steps To Reproduce
Steps to reproduce the behavior:
```console
nix-build '<nixpkgs>' -A texlab
```
### Expected behavior
```console
bzcat wfxy64nm9qkn5wkj4mwmhh5gjfhmz0-texlab-3.2.0.drv.bz2 
```
```console
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/wa9r37gpjd4cmr23kfhk5d50j485p5s7-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/kla3l62yjqcsr9ibclflvx8h1iapb0yi-texlab-3.2.0-vendor.tar.gz
Finished cargoSetupPostUnpackHook
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
Executing cargoSetupPostPatchHook
Validating consistency between /private/tmp/nix-build-texlab-3.2.0.drv-0/source//Cargo.lock and /private/tmp/nix-build-texlab-3.2.0.drv-0/texlab-3.2.0-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing cargoBuildHook
++ env CC_x86_64-apple-darwin=/nix/store/gsf62i0m9a3lbvnlvci9nlranvx7ncrw-clang-wrapper-7.1.0/bin/cc CXX_x86_64-apple-darwin=/nix/store/gsf62i0m9a3lbvnlvci9nlranvx7ncrw-clang-wrapper-7.1.0/bin/c++ CC_x86_64-apple-darwin=/nix/store/gsf62i0m9a3lbvnlvci9nlranvx7ncrw-clang-wrapper-7.1.0/bin/cc CXX_x86_64-apple-darwin=/nix/store/gsf62i0m9a3lbvnlvci9nlranvx7ncrw-clang-wrapper-7.1.0/bin/c++ cargo build -j 12 --target x86_64-apple-darwin --frozen --release
   Compiling libc v0.2.91
   Compiling proc-macro2 v1.0.24
   Compiling unicode-xid v0.2.1
   Compiling syn v1.0.65
   Compiling cfg-if v1.0.0
   Compiling autocfg v1.0.1
   Compiling serde v1.0.126
   Compiling serde_derive v1.0.126
   Compiling lazy_static v1.4.0
   Compiling getrandom v0.1.16
   Compiling memchr v2.4.0
   Compiling autocfg v0.1.7
   Compiling rand_core v0.4.2
   Compiling log v0.4.14
   Compiling siphasher v0.3.5
   Compiling ppv-lite86 v0.2.10
   Compiling maybe-uninit v2.0.0
   Compiling version_check v0.9.3
   Compiling ryu v1.0.5
   Compiling new_debug_unreachable v1.0.4
   Compiling scopeguard v1.1.0
   Compiling siphasher v0.2.3
   Compiling cfg-if v0.1.10
   Compiling precomputed-hash v0.1.1
   Compiling serde_json v1.0.64
   Compiling proc-macro-hack v0.5.19
   Compiling mac v0.1.1
   Compiling string_cache_shared v0.3.0
   Compiling utf-8 v0.7.6
   Compiling semver-parser v0.7.0
   Compiling unicode-segmentation v1.7.1
   Compiling crossbeam-utils v0.8.5
   Compiling proc-macro2 v0.4.30
   Compiling version_check v0.1.5
   Compiling itoa v0.4.7
   Compiling ahash v0.4.7
   Compiling unicode-xid v0.1.0
   Compiling regex-syntax v0.6.25
   Compiling syn v0.15.44
   Compiling bitflags v1.2.1
   Compiling unic-char-range v0.9.0
   Compiling getrandom v0.2.2
   Compiling unic-common v0.9.0
   Compiling either v1.6.1
   Compiling xmlparser v0.10.0
   Compiling v_htmlescape v0.4.5
   Compiling once_cell v1.7.2
   Compiling crunchy v0.2.2
   Compiling tinyvec_macros v0.1.0
   Compiling stable_deref_trait v1.2.0
   Compiling tiny-keccak v2.0.2
   Compiling rayon-core v1.9.1
   Compiling fnv v1.0.7
   Compiling matches v0.1.8
   Compiling strum v0.15.0
   Compiling byteorder v1.4.3
   Compiling bit-vec v0.6.3
   Compiling rustc-hash v1.1.0
   Compiling cc v1.0.67
   Compiling percent-encoding v2.1.0
   Compiling fixedbitset v0.2.0
   Compiling stringreader v0.1.1
   Compiling fixedbitset v0.1.9
   Compiling unicode-width v0.1.8
   Compiling ordermap v0.3.5
   Compiling smallvec v1.6.1
   Compiling encoding_rs v0.8.28
   Compiling diff v0.1.12
   Compiling pico-args v0.4.1
   Compiling beef v0.5.0
   Compiling vec_map v0.8.2
   Compiling ansi_term v0.11.0
   Compiling utf8-ranges v1.0.4
   Compiling strsim v0.8.0
   Compiling ucd-trie v0.1.3
   Compiling anyhow v1.0.40
   Compiling same-file v1.0.6
   Compiling convert_case v0.4.0
   Compiling remove_dir_all v0.5.3
   Compiling text-size v1.1.0
   Compiling cancellation v0.1.0
   Compiling instant v0.1.9
   Compiling rand_core v0.3.1
   Compiling phf_shared v0.8.0
   Compiling generational-arena v0.2.8
   Compiling indexmap v1.6.2
   Compiling memoffset v0.5.6
   Compiling crossbeam-utils v0.7.2
   Compiling crossbeam-epoch v0.8.2
   Compiling memoffset v0.6.3
   Compiling rayon v1.5.1
   Compiling rand_pcg v0.1.2
   Compiling rand_chacha v0.1.1
   Compiling rand v0.6.5
   Compiling lock_api v0.3.4
   Compiling lock_api v0.4.2
   Compiling futf v0.1.4
   Compiling phf_shared v0.7.24
   Compiling semver v0.9.0
   Compiling nom v5.1.2
   Compiling proc-macro-error-attr v1.0.4
   Compiling proc-macro-error v1.0.4
   Compiling heck v0.3.2
   Compiling hashbrown v0.9.1
   Compiling unic-char-property v0.9.0
   Compiling unic-ucd-version v0.9.0
   Compiling nom v4.2.3
   Compiling itertools v0.8.2
   Compiling itertools v0.10.0
   Compiling thread_local v1.1.3
   Compiling tinyvec v1.1.1
   Compiling owning_ref v0.3.3
   Compiling roxmltree v0.7.3
   Compiling unicode-bidi v0.3.4
   Compiling form_urlencoded v1.0.1
   Compiling bit-set v0.5.2
   Compiling textwrap v0.11.0
   Compiling petgraph v0.4.13
   Compiling fxhash v0.2.1
   Compiling walkdir v2.3.2
   Compiling rand_hc v0.1.0
   Compiling rand_isaac v0.1.1
   Compiling rand_xorshift v0.1.1
   Compiling bibutils-sys v0.1.1
   Compiling tendril v0.4.2
   Compiling phf v0.7.24
   Compiling rustc_version v0.2.3
   Compiling unic-ucd-segment v0.9.0
   Compiling lasso v0.5.0
   Compiling fuzzy-matcher v0.3.7
   Compiling unicode-normalization v0.1.17
   Compiling num_cpus v1.13.0
   Compiling time v0.1.43
   Compiling rand v0.4.6
   Compiling parking_lot_core v0.8.3
   Compiling atty v0.2.14
   Compiling filetime v0.2.14
   Compiling fsevent-sys v4.0.0
   Compiling quote v1.0.9
   Compiling rand_jitter v0.1.4
   Compiling rand_os v0.1.3
   Compiling dirs v1.0.5
   Compiling ena v0.14.0
   Compiling fern v0.6.0
   Compiling parking_lot_core v0.6.2
   Compiling parking_lot v0.9.0
   Compiling smallvec v0.6.14
   Compiling aho-corasick v0.7.18
   Compiling unic-segment v0.9.0
   Compiling crossbeam-channel v0.5.1
   Compiling quote v0.6.13
error: could not compile `quote`

Caused by:
  process didn't exit successfully: `rustc --crate-name quote /private/tmp/nix-build-texlab-3.2.0.drv-0/texlab-3.2.0-vendor.tar.gz/quote-0.6.13/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts --crate-type lib --emit=dep-info,metadata,link -C embed-bitcode=no -C debug-assertions=off --cfg 'feature="default"' --cfg 'feature="proc-macro"' -C metadata=6e2e471cfe4d0933 -C extra-filename=-6e2e471cfe4d0933 --out-dir /private/tmp/nix-build-texlab-3.2.0.drv-0/source/target/release/deps -C linker=/nix/store/gsf62i0m9a3lbvnlvci9nlranvx7ncrw-clang-wrapper-7.1.0/bin/cc -L dependency=/private/tmp/nix-build-texlab-3.2.0.drv-0/source/target/release/deps --extern proc_macro2=/private/tmp/nix-build-texlab-3.2.0.drv-0/source/target/release/deps/libproc_macro2-fdfcf965bae7dfeb.rmeta --cap-lints allow` (signal: 6, SIGABRT: process abort signal)
warning: build failed, waiting for other jobs to finish...
error: build failed
```
### Notify maintainers
@kira-bruneau

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.1.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20210922_bcd73eb`
 - channels(root): `"nixpkgs-21.11pre319254.b5182c214fa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: texlab
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140369
