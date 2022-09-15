From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: add patch for CVE-2022-2953
Date: Thu, 15 Sep 2022 11:09:27 +0000
Message-ID: <189036.c1247951583@nixpkgs.nixlore.dev>
In-Reply-To: <189036@nixpkgs.nixlore.dev>
References: <189036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189036#issuecomment-1247951583
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.05
git worktree add -d .worktree/backport-189036-to-staging-22.05 origin/staging-22.05
cd .worktree/backport-189036-to-staging-22.05
git checkout -b backport-189036-to-staging-22.05
ancref=$(git merge-base f8b2e38796aa819ae9bd334e094f878e349f13d6 39bcbc32f10b122aed3f402455af9d9b7e1e3290)
git cherry-pick -x $ancref..39bcbc32f10b122aed3f402455af9d9b7e1e3290
```
