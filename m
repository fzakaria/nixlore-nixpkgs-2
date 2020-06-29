From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flightgear is broken
Date: Mon, 29 Jun 2020 20:55:07 +0000
Message-ID: <91787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91787
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Trying to build `flightgear` fails

**To Reproduce**

```
nix-repl> :b flightgear
builder for '/nix/store/163jmryxkxch5s9m4s8kgwzyps3wc084-flightgear-2019.1.1.drv' failed with exit code 2; last 10 log lines:
     67 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
        |          ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     68 |        __bos (__s), __fmt, __va_arg_pack ());
        |        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  [ 23%] Built target fgviewer
  [ 25%] Linking CXX executable yasim-proptest
  [ 25%] Built target yasim-proptest
  [ 25%] Linking C static library libfgsqlite3.a
  [ 25%] Built target fgsqlite3
  make: *** [Makefile:183: all] Error 2
[2 built (1 failed), 315 copied (1454.3 MiB), 301.4 MiB DL]
error: build of '/nix/store/163jmryxkxch5s9m4s8kgwzyps3wc084-flightgear-2019.1.1.drv' failed
```

**Additional context**

Apparently it was already broken here: https://github.com/NixOS/nixpkgs/pull/88773

Maybe it makes sense to update to recently released version 2020.1.

**Notify maintainers**

@raskin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91787
