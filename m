From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stduuid: init at 1.2.2
Date: Sat, 17 Sep 2022 10:23:54 +0000
Message-ID: <191551.c1250045025@nixpkgs.nixlore.dev>
In-Reply-To: <191551@nixpkgs.nixlore.dev>
References: <191551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191551#issuecomment-1250045025
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-191551-to-release-22.05 origin/release-22.05
cd .worktree/backport-191551-to-release-22.05
git checkout -b backport-191551-to-release-22.05
ancref=$(git merge-base da6a05816e7fa5226c3f61e285ef8d9dfc868f3c c29a6a6416aebab42aa8c0d48380ed3f8caeb9cd)
git cherry-pick -x $ancref..c29a6a6416aebab42aa8c0d48380ed3f8caeb9cd
```
