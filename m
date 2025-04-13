From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zig` cross-compilation fails: zig0: command not found
Date: Sun, 13 Apr 2025 08:39:50 +0000
Message-ID: <224266.c2799861897@nixpkgs.nixlore.dev>
In-Reply-To: <224266@nixpkgs.nixlore.dev>
References: <224266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224266#issuecomment-2799861897
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zig 0.14 fails with a different error: ([full log](https://paste.fliegendewurst.eu/zjoH7d.log))

```
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j32 SHELL=/nix/store/7rm7hcwjidn1f4j2mfpk4sqh70m1cd21-bash-5.2p37/bin/bash
[ 10%] Building C object CMakeFiles/zig-wasm2c.dir/stage1/wasm2c.c.o
[ 10%] Building CXX object CMakeFiles/zigcpp.dir/src/zig_llvm.cpp.o
[ 15%] Building CXX object CMakeFiles/zigcpp.dir/src/zig_clang.cpp.o
[ 31%] Building CXX object CMakeFiles/zigcpp.dir/src/zig_clang_cc1_main.cpp.o
[ 31%] Building CXX object CMakeFiles/zigcpp.dir/src/zig_llvm-ar.cpp.o
[ 31%] Building CXX object CMakeFiles/zigcpp.dir/src/zig_clang_driver.cpp.o
[ 36%] Building CXX object CMakeFiles/zigcpp.dir/src/zig_clang_cc1as_main.cpp.o
[ 42%] Linking C executable zig-wasm2c
[ 42%] Built target zig-wasm2c
[ 47%] Converting /build/source/stage1/zig1.wasm to /build/source/build/zig1.c
/nix/store/7rm7hcwjidn1f4j2mfpk4sqh70m1cd21-bash-5.2p37/bin/bash: line 1: zig-wasm2c: command not found
make[2]: *** [CMakeFiles/zig1.dir/build.make:75: zig1.c] Error 127
make[1]: *** [CMakeFiles/Makefile2:162: CMakeFiles/zig1.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 52%] Linking CXX static library zigcpp/libzigcpp.a
[ 52%] Built target zigcpp
make: *** [Makefile:136: all] Error 2
```
