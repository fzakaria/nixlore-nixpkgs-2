From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blender: 3.3.1 -> 3.4.1
Date: Thu, 05 Jan 2023 22:51:25 +0000
Message-ID: <208434.c1372892556@nixpkgs.nixlore.dev>
In-Reply-To: <208434@nixpkgs.nixlore.dev>
References: <208434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208434#issuecomment-1372892556
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That improves the situation.

My testing may be invalidated by me cherry-picking this to master for easier testing (building staging on darwin is a big build) but now I get:

```
...
-- Found Alembic: /nix/store/bnq6w5g121fkw6xw2qdv2rsyzr8acckc-alembic-1.8.3-lib/lib/libAlembic.dylib  
CMake Error at /nix/store/89yf6kmmlkij79p7nzh145x12bad8hc9-cmake-3.24.3/share/cmake-3.24/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
  Could NOT find USD (missing: USD_LIBRARY USD_INCLUDE_DIR)
Call Stack (most recent call first):
  /nix/store/89yf6kmmlkij79p7nzh145x12bad8hc9-cmake-3.24.3/share/cmake-3.24/Modules/FindPackageHandleStandardArgs.cmake:594 (_FPHSA_FAILURE_MESSAGE)
  build_files/cmake/Modules/FindUSD.cmake:56 (FIND_PACKAGE_HANDLE_STANDARD_ARGS)
  build_files/cmake/platform/platform_apple.cmake:99 (find_package)
  CMakeLists.txt:1079 (include)
```
