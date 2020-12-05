From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmrig: 6.6.1 -> 6.6.2
Date: Sat, 05 Dec 2020 19:04:16 +0000
Message-ID: <105952.c739335583@nixpkgs.nixlore.dev>
In-Reply-To: <105952@nixpkgs.nixlore.dev>
References: <105952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105952#issuecomment-739335583
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105952` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- xmrig
```
-- Could NOT find OpenSSL, try to set the path to OpenSSL root folder in the system variable OPENSSL_ROOT_DIR (missing: OPENSSL_CRYPTO_LIBRARY) (found version "1.1.1h")
CMake Error at cmake/OpenSSL.cmake:47 (message):
  OpenSSL NOT found: use `-DWITH_TLS=OFF` to build without TLS support
Call Stack (most recent call first):
  CMakeLists.txt:181 (include)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-xmrig-6.6.2.drv-0/source/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-xmrig-6.6.2.drv-0/source/build/CMakeFiles/CMakeError.log".
```
