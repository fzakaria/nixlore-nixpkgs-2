From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] Clean up contributing documentation
Date: Mon, 14 Aug 2023 16:48:52 +0000
Message-ID: <245243.rc1293725907@nixpkgs.nixlore.dev>
In-Reply-To: <245243.rc1293350229@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev> <245243.rc1293350229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243#discussion_r1293725907
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -83,35 +83,28 @@ This section describes in some detail how changes can be made and proposed with
> [...]
> +   Useful Git commands that can help a lot with this are `git commit --patch --amend` and `git rebase --interactive`.
> +   With a rewritten history you need to force-push the commits using
> +   ```
> +   git push --force-with-lease
> +   ```
> -When pull requests are made, our tooling automation bot,
> -[OfBorg](https://github.com/NixOS/ofborg) will perform various checks
> -to help ensure expression quality.

That is a good point, this is one sentence I removed because I didn't quiet know where it would fit, but I think this should work: 182d3551c5e409ee43a57e65a1160e2cf37a4b4e
