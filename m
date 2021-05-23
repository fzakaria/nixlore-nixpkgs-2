From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix on darwin
Date: Sun, 23 May 2021 08:20:56 +0000
Message-ID: <123298.c846524623@nixpkgs.nixlore.dev>
In-Reply-To: <123298@nixpkgs.nixlore.dev>
References: <123298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123298#issuecomment-846524623
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full stacktrace
```
./Source/ThirdParty/gtest/scripts/fuse_gtest_files.py: interpreter directive changed from "#!/usr/bin/env
./Source/ThirdParty/gtest/scripts/gtest-config.in: interpreter directive changed from "#!/bin/sh" to "/nix
./Source/ThirdParty/gtest/scripts/gen_gtest_pred_impl.py: interpreter directive changed from "#!/usr/bin/e
./Source/ThirdParty/gtest/scripts/upload_gtest.py: interpreter directive changed from "#!/usr/bin/env pyth
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
fixing cmake files...
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -D
-- The C compiler identification is Clang 7.1.0
-- The CXX compiler identification is Clang 7.1.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/d4p8v32sivk3zj3jklx3irswbwwigxcd-clang-wrapper-7.1.0/bin/clang
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/d4p8v32sivk3zj3jklx3irswbwwigxcd-clang-wrapper-7.1.0/bin/cla
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- The CMake build type is: Release
-- Found Perl: /nix/store/zzbnn13hn1ak8g0qrcwd6qmn0abd5wng-perl-5.32.1/bin/perl (found suitable version "5
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- The CMake build type is: Release
-- Found Perl: /nix/store/zzbnn13hn1ak8g0qrcwd6qmn0abd5wng-perl-5.32.1/bin/perl (found suitable version "5
-- Found PerlModules: TRUE  found components: JSON::PP
-- Found PythonInterp: /nix/store/p6k14ihyfaq3z4sycxr09cvgpis2zjd5-python3-3.8.9/bin/python3 (found suitab
-- Found Ruby: /nix/store/pvjn7286hg49kw1bisnj1zzmr8z3yw5f-ruby-2.7.3/bin/ruby (found suitable version "2.
-- Enabling ccache: Couldn't find ccache program. Not enabling it.
-- Performing Test C_COMPILER_SUPPORTS_-fno-strict-aliasing
-- Performing Test C_COMPILER_SUPPORTS_-fno-strict-aliasing - Success
-- Performing Test CXX_COMPILER_SUPPORTS_-fno-strict-aliasing
-- Performing Test CXX_COMPILER_SUPPORTS_-fno-strict-aliasing - Success
-- Performing Test C_COMPILER_SUPPORTS_-fno-exceptions
-- Performing Test C_COMPILER_SUPPORTS_-fno-exceptions - Success
-- Performing Test CXX_COMPILER_SUPPORTS_-fno-exceptions
-- Performing Test CXX_COMPILER_SUPPORTS_-fno-exceptions - Success
-- Performing Test CXX_COMPILER_SUPPORTS_-fno-rtti
-- Performing Test CXX_COMPILER_SUPPORTS_-fno-rtti - Success
-- Performing Test C_COMPILER_SUPPORTS_-Wno-tautological-compare
-- Performing Test C_COMPILER_SUPPORTS_-Wno-tautological-compare - Success
-- Performing Test CXX_COMPILER_SUPPORTS_-Wno-tautological-compare
-- Performing Test CXX_COMPILER_SUPPORTS_-Wno-tautological-compare - Success
-- Performing Test C_COMPILER_SUPPORTS_-Wcast-align
-- Performing Test C_COMPILER_SUPPORTS_-Wcast-align - Success
-- Performing Test C_COMPILER_SUPPORTS_-Wformat-security
-- Performing Test C_COMPILER_SUPPORTS_-Wformat-security - Success
-- Performing Test C_COMPILER_SUPPORTS_-Wmissing-format-attribute
-- Performing Test C_COMPILER_SUPPORTS_-Wmissing-format-attribute - Success
-- Performing Test C_COMPILER_SUPPORTS_-Wpointer-arith
-- Performing Test C_COMPILER_SUPPORTS_-Wpointer-arith - Success
-- Performing Test C_COMPILER_SUPPORTS_-Wundef
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- The CMake build type is: Release
-- Found Perl: /nix/store/zzbnn13hn1ak8g0qrcwd6qmn0abd5wng-perl-5.32.1/bin/perl (found suitable version "5
-- Found PerlModules: TRUE  found components: JSON::PP
-- Found PythonInterp: /nix/store/p6k14ihyfaq3z4sycxr09cvgpis2zjd5-python3-3.8.9/bin/python3 (found suitab
-- Found Ruby: /nix/store/pvjn7286hg49kw1bisnj1zzmr8z3yw5f-ruby-2.7.3/bin/ruby (found suitable version "2.
-- Enabling ccache: Couldn't find ccache program. Not enabling it.
-- Performing Test C_COMPILER_SUPPORTS_-fno-strict-aliasing
-- Performing Test C_COMPILER_SUPPORTS_-fno-strict-aliasing - Success
-- Performing Test CXX_COMPILER_SUPPORTS_-fno-strict-aliasing
-- Performing Test CXX_COMPILER_SUPPORTS_-fno-strict-aliasing - Success
-- Performing Test C_COMPILER_SUPPORTS_-fno-exceptions
-- Performing Test C_COMPILER_SUPPORTS_-fno-exceptions - Success
-- Performing Test CXX_COMPILER_SUPPORTS_-fno-exceptions
-- Performing Test CXX_COMPILER_SUPPORTS_-fno-exceptions - Success
-- Performing Test CXX_COMPILER_SUPPORTS_-fno-rtti
-- Performing Test CXX_COMPILER_SUPPORTS_-fno-rtti - Success
-- Performing Test C_COMPILER_SUPPORTS_-Wno-tautological-compare
-- Performing Test C_COMPILER_SUPPORTS_-Wno-tautological-compare - Success
-- Performing Test CXX_COMPILER_SUPPORTS_-Wno-tautological-compare
-- Performing Test CXX_COMPILER_SUPPORTS_-Wno-tautological-compare - Success
-- Performing Test C_COMPILER_SUPPORTS_-Wcast-align
-- Performing Test C_COMPILER_SUPPORTS_-Wcast-align - Success
-- Performing Test C_COMPILER_SUPPORTS_-Wformat-security
-- Performing Test C_COMPILER_SUPPORTS_-Wformat-security - Success
-- Performing Test C_COMPILER_SUPPORTS_-Wmissing-format-attribute
-- Performing Test C_COMPILER_SUPPORTS_-Wmissing-format-attribute - Success
-- Performing Test C_COMPILER_SUPPORTS_-Wpointer-arith
-- Performing Test C_COMPILER_SUPPORTS_-Wpointer-arith - Success
-- Performing Test C_COMPILER_SUPPORTS_-Wundef
-- Performing Test C_COMPILER_SUPPORTS_-Wpointer-arith - Success
-- Performing Test C_COMPILER_SUPPORTS_-Wundef
-- Performing Test C_COMPILER_SUPPORTS_-Wundef - Success
-- Performing Test C_COMPILER_SUPPORTS_-Wwrite-strings
-- Performing Test C_COMPILER_SUPPORTS_-Wwrite-strings - Success
-- Performing Test CXX_COMPILER_SUPPORTS_-Wcast-align
-- Performing Test CXX_COMPILER_SUPPORTS_-Wcast-align - Success
-- Performing Test CXX_COMPILER_SUPPORTS_-Wformat-security
-- Performing Test CXX_COMPILER_SUPPORTS_-Wformat-security - Success
-- Performing Test CXX_COMPILER_SUPPORTS_-Wmissing-format-attribute
-- Performing Test CXX_COMPILER_SUPPORTS_-Wmissing-format-attribute - Success
-- Performing Test CXX_COMPILER_SUPPORTS_-Wpointer-arith
-- Performing Test CXX_COMPILER_SUPPORTS_-Wpointer-arith - Success
-- Performing Test CXX_COMPILER_SUPPORTS_-Wundef
-- Performing Test CXX_COMPILER_SUPPORTS_-Wundef - Success
-- Performing Test CXX_COMPILER_SUPPORTS_-Wwrite-strings
-- Performing Test CXX_COMPILER_SUPPORTS_-Wwrite-strings - Success
-- Performing Test C_COMPILER_SUPPORTS_-Qunused-arguments
-- Performing Test C_COMPILER_SUPPORTS_-Qunused-arguments - Success
-- Performing Test C_COMPILER_SUPPORTS_-Wno-maybe-uninitialized
-- Performing Test C_COMPILER_SUPPORTS_-Wno-maybe-uninitialized - Failed
-- Performing Test C_COMPILER_SUPPORTS_-Wno-parentheses-equality
-- Performing Test C_COMPILER_SUPPORTS_-Wno-parentheses-equality - Success
-- Performing Test C_COMPILER_SUPPORTS_-Wno-misleading-indentation
-- Performing Test C_COMPILER_SUPPORTS_-Wno-misleading-indentation - Failed
-- Performing Test C_COMPILER_SUPPORTS_-Wno-psabi
-- Performing Test C_COMPILER_SUPPORTS_-Wno-psabi - Failed
-- Performing Test CXX_COMPILER_SUPPORTS_-Qunused-arguments
-- Performing Test CXX_COMPILER_SUPPORTS_-Qunused-arguments - Success
-- Performing Test CXX_COMPILER_SUPPORTS_-Wno-maybe-uninitialized
-- Performing Test CXX_COMPILER_SUPPORTS_-Wno-maybe-uninitialized - Failed
-- Performing Test CXX_COMPILER_SUPPORTS_-Wno-parentheses-equality
-- Performing Test CXX_COMPILER_SUPPORTS_-Wno-parentheses-equality - Success
-- Performing Test CXX_COMPILER_SUPPORTS_-Wno-misleading-indentation
-- Performing Test CXX_COMPILER_SUPPORTS_-Wno-misleading-indentation - Failed
-- Performing Test CXX_COMPILER_SUPPORTS_-Wno-psabi
-- Performing Test CXX_COMPILER_SUPPORTS_-Wno-psabi - Failed
-- Performing Test CXX_COMPILER_SUPPORTS_-Wno-noexcept-type
-- Performing Test CXX_COMPILER_SUPPORTS_-Wno-noexcept-type - Success
-- Performing Test C_COMPILER_SUPPORTS_-Wall
-- Performing Test C_COMPILER_SUPPORTS_-Wall - Success
-- Performing Test C_COMPILER_SUPPORTS_-Wextra
-- Performing Test C_COMPILER_SUPPORTS_-Wextra - Success
-- Performing Test CXX_COMPILER_SUPPORTS_-Wall
-- Performing Test CXX_COMPILER_SUPPORTS_-Wall - Success
-- Performing Test CXX_COMPILER_SUPPORTS_-Wextra
-- Performing Test CXX_COMPILER_SUPPORTS_-Wextra - Success
-- Performing Test C_COMPILER_SUPPORTS_-fcolor-diagnostics
-- Performing Test C_COMPILER_SUPPORTS_-fcolor-diagnostics - Success
-- Performing Test C_COMPILER_SUPPORTS_-fdiagnostics-color=always
-- Performing Test C_COMPILER_SUPPORTS_-fdiagnostics-color=always - Success
-- Performing Test CXX_COMPILER_SUPPORTS_-fcolor-diagnostics
-- Performing Test CXX_COMPILER_SUPPORTS_-fcolor-diagnostics - Success
-- Performing Test CXX_COMPILER_SUPPORTS_-fdiagnostics-color=always
-- Performing Test CXX_COMPILER_SUPPORTS_-fdiagnostics-color=always - Success
-- Performing Test ATOMICS_ARE_BUILTIN
-- Performing Test ATOMICS_ARE_BUILTIN - Success
-- Performing Test STD_FILESYSTEM_IS_AVAILABLE
-- Performing Test STD_FILESYSTEM_IS_AVAILABLE - Failed
-- Performing Test STD_EXPERIMENTAL_FILESYSTEM_IS_AVAILABLE
-- Performing Test STD_EXPERIMENTAL_FILESYSTEM_IS_AVAILABLE - Failed
-- Looking for features.h
-- Looking for features.h - not found
-- Looking for errno.h
-- Looking for errno.h - found
-- Looking for langinfo.h
-- Looking for langinfo.h - found
-- Looking for sys/mman.h
-- Looking for sys/mman.h - found
-- Looking for pthread_np.h
-- Looking for pthread_np.h - not found
-- Looking for sys/param.h
-- Looking for sys/param.h - found
-- Looking for sys/time.h
-- Looking for sys/time.h - found
-- Looking for sys/timeb.h
-- Looking for sys/timeb.h - found
-- Looking for linux/memfd.h
-- Looking for linux/memfd.h - not found
-- Looking for _aligned_malloc
-- Looking for _aligned_malloc - not found
-- Looking for IsDebuggerPresent
-- Looking for IsDebuggerPresent - not found
-- Looking for localtime_r
-- Looking for localtime_r - found
-- Looking for malloc_trim
-- Looking for malloc_trim - not found
-- Looking for strnstr
-- Looking for strnstr - found
-- Looking for timegm
-- Looking for timegm - found
-- Looking for vasprintf
-- Looking for vasprintf - found
-- Looking for regexec
-- Looking for regexec - found
-- Looking for SIGTRAP
-- Looking for SIGTRAP - found
-- Performing Test HAVE_STAT_BIRTHTIME_value
-- Performing Test HAVE_STAT_BIRTHTIME_value - Success
-- Performing Test HAVE_TM_GMTOFF_value
-- Performing Test HAVE_TM_GMTOFF_value - Success
-- Performing Test HAVE_TM_ZONE_value
-- Performing Test HAVE_TM_ZONE_value - Success
-- Looking for sys/types.h
-- Looking for sys/types.h - found
-- Looking for stdint.h
-- Looking for stdint.h - found
-- Looking for stddef.h
-- Looking for stddef.h - found
-- Check size of __int128_t
-- Check size of __int128_t - done
-- Found Cairo: /nix/store/gybzy7g0zg4chnvkxlb55ibcf8vxhzrq-cairo-1.16.0/lib/libcairo.dylib (found suitabl
-- Found Fontconfig: /nix/store/fixniangs5y54i9blgry9d3whwjnx0wr-fontconfig-2.13.92-lib/lib/libfontconfig.
-- Found Freetype: /nix/store/j488dykp6hylfi8wcfyakx602d3kavsh-freetype-2.10.4/lib/libfreetype.dylib (foun
-- Found LibGcrypt: /nix/store/55rbmpxx0r0323srg3sxjfiwvqbpfcfn-libgcrypt-1.9.2/lib/libgcrypt.dylib (fou
-- Found GLIB: /nix/store/mp3x93h78nz9acgkb2hg1mvg576hb4v9-glib-2.68.2-dev/include/glib-2.0;/nix/store/zfg
-- Found the following HarfBuzz libraries:
--  HarfBuzz (required): /nix/store/43rwh2ln44pani2ca7hb5sss3v2zj5hk-harfbuzz-2.8.0/lib/libharfbuzz.dylib
--  ICU (required): /nix/store/nx713d6f3iy7gglabs08d4hm9m6l93vd-harfbuzz-icu-2.8.0/lib/libharfbuzz-icu.dyl
-- Found HarfBuzz: /nix/store/rqzgkzkl812kr9va0birb0yg85xijy6j-harfbuzz-icu-2.8.0-dev/include/harfbuzz (fo
-- Found the following ICU libraries:
--   data (required)
--   i18n (required)
--   uc (required)
-- Found ICU: /nix/store/6p0v8pgpywhdlyg0mvcslc6vb5xq87sy-icu4c-69.1-dev/include (found suitable version "
-- Found JPEG: /nix/store/na20is4sdzs5qk4vnkdwg3mawyjvgnmm-libjpeg-turbo-2.0.6/lib/libjpeg.dylib (found ve
-- Found LibXml2: /nix/store/lwyd7x8gs7bd5j4s8j761fhbm74zh021-libxml2-2.9.12/lib/libxml2.dylib (found suit
-- Found ZLIB: /nix/store/8f4wp5sdl08wrnj3ajsqrjbv7fw5lgv7-zlib-1.2.11/lib/libz.dylib (found version "1.2.
-- Found PNG: /nix/store/1knyy6r1amp2ljac9vw40p2jhfyncmr0-libpng-apng-1.6.37/lib/libpng.dylib (found versi
-- Found SQLite3: /nix/store/a2nwhgxf7rhjy3g3wv1mzsxwn9pnzfr4-sqlite-3.35.2/lib/libsqlite3.dylib (found ve
-- Looking for pthread.h
-- Looking for pthread.h - found
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Checking for module 'atk'
--   Found atk, version 2.36.0
-- Found ATK: /nix/store/4hinw037j44ch9awr5c5zyvawy8mp1n7-atk-2.36.0-dev/include/atk-1.0 (found suitable v
-- Found the following WebP libraries:
--  WebP (required): /nix/store/ydx623p11gvc37768x0shv0hqcliffsq-libwebp-1.1.0/lib/libwebp.dylib
--  demux (required): /nix/store/ydx623p11gvc37768x0shv0hqcliffsq-libwebp-1.1.0/lib/libwebpdemux.dylib
-- Found WebP: /nix/store/ydx623p11gvc37768x0shv0hqcliffsq-libwebp-1.1.0/include
-- Checking for module 'atspi-2'
--   Found atspi-2, version 2.40.1
Package xau was not found in the pkg-config search path.
Perhaps you should add the directory containing `xau.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xau', required by 'xcb', not found
Package xau was not found in the pkg-config search path.
Perhaps you should add the directory containing `xau.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xau', required by 'xcb', not found
Package xau was not found in the pkg-config search path.
Perhaps you should add the directory containing `xau.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xau', required by 'xcb', not found
-- Found ATSPI: /nix/store/mp3x93h78nz9acgkb2hg1mvg576hb4v9-glib-2.68.2-dev/include/glib-2.0;/nix/store/zf
-- Checking for module 'egl'
--   No package 'egl' found
-- Could NOT find EGL (missing: EGL_INCLUDE_DIRS EGL_LIBRARIES)
-- Checking for module 'gl'
--   Found gl, version 21.0.1
-- Found OpenGL: /nix/store/aln78wx5x4r0ywk8g5aniv2gngb29f82-libGL-1.3.3-dev/include
-- Looking for include file GL/glx.h
-- Looking for include file GL/glx.h - found
-- Checking for module 'glesv2'
--   Found glesv2, version 21.0.1
-- Found OpenGLES2: /nix/store/aln78wx5x4r0ywk8g5aniv2gngb29f82-libGL-1.3.3-dev/include
-- Disabling ENABLE_3D_TRANSFORMS since USE_OPENGL_OR_ES is disabled.
-- Disabling ENABLE_ASYNC_SCROLLING since USE_OPENGL_OR_ES is disabled.
-- Disabling USE_GSTREAMER_GL since USE_OPENGL_OR_ES is disabled.
-- Checking for module 'gtk+-3.0'
--   Found gtk+-3.0, version 3.24.27
to the PKG_CONFIG_PATH environment variable
Package 'libthai', required by 'pango', not found
Package libthai was not found in the pkg-config search path.
Perhaps you should add the directory containing `libthai.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libthai', required by 'pango', not found
Package libthai was not found in the pkg-config search path.
Perhaps you should add the directory containing `libthai.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libthai', required by 'pango', not found
Package libthai was not found in the pkg-config search path.
Perhaps you should add the directory containing `libthai.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libthai', required by 'pango', not found
-- Found GTK: 3.24.27 (Required is at least version "3.22.0")
Package libpsl was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpsl.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpsl', required by 'libsoup-2.4', not found
Package libpsl was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpsl.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpsl', required by 'libsoup-2.4', not found
Package libpsl was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpsl.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpsl', required by 'libsoup-2.4', not found
Package libpsl was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpsl.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpsl', required by 'libsoup-2.4', not found
-- Found LibSoup: /nix/store/w16ci83iqh94kra2wfpcfqv11cdbsxzc-libsoup-2.72.0-dev/include/libsoup-2.4 (foun
-- Found LibXslt: /nix/store/miw79q1f5fbhfpcm60r612hsr5kyq37m-libxslt-1.1.34/lib/libxslt.dylib (found suit
-- Checking for module 'libsecret-1'
--   Found libsecret-1, version 0.20.4
-- Found Libsecret: /nix/store/mp3x93h78nz9acgkb2hg1mvg576hb4v9-glib-2.68.2-dev/include;/nix/store/mp3x93h
-- Checking for module 'gobject-introspection-1.0'
--   Found gobject-introspection-1.0, version 1.68.0
-- Checking for module 'libtasn1'
--   Found libtasn1, version 4.16.0
-- Found Libtasn1: /nix/store/igc1ghs29x31fwn9jj9kzqqwcnmi3lnq-libtasn1-4.16.0/lib/libtasn1.dylib
-- Checking for module 'enchant-2'
--   Found enchant-2, version 2.2.15
-- Found LibNotify: /nix/store/mp3x93h78nz9acgkb2hg1mvg576hb4v9-glib-2.68.2-dev/include;/nix/store/mp3x93h
-- Found OpenJPEG: /nix/store/fwjqb82mhvp9r0y8ss104xp3lr389l4m-openjpeg-2.4.0/lib/libopenjp2.dylib (found
-- Checking for module 'libwoff2dec'
--   Found libwoff2dec, version 1.0.2
-- Found the following WOFF2 libraries:
--  WOFF2 (required): /nix/store/kzxcmqikxam8364dbkick8zm9rrdzs3a-woff2-1.0.2-lib/lib/libwoff2common.dylib
--  dec (required): /nix/store/kzxcmqikxam8364dbkick8zm9rrdzs3a-woff2-1.0.2-lib/lib/libwoff2dec.dylib
-- Found WOFF2: /nix/store/kzxcmqikxam8364dbkick8zm9rrdzs3a-woff2-1.0.2-lib/lib/libwoff2common.dylib (foun
-- Checking for module 'gstreamer-1.0 >= 1.14.0'
--   Found gstreamer-1.0 , version 1.18.4
-- Checking for module 'gstreamer-base-1.0 >= 1.14.0'
--   Found gstreamer-base-1.0 , version 1.18.4
-- Checking for module 'gstreamer-full-1.0>=1.17.0'
--   No package 'gstreamer-full-1.0' found
-- Checking for module 'gstreamer-app-1.0 >= 1.14.0'
--   Found gstreamer-app-1.0 , version 1.18.4
-- Checking for module 'gstreamer-audio-1.0 >= 1.14.0'
--   Found gstreamer-audio-1.0 , version 1.18.4
Package orc-0.4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `orc-0.4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'orc-0.4', required by 'gstreamer-audio-1.0', not found
Package orc-0.4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `orc-0.4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'orc-0.4', required by 'gstreamer-audio-1.0', not found
Package orc-0.4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `orc-0.4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'orc-0.4', required by 'gstreamer-audio-1.0', not found
Package orc-0.4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `orc-0.4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'orc-0.4', required by 'gstreamer-audio-1.0', not found
-- Checking for module 'gstreamer-fft-1.0 >= 1.14.0'
--   Found gstreamer-fft-1.0 , version 1.18.4
-- Checking for module 'gstreamer-gl-1.0 >= 1.14.0'
--   No package 'gstreamer-gl-1.0' found
-- Checking for module 'gstreamer-mpegts-1.0>=1.4.0'
--   Found gstreamer-mpegts-1.0, version 1.18.2
-- Checking for module 'gstreamer-pbutils-1.0 >= 1.14.0'
--   Found gstreamer-pbutils-1.0 , version 1.18.4
Package orc-0.4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `orc-0.4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'orc-0.4', required by 'gstreamer-audio-1.0', not found
Package orc-0.4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `orc-0.4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'orc-0.4', required by 'gstreamer-audio-1.0', not found
Package orc-0.4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `orc-0.4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'orc-0.4', required by 'gstreamer-audio-1.0', not found
Package orc-0.4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `orc-0.4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'orc-0.4', required by 'gstreamer-audio-1.0', not found
-- Checking for module 'gstreamer-tag-1.0 >= 1.14.0'
--   Found gstreamer-tag-1.0 , version 1.18.4
-- Checking for module 'gstreamer-video-1.0 >= 1.14.0'
--   Found gstreamer-video-1.0 , version 1.18.4
Package orc-0.4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `orc-0.4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'orc-0.4', required by 'gstreamer-video-1.0', not found
Package orc-0.4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `orc-0.4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'orc-0.4', required by 'gstreamer-video-1.0', not found
Package orc-0.4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `orc-0.4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'orc-0.4', required by 'gstreamer-video-1.0', not found
Package orc-0.4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `orc-0.4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'orc-0.4', required by 'gstreamer-video-1.0', not found
-- Checking for module 'gstreamer-codecparsers-1.0 >= 1.14.0'
--   Found gstreamer-codecparsers-1.0 , version 1.18.2
-- Found GStreamer: GSTREAMER_INCLUDE_DIRS;GSTREAMER_LIBRARIES;GSTREAMER_VERSION;GSTREAMER_BASE_INCLUDE_DI
-- Found Gperf: /nix/store/mvsamb4hryw04ikl2grjvhl1g2vlm386-gperf-3.1/bin/gperf (Required is at least vers
-- Using platform-specific CMakeLists: //private/tmp/nix-build-webkitgtk-2.32.1.drv-0/webkitgtk-2.32.1/Sou
-- Using platform-specific CMakeLists: //private/tmp/nix-build-webkitgtk-2.32.1.drv-0/webkitgtk-2.32.1/Sou
-- Performing Test CXX_COMPILER_SUPPORTS_-ffp-contract=off
-- Performing Test CXX_COMPILER_SUPPORTS_-ffp-contract=off - Success
-- Performing Test CXX_COMPILER_SUPPORTS_-fno-slp-vectorize
-- Performing Test CXX_COMPILER_SUPPORTS_-fno-slp-vectorize - Success
-- Using source list file: Sources.txt
-- Using source list file: inspector/remote/SourcesGLib.txt
-- Using platform-specific CMakeLists: //private/tmp/nix-build-webkitgtk-2.32.1.drv-0/webkitgtk-2.32.1/Sou
-- Performing Test C_COMPILER_SUPPORTS_-Wno-cast-function-type
-- Performing Test C_COMPILER_SUPPORTS_-Wno-cast-function-type - Failed
-- Performing Test C_COMPILER_SUPPORTS_-Wno-sign-compare
-- Performing Test C_COMPILER_SUPPORTS_-Wno-sign-compare - Success
-- Performing Test C_COMPILER_SUPPORTS_-Wno-unused-parameter
-- Performing Test C_COMPILER_SUPPORTS_-Wno-unused-parameter - Success
-- Using platform-specific CMakeLists: //private/tmp/nix-build-webkitgtk-2.32.1.drv-0/webkitgtk-2.32.1/Sou
-- Using platform-specific CMakeLists: //private/tmp/nix-build-webkitgtk-2.32.1.drv-0/webkitgtk-2.32.1/Sou
-- Using platform-specific CMakeLists: //private/tmp/nix-build-webkitgtk-2.32.1.drv-0/webkitgtk-2.32.1/Sou
-- Using source list file: Sources.txt
-- Using source list file: platform/SourcesCairo.txt
-- Using source list file: platform/SourcesGCrypt.txt
-- Using source list file: platform/SourcesSoup.txt
-- Using source list file: SourcesGTK.txt
-- Using source list file: platform/SourcesGLib.txt
-- Looking for shm_open
-- Looking for shm_open - found
-- Using platform-specific CMakeLists: //private/tmp/nix-build-webkitgtk-2.32.1.drv-0/webkitgtk-2.32.1/Sou
-- Performing Test CXX_COMPILER_SUPPORTS_-Wno-unused-parameter
-- Performing Test CXX_COMPILER_SUPPORTS_-Wno-unused-parameter - Success
-- Using source list file: Sources.txt
-- Using source list file: SourcesGTK.txt
-- Using platform-specific CMakeLists: //private/tmp/nix-build-webkitgtk-2.32.1.drv-0/webkitgtk-2.32.1/Sou
-- Using platform-specific CMakeLists: //private/tmp/nix-build-webkitgtk-2.32.1.drv-0/webkitgtk-2.32.1/Sou
-- Found Gettext: /nix/store/sc4qmg3bk9rw0cyz3yzncyy3kaala7cv-gettext-0.21/bin/msgmerge (found version "0.
-- Using platform-specific CMakeLists: //private/tmp/nix-build-webkitgtk-2.32.1.drv-0/webkitgtk-2.32.1/Too
-- Enabled features:
--  ENABLE_BUBBLEWRAP_SANDBOX ..................... OFF
--  ENABLE_DRAG_SUPPORT                             ON
--  ENABLE_GAMEPAD ................................ OFF
--  ENABLE_GLES2                                    OFF
--  ENABLE_GTKDOC ................................. OFF
--  ENABLE_INTROSPECTION                            ON
--  ENABLE_MEDIA_SOURCE ........................... ON
--  ENABLE_MINIBROWSER                              OFF
--  ENABLE_QUARTZ_TARGET .......................... ON
--  ENABLE_SPELLCHECK                               ON
--  ENABLE_TOUCH_EVENTS ........................... ON
--  ENABLE_VIDEO                                    ON
--  ENABLE_WAYLAND_TARGET ......................... OFF
--  ENABLE_WEBDRIVER                                ON
--  ENABLE_WEB_AUDIO .............................. OFF
--  ENABLE_WEB_CRYPTO                               ON
--  ENABLE_X11_TARGET ............................. OFF
--  USE_GTK4                                        OFF
--  USE_LIBHYPHEN ................................. OFF
--  USE_LIBNOTIFY                                   ON
--  USE_LIBSECRET ................................. ON
--  USE_OPENGL_OR_ES                                OFF
--  USE_OPENJPEG .................................. ON
--  USE_SOUP2                                       ON
--  USE_SYSTEMD ................................... OFF
--  USE_WOFF2                                       ON
--  USE_WPE_RENDERER .............................. OFF
-- Configuring done
-- Generating done
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: //private/tmp/nix-build-webkitgtk-2.32.1.drv-0/webkitgtk-2.32.1/build
cmake: enabled parallel building
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j4 -l4
^M[0/4574] Building CXX object Source/WTF/wtf/CMakeFiles/WTF.dir/persistence/PersistentEncoder.cpp.o^M[1/4
In file included from ../Source/WTF/wtf/persistence/PersistentEncoder.cpp:26:
In file included from ../Source/WTF/config.h:26:
In file included from ../Source/WTF/wtf/ExportMacros.h:32:
In file included from ../Source/WTF/wtf/Platform.h:44:
../Source/WTF/wtf/PlatformOS.h:67:20: warning: 'TARGET_OS_IOS' is not defined, evaluates to 0 [-Wundef]
#if OS(DARWIN) && (TARGET_OS_IOS && !(defined(TARGET_OS_MACCATALYST) && TARGET_OS_MACCATALYST))
                   ^
../Source/WTF/wtf/PlatformOS.h:72:19: warning: 'TARGET_OS_TV' is not defined, evaluates to 0 [-Wundef]
#if OS(DARWIN) && TARGET_OS_TV
                  ^
../Source/WTF/wtf/PlatformOS.h:77:19: warning: 'TARGET_OS_WATCH' is not defined, evaluates to 0 [-Wundef]
#if OS(DARWIN) && TARGET_OS_WATCH
                  ^
3 warnings generated.
^M[1/4574] Building CXX object Source/WTF/wtf/CMakeFiles/WTF.dir/text/ASCIILiteral.cpp.o^M[2/4574] Buildin
In file included from ../Source/WTF/wtf/text/ASCIILiteral.cpp:26:
In file included from ../Source/WTF/config.h:26:
In file included from ../Source/WTF/wtf/ExportMacros.h:32:
In file included from ../Source/WTF/wtf/Platform.h:44:
../Source/WTF/wtf/PlatformOS.h:67:20: warning: 'TARGET_OS_IOS' is not defined, evaluates to 0 [-Wundef]
#if OS(DARWIN) && (TARGET_OS_IOS && !(defined(TARGET_OS_MACCATALYST) && TARGET_OS_MACCATALYST))
                   ^
../Source/WTF/wtf/PlatformOS.h:72:19: warning: 'TARGET_OS_TV' is not defined, evaluates to 0 [-Wundef]
#if OS(DARWIN) && TARGET_OS_TV
                  ^
../Source/WTF/wtf/PlatformOS.h:77:19: warning: 'TARGET_OS_WATCH' is not defined, evaluates to 0 [-Wundef]
#if OS(DARWIN) && TARGET_OS_WATCH
3 warnings generated.
^M[2/4574] Building CXX object Source/WTF/wtf/CMakeFiles/WTF.dir/text/AtomString.cpp.o^M[3/4574] Building
In file included from ../Source/WTF/wtf/text/AtomString.cpp:23:
In file included from ../Source/WTF/config.h:26:
In file included from ../Source/WTF/wtf/ExportMacros.h:32:
In file included from ../Source/WTF/wtf/Platform.h:44:
../Source/WTF/wtf/PlatformOS.h:67:20: warning: 'TARGET_OS_IOS' is not defined, evaluates to 0 [-Wundef]
#if OS(DARWIN) && (TARGET_OS_IOS && !(defined(TARGET_OS_MACCATALYST) && TARGET_OS_MACCATALYST))
                   ^
../Source/WTF/wtf/PlatformOS.h:72:19: warning: 'TARGET_OS_TV' is not defined, evaluates to 0 [-Wundef]
#if OS(DARWIN) && TARGET_OS_TV
                  ^
../Source/WTF/wtf/PlatformOS.h:77:19: warning: 'TARGET_OS_WATCH' is not defined, evaluates to 0 [-Wundef]
#if OS(DARWIN) && TARGET_OS_WATCH
                  ^
3 warnings generated.
^M[3/4574] Building CXX object Source/WTF/wtf/CMakeFiles/WTF.dir/text/AtomStringImpl.cpp.o^M[4/4574] Build
In file included from ../Source/WTF/wtf/text/AtomStringImpl.cpp:24:
In file included from ../Source/WTF/config.h:26:
In file included from ../Source/WTF/wtf/ExportMacros.h:32:
In file included from ../Source/WTF/wtf/Platform.h:44:
../Source/WTF/wtf/PlatformOS.h:67:20: warning: 'TARGET_OS_IOS' is not defined, evaluates to 0 [-Wundef]
#if OS(DARWIN) && (TARGET_OS_IOS && !(defined(TARGET_OS_MACCATALYST) && TARGET_OS_MACCATALYST))
                   ^
../Source/WTF/wtf/PlatformOS.h:72:19: warning: 'TARGET_OS_TV' is not defined, evaluates to 0 [-Wundef]
#if OS(DARWIN) && TARGET_OS_TV
                  ^
../Source/WTF/wtf/PlatformOS.h:77:19: warning: 'TARGET_OS_WATCH' is not defined, evaluates to 0 [-Wundef
#if OS(DARWIN) && TARGET_OS_WATCH
                  ^
3 warnings generated.
^M[4/4574] Building CXX object Source/WTF/wtf/CMakeFiles/WTF.dir/text/ExternalStringImpl.cpp.o^M[5/4574] B
In file included from ../Source/WTF/wtf/text/ExternalStringImpl.cpp:26:
In file included from ../Source/WTF/config.h:26:
In file included from ../Source/WTF/wtf/ExportMacros.h:32:
In file included from ../Source/WTF/wtf/Platform.h:44:
../Source/WTF/wtf/PlatformOS.h:67:20: warning: 'TARGET_OS_IOS' is not defined, evaluates to 0 [-Wundef]
#if OS(DARWIN) && (TARGET_OS_IOS && !(defined(TARGET_OS_MACCATALYST) && TARGET_OS_MACCATALYST))
                   ^
../Source/WTF/wtf/PlatformOS.h:72:19: warning: 'TARGET_OS_TV' is not defined, evaluates to 0 [-Wundef]
#if OS(DARWIN) && TARGET_OS_TV
                  ^
../Source/WTF/wtf/PlatformOS.h:77:19: warning: 'TARGET_OS_WATCH' is not defined, evaluates to 0 [-Wundef]
#if OS(DARWIN) && TARGET_OS_WATCH
                  ^
3 warnings generated.
^M[5/4574] Building CXX object Source/WTF/wtf/CMakeFiles/WTF.dir/text/StringBuilder.cpp.o^M[6/4574] Buildi
In file included from ../Source/WTF/wtf/text/StringBuilder.cpp:27:
In file included from ../Source/WTF/config.h:26:
In file included from ../Source/WTF/wtf/ExportMacros.h:32:
In file included from ../Source/WTF/wtf/Platform.h:44:
../Source/WTF/wtf/PlatformOS.h:67:20: warning: 'TARGET_OS_IOS' is not defined, evaluates to 0 [-Wundef]
#if OS(DARWIN) && (TARGET_OS_IOS && !(defined(TARGET_OS_MACCATALYST) && TARGET_OS_MACCATALYST))
                   ^
../Source/WTF/wtf/PlatformOS.h:72:19: warning: 'TARGET_OS_TV' is not defined, evaluates to 0 [-Wundef
#if OS(DARWIN) && TARGET_OS_TV
                  ^
../Source/WTF/wtf/PlatformOS.h:77:19: warning: 'TARGET_OS_WATCH' is not defined, evaluates to 0 [-Wundef]
#if OS(DARWIN) && TARGET_OS_WATCH
                  ^
3 warnings generated.
^M[6/4574] Building CXX object Source/WTF/wtf/CMakeFiles/WTF.dir/text/StringBuilderJSON.cpp.o^M[7/4574] Bu
In file included from ../Source/WTF/wtf/text/StringBuilderJSON.cpp:12:
In file included from ../Source/WTF/config.h:26:
In file included from ../Source/WTF/wtf/ExportMacros.h:32:
In file included from ../Source/WTF/wtf/Platform.h:44:
../Source/WTF/wtf/PlatformOS.h:67:20: warning: 'TARGET_OS_IOS' is not defined, evaluates to 0 [-Wundef]
#if OS(DARWIN) && (TARGET_OS_IOS && !(defined(TARGET_OS_MACCATALYST) && TARGET_OS_MACCATALYST))
                   ^
../Source/WTF/wtf/PlatformOS.h:72:19: warning: 'TARGET_OS_TV' is not defined, evaluates to 0 [-Wundef]
#if OS(DARWIN) && TARGET_OS_TV
                  ^
../Source/WTF/wtf/PlatformOS.h:77:19: warning: 'TARGET_OS_WATCH' is not defined, evaluates to 0 [-Wundef]
#if OS(DARWIN) && TARGET_OS_WATCH
                  ^
3 warnings generated.
^M[7/4574] Building CXX object Source/WTF/wtf/CMakeFiles/WTF.dir/text/StringImpl.cpp.o^M[8/4574] Building
In file included from ../Source/WTF/wtf/text/StringImpl.cpp:25:
In file included from ../Source/WTF/config.h:26:
In file included from ../Source/WTF/wtf/ExportMacros.h:32:
In file included from ../Source/WTF/wtf/Platform.h:44:
../Source/WTF/wtf/PlatformOS.h:67:20: warning: 'TARGET_OS_IOS' is not defined, evaluates to 0 [-Wundef]
#if OS(DARWIN) && (TARGET_OS_IOS && !(defined(TARGET_OS_MACCATALYST) && TARGET_OS_MACCATALYST))
#if OS(DARWIN) && TARGET_OS_TV
                  ^
../Source/WTF/wtf/PlatformOS.h:77:19: warning: 'TARGET_OS_WATCH' is not defined, evaluates to 0 [-Wundef]
#if OS(DARWIN) && TARGET_OS_WATCH
                  ^
3 warnings generated.
^M[8/4574] Building CXX object Source/WTF/wtf/CMakeFiles/WTF.dir/text/StringView.cpp.o^M[9/4574] Building
In file included from ../Source/WTF/wtf/text/StringView.cpp:27:
In file included from ../Source/WTF/config.h:26:
In file included from ../Source/WTF/wtf/ExportMacros.h:32:
In file included from ../Source/WTF/wtf/Platform.h:44:
../Source/WTF/wtf/PlatformOS.h:67:20: warning: 'TARGET_OS_IOS' is not defined, evaluates to 0 [-Wundef]
#if OS(DARWIN) && (TARGET_OS_IOS && !(defined(TARGET_OS_MACCATALYST) && TARGET_OS_MACCATALYST))
                   ^
../Source/WTF/wtf/PlatformOS.h:72:19: warning: 'TARGET_OS_TV' is not defined, evaluates to 0 [-Wundef]
#if OS(DARWIN) && TARGET_OS_TV
                  ^
../Source/WTF/wtf/PlatformOS.h:77:19: warning: 'TARGET_OS_WATCH' is not defined, evaluates to 0 [-Wundef]
#if OS(DARWIN) && TARGET_OS_WATCH
                  ^
3 warnings generated.
^M[9/4574] Generating ../../../DerivedSources/ForwardingHeaders/wtf/CountingLock.h^M[10/4574] Generating .
FAILED: Source/ThirdParty/xdgmime/CMakeFiles/xdgmime.dir/src/xdgmimealias.c.o
/nix/store/d4p8v32sivk3zj3jklx3irswbwwigxcd-clang-wrapper-7.1.0/bin/clang -DBUILDING_GTK__=1 -DBUILDING_WI
../Source/ThirdParty/xdgmime/src/xdgmimealias.c:29:10: fatal error: 'cmakeconfig.h' file not found
#include "cmakeconfig.h"
         ^~~~~~~~~~~~~~~
1 error generated.
ninja: build stopped: subcommand failed.
