From: "AngryAnt" <AngryAnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] avalonia-ilspy: Init at 7.2-rc
Date: Wed, 20 Jul 2022 12:26:33 +0000
Message-ID: <182196.rc925543998@nixpkgs.nixlore.dev>
In-Reply-To: <182196.rc925489036@nixpkgs.nixlore.dev>
References: <182196@nixpkgs.nixlore.dev> <182196.rc925489036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182196#discussion_r925543998
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ilspy/default.nix b/pkgs/applications/misc/ilspy/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +, xorg
> +, libX11
> +, libICE
> +, libSM
> +, icu
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "ILSpy";

To be clear, if for example all gtk-based application packages had a `gtk` prefix then the point would be obvious and users would know to look for the package `gtk4-pika-backup` rather than `pika-backup` - in case someone might package `qt5-pika-backup` at some point.
