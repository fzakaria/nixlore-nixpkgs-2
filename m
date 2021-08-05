From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libXfont2: 2.0.4 -> 2.0.5
Date: Thu, 05 Aug 2021 15:05:06 +0000
Message-ID: <132491.c893533169@nixpkgs.nixlore.dev>
In-Reply-To: <132491@nixpkgs.nixlore.dev>
References: <132491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132491#issuecomment-893533169
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.05
git worktree add -d .worktree/backport-132491-to-staging-21.05 origin/staging-21.05
cd .worktree/backport-132491-to-staging-21.05
git checkout -b backport-132491-to-staging-21.05
ancref=$(git merge-base 73b7c0627fe475de45d51a9fa92e3695d0314a9c fccbcf5568aca6847c409df6f21ba0f003f956c2)
git cherry-pick -x $ancref..fccbcf5568aca6847c409df6f21ba0f003f956c2
```
