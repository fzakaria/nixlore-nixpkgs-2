From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audacity: 3.0.2 -> 3.1.3
Date: Sun, 26 Dec 2021 23:06:06 +0000
Message-ID: <152273.c1001252918@nixpkgs.nixlore.dev>
In-Reply-To: <152273@nixpkgs.nixlore.dev>
References: <152273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152273#issuecomment-1001252918
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building '/nix/store/sf0y477p8j5985i5fafif24k9k0hj9ms-audacity-3.1.3.drv'...
unpacking sources
unpacking source archive /nix/store/ppc8m3hwj2nlk781kbgl1mlj42y0sbha-source
source root is source
patching sources
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/bksgla47kc0sg9ays01pl3vawah89zb2-audacity-3.1.3/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/bksgla47kc0sg9ays01pl3vawah89zb2-audacity-3.1.3/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/bksgla47kc0sg9ays01pl3vawah89zb2-audacity-3.1.3/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/bksgla47kc0sg9ays01pl3vawah89zb2-audacity-3.1.3/share/doc/Audacity -DCMAKE_INSTALL_INFODIR=/nix/store/bksgla47kc0sg9ays01pl3vawah89zb2-audacity-3.1.3/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/bksgla47kc0sg9ays01pl3vawah89zb2-audacity-3.1.3/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/bksgla47kc0sg9ays01pl3vawah89zb2-audacity-3.1.3/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/bksgla47kc0sg9ays01pl3vawah89zb2-audacity-3.1.3/include -DCMAKE_INSTALL_SBINDIR=/nix/store/bksgla47kc0sg9ays01pl3vawah89zb2-audacity-3.1.3/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/bksgla47kc0sg9ays01pl3vawah89zb2-audacity-3.1.3/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/bksgla47kc0sg9ays01pl3vawah89zb2-audacity-3.1.3/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/7wn7xx8faqirzkvh5iwj26b024jzg09p-gcc-wrapper-10.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/8d30avp4xj1w8krq7zax1mlxgs28663y-binutils-2.35.2/bin/ranlib -DCMAKE_AR=/nix/store/8d30avp4xj1w8krq7zax1mlxgs28663y-binutils-2.35.2/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/bksgla47kc0sg9ays01pl3vawah89zb2-audacity-3.1.3 -Daudacity_use_ffmpeg=loaded -DDISABLE_DYNAMIC_LOADING_FFMPEG=ON -Daudacity_conan_enabled=Off
-- The C compiler identification is GNU 10.3.0
-- The CXX compiler identification is GNU 10.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/7wn7xx8faqirzkvh5iwj26b024jzg09p-gcc-wrapper-10.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/7wn7xx8faqirzkvh5iwj26b024jzg09p-gcc-wrapper-10.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- The ASM_NASM compiler identification is unknown
-- Didn't find assembler
-- Build Info:
--   Host System: Linux-5.10.81
--   Host System Name: Linux
--   Host System Processor: x86_64
--   Host System Version: 5.10.81
--   Host System Architecture: 64-bit
--
--   Compiler: /nix/store/7wn7xx8faqirzkvh5iwj26b024jzg09p-gcc-wrapper-10.3.0/bin/g++
--   Compiler Version: 10.3.0
--   Compiler Standard: 17
--   Compiler Standard Required: ON
--   Compiler Extensions:
--
--   Current Commit: unknown
--
-- Looking for pow in m
-- Looking for pow in m - found
-- Looking for __atomic_fetch_add_4 in atomic
-- Looking for __atomic_fetch_add_4 in atomic - found
-- Performing Test HAVE_MMX
-- Performing Test HAVE_MMX - Success
-- Performing Test HAVE_SSE
-- Performing Test HAVE_SSE - Success
-- Performing Test HAVE_SSE2
-- Performing Test HAVE_SSE2 - Success
-- Looking for 4 include files float.h, ..., string.h
-- Looking for 4 include files float.h, ..., string.h - found
-- Looking for assert.h
-- Looking for assert.h - found
-- Looking for errno.h
-- Looking for errno.h - found
-- Looking for fcntl.h
-- Looking for fcntl.h - found
-- Looking for fenv.h
-- Looking for fenv.h - found
-- Looking for inttypes.h
-- Looking for inttypes.h - found
-- Looking for limits.h
-- Looking for limits.h - found
-- Looking for malloc.h
-- Looking for malloc.h - found
-- Looking for byteswap.h
-- Looking for byteswap.h - found
-- Looking for memory.h
-- Looking for memory.h - found
-- Looking for stdbool.h
-- Looking for stdbool.h - found
-- Looking for stdint.h
-- Looking for stdint.h - found
-- Looking for stdlib.h
-- Looking for stdlib.h - found
-- Looking for string.h
-- Looking for string.h - found
-- Looking for strings.h
-- Looking for strings.h - found
-- Looking for unistd.h
-- Looking for unistd.h - found
-- Looking for xmmintrin.h
-- Looking for xmmintrin.h - found
-- Looking for sys/param.h
-- Looking for sys/param.h - found
-- Looking for sys/stat.h
-- Looking for sys/stat.h - found
-- Looking for sys/types.h
-- Looking for sys/types.h - found
-- Looking for sys/wait.h
-- Looking for sys/wait.h - found
-- Looking for bcopy
-- Looking for bcopy - found
-- Looking for fileno
-- Looking for fileno - found
-- Looking for flock
-- Looking for flock - found
-- Looking for fork
-- Looking for fork - found
-- Looking for fsync
-- Looking for fsync - found
-- Looking for ftruncate
-- Looking for ftruncate - found
-- Looking for getpagesize
-- Looking for getpagesize - found
-- Looking for gettimeofday
-- Looking for gettimeofday - found
-- Looking for gmtime
-- Looking for gmtime - found
-- Looking for gmtime_r
-- Looking for gmtime_r - found
-- Looking for lrint
-- Looking for lrint - found
-- Looking for lrintf
-- Looking for lrintf - found
-- Looking for lround
-- Looking for lround - found
-- Looking for lstat
-- Looking for lstat - found
-- Looking for memcpy
-- Looking for memcpy - found
-- Looking for memmove
-- Looking for memmove - found
-- Looking for mlock
-- Looking for mlock - found
-- Looking for pipe
-- Looking for pipe - found
-- Looking for posix_fadvise
-- Looking for posix_fadvise - found
-- Looking for posix_memalign
-- Looking for posix_memalign - found
-- Looking for strchr
-- Looking for strchr - found
-- Looking for waitpid
-- Looking for waitpid - found
-- Looking for stddef.h
-- Looking for stddef.h - found
-- Check size of int8_t
-- Check size of int8_t - done
-- Check size of int16_t
-- Check size of int16_t - done
-- Check size of uint16_t
-- Check size of uint16_t - done
-- Check size of u_int16_t
-- Check size of u_int16_t - done
-- Check size of int32_t
-- Check size of int32_t - done
-- Check size of uint32_t
-- Check size of uint32_t - done
-- Check size of u_int32_t
-- Check size of u_int32_t - done
-- Check size of int64_t
-- Check size of int64_t - done
-- Check size of short
-- Check size of short - done
-- Check size of unsigned short
-- Check size of unsigned short - done
-- Check size of int
-- Check size of int - done
-- Check size of unsigned int
-- Check size of unsigned int - done
-- Check size of long
-- Check size of long - done
-- Check size of unsigned long
-- Check size of unsigned long - done
-- Check size of long long
-- Check size of long long - done
-- Check size of unsigned long long
-- Check size of unsigned long long - done
-- Check size of float
-- Check size of float - done
-- Check size of double
-- Check size of double - done
-- Check size of long double
-- Check size of long double - done
-- Check size of loff_t
-- Check size of loff_t - done
-- Check size of off_t
-- Check size of off_t - done
-- Check size of off64_t
-- Check size of off64_t - failed
-- Check size of size_t
-- Check size of size_t - done
-- Check size of wchar_t
-- Check size of wchar_t - done
-- Check size of void*
-- Check size of void* - done
-- Found Python3: /nix/store/rppr9s436950i1dlzknbmz40m2xqqnxc-python3-3.9.9/bin/python3.9 (found version "3.9.9") found components: Interpreter
-- Checking for module 'zlib >= 1.2.11'
--   Found zlib , version 1.2.11
-- Using 'ZLIB' system library
-- Interface ZLIB::ZLIB:
        include:
        Libraries:
-- Checking for module 'expat >= 2.1.0'
--   Found expat , version 2.4.1
-- Using 'expat' system library
-- Interface expat::expat:
        include:
        Libraries:
wxWidgets_LIBRARIES=general;-L/nix/store/wpbpw1xnairqbhqf8kcx2png263dmd1w-wxwidgets-3.1.4/lib;general;-pthread;general;-lwx_baseu-3.1;general;-lwx_gtk2u_core-3.1;general;-lwx_gtk2u_html-3.1;general;-lwx_gtk2u_qa-3.1;general;-lwx_baseu_xml-3.1;general;-lwx_baseu_net-3.1
wxWidgets_LIBRARY_DIRS=/nix/store/wpbpw1xnairqbhqf8kcx2png263dmd1w-wxwidgets-3.1.4/lib
-- Using 'wxWidgets' system library
-- Checking for module 'lame >= 3.100'
--   No package 'lame' found
-- Using 'libmp3lame' system library
-- Checking for module 'id3tag >= 0.15.0b'
--   Found id3tag , version 0.15.1b
-- Using 'libid3tag' system library
-- Interface libid3tag::libid3tag:
        include:
        Libraries:
-- Checking for module 'mad >= 0.15.0b'
--   Found mad , version 0.15.1b
-- Using 'libmad' system library
-- Interface libmad::libmad:
        include:
        Libraries:
-- Using 'Ogg' system library
-- Using 'FLAC' system library
-- Using 'Opus' system library
-- Using 'Vorbis' system library
-- Using 'SndFile' system library
-- Using 'PortAudio' system library
-- Checking for module 'uuid'
--   Found uuid, version 2.37.2
-- Using 'libuuid' system library
-- Interface libuuid::libuuid:
        include:
        Libraries:
-- Using 'PortMidi' system library
-- ========== Configuring sqlite ==========
-- Using 'sqlite' local library
-- ========== Configuring vamp ==========
-- Using 'vamp' local library
-- ========== Configuring lv2 ==========
-- Using 'lv2' local library
-- Checking for module 'x11'
--   Found x11, version 1.7.2
-- Checking for module 'gtk+-2.0'
--   Found gtk+-2.0, version 2.24.33
Package fribidi was not found in the pkg-config search path.
Perhaps you should add the directory containing `fribidi.pc'
to the PKG_CONFIG_PATH environment variable
Package 'fribidi', required by 'pango', not found
Package fribidi was not found in the pkg-config search path.
Perhaps you should add the directory containing `fribidi.pc'
to the PKG_CONFIG_PATH environment variable
Package 'fribidi', required by 'pango', not found
Package fribidi was not found in the pkg-config search path.
Perhaps you should add the directory containing `fribidi.pc'
to the PKG_CONFIG_PATH environment variable
Package 'fribidi', required by 'pango', not found
Package fribidi was not found in the pkg-config search path.
Perhaps you should add the directory containing `fribidi.pc'
to the PKG_CONFIG_PATH environment variable
Package 'fribidi', required by 'pango', not found
-- Checking for module 'gtk+-3.0'
--   No package 'gtk+-3.0' found
-- Checking for module 'gtk+-x11-2.0'
--   Found gtk+-x11-2.0, version 2.24.33
Package fribidi was not found in the pkg-config search path.
Perhaps you should add the directory containing `fribidi.pc'
to the PKG_CONFIG_PATH environment variable
Package 'fribidi', required by 'pango', not found
Package fribidi was not found in the pkg-config search path.
Perhaps you should add the directory containing `fribidi.pc'
to the PKG_CONFIG_PATH environment variable
Package 'fribidi', required by 'pango', not found
Package fribidi was not found in the pkg-config search path.
Perhaps you should add the directory containing `fribidi.pc'
to the PKG_CONFIG_PATH environment variable
Package 'fribidi', required by 'pango', not found
Package fribidi was not found in the pkg-config search path.
Perhaps you should add the directory containing `fribidi.pc'
to the PKG_CONFIG_PATH environment variable
Package 'fribidi', required by 'pango', not found
-- Checking for module 'gtk+-x11-3.0'
--   No package 'gtk+-x11-3.0' found
-- Checking for module 'QtGui >= 4.4.0'
--   No package 'QtGui' found
-- Checking for module 'Qt5Widgets >= 5.1.0'
--   No package 'Qt5Widgets' found
-- ========== Configuring portsmf ==========
-- Using 'portsmf' local library
-- ========== Configuring sbsms ==========
-- Using 'sbsms' local library
-- Looking for pthread.h
-- Looking for pthread.h - found
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Failed
-- Looking for pthread_create in pthreads
-- Looking for pthread_create in pthreads - not found
-- Looking for pthread_create in pthread
-- Looking for pthread_create in pthread - found
-- Found Threads: TRUE
-- ========== Configuring soundtouch ==========
-- Using 'soundtouch' local library
-- ========== Configuring twolame ==========
-- Using 'twolame' local library
wxWidgets_LIBRARIES=general;-L/nix/store/wpbpw1xnairqbhqf8kcx2png263dmd1w-wxwidgets-3.1.4/lib;general;-pthread;general;-lwx_baseu-3.1;general;-lwx_gtk2u_core-3.1;general;-lwx_gtk2u_html-3.1;general;-lwx_gtk2u_qa-3.1;general;-lwx_baseu_xml-3.1;general;-lwx_baseu_net-3.1
wxWidgets_LIBRARY_DIRS=/nix/store/wpbpw1xnairqbhqf8kcx2png263dmd1w-wxwidgets-3.1.4/lib
-- Found wxWidgets: general;-L/nix/store/wpbpw1xnairqbhqf8kcx2png263dmd1w-wxwidgets-3.1.4/lib;general;-pthread;general;/nix/store/wpbpw1xnairqbhqf8kcx2png263dmd1w-wxwidgets-3.1.4/lib/libwx_baseu-3.1.so;general;/nix/store/wpbpw1xnairqbhqf8kcx2png263dmd1w-wxwidgets-3.1.4/lib/libwx_gtk2u_core-3.1.so;general;/nix/store/wpbpw1xnairqbhqf8kcx2png263dmd1w-wxwidgets-3.1.4/lib/libwx_gtk2u_html-3.1.so;general;/nix/store/wpbpw1xnairqbhqf8kcx2png263dmd1w-wxwidgets-3.1.4/lib/libwx_gtk2u_qa-3.1.so;general;/nix/store/wpbpw1xnairqbhqf8kcx2png263dmd1w-wxwidgets-3.1.4/lib/libwx_baseu_xml-3.1.so;general;/nix/store/wpbpw1xnairqbhqf8kcx2png263dmd1w-wxwidgets-3.1.4/lib/libwx_baseu_net-3.1.so (found version "3.1.3")
-- Trying to retrieve GTK version from general;-L/nix/store/wpbpw1xnairqbhqf8kcx2png263dmd1w-wxwidgets-3.1.4/lib;general;-pthread;general;/nix/store/wpbpw1xnairqbhqf8kcx2png263dmd1w-wxwidgets-3.1.4/lib/libwx_baseu-3.1.so;general;/nix/store/wpbpw1xnairqbhqf8kcx2png263dmd1w-wxwidgets-3.1.4/lib/libwx_gtk2u_core-3.1.so;general;/nix/store/wpbpw1xnairqbhqf8kcx2png263dmd1w-wxwidgets-3.1.4/lib/libwx_gtk2u_html-3.1.so;general;/nix/store/wpbpw1xnairqbhqf8kcx2png263dmd1w-wxwidgets-3.1.4/lib/libwx_gtk2u_qa-3.1.so;general;/nix/store/wpbpw1xnairqbhqf8kcx2png263dmd1w-wxwidgets-3.1.4/lib/libwx_baseu_xml-3.1.so;general;/nix/store/wpbpw1xnairqbhqf8kcx2png263dmd1w-wxwidgets-3.1.4/lib/libwx_baseu_net-3.1.so
-- Checking for module 'gtk+-2.0'
--   Found gtk+-2.0, version 2.24.33
Package fribidi was not found in the pkg-config search path.
Perhaps you should add the directory containing `fribidi.pc'
to the PKG_CONFIG_PATH environment variable
Package 'fribidi', required by 'pango', not found
Package fribidi was not found in the pkg-config search path.
Perhaps you should add the directory containing `fribidi.pc'
to the PKG_CONFIG_PATH environment variable
Package 'fribidi', required by 'pango', not found
Package fribidi was not found in the pkg-config search path.
Perhaps you should add the directory containing `fribidi.pc'
to the PKG_CONFIG_PATH environment variable
Package 'fribidi', required by 'pango', not found
Package fribidi was not found in the pkg-config search path.
Perhaps you should add the directory containing `fribidi.pc'
to the PKG_CONFIG_PATH environment variable
Package 'fribidi', required by 'pango', not found
-- Checking for module 'glib-2.0'
--   Found glib-2.0, version 2.70.1
-- Fixing up ZLib mess...
-- Found ZLIB: /nix/store/2ir9h7xny2jb5a7pl75mbn06ak069ccn-zlib-1.2.11/lib/libz.so (found version "1.2.11")
-- Looking for pa_jack.h
-- Looking for pa_jack.h - not found
-- Looking for pa_linux_alsa.h
-- Looking for pa_linux_alsa.h - found
-- ========== Configuring manual ==========
-- ========== Configuring images ==========
-- ========== Configuring lib-string-utils ==========
-- ========== Configuring lib-strings ==========
-- ========== Configuring lib-utility ==========
-- ========== Configuring lib-uuid ==========
-- ========== Configuring lib-components ==========
-- ========== Configuring lib-basic-ui ==========
-- ========== Configuring lib-exceptions ==========
-- ========== Configuring lib-preferences ==========
-- ========== Configuring soxr ==========
-- Using 'soxr' local library
-- Trying SIMD32 C flags:
-- Performing Test DETECT_SIMD32_C_FLAGS
-- Performing Test DETECT_SIMD32_C_FLAGS - Success
-- Found SIMD32:
-- ========== Configuring lib-math ==========
-- ========== Configuring lib-files ==========
-- ========== Configuring lib-registries ==========
-- ========== Configuring lib-xml ==========
-- ========== Configuring lib-audio-devices ==========
-- ========== Configuring lib-project ==========
-- ========== Configuring lib-screen-geometry ==========
-- ========== Configuring lib-project-rate ==========
-- ========== Configuring lib-ffmpeg-support ==========
-- ========== Configuring lib-theme ==========
-- ========== Configuring locale ==========
-- ========== Configuring Audacity ==========
CMake Error at src/CMakeLists.txt:41 (file):
  file problem touching file: /build/source/build/src/private/RevisionIdent.h


-- Looking for clock_gettime
-- Looking for clock_gettime - found
-- Using precompiled headers
-- ========== Configuring mod-script-pipe ==========
-- ========== Configuring mod-null ==========
-- ========== Configuring mod-nyq-bench ==========
-- ========== Configuring nyquist ==========
-- ========== Configuring plug-ins ==========
-- ========== Configuring minsrc ==========
-- Configuring incomplete, errors occurred!
See also "/build/source/build/CMakeFiles/CMakeOutput.log".
See also "/build/source/build/CMakeFiles/CMakeError.log".
error: builder for '/nix/store/sf0y477p8j5985i5fafif24k9k0hj9ms-audacity-3.1.3.drv' failed with exit code 1;
```

https://github.com/audacity/audacity/issues/2163
