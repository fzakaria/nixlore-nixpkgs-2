From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pythran: 0.9.12 -> 0.11.0
Date: Tue, 28 Jun 2022 17:26:12 +0000
Message-ID: <179421.rc908762029@nixpkgs.nixlore.dev>
In-Reply-To: <179421.patch.261055164319@nixpkgs.nixlore.dev>
References: <179421@nixpkgs.nixlore.dev> <179421.patch.261055164319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179421#discussion_r908762029
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythran/default.nix b/pkgs/development/python-modules/pythran/default.nix
> @@ -22,13 +22,13 @@ let
> [...]
>      owner = "serge-sans-paille";
>      repo = "pythran";
>      rev = version;
> -    sha256 = "sha256-lQbVq4K/Q8RzlFhE+l3HPCmUGmauXawcKe31kfbUHsI=";
> +    sha256 = "sha256-F9gUZOTSuiqvfGoN4yQqwUg9mnCeBntw5eHO7ZnjpzI=";
>    };
>  
>    patches = [

Please remove pytest-runner.
