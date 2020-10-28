From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ffmpeg-full build fails
Date: Wed, 28 Oct 2020 19:51:24 +0000
Message-ID: <101966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101966
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
ffmpeg-full, which is needed for kdenlive, fails to build

full log: https://gist.github.com/davidak/1d5270901cd02f937962fe362a485278
```
[root@gaming:~]# nixos-rebuild switch
building Nix...
building the system configuration...
trace: warning: The option `i18n.consoleKeyMap' defined in `/root/nixos/services/localization.nix' has been renamed to `console.keyMap'.
trace: warning: The option `i18n.consoleFont' defined in `/root/nixos/services/localization.nix' has been renamed to `console.font'.
these derivations will be built:
  /nix/store/sln55nr69smywji8gk5xlfv5d0g0l91h-ffmpeg-full-4.3.1.drv
  /nix/store/f31dgskq52yizvl5v58v0rpgyxg8b55w-kdenlive-20.08.1.drv
  /nix/store/zm9zyjp54a8cpzrqb9ci9hw9wwx8gwn9-system-path.drv
  /nix/store/a2kkka2lnp6ciziwz8857yszsj4j1hv9-dbus-1.drv
  /nix/store/21xfkdalyzfg3p9dw4nhwmzfi40l2iqp-unit-systemd-fsck-.service.drv
  /nix/store/bj6y26v6q4xglq98k8rhpv8pxn8xiks1-unit-accounts-daemon.service.drv
  /nix/store/fyls107zkcfxrqc5ishwrhn1vrgq6v9d-unit-polkit.service.drv
  /nix/store/rhqn43c8x3h6484nb7ci1bm3y6d9rkm6-unit-dbus.service.drv
  /nix/store/x0mwbpnfhm21mgkw1ap94riq2k46mpp0-system-units.drv
  /nix/store/gwaxy2ajxjs104vy4dwqrms3bg584ax8-unit-dbus.service.drv
  /nix/store/zaw6f7ah2184pnj7gd7pfp8vfiw0mnjq-user-units.drv
  /nix/store/ymy9ppga7ihxpcx0s340mnrvd5sjjpix-etc.drv
  /nix/store/10scp1sfvqr8h8qn1hji13053hndhnpz-nixos-system-gaming-20.09.1469.13d0c311e3a.drv
building '/nix/store/sln55nr69smywji8gk5xlfv5d0g0l91h-ffmpeg-full-4.3.1.drv'...
unpacking sources
unpacking source archive /nix/store/2853lgnwdg6dandsckh3rrfz88nh6qi2-ffmpeg-4.3.1.tar.bz2
source root is ffmpeg-4.3.1
setting SOURCE_DATE_EPOCH to timestamp 1594463972 of file ffmpeg-4.3.1/libavutil/common.h
patching sources
patching script interpreter paths in .
./ffbuild/pkgconfig_generate.sh: interpreter directive changed from "/bin/sh" to "/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/sh"
./ffbuild/version.sh: interpreter directive changed from "/bin/sh" to "/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/sh"
./tests/fate.sh: interpreter directive changed from " /bin/sh" to "/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/sh"
./tests/fate/source-check.sh: interpreter directive changed from "/bin/sh" to "/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/sh"
./tests/fate-run.sh: interpreter directive changed from " /bin/sh" to "/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/sh"
./tests/copycooker.sh: interpreter directive changed from "/bin/sh" to "/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/sh"
./doc/doxy-wrapper.sh: interpreter directive changed from "/bin/sh" to "/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/sh"
./compat/windows/makedef: interpreter directive changed from "/bin/sh" to "/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/sh"
./compat/windows/mslink: interpreter directive changed from "/bin/sh" to "/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/sh"
./compat/cuda/ptx2c.sh: interpreter directive changed from "/bin/sh" to "/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/sh"
./compat/solaris/make_sunver.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/38vxlxrvg3yji3jms44qn94lxdysbj5j-perl-5.32.0/bin/perl"
./tools/target_dec_fate.sh: interpreter directive changed from "/bin/sh" to "/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/sh"
./tools/unwrap-diff: interpreter directive changed from "/bin/sh" to "/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/sh"
./tools/gen-rc: interpreter directive changed from "/bin/sh" to "/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/sh"
./tools/cl2c: interpreter directive changed from "/bin/sh" to "/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/sh"
./tools/make_chlayout_test: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/38vxlxrvg3yji3jms44qn94lxdysbj5j-perl-5.32.0/bin/perl"
./tools/dvd2concat: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/38vxlxrvg3yji3jms44qn94lxdysbj5j-perl-5.32.0/bin/perl"
./tools/missing_codec_desc: interpreter directive changed from "/bin/sh" to "/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/sh"
./tools/clean-diff: interpreter directive changed from "/bin/sh" to "/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/sh"
./tools/patcheck: interpreter directive changed from "/bin/sh" to "/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/sh"
./tools/plotframes: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/38vxlxrvg3yji3jms44qn94lxdysbj5j-perl-5.32.0/bin/perl"
./tools/bisect-create: interpreter directive changed from "/bin/sh" to "/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/sh"
./tools/libav-merge-next-commit: interpreter directive changed from "/bin/sh" to "/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/sh"
./tools/murge: interpreter directive changed from "/bin/sh" to "/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/sh"
./configure: interpreter directive changed from "/bin/sh" to "/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/sh"
configuring
configure flags: --disable-static --prefix=/nix/store/nzr3y5mgf2gj2zax20nj5glmvhr46y43-ffmpeg-full-4.3.1 --target_os=linux --arch=x86_64 --enable-gpl --enable-version3 --disable-nonfree --enable-shared --enable-pic --disable-small --enable-runtime-cpudetect --disable-lto --enable-gray --enable-swscale-alpha --enable-hardcoded-tables --enable-safe-bitstream-reader --enable-pthreads --disable-w32threads --disable-os2threads --enable-network --enable-pixelutils --enable-ffmpeg --enable-ffplay --enable-ffprobe --enable-avcodec --enable-avdevice --enable-avfilter --enable-avformat --enable-avresample --enable-avutil --enable-postproc --enable-swresample --enable-swscale --enable-doc --disable-htmlpages --enable-manpages --disable-podpages --disable-txtpages --enable-bzlib --enable-libcelt --enable-libdav1d --disable-libfdk-aac --disable-libflite --enable-fontconfig --enable-libfreetype --enable-frei0r --enable-libfribidi --enable-libgme --enable-gnutls --enable-libgsm --enable-ladspa --enable-libmp3lame --enable-libaom --enable-libass --enable-libbluray --enable-libbs2b --enable-libdc1394 --enable-iconv --enable-libjack --enable-libmfx --enable-libmodplug --enable-libmysofa --enable-libopus --enable-librsvg --enable-libsrt --enable-libssh --enable-libtheora --enable-libv4l2 --enable-vaapi --enable-vdpau --enable-libvorbis --enable-libvmaf --enable-libvpx --enable-libwebp --enable-xlib --enable-libxcb --enable-libxcb-shm --enable-libxcb-xfixes --enable-libxcb-shape --enable-lzma --enable-nvenc --enable-openal --enable-libopencore-amrnb --disable-opengl --enable-libopenjpeg --disable-openssl --enable-libpulse --disable-librav1e --enable-librtmp --enable-sdl2 --enable-libsoxr --enable-libspeex --enable-libvidstab --enable-libvo-amrwbenc --enable-libwavpack --enable-libx264 --enable-libx265 --enable-libxavs --enable-libxvid --enable-libzmq --enable-zlib --disable-debug --enable-optimizations --disable-extra-warnings --disable-stripping
install prefix            /nix/store/nzr3y5mgf2gj2zax20nj5glmvhr46y43-ffmpeg-full-4.3.1
source path               .
C compiler                gcc
C library                 glibc
ARCH                      x86 (generic)
big-endian                no
runtime cpu detection     yes
standalone assembly       yes
x86 assembler             yasm
MMX enabled               yes
MMXEXT enabled            yes
3DNow! enabled            yes
3DNow! extended enabled   yes
SSE enabled               yes
SSSE3 enabled             yes
AESNI enabled             yes
AVX enabled               yes
AVX2 enabled              yes
AVX-512 enabled           yes
XOP enabled               yes
FMA3 enabled              yes
FMA4 enabled              yes
i686 features enabled     yes
CMOV is fast              yes
EBX available             yes
EBP available             yes
debug symbols             no
strip symbols             no
optimize for size         no
optimizations             yes
static                    no
shared                    yes
postprocessing support    yes
network support           yes
threading support         pthreads
safe bitstream reader     yes
texi2html enabled         no
perl enabled              yes
pod2man enabled           yes
makeinfo enabled          yes
makeinfo supports HTML    yes

External libraries:
alsa                    libmodplug              libvpx
bzlib                   libmp3lame              libwavpack
frei0r                  libmysofa               libwebp
gnutls                  libopencore_amrnb       libx264
iconv                   libopenjpeg             libx265
ladspa                  libopus                 libxavs
libaom                  libpulse                libxcb
libass                  librsvg                 libxcb_shape
...

CC      libavformat/lrc.o
CC      libavformat/lrcdec.o
CC      libavformat/lrcenc.o
CC      libavformat/lvfdec.o
CC      libavformat/lxfdec.o
libavformat/libsrt.c: In function 'libsrt_set_options_pre':
libavformat/libsrt.c:317:66: error: 'SRTO_STRICTENC' undeclared (first use in this function); did you mean 'SRTO_STATE'?
  317 |         (s->enforced_encryption >= 0 && libsrt_setsockopt(h, fd, SRTO_STRICTENC, "SRTO_STRICTENC", &s->enforced_encryption, sizeof(s->enforced_encryption)) < 0) ||
      |                                                                  ^~~~~~~~~~~~~~
      |                                                                  SRTO_STATE
libavformat/libsrt.c:317:66: note: each undeclared identifier is reported only once for each function it appears in
CC      libavformat/m4vdec.o
libavformat/libsrt.c:336:50: error: 'SRTO_SMOOTHER' undeclared (first use in this function); did you mean 'SRTO_SENDER'?
  336 |         (s->smoother && libsrt_setsockopt(h, fd, SRTO_SMOOTHER, "SRTO_SMOOTHER", s->smoother, strlen(s->smoother)) < 0) ||
      |                                                  ^~~~~~~~~~~~~
      |                                                  SRTO_SENDER
libavformat/libsrt.c: In function 'libsrt_setup':
libavformat/libsrt.c:409:5: warning: 'srt_socket' is deprecated [-Wdeprecated-declarations]
  409 |     fd = srt_socket(cur_ai->ai_family, cur_ai->ai_socktype, 0);
      |     ^~
CC      libavformat/matroska.o
In file included from libavformat/libsrt.c:24:
/nix/store/hb12la092fdrfqxig5a3a1fbb3218dkf-srt-1.4.2/include/srt/srt.h:754:41: note: declared here
  754 | SRT_ATR_DEPRECATED_PX SRT_API SRTSOCKET srt_socket(int, int, int) SRT_ATR_DEPRECATED;
      |                                         ^~~~~~~~~~
make: *** [ffbuild/common.mak:59: libavformat/libsrt.o] Error 1
make: *** Waiting for unfinished jobs....
builder for '/nix/store/sln55nr69smywji8gk5xlfv5d0g0l91h-ffmpeg-full-4.3.1.drv' failed with exit code 2
cannot build derivation '/nix/store/f31dgskq52yizvl5v58v0rpgyxg8b55w-kdenlive-20.08.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zm9zyjp54a8cpzrqb9ci9hw9wwx8gwn9-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/10scp1sfvqr8h8qn1hji13053hndhnpz-nixos-system-gaming-20.09.1469.13d0c311e3a.drv': 1 dependencies couldn't be built
error: build of '/nix/store/10scp1sfvqr8h8qn1hji13053hndhnpz-nixos-system-gaming-20.09.1469.13d0c311e3a.drv' failed
```
**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build "<nixpkgs>" -A ffmpeg-full -I nixpkgs=channel:nixpkgs-unstable`

**Expected behavior**
build not fail

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@codyopel

**Metadata**
20.09 with kdenlive from unstable

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101966
