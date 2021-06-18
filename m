From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox, firefox-bin: 89.0 -> 89.0.1 [Moderate security fix]
Date: Fri, 18 Jun 2021 17:40:10 +0000
Message-ID: <127067.c864186346@nixpkgs.nixlore.dev>
In-Reply-To: <127067@nixpkgs.nixlore.dev>
References: <127067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127067#issuecomment-864186346
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-20.09`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-20.09
git worktree add -d .worktree/backport-127067-to-release-20.09 origin/release-20.09
cd .worktree/backport-127067-to-release-20.09
git checkout -b backport-127067-to-release-20.09
ancref=$(git merge-base c6f6869e20b7f0fc9a30b587e20dac845ad7f518 eaef28d6c42f01f459ef16c52d017ca8665fe70b)
git cherry-pick -x $ancref..eaef28d6c42f01f459ef16c52d017ca8665fe70b
```
