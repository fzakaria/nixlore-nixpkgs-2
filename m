From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Python fbprophet
Date: Sun, 28 Jun 2020 04:46:37 +0000
Message-ID: <91701.rc446599716@nixpkgs.nixlore.dev>
In-Reply-To: <91701.patch.87d536aa154a@nixpkgs.nixlore.dev>
References: <91701@nixpkgs.nixlore.dev> <91701.patch.87d536aa154a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91701#discussion_r446599716
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2839,6 +2839,16 @@ in {
> [...]
> +
> +  pystan = callPackage ../development/python-modules/pystan { };
> +
> +  cmdstanpy = callPackage ../development/python-modules/cmdstanpy { };
> +
> +  lunar-calendar = callPackage ../development/python-modules/LunarCalendar { };
> +
> +  korean-lunar-calendar = callPackage ../development/python-modules/korean-lunar-calendar { };

please attempt to sort these. Yes, python-packages.nix is not in amazing state, but not reason to continue adding to the mess
