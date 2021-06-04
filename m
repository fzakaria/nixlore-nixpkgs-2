From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkit: Fix authentication bypass vulnerability
Date: Fri, 04 Jun 2021 13:07:53 +0000
Message-ID: <125554.c854711242@nixpkgs.nixlore.dev>
In-Reply-To: <125554@nixpkgs.nixlore.dev>
References: <125554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125554#issuecomment-854711242
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-125554-to-release-21.05 origin/release-21.05
cd .worktree/backport-125554-to-release-21.05
git checkout -b backport-125554-to-release-21.05
ancref=$(git merge-base bd1630ed0a688bd02129d3a9e687f5ac89dc9d49 26ac1d5db953292d78f0585dd8baccd9a36a44a4)
git cherry-pick -x $ancref..26ac1d5db953292d78f0585dd8baccd9a36a44a4
```
