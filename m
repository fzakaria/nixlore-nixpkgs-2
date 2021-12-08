From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poppler: 21.05.0 -> 21.06.01
Date: Wed, 08 Dec 2021 09:24:40 +0000
Message-ID: <127832.c988639837@nixpkgs.nixlore.dev>
In-Reply-To: <127832@nixpkgs.nixlore.dev>
References: <127832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127832#issuecomment-988639837
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.05
git worktree add -d .worktree/backport-127832-to-staging-21.05 origin/staging-21.05
cd .worktree/backport-127832-to-staging-21.05
git checkout -b backport-127832-to-staging-21.05
ancref=$(git merge-base 35aa6b0fd8b551bc4f1d5e5ae25f3087fcea51af 004970b1524ab59f791137e0954b43c2b65615bb)
git cherry-pick -x $ancref..004970b1524ab59f791137e0954b43c2b65615bb
```
