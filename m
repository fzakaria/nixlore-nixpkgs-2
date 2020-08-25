From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Tests broken in master and staging
Date: Tue, 25 Aug 2020 12:46:13 +0000
Message-ID: <96197.c680002823@nixpkgs.nixlore.dev>
In-Reply-To: <96197@nixpkgs.nixlore.dev>
References: <96197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96197#issuecomment-680002823
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```$ /nix/store/0bkyaqz81g7q7fjgdnddszjif44hb088-extra-utils/bin/dmsetup
/nix/store/0bkyaqz81g7q7fjgdnddszjif44hb088-extra-utils/bin/dmsetup: error while loading shared libraries: libblkid.so.1: cannot open shared object file: No such file or directory

$ ldd /nix/store/0bkyaqz81g7q7fjgdnddszjif44hb088-extra-utils/bin/dmsetup
        linux-vdso.so.1 (0x00007ffdc4d9a000)
        libdevmapper.so.1.02 => /nix/store/0bkyaqz81g7q7fjgdnddszjif44hb088-extra-utils/lib/libdevmapper.so.1.02 (0x00007f3a6cf4f000)
        libc.so.6 => /nix/store/0bkyaqz81g7q7fjgdnddszjif44hb088-extra-utils/lib/libc.so.6 (0x00007f3a6cd90000)
        libblkid.so.1 => not found
        libm.so.6 => /nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib/libm.so.6 (0x00007f3a6cc50000)
        libpthread.so.0 => /nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib/libpthread.so.0 (0x00007f3a6cc2f000)
        /nix/store/0bkyaqz81g7q7fjgdnddszjif44hb088-extra-utils/lib/ld-linux-x86-64.so.2 => /nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib64/ld-linux-x86-64.so.2 (0x00007f3a6cfd6000)
