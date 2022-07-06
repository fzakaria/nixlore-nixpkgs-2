From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl_3: 3.0.4 -> 3.0.5; openssl_1_1: 1.1.1p -> 1.1.1q
Date: Wed, 06 Jul 2022 15:11:25 +0000
Message-ID: <180281.c1176344450@nixpkgs.nixlore.dev>
In-Reply-To: <180281@nixpkgs.nixlore.dev>
References: <180281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180281#issuecomment-1176344450
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.05
git worktree add -d .worktree/backport-180281-to-staging-22.05 origin/staging-22.05
cd .worktree/backport-180281-to-staging-22.05
git checkout -b backport-180281-to-staging-22.05
ancref=$(git merge-base 4a077da28ea45ebe0d06caa21c40c73846421fea 82da6eb46dbbedb12dc740ff54d5c73749df4780)
git cherry-pick -x $ancref..82da6eb46dbbedb12dc740ff54d5c73749df4780
```
