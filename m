From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Dlang toolchain update
Date: Fri, 16 Oct 2020 15:44:28 +0000
Message-ID: <99392.c710124703@nixpkgs.nixlore.dev>
In-Reply-To: <99392@nixpkgs.nixlore.dev>
References: <99392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99392#issuecomment-710124703
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the following error while trying to build `ldc` on Darwin (10.15.7):
```
llvm-config: unknown component name: windowsmanifest
CMake Error at cmake/Modules/FindLLVM.cmake:49 (message):
  Failed to execute llvm-config
  ('/nix/store/6mrlff722irhci2psf59h2jbcrlm2fry-llvm-5.0.2/bin/llvm-config',
  result code: '1)'
Call Stack (most recent call first):
  cmake/Modules/FindLLVM.cmake:96 (_LLVM_FAIL)
  cmake/Modules/FindLLVM.cmake:121 (llvm_set_libs)
  CMakeLists.txt:34 (find_package)
```
