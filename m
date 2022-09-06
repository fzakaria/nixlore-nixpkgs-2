From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.42.88 -> 1.43.89
Date: Tue, 06 Sep 2022 20:13:36 +0000
Message-ID: <189455.c1238604603@nixpkgs.nixlore.dev>
In-Reply-To: <189455@nixpkgs.nixlore.dev>
References: <189455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189455#issuecomment-1238604603
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-189455-to-release-22.05 origin/release-22.05
cd .worktree/backport-189455-to-release-22.05
git checkout -b backport-189455-to-release-22.05
ancref=$(git merge-base 3bfaf06b12253ddaafe64a67f4ed39b547d41667 b5dbb07543e8ccd6031a7e04d908a26759917cae)
git cherry-pick -x $ancref..b5dbb07543e8ccd6031a7e04d908a26759917cae
```
