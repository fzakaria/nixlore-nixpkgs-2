From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] Clean up contributing documentation
Date: Mon, 14 Aug 2023 16:56:14 +0000
Message-ID: <245243.rc1293733021@nixpkgs.nixlore.dev>
In-Reply-To: <245243.rc1293368500@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev> <245243.rc1293368500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243#discussion_r1293733021
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -205,32 +186,33 @@ gitGraph
> [...]
> +| branch | `master` | `staging` | `staging-next` |
> +| --- | --- | --- | --- |
> +| Used for development | :heavy_check_mark: | :heavy_check_mark: | :x: |
> +| Built by Hydra | :heavy_check_mark: | :x: | :heavy_check_mark: |
> +| [Mass rebuilds](#mass-rebuilds) | :x: | :heavy_check_mark: | :warning: Only to fix Hydra builds |
> +| Critical security fixes | :heavy_check_mark: for non-mass-rebuilds | :x: | :heavy_check_mark: for mass-rebuilds |
> +| Automatically merged into | `staging-next` | - | `staging` |
> +| Manually merged into | - | `staging-next` | `master` |

Yeah I saw that too, super weird. Switching to emoji's seems to make it work correctly though, so I did that: eb758105cd3fe45a7164c03077deeaff7d0bc1da :smile:
