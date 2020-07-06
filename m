From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nxpmicro-mfgtools: init at 1.3.191
Date: Mon, 06 Jul 2020 18:35:21 +0000
Message-ID: <91634.rc450408651@nixpkgs.nixlore.dev>
In-Reply-To: <91634.rc448773612@nixpkgs.nixlore.dev>
References: <91634@nixpkgs.nixlore.dev> <91634.rc448773612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91634#discussion_r450408651
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/nxpmicro-mfgtools/default.nix b/pkgs/applications/science/electronics/nxpmicro-mfgtools/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  libusb1,
> +  libzip,
> +  openssl,
> +  pkg-config
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname   = "nxpmicro-mfgtools";

Whoops, seems like we are force-pushing at the same time. If you only fixed the syntax error, I can push my changes again.
