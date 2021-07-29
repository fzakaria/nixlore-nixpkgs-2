From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: 1.38.1 -> 1.39.0
Date: Thu, 29 Jul 2021 21:06:50 +0000
Message-ID: <130808.c889458483@nixpkgs.nixlore.dev>
In-Reply-To: <130808@nixpkgs.nixlore.dev>
References: <130808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130808#issuecomment-889458483
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-130808-to-release-21.05 origin/release-21.05
cd .worktree/backport-130808-to-release-21.05
git checkout -b backport-130808-to-release-21.05
ancref=$(git merge-base dbe5054806f2a57e023eac29ff9284cd3f15c128 519eb5a7431836dfaf2d03c83f1595b368c55e2c)
git cherry-pick -x $ancref..519eb5a7431836dfaf2d03c83f1595b368c55e2c
```
