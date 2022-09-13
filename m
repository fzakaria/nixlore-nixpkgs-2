From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clingo: 5.5.2 -> 5.6.0
Date: Tue, 13 Sep 2022 07:56:21 +0000
Message-ID: <190919.c1245038398@nixpkgs.nixlore.dev>
In-Reply-To: <190919@nixpkgs.nixlore.dev>
References: <190919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190919#issuecomment-1245038398
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dependency `clingcon` fails to build
```
[ 76%] Building CXX object libclingcon/tests/CMakeFiles/test_clingcon.dir/parsing.cc.o
[ 80%] Building CXX object libclingcon/tests/CMakeFiles/test_clingcon.dir/util.cc.o
[ 85%] Building CXX object libclingcon/tests/CMakeFiles/test_clingcon.dir/money.cc.o
[ 90%] Building CXX object libclingcon/tests/CMakeFiles/test_clingcon.dir/main.cc.o
[ 95%] Linking CXX executable ../../bin/test_clingcon
/nix/store/jfkmqz20q8fsaqizcml86adxqyzlwllx-binutils-2.38/bin/ld: /nix/store/7qzm9icnzxs161rdyri4l11psbf19jxx-clingo-5.6.0/lib/libclingo.so.4.0: undefined reference to `std::__exceptio>
/nix/store/jfkmqz20q8fsaqizcml86adxqyzlwllx-binutils-2.38/bin/ld: /nix/store/7qzm9icnzxs161rdyri4l11psbf19jxx-clingo-5.6.0/lib/libclingo.so.4.0: undefined reference to `std::__exceptio>
/nix/store/jfkmqz20q8fsaqizcml86adxqyzlwllx-binutils-2.38/bin/ld: /nix/store/7qzm9icnzxs161rdyri4l11psbf19jxx-clingo-5.6.0/lib/libclingo.so.4.0: undefined reference to `std::__throw_ba>
collect2: error: ld returned 1 exit status
make[2]: *** [libclingcon/tests/CMakeFiles/test_clingcon.dir/build.make:179: bin/test_clingcon] Error 1
make[1]: *** [CMakeFiles/Makefile2:187: libclingcon/tests/CMakeFiles/test_clingcon.dir/all] Error 2
make: *** [Makefile:146: all] Error 2
```
