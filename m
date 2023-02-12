From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: 2.6.2.2 -> 2.6.3
Date: Sun, 12 Feb 2023 21:16:27 +0000
Message-ID: <213896.rc1103877173@nixpkgs.nixlore.dev>
In-Reply-To: <213896.rc1103795481@nixpkgs.nixlore.dev>
References: <213896@nixpkgs.nixlore.dev> <213896.rc1103795481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213896#discussion_r1103877173
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/agda-categories/default.nix b/pkgs/development/libraries/agda/agda-categories/default.nix
> @@ -12,10 +12,10 @@ mkDerivation rec {
> [...]
>  
>    # Remove this once new version of agda-categories is released which
> -  # directly references standard-library-1.7.1
> +  # directly references standard-library-1.7.2
>    postPatch = ''
>      substituteInPlace agda-categories.agda-lib \
> -      --replace 'standard-library-1.7' 'standard-library-1.7.1'
> +      --replace 'standard-library-1.7' 'standard-library-1.7.2'

Right, but future updates of agda-categories will not be fine. See https://github.com/agda/agda-categories/commit/8643687021b321420665bdf7f9a27983b564291b
