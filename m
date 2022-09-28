From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{web,desktop}: 1.11.5 -> 1.11.7
Date: Wed, 28 Sep 2022 15:14:43 +0000
Message-ID: <193342.c1261064909@nixpkgs.nixlore.dev>
In-Reply-To: <193342@nixpkgs.nixlore.dev>
References: <193342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193342#issuecomment-1261064909
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-193342-to-release-22.05 origin/release-22.05
cd .worktree/backport-193342-to-release-22.05
git checkout -b backport-193342-to-release-22.05
ancref=$(git merge-base 166962b72e8e47f90d083d9a0cd6cea3f78d243b 11ec6f92e77cfcd86981affe371255c8d2bb6a67)
git cherry-pick -x $ancref..11ec6f92e77cfcd86981affe371255c8d2bb6a67
```
