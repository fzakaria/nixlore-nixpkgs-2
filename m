From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxotron: 2022-03-06 -> 2022-08-06
Date: Sat, 13 Aug 2022 23:59:20 +0000
Message-ID: <182531.r1072015908@nixpkgs.nixlore.dev>
In-Reply-To: <182531@nixpkgs.nixlore.dev>
References: <182531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182531#pullrequestreview-1072015908
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 182531` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- foxotron

Builds & works fine.

aarch64-darwin failure is confusing to me but it also exists on Hydra so not a new failure. Without an affected machine, it's hard for me to tell why this check is failing.
```
-- Looking for pthread.h
-- Looking for pthread.h - not found
CMake Error at /nix/store/8hhggh83w4cx14z7ckfbrx51xwgi01r9-cmake-3.23.2/share/cmake-3.23/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
  Could NOT find Threads (missing: Threads_FOUND)
Call Stack (most recent call first):
  /nix/store/8hhggh83w4cx14z7ckfbrx51xwgi01r9-cmake-3.23.2/share/cmake-3.23/Modules/FindPackageHandleStandardArgs.cmake:594 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/8hhggh83w4cx14z7ckfbrx51xwgi01r9-cmake-3.23.2/share/cmake-3.23/Modules/FindThreads.cmake:238 (FIND_PACKAGE_HANDLE_STANDARD_ARGS)
  externals/glfw/CMakeLists.txt:62 (find_package)
```

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
