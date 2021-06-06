From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [docs] Define backport criteria
Date: Sun, 06 Jun 2021 23:12:27 +0000
Message-ID: <125701.rc646200668@nixpkgs.nixlore.dev>
In-Reply-To: <125701.rc646018490@nixpkgs.nixlore.dev>
References: <125701@nixpkgs.nixlore.dev> <125701.rc646018490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125701#discussion_r646200668
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CONTRIBUTING.md b/.github/CONTRIBUTING.md
> @@ -59,6 +59,14 @@ Follow these steps to backport a change into a release branch in compliance with
> [...]
>  
> +## Criteria for Backporting changes
> +
> +Anything that does not cause user or downstream dependency regressions can be backported. This includes:
> +- New Packages / Modules
> +- Security / Patch updates
> +- Version updates which include new functionality (but no breaking changes)
> +- Software which is always meant to be at it's latest. (E.g. `spotify`, `steam`, or `discord`)

browser will be a different bullet
