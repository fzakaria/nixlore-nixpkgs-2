From: "srounce" <srounce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Doppler Terraform provider
Date: Tue, 22 Aug 2023 10:12:07 +0000
Message-ID: <250556.rc1301418561@nixpkgs.nixlore.dev>
In-Reply-To: <250556.rc1300706462@nixpkgs.nixlore.dev>
References: <250556@nixpkgs.nixlore.dev> <250556.rc1300706462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250556#discussion_r1301418561
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
> @@ -353,6 +353,15 @@
> [...]
>    },
> +  "doppler": {
> +    "hash": "sha256-GhJ8wOsl696nBZwoTx7o1JzLP35CiTeUKP/d6LrzOqE",
> +    "homepage": "https://registry.terraform.io/providers/DopplerHQ/doppler",
> +    "owner": "DopplerHQ",
> +    "repo": "terraform-provider-doppler",
> +    "rev": "v1.2.3",
> +    "spdx": "MPL-2.0",

That's a good question. Tbh I just copied a block next to it and then changed most of the fields and assumed it too would be MPL2. I created DopplerHQ/terraform-provider-doppler#54 and hopefully some light can be shed on this.
