From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] grpc: override abseil to use same std=c++14 version
Date: Fri, 08 Apr 2022 16:18:55 +0000
Message-ID: <167129.c1093057242@nixpkgs.nixlore.dev>
In-Reply-To: <167129@nixpkgs.nixlore.dev>
References: <167129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167129#issuecomment-1093057242
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ofborg build pkgsLLVM.grpc

```
CMake Warning at cmake/modules/Findc-ares.cmake:18 (find_package):
  Could not find a configuration file for package "c-ares" that is compatible
  with requested version "1.13.0".

  The following configuration files were considered but not accepted:

    /nix/store/nh777bwrcaz6z8rkzcs40xp80kdwsc67-c-ares-config.cmake/c-ares-config.cmake, version: unknown

Call Stack (most recent call first):
  cmake/cares.cmake:42 (find_package)
  CMakeLists.txt:312 (include)


-- Found c-ares: /nix/store/v5nz29zycv7iw9b85nqh1dqxa8hghbx6-c-ares-x86_64-unknown-linux-gnu-1.18.1/include (found suitable version "1.18.1", minimum required is "1.13.0") 
-- Found Protobuf: /nix/store/0dz9js7a5w0jpg4cwnycdlnl4rm3w5jx-protobuf-x86_64-unknown-linux-gnu-3.19.3/lib/libprotobuf.so (found version "3.19.3") 
-- Found PkgConfig: /nix/store/j44iq4s539mfs03ba6mghr9kgpa9h8za-x86_64-unknown-linux-gnu-pkg-config-wrapper-0.29.2/bin/x86_64-unknown-linux-gnu-pkg-config (found version "0.29.2") 
-- Found RE2 via pkg-config.
-- Found OpenSSL: /nix/store/d2mvw2fzpcql6fabj4qiyan30qy1yhwz-openssl-x86_64-unknown-linux-gnu-1.1.1n/lib/libcrypto.so (found version "1.1.1n")  
CMake Error at /nix/store/c5jhgwlnq0782aqxb7brkpxpb56h5bgh-cmake-3.22.3/share/cmake-3.22/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
  Could NOT find ZLIB (missing: ZLIB_LIBRARY) (found version "1.2.12")
Call Stack (most recent call first):
  /nix/store/c5jhgwlnq0782aqxb7brkpxpb56h5bgh-cmake-3.22.3/share/cmake-3.22/Modules/FindPackageHandleStandardArgs.cmake:594 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/c5jhgwlnq0782aqxb7brkpxpb56h5bgh-cmake-3.22.3/share/cmake-3.22/Modules/FindZLIB.cmake:120 (FIND_PACKAGE_HANDLE_STANDARD_ARGS)
  cmake/zlib.cmake:52 (find_package)
  CMakeLists.txt:318 (include)


-- Configuring incomplete, errors occurred!
See also "/build/source/build/CMakeFiles/CMakeOutput.log".
builder for '/nix/store/3rylbb0vg1ypmjhwk59glvmiamll49q7-grpc-x86_64-unknown-linux-gnu-1.44.0.drv' failed with exit code 1
```
