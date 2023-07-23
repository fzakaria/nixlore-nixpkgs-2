From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mkl miss files
Date: Sun, 23 Jul 2023 13:08:33 +0000
Message-ID: <245030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245030
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Comes from <https://github.com/ggerganov/llama.cpp/issues/2261>,
```
❯ ls /nix/store/ha3zw05qa3k5dm40al0dfswgqa32g7fn-mkl-2023.1.0.46342/lib/pkgconfig
 mkl-dynamic-ilp64-gomp.pc
 mkl-dynamic-ilp64-iomp.pc
 mkl-dynamic-ilp64-seq.pc
 mkl-dynamic-ilp64-tbb.pc
 mkl-dynamic-lp64-gomp.pc
 mkl-dynamic-lp64-iomp.pc
 mkl-dynamic-lp64-seq.pc
 mkl-dynamic-lp64-tbb.pc
```
### Expected behavior

However, in Archlinux: <https://archlinux.org/packages/extra/x86_64/intel-oneapi-mkl/>

Package Contents:
```
opt/intel/oneapi/mkl/2023.1.0/lib/pkgconfig/mkl-dynamic-ilp64-gomp.pc
opt/intel/oneapi/mkl/2023.1.0/lib/pkgconfig/mkl-dynamic-ilp64-iomp.pc
opt/intel/oneapi/mkl/2023.1.0/lib/pkgconfig/mkl-dynamic-ilp64-seq.pc
opt/intel/oneapi/mkl/2023.1.0/lib/pkgconfig/mkl-dynamic-ilp64-tbb.pc
opt/intel/oneapi/mkl/2023.1.0/lib/pkgconfig/mkl-dynamic-lp64-gomp.pc
opt/intel/oneapi/mkl/2023.1.0/lib/pkgconfig/mkl-dynamic-lp64-iomp.pc
opt/intel/oneapi/mkl/2023.1.0/lib/pkgconfig/mkl-dynamic-lp64-seq.pc
opt/intel/oneapi/mkl/2023.1.0/lib/pkgconfig/mkl-dynamic-lp64-tbb.pc
opt/intel/oneapi/mkl/2023.1.0/lib/pkgconfig/mkl-sdl.pc
opt/intel/oneapi/mkl/2023.1.0/lib/pkgconfig/mkl-static-ilp64-gomp.pc
opt/intel/oneapi/mkl/2023.1.0/lib/pkgconfig/mkl-static-ilp64-iomp.pc
opt/intel/oneapi/mkl/2023.1.0/lib/pkgconfig/mkl-static-ilp64-seq.pc
opt/intel/oneapi/mkl/2023.1.0/lib/pkgconfig/mkl-static-ilp64-tbb.pc
opt/intel/oneapi/mkl/2023.1.0/lib/pkgconfig/mkl-static-lp64-gomp.pc
opt/intel/oneapi/mkl/2023.1.0/lib/pkgconfig/mkl-static-lp64-iomp.pc
opt/intel/oneapi/mkl/2023.1.0/lib/pkgconfig/mkl-static-lp64-seq.pc
opt/intel/oneapi/mkl/2023.1.0/lib/pkgconfig/mkl-static-lp64-tbb.pc
```
`mkl-sdl.pc` and `mkl-static-*.pc` is missing.

### Notify maintainers

@bhipple

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245030
