From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gprof2dot: 2019.11.30 -> 2021.02.21
Date: Thu, 28 Oct 2021 19:01:39 +0000
Message-ID: <143220.rc738669910@nixpkgs.nixlore.dev>
In-Reply-To: <143220.rc737840555@nixpkgs.nixlore.dev>
References: <143220@nixpkgs.nixlore.dev> <143220.rc737840555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143220#discussion_r738669910
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gprof2dot/default.nix b/pkgs/development/python-modules/gprof2dot/default.nix
> @@ -1,18 +1,35 @@
> [...]
>      repo = "gprof2dot";
>      rev = version;
> -    sha256 = "1nw4cfwimd0djarw4wc756q095xir78js8flmycg6g7sl3l6p27s";
> +    sha256 = "1jjhsjf5fdi1fkn7mvhnzkh6cynl8gcjrygd3cya5mmda3akhzic";
>    };
>  
> +  # Needed so graphviz is on the path at runtime
> +  propagatedBuildInputs = [ graphviz ];

Good point. Used that, seems to work.
