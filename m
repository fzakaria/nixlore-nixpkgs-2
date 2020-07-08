From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chore: add typed pr templates
Date: Wed, 08 Jul 2020 21:58:12 +0000
Message-ID: <92676.rc451848281@nixpkgs.nixlore.dev>
In-Reply-To: <92676.patch.5bf4838d5fb8@nixpkgs.nixlore.dev>
References: <92676@nixpkgs.nixlore.dev> <92676.patch.5bf4838d5fb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92676#discussion_r451848281
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE/module_update.md b/.github/PULL_REQUEST_TEMPLATE/module_update.md
> @@ -0,0 +1,64 @@
> [...]
> +```
> +
> +
> +
> +cat ./report.md
> +
> +
> +for cmd in $(ls ./results/**/**/**); do if $($cmd --help > /dev/null); then echo "- [x] \`$cmd --help\`: ok"; else "- [ ] \`$cmd --help\`: not ok -- tested otherwise"; fi; done

In this section it seems as if running `nixpkgs-review` is obligatory. This is not a good idea though if you want to file e.g. mass-rebuilds in a PR though.
