From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Wed, 23 Nov 2022 20:43:59 +0000
Message-ID: <201798.c1325638201@nixpkgs.nixlore.dev>
In-Reply-To: <201798@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#issuecomment-1325638201
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've looked at Darwin.

 Darwin build log
```
python3.10-sapling>    Compiling conch-parser v0.1.1 (/private/tmp/nix-build-python3.10-sapling-0.1.2022
1118-210929-cfbb68aa.drv-0/source/eden/scm/lib/third-party/conch-parser)
python3.10-sapling>    Compiling conch_parser v0.1.0 (/private/tmp/nix-build-python3.10-sapling-0.1.2022
1118-210929-cfbb68aa.drv-0/source/eden/scm/edenscmnative/conch_parser)
python3.10-sapling> error: linking with `/nix/store/v069wkyb6y6qw2bhpzag5kka19j7clgg-clang-wrapper-11.1.
0/bin/cc` failed: exit status: 1
python3.10-sapling>   |
python3.10-sapling>   = note: "/nix/store/v069wkyb6y6qw2bhpzag5kka19j7clgg-clang-wrapper-11.1.0/bin/cc" 
"-Wl,-exported_symbols_list,/private/tmp/nix-build-python3.10-sapling-0.1.20221118-210929-cfbb68aa.drv-0
/rustcvU4ZCh/list" "-arch" "arm64" "/private/tmp/nix-build-python3.10-sapling-0.1.20221118-210929-cfbb68
aa.drv-0/rustcvU4ZCh/symbols.o" "/private/tmp/nix-build-python3.10-sapling-0.1.20221118-210929-cfbb68aa.
drv-0/source/eden/scm/build/cargo-target/release/deps/conch_parser.conch_parser.39884371-cgu.0.rcgu.o" "
/private/tmp/nix-build-python3.10-sapling-0.1.20221118-210929-cfbb68aa.drv-0/source/eden/scm/build/cargo
-target/release/deps/conch_parser.conch_parser.39884371-cgu.1.rcgu.o" "/private/tmp/nix-build-python3.10
-sapling-0.1.20221118-210929-cfbb68aa.drv-0/source/eden/scm/build/cargo-target/release/deps/conch_parser
.conch_parser.39884371-cgu.10.rcgu.o" "/private/tmp/nix-build-python3.10-sapling-0.1.20221118-210929-cfb
b68aa.drv-0/source/eden/scm/build/cargo-target/release/deps/conch_parser.conch_parser.39884371-cgu.11.rc
gu.o" "/private/tmp/nix-build-python3.10-sapling-0.1.20221118-210929-cfbb68aa.drv-0/source/eden/scm/buil
d/cargo-target/release/deps/conch_parser.conch_parser.39884371-cgu.12.rcgu.o" "/private/tmp/nix-build-py
thon3.10-sapling-0.1.20221118-210929-cfbb68aa.drv-0/source/eden/scm/build/cargo-target/release/deps/conc
h_parser.conch_parser.39884371-cgu.13.rcgu.o" "/private/tmp/nix-build-python3.10-sapling-0.1.20221118-21
0929-cfbb68aa.drv-0/source/eden/scm/build/cargo-target/release/deps/conch_parser.conch_parser.39884371-c
gu.14.rcgu.o" "/private/tmp/nix-build-python3.10-sapling-0.1.20221118-210929-cfbb68aa.drv-0/source/eden/
scm/build/cargo-target/release/deps/conch_parser.conch_parser.39884371-cgu.15.rcgu.o" "/private/tmp/nix-
build-python3.10-sapling-0.1.20221118-210929-cfbb68aa.drv-0/source/eden/scm/build/cargo-target/release/d
eps/conch_parser.conch_parser.39884371-cgu.2.rcgu.o" "/private/tmp/nix-build-python3.10-sapling-0.1.2022
1118-210929-cfbb68aa.drv-0/source/eden/scm/build/cargo-target/release/deps/conch_parser.conch_parser.398
84371-cgu.3.rcgu.o" "/private/tmp/nix-build-python3.10-sapling-0.1.20221118-210929-cfbb68aa.drv-0/source
/eden/scm/build/cargo-target/release/deps/conch_parser.conch_parser.39884371-cgu.4.rcgu.o" "/private/tmp
/nix-build-python3.10-sapling-0.1.20221118-210929-cfbb68aa.drv-0/source/eden/scm/build/cargo-target/rele
ase/deps/conch_parser.conch_parser.39884371-cgu.5.rcgu.o" "/private/tmp/nix-build-python3.10-sapling-0.1
.20221118-210929-cfbb68aa.drv-0/source/eden/scm/build/cargo-target/release/deps/conch_parser.conch_parse
r.39884371-cgu.6.rcgu.o" "/private/tmp/nix-build-python3.10-sapling-0.1.20221118-210929-cfbb68aa.drv-0/s
ource/eden/scm/build/cargo-target/release/deps/conch_parser.conch_parser.39884371-cgu.7.rcgu.o" "/privat
e/tmp/nix-build-python3.10-sapling-0.1.20221118-210929-cfbb68aa.drv-0/source/eden/scm/build/cargo-target
/release/deps/conch_parser.conch_parser.39884371-cgu.8.rcgu.o" "/private/tmp/nix-build-python3.10-saplin
g-0.1.20221118-210929-cfbb68aa.drv-0/source/eden/scm/build/cargo-target/release/deps/conch_parser.conch_
parser.39884371-cgu.9.rcgu.o" "/private/tmp/nix-build-python3.10-sapling-0.1.20221118-210929-cfbb68aa.dr
v-0/source/eden/scm/build/cargo-target/release/deps/conch_parser.48is4v7njdgj2p3p.rcgu.o" "-L" "/private
/tmp/nix-build-python3.10-sapling-0.1.20221118-210929-cfbb68aa.drv-0/source/eden/scm/build/cargo-target/
release/deps" "-L" "/nix/store/gqjsjmpqmk10in55zg1jwlghdybcjf6b-rustc-1.64.0/lib/rustlib/aarch64-apple-d
arwin/lib" "/private/tmp/nix-build-python3.10-sapling-0.1.20221118-210929-cfbb68aa.drv-0/source/eden/scm
/build/cargo-target/release/deps/libcpython-b5f8dd225d1ddb56.rlib" "/private/tmp/nix-build-python3.10-sa
pling-0.1.20221118-210929-cfbb68aa.drv-0/source/eden/scm/build/cargo-target/release/deps/libnum_traits-7
8e42db7b4011770.rlib" "/private/tmp/nix-build-python3.10-sapling-0.1.20221118-210929-cfbb68aa.drv-0/sour
ce/eden/scm/build/cargo-target/release/deps/libpython3_sys-857a5a88994ca0d9.rlib" "/private/tmp/nix-buil
d-python3.10-sapling-0.1.20221118-210929-cfbb68aa.drv-0/source/eden/scm/build/cargo-target/release/deps/
liblibc-0df7e67c607172a4.rlib" "/private/tmp/nix-build-python3.10-sapling-0.1.20221118-210929-cfbb68aa.d
rv-0/source/eden/scm/build/cargo-target/release/deps/libconch_parser-51a58589b7002c8b.rlib" "/private/tm
p/nix-build-python3.10-sapling-0.1.20221118-210929-cfbb68aa.drv-0/source/eden/scm/build/cargo-target/rel
ease/deps/libvoid-490d0af61468c83d.rlib" "/private/tmp/nix-build-python3.10-sapling-0.1.20221118-210929-
cfbb68aa.drv-0/source/eden/scm/build/cargo-target/release/deps/libserde-940f75e74ae05b41.rlib" "/nix/sto
re/gqjsjmpqmk10in55zg1jwlghdybcjf6b-rustc-1.64.0/lib/rustlib/aarch64-apple-darwin/lib/libstd-08068d401c2
5d211.rlib" "/nix/store/gqjsjmpqmk10in55zg1jwlghdybcjf6b-rustc-1.64.0/lib/rustlib/aarch64-apple-darwin/l
ib/libpanic_unwind-84be07e68b9d00f4.rlib" "/nix/store/gqjsjmpqmk10in55zg1jwlghdybcjf6b-rustc-1.64.0/lib/
rustlib/aarch64-apple-darwin/lib/libobject-4804c562fc61a807.rlib" "/nix/store/gqjsjmpqmk10in55zg1jwlghdy
bcjf6b-rustc-1.64.0/lib/rustlib/aarch64-apple-darwin/lib/libmemchr-279301e6a5d99fea.rlib" "/nix/store/gq
jsjmpqmk10in55zg1jwlghdybcjf6b-rustc-1.64.0/lib/rustlib/aarch64-apple-darwin/lib/libaddr2line-fbfb344f09
805b90.rlib" "/nix/store/gqjsjmpqmk10in55zg1jwlghdybcjf6b-rustc-1.64.0/lib/rustlib/aarch64-apple-darwin/
lib/libgimli-616191dd1d974165.rlib" "/nix/store/gqjsjmpqmk10in55zg1jwlghdybcjf6b-rustc-1.64.0/lib/rustli
b/aarch64-apple-darwin/lib/librustc_demangle-4687ef078813d96d.rlib" "/nix/store/gqjsjmpqmk10in55zg1jwlgh
dybcjf6b-rustc-1.64.0/lib/rustlib/aarch64-apple-darwin/lib/libstd_detect-1386b7e41dd1fd86.rlib" "/nix/st
ore/gqjsjmpqmk10in55zg1jwlghdybcjf6b-rustc-1.64.0/lib/rustlib/aarch64-apple-darwin/lib/libhashbrown-26b1
aa4af9d5f07a.rlib" "/nix/store/gqjsjmpqmk10in55zg1jwlghdybcjf6b-rustc-1.64.0/lib/rustlib/aarch64-apple-d
arwin/lib/libminiz_oxide-8a7d5d906c81e365.rlib" "/nix/store/gqjsjmpqmk10in55zg1jwlghdybcjf6b-rustc-1.64.
0/lib/rustlib/aarch64-apple-darwin/lib/libadler-327750ded6594992.rlib" "/nix/store/gqjsjmpqmk10in55zg1jw
lghdybcjf6b-rustc-1.64.0/lib/rustlib/aarch64-apple-darwin/lib/librustc_std_workspace_alloc-b801be618a24f
1bf.rlib" "/nix/store/gqjsjmpqmk10in55zg1jwlghdybcjf6b-rustc-1.64.0/lib/rustlib/aarch64-apple-darwin/lib
/libunwind-fa75ed5f72174942.rlib" "/nix/store/gqjsjmpqmk10in55zg1jwlghdybcjf6b-rustc-1.64.0/lib/rustlib/
aarch64-apple-darwin/lib/libcfg_if-adf0011e71898575.rlib" "/nix/store/gqjsjmpqmk10in55zg1jwlghdybcjf6b-r
ustc-1.64.0/lib/rustlib/aarch64-apple-darwin/lib/liblibc-3d5bcaabca1cfe44.rlib" "/nix/store/gqjsjmpqmk10
in55zg1jwlghdybcjf6b-rustc-1.64.0/lib/rustlib/aarch64-apple-darwin/lib/liballoc-cd287cf1e41c0ec4.rlib" "
/nix/store/gqjsjmpqmk10in55zg1jwlghdybcjf6b-rustc-1.64.0/lib/rustlib/aarch64-apple-darwin/lib/librustc_s
td_workspace_core-d99e291378cbf0b8.rlib" "/nix/store/gqjsjmpqmk10in55zg1jwlghdybcjf6b-rustc-1.64.0/lib/r
ustlib/aarch64-apple-darwin/lib/libcore-fcdbad0d5b23b740.rlib" "/nix/store/gqjsjmpqmk10in55zg1jwlghdybcj
f6b-rustc-1.64.0/lib/rustlib/aarch64-apple-darwin/lib/libcompiler_builtins-9ba449e7b506e8b4.rlib" "-lico
nv" "-lSystem" "-lresolv" "-lc" "-lm" "-liconv" "-L" "/nix/store/gqjsjmpqmk10in55zg1jwlghdybcjf6b-rustc-
1.64.0/lib/rustlib/aarch64-apple-darwin/lib" "-o" "/private/tmp/nix-build-python3.10-sapling-0.1.2022111
8-210929-cfbb68aa.drv-0/source/eden/scm/build/cargo-target/release/deps/libconch_parser.dylib" "-Wl,-dea
d_strip" "-dynamiclib" "-Wl,-dylib" "-nodefaultlibs"
python3.10-sapling>   = note: Undefined symbols for architecture arm64:
python3.10-sapling>             "_PyTuple_SetItem", referenced from:
python3.10-sapling>                 cpython::objects::tuple::PyTuple::new::hb986eaf3710beb4e in libcpyth
on-b5f8dd225d1ddb56.rlib(cpython-b5f8dd225d1ddb56.cpython.ae93d97e-cgu.12.rcgu.o)
python3.10-sapling>             "_PyExc_TypeError", referenced from:
python3.10-sapling>                 cpython::err::PyErr::new::hd304cecd34745e9a in libcpython-b5f8dd225d
1ddb56.rlib(cpython-b5f8dd225d1ddb56.cpython.ae93d97e-cgu.2.rcgu.o)
python3.10-sapling>                 _$LT$cpython..err..PyErr$u20$as$u20$core..convert..From$LT$cpython..
python..PythonObjectDowncastError$GT$$GT$::from::hbd370ed32e977912 in libcpython-b5f8dd225d1ddb56.rlib(c
python-b5f8dd225d1ddb56.cpython.ae93d97e-cgu.2.rcgu.o)
python3.10-sapling>             "_PyEval_InitThreads", referenced from:
python3.10-sapling>                 cpython::py_module_initializer_impl::h013fdfaba2040c3b in libcpython
-b5f8dd225d1ddb56.rlib(cpython-b5f8dd225d1ddb56.cpython.ae93d97e-cgu.11.rcgu.o)
python3.10-sapling>                 std::sync::once::Once::call_once::_$u7b$$u7b$closure$u7d$$u7d$::h1ac
17a28dd67804b (.llvm.13657123622603539223) in libcpython-b5f8dd225d1ddb56.rlib(cpython-b5f8dd225d1ddb56.
cpython.ae93d97e-cgu.6.rcgu.o)
python3.10-sapling>                 core::ops::function::FnOnce::call_once$u7b$$u7b$vtable.shim$u7d$$u7d
$::h7d70fec1cc8a9a67 (.llvm.13657123622603539223) in libcpython-b5f8dd225d1ddb56.rlib(cpython-b5f8dd225d
1ddb56.cpython.ae93d97e-cgu.6.rcgu.o)
python3.10-sapling>             "_PyModule_Create2", referenced from:
python3.10-sapling>                 cpython::py_module_initializer_impl::h013fdfaba2040c3b in libcpython
-b5f8dd225d1ddb56.rlib(cpython-b5f8dd225d1ddb56.cpython.ae93d97e-cgu.11.rcgu.o)
python3.10-sapling>             "_PyModule_Type", referenced from:
python3.10-sapling>                 cpython::py_module_initializer_impl::h013fdfaba2040c3b in libcpython
-b5f8dd225d1ddb56.rlib(cpython-b5f8dd225d1ddb56.cpython.ae93d97e-cgu.11.rcgu.o)
python3.10-sapling>             "_PyType_IsSubtype", referenced from:
python3.10-sapling>                 cpython::py_module_initializer_impl::h013fdfaba2040c3b in libcpython
-b5f8dd225d1ddb56.rlib(cpython-b5f8dd225d1ddb56.cpython.ae93d97e-cgu.11.rcgu.o)
python3.10-sapling>             "_PyGILState_Ensure", referenced from:
python3.10-sapling>                 core::ptr::drop_in_place$LT$cpython..err..PyErr$GT$::h64851cdcb78893
d6 in libcpython-b5f8dd225d1ddb56.rlib(cpython-b5f8dd225d1ddb56.cpython.ae93d97e-cgu.8.rcgu.o)
python3.10-sapling>                 core::ptr::drop_in_place$LT$cpython..objects..list..PyList$GT$::h94c
70227e3b821a0 (.llvm.9899936352201448833) in libcpython-b5f8dd225d1ddb56.rlib(cpython-b5f8dd225d1ddb56.c
python.ae93d97e-cgu.8.rcgu.o)
python3.10-sapling>                 core::ptr::drop_in_place$LT$core..option..Option$LT$cpython..objects
..object..PyObject$GT$$GT$::he4c03d23d08bf731 in libcpython-b5f8dd225d1ddb56.rlib(cpython-b5f8dd225d1ddb
56.cpython.ae93d97e-cgu.8.rcgu.o)
python3.10-sapling>                 cpython::objectprotocol::_$LT$impl$u20$core..fmt..Debug$u20$for$u20$
cpython..objects..object..PyObject$GT$::fmt::h73b90813b5c02d9f in libcpython-b5f8dd225d1ddb56.rlib(cpyth
on-b5f8dd225d1ddb56.cpython.ae93d97e-cgu.8.rcgu.o)
python3.10-sapling>                 _$LT$cpython..objects..object..PyObject$u20$as$u20$core..ops..drop..
Drop$GT$::drop::h1d074b796de211ca in libcpython-b5f8dd225d1ddb56.rlib(cpython-b5f8dd225d1ddb56.cpython.a
```
Indeed, it is probably that comment you found in Cryptography. Notably, it is not being given the link flag to link to cpython, which is obviously why it's unresolved, due to being built in "extension module" mode (https://github.com/dgrunwald/rust-cpython/blob/master/python3-sys/build.rs#L347). But if it's expected to be built with those symbols *expected* to be unresolved, that now makes sense to me.

I would support merging this as-is and fix up macOS setup later unless it's obviously easy.
