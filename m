From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Fri, 07 Oct 2022 15:06:14 +0000
Message-ID: <192548.rc990191260@nixpkgs.nixlore.dev>
In-Reply-To: <192548.rc989553873@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev> <192548.rc989553873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#discussion_r990191260
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gap/default.nix b/pkgs/applications/science/math/gap/default.nix
> @@ -141,12 +154,7 @@ stdenv.mkDerivation rec {
> [...]
> -    [
> -      raskin
> -      chrisjefferson
> -      timokau
> -    ];
> +    maintainers = with maintainers; [ chrisjefferson ] ++ teams.sage.members;
>      platforms = platforms.all;
>      broken = stdenv.isDarwin;

I don't know! This is preexisting, I will try to remove this line and see what CI says. Thanks for pointing this out!
