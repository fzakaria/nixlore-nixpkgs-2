From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: 0.32.1 -> 0.32.2; clarify license
Date: Sat, 31 Jul 2021 19:29:01 +0000
Message-ID: <132201.c890394492@nixpkgs.nixlore.dev>
In-Reply-To: <132201@nixpkgs.nixlore.dev>
References: <132201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132201#issuecomment-890394492
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-132201-to-release-21.05 origin/release-21.05
cd .worktree/backport-132201-to-release-21.05
git checkout -b backport-132201-to-release-21.05
ancref=$(git merge-base d55bba14daa28dc4df9014a1f2774cab998b82a4 15eec2111fc06cca2b0abd7b3de1b6922fabf21e)
git cherry-pick -x $ancref..15eec2111fc06cca2b0abd7b3de1b6922fabf21e
```
