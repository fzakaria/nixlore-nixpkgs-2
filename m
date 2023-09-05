From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Auto format and resize with systemd
Date: Tue, 05 Sep 2023 12:26:52 +0000
Message-ID: <234877.c1706525921@nixpkgs.nixlore.dev>
In-Reply-To: <234877@nixpkgs.nixlore.dev>
References: <234877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234877#issuecomment-1706525921
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-234877-to-release-23.05 origin/release-23.05
cd .worktree/backport-234877-to-release-23.05
git checkout -b backport-234877-to-release-23.05
ancref=$(git merge-base 5244934912c3fb466f91f9894e01ff3c529a31e4 b497502357c0f944c839e645097f44a7c3279971)
git cherry-pick -x $ancref..b497502357c0f944c839e645097f44a7c3279971
```
