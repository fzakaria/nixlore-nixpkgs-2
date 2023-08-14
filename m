From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] Clean up contributing documentation
Date: Mon, 14 Aug 2023 03:03:19 +0000
Message-ID: <245243.rc1292929468@nixpkgs.nixlore.dev>
In-Reply-To: <245243.patch.de5a39f5e7d8@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev> <245243.patch.de5a39f5e7d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243#discussion_r1292929468
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -145,32 +261,490 @@ for review, which allows you to sidestep this issue.
> [...]
> +
> +Furthermore, if the change causes a [mass rebuild][mass-rebuild], use the appropriate staging branch instead:
> +- Mass rebuilds to `master` should go to `staging` instead.
> +- Mass rebuilds to `release-XX.YY` should go to `staging-XX.YY` instead.
> +
> +See [this section][staging] for more details about such changes propagate between the branches.
> +
> +### Changes acceptable for releases

This section was titled differently before, but I also rewrote its contents to make more sense
