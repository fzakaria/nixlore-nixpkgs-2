From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emscripten: 2.0.10 -> 2.0.26
Date: Tue, 10 Aug 2021 15:07:26 +0000
Message-ID: <133217.c896110727@nixpkgs.nixlore.dev>
In-Reply-To: <133217@nixpkgs.nixlore.dev>
References: <133217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133217#issuecomment-896110727
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had an error
```
asm-ld: error: unknown argument: --import-undefined
wasm-ld: error: unknown argument: --export-if-defined=emscripten_stack_get_end
wasm-ld: error: unknown argument: --export-if-defined=emscripten_stack_get_free
wasm-ld: error: unknown argument: --export-if-defined=emscripten_stack_init
wasm-ld: error: unknown argument: --export-if-defined=stackSave
wasm-ld: error: unknown argument: --export-if-defined=stackRestore
wasm-ld: error: unknown argument: --export-if-defined=stackAlloc
wasm-ld: error: unknown argument: --export-if-defined=fflush
wasm-ld: error: unknown argument: --export-if-defined=__errno_location
wasm-ld: error: unknown argument: --export-if-defined=__start_em_asm
wasm-ld: error: unknown argument: --export-if-defined=__stop_em_asm
emcc: error: '/nix/store/9q0790xyaz1gk807phblx8i64f0z9jhh-emscripten-llvm-2.0.26/bin/wasm-ld -o a.out.wasm-ld -o a.out.wasm /private/tmp/nix-build-emscripten-2.0.26.drv-1/emscripten_temp_nkqtgwic/test_0.o -L/nix/store/0md724jj0chyxs7xw56dbps8hiqcql2n-emscripten-2.0.26/share/emscripten/cache/sysroot/lib/wasm32-emscripten/lto /nix/store/0md724jj0chyxs7xw56dbps8hiqcql2n-emscripten-2.0.26/share/emscripten/cache/sysroot/lib/wasm32-emscriptenlto/crt1.o -lGL -lal -lhtml5 -lc -lcompiler_rt -lc++-noexcept -lc++abi-noexcept -ldlmalloc -lstandalonewasm -lc_rt_wasm -lsockets -mllvm -combiner-global-alias-analysis=false -mllvm -enable-emscripten-sjlj -mllvm -disable-lsr --import-undefined --strip-debug --export-if-defined=emscripten_stack_get_end --export-if-defined=emscripten_stack_get_free --export-if-defined=emscripten_stack_init --export-if-defined=stackSave --export-if-defined=stackRestore --export-if-defined=stackAlloc --export-if-defined=fflush --export-if-defined=__errno_location --export-if-defined=__start_em_asm --export-if-defined=__stop_em_asm --export-table -z stack-size=5242880 --initial-memory=16777216 --max-memory=16777216 --global-base=1024' failed (returned !)
```
