From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] profiteur: jailbreak and un-break
Date: Tue, 05 Jan 2021 16:54:49 +0000
Message-ID: <108452.rc552060324@nixpkgs.nixlore.dev>
In-Reply-To: <108452.r561960127@nixpkgs.nixlore.dev>
References: <108452@nixpkgs.nixlore.dev> <108452.r561960127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108452#discussion_r552060324
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -205972,8 +205972,6 @@ self: {
>         ];
>         description = "Treemap visualiser for GHC prof files";
>         license = stdenv.lib.licenses.bsd3;
> -       hydraPlatforms = stdenv.lib.platforms.none;
> -       broken = true;

You don't need to remove these, they will automatically be removed by `hackage2nix` before the next time the `haskell-updates` branch is merged.
