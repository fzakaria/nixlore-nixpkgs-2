From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird*: 115.0 -> 115.1.0
Date: Sat, 05 Aug 2023 18:07:22 +0000
Message-ID: <247223.c1666570832@nixpkgs.nixlore.dev>
In-Reply-To: <247223@nixpkgs.nixlore.dev>
References: <247223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247223#issuecomment-1666570832
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-247223-to-release-23.05 origin/release-23.05
cd .worktree/backport-247223-to-release-23.05
git checkout -b backport-247223-to-release-23.05
ancref=$(git merge-base cd0dae675de9ab2c1118852118fa4580f3afe331 44fbeaed37e6e1e7994fe94b430f6ea92b437110)
git cherry-pick -x $ancref..44fbeaed37e6e1e7994fe94b430f6ea92b437110
```
