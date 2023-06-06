From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 76.0 -> 77.0
Date: Tue, 06 Jun 2023 08:15:42 +0000
Message-ID: <236066.c1578154311@nixpkgs.nixlore.dev>
In-Reply-To: <236066@nixpkgs.nixlore.dev>
References: <236066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236066#issuecomment-1578154311
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-236066-to-release-23.05 origin/release-23.05
cd .worktree/backport-236066-to-release-23.05
git checkout -b backport-236066-to-release-23.05
ancref=$(git merge-base 4627ee741d12abbe3c401677d330f2e89cfa5d4a 8d630481b36500d65d6b5b8bb5e419e0314bb00b)
git cherry-pick -x $ancref..8d630481b36500d65d6b5b8bb5e419e0314bb00b
```
