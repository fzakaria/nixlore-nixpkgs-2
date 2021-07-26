From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mrbayes: modernize
Date: Mon, 26 Jul 2021 09:38:28 +0000
Message-ID: <131531.rc676447441@nixpkgs.nixlore.dev>
In-Reply-To: <131531.patch.108ad942fbd0@nixpkgs.nixlore.dev>
References: <131531@nixpkgs.nixlore.dev> <131531.patch.108ad942fbd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131531#discussion_r676447441
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/mrbayes/default.nix b/pkgs/applications/science/biology/mrbayes/default.nix
> @@ -22,8 +38,9 @@ stdenv.mkDerivation rec {
>        MrBayes uses a simulation technique called Markov chain Monte Carlo (or
>        MCMC) to approximate the posterior probabilities of trees.
>      '';
> -    license     = licenses.gpl2;
> -    homepage    = "http://mrbayes.csit.fsu.edu/";
> +    maintainers = with maintainers; [ ];
> +    license = licenses.gpl2;
> +    homepage = "http://mrbayes.csit.fsu.edu/";

```suggestion
    homepage = "https://nbisweden.github.io/MrBayes/";
```
