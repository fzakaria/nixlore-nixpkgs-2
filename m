From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.prophet: init at 1.1.4
Date: Wed, 12 Jul 2023 01:49:47 +0000
Message-ID: <242952.rc1260465485@nixpkgs.nixlore.dev>
In-Reply-To: <242952.patch.4df9ed01d3ba@nixpkgs.nixlore.dev>
References: <242952@nixpkgs.nixlore.dev> <242952.patch.4df9ed01d3ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242952#discussion_r1260465485
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmdstanpy/default.nix b/pkgs/development/python-modules/cmdstanpy/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  pname = "cmdstanpy";
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "stan-dev";
> +    repo = "cmdstanpy";
> +    rev = "refs/tags/v${version}";
> +    sha256 = "sha256-9kAd3rbSctWEhAzB6RiQlbg5/uVxGIghYLus8hWzBFQ=";

```suggestion
    hash = "sha256-9kAd3rbSctWEhAzB6RiQlbg5/uVxGIghYLus8hWzBFQ=";
```
It would be better to use `hash`.
https://nixos.org/manual/nixpkgs/stable/#fetchurl
