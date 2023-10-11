From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matomo: 4.14.2 -> 4.15.1, matomo-beta: 4.14.3-b6 -> 5.0.0-rc3
Date: Wed, 11 Oct 2023 15:19:32 +0000
Message-ID: <259143.c1757936794@nixpkgs.nixlore.dev>
In-Reply-To: <259143@nixpkgs.nixlore.dev>
References: <259143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259143#issuecomment-1757936794
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-259143-to-release-23.05 origin/release-23.05
cd .worktree/backport-259143-to-release-23.05
git checkout -b backport-259143-to-release-23.05
ancref=$(git merge-base a61a2f7b7dd78f1c78cc12baa6f27f88b3bf7ce1 d5fc54291fd5040e567c251f8e11ebecebc15be0)
git cherry-pick -x $ancref..d5fc54291fd5040e567c251f8e11ebecebc15be0
```
