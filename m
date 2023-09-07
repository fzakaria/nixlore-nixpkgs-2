From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pax-utils: Fix build on non-Linux by disabling libcap
Date: Thu, 07 Sep 2023 17:00:36 +0000
Message-ID: <245135.c1710497582@nixpkgs.nixlore.dev>
In-Reply-To: <245135@nixpkgs.nixlore.dev>
References: <245135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245135#issuecomment-1710497582
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
llvmPackages_8.compiler-rt.out                  261,124 x /nix/store/81637fa4va250y8kyv5azjyw25r7icdw-compiler-rt-libc-8.0.1/lib/darwin/libclang_rt.ubsan_osx_dynamic.dylib
llvmPackages_8.compiler-rt.out                        0 s /nix/store/81637fa4va250y8kyv5azjyw25r7icdw-compiler-rt-libc-8.0.1/lib/libclang_rt.ubsan_osx_dynamic.dylib
llvmPackages_9.compiler-rt-libc.out             266,300 x /nix/store/cz79ga7rhjysn2ddhhrlsgbdmlmv2x67-compiler-rt-libc-9.0.1/lib/darwin/libclang_rt.ubsan_osx_dynamic.dylib
llvmPackages_9.compiler-rt-libc.out                   0 s /nix/store/cz79ga7rhjysn2ddhhrlsgbdmlmv2x67-compiler-rt-libc-9.0.1/lib/libclang_rt.ubsan_osx_dynamic.dylib
llvmPackages.compiler-rt-no-libc.out            255,620 x /nix/store/n0hxzw54kpkpmcdhw4r59xc9aw8d84jz-compiler-rt-libc-7.1.0/lib/darwin/libclang_rt.ubsan_osx_dynamic.dylib
llvmPackages.compiler-rt-no-libc.out                  0 s /nix/store/n0hxzw54kpkpmcdhw4r59xc9aw8d84jz-compiler-rt-libc-7.1.0/lib/libclang_rt.ubsan_osx_dynamic.dylib
llvmPackages_12.compiler-rt-libc.out            273,416 x /nix/store/kjdr1kwp0rkzyvcp2mkl4xfa95vv4cxx-compiler-rt-libc-12.0.1/lib/darwin/libclang_rt.ubsan_osx_dynamic.dylib
llvmPackages_12.compiler-rt-libc.out                  0 s /nix/store/kjdr1kwp0rkzyvcp2mkl4xfa95vv4cxx-compiler-rt-libc-12.0.1/lib/libclang_rt.ubsan_osx_dynamic.dylib
llvmPackages_5.compiler-rt.out                  231,836 x /nix/store/h54ygvxlnknhv3cc8q6wsikf51p8a6n3-compiler-rt-5.0.2/lib/darwin/libclang_rt.ubsan_osx_dynamic.dylib
llvmPackages_5.compiler-rt.out                        0 s /nix/store/h54ygvxlnknhv3cc8q6wsikf51p8a6n3-compiler-rt-5.0.2/lib/libclang_rt.ubsan_osx_dynamic.dylib
llvmPackages_6.compiler-rt.out                  244,596 x /nix/store/q6g7ibqsy3441175lpn5v89hi5vvhlkz-compiler-rt-6.0.1/lib/darwin/libclang_rt.ubsan_osx_dynamic.dylib
llvmPackages_6.compiler-rt.out                        0 s /nix/store/q6g7ibqsy3441175lpn5v89hi5vvhlkz-compiler-rt-6.0.1/lib/libclang_rt.ubsan_osx_dynamic.dylib
llvmPackages_11.compiler-rt.out                 272,956 x /nix/store/f93g7vv8xvmyxnsy5lihy9mv6m5mab5d-compiler-rt-libc-11.1.0/lib/darwin/libclang_rt.ubsan_osx_dynamic.dylib
llvmPackages_11.compiler-rt.out                       0 s /nix/store/f93g7vv8xvmyxnsy5lihy9mv6m5mab5d-compiler-rt-libc-11.1.0/lib/libclang_rt.ubsan_osx_dynamic.dylib
llvmPackages.compiler-rt.out                    255,620 x /nix/store/pninkv64138yrbm7dsbmrxcpcwqalm6x-compiler-rt-libc-7.1.0/lib/darwin/libclang_rt.ubsan_osx_dynamic.dylib
llvmPackages.compiler-rt.out                          0 s /nix/store/pninkv64138yrbm7dsbmrxcpcwqalm6x-compiler-rt-libc-7.1.0/lib/libclang_rt.ubsan_osx_dynamic.dylib
llvmPackages_10.compiler-rt-libc.out            267,740 x /nix/store/n1c2q3ijmwxclz6b15h24hsjxb5gwg1j-compiler-rt-libc-10.0.1/lib/darwin/libclang_rt.ubsan_osx_dynamic.dylib
llvmPackages_10.compiler-rt-libc.out                  0 s /nix/store/n1c2q3ijmwxclz6b15h24hsjxb5gwg1j-compiler-rt-libc-10.0.1/lib/libclang_rt.ubsan_osx_dynamic.dylib
```

don't know why it fails
