From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 20.10.15 -> 20.10.16
Date: Wed, 25 May 2022 17:01:20 +0000
Message-ID: <174546.c1137560569@nixpkgs.nixlore.dev>
In-Reply-To: <174546@nixpkgs.nixlore.dev>
References: <174546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174546#issuecomment-1137560569
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-174546-to-release-21.11 origin/release-21.11
cd .worktree/backport-174546-to-release-21.11
git checkout -b backport-174546-to-release-21.11
ancref=$(git merge-base 7fa8d8b2e206be87de8e4128441384f171c8a33b f21fb9441f7fdb48fb5ee4463a082d9fda3474c9)
git cherry-pick -x $ancref..f21fb9441f7fdb48fb5ee4463a082d9fda3474c9
```
