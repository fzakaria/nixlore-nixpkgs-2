From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.0-0 -> 7.1.0-1
Date: Tue, 22 Jun 2021 10:48:42 +0000
Message-ID: <127775.c865877525@nixpkgs.nixlore.dev>
In-Reply-To: <127775@nixpkgs.nixlore.dev>
References: <127775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127775#issuecomment-865877525
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-127775-to-release-21.05 origin/release-21.05
cd .worktree/backport-127775-to-release-21.05
git checkout -b backport-127775-to-release-21.05
ancref=$(git merge-base 9c06f438418a75c9be5372ac3f9907ef06106c6d 1688ff519bb0cca4b63fa9da7fd173a945ffb918)
git cherry-pick -x $ancref..1688ff519bb0cca4b63fa9da7fd173a945ffb918
```
