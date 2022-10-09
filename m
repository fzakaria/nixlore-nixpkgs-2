From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Sun, 09 Oct 2022 19:57:16 +0000
Message-ID: <192548.rc990832262@nixpkgs.nixlore.dev>
In-Reply-To: <192548.rc989553788@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev> <192548.rc989553788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#discussion_r990832262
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

Removed, we can always add him back later if he so desires. For reference, he added himself back in 2016 (#15939) and although he hasn't been using NixOS for a while, he's been providing upstream feedback frequently (see, e.g., https://github.com/NixOS/nixpkgs/pull/54127#issuecomment-455093638). Thanks for all the help, Chris :)
