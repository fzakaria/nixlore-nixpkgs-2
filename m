From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plrust: init at 1.2.6
Date: Thu, 05 Oct 2023 08:58:04 +0000
Message-ID: <259146.c1748417906@nixpkgs.nixlore.dev>
In-Reply-To: <259146@nixpkgs.nixlore.dev>
References: <259146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259146#issuecomment-1748417906
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently I'm stuck at 
```
plrust> error: failed to run custom build command for `pgrx-pg-sys v0.10.1`
plrust> Caused by:
plrust>   process didn't exit successfully: `/build/source/target/release/build/pgrx-pg-sys-7f133fc3361fe49c/build-script-build` (exit status: 1)
plrust>   --- stdout
plrust>   cargo:rerun-if-env-changed=PGRX_BUILD_VERBOSE
plrust>   cargo:rerun-if-env-changed=PGRX_PG_SYS_GENERATE_BINDINGS_FOR_RELEASE
plrust>   cargo:rerun-if-env-changed=PGRX_PG_CONFIG_PATH
plrust>   cargo:rerun-if-env-changed=PGRX_PG_CONFIG_AS_ENV
plrust>   cargo:rerun-if-env-changed=LLVM_CONFIG_PATH
plrust>   cargo:rerun-if-env-changed=LIBCLANG_PATH
plrust>   cargo:rerun-if-env-changed=LIBCLANG_STATIC_PATH
plrust>   cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS
plrust>   cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS_x86_64-unknown-linux-gnu
plrust>   cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS_x86_64_unknown_linux_gnu
plrust>   cargo:rerun-if-env-changed=PGRX_PG_SYS_GENERATE_BINDINGS_FOR_RELEASE
plrust>   cargo:rerun-if-changed=include
plrust>   cargo:rerun-if-changed=cshim
plrust>   cargo:rerun-if-env-changed=PGRX_PG_SYS_GENERATE_BINDINGS_FOR_RELEASE
plrust>   --- stderr
plrust>   build_paths=BuildPaths { manifest_dir: "/build/plrust-1.2.6-vendor.tar.gz/pgrx-pg-sys", out_dir: "/build/source/target/x86_64-unknown-linux-gnu/release/build/pgrx-pg-sys-51c5758bbb7dd908/out", src_dir: "/build/plrust-1.2.6-vendor.tar.gz/pgrx-pg-sys/src/include", shim_src: "/build/plrust-1.2.6-vendor.tar.gz/pgrx-pg-sys/cshim", shim_dst: "/build/source/target/x86_64-unknown-linux-gnu/release/build/pgrx-pg-sys-51c5758bbb7dd908/out/cshim" }
plrust>   Error: $PGRX_HOME does not exist
plrust>   Location:
plrust>       /build/plrust-1.2.6-vendor.tar.gz/pgrx-pg-config/src/lib.rs:536:28
```

Perhaps a user of this could help me understand what the purpose of `PGRX_HOME` is and what could be a reasonable value for it? (@sekunho ?)
