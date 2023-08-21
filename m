From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update/fix several python packages
Date: Mon, 21 Aug 2023 14:48:12 +0000
Message-ID: <250349.rc1300219483@nixpkgs.nixlore.dev>
In-Reply-To: <250349.rc1300130252@nixpkgs.nixlore.dev>
References: <250349@nixpkgs.nixlore.dev> <250349.rc1300130252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250349#discussion_r1300219483
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arviz/default.nix b/pkgs/development/python-modules/arviz/default.nix
> @@ -69,6 +72,7 @@ buildPythonPackage rec {
>      # pymc3 (circular dependency)
>      pyro-ppl
>      # pystan (not packaged)
> +    pytest-cov

Ok I didn't know that, thanks !
