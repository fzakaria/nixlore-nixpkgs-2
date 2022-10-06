From: "fingolfin" <fingolfin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Thu, 06 Oct 2022 23:23:04 +0000
Message-ID: <192548.rc989553873@nixpkgs.nixlore.dev>
In-Reply-To: <192548.patch.90eca1d362df@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev> <192548.patch.90eca1d362df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#discussion_r989553873
X-GitHub-Login: fingolfin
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

What is broken on Darwin / macOS?
