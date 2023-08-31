From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Doppler Terraform provider
Date: Thu, 31 Aug 2023 11:00:45 +0000
Message-ID: <250556.rc1311462304@nixpkgs.nixlore.dev>
In-Reply-To: <250556.rc1300706462@nixpkgs.nixlore.dev>
References: <250556@nixpkgs.nixlore.dev> <250556.rc1300706462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250556#discussion_r1311462304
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

> but would it be possible to cut another release with the license included as it doesn't apply retrospectively to already released versions.

https://github.com/DopplerHQ/terraform-provider-doppler/compare/v1.2.3...master

@srounce I'll comment here rather than the upstream issue, I think it is fine to add the license here and move forward with this PR. I think the intent is clear and the license commit is the only diff between this version and the repo HEAD.
