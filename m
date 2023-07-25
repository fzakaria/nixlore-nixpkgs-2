From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] Clean up contributing documentation
Date: Tue, 25 Jul 2023 16:37:30 +0000
Message-ID: <245243.rc1273821347@nixpkgs.nixlore.dev>
In-Reply-To: <245243.rc1272792485@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev> <245243.rc1272792485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243#discussion_r1273821347
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -61,16 +239,103 @@ Pull requests should not be squash merged in order to keep complete commit messa
> [...]
> +- If you created a branch based on your current NixOS, [rebase](https://git-scm.com/book/en/v2/Git-Branching-Rebasing) your branch against current `master`.
> +
> +- Push your changes to your fork of nixpkgs.
> +- Create the pull request
> +
> +(pushing, creating a pull request, select the right branch (link to above section))
> +
> +When pull requests are made, our tooling automation bot,

I cleaned up the history now. Content was strictly only moved, only adding new titles when really necessary, and then wrapping them with () to indicate they need to be considered. For every commit only contents from a single file was moved.
