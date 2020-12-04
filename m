From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clucene_core*: Make multi output
Date: Fri, 04 Dec 2020 20:06:20 +0000
Message-ID: <105875.c738991796@nixpkgs.nixlore.dev>
In-Reply-To: <105875@nixpkgs.nixlore.dev>
References: <105875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105875#issuecomment-738991796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105875` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- odpdown
- soprano
- sword

  3 packages failed to build:

- dovecot
- dovecot_fts_xapian
- dovecot_pigeonhole

  1 package built:

- clucene_core_2

dovecot:
```
E=2 -Wall -W -Wmissing-prototypes -Wmissing-declarations -Wpointer-arith -Wchar-subscripts -Wformat=2 -Wbad-function-cast -Wno-duplicate-decl-specifier -Wstrict-aliasing=2 -I/nix/store/3936fim2vmpsbxr8n64r6dl41achis67-openssl-1.1.1h-dev/include      -o test-iostream-ssl test-iostream-ssl.o libssl_iostream_openssl.la libssl_iostream.la ../lib-test/libtest.la ../lib/liblib.la -L/nix/store/b3hnjdhaxfk7xkbwaww0qcxmjfsg90jk-openssl-1.1.1h/lib -lssl -lcrypto

*** Warning: Linking the executable test-iostream-ssl against the loadable module
*** libssl_iostream_openssl.so is not portable!
libtool: link: clang -std=gnu99 -g -O2 -fstack-protector-strong -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -Wall -W -Wmissing-prototypes -Wmissing-declarations -Wpointer-arith -Wchar-subscripts -Wformat=2 -Wbad-function-cast -Wno-duplicate-decl-specifier -Wstrict-aliasing=2 -I/nix/store/3936fim2vmpsbxr8n64r6dl41achis67-openssl-1.1.1h-dev/include -o .libs/test-iostream-ssl test-iostream-ssl.o  ./.libs/libssl_iostream_openssl.so -L/nix/store/b3hnjdhaxfk7xkbwaww0qcxmjfsg90jk-openssl-1.1.1h/lib ./.libs/libssl_iostream.a ../lib-test/.libs/libtest.a ../lib/.libs/liblib.a -lssl -lcrypto
ld: can't link with bundle (MH_BUNDLE) only dylibs (MH_DYLIB) file './.libs/libssl_iostream_openssl.so' for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make[3]: *** [Makefile:638: test-iostream-ssl] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-dovecot-2.3.11.3.drv-0/dovecot-2.3.11.3/src/lib-ssl-iostream'
make[2]: *** [Makefile:566: all-recursive] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-dovecot-2.3.11.3.drv-0/dovecot-2.3.11.3/src'
make[1]: *** [Makefile:684: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-dovecot-2.3.11.3.drv-0/dovecot-2.3.11.3'
make: *** [Makefile:528: all] Error 2
```
