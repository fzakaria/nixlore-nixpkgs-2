From: "srounce" <srounce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Doppler Terraform provider
Date: Thu, 31 Aug 2023 16:58:53 +0000
Message-ID: <250556.rc1311932029@nixpkgs.nixlore.dev>
In-Reply-To: <250556.rc1300706462@nixpkgs.nixlore.dev>
References: <250556@nixpkgs.nixlore.dev> <250556.rc1300706462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250556#discussion_r1311932029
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

Ah, I didn't see your comment and have updated my PR to start from v1.2.4 to avoid any ambiguity.
