From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlykey-cli: 1.2.2 -> 1.2.5
Date: Thu, 19 Aug 2021 19:31:31 +0000
Message-ID: <134755.c902183760@nixpkgs.nixlore.dev>
In-Reply-To: <134755@nixpkgs.nixlore.dev>
References: <134755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134755#issuecomment-902183760
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-134755-to-release-21.05 origin/release-21.05
cd .worktree/backport-134755-to-release-21.05
git checkout -b backport-134755-to-release-21.05
ancref=$(git merge-base 6fae01f8ede7a7bdd0b47058e2651815e6cad500 98f344f0da6fd9fab5dda98bb0269af8f2b61f7f)
git cherry-pick -x $ancref..98f344f0da6fd9fab5dda98bb0269af8f2b61f7f
```
