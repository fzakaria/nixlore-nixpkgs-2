From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmodbus: 3.1.9 -> 3.1.10
Date: Sat, 10 Dec 2022 15:08:30 +0000
Message-ID: <205468.c1345283916@nixpkgs.nixlore.dev>
In-Reply-To: <205468@nixpkgs.nixlore.dev>
References: <205468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205468#issuecomment-1345283916
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-205468-to-release-22.11 origin/release-22.11
cd .worktree/backport-205468-to-release-22.11
git checkout -b backport-205468-to-release-22.11
ancref=$(git merge-base f9db53a542b9d6c282056b48eb79392c346eb97f 470c27577e905a65154f06a4f152263f9c6d7339)
git cherry-pick -x $ancref..470c27577e905a65154f06a4f152263f9c6d7339
```
