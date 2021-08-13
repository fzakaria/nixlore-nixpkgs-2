From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackages.mod_perl2 fails to build on master
Date: Fri, 13 Aug 2021 11:29:36 +0000
Message-ID: <133751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133751
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
these derivations will be built:
  /nix/store/0idzki2asyrpijv2myd44vqwwnsi4cas-perl5.34.0-mod_perl-2.0.11.drv
waiting for locks or build slots...
building '/nix/store/0idzki2asyrpijv2myd44vqwwnsi4cas-perl5.34.0-mod_perl-2.0.11.drv'...
unpacking sources
unpacking source archive /nix/store/aw9b5nl6m0z25g8ij7n59x41gmrsffc0-mod_perl-2.0.11.tar.gz
source root is mod_perl-2.0.11
setting SOURCE_DATE_EPOCH to timestamp 1570273496 of file mod_perl-2.0.11/xs/typemap
patching sources
configuring
patching ./Apache-Test/t/cgi-bin/cookies.pl.PL...
patching ./Apache-Test/t/import.t...
patching ./Apache-Test/t/log_watch_for_broken_lines.t...
patching ./Apache-Test/t/sok.t...
patching ./bin/mp2bug...
patching ./build/config.pl...
patching ./build/make_rpm_spec...
patching ./build/win32_fetch_apxs...
patching ./docs/os/win32/mpinstall...
patching ./ModPerl-Registry/t/404-filename-with-newline.t...
patching ./ModPerl-Registry/t/cgi-bin/basic.pl...
patching ./ModPerl-Registry/t/cgi-bin/bin_resp_start_0.pl...
patching ./ModPerl-Registry/t/cgi-bin/closure.pl...
patching ./ModPerl-Registry/t/cgi-bin/not_executable.pl...
patching ./ModPerl-Registry/t/cgi-bin/nph-foo.pl...
patching ./ModPerl-Registry/t/cgi-bin/prefork.pl...
patching ./ModPerl-Registry/t/cgi-bin/special_blocks.pl...
patching ./t/apr-ext/base64.t...
patching ./t/apr-ext/brigade.t...
patching ./t/apr-ext/bucket.t...
patching ./t/apr-ext/date.t...
patching ./t/apr-ext/error.t...
patching ./t/apr-ext/finfo.t...
patching ./t/apr-ext/os.t...
patching ./t/apr-ext/pool.t...
patching ./t/apr-ext/status.t...
patching ./t/apr-ext/string.t...
patching ./t/apr-ext/table.t...
patching ./t/apr-ext/threadmutex.t...
patching ./t/apr-ext/threadrwlock.t...
patching ./t/apr-ext/uri.t...
patching ./t/apr-ext/util.t...
patching ./t/apr-ext/uuid.t...
patching ./util/apr_arg_check.pl...
patching ./util/apr_pool_check.pl...
patching ./util/cvsize.pl...
patching ./util/getdiff.pl...
patching ./util/methodlookup_check.pl...
patching ./util/perl_bloat.pl...
patching ./util/source_stats.pl...
patching ./xs/APR/APR/apr-test...
Reading Makefile.PL args from @ARGV
   MP_AP_DESTDIR = $out
no conflicting prior mod_perl version found - good.
Using APXS => /nix/store/qsh3j3lmhl4h72qjixd6xir1hpvzn798-apache-httpd-2.4.48-dev/bin/apxs
Configuring Apache/2.4.48 mod_perl/2.0.11 Perl/v5.34.0
Checking if your kit is complete...
Looks good
Checking if your kit is complete...
Looks good
Writing MYMETA.yml and MYMETA.json
Checking if your kit is complete...
Looks good
Writing MYMETA.yml and MYMETA.json
Subroutine set_version redefined at ./Makefile.PL line 131.
[   info] generating script t/TEST
[   info] generating script ./t/cgi-bin/next_available_port.pl
[   info] generating script ./t/cgi-bin/cookies.pl
Writing MYMETA.yml and MYMETA.json
Checking for Cwd...ok
Checking for File::Spec...ok
[   info] generating script t/TEST
Checking if your kit is complete...
Looks good
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Warning (mostly harmless): No library found for -lldap
Warning (mostly harmless): No library found for -llber
Warning (mostly harmless): No library found for -ldb-5.3
Warning (mostly harmless): No library found for -lexpat
Warning (mostly harmless): No library found for -lrt
Warning (mostly harmless): No library found for -lcrypt
Warning (mostly harmless): No library found for -lpthread
Warning (mostly harmless): No library found for -ldl
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Writing MYMETA.yml and MYMETA.json
Generating a Unix-style Makefile
Writing Makefile for mod_perl2
Writing MYMETA.yml and MYMETA.json
Use of uninitialized value in split at /nix/store/mjapjiikz4mlssmkfqswhaavip6pqkzv-perl-5.34.0/lib/perl5/5.34.0/ExtUtils/MM_Unix.pm line 1760.
Use of uninitialized value in split at /nix/store/mjapjiikz4mlssmkfqswhaavip6pqkzv-perl-5.34.0/lib/perl5/5.34.0/ExtUtils/MM_Unix.pm line 1765.
Use of uninitialized value in pattern match (m//) at /nix/store/mjapjiikz4mlssmkfqswhaavip6pqkzv-perl-5.34.0/lib/perl5/5.34.0/ExtUtils/MM_Unix.pm line 1777.
Use of uninitialized value in concatenation (.) or string at /nix/store/mjapjiikz4mlssmkfqswhaavip6pqkzv-perl-5.34.0/lib/perl5/5.34.0/ExtUtils/MM_Any.pm line 2458.
Warning (mostly harmless): No library found for -lpthread
Warning (mostly harmless): No library found for -ldl
Warning (mostly harmless): No library found for -lm
Warning (mostly harmless): No library found for -lcrypt
Warning (mostly harmless): No library found for -lutil
Warning (mostly harmless): No library found for -lc
Warning (mostly harmless): No library found for -lpthread
Warning (mostly harmless): No library found for -ldl
Warning (mostly harmless): No library found for -lm
Warning (mostly harmless): No library found for -lcrypt
Warning (mostly harmless): No library found for -lutil
Warning (mostly harmless): No library found for -lc
[warning] mod_perl dso library will be built as mod_perl.so
[warning] You'll need to add the following to httpd.conf:
[warning]
[warning]   LoadModule perl_module modules/mod_perl.so
[warning]
[warning] depending on your build, mod_perl might not live in
[warning] the modules/ directory.

[warning] Check the results of
[warning]
[warning]   $ /nix/store/qsh3j3lmhl4h72qjixd6xir1hpvzn798-apache-httpd-2.4.48-dev/bin/apxs -q LIBEXECDIR
[warning]
[warning] and adjust the LoadModule directive accordingly.

no configure script, doing nothing
building
build flags: SHELL=/nix/store/can473ld4dc8izcjlm4i5daxsh1yl5d8-bash-4.4-p23/bin/bash
cd "src/modules/perl" && make
make[1]: Entering directory '/build/mod_perl-2.0.11/src/modules/perl'
cc -I/build/mod_perl-2.0.11/src/modules/perl -I/build/mod_perl-2.0.11/xs -I/nix/store/2kmxkxr0d6s00hls2bavpmmvpyxbzrlf-apr-1.7.0-dev/include -I/nix/store/sfc6fshmfhp9ilhmzqzmi2rh3gf9rc13-apr-util-1.6.1-dev/include -I/nix/store/4vj64fvzrfgrf7rx4680vrkyi3zjw966-openssl-1.1.1k-dev/include -I/nix/store/4n3g0isxqdaklmhv4b95kxbsgqq512mz-db-5.3.28-dev/include -I/nix/store/g27rkjyh7vma858gvyv69v7l431hx7d1-expat-2.4.1-dev/include -I/nix/store/qsh3j3lmhl4h72qjixd6xir1hpvzn798-apache-httpd-2.4.48-dev/include -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -I/nix/store/mjapjiikz4mlssmkfqswhaavip6pqkzv-perl-5.34.0/lib/perl5/5.34.0/x86_64-linux-thread-multi/CORE -DMOD_PERL -DMP_COMPAT_1X -fgnu89-inline -DLINUX -O2 -fPIC \
-c mod_perl.c && mv mod_perl.o mod_perl.lo
cc -I/build/mod_perl-2.0.11/src/modules/perl -I/build/mod_perl-2.0.11/xs -I/nix/store/2kmxkxr0d6s00hls2bavpmmvpyxbzrlf-apr-1.7.0-dev/include -I/nix/store/sfc6fshmfhp9ilhmzqzmi2rh3gf9rc13-apr-util-1.6.1-dev/include -I/nix/store/4vj64fvzrfgrf7rx4680vrkyi3zjw966-openssl-1.1.1k-dev/include -I/nix/store/4n3g0isxqdaklmhv4b95kxbsgqq512mz-db-5.3.28-dev/include -I/nix/store/g27rkjyh7vma858gvyv69v7l431hx7d1-expat-2.4.1-dev/include -I/nix/store/qsh3j3lmhl4h72qjixd6xir1hpvzn798-apache-httpd-2.4.48-dev/include -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -I/nix/store/mjapjiikz4mlssmkfqswhaavip6pqkzv-perl-5.34.0/lib/perl5/5.34.0/x86_64-linux-thread-multi/CORE -DMOD_PERL -DMP_COMPAT_1X -fgnu89-inline -DLINUX -O2 -fPIC \
-c modperl_interp.c && mv modperl_interp.o modperl_interp.lo
cc -I/build/mod_perl-2.0.11/src/modules/perl -I/build/mod_perl-2.0.11/xs -I/nix/store/2kmxkxr0d6s00hls2bavpmmvpyxbzrlf-apr-1.7.0-dev/include -I/nix/store/sfc6fshmfhp9ilhmzqzmi2rh3gf9rc13-apr-util-1.6.1-dev/include -I/nix/store/4vj64fvzrfgrf7rx4680vrkyi3zjw966-openssl-1.1.1k-dev/include -I/nix/store/4n3g0isxqdaklmhv4b95kxbsgqq512mz-db-5.3.28-dev/include -I/nix/store/g27rkjyh7vma858gvyv69v7l431hx7d1-expat-2.4.1-dev/include -I/nix/store/qsh3j3lmhl4h72qjixd6xir1hpvzn798-apache-httpd-2.4.48-dev/include -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -I/nix/store/mjapjiikz4mlssmkfqswhaavip6pqkzv-perl-5.34.0/lib/perl5/5.34.0/x86_64-linux-thread-multi/CORE -DMOD_PERL -DMP_COMPAT_1X -fgnu89-inline -DLINUX -O2 -fPIC \
-c modperl_tipool.c && mv modperl_tipool.o modperl_tipool.lo
cc -I/build/mod_perl-2.0.11/src/modules/perl -I/build/mod_perl-2.0.11/xs -I/nix/store/2kmxkxr0d6s00hls2bavpmmvpyxbzrlf-apr-1.7.0-dev/include -I/nix/store/sfc6fshmfhp9ilhmzqzmi2rh3gf9rc13-apr-util-1.6.1-dev/include -I/nix/store/4vj64fvzrfgrf7rx4680vrkyi3zjw966-openssl-1.1.1k-dev/include -I/nix/store/4n3g0isxqdaklmhv4b95kxbsgqq512mz-db-5.3.28-dev/include -I/nix/store/g27rkjyh7vma858gvyv69v7l431hx7d1-expat-2.4.1-dev/include -I/nix/store/qsh3j3lmhl4h72qjixd6xir1hpvzn798-apache-httpd-2.4.48-dev/include -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -I/nix/store/mjapjiikz4mlssmkfqswhaavip6pqkzv-perl-5.34.0/lib/perl5/5.34.0/x86_64-linux-thread-multi/CORE -DMOD_PERL -DMP_COMPAT_1X -fgnu89-inline -DLINUX -O2 -fPIC \
-c modperl_log.c && mv modperl_log.o modperl_log.lo
cc -I/build/mod_perl-2.0.11/src/modules/perl -I/build/mod_perl-2.0.11/xs -I/nix/store/2kmxkxr0d6s00hls2bavpmmvpyxbzrlf-apr-1.7.0-dev/include -I/nix/store/sfc6fshmfhp9ilhmzqzmi2rh3gf9rc13-apr-util-1.6.1-dev/include -I/nix/store/4vj64fvzrfgrf7rx4680vrkyi3zjw966-openssl-1.1.1k-dev/include -I/nix/store/4n3g0isxqdaklmhv4b95kxbsgqq512mz-db-5.3.28-dev/include -I/nix/store/g27rkjyh7vma858gvyv69v7l431hx7d1-expat-2.4.1-dev/include -I/nix/store/qsh3j3lmhl4h72qjixd6xir1hpvzn798-apache-httpd-2.4.48-dev/include -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -I/nix/store/mjapjiikz4mlssmkfqswhaavip6pqkzv-perl-5.34.0/lib/perl5/5.34.0/x86_64-linux-thread-multi/CORE -DMOD_PERL -DMP_COMPAT_1X -fgnu89-inline -DLINUX -O2 -fPIC \
-c modperl_config.c && mv modperl_config.o modperl_config.lo
cc -I/build/mod_perl-2.0.11/src/modules/perl -I/build/mod_perl-2.0.11/xs -I/nix/store/2kmxkxr0d6s00hls2bavpmmvpyxbzrlf-apr-1.7.0-dev/include -I/nix/store/sfc6fshmfhp9ilhmzqzmi2rh3gf9rc13-apr-util-1.6.1-dev/include -I/nix/store/4vj64fvzrfgrf7rx4680vrkyi3zjw966-openssl-1.1.1k-dev/include -I/nix/store/4n3g0isxqdaklmhv4b95kxbsgqq512mz-db-5.3.28-dev/include -I/nix/store/g27rkjyh7vma858gvyv69v7l431hx7d1-expat-2.4.1-dev/include -I/nix/store/qsh3j3lmhl4h72qjixd6xir1hpvzn798-apache-httpd-2.4.48-dev/include -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -I/nix/store/mjapjiikz4mlssmkfqswhaavip6pqkzv-perl-5.34.0/lib/perl5/5.34.0/x86_64-linux-thread-multi/CORE -DMOD_PERL -DMP_COMPAT_1X -fgnu89-inline -DLINUX -O2 -fPIC \
-c modperl_cmd.c && mv modperl_cmd.o modperl_cmd.lo
cc -I/build/mod_perl-2.0.11/src/modules/perl -I/build/mod_perl-2.0.11/xs -I/nix/store/2kmxkxr0d6s00hls2bavpmmvpyxbzrlf-apr-1.7.0-dev/include -I/nix/store/sfc6fshmfhp9ilhmzqzmi2rh3gf9rc13-apr-util-1.6.1-dev/include -I/nix/store/4vj64fvzrfgrf7rx4680vrkyi3zjw966-openssl-1.1.1k-dev/include -I/nix/store/4n3g0isxqdaklmhv4b95kxbsgqq512mz-db-5.3.28-dev/include -I/nix/store/g27rkjyh7vma858gvyv69v7l431hx7d1-expat-2.4.1-dev/include -I/nix/store/qsh3j3lmhl4h72qjixd6xir1hpvzn798-apache-httpd-2.4.48-dev/include -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -I/nix/store/mjapjiikz4mlssmkfqswhaavip6pqkzv-perl-5.34.0/lib/perl5/5.34.0/x86_64-linux-thread-multi/CORE -DMOD_PERL -DMP_COMPAT_1X -fgnu89-inline -DLINUX -O2 -fPIC \
-c modperl_options.c && mv modperl_options.o modperl_options.lo
cc -I/build/mod_perl-2.0.11/src/modules/perl -I/build/mod_perl-2.0.11/xs -I/nix/store/2kmxkxr0d6s00hls2bavpmmvpyxbzrlf-apr-1.7.0-dev/include -I/nix/store/sfc6fshmfhp9ilhmzqzmi2rh3gf9rc13-apr-util-1.6.1-dev/include -I/nix/store/4vj64fvzrfgrf7rx4680vrkyi3zjw966-openssl-1.1.1k-dev/include -I/nix/store/4n3g0isxqdaklmhv4b95kxbsgqq512mz-db-5.3.28-dev/include -I/nix/store/g27rkjyh7vma858gvyv69v7l431hx7d1-expat-2.4.1-dev/include -I/nix/store/qsh3j3lmhl4h72qjixd6xir1hpvzn798-apache-httpd-2.4.48-dev/include -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -I/nix/store/mjapjiikz4mlssmkfqswhaavip6pqkzv-perl-5.34.0/lib/perl5/5.34.0/x86_64-linux-thread-multi/CORE -DMOD_PERL -DMP_COMPAT_1X -fgnu89-inline -DLINUX -O2 -fPIC \
-c modperl_callback.c && mv modperl_callback.o modperl_callback.lo
cc -I/build/mod_perl-2.0.11/src/modules/perl -I/build/mod_perl-2.0.11/xs -I/nix/store/2kmxkxr0d6s00hls2bavpmmvpyxbzrlf-apr-1.7.0-dev/include -I/nix/store/sfc6fshmfhp9ilhmzqzmi2rh3gf9rc13-apr-util-1.6.1-dev/include -I/nix/store/4vj64fvzrfgrf7rx4680vrkyi3zjw966-openssl-1.1.1k-dev/include -I/nix/store/4n3g0isxqdaklmhv4b95kxbsgqq512mz-db-5.3.28-dev/include -I/nix/store/g27rkjyh7vma858gvyv69v7l431hx7d1-expat-2.4.1-dev/include -I/nix/store/qsh3j3lmhl4h72qjixd6xir1hpvzn798-apache-httpd-2.4.48-dev/include -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -I/nix/store/mjapjiikz4mlssmkfqswhaavip6pqkzv-perl-5.34.0/lib/perl5/5.34.0/x86_64-linux-thread-multi/CORE -DMOD_PERL -DMP_COMPAT_1X -fgnu89-inline -DLINUX -O2 -fPIC \
-c modperl_handler.c && mv modperl_handler.o modperl_handler.lo
cc -I/build/mod_perl-2.0.11/src/modules/perl -I/build/mod_perl-2.0.11/xs -I/nix/store/2kmxkxr0d6s00hls2bavpmmvpyxbzrlf-apr-1.7.0-dev/include -I/nix/store/sfc6fshmfhp9ilhmzqzmi2rh3gf9rc13-apr-util-1.6.1-dev/include -I/nix/store/4vj64fvzrfgrf7rx4680vrkyi3zjw966-openssl-1.1.1k-dev/include -I/nix/store/4n3g0isxqdaklmhv4b95kxbsgqq512mz-db-5.3.28-dev/include -I/nix/store/g27rkjyh7vma858gvyv69v7l431hx7d1-expat-2.4.1-dev/include -I/nix/store/qsh3j3lmhl4h72qjixd6xir1hpvzn798-apache-httpd-2.4.48-dev/include -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -I/nix/store/mjapjiikz4mlssmkfqswhaavip6pqkzv-perl-5.34.0/lib/perl5/5.34.0/x86_64-linux-thread-multi/CORE -DMOD_PERL -DMP_COMPAT_1X -fgnu89-inline -DLINUX -O2 -fPIC \
-c modperl_gtop.c && mv modperl_gtop.o modperl_gtop.lo
cc -I/build/mod_perl-2.0.11/src/modules/perl -I/build/mod_perl-2.0.11/xs -I/nix/store/2kmxkxr0d6s00hls2bavpmmvpyxbzrlf-apr-1.7.0-dev/include -I/nix/store/sfc6fshmfhp9ilhmzqzmi2rh3gf9rc13-apr-util-1.6.1-dev/include -I/nix/store/4vj64fvzrfgrf7rx4680vrkyi3zjw966-openssl-1.1.1k-dev/include -I/nix/store/4n3g0isxqdaklmhv4b95kxbsgqq512mz-db-5.3.28-dev/include -I/nix/store/g27rkjyh7vma858gvyv69v7l431hx7d1-expat-2.4.1-dev/include -I/nix/store/qsh3j3lmhl4h72qjixd6xir1hpvzn798-apache-httpd-2.4.48-dev/include -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -I/nix/store/mjapjiikz4mlssmkfqswhaavip6pqkzv-perl-5.34.0/lib/perl5/5.34.0/x86_64-linux-thread-multi/CORE -DMOD_PERL -DMP_COMPAT_1X -fgnu89-inline -DLINUX -O2 -fPIC \
-c modperl_util.c && mv modperl_util.o modperl_util.lo
modperl_util.c: In function 'modperl_slurp_filename':
modperl_util.c:635:40: warning: format '%d' expects argument of type 'int', but argument 3 has type 'apr_size_t' {aka 'long unsigned int'} [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wformat=-Wformat=8;;]
  635 |         Perl_croak(aTHX_ "Error: read %d bytes, expected %d ('%s')",
      |                                       ~^
      |                                        |
      |                                        int
      |                                       %ld
  636 |                    size, (apr_size_t)r->finfo.size, r->filename);
      |                    ~~~~
      |                    |
      |                    apr_size_t {aka long unsigned int}
modperl_util.c:635:59: warning: format '%d' expects argument of type 'int', but argument 4 has type 'long unsigned int' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wformat=-Wformat=8;;]
  635 |         Perl_croak(aTHX_ "Error: read %d bytes, expected %d ('%s')",
      |                                                          ~^
      |                                                           |
      |                                                           int
      |                                                          %ld
  636 |                    size, (apr_size_t)r->finfo.size, r->filename);
      |                          ~~~~~~~~~~~~~~~~~~~~~~~~~
      |                          |
      |                          long unsigned int
cc -I/build/mod_perl-2.0.11/src/modules/perl -I/build/mod_perl-2.0.11/xs -I/nix/store/2kmxkxr0d6s00hls2bavpmmvpyxbzrlf-apr-1.7.0-dev/include -I/nix/store/sfc6fshmfhp9ilhmzqzmi2rh3gf9rc13-apr-util-1.6.1-dev/include -I/nix/store/4vj64fvzrfgrf7rx4680vrkyi3zjw966-openssl-1.1.1k-dev/include -I/nix/store/4n3g0isxqdaklmhv4b95kxbsgqq512mz-db-5.3.28-dev/include -I/nix/store/g27rkjyh7vma858gvyv69v7l431hx7d1-expat-2.4.1-dev/include -I/nix/store/qsh3j3lmhl4h72qjixd6xir1hpvzn798-apache-httpd-2.4.48-dev/include -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -I/nix/store/mjapjiikz4mlssmkfqswhaavip6pqkzv-perl-5.34.0/lib/perl5/5.34.0/x86_64-linux-thread-multi/CORE -DMOD_PERL -DMP_COMPAT_1X -fgnu89-inline -DLINUX -O2 -fPIC \
-c modperl_io.c && mv modperl_io.o modperl_io.lo
modperl_io.c: In function 'modperl_io_perlio_override_stdhandle':
modperl_io.c:119:5: warning: 'Perl_do_open9' is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  119 |     status = do_open9(handle, mode == O_RDONLY ? "<:Apache2" : ">:Apache2",
      |     ^~~~~~
In file included from /nix/store/mjapjiikz4mlssmkfqswhaavip6pqkzv-perl-5.34.0/lib/perl5/5.34.0/x86_64-linux-thread-multi/CORE/perl.h:5705,
                 from modperl_perl_includes.h:65,
                 from modperl_common_includes.h:24,
                 from mod_perl.h:21,
                 from modperl_io.c:17:
/nix/store/mjapjiikz4mlssmkfqswhaavip6pqkzv-perl-5.34.0/lib/perl5/5.34.0/x86_64-linux-thread-multi/CORE/proto.h:941:20: note: declared here
  941 | PERL_CALLCONV bool Perl_do_open9(pTHX_ GV *gv, const char *name, I32 len, int as_raw, int rawmode, int rawperm, PerlIO *supplied_fp, SV *svs, I32 num)
      |                    ^~~~~~~~~~~~~
cc -I/build/mod_perl-2.0.11/src/modules/perl -I/build/mod_perl-2.0.11/xs -I/nix/store/2kmxkxr0d6s00hls2bavpmmvpyxbzrlf-apr-1.7.0-dev/include -I/nix/store/sfc6fshmfhp9ilhmzqzmi2rh3gf9rc13-apr-util-1.6.1-dev/include -I/nix/store/4vj64fvzrfgrf7rx4680vrkyi3zjw966-openssl-1.1.1k-dev/include -I/nix/store/4n3g0isxqdaklmhv4b95kxbsgqq512mz-db-5.3.28-dev/include -I/nix/store/g27rkjyh7vma858gvyv69v7l431hx7d1-expat-2.4.1-dev/include -I/nix/store/qsh3j3lmhl4h72qjixd6xir1hpvzn798-apache-httpd-2.4.48-dev/include -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -I/nix/store/mjapjiikz4mlssmkfqswhaavip6pqkzv-perl-5.34.0/lib/perl5/5.34.0/x86_64-linux-thread-multi/CORE -DMOD_PERL -DMP_COMPAT_1X -fgnu89-inline -DLINUX -O2 -fPIC \
-c modperl_io_apache.c && mv modperl_io_apache.o modperl_io_apache.lo
cc -I/build/mod_perl-2.0.11/src/modules/perl -I/build/mod_perl-2.0.11/xs -I/nix/store/2kmxkxr0d6s00hls2bavpmmvpyxbzrlf-apr-1.7.0-dev/include -I/nix/store/sfc6fshmfhp9ilhmzqzmi2rh3gf9rc13-apr-util-1.6.1-dev/include -I/nix/store/4vj64fvzrfgrf7rx4680vrkyi3zjw966-openssl-1.1.1k-dev/include -I/nix/store/4n3g0isxqdaklmhv4b95kxbsgqq512mz-db-5.3.28-dev/include -I/nix/store/g27rkjyh7vma858gvyv69v7l431hx7d1-expat-2.4.1-dev/include -I/nix/store/qsh3j3lmhl4h72qjixd6xir1hpvzn798-apache-httpd-2.4.48-dev/include -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -I/nix/store/mjapjiikz4mlssmkfqswhaavip6pqkzv-perl-5.34.0/lib/perl5/5.34.0/x86_64-linux-thread-multi/CORE -DMOD_PERL -DMP_COMPAT_1X -fgnu89-inline -DLINUX -O2 -fPIC \
-c modperl_filter.c && mv modperl_filter.o modperl_filter.lo
cc -I/build/mod_perl-2.0.11/src/modules/perl -I/build/mod_perl-2.0.11/xs -I/nix/store/2kmxkxr0d6s00hls2bavpmmvpyxbzrlf-apr-1.7.0-dev/include -I/nix/store/sfc6fshmfhp9ilhmzqzmi2rh3gf9rc13-apr-util-1.6.1-dev/include -I/nix/store/4vj64fvzrfgrf7rx4680vrkyi3zjw966-openssl-1.1.1k-dev/include -I/nix/store/4n3g0isxqdaklmhv4b95kxbsgqq512mz-db-5.3.28-dev/include -I/nix/store/g27rkjyh7vma858gvyv69v7l431hx7d1-expat-2.4.1-dev/include -I/nix/store/qsh3j3lmhl4h72qjixd6xir1hpvzn798-apache-httpd-2.4.48-dev/include -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -I/nix/store/mjapjiikz4mlssmkfqswhaavip6pqkzv-perl-5.34.0/lib/perl5/5.34.0/x86_64-linux-thread-multi/CORE -DMOD_PERL -DMP_COMPAT_1X -fgnu89-inline -DLINUX -O2 -fPIC \
-c modperl_bucket.c && mv modperl_bucket.o modperl_bucket.lo
cc -I/build/mod_perl-2.0.11/src/modules/perl -I/build/mod_perl-2.0.11/xs -I/nix/store/2kmxkxr0d6s00hls2bavpmmvpyxbzrlf-apr-1.7.0-dev/include -I/nix/store/sfc6fshmfhp9ilhmzqzmi2rh3gf9rc13-apr-util-1.6.1-dev/include -I/nix/store/4vj64fvzrfgrf7rx4680vrkyi3zjw966-openssl-1.1.1k-dev/include -I/nix/store/4n3g0isxqdaklmhv4b95kxbsgqq512mz-db-5.3.28-dev/include -I/nix/store/g27rkjyh7vma858gvyv69v7l431hx7d1-expat-2.4.1-dev/include -I/nix/store/qsh3j3lmhl4h72qjixd6xir1hpvzn798-apache-httpd-2.4.48-dev/include -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -I/nix/store/mjapjiikz4mlssmkfqswhaavip6pqkzv-perl-5.34.0/lib/perl5/5.34.0/x86_64-linux-thread-multi/CORE -DMOD_PERL -DMP_COMPAT_1X -fgnu89-inline -DLINUX -O2 -fPIC \
-c modperl_mgv.c && mv modperl_mgv.o modperl_mgv.lo
cc -I/build/mod_perl-2.0.11/src/modules/perl -I/build/mod_perl-2.0.11/xs -I/nix/store/2kmxkxr0d6s00hls2bavpmmvpyxbzrlf-apr-1.7.0-dev/include -I/nix/store/sfc6fshmfhp9ilhmzqzmi2rh3gf9rc13-apr-util-1.6.1-dev/include -I/nix/store/4vj64fvzrfgrf7rx4680vrkyi3zjw966-openssl-1.1.1k-dev/include -I/nix/store/4n3g0isxqdaklmhv4b95kxbsgqq512mz-db-5.3.28-dev/include -I/nix/store/g27rkjyh7vma858gvyv69v7l431hx7d1-expat-2.4.1-dev/include -I/nix/store/qsh3j3lmhl4h72qjixd6xir1hpvzn798-apache-httpd-2.4.48-dev/include -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -I/nix/store/mjapjiikz4mlssmkfqswhaavip6pqkzv-perl-5.34.0/lib/perl5/5.34.0/x86_64-linux-thread-multi/CORE -DMOD_PERL -DMP_COMPAT_1X -fgnu89-inline -DLINUX -O2 -fPIC \
-c modperl_pcw.c && mv modperl_pcw.o modperl_pcw.lo
cc -I/build/mod_perl-2.0.11/src/modules/perl -I/build/mod_perl-2.0.11/xs -I/nix/store/2kmxkxr0d6s00hls2bavpmmvpyxbzrlf-apr-1.7.0-dev/include -I/nix/store/sfc6fshmfhp9ilhmzqzmi2rh3gf9rc13-apr-util-1.6.1-dev/include -I/nix/store/4vj64fvzrfgrf7rx4680vrkyi3zjw966-openssl-1.1.1k-dev/include -I/nix/store/4n3g0isxqdaklmhv4b95kxbsgqq512mz-db-5.3.28-dev/include -I/nix/store/g27rkjyh7vma858gvyv69v7l431hx7d1-expat-2.4.1-dev/include -I/nix/store/qsh3j3lmhl4h72qjixd6xir1hpvzn798-apache-httpd-2.4.48-dev/include -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -I/nix/store/mjapjiikz4mlssmkfqswhaavip6pqkzv-perl-5.34.0/lib/perl5/5.34.0/x86_64-linux-thread-multi/CORE -DMOD_PERL -DMP_COMPAT_1X -fgnu89-inline -DLINUX -O2 -fPIC \
-c modperl_global.c && mv modperl_global.o modperl_global.lo
cc -I/build/mod_perl-2.0.11/src/modules/perl -I/build/mod_perl-2.0.11/xs -I/nix/store/2kmxkxr0d6s00hls2bavpmmvpyxbzrlf-apr-1.7.0-dev/include -I/nix/store/sfc6fshmfhp9ilhmzqzmi2rh3gf9rc13-apr-util-1.6.1-dev/include -I/nix/store/4vj64fvzrfgrf7rx4680vrkyi3zjw966-openssl-1.1.1k-dev/include -I/nix/store/4n3g0isxqdaklmhv4b95kxbsgqq512mz-db-5.3.28-dev/include -I/nix/store/g27rkjyh7vma858gvyv69v7l431hx7d1-expat-2.4.1-dev/include -I/nix/store/qsh3j3lmhl4h72qjixd6xir1hpvzn798-apache-httpd-2.4.48-dev/include -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -I/nix/store/mjapjiikz4mlssmkfqswhaavip6pqkzv-perl-5.34.0/lib/perl5/5.34.0/x86_64-linux-thread-multi/CORE -DMOD_PERL -DMP_COMPAT_1X -fgnu89-inline -DLINUX -O2 -fPIC \
-c modperl_env.c && mv modperl_env.o modperl_env.lo
cc -I/build/mod_perl-2.0.11/src/modules/perl -I/build/mod_perl-2.0.11/xs -I/nix/store/2kmxkxr0d6s00hls2bavpmmvpyxbzrlf-apr-1.7.0-dev/include -I/nix/store/sfc6fshmfhp9ilhmzqzmi2rh3gf9rc13-apr-util-1.6.1-dev/include -I/nix/store/4vj64fvzrfgrf7rx4680vrkyi3zjw966-openssl-1.1.1k-dev/include -I/nix/store/4n3g0isxqdaklmhv4b95kxbsgqq512mz-db-5.3.28-dev/include -I/nix/store/g27rkjyh7vma858gvyv69v7l431hx7d1-expat-2.4.1-dev/include -I/nix/store/qsh3j3lmhl4h72qjixd6xir1hpvzn798-apache-httpd-2.4.48-dev/include -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -I/nix/store/mjapjiikz4mlssmkfqswhaavip6pqkzv-perl-5.34.0/lib/perl5/5.34.0/x86_64-linux-thread-multi/CORE -DMOD_PERL -DMP_COMPAT_1X -fgnu89-inline -DLINUX -O2 -fPIC \
-c modperl_cgi.c && mv modperl_cgi.o modperl_cgi.lo
cc -I/build/mod_perl-2.0.11/src/modules/perl -I/build/mod_perl-2.0.11/xs -I/nix/store/2kmxkxr0d6s00hls2bavpmmvpyxbzrlf-apr-1.7.0-dev/include -I/nix/store/sfc6fshmfhp9ilhmzqzmi2rh3gf9rc13-apr-util-1.6.1-dev/include -I/nix/store/4vj64fvzrfgrf7rx4680vrkyi3zjw966-openssl-1.1.1k-dev/include -I/nix/store/4n3g0isxqdaklmhv4b95kxbsgqq512mz-db-5.3.28-dev/include -I/nix/store/g27rkjyh7vma858gvyv69v7l431hx7d1-expat-2.4.1-dev/include -I/nix/store/qsh3j3lmhl4h72qjixd6xir1hpvzn798-apache-httpd-2.4.48-dev/include -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -I/nix/store/mjapjiikz4mlssmkfqswhaavip6pqkzv-perl-5.34.0/lib/perl5/5.34.0/x86_64-linux-thread-multi/CORE -DMOD_PERL -DMP_COMPAT_1X -fgnu89-inline -DLINUX -O2 -fPIC \
-c modperl_perl.c && mv modperl_perl.o modperl_perl.lo
modperl_perl.c: In function 'modperl_hash_seed_set':
modperl_perl.c:271:16: error: lvalue required as unary '&' operand
  271 |         memcpy(&PL_hash_seed, &MP_init_hash_seed,
      |                ^
make[1]: *** [Makefile:114: modperl_perl.lo] Error 1
make[1]: Leaving directory '/build/mod_perl-2.0.11/src/modules/perl'
make: *** [Makefile:450: modperl_lib] Error 2
builder for '/nix/store/0idzki2asyrpijv2myd44vqwwnsi4cas-perl5.34.0-mod_perl-2.0.11.drv' failed with exit code 2
error: build of '/nix/store/0idzki2asyrpijv2myd44vqwwnsi4cas-perl5.34.0-mod_perl-2.0.11.drv' failed
```
### Notify maintainers

cc @stigtsp
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: perlPackages.mod_perl2
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133751
