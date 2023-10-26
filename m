From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A strategy for evolving the `pkgs/by-name` CI checks
Date: Thu, 26 Oct 2023 14:49:18 +0000
Message-ID: <256788.c1781284323@nixpkgs.nixlore.dev>
In-Reply-To: <256788@nixpkgs.nixlore.dev>
References: <256788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256788#issuecomment-1781284323
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know whether it's a viable solution, but I would advocate for considering using some kind of merge train (either [GitHub's native merge queues](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue#about-merge-queues) or one of the many bots that do that). It looks like it's the “obvious” solution to the problem of having PRs pass the CI but break master once they are merged.
