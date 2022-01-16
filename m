From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinta: 2.0.1 -> 2.0.2, add translations
Date: Sun, 16 Jan 2022 18:06:41 +0000
Message-ID: <155224.rc785476503@nixpkgs.nixlore.dev>
In-Reply-To: <155224.rc785476087@nixpkgs.nixlore.dev>
References: <155224@nixpkgs.nixlore.dev> <155224.rc785476087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155224#discussion_r785476503
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pinta/default.nix b/pkgs/applications/graphics/pinta/default.nix
> @@ -37,35 +40,39 @@ buildDotnetModule rec {
> [...]
> +    # Rename the binary
> +    mv "$out/bin/Pinta" "$out/bin/pinta"
>  
> -    # Fix and copy desktop file
> -    # TODO: fix this propely by using the autoreconf+pkg-config build system
> -    # from upstream
> -    mkdir -p $out/share/applications
> -    substitute xdg/pinta.desktop.in $out/share/applications/Pinta.desktop \

No, it is automatically copied [here](https://github.com/NixOS/nixpkgs/pull/155224/files#diff-e77b2e0a14c230e5341467fce27888c5f0481c71bce22f9dbc0f0e0957378225R71-R75).
