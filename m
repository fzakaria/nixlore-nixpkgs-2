From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmrig: 5.11.3 -> 6.2.2
Date: Sun, 06 Sep 2020 22:57:08 +0000
Message-ID: <92097.c687925643@nixpkgs.nixlore.dev>
In-Reply-To: <92097@nixpkgs.nixlore.dev>
References: <92097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92097#issuecomment-687925643
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build for me on macos 10.14

```
-- Could NOT find OpenSSL, try to set the path to OpenSSL root folder in the system variable OPENSSL_ROOT_DIR (missing: OPENSSL_CRYPTO_LIBRARY) (found version "1.1.1g")
CMake Error at cmake/OpenSSL.cmake:42 (message):
  OpenSSL NOT found: use `-DWITH_TLS=OFF` to build without TLS support
Call Stack (most recent call first):
  CMakeLists.txt:176 (include)


-- Configuring incomplete, errors occurred!
```
