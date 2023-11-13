From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.gcodepy: init at 0.1.1
Date: Mon, 13 Nov 2023 09:24:22 +0000
Message-ID: <259444.r1726843088@nixpkgs.nixlore.dev>
In-Reply-To: <259444@nixpkgs.nixlore.dev>
References: <259444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259444#pullrequestreview-1726843088
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package LGTM besides two minor points.

You'll need to make sure there are only two commits: "maintainers: add n00b0ss" and the package init. This policy is fairly strict.
It can be done in two ways:
- interactive rebase (see e.g. [here](https://www.jetbrains.com/guide/java/tutorials/git-interactive-rebase/cli/) for a tutorial), or equivalent in a git GUI wrapper
- create a new branch and [copy the changes over manually](https://xkcd.com/1597/), then open a new PR or force-push that branch to `gcodepy`
