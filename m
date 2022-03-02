From: "simeoncarstens" <simeoncarstens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python39Packages.pymc3: fix
Date: Wed, 02 Mar 2022 16:47:12 +0000
Message-ID: <161947.rc817890972@nixpkgs.nixlore.dev>
In-Reply-To: <161947.patch.8374c8167f36@nixpkgs.nixlore.dev>
References: <161947@nixpkgs.nixlore.dev> <161947.patch.8374c8167f36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161947#discussion_r817890972
X-GitHub-Login: simeoncarstens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymc3/default.nix b/pkgs/development/python-modules/pymc3/default.nix
> @@ -67,9 +73,9 @@ buildPythonPackage rec {
>      description = "Bayesian estimation, particularly using Markov chain Monte Carlo (MCMC)";
>      homepage = "https://github.com/pymc-devs/pymc3";
>      license = lib.licenses.asl20;
> -    maintainers = with lib.maintainers; [ ilya-kolpakov ];
> +    maintainers = with lib.maintainers; [ nidabdella ];
>      # several dependencies are not declared and in the end it requires theano-pymc3
>      # instead of Theano. The former is currently not packaged.

```suggestion
```
