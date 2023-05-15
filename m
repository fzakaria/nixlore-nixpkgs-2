From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schildichat: 1.11.22-sc.1 -> 1.11.30-sc.2
Date: Mon, 15 May 2023 14:23:28 +0000
Message-ID: <231938.c1547973344@nixpkgs.nixlore.dev>
In-Reply-To: <231938@nixpkgs.nixlore.dev>
References: <231938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231938#issuecomment-1547973344
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-231938-to-release-22.11 origin/release-22.11
cd .worktree/backport-231938-to-release-22.11
git checkout -b backport-231938-to-release-22.11
ancref=$(git merge-base e68bb9dc1eb47aa0b09e06f20b60bda8864d2d09 5292fb419e590ebb6e52b3ba88c2953ce01f1e88)
git cherry-pick -x $ancref..5292fb419e590ebb6e52b3ba88c2953ce01f1e88
```
