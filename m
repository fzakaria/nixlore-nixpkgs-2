From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chore: add typed pr templates
Date: Thu, 09 Jul 2020 16:36:10 +0000
Message-ID: <92676.rc452347055@nixpkgs.nixlore.dev>
In-Reply-To: <92676.rc451848281@nixpkgs.nixlore.dev>
References: <92676@nixpkgs.nixlore.dev> <92676.rc451848281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92676#discussion_r452347055
X-GitHub-Login: blaggacao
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

Ok thanks added a new template and some additional explication. Since mass rebuilds be done by core maintainers the checklist is less descriptive, assuming people already know what they  are doing.
