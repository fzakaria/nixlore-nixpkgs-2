From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ethereum: 1.10.7 -> 1.10.8
Date: Thu, 26 Aug 2021 17:51:01 +0000
Message-ID: <135629.c906617205@nixpkgs.nixlore.dev>
In-Reply-To: <135629@nixpkgs.nixlore.dev>
References: <135629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135629#issuecomment-906617205
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-135629-to-release-21.05 origin/release-21.05
cd .worktree/backport-135629-to-release-21.05
git checkout -b backport-135629-to-release-21.05
ancref=$(git merge-base fa41cccba6ad3843a7ad59d6e81185c25f4431dd 4a9c5a6754913bca1d6912d4a7057a23295882e8)
git cherry-pick -x $ancref..4a9c5a6754913bca1d6912d4a7057a23295882e8
```
