From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.11] libreoffice-fresh: 7.2.3.2 -> 7.2.5.2
Date: Tue, 21 Dec 2021 19:42:34 +0000
Message-ID: <150378.c999046931@nixpkgs.nixlore.dev>
In-Reply-To: <150378@nixpkgs.nixlore.dev>
References: <150378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150378#issuecomment-999046931
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume because of machine overload:
```

No core file identified in directory /build/libreoffice-7.2.4.1/workdir/CppunitTest/basic_macros.test.core
To show backtraces for crashes during test execution,
enable core files with:

   ulimit -c unlimited


Error: a unit test failed, please do one of:

make CppunitTest_basic_macros CPPUNITTRACE="gdb --args"
    # for interactive debugging on Linux
make CppunitTest_basic_macros VALGRIND=memcheck
    # for memory checking
make CppunitTest_basic_macros DEBUGCPPUNIT=TRUE
    # for exception catching

You can limit the execution to just one particular test by:

make CPPUNIT_TEST_NAME="testXYZ" ...above mentioned params...

make[1]: *** [/build/libreoffice-7.2.4.1/solenv/gbuild/CppunitTest.mk:125: /build/libreoffice-7.2.4.1/workdir/CppunitTest/basic_macros.test] Error 1
make[1]: *** Waiting for unfinished jobs....
make: *** [Makefile:289: build] Error 2
```
