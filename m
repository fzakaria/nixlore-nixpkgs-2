From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/no-x-libs: add qtbase
Date: Tue, 24 Jan 2023 19:37:36 +0000
Message-ID: <212460.c1402489122@nixpkgs.nixlore.dev>
In-Reply-To: <212460@nixpkgs.nixlore.dev>
References: <212460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212460#issuecomment-1402489122
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error build `murmur` without `qt5`:
```
-- Performing Test COMPILER_HAS_MBIG_OBJ
-- Performing Test COMPILER_HAS_MBIG_OBJ - Failed
-- ##################################################
-- Mumble version:          1.4.0
-- Architecture:            x64
-- Build type:              Release
-- ##################################################
CMake Warning at CMakeLists.txt:95 (message):
  Use of option "BUILD_TESTING" is deprecated.  Use "tests" instead.


CMake Error at cmake/pkg-utils.cmake:87 (message):
  Qt5 component not found: Core
Call Stack (most recent call first):
  src/CMakeLists.txt:17 (find_pkg)


-- Configuring incomplete, errors occurred!
See also "/build/source/build/CMakeFiles/CMakeOutput.log".
See also "/build/source/build/CMakeFiles/CMakeError.log".
error: builder for '/nix/store/mhhv6kyr25082v63k1n57ila6m3cahwb-murmur-1.4.287.drv' failed with exit code 1

```
