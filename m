From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: 2.7.4 -> 2.7.5, 3.0.2 -> 3.0.3
Date: Thu, 02 Dec 2021 09:28:54 +0000
Message-ID: <147343.c984447617@nixpkgs.nixlore.dev>
In-Reply-To: <147343@nixpkgs.nixlore.dev>
References: <147343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147343#issuecomment-984447617
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-147343-to-release-21.05 origin/release-21.05
cd .worktree/backport-147343-to-release-21.05
git checkout -b backport-147343-to-release-21.05
ancref=$(git merge-base 47b35f569e84eb6dbbcf0a9fc75d8729ab8837fd 26038de2256eae025045e4646d91a73285700ed3)
git cherry-pick -x $ancref..26038de2256eae025045e4646d91a73285700ed3
```
