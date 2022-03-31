From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING: rebase master to staging without pinging people
Date: Thu, 31 Mar 2022 08:02:43 +0000
Message-ID: <166472.rc839298688@nixpkgs.nixlore.dev>
In-Reply-To: <166472.rc838982527@nixpkgs.nixlore.dev>
References: <166472@nixpkgs.nixlore.dev> <166472.rc838982527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166472#discussion_r839298688
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -52,6 +52,35 @@ In addition to writing properly formatted commit messages, it's important to inc
> [...]
> +git rebase --onto=$common $commits
> +# Force push your changes
> +git push origin $(git branch --show-current) --force-with-lease
> +```
> +
> +Then change the base branch in the GitHub PR with the "Edit" button in the top
> +right corner, i.e. `master` → `staging`.
> +

The very important part here is to do it after changing the base branch.
