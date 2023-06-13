From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: 23.3.2.37 -> 23.3.3.52
Date: Tue, 13 Jun 2023 11:48:47 +0000
Message-ID: <237519.c1589145612@nixpkgs.nixlore.dev>
In-Reply-To: <237519@nixpkgs.nixlore.dev>
References: <237519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237519#issuecomment-1589145612
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here are the logs that I have
```
onNull.cpp.o
clickhouse> [11249/11399] Building CXX object src/TableFunctions/CMakeFiles/clickhouse_table_functions.dir
/TableFunctionNumbers.cpp.o
clickhouse> [11250/11399] Building CXX object src/TableFunctions/CMakeFiles/clickhouse_table_functions.dir
/TableFunctionPostgreSQL.cpp.o
clickhouse> [11251/11399] Building CXX object src/TableFunctions/CMakeFiles/clickhouse_table_functions.dir
/TableFunctionRemote.cpp.o
clickhouse> [11252/11399] Building CXX object src/TableFunctions/CMakeFiles/clickhouse_table_functions.dir
/TableFunctionS3.cpp.o
clickhouse> [11253/11399] Building CXX object src/TableFunctions/CMakeFiles/clickhouse_table_functions.dir
/TableFunctionSQLite.cpp.o
clickhouse> [11254/11399] Linking CXX static library src/Loggers/libloggers.a
clickhouse> [11255/11399] Linking CXX static library src/Daemon/libdaemon.a
clickhouse> [11256/11399] Linking CXX static library src/Bridge/libbridge.a
clickhouse> [11257/11399] Linking CXX static library src/Common/Config/libclickhouse_common_config_no_zook
eeper_log.a
clickhouse> [11258/11399] Building CXX object src/TableFunctions/CMakeFiles/clickhouse_table_functions.dir
/TableFunctionURL.cpp.o
clickhouse> [11259/11399] Building CXX object src/TableFunctions/CMakeFiles/clickhouse_table_functions.dir
/TableFunctionValues.cpp.o
clickhouse> [11260/11399] Building CXX object src/TableFunctions/CMakeFiles/clickhouse_table_functions.dir
/TableFunctionS3Cluster.cpp.o
clickhouse> [11261/11399] Linking CXX static library programs/client/libclickhouse-client-lib.a
clickhouse> [11262/11399] Building CXX object programs/CMakeFiles/clickhouse.dir/main.cpp.o
clickhouse> [11263/11399] Linking CXX static library programs/benchmark/libclickhouse-benchmark-lib.a
clickhouse> [11264/11399] Linking CXX static library programs/extract-from-config/libclickhouse-extract-fr
om-config-lib.a
clickhouse> [11265/11399] Building CXX object src/TableFunctions/CMakeFiles/clickhouse_table_functions.dir
/TableFunctionViewIfPermitted.cpp.o
clickhouse> [11266/11399] Building CXX object src/TableFunctions/CMakeFiles/clickhouse_table_functions.dir
/registerTableFunctions.cpp.o
clickhouse> [11267/11399] Building CXX object src/TableFunctions/CMakeFiles/clickhouse_table_functions.dir
/TableFunctionZeros.cpp.o
clickhouse> [11268/11399] Building CXX object programs/server/CMakeFiles/clickhouse-server-lib.dir/Metrics
Transmitter.cpp.o
clickhouse> [11269/11399] Building CXX object programs/compressor/CMakeFiles/clickhouse-compressor-lib.dir
/Compressor.cpp.o
clickhouse> [11270/11399] Linking CXX static library programs/compressor/libclickhouse-compressor-lib.a
clickhouse> [11271/11399] Building CXX object src/TableFunctions/CMakeFiles/clickhouse_table_functions.dir
/Hive/TableFunctionHive.cpp.o
clickhouse> [11272/11399] Linking CXX static library src/TableFunctions/libclickhouse_table_functions.a
clickhouse> [11273/11399] Building CXX object programs/copier/CMakeFiles/clickhouse-copier-lib.dir/Cluster
CopierApp.cpp.o
clickhouse> [11274/11399] Building CXX object programs/local/CMakeFiles/clickhouse-local-lib.dir/LocalServ
er.cpp.o
clickhouse> [11275/11399] Building CXX object programs/copier/CMakeFiles/clickhouse-copier-lib.dir/StatusA
ccumulator.cpp.o
clickhouse> [11276/11399] Building CXX object programs/copier/CMakeFiles/clickhouse-copier-lib.dir/ShardPa
rtition.cpp.o
clickhouse> [11277/11399] Building CXX object programs/copier/CMakeFiles/clickhouse-copier-lib.dir/Interna
ls.cpp.o
clickhouse> [11278/11399] Building CXX object programs/copier/CMakeFiles/clickhouse-copier-lib.dir/ShardPa
rtitionPiece.cpp.o
clickhouse> [11279/11399] Building CXX object programs/copier/CMakeFiles/clickhouse-copier-lib.dir/Cluster
Copier.cpp.o
clickhouse> [11280/11399] Building CXX object programs/copier/CMakeFiles/clickhouse-copier-lib.dir/TaskSha
rd.cpp.o
clickhouse> [11281/11399] Building CXX object programs/format/CMakeFiles/clickhouse-format-lib.dir/Format.
cpp.o
clickhouse> [11282/11399] Linking CXX static library programs/format/libclickhouse-format-lib.a
clickhouse> [11283/11399] Building CXX object programs/su/CMakeFiles/clickhouse-su-lib.dir/clickhouse-su.c
pp.o
clickhouse> [11284/11399] Building CXX object programs/copier/CMakeFiles/clickhouse-copier-lib.dir/TaskClu
ster.cpp.o
clickhouse> [11285/11399] Building CXX object programs/copier/CMakeFiles/clickhouse-copier-lib.dir/TaskTab
le.cpp.o
clickhouse> [11286/11399] Linking CXX static library programs/copier/libclickhouse-copier-lib.a
clickhouse> [11287/11399] Building CXX object programs/server/CMakeFiles/clickhouse-server-lib.dir/Server.
cpp.o
clickhouse> [11288/11399] Linking CXX static library programs/server/libclickhouse-server-lib.a
clickhouse> [11289/11399] Linking CXX static library programs/local/libclickhouse-local-lib.a
clickhouse> [11290/11399] Building CXX object programs/git-import/CMakeFiles/clickhouse-git-import-lib.dir
/git-import.cpp.o
clickhouse> [11291/11399] Linking CXX static library programs/git-import/libclickhouse-git-import-lib.a
clickhouse> [11292/11399] Building CXX object programs/obfuscator/CMakeFiles/clickhouse-obfuscator-lib.dir
/Obfuscator.cpp.o
clickhouse> [11293/11399] Linking CXX static library programs/obfuscator/libclickhouse-obfuscator-lib.a
clickhouse> [11294/11399] Building CXX object programs/install/CMakeFiles/clickhouse-install-lib.dir/Insta
ll.cpp.o
clickhouse> [11295/11399] Linking CXX static library programs/install/libclickhouse-install-lib.a
clickhouse> [11296/11399] Building CXX object programs/su/CMakeFiles/clickhouse-su-lib.dir/su.cpp.o
clickhouse> [11297/11399] Linking CXX static library programs/su/libclickhouse-su-lib.a
clickhouse> [11298/11399] Building CXX object programs/static-files-disk-uploader/CMakeFiles/clickhouse-st
atic-files-disk-uploader-lib.dir/static-files-disk-uploader.cpp.o
clickhouse> [11299/11399] Linking CXX static library programs/static-files-disk-uploader/libclickhouse-sta
tic-files-disk-uploader-lib.a
clickhouse> [11300/11399] Building CXX object programs/disks/CMakeFiles/clickhouse-disks-lib.dir/ICommand.
cpp.o
clickhouse> [11301/11399] Building CXX object programs/disks/CMakeFiles/clickhouse-disks-lib.dir/DisksApp.
cpp.o
clickhouse> [11302/11399] Building CXX object programs/disks/CMakeFiles/clickhouse-disks-lib.dir/CommandCo
py.cpp.o
clickhouse> FAILED: programs/disks/CMakeFiles/clickhouse-disks-lib.dir/CommandCopy.cpp.o
clickhouse> /nix/store/xkj1aa2f8gmqs1q3vqxcnl89n1iqwakv-clang-wrapper-15.0.7/bin/clang++ --target=x86_64-l
inux-gnu --sysroot=/build/source/cmake/linux/../../contrib/sysroot/linux-x86_64/x86_64-linux-gnu/libc -DAN
clickhouse> PLEASE submit a bug report to https://github.com/llvm/llvm-project/issues/ and include the cra
clickhouse> Stack dump:
clickhouse> 0.  Program arguments: /nix/store/2k4nz07k0xpg67knm6avgm9dsbalksd7-clang-15.0.7/bin/clang++ @/
clickhouse> 1.  <eof> parser at end of file
clickhouse> Stack dump without symbol names (ensure you have llvm-symbolizer in your PATH or set the envir
clickhouse> /nix/store/hvi95rrzrnqqhwvfn5b10l5c3f2lhr0h-llvm-15.0.7-lib/lib/libLLVM-15.so(+0x1016ef4)[0x7f
clickhouse> /nix/store/hvi95rrzrnqqhwvfn5b10l5c3f2lhr0h-llvm-15.0.7-lib/lib/libLLVM-15.so(_ZN4llvm3sys15Cl
clickhouse> /nix/store/hvi95rrzrnqqhwvfn5b10l5c3f2lhr0h-llvm-15.0.7-lib/lib/libLLVM-15.so(+0xef3cf8)[0x7ff
clickhouse> /nix/store/flf14c3ibr83jsa070j25hg5gjapydhl-glibc-2.37-8/lib/libc.so.6(+0x38d30)[0x7fffec0e3d3
clickhouse> /nix/store/sn777disp1z3wqazhn2bligz2a6gxbqf-clang-15.0.7-lib/lib/libclang-cpp.so.15(+0xd507e3)
clickhouse> /nix/store/sn777disp1z3wqazhn2bligz2a6gxbqf-clang-15.0.7-lib/lib/libclang-cpp.so.15(_ZN5clang1
clickhouse> /nix/store/sn777disp1z3wqazhn2bligz2a6gxbqf-clang-15.0.7-lib/lib/libclang-cpp.so.15(_ZN5clang1
clickhouse> /nix/store/sn777disp1z3wqazhn2bligz2a6gxbqf-clang-15.0.7-lib/lib/libclang-cpp.so.15(_ZN5clang1
clickhouse> /nix/store/sn777disp1z3wqazhn2bligz2a6gxbqf-clang-15.0.7-lib/lib/libclang-cpp.so.15(+0x1f453d5
clickhouse> /nix/store/sn777disp1z3wqazhn2bligz2a6gxbqf-clang-15.0.7-lib/lib/libclang-cpp.so.15(_ZN5clang8
clickhouse> /nix/store/sn777disp1z3wqazhn2bligz2a6gxbqf-clang-15.0.7-lib/lib/libclang-cpp.so.15(_ZN5clang1
clickhouse> /nix/store/sn777disp1z3wqazhn2bligz2a6gxbqf-clang-15.0.7-lib/lib/libclang-cpp.so.15(_ZN5clang1
clickhouse> /nix/store/sn777disp1z3wqazhn2bligz2a6gxbqf-clang-15.0.7-lib/lib/libclang-cpp.so.15(_ZN5clang2
clickhouse> /nix/store/2k4nz07k0xpg67knm6avgm9dsbalksd7-clang-15.0.7/bin/clang++(_Z8cc1_mainN4llvm8ArrayRe
clickhouse> /nix/store/2k4nz07k0xpg67knm6avgm9dsbalksd7-clang-15.0.7/bin/clang++[0x40fe0f]
clickhouse> /nix/store/sn777disp1z3wqazhn2bligz2a6gxbqf-clang-15.0.7-lib/lib/libclang-cpp.so.15(+0x2415335
clickhouse> /nix/store/hvi95rrzrnqqhwvfn5b10l5c3f2lhr0h-llvm-15.0.7-lib/lib/libLLVM-15.so(_ZN4llvm20CrashR
clickhouse> /nix/store/sn777disp1z3wqazhn2bligz2a6gxbqf-clang-15.0.7-lib/lib/libclang-cpp.so.15(+0x24156dc
clickhouse> /nix/store/sn777disp1z3wqazhn2bligz2a6gxbqf-clang-15.0.7-lib/lib/libclang-cpp.so.15(_ZNK5clang
clickhouse> /nix/store/sn777disp1z3wqazhn2bligz2a6gxbqf-clang-15.0.7-lib/lib/libclang-cpp.so.15(_ZNK5clang
clickhouse> /nix/store/sn777disp1z3wqazhn2bligz2a6gxbqf-clang-15.0.7-lib/lib/libclang-cpp.so.15(_ZN5clang6
clickhouse> /nix/store/2k4nz07k0xpg67knm6avgm9dsbalksd7-clang-15.0.7/bin/clang++(_Z10clang_mainiPPc+0x2654
clickhouse> /nix/store/flf14c3ibr83jsa070j25hg5gjapydhl-glibc-2.37-8/lib/libc.so.6(+0x23ace)[0x7fffec0ceac
clickhouse> /nix/store/flf14c3ibr83jsa070j25hg5gjapydhl-glibc-2.37-8/lib/libc.so.6(__libc_start_main+0x89)
clickhouse> /nix/store/2k4nz07k0xpg67knm6avgm9dsbalksd7-clang-15.0.7/bin/clang++(_start+0x25)[0x40f505]
clickhouse> clang-15: error: clang frontend command failed with exit code 139 (use -v to see invocation)
clickhouse> clang version 15.0.7
clickhouse> Target: x86_64-unknown-linux-gnu
clickhouse> Thread model: posix
clickhouse> InstalledDir: /nix/store/2k4nz07k0xpg67knm6avgm9dsbalksd7-clang-15.0.7/bin
clickhouse> clang-15: note: diagnostic msg:
clickhouse> ********************
clickhouse>
clickhouse> PLEASE ATTACH THE FOLLOWING FILES TO THE BUG REPORT:
clickhouse> Preprocessed source(s) and associated run script(s) are located at:
clickhouse> clang-15: note: diagnostic msg: /build/CommandCopy-426bf9.cpp
clickhouse> clang-15: note: diagnostic msg: /build/CommandCopy-426bf9.sh
clickhouse> clang-15: note: diagnostic msg:
clickhouse>
clickhouse> *******************
```
