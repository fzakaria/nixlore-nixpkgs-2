From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chore: add typed pr templates
Date: Thu, 09 Jul 2020 16:39:56 +0000
Message-ID: <92676.rc452349358@nixpkgs.nixlore.dev>
In-Reply-To: <92676.patch.0096f10f0211@nixpkgs.nixlore.dev>
References: <92676@nixpkgs.nixlore.dev> <92676.patch.0096f10f0211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92676#discussion_r452349358
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE/leaf_package_update.md b/.github/PULL_REQUEST_TEMPLATE/leaf_package_update.md
> @@ -0,0 +1,65 @@
> [...]
> +```
> +
> +
> +
> +cat ./report.md
> +
> +
> +for cmd in $(ls ./results/**/**/**); do if $($cmd --help > /dev/null); then echo "- [x] \`$cmd --help\`: ok"; else "- [ ] \`$cmd --help\`: not ok -- tested otherwise"; fi; done

@Mic92 Let's replace this whole section by standardized output from the `nixpkgs-review`'s `report.md`

- We could add some logs, so any pull requester can get efficient hands on help directly by an experienced reviewer if they hit an obstacle.
- https://github.com/Mic92/nixpkgs-review/pull/117 is already in the making
