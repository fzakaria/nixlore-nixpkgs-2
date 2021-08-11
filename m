From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hydra-unstable: add missing perl deps
Date: Wed, 11 Aug 2021 10:22:25 +0000
Message-ID: <133482.rc686699065@nixpkgs.nixlore.dev>
In-Reply-To: <133482.patch.94a5b4ecf73c@nixpkgs.nixlore.dev>
References: <133482@nixpkgs.nixlore.dev> <133482.patch.94a5b4ecf73c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133482#discussion_r686699065
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -17433,6 +17476,37 @@ let
> [...]
> +      description = "A tiny Prometheus client";
> +      license = with lib.licenses; [ artistic1 gpl1Plus ];
> +    };
> +  };
> +
> +  PrometheusTinyShared = buildPerlPackage {
> +    pname = "Prometheus-Tiny-Shared";
> +    version = "0.023";

```suggestion
    version = "0.024";
```
