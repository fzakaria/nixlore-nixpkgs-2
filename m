From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symfony-cli: 4.26.0 -> 4.26.3
Date: Thu, 16 Sep 2021 20:42:29 +0000
Message-ID: <138177.c921230608@nixpkgs.nixlore.dev>
In-Reply-To: <138177@nixpkgs.nixlore.dev>
References: <138177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138177#issuecomment-921230608
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-138177-to-release-21.05 origin/release-21.05
cd .worktree/backport-138177-to-release-21.05
git checkout -b backport-138177-to-release-21.05
ancref=$(git merge-base 2006672bf082d53165840189b97c43cf9aa3fd6c ff6fb898ac11223e281cffac992246e3b6c31a97)
git cherry-pick -x $ancref..ff6fb898ac11223e281cffac992246e3b6c31a97
```
