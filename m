From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix python3Packages.jaxlibWithCuda
Date: Tue, 19 Apr 2022 06:06:47 +0000
Message-ID: <169279.c1102128367@nixpkgs.nixlore.dev>
In-Reply-To: <169279@nixpkgs.nixlore.dev>
References: <169279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169279#issuecomment-1102128367
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Logs:
```
error: builder for '/nix/store/3zw58w31kcig76dic425vfnwm14ximy9-forge-1.0.4.drv' failed with exit code 1;
       last 10 log lines:
       >
       >
       >   CMake will not be able to correctly generate this project.
       > Call Stack (most recent call first):
       >   examples/cuda/CMakeLists.txt:12 (enable_language)
       >
       >
       > -- Configuring incomplete, errors occurred!
       > See also "/build/source/build/CMakeFiles/CMakeOutput.log".
       > See also "/build/source/build/CMakeFiles/CMakeError.log".
       For full logs, run 'nix log /nix/store/3zw58w31kcig76dic425vfnwm14ximy9-forge-1.0.4.drv'.
error: builder for '/nix/store/9jmwpp7l80i58r96q5spsdnnbhyqp69f-librealsense-2.45.0.drv' failed with exit code 1;
       last 10 log lines:
       >   CMake will not be able to correctly generate this project.
       > Call Stack (most recent call first):
       >   CMake/cuda_config.cmake:3 (project)
       >   CMake/global_config.cmake:73 (include)
       >   CMakeLists.txt:44 (global_set_flags)
       >
       >
       > -- Configuring incomplete, errors occurred!
       > See also "/build/source/build/CMakeFiles/CMakeOutput.log".
       > See also "/build/source/build/CMakeFiles/CMakeError.log".
       For full logs, run 'nix log /nix/store/9jmwpp7l80i58r96q5spsdnnbhyqp69f-librealsense-2.45.0.drv'.
error: builder for '/nix/store/bvcl57kqdkw78fphqrzz05d9v9xs3sh8-librealsense-2.45.0.drv' failed with exit code 1;
       last 10 log lines:
       >   CMake will not be able to correctly generate this project.
       > Call Stack (most recent call first):
       >   CMake/cuda_config.cmake:3 (project)
       >   CMake/global_config.cmake:73 (include)
       >   CMakeLists.txt:44 (global_set_flags)
       >
       >
       > -- Configuring incomplete, errors occurred!
       > See also "/build/source/build/CMakeFiles/CMakeOutput.log".
       > See also "/build/source/build/CMakeFiles/CMakeError.log".
       For full logs, run 'nix log /nix/store/bvcl57kqdkw78fphqrzz05d9v9xs3sh8-librealsense-2.45.0.drv'.
error: builder for '/nix/store/nav0v3sdgp1bz3p59jp299ym049nj8z8-librealsense-2.45.0.drv' failed with exit code 1;
       last 10 log lines:
       >   CMake will not be able to correctly generate this project.
       > Call Stack (most recent call first):
       >   CMake/cuda_config.cmake:3 (project)
       >   CMake/global_config.cmake:73 (include)
       >   CMakeLists.txt:44 (global_set_flags)
       >
       >
       > -- Configuring incomplete, errors occurred!
       > See also "/build/source/build/CMakeFiles/CMakeOutput.log".
       > See also "/build/source/build/CMakeFiles/CMakeError.log".
       For full logs, run 'nix log /nix/store/nav0v3sdgp1bz3p59jp299ym049nj8z8-librealsense-2.45.0.drv'.
error: builder for '/nix/store/w4y6m0rnhcwmxnmmg8v2f8w4wjvhqv1m-nccl-2.7.8-1-cuda-11.5.drv' failed with exit code 2;
       last 10 log lines:
       > 13 errors detected in the compilation of "reduce_scatter.cu".
       > 13 errors detected in the compilation of "reduce_scatter.cu".
       > make[2]: *** [/build/source/build/obj/collectives/device/Makefile.rules:984: /build/source/build/obj/collectives/device/reduce_scatter_prod_f32.o] Error 1
       > make[2]: *** [/build/source/build/obj/collectives/device/Makefile.rules:1039: /build/source/build/obj/collectives/device/reduce_scatter_max_i8.o] Error 1
       > 13 errors detected in the compilation of "reduce_scatter.cu".
       > make[2]: *** [/build/source/build/obj/collectives/device/Makefile.rules:1019: /build/source/build/obj/collectives/device/reduce_scatter_min_u64.o] Error 1
       > make[2]: Leaving directory '/build/source/src/collectives/device'
       > make[1]: *** [Makefile:50: /build/source/build/obj/collectives/device/colldevice.a] Error 2
       > make[1]: Leaving directory '/build/source/src'
       > make: *** [Makefile:25: src.build] Error 2
       For full logs, run 'nix log /nix/store/w4y6m0rnhcwmxnmmg8v2f8w4wjvhqv1m-nccl-2.7.8-1-cuda-11.5.drv'.
error: 1 dependencies of derivation '/nix/store/7152gi5vijaic7427z295m44427x4m6i-cudatoolkit-11.5.0-unsplit.drv' failed to build
error: builder for '/nix/store/fisjd3p9c7s364ibbd2cmcvvl9j8fyxw-gpu-burn-unstable-2021-04-29.drv' failed with exit code 2;
       last 10 log lines:
       > /nix/store/pvn23vycg674bj6nypjcfyhqbr85rqxa-glibc-2.34-115-dev/include/stdio.h(824): error: attribute "__malloc__" does not take arguments
       >
       > /nix/store/pvn23vycg674bj6nypjcfyhqbr85rqxa-glibc-2.34-115-dev/include/stdlib.h(565): error: attribute "__malloc__" does not take arguments
       >
       > /nix/store/pvn23vycg674bj6nypjcfyhqbr85rqxa-glibc-2.34-115-dev/include/stdlib.h(569): error: attribute "__malloc__" does not take arguments
       >
       > /nix/store/pvn23vycg674bj6nypjcfyhqbr85rqxa-glibc-2.34-115-dev/include/stdlib.h(797): error: attribute "__malloc__" does not take arguments
       >
       > 13 errors detected in the compilation of "compare.cu".
       > make: *** [Makefile:35: compare.ptx] Error 1
       For full logs, run 'nix log /nix/store/fisjd3p9c7s364ibbd2cmcvvl9j8fyxw-gpu-burn-unstable-2021-04-29.drv'.
error: builder for '/nix/store/0z162w2f5vdzbmxk9nwynygcjzbrhh7h-magma-2.5.4.drv' failed with exit code 1;
       last 10 log lines:
       >
       > /nix/store/pvn23vycg674bj6nypjcfyhqbr85rqxa-glibc-2.34-115-dev/include/stdlib.h(797): error: attribute "__malloc__" does not take arguments
       >
       > 13 errors detected in the compilation of "/build/magma-2.5.4/magmablas/hgemm_batched_core.cu".
       > CMake Error at magma_generated_hgemm_batched_core.cu.o.Release.cmake:280 (message):
       >   Error generating file
       >   /build/magma-2.5.4/build/CMakeFiles/magma.dir/magmablas/./magma_generated_hgemm_batched_core.cu.o
       >
       >
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/0z162w2f5vdzbmxk9nwynygcjzbrhh7h-magma-2.5.4.drv'.
error: builder for '/nix/store/bww0hdn31n3lsifbzlk4sclqahji05ia-gromacs-2022.drv' failed with exit code 1;
       last 10 log lines:
       >   CUDA compiler does not seem to be functional.  Set the GMX_NVCC_WORKS CMake
       >   cache variable to bypass this check if you know what you are doing.
       > Call Stack (most recent call first):
       >   cmake/gmxManageCuda.cmake:101 (include)
       >   CMakeLists.txt:603 (include)
       >
       >
       > -- Configuring incomplete, errors occurred!
       > See also "/build/gromacs-2022/build/CMakeFiles/CMakeOutput.log".
       > See also "/build/gromacs-2022/build/CMakeFiles/CMakeError.log".
       For full logs, run 'nix log /nix/store/bww0hdn31n3lsifbzlk4sclqahji05ia-gromacs-2022.drv'.
error: builder for '/nix/store/ni68q7h2y6hw41ill1rpdsfrwcy1gyf2-ethminer-0.19.0.drv' failed with exit code 2;
       last 10 log lines:
       >   Error generating file
       >   /build/source/build/libethash-cuda/CMakeFiles/ethash-cuda.dir//./ethash-cuda_generated_ethash_cuda_miner_kernel.cu.o
       >
       >
       > make[2]: *** [libethash-cuda/CMakeFiles/ethash-cuda.dir/build.make:77: libethash-cuda/CMakeFiles/ethash-cuda.dir/ethash-cuda_generated_ethash_cuda_miner_kernel.cu.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:455: libethash-cuda/CMakeFiles/ethash-cuda.dir/all] Error 2
       > make[1]: *** Waiting for unfinished jobs....
       > [ 60%] Linking CXX static library libpoolprotocols.a
       > [ 60%] Built target poolprotocols
       > make: *** [Makefile:156: all] Error 2
       For full logs, run 'nix log /nix/store/ni68q7h2y6hw41ill1rpdsfrwcy1gyf2-ethminer-0.19.0.drv'.
error: builder for '/nix/store/p82j25ql4zcsb383bvvyr3gmqgna88ph-xpra-4.3.2.drv' failed with exit code 1;
       last 10 log lines:
       > /nix/store/pvn23vycg674bj6nypjcfyhqbr85rqxa-glibc-2.34-115-dev/include/stdio.h(824): error: attribute "__malloc__" does not take arguments
       >
       > /nix/store/pvn23vycg674bj6nypjcfyhqbr85rqxa-glibc-2.34-115-dev/include/stdlib.h(565): error: attribute "__malloc__" does not take arguments
       >
       > /nix/store/pvn23vycg674bj6nypjcfyhqbr85rqxa-glibc-2.34-115-dev/include/stdlib.h(569): error: attribute "__malloc__" does not take arguments
       >
       > /nix/store/pvn23vycg674bj6nypjcfyhqbr85rqxa-glibc-2.34-115-dev/include/stdlib.h(797): error: attribute "__malloc__" does not take arguments
       >
       > 13 errors detected in the compilation of "fs/share/xpra/cuda/BGRX_to_NV12.cu".
       >
       For full logs, run 'nix log /nix/store/p82j25ql4zcsb383bvvyr3gmqgna88ph-xpra-4.3.2.drv'.
error: builder for '/nix/store/kkdfwdpn9chm5yxvigls8kc7psxnwbzz-colmap-3.7.drv' failed with exit code 2;
       last 10 log lines:
       >
       > make[2]: *** [lib/PBA/CMakeFiles/pba.dir/build.make:77: lib/PBA/CMakeFiles/pba.dir/pba_generated_ProgramCU.cu.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:605: lib/PBA/CMakeFiles/pba.dir/all] Error 2
       > [ 40%] Linking C static library libsqlite3.a
       > [ 40%] Built target sqlite3
       > [ 42%] Linking CXX static library libpoisson_recon.a
       > [ 42%] Built target poisson_recon
       > [ 44%] Linking CXX static library libflann.a
       > [ 44%] Built target flann
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/kkdfwdpn9chm5yxvigls8kc7psxnwbzz-colmap-3.7.drv'.
error: 1 dependencies of derivation '/nix/store/8qb0fb8wjpljqnbnankm35dl9rixxihx-python3.10-cupy-10.3.1.drv' failed to build
error: 3 dependencies of derivation '/nix/store/7l6vvk9kjzpcd9gajapzgxalr5qby7rb-python3.10-pytorch-1.11.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/va07sqki7i79xyzwv530dzr64ypdc5al-python3.9-cupy-10.3.1.drv' failed to build
error: 3 dependencies of derivation '/nix/store/gf0xz5mj7221fnzpgc3wyq43w515b8mn-python3.9-pytorch-1.11.0.drv' failed to build
error: builder for '/nix/store/sdff53m1s50gyvy5f90zhg4h45wi5lyc-katago-1.11.0.drv' failed with exit code 1;
       last 10 log lines:
       > CMake Error at /nix/store/28lglq8yh2d19dq3rfsksrzijc5yljrl-cmake-3.22.3/share/cmake-3.22/Modules/CMakeDetermineCompilerABI.cmake:49 (try_compile):
       >   Failed to generate test project build system.
       > Call Stack (most recent call first):
       >   /nix/store/28lglq8yh2d19dq3rfsksrzijc5yljrl-cmake-3.22.3/share/cmake-3.22/Modules/CMakeTestCUDACompiler.cmake:19 (CMAKE_DETERMINE_COMPILER_ABI)
       >   CMakeLists.txt:44 (enable_language)
       >
       >
       > -- Configuring incomplete, errors occurred!
       > See also "/build/source/cpp/build/CMakeFiles/CMakeOutput.log".
       > See also "/build/source/cpp/build/CMakeFiles/CMakeError.log".
       For full logs, run 'nix log /nix/store/sdff53m1s50gyvy5f90zhg4h45wi5lyc-katago-1.11.0.drv'.
error: 15 dependencies of derivation '/nix/store/dfy20i0fswmcf8fqi92wm55isg9rip6v-review-shell.drv' failed to build
```
