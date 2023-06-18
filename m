From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: clang (aarch64-linux cross-compilation)
Date: Sun, 18 Jun 2023 14:37:09 +0000
Message-ID: <238432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238432
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Build log

```
error: builder for '/nix/store/jcqypml07iyaiwiishdv5mzhqia4nzzd-clang-aarch64-unknown-linux-gnu-16.0.1.drv' failed with exit code 1;
       last 10 log lines:
       > FAILED: tools/extra/clang-tidy/misc/Confusables.inc /build/clang-src-16.0.1/clang/build/tools/extra/clang-tidy/misc/Confusables.inc
       > cd /build/clang-src-16.0.1/clang/build/tools/extra/clang-tidy/misc && /build/clang-src-16.0.1/clang/build/bin/clang-tidy-confusable-chars-gen /build/clang-src-16.0.1/clang/tools/extra/clang-tidy/misc/ConfusableTable/confusables.txt /build/clang-src-16.0.1/clang/build/tools/extra/clang-tidy/misc/Confusables.inc
       > /build/clang-src-16.0.1/clang/build/bin/clang-tidy-confusable-chars-gen: line 0: : not found
       > /build/clang-src-16.0.1/clang/build/bin/clang-tidy-confusable-chars-gen: line 1: ELF@@p@8: not found
       > : not found-16.0.1/clang/build/bin/clang-tidy-confusable-chars-gen: line 2:
       > /build/clang-src-16.0.1/clang/build/bin/clang-tidy-confusable-chars-gen: line 3: syntax error: unexpected ")"
       > [1471/1908] Building CXX object tools/extra/clang-tidy/llvmlibc/CMakeFiles/obj.clangTidyLLVMLibcModule.dir/ImplementationInNamespaceCheck.cpp.o
       > [1472/1908] Building CXX object tools/extra/clang-tidy/llvmlibc/CMakeFiles/obj.clangTidyLLVMLibcModule.dir/LLVMLibcTidyModule.cpp.o
       > [1473/1908] Building CXX object tools/extra/clang-tidy/llvmlibc/CMakeFiles/obj.clangTidyLLVMLibcModule.dir/RestrictSystemLibcHeadersCheck.cpp.o
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix-store -l /nix/store/jcqypml07iyaiwiishdv5mzhqia4nzzd-clang-aarch64-unknown-linux-gnu-16.0.1.drv'.
error: 1 dependencies of derivation '/nix/store/05xnld386hd2f43dvg5xfww09y64i73i-clang-wrapper-16.0.1.drv' failed to build
```


### Metadata

Appear on nixpkgs `nixos-23.05` branch (`a7adeadc7d4033048592fac7c87ca888d2a99d31` revision)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238432
