From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poke: fix aarch64-darwin build
Date: Wed, 03 Aug 2022 17:21:06 +0000
Message-ID: <185018.c1204255918@nixpkgs.nixlore.dev>
In-Reply-To: <185018@nixpkgs.nixlore.dev>
References: <185018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185018#issuecomment-1204255918
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-185018-to-release-22.05 origin/release-22.05
cd .worktree/backport-185018-to-release-22.05
git checkout -b backport-185018-to-release-22.05
ancref=$(git merge-base 5adb10c1665db6054d243e817ed3506173a3a861 952c5269b39c31b47a5470c5db9b7fe6a1089675)
git cherry-pick -x $ancref..952c5269b39c31b47a5470c5db9b7fe6a1089675
```
