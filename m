From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GNUcash: 4.9 -> 4.10
Date: Wed, 01 Jun 2022 01:38:33 +0000
Message-ID: <172445.c1143016850@nixpkgs.nixlore.dev>
In-Reply-To: <172445@nixpkgs.nixlore.dev>
References: <172445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172445#issuecomment-1143016850
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-172445-to-release-21.11 origin/release-21.11
cd .worktree/backport-172445-to-release-21.11
git checkout -b backport-172445-to-release-21.11
ancref=$(git merge-base 78520c1fff36113a9a6fe340ce33f57bb2332b67 b9c570e59d18987814045e8cbe47aa1a823a92b0)
git cherry-pick -x $ancref..b9c570e59d18987814045e8cbe47aa1a823a92b0
```
