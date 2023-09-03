From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Fix nounset issues
Date: Sun, 03 Sep 2023 19:59:59 +0000
Message-ID: <245909.c1704388811@nixpkgs.nixlore.dev>
In-Reply-To: <245909@nixpkgs.nixlore.dev>
References: <245909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245909#issuecomment-1704388811
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg-eval-lib-tests failure looks unrelated

```
error: builder for '/nix/store/38k9b3azmz4s2k02301fbcbfaqhlykn5-aws-sdk-cpp-1.11.118.drv' failed with exit code 2;
       last 10 log lines:
       > [ 90%] Linking CXX executable aws-cpp-sdk-core-tests
       > 1.11.118
       > Segmentation fault
       > make[2]: *** [tests/aws-cpp-sdk-core-tests/CMakeFiles/aws-cpp-sdk-core-tests.dir/build.make:968: tests/aws-cpp-sdk-core-tests/aws-cpp-sdk-core-tests] Error 1
       > make[2]: *** Deleting file 'tests/aws-cpp-sdk-core-tests/aws-cpp-sdk-core-tests'
       > make[1]: *** [CMakeFiles/Makefile2:442: tests/aws-cpp-sdk-core-tests/CMakeFiles/aws-cpp-sdk-core-tests.dir/all] Error 2
       > make[1]: *** Waiting for unfinished jobs....
       > [ 91%] Linking CXX shared library libaws-cpp-sdk-s3.so
       > [ 91%] Built target aws-cpp-sdk-s3
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/38k9b3azmz4s2k02301fbcbfaqhlykn5-aws-sdk-cpp-1.11.118.drv'.
       ```
