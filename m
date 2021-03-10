From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] musl fixes
Date: Wed, 10 Mar 2021 23:05:47 +0000
Message-ID: <115841.c796269055@nixpkgs.nixlore.dev>
In-Reply-To: <115841@nixpkgs.nixlore.dev>
References: <115841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115841#issuecomment-796269055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build on [`e06355f` (#115841)](https://github.com/NixOS/nixpkgs/pull/115841/commits/e06355f47bfbc7ee314189a3303ae9117eb69084):

```
builder for '/nix/store/6m1bcxxzrx7xxhigazvn33bxyj09jakd-systemtap-4.1.drv' failed with exit code 1; last 25 log lines:                                                         checking to see if sdt probes should be the default... yes                                                                                                                    checking whether g++ supports C++11 features by default... yes                                                                                                                configure: Compiling with gcc -fstack-protector-all et al.                                                                                                                    checking pkg-config is at least version 0.9.0... yes                                                                                                                          checking for sqlite3... no                                                                                                                                                    checking for latex... no                                                                                                                                                      checking for dvips... no                                                                                                                                                      checking for ps2pdf... no                                                                                                                                                     configure: will only install prebuilt documentation                                                                                                                           checking for xmlto... no                                                                                                                                                      checking for fop... no                                                                                                                                                        checking for nss... no                                                                                                                                                        checking for openssl... no                                                                                                                                                    configure: using dracut module directory /usr/lib/dracut/modules.d/99stap                                                                                                     configure: using dracut binary /sbin                                                                                                                                          configure: WARNING: will not build systemtap compile server, cannot find nss headers                                                                                          configure: WARNING: compile-server client functionality will be disabled, cannot find nss development files                                                                   checking for avahi... no                                                                                                                                                      configure: WARNING: some compile-server functionality will be restricted, cannot find avahi development files                                                                 checking for rpmtsInitIterator in -lrpm... no
  checking for rpmdbNextIterator in -lrpmdb... no
  checking for rpmFreeCrypto in -lrpmio... no
  checking how to link readline libs... none
  configure: error: python version 2 is required
```
