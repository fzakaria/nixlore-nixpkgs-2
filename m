From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] panolpy: 5.0.6 -> 5.1.0
Date: Mon, 04 Jul 2022 12:17:27 +0000
Message-ID: <180112.c1173752165@nixpkgs.nixlore.dev>
In-Reply-To: <180112@nixpkgs.nixlore.dev>
References: <180112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180112#issuecomment-1173752165
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-180112-to-release-22.05 origin/release-22.05
cd .worktree/backport-180112-to-release-22.05
git checkout -b backport-180112-to-release-22.05
ancref=$(git merge-base a15c5b061fa59b4c5f3a6d9f0c98056e5d2b7d5f df3148fa1bacdb87d5633f294fc2a071cc520fe2)
git cherry-pick -x $ancref..df3148fa1bacdb87d5633f294fc2a071cc520fe2
```
