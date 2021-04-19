From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mbedtls: 2.16.9 -> 2.26.0
Date: Mon, 19 Apr 2021 23:09:58 +0000
Message-ID: <119838.c822847462@nixpkgs.nixlore.dev>
In-Reply-To: <119838@nixpkgs.nixlore.dev>
References: <119838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119838#issuecomment-822847462
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke compilation on x86_64-darwin for me.

```
building
build flags: -j12 -l12
[1/608] Building C object CMakeFiles/mbedtls_test.dir/tests/src/drivers/size.c.o.oKt.c.o
/nix/store/2pb1r2zgw6yiabv4v3d4j66d3vwgdd5q-clang-wrapper-7.1.0/bin/clang  -I../tests/include -I../include -I../library -Wall -Wextra -Wwrite-strings -Wpointer-arith -Wimplicit-fallthrough -Wshadow -Wvla -Wformat=2 -Wno-format-nonliteral -Werror -O2 -MD -MT CMakeFiles/mbedtls_test.dir/tests/src/drivers/size.c.o -MF CMakeFiles/bmedtls_test.dir/tests/src/drivers/size.c.o.d -o CMakeFiles/mbedtls_test.dir/tests/src/drivers/size.c.o -c ../tests/src/drivers/size.c
error: unknown warning option '-Werror=format-truncation' [-Werror,-Wunknown-warning-option]
…
ninja: build stopped: subcommand failed.
builder for '/nix/store/86bic0lk75x13sknvbnm9j8935rks12g-mbedtls-2.26.0.drv' failed with exit code 1
```
