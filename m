From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openocd-rp2040: init at version 0.12.0
Date: Fri, 01 Jul 2022 11:53:41 +0000
Message-ID: <179713.rc911894529@nixpkgs.nixlore.dev>
In-Reply-To: <179713.patch.954971826364@nixpkgs.nixlore.dev>
References: <179713@nixpkgs.nixlore.dev> <179713.patch.954971826364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179713#discussion_r911894529
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/openocd-rp2040/default.nix b/pkgs/development/embedded/openocd-rp2040/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +, texinfo
> +, libtool
> +, pkg-config
> +, hidapi
> +, libftdi1
> +, libusb1
> +, libgpiod
> +}:

```suggestion
{ lib
, stdenv
, fetchgit
, pkg-config
, hidapi
, libftdi1
, libusb1
, which
, libtool
, autoconf
, automake
, texinfo
, git
, libgpiod
}:
```
> Arguments should be listed in the order they are used, with the exception of lib, which always goes first.

See [nixpkgs-manual](https://nixos.org/manual/nixpkgs/stable/#sec-syntax)
