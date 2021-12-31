From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chex: init at unstable-2021-12-16
Date: Fri, 31 Dec 2021 17:04:59 +0000
Message-ID: <152969.rc777034815@nixpkgs.nixlore.dev>
In-Reply-To: <152969.patch.d16bd9ddb753@nixpkgs.nixlore.dev>
References: <152969@nixpkgs.nixlore.dev> <152969.patch.d16bd9ddb753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152969#discussion_r777034815
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chex/default.nix b/pkgs/development/python-modules/chex/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +, numpy
> +, toolz
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "chex";
> +  # As of 2021-12-29, the latest official version has broken tests with jax 0.2.26.
> +  version = "5adc10e0b4218f8ec775567fca38b68bbad42a3a";

Version should either be unstable-yyyy-mm-dd with the revision only being used in the fetcher or alternatively you can use the format described here: https://github.com/NixOS/rfcs/pull/107
