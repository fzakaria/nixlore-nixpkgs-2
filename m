From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutar: make reproducible by default
Date: Mon, 09 Oct 2023 12:21:27 +0000
Message-ID: <107251.c1752907716@nixpkgs.nixlore.dev>
In-Reply-To: <107251@nixpkgs.nixlore.dev>
References: <107251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107251#issuecomment-1752907716
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pasting here the issue from OfBorg:
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sj3dyqd0yy2lslc12bc6smhck2j9mn6z-remove-references-to
checking for references to /build/ in /nix/store/sj3dyqd0yy2lslc12bc6smhck2j9mn6z-remove-references-to...
patching script interpreter paths in /nix/store/sj3dyqd0yy2lslc12bc6smhck2j9mn6z-remove-references-to
unpacking sources
unpacking source archive /nix/store/pq4bmqcrz01fmb601qkmfk49454dv5m9-autoconf-archive-2023.02.20.tar.xz
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/pq4bmqcrz01fmb601qkmfk49454dv5m9-autoconf-archive-2023.02.20.tar.xz
unpacking sources
unpacking source archive /nix/store/nsn87chkfybpsildscrgd5mla673d11p-gc-8.2.2.tar.gz
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/nsn87chkfybpsildscrgd5mla673d11p-gc-8.2.2.tar.gz
unpacking sources
unpacking source archive /nix/store/nsn87chkfybpsildscrgd5mla673d11p-gc-8.2.2.tar.gz
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/nsn87chkfybpsildscrgd5mla673d11p-gc-8.2.2.tar.gz
unpacking sources
unpacking source archive /nix/store/swr7svvw21i75ql1glfvz177p1g7cq6v-c-ares-1.19.1.tar.gz
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/swr7svvw21i75ql1glfvz177p1g7cq6v-c-ares-1.19.1.tar.gz
unpacking sources
unpacking source archive /nix/store/5cg2x1q3h8c96aszgfxiw83wvw1rz574-docbook-xsl-nons-1.79.2.tar.bz2
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/5cg2x1q3h8c96aszgfxiw83wvw1rz574-docbook-xsl-nons-1.79.2.tar.bz2
unpacking sources
unpacking source archive /nix/store/vq0ifa979q5344vxqr98bqfmspyc85an-docbook-xsl-1.79.2.tar.bz2
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/vq0ifa979q5344vxqr98bqfmspyc85an-docbook-xsl-1.79.2.tar.bz2
unpacking sources
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/asmb5ll9nqw7j6mzssii3cxw1ckiwvcp-expand-response-params
shrinking /nix/store/asmb5ll9nqw7j6mzssii3cxw1ckiwvcp-expand-response-params/bin/expand-response-params
checking for references to /build/ in /nix/store/asmb5ll9nqw7j6mzssii3cxw1ckiwvcp-expand-response-params...
patching script interpreter paths in /nix/store/asmb5ll9nqw7j6mzssii3cxw1ckiwvcp-expand-response-params
stripping (with command strip and flags -S -p) in  /nix/store/asmb5ll9nqw7j6mzssii3cxw1ckiwvcp-expand-response-params/bin
unpacking sources
unpacking source archive /nix/store/z0dk90vlwlhm097kka2632wmnjr0izw2-expat-2.5.0.tar.xz
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/z0dk90vlwlhm097kka2632wmnjr0izw2-expat-2.5.0.tar.xz
unpacking sources
unpacking source archive /nix/store/v0m59igyinq3qrbx7fibyal1dx5f6rcq-file-5.45.tar.gz
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/v0m59igyinq3qrbx7fibyal1dx5f6rcq-file-5.45.tar.gz
unpacking sources
unpacking source archive /nix/store/pf0z8yrgmii9z6xhnix174kz6789k9ww-fortify-headers.tar.gz
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/pf0z8yrgmii9z6xhnix174kz6789k9ww-fortify-headers.tar.gz
unpacking sources
unpacking source archive /nix/store/7zs9mp2nqnazrvchlf4bk06mlf7nw1rx-gdbm-1.23.tar.gz
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/7zs9mp2nqnazrvchlf4bk06mlf7nw1rx-gdbm-1.23.tar.gz
unpacking sources
unpacking source archive /nix/store/cy6cw8mzgb3nadwlghvji9a5ciam65r2-getopt-1.1.6.tar.gz
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/cy6cw8mzgb3nadwlghvji9a5ciam65r2-getopt-1.1.6.tar.gz
unpacking sources
unpacking source archive /nix/store/y2h7bqjpc4q9g887w8pbwncjrmr4g9sx-gettext-0.21.1.tar.gz
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/y2h7bqjpc4q9g887w8pbwncjrmr4g9sx-gettext-0.21.1.tar.gz
unpacking sources
patching sources
updateAutotoolsGnuConfigScriptsPhase
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bp33lpnsbaw5ijsrgh0454vxqmaw9a98-gnu-config-2023-07-31
checking for references to /build/ in /nix/store/bp33lpnsbaw5ijsrgh0454vxqmaw9a98-gnu-config-2023-07-31...
patching script interpreter paths in /nix/store/bp33lpnsbaw5ijsrgh0454vxqmaw9a98-gnu-config-2023-07-31
/nix/store/bp33lpnsbaw5ijsrgh0454vxqmaw9a98-gnu-config-2023-07-31/config.sub: interpreter directive changed from "#! /bin/sh" to "/nix/store/b7sbzs0pk7fcwg2dsmrj1l6abimgw0am-bash-5.2-p15/bin/sh"
/nix/store/bp33lpnsbaw5ijsrgh0454vxqmaw9a98-gnu-config-2023-07-31/config.guess: interpreter directive changed from "#! /bin/sh" to "/nix/store/b7sbzs0pk7fcwg2dsmrj1l6abimgw0am-bash-5.2-p15/bin/sh"
unpacking sources
unpacking source archive /nix/store/mcayf992diwks293vs12iwx1ywgm4ijg-m4-1.4.19.tar.bz2
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/mcayf992diwks293vs12iwx1ywgm4ijg-m4-1.4.19.tar.bz2
unpacking sources
unpacking source archive /nix/store/59g3mvnwsjm83h9h67vyrw0r1ab40xbr-gperf-3.1.tar.gz
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/59g3mvnwsjm83h9h67vyrw0r1ab40xbr-gperf-3.1.tar.gz
unpacking sources
unpacking source archive /nix/store/dxhfic9mrb0zdhyaxx651523ws33bklg-icu4c-73_2-src.tgz
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/dxhfic9mrb0zdhyaxx651523ws33bklg-icu4c-73_2-src.tgz
unpacking sources
unpacking source archive /nix/store/9n3d2g1pplp7bacghxkqb73z0fipgn2h-keyutils-1.6.3.tar.gz
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/9n3d2g1pplp7bacghxkqb73z0fipgn2h-keyutils-1.6.3.tar.gz
unpacking sources
unpacking source archive /nix/store/0fl8sk00qqn5ym20wafraizmjxzzpm9c-libcap-ng-0.8.3.tar.gz
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/0fl8sk00qqn5ym20wafraizmjxzzpm9c-libcap-ng-0.8.3.tar.gz
unpacking sources
unpacking source archive /nix/store/2mkgvzqxb3bn4g37hr6qiqz81rmf9df2-libev-4.33.tar.gz
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/2mkgvzqxb3bn4g37hr6qiqz81rmf9df2-libev-4.33.tar.gz
unpacking sources
unpacking source archive /nix/store/pgxpq0lmk4bd0yybaxkb82qlcjx55apn-libffi-3.4.4.tar.gz
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/pgxpq0lmk4bd0yybaxkb82qlcjx55apn-libffi-3.4.4.tar.gz
unpacking sources
unpacking source archive /nix/store/fpf66pbi61806dpr2j3phsckpmvc6my3-libpfm-4.13.0.tar.gz
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/fpf66pbi61806dpr2j3phsckpmvc6my3-libpfm-4.13.0.tar.gz
unpacking sources
unpacking source archive /nix/store/3dm12mfzx4iccdx3v0l739qjn7830clz-libsodium-1.0.18.tar.gz
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/3dm12mfzx4iccdx3v0l739qjn7830clz-libsodium-1.0.18.tar.gz
unpacking sources
unpacking source archive /nix/store/fim96i2pigbmdkkc2rf34f71g9v50i5x-lzip-1.23.tar.gz
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/fim96i2pigbmdkkc2rf34f71g9v50i5x-lzip-1.23.tar.gz
unpacking sources
unpacking source archive /nix/store/dyxwzd4w19giqla96hbdiji3d2x4d0c8-lzo-2.10.tar.gz
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/dyxwzd4w19giqla96hbdiji3d2x4d0c8-lzo-2.10.tar.gz
unpacking sources
unpacking source archive /nix/store/87yibvyd74bkwmfzxy649vg6jk152h86-mailcap-2.1.53.tar.xz
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/87yibvyd74bkwmfzxy649vg6jk152h86-mailcap-2.1.53.tar.xz
unpacking sources
unpacking source archive /nix/store/4v6scm293mfbc0lvf58jz2xzcpqh62gp-pcre-8.45.tar.bz2
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/4v6scm293mfbc0lvf58jz2xzcpqh62gp-pcre-8.45.tar.bz2
unpacking sources
unpacking source archive /nix/store/68iaivqj1m34j679hwnxx0hvimqd2m96-perl-5.38.0.tar.gz
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/68iaivqj1m34j679hwnxx0hvimqd2m96-perl-5.38.0.tar.gz
unpacking sources
unpacking source archive /nix/store/xsfwwp5pcsjdw37v5pfplbbnsf4nwqhc-sqlite-autoconf-3430100.tar.gz
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/xsfwwp5pcsjdw37v5pfplbbnsf4nwqhc-sqlite-autoconf-3430100.tar.gz
unpacking sources
unpacking source archive /nix/store/mpl8b1d623lrq31h9parnwz3jcdyd3cp-tzdata2023c.tar.gz
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/mpl8b1d623lrq31h9parnwz3jcdyd3cp-tzdata2023c.tar.gz
unpacking sources
unpacking source archive /nix/store/0mr3jzmbc6ldg9bzmb0pm1iszwk19grx-unzip60.tar.gz
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/0mr3jzmbc6ldg9bzmb0pm1iszwk19grx-unzip60.tar.gz
waiting for lock on '/nix/store/pm41jk8iph8nl2x35dw26wqymxdw8z1y-pkg-config-0.29.2-man', '/nix/store/psmnxz39rnns71r3yyacrryg98yjwlhr-pkg-config-0.29.2', '/nix/store/y17ycjaxp37vc2l47x56f6rn2wm87sli-pkg-config-0.29.2-doc'...
building '/nix/store/471ryphh5gxqwa8nlx1j095g383rp1xn-pkg-config-0.29.2.drv'...
building '/nix/store/zpz930mvya2qyprnnjcr96rgpp0zb1wx-tcl-package-hook.drv'...
unpacking sources
unpacking source archive /nix/store/349f140sh7m12vy9mp1wkp58axyp06c9-which-2.21.tar.gz
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/349f140sh7m12vy9mp1wkp58axyp06c9-which-2.21.tar.gz
unpacking sources
unpacking source archive /nix/store/83haczzqmdmjjaf73y4fnk1zkcfai9zf-pkg-config-0.29.2.tar.gz
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/83haczzqmdmjjaf73y4fnk1zkcfai9zf-pkg-config-0.29.2.tar.gz
error: builder for '/nix/store/7n96abb6j17hkc6zlw38yrw4svwdxzqj-autoconf-archive-2023.02.20.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/pq4bmqcrz01fmb601qkmfk49454dv5m9-autoconf-archive-2023.02.20.tar.xz
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/pq4bmqcrz01fmb601qkmfk49454dv5m9-autoconf-archive-2023.02.20.tar.xz
       For full logs, run 'nix log /nix/store/7n96abb6j17hkc6zlw38yrw4svwdxzqj-autoconf-archive-2023.02.20.drv'.
error: builder for '/nix/store/j6aalzv3ja80dz36qz5wcz78030jpl4h-boehm-gc-8.2.2.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/nsn87chkfybpsildscrgd5mla673d11p-gc-8.2.2.tar.gz
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/nsn87chkfybpsildscrgd5mla673d11p-gc-8.2.2.tar.gz
       For full logs, run 'nix log /nix/store/j6aalzv3ja80dz36qz5wcz78030jpl4h-boehm-gc-8.2.2.drv'.
error: builder for '/nix/store/q56wylyw611gr4pbclsp29xc59pmjrkn-boehm-gc-8.2.2.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/nsn87chkfybpsildscrgd5mla673d11p-gc-8.2.2.tar.gz
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/nsn87chkfybpsildscrgd5mla673d11p-gc-8.2.2.tar.gz
       For full logs, run 'nix log /nix/store/q56wylyw611gr4pbclsp29xc59pmjrkn-boehm-gc-8.2.2.drv'.
error: builder for '/nix/store/qpj54sp6amlh45zpincq4959ib56l8vm-c-ares-1.19.1.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/swr7svvw21i75ql1glfvz177p1g7cq6v-c-ares-1.19.1.tar.gz
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/swr7svvw21i75ql1glfvz177p1g7cq6v-c-ares-1.19.1.tar.gz
       For full logs, run 'nix log /nix/store/qpj54sp6amlh45zpincq4959ib56l8vm-c-ares-1.19.1.drv'.
error: builder for '/nix/store/vaw0655p4cx7379gnk3cbaaj324xgj2z-docbook-xsl-nons-1.79.2.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/5cg2x1q3h8c96aszgfxiw83wvw1rz574-docbook-xsl-nons-1.79.2.tar.bz2
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/5cg2x1q3h8c96aszgfxiw83wvw1rz574-docbook-xsl-nons-1.79.2.tar.bz2
       For full logs, run 'nix log /nix/store/vaw0655p4cx7379gnk3cbaaj324xgj2z-docbook-xsl-nons-1.79.2.drv'.
error: builder for '/nix/store/wwxw8xg2lld4r55h52cgvjik6ih9izj6-docbook-xsl-ns-1.79.2.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/vq0ifa979q5344vxqr98bqfmspyc85an-docbook-xsl-1.79.2.tar.bz2
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/vq0ifa979q5344vxqr98bqfmspyc85an-docbook-xsl-1.79.2.tar.bz2
       For full logs, run 'nix log /nix/store/wwxw8xg2lld4r55h52cgvjik6ih9izj6-docbook-xsl-ns-1.79.2.drv'.
error: builder for '/nix/store/lbybxpm2n3bdnygffwx1mfrjhllhvxh2-expat-2.5.0.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/z0dk90vlwlhm097kka2632wmnjr0izw2-expat-2.5.0.tar.xz
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/z0dk90vlwlhm097kka2632wmnjr0izw2-expat-2.5.0.tar.xz
       For full logs, run 'nix log /nix/store/lbybxpm2n3bdnygffwx1mfrjhllhvxh2-expat-2.5.0.drv'.
error: builder for '/nix/store/cj6sn8h8vv5d740b0z0bjbjxp6mij80f-file-5.45.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/v0m59igyinq3qrbx7fibyal1dx5f6rcq-file-5.45.tar.gz
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/v0m59igyinq3qrbx7fibyal1dx5f6rcq-file-5.45.tar.gz
       For full logs, run 'nix log /nix/store/cj6sn8h8vv5d740b0z0bjbjxp6mij80f-file-5.45.drv'.
error: builder for '/nix/store/0qa58i9ka15fj029rk8rvbgvqadw95pr-fortify-headers-1.1alpine3.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/pf0z8yrgmii9z6xhnix174kz6789k9ww-fortify-headers.tar.gz
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/pf0z8yrgmii9z6xhnix174kz6789k9ww-fortify-headers.tar.gz
       For full logs, run 'nix log /nix/store/0qa58i9ka15fj029rk8rvbgvqadw95pr-fortify-headers-1.1alpine3.drv'.
error: builder for '/nix/store/sql1cprba1xlkbvp4jlrbnwi91jg5wpz-gdbm-1.23.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/7zs9mp2nqnazrvchlf4bk06mlf7nw1rx-gdbm-1.23.tar.gz
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/7zs9mp2nqnazrvchlf4bk06mlf7nw1rx-gdbm-1.23.tar.gz
       For full logs, run 'nix log /nix/store/sql1cprba1xlkbvp4jlrbnwi91jg5wpz-gdbm-1.23.drv'.
error: builder for '/nix/store/lzg4hrzlpk0h2m0xl7mkyppi0jq8kzn2-getopt-1.1.6.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/cy6cw8mzgb3nadwlghvji9a5ciam65r2-getopt-1.1.6.tar.gz
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/cy6cw8mzgb3nadwlghvji9a5ciam65r2-getopt-1.1.6.tar.gz
       For full logs, run 'nix log /nix/store/lzg4hrzlpk0h2m0xl7mkyppi0jq8kzn2-getopt-1.1.6.drv'.
error: builder for '/nix/store/0xhfs9px9q5vrm2j7scl7l5z2rcyb2d4-gettext-0.21.1.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/y2h7bqjpc4q9g887w8pbwncjrmr4g9sx-gettext-0.21.1.tar.gz
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/y2h7bqjpc4q9g887w8pbwncjrmr4g9sx-gettext-0.21.1.tar.gz
       For full logs, run 'nix log /nix/store/0xhfs9px9q5vrm2j7scl7l5z2rcyb2d4-gettext-0.21.1.drv'.
error: builder for '/nix/store/1ns2sc6cx0cb77sw0q2hzlib56rj9cwn-gnum4-1.4.19.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/mcayf992diwks293vs12iwx1ywgm4ijg-m4-1.4.19.tar.bz2
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/mcayf992diwks293vs12iwx1ywgm4ijg-m4-1.4.19.tar.bz2
       For full logs, run 'nix log /nix/store/1ns2sc6cx0cb77sw0q2hzlib56rj9cwn-gnum4-1.4.19.drv'.
error: builder for '/nix/store/23rrqqwkygfpfwdwyfz7hflscj8id0aj-gperf-3.1.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/59g3mvnwsjm83h9h67vyrw0r1ab40xbr-gperf-3.1.tar.gz
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/59g3mvnwsjm83h9h67vyrw0r1ab40xbr-gperf-3.1.tar.gz
       For full logs, run 'nix log /nix/store/23rrqqwkygfpfwdwyfz7hflscj8id0aj-gperf-3.1.drv'.
error: builder for '/nix/store/3s9da0m0pzxgvmz5iyv5s2ypqips4gqg-icu4c-73.2.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/dxhfic9mrb0zdhyaxx651523ws33bklg-icu4c-73_2-src.tgz
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/dxhfic9mrb0zdhyaxx651523ws33bklg-icu4c-73_2-src.tgz
       For full logs, run 'nix log /nix/store/3s9da0m0pzxgvmz5iyv5s2ypqips4gqg-icu4c-73.2.drv'.
error: builder for '/nix/store/gq8mly6xfrr0b4zczhg842gbv0nsg8wi-keyutils-1.6.3.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/9n3d2g1pplp7bacghxkqb73z0fipgn2h-keyutils-1.6.3.tar.gz
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/9n3d2g1pplp7bacghxkqb73z0fipgn2h-keyutils-1.6.3.tar.gz
       For full logs, run 'nix log /nix/store/gq8mly6xfrr0b4zczhg842gbv0nsg8wi-keyutils-1.6.3.drv'.
error: builder for '/nix/store/113z3j91pk9b2la0nrc1mf4cq10q3ish-libcap-ng-0.8.3.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/0fl8sk00qqn5ym20wafraizmjxzzpm9c-libcap-ng-0.8.3.tar.gz
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/0fl8sk00qqn5ym20wafraizmjxzzpm9c-libcap-ng-0.8.3.tar.gz
       For full logs, run 'nix log /nix/store/113z3j91pk9b2la0nrc1mf4cq10q3ish-libcap-ng-0.8.3.drv'.
error: builder for '/nix/store/rsmq6np3sgqbgnn955l2dgwr4j12c084-libev-4.33.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/2mkgvzqxb3bn4g37hr6qiqz81rmf9df2-libev-4.33.tar.gz
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/2mkgvzqxb3bn4g37hr6qiqz81rmf9df2-libev-4.33.tar.gz
       For full logs, run 'nix log /nix/store/rsmq6np3sgqbgnn955l2dgwr4j12c084-libev-4.33.drv'.
error: builder for '/nix/store/krvs5clzfzhx4r8yawyibwkj9gkvyqjh-libffi-3.4.4.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/pgxpq0lmk4bd0yybaxkb82qlcjx55apn-libffi-3.4.4.tar.gz
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/pgxpq0lmk4bd0yybaxkb82qlcjx55apn-libffi-3.4.4.tar.gz
       For full logs, run 'nix log /nix/store/krvs5clzfzhx4r8yawyibwkj9gkvyqjh-libffi-3.4.4.drv'.
error: builder for '/nix/store/c6ybrm46sdn7cvv6yzq1x3nvw3xi4hiy-libpfm-4.13.0.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/fpf66pbi61806dpr2j3phsckpmvc6my3-libpfm-4.13.0.tar.gz
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/fpf66pbi61806dpr2j3phsckpmvc6my3-libpfm-4.13.0.tar.gz
       For full logs, run 'nix log /nix/store/c6ybrm46sdn7cvv6yzq1x3nvw3xi4hiy-libpfm-4.13.0.drv'.
error: builder for '/nix/store/ljx24fd9kwz2sy8lp9m5z7qgga73041m-libsodium-1.0.18.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/3dm12mfzx4iccdx3v0l739qjn7830clz-libsodium-1.0.18.tar.gz
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/3dm12mfzx4iccdx3v0l739qjn7830clz-libsodium-1.0.18.tar.gz
       For full logs, run 'nix log /nix/store/ljx24fd9kwz2sy8lp9m5z7qgga73041m-libsodium-1.0.18.drv'.
error: builder for '/nix/store/6if6f4nvrifn7d84362mk2skk8nkkqf6-lzip-1.23.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/fim96i2pigbmdkkc2rf34f71g9v50i5x-lzip-1.23.tar.gz
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/fim96i2pigbmdkkc2rf34f71g9v50i5x-lzip-1.23.tar.gz
       For full logs, run 'nix log /nix/store/6if6f4nvrifn7d84362mk2skk8nkkqf6-lzip-1.23.drv'.
error: builder for '/nix/store/qaqaq2xyksi6124i0m319d3rxf683cd6-lzo-2.10.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/dyxwzd4w19giqla96hbdiji3d2x4d0c8-lzo-2.10.tar.gz
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/dyxwzd4w19giqla96hbdiji3d2x4d0c8-lzo-2.10.tar.gz
       For full logs, run 'nix log /nix/store/qaqaq2xyksi6124i0m319d3rxf683cd6-lzo-2.10.drv'.
error: builder for '/nix/store/xqh3y1zg4dilibgvmk5byc7z2k40f49c-mailcap-2.1.53.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/87yibvyd74bkwmfzxy649vg6jk152h86-mailcap-2.1.53.tar.xz
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/87yibvyd74bkwmfzxy649vg6jk152h86-mailcap-2.1.53.tar.xz
       For full logs, run 'nix log /nix/store/xqh3y1zg4dilibgvmk5byc7z2k40f49c-mailcap-2.1.53.drv'.
error: builder for '/nix/store/h7pcrvlszbfkcp5kdnyjzhraz95rjpwb-pcre-8.45.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/4v6scm293mfbc0lvf58jz2xzcpqh62gp-pcre-8.45.tar.bz2
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/4v6scm293mfbc0lvf58jz2xzcpqh62gp-pcre-8.45.tar.bz2
       For full logs, run 'nix log /nix/store/h7pcrvlszbfkcp5kdnyjzhraz95rjpwb-pcre-8.45.drv'.
error: builder for '/nix/store/i4iv06q2sblrm7rg05c4ykia4pl6dbdz-perl-5.38.0.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/68iaivqj1m34j679hwnxx0hvimqd2m96-perl-5.38.0.tar.gz
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/68iaivqj1m34j679hwnxx0hvimqd2m96-perl-5.38.0.tar.gz
       For full logs, run 'nix log /nix/store/i4iv06q2sblrm7rg05c4ykia4pl6dbdz-perl-5.38.0.drv'.
error: builder for '/nix/store/ap5mf9a3lxdc81kb01wnks9ahhqmiwif-sqlite-3.43.1.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/xsfwwp5pcsjdw37v5pfplbbnsf4nwqhc-sqlite-autoconf-3430100.tar.gz
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/xsfwwp5pcsjdw37v5pfplbbnsf4nwqhc-sqlite-autoconf-3430100.tar.gz
       For full logs, run 'nix log /nix/store/ap5mf9a3lxdc81kb01wnks9ahhqmiwif-sqlite-3.43.1.drv'.
error: builder for '/nix/store/0n82j8c4gh7m9s1sdacjpsp334rvrdkb-tzdata-2023c.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/mpl8b1d623lrq31h9parnwz3jcdyd3cp-tzdata2023c.tar.gz
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/mpl8b1d623lrq31h9parnwz3jcdyd3cp-tzdata2023c.tar.gz
       For full logs, run 'nix log /nix/store/0n82j8c4gh7m9s1sdacjpsp334rvrdkb-tzdata-2023c.drv'.
error: builder for '/nix/store/kr66gmbl4caxj1fz03rs3chwa3j35xdz-unzip-6.0.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/0mr3jzmbc6ldg9bzmb0pm1iszwk19grx-unzip60.tar.gz
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/0mr3jzmbc6ldg9bzmb0pm1iszwk19grx-unzip60.tar.gz
       For full logs, run 'nix log /nix/store/kr66gmbl4caxj1fz03rs3chwa3j35xdz-unzip-6.0.drv'.
error: 1 dependencies of derivation '/nix/store/ay4m8d6c8h0q8xgsn9im5dd3vi06crpy-cracklib-2.9.11.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ypwasgl5lfg9vmz6z6g08ghagvfkasgc-docbook-xml-4.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lr7xwrk70hqaii0kvg3dppcim9wjk02f-ed-1.19.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1n3ahd1bs3w7ippcn0jlp77vid32llvj-gmp-with-cxx-6.3.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/cq07w1qzphp0aq8hrcxjs8z5k8cmvzgb-libtool-2.4.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nvib09dpm489nmn0d1bnbkq7hqhmd382-libxcrypt-4.4.36.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7yzk02b87zrzwwvwbyxjglafrv5i7zh4-sharutils-4.15.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5shvzv3sbw6nhq55fkji372396h7s5yx-tcl-8.6.13.drv' failed to build
error: 1 dependencies of derivation '/nix/store/009n3hzq7fmjdnwf6x92rpqzrxw3py4r-fix-cross-compilation.patch.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bjv4drwfq9wh4d524k8p76ak6hfpw3dn-isl-0.20.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lqwirkbw4i60shm260sg54k8yw0pdckj-mpfr-4.2.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b87d69vp2vywfm4nyh5f4s7jb0sgigm5-perl-5.38.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yxa33cb2ijikpv4wjdjqg5xjrxy4azhj-perl-5.38.0.drv' failed to build
building '/nix/store/lwskr3vk2dszmwbvq80zc92zk43rr158-binutils-wrapper-2.40.drv'...
error: 2 dependencies of derivation '/nix/store/b7x8h4368xm5y1367xf8f6064gy9da50-bison-3.8.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jch3wvv90vz4ckd7mzav3q55f64k21l9-coreutils-9.3.drv' failed to build
error: 2 dependencies of derivation '/nix/store/cr3253rvw16d81pz0vaf4apwzsrvlgic-libmpc-1.3.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5xz00wqlq7zkk2f5cbwh8xs93sykjimk-linux-headers-6.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xcib95x02yapvrgnd2vxj6fkd9ch99y8-nuke-references.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1kbln72hhj7n361qrjz147fprm684d05-openssl-3.0.11.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cxlwpcgvji80bsa5llli0fhyjvxajifc-openssl-3.0.11.drv' failed to build
error: 2 dependencies of derivation '/nix/store/wdmpwaqfniaknd9x3cbpsspr45vdz0h6-perl5.38.0-gettext-1.07.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x6l772kaww01kw2vmvgsyrblwsqfdalx-texinfo-7.0.3.drv' failed to build
building '/nix/store/vj031aqs0ya7k2h4id3s6mqxqal15sz3-update-autotools-gnu-config-scripts-hook.drv'...
error: 3 dependencies of derivation '/nix/store/09a6i3a1mh65fwjwmh4m6lnsj80aii8n-autoconf-2.71.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kgpxh3r1firc017dri3nqfilgcpxxydl-boost-build-boost-1.81.0.drv' failed to build
error: 3 dependencies of derivation '/nix/store/v0nkq4ryvc45im8cywknim7w98zvcml1-help2man-1.49.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gh45rhxashrl689jmssi805m2pjmp3y1-libssh2-1.11.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/bb8bjsi5sn57ldjbpb4lb1bh67n1pg2s-openssl-3.0.11.drv' failed to build
error: 3 dependencies of derivation '/nix/store/zwq3k0n5bhf68z4nmx42kjhwv3vw3j8p-x86_64-unknown-linux-musl-binutils-2.40.drv' failed to build
error: 2 dependencies of derivation '/nix/store/k0s15606whw41gkqscd0p18cy2y6m2vw-automake-1.16.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zjm1zq92pdvz6dp30clpbb5r387r7ias-libssh2-1.11.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qljl722wsw9gfsf6bki93pk01g4a4b4l-x86_64-unknown-linux-musl-binutils-wrapper-2.40.drv' failed to build
error: 4 dependencies of derivation '/nix/store/lqp3ka1ajnd6zayj5qq4zzdnxhg001qn-autoreconf-hook.drv' failed to build
error: 5 dependencies of derivation '/nix/store/ssi4aq8754qykiyx61p2dl6p8qylb4jn-swig-3.0.12.drv' failed to build
error: 4 dependencies of derivation '/nix/store/8qbpliagb926f1kdvwchbiyqzkrg0zb2-CUnit-2.1-3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a24zbh5rb6li19shq3jmg2xqqlnkhwxc-db-4.8.30.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gvq9mym06vkk2q6al14w8gs8ixfjpm5c-editline-1.17.1.drv' failed to build
error: 4 dependencies of derivation '/nix/store/0bdsgngcvww0w7sg0lihxh1z2vjbd5lh-flex-2.6.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/plzw43xc2zsngn04bwf597ixd1hp8ir4-inotify-tools-4.23.9.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kgg3k3a8nvxz2rz59x4a314768k6xq9y-libcpuid-0.6.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nj04dq5g273lqsvw38phyqmn8gcqjm2v-libmd-1.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yrsfa4hl24pk874kjmba5hd6p382c8g3-oniguruma-6.9.8.drv' failed to build
error: 3 dependencies of derivation '/nix/store/c2w43cqrwfs65zb0qb9gkl4db66bz0v7-jq-1.7.drv' failed to build
error: 2 dependencies of derivation '/nix/store/1hky33zmvn39kn9qmcd9fvvdnnc4vqnf-libbsd-unstable-2023-04-29.drv' failed to build
unpacking sources
patching sources
updateAutotoolsGnuConfigScriptsPhase
installing
error: builder for '/nix/store/471ryphh5gxqwa8nlx1j095g383rp1xn-pkg-config-0.29.2.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/83haczzqmdmjjaf73y4fnk1zkcfai9zf-pkg-config-0.29.2.tar.gz
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/83haczzqmdmjjaf73y4fnk1zkcfai9zf-pkg-config-0.29.2.tar.gz
       For full logs, run 'nix log /nix/store/471ryphh5gxqwa8nlx1j095g383rp1xn-pkg-config-0.29.2.drv'.
error: builder for '/nix/store/3slqlax53h14xlzlbqv7w69lqfn3q7vy-which-2.21.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/349f140sh7m12vy9mp1wkp58axyp06c9-which-2.21.tar.gz
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/349f140sh7m12vy9mp1wkp58axyp06c9-which-2.21.tar.gz
       For full logs, run 'nix log /nix/store/3slqlax53h14xlzlbqv7w69lqfn3q7vy-which-2.21.drv'.
error: 3 dependencies of derivation '/nix/store/vjpgv90gv6cyigl3s70l8g55rz0b2g2v-expect-5.45.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1h48rcb2843q9rbrkbkmin4nj5iws2sb-lowdown-1.0.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nlw7a622rm8zp7vsdmayzd5q78bx8p6f-pkg-config-wrapper-0.29.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/034xdxvyijj7w2fhyc3hay6ib1myn9rb-rhash-1.4.4.drv' failed to build
error: 10 dependencies of derivation '/nix/store/bqfyxx5kbx2vfgfqq6z02ifss3m2z3fr-x86_64-unknown-linux-musl-stage-static-gcc-12.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f7fb8gb73h8iskrr3vwr0jkn7smkfdm5-cmake-boot-3.26.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f4cjqx51kkgk6qp3n3whzirsd19hvh0n-dejagnu-1.6.3.drv' failed to build
error: 4 dependencies of derivation '/nix/store/h9b5b27hc4j214by0cbndzffdnqx0mwd-libuv-1.46.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vdljcw67gva39d7rn4dhh76qm6byfirg-lndir-1.0.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4qflpcqfkq7r6rfavgbznwrfx7b7mzrr-ncurses-6.4.drv' failed to build
error: 6 dependencies of derivation '/nix/store/sqxsrxglwfcg92y5fz9cmc7fv9ykddk3-nghttp2-1.54.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/4yi7c32giwkivk8zrg1pj7rbwm636py0-x86_64-unknown-linux-musl-stage-static-gcc-wrapper-12.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lcl6rhh5whxbfyz3yhqpfwjv7y90ibg7-libffi-3.4.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rljzn104li0czrwk4kamcnpyl6ynggvd-readline-8.2p1.drv' failed to build
error: 2 dependencies of derivation '/nix/store/2qjd90k9qz33fbsx33zx4gjnlxx4ibz1-zstd-1.5.5.drv' failed to build
error: 6 dependencies of derivation '/nix/store/90myggcq7f0sp7m54xskmhvb6qhadnbi-bc-1.07.1.drv' failed to build
error: 5 dependencies of derivation '/nix/store/cgv00x88y1gw01x9wa3jvxccs5d1ms4m-boost-1.81.0.drv' failed to build
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1126n7jh8js4mk27dzjf5d6ipd898icp-binutils-wrapper-2.40
checking for references to /build/ in /nix/store/1126n7jh8js4mk27dzjf5d6ipd898icp-binutils-wrapper-2.40...
patching script interpreter paths in /nix/store/1126n7jh8js4mk27dzjf5d6ipd898icp-binutils-wrapper-2.40
error: 1 dependencies of derivation '/nix/store/77xb978k6q76j0wal1m4cdl4xjnbqm23-stdenv-linux.drv' failed to build
building '/nix/store/08w8g95ccw19j50lc718q45dr9mvyny2-stdenv-linux.drv'...
Using dynamic linker: '/nix/store/3yqzf7rp9880mim2g03l3mvp5qzn69xb-glibc-2.38-27/lib/ld-linux-x86-64.so.2'
error: 1 dependencies of derivation '/nix/store/n7sc0ll0lpc2h0pcs8p1p6jhq33fdb74-linux-headers-static-6.5.drv' failed to build
error: 2 dependencies of derivation '/nix/store/m1qj8dsmnpfac485abj324xlcywi0lrn-musl-static-x86_64-unknown-linux-musl-1.2.3.drv' failed to build
error: 2 dependencies of derivation '/nix/store/022gx1fis7kk5n5jisk9ya873qlc0y31-x86_64-unknown-linux-musl-binutils-wrapper-2.40.drv' failed to build
error: 11 dependencies of derivation '/nix/store/v9hzg7xm5k3al3w8sa2sfv6wqlaihgx8-x86_64-unknown-linux-musl-stage-final-gcc-12.3.0.drv' failed to build
error: 4 dependencies of derivation '/nix/store/lijp39pz7s3vhs9f9gfvbfnygzs3m271-x86_64-unknown-linux-musl-stage-final-gcc-wrapper-12.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d3bvlsll3x5dhnacg7nsjp44m5pnw0b7-stdenv-linux.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z61x70qpc8gxhyf33yaipjj2hz83kx72-busybox-static-x86_64-unknown-linux-musl-1.36.1.drv' failed to build
building '/nix/store/lg67880pzjyd17djda0ary2wi6hk1rbh-keyutils-1.6.3.drv'...
building '/nix/store/sj7pl44knqf4xq95p7xvd30jzjfmk2zj-pkg-config-0.29.2.drv'...
unpacking sources
unpacking source archive /nix/store/9n3d2g1pplp7bacghxkqb73z0fipgn2h-keyutils-1.6.3.tar.gz
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/9n3d2g1pplp7bacghxkqb73z0fipgn2h-keyutils-1.6.3.tar.gz
error: builder for '/nix/store/lg67880pzjyd17djda0ary2wi6hk1rbh-keyutils-1.6.3.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/9n3d2g1pplp7bacghxkqb73z0fipgn2h-keyutils-1.6.3.tar.gz
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/9n3d2g1pplp7bacghxkqb73z0fipgn2h-keyutils-1.6.3.tar.gz
       For full logs, run 'nix log /nix/store/lg67880pzjyd17djda0ary2wi6hk1rbh-keyutils-1.6.3.drv'.
error: 4 dependencies of derivation '/nix/store/nmg56g44l605770c93qqiwpcx3183qp4-libkrb5-1.21.2.drv' failed to build
error: 6 dependencies of derivation '/nix/store/9ry4pfdrv745fg223biry0i5rb6mwv9m-curl-8.3.0.drv' failed to build
unpacking sources
unpacking source archive /nix/store/83haczzqmdmjjaf73y4fnk1zkcfai9zf-pkg-config-0.29.2.tar.gz
/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
'/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
more information.
do not know how to unpack source archive /nix/store/83haczzqmdmjjaf73y4fnk1zkcfai9zf-pkg-config-0.29.2.tar.gz
error: builder for '/nix/store/sj7pl44knqf4xq95p7xvd30jzjfmk2zj-pkg-config-0.29.2.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/83haczzqmdmjjaf73y4fnk1zkcfai9zf-pkg-config-0.29.2.tar.gz
       > /nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --help' or
       > '/nix/store/xbs3019hvadqj6md7llkdimksynqgqiz-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/83haczzqmdmjjaf73y4fnk1zkcfai9zf-pkg-config-0.29.2.tar.gz
       For full logs, run 'nix log /nix/store/sj7pl44knqf4xq95p7xvd30jzjfmk2zj-pkg-config-0.29.2.drv'.
error: 1 dependencies of derivation '/nix/store/633qhrm6yvy6in56ncmw024hdgzshq1i-pkg-config-wrapper-0.29.2.drv' failed to build
error: 4 dependencies of derivation '/nix/store/arja4a0gmrlawxvgz777x66f2b166d3d-libkrb5-1.21.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7war6h3582dhvgyq11qxmzmbkmrvyy00-nghttp2-1.54.0.drv' failed to build
error: 6 dependencies of derivation '/nix/store/wyx4rvhvhps84qmw01gv20a6sfz2li87-curl-8.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nw4pgaydi4fq1y9lyixxaimp8mpibysr-Python-3.11.6.tar.xz.drv' failed to build
error: 15 dependencies of derivation '/nix/store/3qps6v32r4ravjs4bkslwysgm4m6ffdf-python3-3.11.6.drv' failed to build
error: 8 dependencies of derivation '/nix/store/bybs1ac7r8kaq0srcyb9y5qnsfw5nl0d-python3-minimal-3.11.6.drv' failed to build
error: 4 dependencies of derivation '/nix/store/6gk9ygnjipvkqh2i5x3zx473hr4rk13v-audit-3.1.2.drv' failed to build
error: 3 dependencies of derivation '/nix/store/6175jza7xmlxa814jdqs2p25l5zzxwv8-glibc-locales-2.38-27.drv' failed to build
error: 4 dependencies of derivation '/nix/store/fyhznh6a7ypl1xd7cibm1cr3w0zq3njg-libxml2-2.11.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8hmf31ana7yixqbjji71zm39npj2i670-python-imports-check-hook.sh.drv' failed to build
error: 1 dependencies of derivation '/nix/store/940dfpr5xyba56x7cbwjib0i68kz6pj6-python3.11-bootstrap-flit-core-3.9.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/888nkf6vpwjal358rbx6zs6xi884wfwy-re2c-3.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2bapq9gj6wk4yax4264glxb2kj9gpviw-unittest-check-hook.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gr8m1bmzazqw5x88bbrgvp1ffhplsf8w-wrap-python-hook.drv' failed to build
error: 3 dependencies of derivation '/nix/store/4xj1qdi5l30lrfc5r4dsgdp2g86gd0na-itstool-2.0.7.drv' failed to build
error: 6 dependencies of derivation '/nix/store/0df5fm4cy951sm2r937k8dqa332rd3rn-libxslt-1.1.38.drv' failed to build
error: 5 dependencies of derivation '/nix/store/r15r38iq40k16vlkz106h3yyr9yf4qd5-linux-pam-1.5.2.drv' failed to build
error: 2 dependencies of derivation '/nix/store/jfda6czc3hmn2zfdbxl2ka24mi8kln08-python3.11-bootstrap-installer-0.7.0.drv' failed to build
error: 3 dependencies of derivation '/nix/store/yh2fdgzyp7m7hxwl4qbdma8gl1ksyhij-source.drv' failed to build
error: 2 dependencies of derivation '/nix/store/l0giy2hhz0afvis52476nmnm4s6a8all-pypa-install-hook.drv' failed to build
error: 3 dependencies of derivation '/nix/store/sjcir5rk18h1z9v3qq9lczx5h7hwjss9-python3.11-bootstrap-packaging-23.1.drv' failed to build
error: 3 dependencies of derivation '/nix/store/98pdjfvp5c06qcnb1b09xnzh1a6azm8d-python3.11-bootstrap-pyproject-hooks-1.0.0.drv' failed to build
error: 3 dependencies of derivation '/nix/store/bmpz662137dl5jwxdchs9zmrxgh9w0bj-python3.11-bootstrap-tomli-2.0.1.drv' failed to build
error: 3 dependencies of derivation '/nix/store/x80f3lzyhvmizkbwaacf2izy18j2y8y8-tcb-1.2.drv' failed to build
error: 6 dependencies of derivation '/nix/store/wi9c6zahpmmpyy5mrqnrr4kcfxwqn9np-python3.11-bootstrap-build-1.0.3.drv' failed to build
error: 13 dependencies of derivation '/nix/store/9l4ql8d5ygyybkh5la5wvygn412w9pxd-shadow-4.14.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/20yhc019lzjw0nw9l8hk5w0ln83jfnjx-pypa-build-hook.sh.drv' failed to build
error: 5 dependencies of derivation '/nix/store/8wbjvzxxyac2v4cbwjrh2w090bbc7p11-util-linux-minimal-2.39.2.drv' failed to build
error: 4 dependencies of derivation '/nix/store/92ps91khza4wa736kkbqhgmsi5ym8gpy-libseccomp-2.5.4.drv' failed to build
error: 5 dependencies of derivation '/nix/store/jp0x513nyyvzh4wf35z7ssq5714iwvfv-python3.11-flit-core-3.9.0.drv' failed to build
error: 6 dependencies of derivation '/nix/store/1ad2qhwk3286m79kqrxvx0yr19af9fc2-python3.11-installer-0.7.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/d3pin5whaq0w8p5zpwblyi4m73zz19yb-pypa-install-hook.drv' failed to build
error: 6 dependencies of derivation '/nix/store/29kyxj37i9vnlj4hwi32aqyg853vxgg1-python3.11-packaging-23.1.drv' failed to build
error: 6 dependencies of derivation '/nix/store/a39n515qn7s10hspnb01fb4pj09d5xvz-python3.11-pyproject-hooks-1.0.0.drv' failed to build
error: 6 dependencies of derivation '/nix/store/v715alk15ss31n3ccxcwa7g0is0l9b0k-python3.11-wheel-0.41.1.drv' failed to build
error: 8 dependencies of derivation '/nix/store/y8xvxivr2kqrkbfb7kwfc10hkx2f9a3g-python3.11-build-1.0.3.drv' failed to build
error: 2 dependencies of derivation '/nix/store/qwv3ivbi7j2v8mnp1mb48l6dsd75j6mg-pypa-build-hook.sh.drv' failed to build
error: 6 dependencies of derivation '/nix/store/37nbplk0j209b329b85rzpw2ry7b1b12-python3.11-setuptools-68.2.2.drv' failed to build
error: 2 dependencies of derivation '/nix/store/h6lqw0iy2flk1vw2nf4vlfph4bp4hrgq-python-catch-conflicts-hook.drv' failed to build
error: 2 dependencies of derivation '/nix/store/k35pys8qcd9vid3s7nvx9lj90jzlzykl-setuptools-check-hook.drv' failed to build
error: 3 dependencies of derivation '/nix/store/969gjssyqjanqrcxb8n2zja8ypi4zazk-setuptools-setup-hook.drv' failed to build
error: 6 dependencies of derivation '/nix/store/48k4w1wa1x8hwjzr6c917ra7fh3hfzq5-python3.11-calver-2022.06.26.drv' failed to build
error: 7 dependencies of derivation '/nix/store/g6k1a76wm193hda2p9wrg4mmhang5cym-python3.11-editables-0.5.drv' failed to build
error: 8 dependencies of derivation '/nix/store/5vhsiwg28f3v7aqbz47zz27lxkvixh17-python3.11-pathspec-0.11.2.drv' failed to build
error: 7 dependencies of derivation '/nix/store/29ik7ydwcj9d5w5r5ghxqm61xxnvzx2y-python3.11-pyelftools-0.29.drv' failed to build
error: 8 dependencies of derivation '/nix/store/qydj1y9rcr9rc5ziv6kq0xs66s86d5g8-python3.11-tomli-2.0.1.drv' failed to build
error: 7 dependencies of derivation '/nix/store/kmm83a1bkcdl222dsh1d58bawm6vs7mv-python3.11-typing-extensions-4.7.1.drv' failed to build
error: 3 dependencies of derivation '/nix/store/4ds7rssm7zf2i5hxk08jn32z4a8qxa2g-python3-3.11.6-env.drv' failed to build
error: 9 dependencies of derivation '/nix/store/8bp3h142wm5k09a3fscnv9hv630wga28-python3.11-setuptools-scm-7.1.0.drv' failed to build
error: 7 dependencies of derivation '/nix/store/27m4sav5vg2khfiqkkh8nlhfpkp3z4fs-python3.11-trove-classifiers-2023.8.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ldzcipkp2b8sp6mskj93l6f7bc90psz2-auto-patchelf-hook.drv' failed to build
error: 7 dependencies of derivation '/nix/store/jrr3xyjw76i72ii6sl1qwp7g2nmh2080-python3.11-pluggy-1.2.0.drv' failed to build
error: 7 dependencies of derivation '/nix/store/1ls4rb3xx499d59knmqyaigalz206zyx-python3.11-py-1.11.0.drv' failed to build
error: 11 dependencies of derivation '/nix/store/vg62fcsb10xi5s25gj7xc35zxx4h4pvr-python3.11-hatchling-1.18.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rz0xbd0x7ipw1dyjngy4vkawv933ww8n-rustc-bootstrap-1.71.1.drv' failed to build
error: 2 dependencies of derivation '/nix/store/72zcfnw9x93rsqr2ac7m8c3c71sidi1g-cargo-bootstrap-1.71.1.drv' failed to build
error: 7 dependencies of derivation '/nix/store/6x0rinaz0hqq4kg20n0hnidl46ph3p9z-python3.11-attrs-23.1.0.drv' failed to build
error: 7 dependencies of derivation '/nix/store/a5grnvxb6cnvv48k6skrc47flb5ri9v1-python3.11-iniconfig-2.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v39lhbzgb9bfmlx4y2gz9m3qji3a34d2-cargo-build-hook.sh.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dx02qpkgi165bma06n22abvan9wari12-cargo-check-hook.sh.drv' failed to build
error: 13 dependencies of derivation '/nix/store/q1vwyislj4ljpwhwjjglcayj6vaib6ss-python3.11-pytest-7.4.2.drv' failed to build
error: 2 dependencies of derivation '/nix/store/mjq8lqw6pwbq94b99gjkn1jbzpfk43lg-pytest-check-hook.drv' failed to build
error: 8 dependencies of derivation '/nix/store/pq3v9j7g13wws5nv9ygg490sl990mcz8-python3.11-pytest-asyncio-0.21.1.drv' failed to build
error: 8 dependencies of derivation '/nix/store/a9nhay51qwzg9bq81z021vbjm8f17pfy-python3.11-psutil-5.9.5.drv' failed to build
error: 11 dependencies of derivation '/nix/store/bn6n8mwyqx0ri73dqm7bykk78hk04wp5-python3.11-pytest-mock-3.11.1.drv' failed to build
error: 16 dependencies of derivation '/nix/store/zchpl4lnyg8v7b0rqf3crygicz8mn7k0-asciidoc-10.2.0.drv' failed to build
error: 3 dependencies of derivation '/nix/store/kkp7paydamsgpk28f3j1dqy2apbp5yhp-python3-3.11.6-env.drv' failed to build
error: 6 dependencies of derivation '/nix/store/xplag736k1mmi439rhw6g4p3qc2ji4g0-ninja-1.11.1.drv' failed to build
error: 9 dependencies of derivation '/nix/store/b4i6v6j46ayz264dyqygzscbc8csbpa6-meson-1.2.1.drv' failed to build
error: 4 dependencies of derivation '/nix/store/hbgf3qhsaqjgr8g876hyf1hm5ajkax6c-fuse-3.11.0.drv' failed to build
error: 5 dependencies of derivation '/nix/store/k4xzirqwvv7bgn5wr28w0mxcgkn4f0kb-fuse-2.9.9.drv' failed to build
error: 6 dependencies of derivation '/nix/store/mfz0wrlyx5s16832nf3xk58w5x2npkfd-e2fsprogs-1.47.0.drv' failed to build
error: 8 dependencies of derivation '/nix/store/66i4049jrjv9rw6sxyfsnd2ykpm8h69p-libarchive-3.7.2.drv' failed to build
error: 7 dependencies of derivation '/nix/store/57lsj6v8z499sjsxyp9j0f2lbzwcpzds-cmake-3.26.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2w4771q40kgfzfii6i53zsya0sc0jhyx-aws-c-common-0.8.23.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yl09sd7spyyn3dhkv8bxc1fyyq0b69ly-brotli-1.1.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/iwg41by8prv98qky5kq0657bhai4pffx-gtest-1.12.1.drv' failed to build
error: 8 dependencies of derivation '/nix/store/mq49sjlg2rb2j647y2r9bqqbv28bjmyz-llvm-16.0.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x0n71vjkmfhx44ggy6xna9i36ic3rq7b-nlohmann_json-3.11.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q93w0lni1979pb1zjzbnzzly8scpj878-rapidcheck-unstable-2023-04-16.drv' failed to build
error: 3 dependencies of derivation '/nix/store/jhlzljg3nd17ycfcpq0ddag38kbgpln5-s2n-tls-1.3.54.drv' failed to build
error: 3 dependencies of derivation '/nix/store/72pz8pzjzpgbzqclxqvg4ryjafy2wrpy-aws-c-cal-0.6.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/1xv0158mfpik3j5cagq085yk5kjqjjcl-aws-c-compression-0.2.17.drv' failed to build
error: 2 dependencies of derivation '/nix/store/zzs9jpkr4p5akccy3d84n0x3gagfwcyf-aws-c-sdkutils-0.1.12.drv' failed to build
error: 2 dependencies of derivation '/nix/store/f4pm38ksfwx5wzdqi8jr3313wbvr3rbx-aws-checksums-0.1.17.drv' failed to build
error: 8 dependencies of derivation '/nix/store/ipygk1wrpgdah6hcxmficdnnfv4a3khv-curl-8.3.0.drv' failed to build
error: 10 dependencies of derivation '/nix/store/488zzmxyhidcfkrn4mssnhla4x58484s-rustc-1.72.1.drv' failed to build
error: 4 dependencies of derivation '/nix/store/frfii2n44d3ik87nlbgldpjb1y1j3a8m-aws-c-io-0.13.29.drv' failed to build
error: 10 dependencies of derivation '/nix/store/ckrzgfshvb26aqvs6ph3gg4wrfvs7rsk-cargo-1.72.1.drv' failed to build
error: 6 dependencies of derivation '/nix/store/dkwpdz192zkx72wlmbpjlf2lps0czvl0-aws-c-event-stream-0.3.1.drv' failed to build
error: 6 dependencies of derivation '/nix/store/09vz09jqgdpm0raqk96i16jamcg3w7hd-aws-c-http-0.7.11.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kzaswcfa21lg7n2pyazcl350d0cjbpc8-cargo-build-hook.sh.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g01b2l3n7ygk0pxamvn7nyrvz6y2c5c9-cargo-check-hook.sh.drv' failed to build
error: 8 dependencies of derivation '/nix/store/349ndb8ixg6n4fxdc6i3h67ss4ppihrb-aws-c-auth-0.7.0.drv' failed to build
error: 7 dependencies of derivation '/nix/store/s63pmqx5smi5n3n7vyhc8h3an8w6qhz3-aws-c-mqtt-0.8.14.drv' failed to build
error: 3 dependencies of derivation '/nix/store/ghixc1siqghagfjd25g5z89kns60r2vi-cargo-auditable-0.6.1.drv' failed to build
error: 2 dependencies of derivation '/nix/store/6gvd7f7sbwgi6ln2clx1r1qn6s6c4szk-auditable-cargo-1.72.1.drv' failed to build
error: 2 dependencies of derivation '/nix/store/7nlljp66v0862khrd03y3cysz9mxmvsl-auditable-cargo-bootstrap-1.71.1.drv' failed to build
error: 9 dependencies of derivation '/nix/store/js9nh88yvdflg4dmrz15n959xhq7j8nm-aws-c-s3-0.3.13.drv' failed to build
error: 12 dependencies of derivation '/nix/store/bpnibv4hvscpdn8bbibsd5pygbxvmd6p-aws-crt-cpp-0.20.3.drv' failed to build
error: 11 dependencies of derivation '/nix/store/9ziwxs10hah0r0sd0j29bc2yqdbgqd7p-cargo-1.72.1.drv' failed to build
error: 4 dependencies of derivation '/nix/store/yq1m86056m4210i3cxifxqc1qvr31xzi-cargo-auditable-0.6.1.drv' failed to build
error: 2 dependencies of derivation '/nix/store/bmf3lfnknyimz0mjkhrfb9fcwky0rlmj-auditable-cargo-1.72.1.drv' failed to build
error: 4 dependencies of derivation '/nix/store/x2kawn1jm32ng6w21p12fy32qfb5g908-aws-sdk-cpp-1.11.118.drv' failed to build
error: 4 dependencies of derivation '/nix/store/4y4m0i9823f86giy9fsi0ipd82m97qks-aws-sdk-cpp-1.9.294.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7i8i3cdzijd9kh18s7y28r87ma0k39kf-cargo-build-hook.sh.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a3irad2na2anixrvbd13m233f0gcf252-cargo-check-hook.sh.drv' failed to build
error: 4 dependencies of derivation '/nix/store/lcfajy4p1b98gk2pksjb46ysfzqvnp4y-mdbook-0.4.34.drv' failed to build
error: 6 dependencies of derivation '/nix/store/lcnqrgmsrcjq9812mbys1zrwc9lzllhw-mdbook-linkcheck-0.7.7.drv' failed to build
error: 13 dependencies of derivation '/nix/store/ddkg17pwb39nw7rw3cb0yvnw2g8dmmv0-nix-2.3.16.drv' failed to build
error: 26 dependencies of derivation '/nix/store/pzyipzkqzg46qdrzf266xmvr18cw28n2-nix-2.17.0.drv' failed to build
error: 3 dependencies of derivation '/nix/store/c5s61xw429m1g38by1a79s7k1zkkag5c-lib-path-tests.drv' failed to build
error: 3 dependencies of derivation '/nix/store/6c4fyh3wh77g3x03h47sh7130h4f0665-nixpkgs-lib-tests-nix-2.17.0.drv' failed to build
error: 3 dependencies of derivation '/nix/store/89n3ax057j2s2cldgsagzq3kjbv728b2-nixpkgs-lib-tests-nix-2.3.16.drv' failed to build
error: 3 dependencies of derivation '/nix/store/k0avlm8dfljyz88ff4xapparplf63z7z-nixpkgs-lib-tests.drv' failed to build
```
