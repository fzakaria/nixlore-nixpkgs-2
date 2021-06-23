From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Kernels 2021-06-18
Date: Wed, 23 Jun 2021 20:16:11 +0000
Message-ID: <127428.c867128443@nixpkgs.nixlore.dev>
In-Reply-To: <127428@nixpkgs.nixlore.dev>
References: <127428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127428#issuecomment-867128443
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-127428-to-release-21.05 origin/release-21.05
cd .worktree/backport-127428-to-release-21.05
git checkout -b backport-127428-to-release-21.05
ancref=$(git merge-base 38d369643e49043923a6d0e66e60b7fe54291d69 24a08441d52480cf3332a100e24fdf9b83a8351a)
git cherry-pick -x $ancref..24a08441d52480cf3332a100e24fdf9b83a8351a
```
