From: "AngryAnt" <AngryAnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] avalonia-ilspy: Init at 7.2-rc
Date: Wed, 20 Jul 2022 12:02:50 +0000
Message-ID: <182196.rc925522858@nixpkgs.nixlore.dev>
In-Reply-To: <182196.rc925487567@nixpkgs.nixlore.dev>
References: <182196@nixpkgs.nixlore.dev> <182196.rc925487567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182196#discussion_r925522858
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ilspy/default.nix b/pkgs/applications/misc/ilspy/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +#, stdenv.cc.cc.lib
> +, lttng-ust
> +, libkrb5
> +, zlib
> +, fontconfig
> +
> +, openssl_1_1
> +, xorg

Opted to include those for transparency of what is _actually_ used by the package. This is against guidelines?
