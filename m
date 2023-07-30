From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xsimd: 9.0.1 -> 11.1.0
Date: Sun, 30 Jul 2023 15:37:12 +0000
Message-ID: <246200.c1657203346@nixpkgs.nixlore.dev>
In-Reply-To: <246200@nixpkgs.nixlore.dev>
References: <246200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246200#issuecomment-1657203346
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
xsimd-x86_64-darwin> In file included from /tmp/nix-build-xsimd-11.1.0.drv-0/source/include/xsimd/xsimd.hpp:55:
xsimd-x86_64-darwin> /tmp/nix-build-xsimd-11.1.0.drv-0/source/include/xsimd/arch/xsimd_scalar.hpp:483:16: error: use of undeclared identifier '__exp10f'
xsimd-x86_64-darwin>         return __exp10f(x);
xsimd-x86_64-darwin>                ^
xsimd-x86_64-darwin> /tmp/nix-build-xsimd-11.1.0.drv-0/source/include/xsimd/arch/xsimd_scalar.hpp:487:16: error: use of undeclared identifier '__exp10'; did you mean 'exp10'?
xsimd-x86_64-darwin>         return __exp10(x);
xsimd-x86_64-darwin>                ^~~~~~~
xsimd-x86_64-darwin>                exp10
xsimd-x86_64-darwin> /tmp/nix-build-xsimd-11.1.0.drv-0/source/include/xsimd/arch/xsimd_scalar.hpp:485:19: note: 'exp10' declared here
xsimd-x86_64-darwin>     inline double exp10(const double& x) noexcept
xsimd-x86_64-darwin>                   ^
xsimd-x86_64-darwin> In file included from /tmp/nix-build-xsimd-11.1.0.drv-0/source/test/test_basic_math.cpp:12:
xsimd-x86_64-darwin> In file included from /tmp/nix-build-xsimd-11.1.0.drv-0/source/include/xsimd/xsimd.hpp:55:
xsimd-x86_64-darwin> /tmp/nix-build-xsimd-11.1.0.drv-0/source/include/xsimd/arch/xsimd_scalar.hpp:483:16: error: use of undeclared identifier '__exp10f'
xsimd-x86_64-darwin>         return __exp10f(x);
xsimd-x86_64-darwin>                ^
xsimd-x86_64-darwin> /tmp/nix-build-xsimd-11.1.0.drv-0/source/include/xsimd/arch/xsimd_scalar.hpp:487:16: error: use of undeclared identifier '__exp10'; did you mean 'exp10'?
xsimd-x86_64-darwin>         return __exp10(x);
xsimd-x86_64-darwin>                ^~~~~~~
xsimd-x86_64-darwin>                exp10
xsimd-x86_64-darwin> /tmp/nix-build-xsimd-11.1.0.drv-0/source/include/xsimd/arch/xsimd_scalar.hpp:485:19: note: 'exp10' declared here
xsimd-x86_64-darwin>     inline double exp10(const double& x) noexcept
xsimd-x86_64-darwin>                   ^
xsimd-x86_64-darwin> In file included from /tmp/nix-build-xsimd-11.1.0.drv-0/source/test/doc/explicit_use_of_an_instruction_set_mean_tag_dispatch.cpp:1:
xsimd-x86_64-darwin> In file included from /tmp/nix-build-xsimd-11.1.0.drv-0/source/include/xsimd/xsimd.hpp:55:
xsimd-x86_64-darwin> /tmp/nix-build-xsimd-11.1.0.drv-0/source/include/xsimd/arch/xsimd_scalar.hpp:483:16: error: use of undeclared identifier '__exp10f'
xsimd-x86_64-darwin>         return __exp10f(x);
xsimd-x86_64-darwin>                ^
xsimd-x86_64-darwin> /tmp/nix-build-xsimd-11.1.0.drv-0/source/include/xsimd/arch/xsimd_scalar.hpp:487:16: error: use of undeclared identifier '__exp10'; did you mean 'exp10'?
xsimd-x86_64-darwin>         return __exp10(x);
xsimd-x86_64-darwin>                ^~~~~~~
xsimd-x86_64-darwin>                exp10
xsimd-x86_64-darwin> /tmp/nix-build-xsimd-11.1.0.drv-0/source/include/xsimd/arch/xsimd_scalar.hpp:485:19: note: 'exp10' declared here
xsimd-x86_64-darwin>     inline double exp10(const double& x) noexcept
xsimd-x86_64-darwin>                   ^
xsimd-x86_64-darwin> 2 errors generated.
xsimd-x86_64-darwin> In file included from /tmp/nix-build-xsimd-11.1.0.drv-0/source/test/test_batch.cpp:12:
xsimd-x86_64-darwin> In file included from /tmp/nix-build-xsimd-11.1.0.drv-0/source/include/xsimd/xsimd.hpp:55:
xsimd-x86_64-darwin> /tmp/nix-build-xsimd-11.1.0.drv-0/source/include/xsimd/arch/xsimd_scalar.hpp:483:16: error: use of undeclared identifier '__exp10f'
xsimd-x86_64-darwin>         return __exp10f(x);
xsimd-x86_64-darwin>                ^
xsimd-x86_64-darwin> make[2]: *** [test/CMakeFiles/test_xsimd.dir/build.make:104: test/CMakeFiles/test_xsimd.dir/test_arch.cpp.o] Error 1
xsimd-x86_64-darwin> make[2]: *** Waiting for unfinished jobs....
xsimd-x86_64-darwin> /tmp/nix-build-xsimd-11.1.0.drv-0/source/include/xsimd/arch/xsimd_scalar.hpp:487:16: error: use of undeclared identifier '__exp10'; did you mean 'exp10'?
xsimd-x86_64-darwin>         return __exp10(x);
xsimd-x86_64-darwin>                ^~~~~~~
xsimd-x86_64-darwin>                exp10
xsimd-x86_64-darwin> /tmp/nix-build-xsimd-11.1.0.drv-0/source/include/xsimd/arch/xsimd_scalar.hpp:485:19: note: 'exp10' declared here
xsimd-x86_64-darwin>     inline double exp10(const double& x) noexcept
xsimd-x86_64-darwin>                   ^
xsimd-x86_64-darwin> In file included from /tmp/nix-build-xsimd-11.1.0.drv-0/source/test/test_batch_bool.cpp:12:
xsimd-x86_64-darwin> In file included from /tmp/nix-build-xsimd-11.1.0.drv-0/source/include/xsimd/xsimd.hpp:55:
xsimd-x86_64-darwin> /tmp/nix-build-xsimd-11.1.0.drv-0/source/include/xsimd/arch/xsimd_scalar.hpp:483:16: error: use of undeclared identifier '__exp10f'
xsimd-x86_64-darwin>         return __exp10f(x);
xsimd-x86_64-darwin>                ^
xsimd-x86_64-darwin> /tmp/nix-build-xsimd-11.1.0.drv-0/source/include/xsimd/arch/xsimd_scalar.hpp:487:16: error: use of undeclared identifier '__exp10'; did you mean 'exp10'?
xsimd-x86_64-darwin>         return __exp10(x);
xsimd-x86_64-darwin>                ^~~~~~~
xsimd-x86_64-darwin>                exp10
xsimd-x86_64-darwin> /tmp/nix-build-xsimd-11.1.0.drv-0/source/include/xsimd/arch/xsimd_scalar.hpp:485:19: note: 'exp10' declared here
xsimd-x86_64-darwin>     inline double exp10(const double& x) noexcept
xsimd-x86_64-darwin>                   ^
xsimd-x86_64-darwin> In file included from /tmp/nix-build-xsimd-11.1.0.drv-0/source/test/test_batch_cast.cpp:12:
xsimd-x86_64-darwin> In file included from /tmp/nix-build-xsimd-11.1.0.drv-0/source/include/xsimd/xsimd.hpp:55:
xsimd-x86_64-darwin> /tmp/nix-build-xsimd-11.1.0.drv-0/source/include/xsimd/arch/xsimd_scalar.hpp:483:16: error: use of undeclared identifier '__exp10f'
xsimd-x86_64-darwin>         return __exp10f(x);
xsimd-x86_64-darwin>                ^
xsimd-x86_64-darwin> /tmp/nix-build-xsimd-11.1.0.drv-0/source/include/xsimd/arch/xsimd_scalar.hpp:487:16: error: use of undeclared identifier '__exp10'; did you mean 'exp10'?
xsimd-x86_64-darwin>         return __exp10(x);
xsimd-x86_64-darwin>                ^~~~~~~
xsimd-x86_64-darwin>                exp10
xsimd-x86_64-darwin> /tmp/nix-build-xsimd-11.1.0.drv-0/source/include/xsimd/arch/xsimd_scalar.hpp:485:19: note: 'exp10' declared here
xsimd-x86_64-darwin>     inline double exp10(const double& x) noexcept
xsimd-x86_64-darwin>                   ^
xsimd-x86_64-darwin> 2 errors generated.
xsimd-x86_64-darwin> make[2]: *** [test/CMakeFiles/test_xsimd.dir/build.make:90: test/CMakeFiles/test_xsimd.dir/test_api.cpp.o] Error 1
xsimd-x86_64-darwin> 2 errors generated.
xsimd-x86_64-darwin> make[2]: *** [test/CMakeFiles/test_xsimd.dir/build.make:118: test/CMakeFiles/test_xsimd.dir/test_basic_math.cpp.o] Error 1
xsimd-x86_64-darwin> 2 errors generated.
xsimd-x86_64-darwin> make[2]: *** [test/CMakeFiles/test_xsimd.dir/build.make:160: test/CMakeFiles/test_xsimd.dir/test_batch_cast.cpp.o] Error 1
xsimd-x86_64-darwin> 2 errors generated.
xsimd-x86_64-darwin> make[2]: *** [test/doc/CMakeFiles/test_doc_any_arch.dir/build.make:118: test/doc/CMakeFiles/test_doc_any_arch.dir/explicit_use_of_an_instruction_set_mean_tag_dispatch.cpp.o] Error 1
xsimd-x86_64-darwin> make[1]: *** [CMakeFiles/Makefile2:175: test/doc/CMakeFiles/test_doc_any_arch.dir/all] Error 2
xsimd-x86_64-darwin> 2 errors generated.
xsimd-x86_64-darwin> make[2]: *** [test/CMakeFiles/test_xsimd.dir/build.make:146: test/CMakeFiles/test_xsimd.dir/test_batch_bool.cpp.o] Error 1
xsimd-x86_64-darwin> 2 errors generated.
xsimd-x86_64-darwin> make[2]: *** [test/CMakeFiles/test_xsimd.dir/build.make:132: test/CMakeFiles/test_xsimd.dir/test_batch.cpp.o] Error 1
xsimd-x86_64-darwin> make[1]: *** [CMakeFiles/Makefile2:120: test/CMakeFiles/test_xsimd.dir/all] Error 2
xsimd-x86_64-darwin> make: *** [Makefile:146: all] Error 2
