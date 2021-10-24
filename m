From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: changes for #140281
Date: Sun, 24 Oct 2021 12:44:00 +0000
Message-ID: <141100.c950319035@nixpkgs.nixlore.dev>
In-Reply-To: <141100@nixpkgs.nixlore.dev>
References: <141100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141100#issuecomment-950319035
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-141100-to-release-21.05 origin/release-21.05
cd .worktree/backport-141100-to-release-21.05
git checkout -b backport-141100-to-release-21.05
ancref=$(git merge-base 557a94ae411a76af4e71d1e8707c82717c4068d9 bb5aa0109b6db98a2e0a7ba88f5e0287e2374384)
git cherry-pick -x $ancref..bb5aa0109b6db98a2e0a7ba88f5e0287e2374384
```
