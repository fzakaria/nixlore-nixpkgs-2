From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault-bin: correct wrapping arguments
Date: Thu, 29 Jul 2021 14:01:50 +0000
Message-ID: <131883.c889170682@nixpkgs.nixlore.dev>
In-Reply-To: <131883@nixpkgs.nixlore.dev>
References: <131883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131883#issuecomment-889170682
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-131883-to-release-21.05 origin/release-21.05
cd .worktree/backport-131883-to-release-21.05
git checkout -b backport-131883-to-release-21.05
ancref=$(git merge-base 3cc3160fe6cb3b85ac9b8f77b4c5d3b68f9c2962 68c4a69a9601c91badee451a7d816b53fc689e61)
git cherry-pick -x $ancref..68c4a69a9601c91badee451a7d816b53fc689e61
```
