From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isl: isl.gforge.inria.fr has been taken offline
Date: Sun, 14 Nov 2021 06:14:44 +0000
Message-ID: <145800.c968214225@nixpkgs.nixlore.dev>
In-Reply-To: <145800@nixpkgs.nixlore.dev>
References: <145800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145800#issuecomment-968214225
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-145800-to-release-21.05 origin/release-21.05
cd .worktree/backport-145800-to-release-21.05
git checkout -b backport-145800-to-release-21.05
ancref=$(git merge-base 781e656eddfff137868498f009380b0eb287c3f8 53a60ad361e020275b3f50c68a7f17411e5f8fd2)
git cherry-pick -x $ancref..53a60ad361e020275b3f50c68a7f17411e5f8fd2
```
