From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbox: 3.5.3 -> 3.5.4
Date: Sat, 01 Jul 2023 21:00:36 +0000
Message-ID: <240664.c1616112804@nixpkgs.nixlore.dev>
In-Reply-To: <240664@nixpkgs.nixlore.dev>
References: <240664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240664#issuecomment-1616112804
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-240664-to-release-23.05 origin/release-23.05
cd .worktree/backport-240664-to-release-23.05
git checkout -b backport-240664-to-release-23.05
ancref=$(git merge-base c9e5e69390bbda63b3af40a42d3c3dd8f4d42f36 10cf856dc1dcbb9b7f38042dd8d0fcf9175a136b)
git cherry-pick -x $ancref..10cf856dc1dcbb9b7f38042dd8d0fcf9175a136b
```
