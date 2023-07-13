From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-bin: 0.15.1 -> 0.16.0
Date: Thu, 13 Jul 2023 21:44:42 +0000
Message-ID: <236220.c1634960536@nixpkgs.nixlore.dev>
In-Reply-To: <236220@nixpkgs.nixlore.dev>
References: <236220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236220#issuecomment-1634960536
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-236220-to-release-23.05 origin/release-23.05
cd .worktree/backport-236220-to-release-23.05
git checkout -b backport-236220-to-release-23.05
ancref=$(git merge-base 60fa9abd14ed44c3a7d0cca0b9ec57ba237eb24e 5f2dc48ebab740dbd0b39dee8d4a1b8e3a743c0e)
git cherry-pick -x $ancref..5f2dc48ebab740dbd0b39dee8d4a1b8e3a743c0e
```
