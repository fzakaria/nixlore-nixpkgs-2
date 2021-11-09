From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive cannot import videos anymore (missing libavformat)
Date: Tue, 09 Nov 2021 14:32:36 +0000
Message-ID: <138283.c964206546@nixpkgs.nixlore.dev>
In-Reply-To: <138283@nixpkgs.nixlore.dev>
References: <138283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138283#issuecomment-964206546
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't work anymore:

```
-- Checking for module 'mlt++-7'
--   No package 'mlt++-7' found
CMake Error at /nix/store/sg4gfdp6ahmz8341zh8r3f2s1hylmy47-cmake-3.21.2/share/cmake-3.21/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
  Could NOT find MLT (missing: MLT_LIBRARIES MLTPP_LIBRARIES MLT_INCLUDE_DIR)
  (Required is at least version "7.0.0")
Call Stack (most recent call first):
  /nix/store/sg4gfdp6ahmz8341zh8r3f2s1hylmy47-cmake-3.21.2/share/cmake-3.21/Modules/FindPackageHandleStandardArgs.cmake:594 (_FPHSA_FAILURE_MESSAGE)
  cmake/modules/FindMLT.cmake:65 (find_package_handle_standard_args)
  CMakeLists.txt:61 (find_package)
```
