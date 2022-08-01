From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] panoply: 5.1.0 -> 5.1.1
Date: Mon, 01 Aug 2022 07:03:50 +0000
Message-ID: <184425.c1200796270@nixpkgs.nixlore.dev>
In-Reply-To: <184425@nixpkgs.nixlore.dev>
References: <184425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184425#issuecomment-1200796270
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-184425-to-release-22.05 origin/release-22.05
cd .worktree/backport-184425-to-release-22.05
git checkout -b backport-184425-to-release-22.05
ancref=$(git merge-base f046da48c92d0ecf251e0a353dafff3450767b0f b3e28cffdf2f44106f63ff6a672343b046404888)
git cherry-pick -x $ancref..b3e28cffdf2f44106f63ff6a672343b046404888
```
