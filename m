From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_latest: 5.12.12 -> 5.13
Date: Wed, 30 Jun 2021 15:45:02 +0000
Message-ID: <128785.c871516171@nixpkgs.nixlore.dev>
In-Reply-To: <128785@nixpkgs.nixlore.dev>
References: <128785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128785#issuecomment-871516171
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-20.09`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-20.09
git worktree add -d .worktree/backport-128785-to-release-20.09 origin/release-20.09
cd .worktree/backport-128785-to-release-20.09
git checkout -b backport-128785-to-release-20.09
ancref=$(git merge-base cc84f3906e1386fd4008e78130566c96776ba44e 0c21d0fd7035d65e48d561a64d1ad1454c640aff)
git cherry-pick -x $ancref..0c21d0fd7035d65e48d561a64d1ad1454c640aff
```
