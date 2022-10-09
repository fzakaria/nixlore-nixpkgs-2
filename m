From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Sun, 09 Oct 2022 20:39:15 +0000
Message-ID: <192548.rc990836984@nixpkgs.nixlore.dev>
In-Reply-To: <192548.rc989553788@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev> <192548.rc989553788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#discussion_r990836984
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gap/default.nix b/pkgs/applications/science/math/gap/default.nix
> @@ -141,12 +154,7 @@ stdenv.mkDerivation rec {
> [...]
>      description = "Computational discrete algebra system";
> -    maintainers = with maintainers;
> -    [
> -      raskin
> -      chrisjefferson
> -      timokau
> -    ];
> +    maintainers = with maintainers; [ chrisjefferson ] ++ teams.sage.members;

I will add the comment suggested by 7c6f434c ("We are also grateful to ChrisJefferson for previous work on the package and help with GAP-related questions from the upstream point of view.") before pushing.
