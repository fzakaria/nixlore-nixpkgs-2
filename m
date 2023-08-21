From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Doppler Terraform provider
Date: Mon, 21 Aug 2023 22:18:55 +0000
Message-ID: <250556.rc1300706462@nixpkgs.nixlore.dev>
In-Reply-To: <250556.patch.17024177a360@nixpkgs.nixlore.dev>
References: <250556@nixpkgs.nixlore.dev> <250556.patch.17024177a360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250556#discussion_r1300706462
X-GitHub-Login: zowoq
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

https://github.com/DopplerHQ/terraform-provider-doppler 

Where did you get the license from, upstream doesn't seem to have one in their repo? 

Almost all of the providers set their license automatically when they are updated based on what is used in the upstream repo.
