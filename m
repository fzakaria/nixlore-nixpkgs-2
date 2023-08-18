From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird: 115.1.0 -> 115.1.1
Date: Fri, 18 Aug 2023 04:52:31 +0000
Message-ID: <249736.c1683350829@nixpkgs.nixlore.dev>
In-Reply-To: <249736@nixpkgs.nixlore.dev>
References: <249736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249736#issuecomment-1683350829
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-249736-to-release-23.05 origin/release-23.05
cd .worktree/backport-249736-to-release-23.05
git checkout -b backport-249736-to-release-23.05
ancref=$(git merge-base 1e95ab3b7161b86cd6a011b815db7b346d31c232 067cf755987629a10ff823b0f0b5de5ea8bfd46c)
git cherry-pick -x $ancref..067cf755987629a10ff823b0f0b5de5ea8bfd46c
```
