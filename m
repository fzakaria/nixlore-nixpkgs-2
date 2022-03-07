From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] AWS C/C++ library bumps
Date: Mon, 07 Mar 2022 16:43:23 +0000
Message-ID: <160281.c1060894795@nixpkgs.nixlore.dev>
In-Reply-To: <160281@nixpkgs.nixlore.dev>
References: <160281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160281#issuecomment-1060894795
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-160281-to-release-21.11 origin/release-21.11
cd .worktree/backport-160281-to-release-21.11
git checkout -b backport-160281-to-release-21.11
ancref=$(git merge-base 6d5e3764dd3802fe55d8753e27daeb14a76ce0e0 e3aaf2da828f418bae0c70571209580e7f017b9d)
git cherry-pick -x $ancref..e3aaf2da828f418bae0c70571209580e7f017b9d
```
