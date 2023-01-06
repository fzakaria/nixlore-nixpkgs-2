From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blender: 3.3.1 -> 3.4.1
Date: Fri, 06 Jan 2023 19:43:09 +0000
Message-ID: <208434.c1374049186@nixpkgs.nixlore.dev>
In-Reply-To: <208434@nixpkgs.nixlore.dev>
References: <208434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208434#issuecomment-1374049186
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, setting `-DWITH_USD=OFF` lets it get further, to show it having problems finding `libharu` now:

```
CMake Error at /nix/store/89yf6kmmlkij79p7nzh145x12bad8hc9-cmake-3.24.3/share/cmake-3.24/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
  Could NOT find Haru (missing: HARU_LIBRARY)
Call Stack (most recent call first):
  /nix/store/89yf6kmmlkij79p7nzh145x12bad8hc9-cmake-3.24.3/share/cmake-3.24/Modules/FindPackageHandleStandardArgs.cmake:594 (_FPHSA_FAILURE_MESSAGE)
  build_files/cmake/Modules/FindHaru.cmake:50 (find_package_handle_standard_args)
  build_files/cmake/platform/platform_apple.cmake:355 (find_package)
  CMakeLists.txt:1079 (include)
```
