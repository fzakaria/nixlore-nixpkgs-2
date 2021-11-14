From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add support for io_uring
Date: Sun, 14 Nov 2021 22:49:54 +0000
Message-ID: <146036.rc748923363@nixpkgs.nixlore.dev>
In-Reply-To: <146036.patch.3f772a5f2baf@nixpkgs.nixlore.dev>
References: <146036@nixpkgs.nixlore.dev> <146036.patch.3f772a5f2baf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146036#discussion_r748923363
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -1,6 +1,6 @@
>  { lib, stdenv, fetchurl, fetchpatch, python, zlib, pkg-config, glib
>  , perl, pixman, vde2, alsa-lib, texinfo, flex
> -, bison, lzo, snappy, libaio, libtasn1, gnutls, nettle, curl, ninja, meson, sigtool
> +, bison, lzo, snappy, libaio, libtasn1, gnutls, nettle, curl, ninja, meson, sigtool, liburing

```suggestion
, bison, lzo, snappy, libaio, libtasn1, gnutls, nettle, curl, ninja, meson, sigtool
```
