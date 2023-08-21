From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update/fix several python packages
Date: Mon, 21 Aug 2023 13:41:41 +0000
Message-ID: <250349.rc1300130252@nixpkgs.nixlore.dev>
In-Reply-To: <250349@nixpkgs.nixlore.dev>
References: <250349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250349#discussion_r1300130252
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arviz/default.nix b/pkgs/development/python-modules/arviz/default.nix
> @@ -69,6 +72,7 @@ buildPythonPackage rec {
>      # pymc3 (circular dependency)
>      pyro-ppl
>      # pystan (not packaged)
> +    pytest-cov

We don't care about coverage. As far as I remember, does `arviz` build fine with `pytest-cov`. If that's no longer the case then `pytest-cov` should be patched out.
