From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox: 91.0.2 -> 92.0
Date: Thu, 09 Sep 2021 12:41:29 +0000
Message-ID: <137047.c916055652@nixpkgs.nixlore.dev>
In-Reply-To: <137047@nixpkgs.nixlore.dev>
References: <137047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137047#issuecomment-916055652
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-137047-to-release-21.05 origin/release-21.05
cd .worktree/backport-137047-to-release-21.05
git checkout -b backport-137047-to-release-21.05
ancref=$(git merge-base 5881fc5a6e2e6802ce8611e2c1bdb976e0935537 a68f1b1fad47ac5c8ec3049fe784496fb10b5af2)
git cherry-pick -x $ancref..a68f1b1fad47ac5c8ec3049fe784496fb10b5af2
```
