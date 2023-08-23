From: "eval-exec" <eval-exec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [23.05] qt6: 6.5.1 -> 6.5.2
Date: Wed, 23 Aug 2023 01:51:56 +0000
Message-ID: <246756.c1689143642@nixpkgs.nixlore.dev>
In-Reply-To: <246756@nixpkgs.nixlore.dev>
References: <246756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246756#issuecomment-1689143642
X-GitHub-Login: eval-exec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @rnhmjoj , I failed to build `qtgrpc 6.5.2`, do you have any suggestions?
```bash
@nix { "action": "setPhase", "phase": "qtPreHook" }
qtPreHook
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/qf242hz9q7z07kvl92l6vcrvs4y0lmy4-qtgrpc-everywhere-src-6.5.2.tar.xz
source root is qtgrpc-everywhere-src-6.5.2
setting SOURCE_DATE_EPOCH to timestamp 1688780772 of file qtgrpc-everywhere-src-6.5.2/.QT-ENTERPRISE-LICENSE-AGREEMENT
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
fixing cmake files...
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/s7p5nqzyv238ny1ba7m1fk83r2b65cqp-qtgrpc-6.5.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/s7p5nqzyv238ny1ba7m1fk83r2b65cqp-qtgrpc-6.5.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/s7p5nqzyv238ny1ba7m1fk83r2b65cqp-qtgrpc-6.5.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/s7p5nqzyv238ny1ba7m1fk83r2b65cqp-qtgrpc-6.5.2/share/doc/QtGrpc -DCMAKE_INSTALL_INFODIR=/nix/store/s7p5nqzyv238ny1ba7m1fk83r2b65cqp-qtgrpc-6.5.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/s7p5nqzyv238ny1ba7m1fk83r2b65cqp-qtgrpc-6.5.2/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/79q70482qi8968805pavqf21svapfhaz-qtgrpc-6.5.2-dev/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/79q70482qi8968805pavqf21svapfhaz-qtgrpc-6.5.2-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/s7p5nqzyv238ny1ba7m1fk83r2b65cqp-qtgrpc-6.5.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/s7p5nqzyv238ny1ba7m1fk83r2b65cqp-qtgrpc-6.5.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/s7p5nqzyv238ny1ba7m1fk83r2b65cqp-qtgrpc-6.5.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/n847wr4vj9f3nszbgnqz9n8w3vnnfmcd-gcc-wrapper-12.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/n847wr4vj9f3nszbgnqz9n8w3vnnfmcd-gcc-wrapper-12.3.0/bin/ranlib -DCMAKE_AR=/nix/store/n847wr4vj9f3nszbgnqz9n8w3vnnfmcd-gcc-wrapper-12.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/s7p5nqzyv238ny1ba7m1fk83r2b65cqp-qtgrpc-6.5.2  
-- The CXX compiler identification is GNU 12.3.0
-- The C compiler identification is GNU 12.3.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/n847wr4vj9f3nszbgnqz9n8w3vnnfmcd-gcc-wrapper-12.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/n847wr4vj9f3nszbgnqz9n8w3vnnfmcd-gcc-wrapper-12.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE  
-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE  
-- Found OpenGL: /nix/store/4psnynr2gp8piqsmpdpas58v5vf7r2dr-libGL-1.6.0/lib/libOpenGL.so   
-- Found WrapOpenGL: TRUE  
-- Found XKB: /nix/store/48ik6fm41v4sy5hxc6sisdbbqh8f321k-libxkbcommon-1.5.0/lib/libxkbcommon.so (Required is at least version "0.5.0") 
-- Found WrapVulkanHeaders: /nix/store/gf9wnl5dkdaz8hv51f8h505cs3pm9gws-vulkan-headers-1.3.254/include  
[0m
-- Configuration summary shown below. It has also been written to /build/qtgrpc-everywhere-src-6.5.2/build/config.summary[0m
[0m-- Configure with --log-level=STATUS or higher to increase CMake's message verbosity. The log level does not persist across reconfigurations.[0m
 
-- Configure summary:

Qt Protobuf tools:
  Qt Protobuf generator .................. yes
Qt GRPC:
  gRPC support ........................... yes
  Native gRPC support .................... yes
Qt GRPC tools:
  Qt GRPC generator ...................... yes
 
[0m[0m
-- Configuring done (9.3s)
-- Generating done (0.1s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025

[0m
-- Build files have been written to: /build/qtgrpc-everywhere-src-6.5.2/build
cmake: enabled parallel building
cmake: enabled parallel installing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j12
[1/63] Generating ../../mkspecs/modules/qt_lib_protobuf_private.pri
[2/63] Running syncqt.cpp for module: QtProtobuf
[3/63] Running syncqt.cpp for module: QtGrpc
[4/63] Generating ../../mkspecs/modules/qt_lib_grpc_private.pri
[5/63] Generating version linker script for target Protobuf
[6/63] Generating version linker script for target Grpc
[7/63] Automatic MOC for target Protobuf
[8/63] Generating prl file for target Protobuf
[9/63] Generating pc file for target Qt6::Protobuf
[10/63] Running AUTOMOC file extraction for target Protobuf
[11/63] Building CXX object src/tools/qtprotoccommon/CMakeFiles/QtProtocCommon.dir/options.cpp.o
[12/63] Building CXX object src/tools/qtprotoccommon/CMakeFiles/QtProtocCommon.dir/generatorbase.cpp.o
FAILED: src/tools/qtprotoccommon/CMakeFiles/QtProtocCommon.dir/generatorbase.cpp.o 
/nix/store/n847wr4vj9f3nszbgnqz9n8w3vnnfmcd-gcc-wrapper-12.3.0/bin/g++ -DPROTOBUF_USE_DLLS -I/build/qtgrpc-everywhere-src-6.5.2/src/tools/qtprotoccommon -DNDEBUG -O2 -std=gnu++17 -fPIC -Wall -Wextra -MD -MT src/tools/qtprotoccommon/CMakeFiles/QtProtocCommon.dir/generatorbase.cpp.o -MF src/tools/qtprotoccommon/CMakeFiles/QtProtocCommon.dir/generatorbase.cpp.o.d -o src/tools/qtprotoccommon/CMakeFiles/QtProtocCommon.dir/generatorbase.cpp.o -c /build/qtgrpc-everywhere-src-6.5.2/src/tools/qtprotoccommon/generatorbase.cpp
/build/qtgrpc-everywhere-src-6.5.2/src/tools/qtprotoccommon/generatorbase.cpp:8:10: fatal error: google/protobuf/stubs/logging.h: No such file or directory
    8 | #include <google/protobuf/stubs/logging.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
[13/63] Running moc --collect-json for target Protobuf
[14/63] Building CXX object src/tools/qtprotobufgen/CMakeFiles/qtprotobufgen.dir/qprotobufgenerator.cpp.o
FAILED: src/tools/qtprotobufgen/CMakeFiles/qtprotobufgen.dir/qprotobufgenerator.cpp.o 
/nix/store/n847wr4vj9f3nszbgnqz9n8w3vnnfmcd-gcc-wrapper-12.3.0/bin/g++ -DPROTOBUF_USE_DLLS -DQT_DISABLE_DEPRECATED_UP_TO=0x050000 -DQT_EXPLICIT_QFILE_CONSTRUCTION_FROM_PATH -DQT_LEAN_HEADERS=1 -DQT_NO_AS_CONST=1 -DQT_NO_DEBUG -DQT_NO_EXCEPTIONS -DQT_NO_JAVA_STYLE_ITERATORS -DQT_NO_NARROWING_CONVERSIONS_IN_CONNECT -DQT_USE_QSTRINGBUILDER -DQT_WARN_DEPRECATED_UP_TO=0x070000 -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -I/build/qtgrpc-everywhere-src-6.5.2/src/tools/qtprotobufgen -I/build/qtgrpc-everywhere-src-6.5.2/build/src/tools/qtprotobufgen -I/build/qtgrpc-everywhere-src-6.5.2/src/tools/qtprotoccommon -isystem /nix/store/vdj63pdmwss2vvxliris26wnmr8ydyhi-qtbase-6.5.2/mkspecs/linux-g++ -DNDEBUG -O2 -std=c++17 -fvisibility=hidden -fvisibility-inlines-hidden -Wall -Wextra -fno-exceptions -Wsuggest-override -MD -MT src/tools/qtprotobufgen/CMakeFiles/qtprotobufgen.dir/qprotobufgenerator.cpp.o -MF src/tools/qtprotobufgen/CMakeFiles/qtprotobufgen.dir/qprotobufgenerator.cpp.o.d -o src/tools/qtprotobufgen/CMakeFiles/qtprotobufgen.dir/qprotobufgenerator.cpp.o -c /build/qtgrpc-everywhere-src-6.5.2/src/tools/qtprotobufgen/qprotobufgenerator.cpp
/build/qtgrpc-everywhere-src-6.5.2/src/tools/qtprotobufgen/qprotobufgenerator.cpp:20:10: fatal error: google/protobuf/stubs/logging.h: No such file or directory
   20 | #include <google/protobuf/stubs/logging.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
[15/63] Building CXX object src/tools/qtprotobufgen/CMakeFiles/qtprotobufgen.dir/main.cpp.o
[16/63] Building CXX object src/tools/qtprotoccommon/CMakeFiles/QtProtocCommon.dir/utils.cpp.o
[17/63] Building CXX object src/tools/qtprotoccommon/CMakeFiles/QtProtocCommon.dir/commontemplates.cpp.o
[18/63] Building CXX object src/tools/qtprotoccommon/CMakeFiles/QtProtocCommon.dir/baseprinter.cpp.o
[19/63] Building CXX object src/tools/qtprotobufgen/CMakeFiles/qtprotobufgen.dir/enumdefinitionprinter.cpp.o
[20/63] Building CXX object src/tools/qtprotobufgen/CMakeFiles/qtprotobufgen.dir/enumdeclarationprinter.cpp.o
[21/63] Building CXX object src/tools/qtprotobufgen/CMakeFiles/qtprotobufgen.dir/messagedefinitionprinter.cpp.o
[22/63] Building CXX object src/tools/qtprotoccommon/CMakeFiles/QtProtocCommon.dir/generatorcommon.cpp.o
[23/63] Building CXX object src/tools/qtprotobufgen/CMakeFiles/qtprotobufgen.dir/messagedeclarationprinter.cpp.o
ninja: build stopped: subcommand failed.
```
