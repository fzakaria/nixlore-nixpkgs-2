From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elisp-packages: updated at 2022-02-24
Date: Thu, 24 Feb 2022 23:44:35 +0000
Message-ID: <161730.c1050368983@nixpkgs.nixlore.dev>
In-Reply-To: <161730@nixpkgs.nixlore.dev>
References: <161730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161730#issuecomment-1050368983
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-161730-to-release-21.11 origin/release-21.11
cd .worktree/backport-161730-to-release-21.11
git checkout -b backport-161730-to-release-21.11
ancref=$(git merge-base 7c94333af3d5876abd908af42f21bcacd561692f 0e474ca3ea15f886dcacf62e548b5c4569eb0f16)
git cherry-pick -x $ancref..0e474ca3ea15f886dcacf62e548b5c4569eb0f16
```
