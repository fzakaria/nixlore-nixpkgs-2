From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] arrayfire: 3.7.3 -> 3.9.0
Date: Sat, 25 Nov 2023 23:47:10 +0000
Message-ID: <250753.c1826444415@nixpkgs.nixlore.dev>
In-Reply-To: <250753@nixpkgs.nixlore.dev>
References: <250753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250753#issuecomment-1826444415
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI failure on Linux:
```
CMake Error at /build/source/build/extern/fg_glad-subbuild/fg_glad-populate-prefix/tmp/fg_glad-populate-gitupdate.cmake:34 (message):
  Failed to get the hash for HEAD:
  fatal: not a git repository: '.git'
make[2]: *** [CMakeFiles/fg_glad-populate.dir/build.make:126: fg_glad-populate-prefix/src/fg_glad-populate-stamp/fg_glad-populate-update_disconnected] Error 1
make[1]: *** [CMakeFiles/Makefile2:83: CMakeFiles/fg_glad-populate.dir/all] Error 2
make: *** [Makefile:91: all] Error 2
CMake Error at CMakeModules/ForgeFetchContent.cmake:798 (message):
  Build step for fg_glad failed: 2
Call Stack (most recent call first):
  CMakeModules/ForgeFetchContent.cmake:822 (__FetchContent_directPopulate)
  CMakeModules/ForgeConfigureDepsVars.cmake:104 (FetchContent_Populate)
  CMakeLists.txt:71 (fg_dep_check_and_populate)
-- Configuring incomplete, errors occurred!
error: builder for '/nix/store/vzv9vnzjzr5gvi9prk3da0spy87w8iy7-forge-1.0.8.drv' failed with exit code 1;
```
