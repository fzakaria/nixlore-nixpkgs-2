From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indilib pkg, added support for aarm64, added snick as maintainer
Date: Mon, 12 Dec 2022 18:00:34 +0000
Message-ID: <202581.rc1046193026@nixpkgs.nixlore.dev>
In-Reply-To: <202581.rc1046184405@nixpkgs.nixlore.dev>
References: <202581@nixpkgs.nixlore.dev> <202581.rc1046184405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202581#discussion_r1046193026
X-GitHub-Login: i-am-logger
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

can you please provide more information, what is NativeBuildInputs?
