From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaderc: 2019.1 -> 2020.1
Date: Fri, 24 Jul 2020 12:33:14 +0000
Message-ID: <93604.c663516111@nixpkgs.nixlore.dev>
In-Reply-To: <93604@nixpkgs.nixlore.dev>
References: <93604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93604#issuecomment-663516111
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this bump, building `libplacebo` fails with:
```
  [42/44] Compiling C++ object 'src/25a6634@@placebo@sha/glsl_glslang.cc.o'K[Ken.c.o'
  FAILED: src/25a6634@@placebo@sha/glsl_glslang.cc.o 
  g++ -Isrc/25a6634@@placebo@sha -Isrc -I../src -I../src/include -I../src/include/dummy -I../subprojects/xtalloc/include -I../subprojects/bstr/include -I/nix/store/fhdih4qf2hj168r1q90jj7rf0087bhk9-lcms2-2.10-dev/include -I/nix/store/10h8jy0j0vrnvw5yf77v4nnggbwypfnz-vulkan-headers-1.2.131.1/include -I/nix/store/6anqhjcik07x9srlyh7aw03binyx9bkx-epoxy-1.5.4-dev/include -I/usr/include/glslang -I/nix/store/yymrc0m2mz1cd94bm0wnkmxr9kigh68j-libplacebo-2.72.0/include/glslang -fdiagnostics-color=always -pipe -D_FILE_OFFSET_BITS=64 -std=c++11 -Wundef -Wshadow -Wparentheses -Wpointer-arith -fvisibility=hidden -fPIC -pthread -MD -MQ 'src/25a6634@@placebo@sha/glsl_glslang.cc.o' -MF 'src/25a6634@@placebo@sha/glsl_glslang.cc.o.d' -o 'src/25a6634@@placebo@sha/glsl_glslang.cc.o' -c ../src/glsl/glslang.cc
  ../src/glsl/glslang.cc:226:1: error: cannot convert '<brace-enclosed initializer list>' to 'int' in initialization
    226 | };
        | ^
```
