From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 14.7.4 -> 14.8.2
Date: Mon, 28 Feb 2022 10:19:54 +0000
Message-ID: <162088.c1054103109@nixpkgs.nixlore.dev>
In-Reply-To: <162088@nixpkgs.nixlore.dev>
References: <162088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162088#issuecomment-1054103109
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-162088-to-release-21.11 origin/release-21.11
cd .worktree/backport-162088-to-release-21.11
git checkout -b backport-162088-to-release-21.11
ancref=$(git merge-base 07ea91713431e6614849f6ff5824f076fffe9e9c 09abb37955ca992608cc32732f9a837d87cbda20)
git cherry-pick -x $ancref..09abb37955ca992608cc32732f9a837d87cbda20
```
