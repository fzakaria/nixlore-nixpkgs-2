From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runitor: 0.10.0 -> 0.10.1
Date: Fri, 24 Jun 2022 21:12:57 +0000
Message-ID: <176647.c1165944814@nixpkgs.nixlore.dev>
In-Reply-To: <176647@nixpkgs.nixlore.dev>
References: <176647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176647#issuecomment-1165944814
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-176647-to-release-22.05 origin/release-22.05
cd .worktree/backport-176647-to-release-22.05
git checkout -b backport-176647-to-release-22.05
ancref=$(git merge-base 0396c6355900dc1645013d1576c6cff1737c85ae 1f9c7f33930a657c0c7b0500a097f8c38d474832)
git cherry-pick -x $ancref..1f9c7f33930a657c0c7b0500a097f8c38d474832
```
