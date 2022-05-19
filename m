From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heisenbridge: 1.12.0 -> 1.13.0
Date: Thu, 19 May 2022 22:07:00 +0000
Message-ID: <173639.rc877577304@nixpkgs.nixlore.dev>
In-Reply-To: <173639.rc877558888@nixpkgs.nixlore.dev>
References: <173639@nixpkgs.nixlore.dev> <173639.rc877558888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173639#discussion_r877577304
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/heisenbridge/default.nix b/pkgs/servers/heisenbridge/default.nix
> @@ -1,13 +1,13 @@
> [...]
> +  version = "1.13.0";
>  
>    src = fetchFromGitHub {
>      owner = "hifi";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-10y0sWpOLbjbGBpOjr1/tJrhcOsCwcm2sSO5kHfmJZA=";
> +    rev = "refs/tags/v${version}";

Maybe it was a change in [nixpkgs-update](https://github.com/ryantm/nixpkgs-update) that caused that?
