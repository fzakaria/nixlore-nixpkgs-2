From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 7.1.1 -> 7.2.0
Date: Wed, 07 Sep 2022 21:44:36 +0000
Message-ID: <188413.c1239929016@nixpkgs.nixlore.dev>
In-Reply-To: <188413@nixpkgs.nixlore.dev>
References: <188413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188413#issuecomment-1239929016
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-188413-to-release-22.05 origin/release-22.05
cd .worktree/backport-188413-to-release-22.05
git checkout -b backport-188413-to-release-22.05
ancref=$(git merge-base 9ce248ee345615498a4b40150e0da4e7ffbb660f 72a667cbd912f78256c7a67826021601c23d2a75)
git cherry-pick -x $ancref..72a667cbd912f78256c7a67826021601c23d2a75
```
