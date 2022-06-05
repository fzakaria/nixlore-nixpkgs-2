From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nss_esr: 3.68.3 -> 3.68.4, nss_latest: 3.78 -> 3.79
Date: Sun, 05 Jun 2022 22:54:21 +0000
Message-ID: <175648.c1146897768@nixpkgs.nixlore.dev>
In-Reply-To: <175648@nixpkgs.nixlore.dev>
References: <175648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175648#issuecomment-1146897768
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.05
git worktree add -d .worktree/backport-175648-to-staging-22.05 origin/staging-22.05
cd .worktree/backport-175648-to-staging-22.05
git checkout -b backport-175648-to-staging-22.05
ancref=$(git merge-base 62bec695652cf60a6d3de96075b7b33413d6ec99 309bfdf2e25a513dcc28f52b23efb1d114c5e45b)
git cherry-pick -x $ancref..309bfdf2e25a513dcc28f52b23efb1d114c5e45b
```
