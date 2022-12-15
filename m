From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyrdfa3: patch CVE-2022-4396
Date: Thu, 15 Dec 2022 06:28:28 +0000
Message-ID: <206160.c1352615373@nixpkgs.nixlore.dev>
In-Reply-To: <206160@nixpkgs.nixlore.dev>
References: <206160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206160#issuecomment-1352615373
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-206160-to-release-22.05 origin/release-22.05
cd .worktree/backport-206160-to-release-22.05
git checkout -b backport-206160-to-release-22.05
ancref=$(git merge-base 6add32f3715113f237ad992e40fea5e1d1ef6fc4 f0f06846e95b7bb6f140a4d4eb999967cc08105e)
git cherry-pick -x $ancref..f0f06846e95b7bb6f140a4d4eb999967cc08105e
```
