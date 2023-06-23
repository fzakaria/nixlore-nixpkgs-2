From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud26: 26.0.1 -> 26.0.2
Date: Fri, 23 Jun 2023 13:30:41 +0000
Message-ID: <234461.c1604290491@nixpkgs.nixlore.dev>
In-Reply-To: <234461@nixpkgs.nixlore.dev>
References: <234461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234461#issuecomment-1604290491
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-234461-to-release-22.11 origin/release-22.11
cd .worktree/backport-234461-to-release-22.11
git checkout -b backport-234461-to-release-22.11
ancref=$(git merge-base 4877a270df71049535d2b9bef112ade6d60d15bd 2ede3cb62147cc3a6b46d143187610a8eab59dcb)
git cherry-pick -x $ancref..2ede3cb62147cc3a6b46d143187610a8eab59dcb
```
