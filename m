From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: fix suspend script paths since 470.57.02
Date: Tue, 10 Aug 2021 14:59:24 +0000
Message-ID: <131838.c896102544@nixpkgs.nixlore.dev>
In-Reply-To: <131838@nixpkgs.nixlore.dev>
References: <131838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131838#issuecomment-896102544
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-131838-to-release-21.05 origin/release-21.05
cd .worktree/backport-131838-to-release-21.05
git checkout -b backport-131838-to-release-21.05
ancref=$(git merge-base 1d541dc5da0f71b8661e160d2f088280cf76dfc4 0d145696cdd8e16e8bd8781360e8cd05c4edc474)
git cherry-pick -x $ancref..0d145696cdd8e16e8bd8781360e8cd05c4edc474
```
