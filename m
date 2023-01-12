From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt-6/modules/qtbase: add systemdSupport parameter
Date: Thu, 12 Jan 2023 04:34:43 +0000
Message-ID: <192057.c1379802628@nixpkgs.nixlore.dev>
In-Reply-To: <192057@nixpkgs.nixlore.dev>
References: <192057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192057#issuecomment-1379802628
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> because udev was merged in to systemd in 2012

There are at least two non-`systemd` packages that provide `udev` implementations.  One of them had `udev` as "merged into" it too!

We really ought to have a top-level `udev` which defaults to `systemd`.  Or if it's a branding thing call it `xdev` instead.

We refer to:

- both `gcc` and `clang` as `stdenv.cc`
- both `glibc` and `musl` as `libc`
- both `openjdk` and `semeru` :confused:  and `temurin` :dizzy_face: as `jdk`
- both `binutils` and `somedarwinthing` as `bintools`
- both `npth` and `gnupth` as `pth`
- both `bash` and `busybox` as `stdenv.shell`
