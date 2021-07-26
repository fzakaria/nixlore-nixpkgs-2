From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-updates: package.cache.lock file "hLock: invalid argument" error with ghc8104 in WSL1
Date: Mon, 26 Jul 2021 21:00:56 +0000
Message-ID: <130731.c887022718@nixpkgs.nixlore.dev>
In-Reply-To: <130731@nixpkgs.nixlore.dev>
References: <130731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130731#issuecomment-887022718
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wasn't able to reproduce. That's what I get now (just WSL1, https://github.com/NixOS/nixpkgs/commit/45980bc62c38b85eae194b6766a9bd080e0d3a24):

>configuring
configure flags: --prefix=/nix/store/pbn4zmjpl27nwchimjilzi6wg76yai1j-ghc-8.10.4 --bindir=/nix/store/pbn4zmjpl27nwchimjilzi6wg76yai1j-ghc-8.10.4/bin --sbindir=/nix/store/pbn4zmjpl27nwchimjilzi6wg76yai1j-ghc-8.10.4/sbin --includedir=/nix/store/pbn4zmjpl27nwchimjilzi6wg76yai1j-ghc-8.10.4/include --oldincludedir=/nix/store/pbn4zmjpl27nwchimjilzi6wg76yai1j-ghc-8.10.4/include --mandir=/nix/store/pbn4zmjpl27nwchimjilzi6wg76yai1j-ghc-8.10.4/share/man --infodir=/nix/store/pbn4zmjpl27nwchimjilzi6wg76yai1j-ghc-8.10.4/share/info --docdir=/nix/store/r62r21bvi0llzsgddl2kxa7ghb0mc9j1-ghc-8.10.4-doc/share/doc/ghc --libdir=/nix/store/pbn4zmjpl27nwchimjilzi6wg76yai1j-ghc-8.10.4/lib --libexecdir=/nix/store/pbn4zmjpl27nwchimjilzi6wg76yai1j-ghc-8.10.4/libexec --localedir=/nix/store/pbn4zmjpl27nwchimjilzi6wg76yai1j-ghc-8.10.4/share/locale --datadir=\$doc/share/doc/ghc --with-curses-includes=/nix/store/3qi860gg00cn2y987jfx2clsw10iz6fd-ncurses-6.2-dev/include --with-curses-libraries=/nix/store/00smfa1qz4xh6f00msjzm15mwmh933ja-ncurses-6.2/lib --with-system-libffi --with-ffi-includes=/nix/store/dxlyb8r1nxvjmak635rm1r654ig69z02-libffi-3.3-dev/include --with-ffi-libraries=/nix/store/v7ndlfhjrsfpffsvmx22scghmfvpifda-libffi-3.3/lib CFLAGS=-fuse-ld=gold CONF_GCC_LINKER_OPTS_STAGE1=-fuse-ld=gold CONF_GCC_LINKER_OPTS_STAGE2=-fuse-ld=gold --build=x86_64-unknown-linux-gnu --host=x86_64-unknown-linux-gnu
configure: WARNING: unrecognized options: --with-curses-includes
checking for gfind... no
checking for find... /nix/store/f67dl43kggvml0mnrdcasqh0fw2lx5xr-findutils-4.7.0/bin/find
checking for sort... /nix/store/nvlnl2swxmk50x25mzn71rhc0gzpylfr-coreutils-8.32/bin/sort
checking for GHC Git commit id... given 6a01e28f4204ec17c587931311711fa76e0ea08d
checking for ghc... /nix/store/8xp9wfgq4v1nnfyzkaj4157vq9in1q2y-ghc-8.6.5-binary/bin/ghc
checking version of ghc... unknown
configure: error: Cannot determine the version of /nix/store/8xp9wfgq4v1nnfyzkaj4157vq9in1q2y-ghc-8.6.5-binary/bin/ghc.  Is it really GHC?
builder for '/nix/store/cknq9nxsnkssw6l3jm905nzvi0mzprlc-ghc-8.10.4.drv' failed with exit code 1
cannot build derivation '/nix/store/4sbw0wwklvdwla2pgnz5iwjnfv5nybj3-hledger-1.21.drv': 1 dependencies couldn't be built
