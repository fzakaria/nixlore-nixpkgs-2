From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Linux kernels 2022-03-28
Date: Mon, 28 Mar 2022 12:47:31 +0000
Message-ID: <166051.c1080607146@nixpkgs.nixlore.dev>
In-Reply-To: <166051@nixpkgs.nixlore.dev>
References: <166051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166051#issuecomment-1080607146
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-166051-to-release-21.11 origin/release-21.11
cd .worktree/backport-166051-to-release-21.11
git checkout -b backport-166051-to-release-21.11
ancref=$(git merge-base 7d1a55bdfb7feca0fdfe9ea7105b5c340f455999 566270be89071fcc732d20b5d907794b1f13b2e5)
git cherry-pick -x $ancref..566270be89071fcc732d20b5d907794b1f13b2e5
```
