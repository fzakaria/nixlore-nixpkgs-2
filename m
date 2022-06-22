From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: 23.0.5 -> 23.0.6, 24.0.1 -> 24.0.2
Date: Wed, 22 Jun 2022 21:23:03 +0000
Message-ID: <178404.c1163612660@nixpkgs.nixlore.dev>
In-Reply-To: <178404@nixpkgs.nixlore.dev>
References: <178404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178404#issuecomment-1163612660
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-178404-to-release-22.05 origin/release-22.05
cd .worktree/backport-178404-to-release-22.05
git checkout -b backport-178404-to-release-22.05
ancref=$(git merge-base b76e4a37da9b7c549eb01836b73ff14a8b353d44 376dfe8766d20706eda0a97d8d6228d22ed61a95)
git cherry-pick -x $ancref..376dfe8766d20706eda0a97d8d6228d22ed61a95
```
