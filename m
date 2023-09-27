From: "BridgerB" <BridgerB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: surrealdb
Date: Wed, 27 Sep 2023 01:12:06 +0000
Message-ID: <257539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257539
X-GitHub-Login: BridgerB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Nixos with unstable.
2. Rebuild

### Build log
```
   Compiling axum-server v0.5.1
   Compiling test-log v0.2.12
   Compiling glob v0.3.1
   Compiling rquickjs-core v0.4.0-beta.4
   Compiling rquickjs-macro v0.4.0-beta.4
   Compiling librocksdb-sys v0.11.0+8.1.1
   Compiling rquickjs v0.4.0-beta.4
   Compiling rocksdb v0.21.0
   Compiling surrealdb v1.0.0 (/build/source/lib)
warning: unused import: `crate::key::debug`
  --> lib/src/kvs/tx.rs:10:5
   |
10 | use crate::key::debug;
   |     ^^^^^^^^^^^^^^^^^
   |
   = note: `#[warn(unused_imports)]` on by default

warning: `surrealdb` (lib) generated 1 warning (1 duplicate)
   Compiling surreal v1.0.0 (/build/source)
warning: `surrealdb` (lib) generated 1 warning (run `cargo fix --lib -p surrealdb` to apply 1 suggestion)
thread 'main' panicked at 'called `Option::unwrap()` on a `None` value', cargo-auditable/src/rustc_wrapper.rs:91:39
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: could not compile `surreal` (bin "surreal")
warning: build failed, waiting for other jobs to finish...
error: builder for '/nix/store/wzrfhxg6b7pr3zj477sq61nnvsm43sr6-surrealdb-1.0.0.drv' failed with exit code 101
error: 1 dependencies of derivation '/nix/store/iqmcx1hybp4jrvny7jx7w1skbs1fczkn-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bc17gzdfb3va3961ilmhgrjiylf30ymp-nixos-system-nixos-23.11pre528952.6500b4580c2a.drv' failed to build
 ✘  bridger@nixos  ~ 
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.54, NixOS, 23.11 (Tapir), 23.11pre527911.e35dcc04a385`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257539
