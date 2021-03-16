From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdlib-purple: init at 0.7.6
Date: Tue, 16 Mar 2021 23:44:59 +0000
Message-ID: <108181.r613812639@nixpkgs.nixlore.dev>
In-Reply-To: <108181@nixpkgs.nixlore.dev>
References: <108181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108181#pullrequestreview-613812639
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Here's the build error I see

```
trace: Warning: `stdenv.lib` is deprecated and will be removed in the next release. Please use `lib` instead. For more information see https://github.com/NixOS/nixpkgs/issues/108938
these 2 derivations will be built:
  /nix/store/k8d9sayfvp19pwh9jdn07ldmsryxf90j-tdlib-purple-0.7.6.drv
  /nix/store/ggqk1rgkp045zr1j7bqd4hqa0a14cv9h-review-shell.drv
building '/nix/store/k8d9sayfvp19pwh9jdn07ldmsryxf90j-tdlib-purple-0.7.6.drv'...
unpacking sources
unpacking sources
unpacking source archive /nix/store/licql3fw5p4yjf8zagq8wd9p9x886vxc-source
unpacking source archive /nix/store/licql3fw5p4yjf8zagq8wd9p9x886vxc-source
source root is source
source root is source
patching sources
patching sources
configuring
configuring
fixing cmake files...
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/smi6cixvrgj5z0ycip3nbapxwda7dnd6-tdlib-purple-0.7.6/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/smi6cixvrgj5z0ycip3nbapxwda7dnd6-tdlib-purple-0.7.6/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/smi6cixvrgj5z0ycip3nbapxwda7dnd6-tdlib-purple-0.7.6/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/smi6cixvrgj5z0ycip3nbapxwda7dnd6-tdlib-purple-0.7.6/share/doc/tdlib-purple -DCMAKE_INSTALL_INFODIR=/nix/store/smi6cixvrgj5z0ycip3nbapxwda7dnd6-tdlib-purple-0.7.6/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/smi6cixvrgj5z0ycip3nbapxwda7dnd6-tdlib-purple-0.7.6/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/smi6cixvrgj5z0ycip3nbapxwda7dnd6-tdlib-purple-0.7.6/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/smi6cixvrgj5z0ycip3nbapxwda7dnd6-tdlib-purple-0.7.6/include -DCMAKE_INSTALL_SBINDIR=/nix/store/smi6cixvrgj5z0ycip3nbapxwda7dnd6-tdlib-purple-0.7.6/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/smi6cixvrgj5z0ycip3nbapxwda7dnd6-tdlib-purple-0.7.6/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/smi6cixvrgj5z0ycip3nbapxwda7dnd6-tdlib-purple-0.7.6/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_OSX_ARCHITECTURES=x86_64 -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/cp1sa3xxvl71cypiinw2c62i5s33chlr-binutils-2.35.1/bin/strip -DCMAKE_RANLIB=/nix/store/cp1sa3xxvl71cypiinw2c62i5s33chlr-binutils-2.35.1/bin/ranlib -DCMAKE_AR=/nix/store/cp1sa3xxvl71cypiinw2c62i5s33chlr-binutils-2.35.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/smi6cixvrgj5z0ycip3nbapxwda7dnd6-tdlib-purple-0.7.6 -Dtgvoip_INCLUDE_DIRS=/nix/store/m1q8qsrpk5cpvzgjfikkdv7fgz7662lq-libtgvoip-unstable-2020-03-02-dev/include/tgvoip
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/smi6cixvrgj5z0ycip3nbapxwda7dnd6-tdlib-purple-0.7.6/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/smi6cixvrgj5z0ycip3nbapxwda7dnd6-tdlib-purple-0.7.6/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/smi6cixvrgj5z0ycip3nbapxwda7dnd6-tdlib-purple-0.7.6/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/smi6cixvrgj5z0ycip3nbapxwda7dnd6-tdlib-purple-0.7.6/share/doc/tdlib-purple -DCMAKE_INSTALL_INFODIR=/nix/store/smi6cixvrgj5z0ycip3nbapxwda7dnd6-tdlib-purple-0.7.6/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/smi6cixvrgj5z0ycip3nbapxwda7dnd6-tdlib-purple-0.7.6/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/smi6cixvrgj5z0ycip3nbapxwda7dnd6-tdlib-purple-0.7.6/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/smi6cixvrgj5z0ycip3nbapxwda7dnd6-tdlib-purple-0.7.6/include -DCMAKE_INSTALL_SBINDIR=/nix/store/smi6cixvrgj5z0ycip3nbapxwda7dnd6-tdlib-purple-0.7.6/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/smi6cixvrgj5z0ycip3nbapxwda7dnd6-tdlib-purple-0.7.6/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/smi6cixvrgj5z0ycip3nbapxwda7dnd6-tdlib-purple-0.7.6/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_OSX_ARCHITECTURES=x86_64 -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/cp1sa3xxvl71cypiinw2c62i5s33chlr-binutils-2.35.1/bin/strip -DCMAKE_RANLIB=/nix/store/cp1sa3xxvl71cypiinw2c62i5s33chlr-binutils-2.35.1/bin/ranlib -DCMAKE_AR=/nix/store/cp1sa3xxvl71cypiinw2c62i5s33chlr-binutils-2.35.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/smi6cixvrgj5z0ycip3nbapxwda7dnd6-tdlib-purple-0.7.6 -Dtgvoip_INCLUDE_DIRS=/nix/store/m1q8qsrpk5cpvzgjfikkdv7fgz7662lq-libtgvoip-unstable-2020-03-02-dev/include/tgvoip 
-- The CXX compiler identification is GNU 10.2.0
-- The CXX compiler identification is GNU 10.2.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/ca37d3qrydh0wpw40kswsx30j8dyzxh2-gcc-wrapper-10.2.0/bin/g++ - skipped
-- Check for working CXX compiler: /nix/store/ca37d3qrydh0wpw40kswsx30j8dyzxh2-gcc-wrapper-10.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Detecting CXX compile features - done
CMake Error at CMakeLists.txt:10 (message):
CMake Error at CMakeLists.txt:10 (message):
  tdlib version 1.6.5 or older is required
  tdlib version 1.6.5 or older is required




-- Configuring incomplete, errors occurred!
-- Configuring incomplete, errors occurred!
See also "/build/source/build/CMakeFiles/CMakeOutput.log".
See also "/build/source/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/k8d9sayfvp19pwh9jdn07ldmsryxf90j-tdlib-purple-0.7.6.drv' failed with exit code 1
cannot build derivation '/nix/store/ggqk1rgkp045zr1j7bqd4hqa0a14cv9h-review-shell.drv': 1 dependencies couldn't be built
```
