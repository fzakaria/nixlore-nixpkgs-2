From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mill: 0.9.11 -> 0.9.12
Date: Wed, 12 Jan 2022 00:05:34 +0000
Message-ID: <154634.c1010488728@nixpkgs.nixlore.dev>
In-Reply-To: <154634@nixpkgs.nixlore.dev>
References: <154634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154634#issuecomment-1010488728
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-154634-to-release-21.11 origin/release-21.11
cd .worktree/backport-154634-to-release-21.11
git checkout -b backport-154634-to-release-21.11
ancref=$(git merge-base 4c396be12c8ccf74cb434816821041603ab82897 6584e27eeda113523e70b5bf92c3fb662cd7ab11)
git cherry-pick -x $ancref..6584e27eeda113523e70b5bf92c3fb662cd7ab11
```
