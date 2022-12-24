From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indilib pkg, added support for aarm64, added snick as maintainer
Date: Sat, 24 Dec 2022 01:19:04 +0000
Message-ID: <202581.rc1056709678@nixpkgs.nixlore.dev>
In-Reply-To: <202581.rc1046184405@nixpkgs.nixlore.dev>
References: <202581@nixpkgs.nixlore.dev> <202581.rc1046184405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202581#discussion_r1056709678
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
> @@ -31,8 +34,25 @@ stdenv.mkDerivation rec {
> [...]
> +    libnova
> +    curl
> +    cfitsio
> +    libusb1
> +    systemd
> +    zlib
> +    boost
> +    pkg-config

https://nixos.org/manual/nixpkgs/unstable/#variables-specifying-dependencies
