From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin-abc: 0.21.13 -> 0.26.2
Date: Sat, 08 Oct 2022 18:43:21 +0000
Message-ID: <195102.c1272376567@nixpkgs.nixlore.dev>
In-Reply-To: <195102@nixpkgs.nixlore.dev>
References: <195102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195102#issuecomment-1272376567
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bitcoin-abcd seems unhappy:
```
-- Performing Test BOOST_REQUIRES_TEST_DYN_LINK
-- Performing Test BOOST_REQUIRES_TEST_DYN_LINK - Success
-- Found BerkeleyDB component CXX: /nix/store/x6f2cw9yyabmvkxh3sc6l5p5gdd3ai0z-db-5.3.28/lib/libdb_cxx.so
-- Found BerkeleyDB: /nix/store/5bmnw5gv79d9d72l6j420477n79h1ni4-db-5.3.28-dev/include (found suitable version "5.3.28", minimum required is "5.3") found components: CXX
CMake Error at /nix/store/aw946f68hy6y76q06aw9mw0fqjrzwk4q-cmake-3.24.1/share/cmake-3.24/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
  Could NOT find SQLite3 (missing: SQLite3_INCLUDE_DIR SQLite3_LIBRARY)
  (Required is at least version "3.7.17")
Call Stack (most recent call first):
  /nix/store/aw946f68hy6y76q06aw9mw0fqjrzwk4q-cmake-3.24.1/share/cmake-3.24/Modules/FindPackageHandleStandardArgs.cmake:594 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/aw946f68hy6y76q06aw9mw0fqjrzwk4q-cmake-3.24.1/share/cmake-3.24/Modules/FindSQLite3.cmake:54 (find_package_handle_standard_args)
  src/wallet/CMakeLists.txt:9 (find_package)
```
