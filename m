From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/backport-action 0.0.8 -> 0.0.9
Date: Sun, 27 Nov 2022 13:55:29 +0000
Message-ID: <202500.rc1032936182@nixpkgs.nixlore.dev>
In-Reply-To: <202500.rc1032935668@nixpkgs.nixlore.dev>
References: <202500@nixpkgs.nixlore.dev> <202500.rc1032935668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202500#discussion_r1032936182
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
> @@ -26,7 +26,7 @@ jobs:
>            fetch-depth: 0
>            ref: ${{ github.event.pull_request.head.sha }}
>        - name: Create backport PRs
> -        uses: zeebe-io/backport-action@v0.0.8
> +        uses: zeebe-io/backport-action@v0.0.9

It looks like this has already been discussed in #140301, sorry for the noise and feel free to disregard my comment. Dependabot support has however been improved since then and updating the commit reference and the associated comment is not an issue anymore (see https://github.com/dependabot/dependabot-core/pull/5951)
