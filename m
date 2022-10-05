From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsrt: init at 20210918
Date: Wed, 05 Oct 2022 10:23:38 +0000
Message-ID: <194571.c1268242994@nixpkgs.nixlore.dev>
In-Reply-To: <194571@nixpkgs.nixlore.dev>
References: <194571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194571#issuecomment-1268242994
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  /nix/store/iyygljx5wid0d4m7sjlvl8w753bc2bik-libsrt-20210918.drv
building '/nix/store/iyygljx5wid0d4m7sjlvl8w753bc2bik-libsrt-20210918.drv'...
unpacking sources
unpacking source archive /nix/store/x8d4xyhairxm7dn94libz6cmyrkw84rc-source
source root is source
patching sources
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/dy8mnssy6wvs683sxqv622cny753kw6p-libsrt-20210918/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/dy8mnssy6wvs683sxqv622cny753kw6p-libsrt-20210918/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/dy8mnssy6wvs683sxqv622cny753kw6p-libsrt-20210918/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/dy8mnssy6wvs683sxqv622cny753kw6p-libsrt-20210918/share/doc/libsrt -DCMAKE_INSTALL_INFODIR=/nix/store/dy8mnssy6wvs683sxqv622cny753kw6p-libsrt-20210918/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/dy8mnssy6wvs683sxqv622cny753kw6p-libsrt-20210918/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/dy8mnssy6wvs683sxqv622cny753kw6p-libsrt-20210918/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/dy8mnssy6wvs683sxqv622cny753kw6p-libsrt-20210918/include -DCMAKE_INSTALL_SBINDIR=/nix/store/dy8mnssy6wvs683sxqv622cny753kw6p-libsrt-20210918/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/dy8mnssy6wvs683sxqv622cny753kw6p-libsrt-20210918/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/dy8mnssy6wvs683sxqv622cny753kw6p-libsrt-20210918/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/j061mvdxw70xz20r2r0lr5lk0rcsjf9i-gcc-wrapper-11.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/j061mvdxw70xz20r2r0lr5lk0rcsjf9i-gcc-wrapper-11.3.0/bin/ranlib -DCMAKE_AR=/nix/store/j061mvdxw70xz20r2r0lr5lk0rcsjf9i-gcc-wrapper-11.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/dy8mnssy6wvs683sxqv622cny753kw6p-libsrt-20210918
CMake Warning:
  Ignoring extra path from command line:

   ".."


CMake Error: The source directory "/build/source" does not appear to contain CMakeLists.txt.
Specify --help for usage, or press the help button on the CMake GUI.
```

Currently not building, due to cmake error like #194518 with cmake (trying to get help in matrix/discourse)
