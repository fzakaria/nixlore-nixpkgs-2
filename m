From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinta: 2.0.1 -> 2.0.2, add translations
Date: Sun, 16 Jan 2022 18:02:25 +0000
Message-ID: <155224.rc785476087@nixpkgs.nixlore.dev>
In-Reply-To: <155224.patch.78abd4df66a1@nixpkgs.nixlore.dev>
References: <155224@nixpkgs.nixlore.dev> <155224.patch.78abd4df66a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155224#discussion_r785476087
X-GitHub-Login: bryanasdev000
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

No need to manually copy icon again ³?
