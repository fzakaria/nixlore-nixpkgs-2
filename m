From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Kernels 2021-10-09
Date: Tue, 12 Oct 2021 11:41:04 +0000
Message-ID: <141112.c940929565@nixpkgs.nixlore.dev>
In-Reply-To: <141112@nixpkgs.nixlore.dev>
References: <141112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141112#issuecomment-940929565
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-141112-to-release-21.05 origin/release-21.05
cd .worktree/backport-141112-to-release-21.05
git checkout -b backport-141112-to-release-21.05
ancref=$(git merge-base 73afb8e8a1d4778e664d1280463448745aca0668 a25ce42ba0f0bdcff857c2b1c78b56b650043c2f)
git cherry-pick -x $ancref..a25ce42ba0f0bdcff857c2b1c78b56b650043c2f
```
