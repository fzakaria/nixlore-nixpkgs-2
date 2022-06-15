From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydrus: 487 -> 488d
Date: Wed, 15 Jun 2022 12:57:55 +0000
Message-ID: <177634.c1156439576@nixpkgs.nixlore.dev>
In-Reply-To: <177634@nixpkgs.nixlore.dev>
References: <177634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177634#issuecomment-1156439576
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-177634-to-release-22.05 origin/release-22.05
cd .worktree/backport-177634-to-release-22.05
git checkout -b backport-177634-to-release-22.05
ancref=$(git merge-base 1712ecaa5118815292f57d6669c3c81d84d842b3 4ac196b95eca02659341f6553a64d3d5e5d237b8)
git cherry-pick -x $ancref..4ac196b95eca02659341f6553a64d3d5e5d237b8
```
