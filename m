From: "nasyxx" <nasyxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: macOS darwin.network_cmds build failed
Date: Thu, 01 Apr 2021 05:17:14 +0000
Message-ID: <118195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118195
X-GitHub-Login: nasyxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Looks like it is a typo.  But I'm not sure.
```
/nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/include/c++/v1/__nullptr:55:1: error: unknown type name 'namespace'
namespace std
^
/nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/include/c++/v1/__nullptr:55:14: error: expected ';' after top level declarator
namespace std
```
Full log
```
> nix-shell -p darwin.network_cmds
this derivation will be built:
  /nix/store/8fjfys65ggyx5xrn4vg4747x4qpwpk9h-network_cmds-481.20.1.drv
building '/nix/store/8fjfys65ggyx5xrn4vg4747x4qpwpk9h-network_cmds-481.20.1.drv'...
unpacking sources
unpacking source archive /nix/store/hbng3hbkj8cjzmfgnmkrrp7qy3i5dqd2-network_cmds-481.20.1.tar.gz
source root is network_cmds-481.20.1
setting SOURCE_DATE_EPOCH to timestamp 1443474605 of file network_cmds-481.20.1/unbound/doc/README.svn
patching sources
configuring
fixing libtool script ./unbound/ltmain.sh
no configure script, doing nothing
building
running xcodebuild
Build settings from the command line:
    DERIVED_DATA_DIR=.
    OBJROOT=/private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1/Intermediates
    SDKROOT=MacOSX10.12
    SYMROOT=/private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1/Products

=== BUILD TARGET unbound OF PROJECT network_cmds WITH THE DEFAULT CONFIGURATION (Release) ===

Check dependencies

Write auxiliary files
/bin/mkdir -p /private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1/Intermediates/network_cmds.build/Release/unbound.build
write-file /private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1/Intermediates/network_cmds.build/Release/unbound.build/unbound.hmap
write-file /private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1/Intermediates/network_cmds.build/Release/unbound.build/unbound-own-target-headers.hmap
write-file /private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1/Intermediates/network_cmds.build/Release/unbound.build/unbound-all-target-headers.hmap
write-file /private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1/Intermediates/network_cmds.build/Release/unbound.build/unbound-all-non-framework-target-headers.hmap
write-file /private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1/Intermediates/network_cmds.build/Release/unbound.build/unbound-generated-files.hmap
write-file /private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1/Intermediates/network_cmds.build/Release/unbound.build/unbound-project-headers.hmap
/bin/mkdir -p /private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1/Intermediates/network_cmds.build/Release/unbound.build/Objects-normal/x86_64
write-file /private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1/Intermediates/network_cmds.build/Release/unbound.build/Objects-normal/x86_64/unbound.LinkFileList

Create product structure

CompileC /private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1/Intermediates/network_cmds.build/Release/unbound.build/Objects-normal/x86_64/val_nsec.o unbound/validator/val_nsec.c normal x86_64 c com.apple.compilers.llvm.clang.1_0.compiler
    cd /private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1
    export DEVELOPER_DIR=/nix/store/g1vxj28zczw76b9gldpxs6xxrdfn8wgn-xcodebuild-0.1.2-pre
    export PATH=/nix/store/bcn3s3m68b2gvsyrzi5086nxlqw0ark1-Platforms/MacOSX.platform/Developer/usr/bin:/nix/store/bcn3s3m68b2gvsyrzi5086nxlqw0ark1-Platforms/MacOSX.platform/usr/local/bin:/nix/store/bcn3s3m68b2gvsyrzi5086nxlqw0ark1-Platforms/MacOSX.platform/usr/bin:/nix/store/bcn3s3m68b2gvsyrzi5086nxlqw0ark1-Platforms/MacOSX.platform/usr/local/bin:/nix/store/kd9yd2s4scdxar941i4114w6s4x0r7b8-Toolchains/XcodeDefault.xctoolchain/usr/bin:/nix/store/kd9yd2s4scdxar941i4114w6s4x0r7b8-Toolchains/XcodeDefault.xctoolchain/usr/libexec:/nix/store/g1vxj28zczw76b9gldpxs6xxrdfn8wgn-xcodebuild-0.1.2-pre/usr/bin:/nix/store/g1vxj28zczw76b9gldpxs6xxrdfn8wgn-xcodebuild-0.1.2-pre/usr/local/bin:/nix/store/g1vxj28zczw76b9gldpxs6xxrdfn8wgn-xcodebuild-0.1.2-pre/Tools:/nix/store/g1vxj28zczw76b9gldpxs6xxrdfn8wgn-xcodebuild-0.1.2-pre/bin:/nix/store/kd9yd2s4scdxar941i4114w6s4x0r7b8-Toolchains/XcodeDefault.xctoolchain/bin:/nix/store/l3zvd3g9jwc7vq4jnfnz7xh7zvvplxn7-clang-wrapper-7.1.0/bin:/nix/store/94yzw5n7fxx8zy8xp4yq45pz4wdw74vw-clang-7.1.0/bin:/nix/store/5hcln5ydxnwhc9dbaf55sqkry7r29ncd-coreutils-8.32/bin:/nix/store/fgbkzkmzjp3q3b8p8rmf867xdsbyvjbn-cctools-binutils-darwin-wrapper-949.0.1/bin:/nix/store/s31f50385mj95q0ws54g2m3msxshvmkd-cctools-binutils-darwin-949.0.1/bin:/nix/store/fi7i2a33pmcvddvvpyvy8y2c1d02b0nk-openssl-1.0.2u-bin/bin:/nix/store/jrrd7mznjg7alcsv397d2d0p1iimwgdj-libpcap-1.10.0/bin:/nix/store/c27g06bwn101ca9jp8vdmqzr1zs7yhnj-developer_cmds-62/bin:/nix/store/wyfx47i37bzqny2c5mjpbsss5rzw9sb4-findutils-4.7.0/bin:/nix/store/35ggwcsfh3r025sp6z6yzrghyd40lw28-diffutils-3.7/bin:/nix/store/k0jin7qlhjgl6pdypnidzcg1gwgk1zhm-gnused-4.8/bin:/nix/store/w0cd23xv69kvrwbvyl5hbsx5q5fpf6if-gnugrep-3.6/bin:/nix/store/h5a3swvrlm878i6qrhnv77in6y7pmyyk-gawk-5.1.0/bin:/nix/store/0zaqix1m67ab18da3rrg582fakzay0j6-gnutar-1.34/bin:/nix/store/jbxngsmvp45x19nyrp2ffijx5nh0xm8s-gzip-1.10/bin:/nix/store/chjc0klrlrj81w491wn5fpn60ivb6dmc-bzip2-1.0.6.0.2-bin/bin:/nix/store/x1j8srrnl97ahjpajggh9vpnzp9hrvjb-gnumake-4.3/bin:/nix/store/74shlfgb18717ixjlpivpxd7iqcyhyn5-bash-4.4-p23/bin:/nix/store/d46s718n1zazbm72aa36zin5dwmfys4l-patch-2.7.6/bin:/nix/store/aik85pqs765f8y2p31x0px6fl3grf5kz-xz-5.2.5-bin/bin
    /nix/store/kd9yd2s4scdxar941i4114w6s4x0r7b8-Toolchains/XcodeDefault.xctoolchain/usr/bin/clang -x c -arch x86_64 -isysroot /nix/store/rs13ifpgwswvspiccwljxdlhgd7p4p4n-SDKs/MacOSX10.12.sdk -mmacosx-version-min=10.12 -fmessage-length=0 -fdiagnostics-show-note-include-stack -fmacro-backtrace-limit=0 -std=gnu99 -fmodules -Wnon-modular-include-in-framework-module -Werror=non-modular-include-in-framework-module -fmodules-prune-after=345600 -fmodules-prune-interval=86400 -fmodules-cache-path=./ModuleCache -DUSE_RFC2292BIS=1 -D__APPLE_USE_RFC_3542=1 -D__APPLE_API_OBSOLETE=1 -fasm-blocks -fstrict-aliasing -fpascal-strings -Os -g -Wno-trigraphs -Wno-empty-body -Winfinite-recursion -Wno-deprecated-declarations -Wno-missing-field-initializers -Wno-newline-eof -Wno-missing-prototypes -Wpointer-sign -Wno-return-type -Wswitch -Wno-four-char-constants -Wno-conversion -Wno-bool-conversion -Wno-constant-conversion -Wno-enum-conversion -Wno-int-conversion -Wno-sign-conversion -Wno-shorten-64-to-32 -Wno-missing-braces -Wparentheses -Wno-shadow -Wno-uninitialized -Wno-unknown-pragmas -Wunused-function -Wno-unused-label -Wno-unused-parameter -Wunused-value -Wno-unused-variable -I/private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1/Intermediates/network_cmds.build/Release/unbound.build/unbound.hmap -I/private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1/Products/Release/include -I/private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1/Intermediates/network_cmds.build/Release/unbound.build/DerivedSources/x86_64 -I/private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1/Intermediates/network_cmds.build/Release/unbound.build/DerivedSources -F/private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1/Products/Release -Wall -MMD -MT dependencies -MF /private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1/Intermediates/network_cmds.build/Release/unbound.build/Objects-normal/x86_64/val_nsec.d -c /private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1/unbound/validator/val_nsec.c -o /private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1/Intermediates/network_cmds.build/Release/unbound.build/Objects-normal/x86_64/val_nsec.o
While building module 'std' imported from /private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1/unbound/config.h:744:
In file included from <module-includes>:12:
In file included from /nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/include/c++/v1/ccomplex:21:
In file included from /nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/include/c++/v1/complex:244:
In file included from /nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/include/c++/v1/type_traits:402:
In file included from /nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/include/c++/v1/cstddef:45:
/nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/include/c++/v1/__nullptr:55:1: error: unknown type name 'namespace'
namespace std
^
/nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/include/c++/v1/__nullptr:55:14: error: expected ';' after top level declarator
namespace std
             ^
While building module 'std' imported from /private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1/unbound/config.h:744:
In file included from <module-includes>:12:
In file included from /nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/include/c++/v1/ccomplex:21:
In file included from /nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/include/c++/v1/complex:244:
In file included from /nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/include/c++/v1/type_traits:402:
/nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/include/c++/v1/cstddef:50:7: error: expected ';' after top level declarator
using ::size_t;
      ^
/nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/include/c++/v1/cstddef:50:8: error: expected identifier or '('
using ::size_t;
       ^
/nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/include/c++/v1/cstddef:60:1: error: unknown type name '_LIBCPP_END_NAMESPACE_STD'
_LIBCPP_END_NAMESPACE_STD
^
/nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/include/c++/v1/cstddef:113:27: error: expected identifier or '('
#endif  // _LIBCPP_CSTDDEF
                          ^
While building module 'std' imported from /private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1/unbound/config.h:744:
In file included from <module-includes>:12:
In file included from /nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/include/c++/v1/ccomplex:21:
In file included from /nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/include/c++/v1/complex:244:
/nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/include/c++/v1/type_traits:408:1: error: unknown type name '_LIBCPP_BEGIN_NAMESPACE_STD'
_LIBCPP_BEGIN_NAMESPACE_STD
^
/nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/include/c++/v1/type_traits:410:9: error: expected ';' after top level declarator
template <class _T1, class _T2> struct _LIBCPP_TEMPLATE_VIS pair;
        ^
/nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/include/c++/v1/type_traits:411:1: error: unknown type name 'template'
template <class _Tp> class _LIBCPP_TEMPLATE_VIS reference_wrapper;
^
/nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/include/c++/v1/type_traits:411:10: error: expected identifier or '('
template <class _Tp> class _LIBCPP_TEMPLATE_VIS reference_wrapper;
         ^
/nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/include/c++/v1/type_traits:412:1: error: unknown type name 'template'
template <class _Tp> struct _LIBCPP_TEMPLATE_VIS hash;
^
/nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/include/c++/v1/type_traits:412:10: error: expected identifier or '('
template <class _Tp> struct _LIBCPP_TEMPLATE_VIS hash;
         ^
/nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/include/c++/v1/type_traits:414:1: error: unknown type name 'template'
template <class>
^
/nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/include/c++/v1/type_traits:414:10: error: expected identifier or '('
template <class>
         ^
/nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/include/c++/v1/type_traits:417:1: error: unknown type name 'template'
template <class _Tp>
^
/nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/include/c++/v1/type_traits:417:10: error: expected identifier or '('
template <class _Tp>
         ^
/nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/include/c++/v1/type_traits:420:1: error: unknown type name 'template'
template <class _Tp, bool>
^
/nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/include/c++/v1/type_traits:420:10: error: expected identifier or '('
template <class _Tp, bool>
         ^
/nix/store/mcbg6bs7n5rph8v952hjrbphca84xz63-libc++-7.1.0/include/c++/v1/type_traits:423:1: error: unknown type name 'template'
template <bool _Bp, class _If, class _Then>
^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
In file included from /private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1/unbound/validator/val_nsec.c:43:
/private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1/unbound/config.h:744:10: fatal error: could not build module 'std'
#include <string.h>
 ~~~~~~~~^
21 errors generated.

** BUILD FAILED **

The following build commands failed:
    CompileC /private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1/Intermediates/network_cmds.build/Release/unbound.build/Objects-normal/x86_64/val_nsec.o unbound/validator/val_nsec.c normal x86_64 c com.apple.compilers.llvm.clang.1_0.compiler
(1 failure)
error: builder for '/nix/store/8fjfys65ggyx5xrn4vg4747x4qpwpk9h-network_cmds-481.20.1.drv' failed with exit code 1
```
**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p darwin.network_cmds`

**Expected behavior**

darwin.network_cmds build.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.3.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - channels(Nasy): `"home-manager, nasy-pynix, nixpkgs"`
 - nixpkgs: `/Users/Nasy/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118195
