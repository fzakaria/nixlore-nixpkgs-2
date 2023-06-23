From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud26: 26.0.1 -> 26.0.2
Date: Fri, 23 Jun 2023 13:30:53 +0000
Message-ID: <234461.c1604290735@nixpkgs.nixlore.dev>
In-Reply-To: <234461@nixpkgs.nixlore.dev>
References: <234461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234461#issuecomment-1604290735
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-234461-to-release-23.05 origin/release-23.05
cd .worktree/backport-234461-to-release-23.05
git checkout -b backport-234461-to-release-23.05
ancref=$(git merge-base 4877a270df71049535d2b9bef112ade6d60d15bd 2ede3cb62147cc3a6b46d143187610a8eab59dcb)
git cherry-pick -x $ancref..2ede3cb62147cc3a6b46d143187610a8eab59dcb
```
