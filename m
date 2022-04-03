From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adb: switch to android-tools built from source
Date: Sun, 03 Apr 2022 16:55:59 +0000
Message-ID: <136040.r929698782@nixpkgs.nixlore.dev>
In-Reply-To: <136040@nixpkgs.nixlore.dev>
References: <136040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136040#pullrequestreview-929698782
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, thanks :)

Only `adb` (and `fastboot`) should be required for this module but to document the differences:
```console
$ ls -1 /nix/store/h0xj81jhac3b4aw7l08iqkg0a5pkmjli-android-tools-31.0.3p1/bin/
adb
append2simg
avbtool.py
fastboot
img2simg
lpadd
lpdump
lpflash
lpmake
lpunpack
mkbootimg
mke2fs.android
repack_bootimg
simg2img
unpack_bootimg
$ ls -1 /nix/store/dd0b1lx6s8fzrqqrs8pzj3sq7a84aiy1-platform-tools-31.0.3/bin/
adb
dmtracedump
e2fsdroid
etc1tool
fastboot
hprof-conv
make_f2fs
make_f2fs_casefold
mke2fs
mke2fs.conf
sload_f2fs
```

Reviewed-by: primeos <primeos@users.noreply.github.com>
