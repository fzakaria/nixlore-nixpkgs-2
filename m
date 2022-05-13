From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] primesieve, primecount: updates
Date: Fri, 13 May 2022 15:22:45 +0000
Message-ID: <172796.rc872515571@nixpkgs.nixlore.dev>
In-Reply-To: <172796.patch.91621176e04a@nixpkgs.nixlore.dev>
References: <172796@nixpkgs.nixlore.dev> <172796.patch.91621176e04a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172796#discussion_r872515571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/primecount/default.nix b/pkgs/applications/science/math/primecount/default.nix
> @@ -24,10 +29,10 @@ stdenv.mkDerivation rec {
> [...]
>    meta = with lib; {
> -    description = "Fast prime counting function implementations";
>      homepage = "https://github.com/kimwalisch/primecount";
> +    description = "Fast prime counting function implementations";
>      license = licenses.bsd2;
> +    inherit (primesieve.meta) maintainers;
>      platforms = platforms.unix;
> -    maintainers = teams.sage.members;

I would suggest to combine the maintainers.
