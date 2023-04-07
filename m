From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weston: 11.0.0 -> 11.0.1
Date: Fri, 07 Apr 2023 08:25:56 +0000
Message-ID: <224684.c1500065908@nixpkgs.nixlore.dev>
In-Reply-To: <224684@nixpkgs.nixlore.dev>
References: <224684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224684#issuecomment-1500065908
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-224684-to-release-22.11 origin/release-22.11
cd .worktree/backport-224684-to-release-22.11
git checkout -b backport-224684-to-release-22.11
ancref=$(git merge-base 0e4477c9137032b7c195dbc280bed02b8e5ec54a bcf48fab52fa545acc9709c9c4c5a3160926d942)
git cherry-pick -x $ancref..bcf48fab52fa545acc9709c9c4c5a3160926d942
```
