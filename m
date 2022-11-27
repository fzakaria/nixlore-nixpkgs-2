From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] ananicy-cpp: unstable-2021-10-13 -> 1.0.1
Date: Sun, 27 Nov 2022 21:17:44 +0000
Message-ID: <203329.c1328342094@nixpkgs.nixlore.dev>
In-Reply-To: <203329@nixpkgs.nixlore.dev>
References: <203329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203329#issuecomment-1328342094
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't build on aarch64-linux, whereas `unstable-2021-10-13` did.
```
error: builder for '/nix/store/svm27vz5h9q8kcxkg6x2aq2ja2zqb98b-ananicy-cpp-1.0.1.drv' failed with exit code 2;
       last 10 log lines:
       > In file included from /build/source/include/core/process.hpp:13,
       >                  from /build/source/include/core/worker.hpp:9,
       >                  from /build/source/src/worker.cpp:5:
       > /build/source/include/utility/synchronized_queue.hpp:4:10: fatal error: concepts: No such file or directory
       >     4 | #include <concepts>
       >       |          ^~~~~~~~~~
       > compilation terminated.
       > make[2]: *** [CMakeFiles/ananicy-cpp.dir/build.make:118: CMakeFiles/ananicy-cpp.dir/src/worker.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:118: CMakeFiles/ananicy-cpp.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
```
