From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs: 12.22.3 -> 12.22.4, 14.17.3 -> 14.17.4
Date: Thu, 29 Jul 2021 18:21:15 +0000
Message-ID: <131982.c889361313@nixpkgs.nixlore.dev>
In-Reply-To: <131982@nixpkgs.nixlore.dev>
References: <131982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131982#issuecomment-889361313
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-131982-to-release-21.05 origin/release-21.05
cd .worktree/backport-131982-to-release-21.05
git checkout -b backport-131982-to-release-21.05
ancref=$(git merge-base 3936313b1f13c198ee1ae56009db55fd6a87ab02 c7a1fddc2fe23ff2238ab5e514c1d66f757b401e)
git cherry-pick -x $ancref..c7a1fddc2fe23ff2238ab5e514c1d66f757b401e
```
