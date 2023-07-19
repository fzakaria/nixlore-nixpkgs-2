From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] retroarch: auto-detect joypads
Date: Wed, 19 Jul 2023 14:13:06 +0000
Message-ID: <244339.c1642167459@nixpkgs.nixlore.dev>
In-Reply-To: <244339@nixpkgs.nixlore.dev>
References: <244339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244339#issuecomment-1642167459
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-244339-to-release-23.05 origin/release-23.05
cd .worktree/backport-244339-to-release-23.05
git checkout -b backport-244339-to-release-23.05
ancref=$(git merge-base ef0a82c55bba6733e6a843ca7342c04518ad1bf2 9d793505b9e2b5d58f50e60ebfa74d7bd0665cc4)
git cherry-pick -x $ancref..9d793505b9e2b5d58f50e60ebfa74d7bd0665cc4
```
