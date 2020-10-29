From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: 2020.Q4.1 -> 2020.Q4.2
Date: Thu, 29 Oct 2020 17:30:37 +0000
Message-ID: <102073.c718907143@nixpkgs.nixlore.dev>
In-Reply-To: <102073@nixpkgs.nixlore.dev>
References: <102073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102073#issuecomment-718907143
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102073` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- amdvlk
- driversi686Linux.amdvlk
```
CMake Error at /nix/store/r9djcvv9hh6cma006jxlcz3xljz7zck0-cmake-3.18.2/share/cmake-3.18/Modules/CMakeTestCCompiler.cmake:66 (message):
  The C compiler

    "/nix/store/8madhhcxhxlf0rrc5hdsk65l206r3cc6-gcc-wrapper-9.3.0/bin/gcc"

  is not able to compile a simple test program.

  It fails with the following output:

    Change Dir: /build/amdvlk-src/build/CMakeFiles/CMakeTmp

    Run Build Command(s):/nix/store/ba77flp1iya22w2v7yih1vwz8z4zwdnb-ninja-1.10.1/bin/ninja cmTC_a68c3 && ninja: fatal: posix_spawn: No such file or directory





  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:130 (project)


-- Configuring incomplete, errors occurred!
See also "/build/amdvlk-src/build/CMakeFiles/CMakeOutput.log".
```
