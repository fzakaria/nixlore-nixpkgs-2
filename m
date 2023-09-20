From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vintagestory: 1.18.10 -> 1.18.12
Date: Wed, 20 Sep 2023 04:11:58 +0000
Message-ID: <255985.c1726919655@nixpkgs.nixlore.dev>
In-Reply-To: <255985@nixpkgs.nixlore.dev>
References: <255985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255985#issuecomment-1726919655
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-255985-to-release-23.05 origin/release-23.05
cd .worktree/backport-255985-to-release-23.05
git checkout -b backport-255985-to-release-23.05
ancref=$(git merge-base 0ed41137b76534003507b55dfe214ae56c30e021 515c5b8b2872c2539c6436dcc128506b9e05472a)
git cherry-pick -x $ancref..515c5b8b2872c2539c6436dcc128506b9e05472a
```
