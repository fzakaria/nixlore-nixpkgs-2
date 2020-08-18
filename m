From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.sopel: 7.0.5 -> 7.0.6
Date: Tue, 18 Aug 2020 18:23:20 +0000
Message-ID: <95689.rc472395073@nixpkgs.nixlore.dev>
In-Reply-To: <95689.rc472386055@nixpkgs.nixlore.dev>
References: <95689@nixpkgs.nixlore.dev> <95689.rc472386055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95689#discussion_r472395073
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geoip2/default.nix b/pkgs/development/python-modules/geoip2/default.nix
> @@ -1,24 +1,29 @@
> [...]
>  
> -  checkInputs = [ requests-mock ];
> +  propagatedBuildInputs = [ aiohttp requests maxminddb ];
> +
> +  checkInputs = [ mocket requests-mock ];
>  
>    meta = with lib; {
>      description = "MaxMind GeoIP2 API";

I only noticed they were broken, I'm not going to maintain those packages.
