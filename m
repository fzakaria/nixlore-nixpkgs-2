From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 17.40 -> 21.30
Date: Fri, 24 Dec 2021 09:24:33 +0000
Message-ID: <151019.rc774946594@nixpkgs.nixlore.dev>
In-Reply-To: <151019.patch.9e47e6097156@nixpkgs.nixlore.dev>
References: <151019@nixpkgs.nixlore.dev> <151019.patch.9e47e6097156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151019#discussion_r774946594
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/amdgpu-pro/default.nix b/pkgs/os-specific/linux/amdgpu-pro/default.nix
> @@ -1,167 +1,206 @@
> -{ lib, stdenv, fetchurl, elfutils
> -, xorg, patchelf, openssl, libdrm, udev
> -, libxcb, libxshmfence, libepoxy, perl, zlib
> -, ncurses
> -, libsOnly ? false, kernel ? null

Is it not possible to use just the libs anymore? Using just the AMF libs for HW accelerated video encoding with an otherwise fully AMDGPU (non-pro) system would be a use-case here for example.
