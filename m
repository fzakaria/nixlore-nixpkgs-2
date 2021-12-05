From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-typeracer: 2.0.4 -> 2.0.8
Date: Sun, 05 Dec 2021 05:06:04 +0000
Message-ID: <148590.rc762511319@nixpkgs.nixlore.dev>
In-Reply-To: <148590.patch.d1916993471b@nixpkgs.nixlore.dev>
References: <148590@nixpkgs.nixlore.dev> <148590.patch.d1916993471b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148590#discussion_r762511319
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/terminal-typeracer/default.nix b/pkgs/applications/misc/terminal-typeracer/default.nix
> @@ -29,6 +29,6 @@ rustPlatform.buildRustPackage rec {
>      homepage = "https://gitlab.com/ttyperacer/terminal-typeracer";
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ yoctocell ];
> -    platforms = platforms.x86_64;
> +    platforms = platforms.unix;

This is the default for buildRustPackage and shouldn't be repeated.
