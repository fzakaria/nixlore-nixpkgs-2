From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] directx-shader-compiler: init at 1.5.2010
Date: Fri, 18 Dec 2020 16:27:58 +0000
Message-ID: <104377.c748188940@nixpkgs.nixlore.dev>
In-Reply-To: <104377@nixpkgs.nixlore.dev>
References: <104377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104377#issuecomment-748188940
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 104377` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- directx-shader-compiler
```
[ 98%] Building CXX object tools/clang/unittests/SPIRV/CMakeFiles/clang-spirv-tests.dir/WholeFileTestFixture.cpp.o
[100%] Building CXX object tools/clang/unittests/SPIRV/CMakeFiles/clang-spirv-tests.dir/TestMain.cpp.o
[100%] Building CXX object tools/clang/unittests/SPIRV/CMakeFiles/clang-spirv-tests.dir/StringTest.cpp.o
[100%] Linking CXX executable ../../../../bin/clang-spirv-tests
[100%] Built target clang-spirv-tests
@nix { "action": "setPhase", "phase": "installPhase" }
installing
mv: missing destination file operand after '/nix/store/52ah4dqh4iaacbxkj0l0ngrccyq22ckz-directx-shader-compiler-1.5.2010/lib/'
Try 'mv --help' for more information.
```
