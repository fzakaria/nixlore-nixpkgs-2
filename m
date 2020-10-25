From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devilutionx: 1.0.1 -> 1.1.0 @ 1432fbc8e
Date: Sun, 25 Oct 2020 13:03:22 +0000
Message-ID: <101633.r516357006@nixpkgs.nixlore.dev>
In-Reply-To: <101633@nixpkgs.nixlore.dev>
References: <101633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101633#pullrequestreview-516357006
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build for darwin:

```
-- The C compiler identification is Clang 7.1.0
-- The CXX compiler identification is Clang 7.1.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/gkcr1p2x0psdc31bavmqbfb2nwq0d6jn-clang-wrapper-7.1.0/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/gkcr1p2x0psdc31bavmqbfb2nwq0d6jn-clang-wrapper-7.1.0/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Looking for pthread.h
-- Looking for pthread.h - found
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found sodium: /nix/store/k5gzm3szsjrnp14l3yg8mayxa0zvkrwm-libsodium-1.0.18/lib/libsodium.dylib (found version "1.0.18")
CMake Error at CMake/FindSDL2.cmake:254 (set_property):
  set_property could not find TARGET SDL2::SDL2.  Perhaps it has not yet been
  created.
Call Stack (most recent call first):
  CMakeLists.txt:150 (find_package)


CMake Error at /nix/store/z7qvx6wbvmjvs767g06h03pkzr5aqn6i-cmake-3.18.2/share/cmake-3.18/Modules/FindPackageHandleStandardArgs.cmake:165 (message):
  Could NOT find SDL2 (missing: SDL2_SDLMAIN_LIBRARY)
Call Stack (most recent call first):
  /nix/store/z7qvx6wbvmjvs767g06h03pkzr5aqn6i-cmake-3.18.2/share/cmake-3.18/Modules/FindPackageHandleStandardArgs.cmake:458 (_FPHSA_FAILURE_MESSAGE)
  CMake/FindSDL2.cmake:152 (find_package_handle_standard_args)
  CMakeLists.txt:153 (find_package)


-- Configuring incomplete, errors occurred!
See also "/private/var/folders/r4/k85s52jx3555ckj0wty615s00000gp/T/nix-build-devilutionx-1.1.0-432fbc8e.drv-0/source/build/CMakeFiles/CMakeOutput.log".
See also "/private/var/folders/r4/k85s52jx3555ckj0wty615s00000gp/T/nix-build-devilutionx-1.1.0-432fbc8e.drv-0/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/zd70lwcq8z3nni78lsnzpqffzlnkizln-devilutionx-1.1.0-432fbc8e.drv' failed with exit code 1
error: build of '/nix/store/zd70lwcq8z3nni78lsnzpqffzlnkizln-devilutionx-1.1.0-432fbc8e.drv' failed
```
