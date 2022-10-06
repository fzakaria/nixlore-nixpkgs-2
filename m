From: "fingolfin" <fingolfin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Thu, 06 Oct 2022 23:22:53 +0000
Message-ID: <192548.rc989553788@nixpkgs.nixlore.dev>
In-Reply-To: <192548.patch.90eca1d362df@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev> <192548.patch.90eca1d362df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#discussion_r989553788
X-GitHub-Login: fingolfin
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

I just talked to @ChrisJefferson and I don't think he's using NixOS anymore, so perhaps remove him? But he can and should of course say so himself
