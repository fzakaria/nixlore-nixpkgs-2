From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckstation: 0.pre+date=2022-01-18 -> unstable-2022-08-22
Date: Tue, 23 Aug 2022 21:21:26 +0000
Message-ID: <188024.rc953119964@nixpkgs.nixlore.dev>
In-Reply-To: <188024.patch.87947c98363f@nixpkgs.nixlore.dev>
References: <188024@nixpkgs.nixlore.dev> <188024.patch.87947c98363f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188024#discussion_r953119964
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/duckstation/default.nix b/pkgs/applications/emulators/duckstation/default.nix
> @@ -42,12 +44,11 @@ mkDerivation rec {
> [...]
>      curl
> -    gtk3
> -    libevdev
>      libpulseaudio
> +    libXrandr
>      mesa
>      qtbase
> -    sndio

sndio is technically used by Cubeb (tier 2 support (out of 4)), I don't know how important it is, though.
