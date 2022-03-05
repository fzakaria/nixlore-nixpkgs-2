From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PULL_REQUEST_TEMPLATE.md: Request PRs describe themselves
Date: Sat, 05 Mar 2022 18:27:55 +0000
Message-ID: <162790.rc820134660@nixpkgs.nixlore.dev>
In-Reply-To: <162790.patch.d63249ac27e9@nixpkgs.nixlore.dev>
References: <162790@nixpkgs.nixlore.dev> <162790.patch.d63249ac27e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162790#discussion_r820134660
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -8,8 +8,12 @@ List of open PRs: https://github.com/NixOS/nixpkgs/pulls
> [...]
>  -->
> 
> -###### Motivation for this change
> +###### Description of this change
> 
> +<!--
> +For package updates please link to a changelog or describe changes, this helps your fellow maintainers discover breaking updates.
> +For new packages please briefly describe and provide a link to the package homepage, this helps additional maintainers find your package.

Can you rework that sentence? I'm not sure what to "describe". Also I'm not sure how "find your package" is a good argument.
