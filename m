From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fortran-fpm: init at 0.9.0
Date: Fri, 23 Jun 2023 17:27:34 +0000
Message-ID: <239035.rc1240088932@nixpkgs.nixlore.dev>
In-Reply-To: <239035.patch.4edf0b8bc467@nixpkgs.nixlore.dev>
References: <239035@nixpkgs.nixlore.dev> <239035.patch.4edf0b8bc467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239035#discussion_r1240088932
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -13103,6 +13103,12 @@
> [...]
>      name = "Valentin Lorentz";
>    };
> +  proofconstruction = {
> +    email = "source@proof.construction";
> +    github = "proofconstruction";
> +    githubId = 74747193;
> +    name = "Alexander Groleau";
> +  };

please put this into it's own commit called: `maintainers add proofconstruction`
