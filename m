From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron: use wrapper instead of symlink for bin on darwin
Date: Wed, 10 Aug 2022 09:12:47 +0000
Message-ID: <185848.c1210389953@nixpkgs.nixlore.dev>
In-Reply-To: <185848@nixpkgs.nixlore.dev>
References: <185848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185848#issuecomment-1210389953
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-185848-to-release-22.05 origin/release-22.05
cd .worktree/backport-185848-to-release-22.05
git checkout -b backport-185848-to-release-22.05
ancref=$(git merge-base cdd62cecb434702b9614957e24be54c63c7ad0f3 263b0365db9d78025bbd387c485ab42bfeb2e800)
git cherry-pick -x $ancref..263b0365db9d78025bbd387c485ab42bfeb2e800
```
