From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 5.6.20278.0524 -> 5.6.22045.0607
Date: Thu, 10 Jun 2021 17:48:41 +0000
Message-ID: <126352.c858835940@nixpkgs.nixlore.dev>
In-Reply-To: <126352@nixpkgs.nixlore.dev>
References: <126352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126352#issuecomment-858835940
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-20.09`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-20.09
git worktree add -d .worktree/backport-126352-to-release-20.09 origin/release-20.09
cd .worktree/backport-126352-to-release-20.09
git checkout -b backport-126352-to-release-20.09
ancref=$(git merge-base 3fcf9a6af852942cfb3319f7efc5cd11a9bae794 7c2e0cc2f790fcc064f9c2b70340987851058b7f)
git cherry-pick -x $ancref..7c2e0cc2f790fcc064f9c2b70340987851058b7f
```
