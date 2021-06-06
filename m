From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [docs] Define backport criteria
Date: Sun, 06 Jun 2021 23:04:08 +0000
Message-ID: <125701.rc646199799@nixpkgs.nixlore.dev>
In-Reply-To: <125701.rc646018530@nixpkgs.nixlore.dev>
References: <125701@nixpkgs.nixlore.dev> <125701.rc646018530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125701#discussion_r646199799
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CONTRIBUTING.md b/.github/CONTRIBUTING.md
> @@ -59,6 +59,14 @@ Follow these steps to backport a change into a release branch in compliance with
> [...]
>  6. When the backport pull request is merged and you have the necessary privileges you can also replace the label `9.needs: port to stable` with `8.has: port to stable` on the original pull request. This way maintainers can keep track of missing backports easier.
>  
> +## Criteria for Backporting changes
> +
> +Anything that does not cause user or downstream dependency regressions can be backported. This includes:
> +- New Packages / Modules
> +- Security / Patch updates
> +- Version updates which include new functionality (but no breaking changes)

if I remove the parenthesis, then I need to make it english, and it would probably be:
```
Version updates which include new functionality but do not include breaking changes
```
