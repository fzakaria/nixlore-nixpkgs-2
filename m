From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldc: 1.20.1 -> 1.24.0
Date: Fri, 06 Nov 2020 06:23:16 +0000
Message-ID: <102964.c722888153@nixpkgs.nixlore.dev>
In-Reply-To: <102964@nixpkgs.nixlore.dev>
References: <102964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102964#issuecomment-722888153
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails here on Darwin for me: 
```
llvm-config: unknown component name: windowsmanifest
CMake Error at cmake/Modules/FindLLVM.cmake:50 (message):
  Failed to execute llvm-config
  ('/nix/store/9g4chijh9255y65vf3nsgg9258knli58-llvm-5.0.2/bin/llvm-config',
  result code: '1)'
Call Stack (most recent call first):
  cmake/Modules/FindLLVM.cmake:97 (_LLVM_FAIL)
  cmake/Modules/FindLLVM.cmake:122 (llvm_set_libs)
  CMakeLists.txt:34 (find_package)


-- Configuring incomplete, errors occurred!
See also "/private/var/folders/d5/5ybzst6d2wbggcfhkjwl56s80000gn/T/nix-build-ldc-1.24.0.drv-0/ldc-1.24.0-src/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/5k9zp5dzbw8s09qlv4a5jlv34s3hz0zh-ldc-1.24.0.drv' failed with exit code 1
error: build of '/nix/store/5k9zp5dzbw8s09qlv4a5jlv34s3hz0zh-ldc-1.24.0.drv' failed
```
