From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: 115.0.1901.188 -> 116.0.1938.76
Date: Sat, 16 Sep 2023 10:35:31 +0000
Message-ID: <253943.c1722200044@nixpkgs.nixlore.dev>
In-Reply-To: <253943@nixpkgs.nixlore.dev>
References: <253943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253943#issuecomment-1722200044
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-253943-to-release-23.05 origin/release-23.05
cd .worktree/backport-253943-to-release-23.05
git checkout -b backport-253943-to-release-23.05
ancref=$(git merge-base b89a0c676a402ad91bdfedc71b1ce924e07f5226 e7807d695dd67aa9d1dad0ad3d6f809a1fb9da06)
git cherry-pick -x $ancref..e7807d695dd67aa9d1dad0ad3d6f809a1fb9da06
```
