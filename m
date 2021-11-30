From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github/PULL_REQUEST_TEMPLATE.md, CONTRIBUTING.md: 21.11 -> 22.05
Date: Tue, 30 Nov 2021 05:00:27 +0000
Message-ID: <147977.rc758932140@nixpkgs.nixlore.dev>
In-Reply-To: <147977.rc758931005@nixpkgs.nixlore.dev>
References: <147977@nixpkgs.nixlore.dev> <147977.rc758931005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147977#discussion_r758932140
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -53,10 +53,10 @@ For package version upgrades and such a one-line commit message is usually suffi
>  Follow these steps to backport a change into a release branch in compliance with the [commit policy](https://nixos.org/nixpkgs/manual/#submitting-changes-stable-release-branches).
>  
>  1. Take note of the commits in which the change was introduced into `master` branch.
> -2. Check out the target _release branch_, e.g. `release-20.09`. Do not use a _channel branch_ like `nixos-20.09` or `nixpkgs-20.09`.

```
2. Check out the target _release branch_, e.g. `release-20.09`. Do not use a _channel branch_ like `nixos-20.09`.
```
It's good to tell people what to target and to avoid `nixos-20.09`
