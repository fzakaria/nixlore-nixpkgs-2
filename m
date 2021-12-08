From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Kernels 2021-12-01
Date: Wed, 08 Dec 2021 00:21:19 +0000
Message-ID: <147446.c988369667@nixpkgs.nixlore.dev>
In-Reply-To: <147446@nixpkgs.nixlore.dev>
References: <147446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147446#issuecomment-988369667
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-147446-to-release-21.05 origin/release-21.05
cd .worktree/backport-147446-to-release-21.05
git checkout -b backport-147446-to-release-21.05
ancref=$(git merge-base 58371472fe78c979964df42542e9db0e74c5c2bd dae043cacae9dd43e74cb76a9709a250b584c074)
git cherry-pick -x $ancref..dae043cacae9dd43e74cb76a9709a250b584c074
```
