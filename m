From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oil: 0.8.1 -> 0.8.3
Date: Tue, 03 Nov 2020 23:32:02 +0000
Message-ID: <102639.c721429128@nixpkgs.nixlore.dev>
In-Reply-To: <102639@nixpkgs.nixlore.dev>
References: <102639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102639#issuecomment-721429128
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oil fails with:

```
  setting SOURCE_DATE_EPOCH to timestamp 1581528597 of file krb5-1.18/doc/pdf/user.pdf                                                                                              [15/350]  patching sources                                                                                                                                                                            configuring                                                                                                                                                                                 configure flags: --disable-static --prefix=/nix/store/jp9qx05m2i9dhanc2db46h5mv3dls308-libkrb5-1.18 --bindir=/nix/store/jp9qx05m2i9dhanc2db46h5mv3dls308-libkrb5-1.18/bin --sbindir=/nix/store/jp9qx05m2i9dhanc2db46h5mv3dls308-libkrb5-1.18/sbin --includedir=/nix/store/xafibwv7c769afmmz5ayq2y1hx61a4x9-libkrb5-1.18-dev/include --oldincludedir=/nix/store/xafibwv7c769afmmz5ayq2y1hx61a4x9-libkrb5-1.18-dev/include --mandir=/nix/store/jp9qx05m2i9dhanc2db46h5mv3dls308-libkrb5-1.18/share/man --infodir=/nix/store/jp9qx05m2i9dhanc2db46h5mv3dls308-libkrb5-1.18/share/info --docdir=/nix/store/jp9qx05m2i9dhanc2db46h5mv3dls308-libkrb5-1.18/share/doc/krb5 --libdir=/nix/store/jp9qx05m2i9dhanc2db46h5mv3dls308-libkrb5-1.18/lib --libexecdir=/nix/store/jp9qx05m2i9dhanc2db46h5mv3dls308-libkrb5-1.18/libexec --localedir=/nix/store/jp9qx05m2i9dhanc2db46h5mv3dls308-libkrb5-1.18/share/locale --with-tcl=no --localstatedir=/var/lib                            /nix/store/8qagiljbmjs1m6ndchl7b2h9b2vvcx7x-stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory                                                          builder for '/nix/store/zy7anr0dxmx7qb6x0wy6hizbjx10sdj1-libssh2-1.9.0.drv' failed with exit code 126; last 10 log lines:                                                                     applying patch /nix/store/1daca2rbzdl68p713h10ak548bbqbnkb-CVE-2019-17498.patch                                                                                                             patching file src/packet.c                                                                                                                                                                  patching file src/packet.c                                                                                                                                                                  patching file src/packet.c                                                                                                                                                                  patching file src/packet.c                                                                                                                                                                  patching file src/packet.c                                                                                                                                                                  configuring
  fixing libtool script ./ltmain.sh
  configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/2ym0zld1n8zj6k01bz3zwc32h5ixkpff-libssh2-1.9.0 --bindir=/nix/store/2ym0zld1n8zj6k01bz3zwc32h5ixkpff-libssh2-1.9.0/bin --sbindir=/nix/store/2ym0zld1n8zj6k01bz3zwc32h5ixkpff-libssh2-1.9.0/sbin --includedir=/nix/store/a0c93byg5jlrwhxrx5fwpy9r96n2ama5-libssh2-1.9.0-dev/include --oldincludedir=/nix/store/a0c93byg5jlrwhxrx5fwpy9r96n2ama5-libssh2-1.9.0-dev/include --mandir=/nix/store/2ym0zld1n8zj6k01bz3zwc32h5ixkpff-libssh2-1.9.0/share/man --infodir=/nix/store/2ym0zld1n8zj6k01bz3zwc32h5ixkpff-libssh2-1.9.0/share/info --docdir=/nix/store/2ym0zld1n8zj6k01bz3zwc32h5ixkpff-libssh2-1.9.0/share/doc/libssh2 --libdir=/nix/store/2ym0zld1n8zj6k01bz3zwc32h5ixkpff-libssh2-1.9.0/lib --libexecdir=/nix/store/2ym0zld1n8zj6k01bz3zwc32h5ixkpff-libssh2-1.9.0/libexec --localedir=/nix/store/2ym0zld1n8zj6k01bz3zwc32h5ixkpff-libssh2-1.9.0/share/locale
  /nix/store/8qagiljbmjs1m6ndchl7b2h9b2vvcx7x-stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
builder for '/nix/store/hrfrbk66rk8djvv7akzvqbdzwjqixh53-nghttp2-1.41.0.drv' failed with exit code 126; last 9 log lines:
  unpacking sources
  unpacking source archive /nix/store/fwq6c962lrnx8al2r9aqdqskprhqqvw5-nghttp2-1.41.0.tar.bz2
  source root is nghttp2-1.41.0
  setting SOURCE_DATE_EPOCH to timestamp 1591099824 of file nghttp2-1.41.0/doc/types.rst
  patching sources
  configuring
  fixing libtool script ./ltmain.sh
  configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/h620l5mvx3cqkz8qlcqz9xy7ymlnhc84-nghttp2-1.41.0 --bindir=/nix/store/grs1fngy3gfc1z57f07xpak3ipjbzb3g-nghttp2-1.41.0-bin/bin --sbindir=/nix/store/grs1fngy3gfc1z57f07xpak3ipjbzb3g-nghttp2-1.41.0-bin/sbin --includedir=/nix/store/zycvny6d96hsy23xi2rkxwygfp8qafgd-nghttp2-1.41.0-dev/include --oldincludedir=/nix/store/zycvny6d96hsy23xi2rkxwygfp8qafgd-nghttp2-1.41.0-dev/include --mandir=/nix/store/grs1fngy3gfc1z57f07xpak3ipjbzb3g-nghttp2-1.41.0-bin/share/man --infodir=/nix/store/grs1fngy3gfc1z57f07xpak3ipjbzb3g-nghttp2-1.41.0-bin/share/info --docdir=/nix/store/h620l5mvx3cqkz8qlcqz9xy7ymlnhc84-nghttp2-1.41.0/share/doc/nghttp2 --libdir=/nix/store/lcmg5j62vsai48da8m5v95nphsibibag-nghttp2-1.41.0-lib/lib --libexecdir=/nix/store/lcmg5j62vsai48da8m5v95nphsibibag-nghttp2-1.41.0-lib/libexec --localedir=/nix/store/lcmg5j62vsai48da8m5v95nphsibibag-nghttp2-1.41.0-lib/share/locale --with-spdylay=no --disable-examples --enable-app --disable-python-bindings
  /nix/store/8qagiljbmjs1m6ndchl7b2h9b2vvcx7x-stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
cannot build derivation '/nix/store/rfxir70a3gwdirpdrss7m1wlxccfl508-curl-7.73.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/cazpvk9z1vmlqdv81kyn2bxfk0kdfq0s-oil-0.8.3.tar.xz.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/py7m8z8xgnmj5vzhgdxpl1a76vljx074-oil-0.8.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jvkrxf4pbnpism4094adnbwrr4n5jj33-env.drv': 1 dependencies couldn't be built
```
