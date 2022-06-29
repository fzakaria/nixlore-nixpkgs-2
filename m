From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cachix-agent: properly handle not restarting the service
Date: Wed, 29 Jun 2022 22:41:59 +0000
Message-ID: <179634.c1170565170@nixpkgs.nixlore.dev>
In-Reply-To: <179634@nixpkgs.nixlore.dev>
References: <179634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179634#issuecomment-1170565170
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-179634-to-release-21.11 origin/release-21.11
cd .worktree/backport-179634-to-release-21.11
git checkout -b backport-179634-to-release-21.11
ancref=$(git merge-base 5414474dce337af9dec0388e8a0768474a6ac5a3 c7b135ac8ebf53e4e2c94cc9340f6199801d42e4)
git cherry-pick -x $ancref..c7b135ac8ebf53e4e2c94cc9340f6199801d42e4
```
