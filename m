From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmrig: 6.5.3 -> 6.6.1
Date: Sat, 28 Nov 2020 02:44:25 +0000
Message-ID: <105112.c735030858@nixpkgs.nixlore.dev>
In-Reply-To: <105112@nixpkgs.nixlore.dev>
References: <105112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105112#issuecomment-735030858
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105112` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- xmrig

Already fails on master
```
-- The ASM compiler identification is Clang
-- Found assembler: /nix/store/b2qvdc4738nl7d8bn6d5gb6p9s34c78v-clang-wrapper-7.1.0/bin/clang
-- Could NOT find OpenSSL, try to set the path to OpenSSL root folder in the system variable OPENSSL_ROOT_DIR (missing: OPENSSL_CRYPTO_LIBRARY) (found version "1.1.1h")
CMake Error at cmake/OpenSSL.cmake:47 (message):
  OpenSSL NOT found: use `-DWITH_TLS=OFF` to build without TLS support
Call Stack (most recent call first):
  CMakeLists.txt:181 (include)


-- Configuring incomplete, errors occurred!
See also "/private/var/folders/r4/k85s52jx3555ckj0wty615s00000gp/T/nix-build-xmrig-6.5.3.drv-0/source/build/CMakeFiles/CMakeOutput.log".
See also "/private/var/folders/r4/k85s52jx3555ckj0wty615s00000gp/T/nix-build-xmrig-6.5.3.drv-0/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/28b8pwsbzpxxhj8wh0bmcdvdbdlvpf2i-xmrig-6.5.3.drv' failed with exit code 1
error: build of '/nix/store/28b8pwsbzpxxhj8wh0bmcdvdbdlvpf2i-xmrig-6.5.3.drv' failed
```
