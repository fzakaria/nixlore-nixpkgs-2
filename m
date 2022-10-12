From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 106.0.5249.103 -> 106.0.5249.119
Date: Wed, 12 Oct 2022 19:36:48 +0000
Message-ID: <195696.c1276649071@nixpkgs.nixlore.dev>
In-Reply-To: <195696@nixpkgs.nixlore.dev>
References: <195696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195696#issuecomment-1276649071
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-195696-to-release-22.05 origin/release-22.05
cd .worktree/backport-195696-to-release-22.05
git checkout -b backport-195696-to-release-22.05
ancref=$(git merge-base bb38470b969039859fdcfc084485b58fdb7898ad c8d4492a8d5e97e155f419cda0fcdc5e18f0e079)
git cherry-pick -x $ancref..c8d4492a8d5e97e155f419cda0fcdc5e18f0e079
```
