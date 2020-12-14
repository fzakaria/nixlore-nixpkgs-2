From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unbreak ghcide
Date: Mon, 14 Dec 2020 13:07:52 +0000
Message-ID: <106897.rc542369073@nixpkgs.nixlore.dev>
In-Reply-To: <106897@nixpkgs.nixlore.dev>
References: <106897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106897#discussion_r542369073
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -100383,7 +100383,6 @@ self: {
>         license = stdenv.lib.licenses.asl20;
>         hydraPlatforms = stdenv.lib.platforms.none;
>         maintainers = with stdenv.lib.maintainers; [ maralorn ];
> -       broken = true;

I think you'll have to remove `ghcide` from the list of `broken-packages` in `configuration-hackage2nix.yaml` instead of editing it directly in this file.
