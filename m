From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 21.08.7.1 -> 21.08.8.2
Date: Sun, 08 May 2022 22:24:13 +0000
Message-ID: <172071.c1120497329@nixpkgs.nixlore.dev>
In-Reply-To: <172071@nixpkgs.nixlore.dev>
References: <172071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172071#issuecomment-1120497329
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-172071-to-release-21.11 origin/release-21.11
cd .worktree/backport-172071-to-release-21.11
git checkout -b backport-172071-to-release-21.11
ancref=$(git merge-base 1d82f62aefd35988d9210942bbfeff1f677970d1 5c52081c13eed291246b12c6ea5660296a7d4193)
git cherry-pick -x $ancref..5c52081c13eed291246b12c6ea5660296a7d4193
```
