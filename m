From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.lifelines: init at 0.27.4
Date: Wed, 26 Oct 2022 18:09:56 +0000
Message-ID: <193990.rc1006025013@nixpkgs.nixlore.dev>
In-Reply-To: <193990.patch.1ed35fd27d55@nixpkgs.nixlore.dev>
References: <193990@nixpkgs.nixlore.dev> <193990.patch.1ed35fd27d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193990#discussion_r1006025013
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lifelines/default.nix b/pkgs/development/python-modules/lifelines/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    autograd
> +    autograd-gamma
> +    formulaic
> +  ];
> +
> +  meta = {
> +    homepage = "";
> +    description = " Survival analysis in Python";

```suggestion
    description = "Survival analysis in Python";
```
