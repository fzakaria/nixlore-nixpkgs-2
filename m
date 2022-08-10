From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] varnish71: 7.1.0 -> 7.1.1
Date: Wed, 10 Aug 2022 17:41:15 +0000
Message-ID: <185917.c1211041870@nixpkgs.nixlore.dev>
In-Reply-To: <185917@nixpkgs.nixlore.dev>
References: <185917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185917#issuecomment-1211041870
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-185917-to-release-22.05 origin/release-22.05
cd .worktree/backport-185917-to-release-22.05
git checkout -b backport-185917-to-release-22.05
ancref=$(git merge-base a7f89ddd6313ef88fc9c6534ac2511ba9da85fdb cdbf0d5d673ed2475f29a440f3079588d3123aa6)
git cherry-pick -x $ancref..cdbf0d5d673ed2475f29a440f3079588d3123aa6
```
