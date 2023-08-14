From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] Clean up contributing documentation
Date: Mon, 14 Aug 2023 11:57:48 +0000
Message-ID: <245243.rc1293368500@nixpkgs.nixlore.dev>
In-Reply-To: <245243.patch.de5a39f5e7d8@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev> <245243.patch.de5a39f5e7d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243#discussion_r1293368500
X-GitHub-Login: minijackson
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

Somehow, some `heavy_check_mark`s gets replaced with the green one (image), and some other with the black one (emoji), which is harder to run with the dark theme. Not sure what's happening
