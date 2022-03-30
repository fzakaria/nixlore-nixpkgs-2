From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING: rebase master to staging without pinging people
Date: Wed, 30 Mar 2022 21:31:15 +0000
Message-ID: <166472.rc838982527@nixpkgs.nixlore.dev>
In-Reply-To: <166472.patch.0f4a2f12afb1@nixpkgs.nixlore.dev>
References: <166472@nixpkgs.nixlore.dev> <166472.patch.0f4a2f12afb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166472#discussion_r838982527
X-GitHub-Login: piegamesde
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

Might be worth adding that one should rebase onto latest staging afterwards.
