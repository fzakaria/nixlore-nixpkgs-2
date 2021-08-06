From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane-backends: add gawk to buildInputs
Date: Fri, 06 Aug 2021 20:17:28 +0000
Message-ID: <131147.c894497261@nixpkgs.nixlore.dev>
In-Reply-To: <131147@nixpkgs.nixlore.dev>
References: <131147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131147#issuecomment-894497261
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-131147-to-release-21.05 origin/release-21.05
cd .worktree/backport-131147-to-release-21.05
git checkout -b backport-131147-to-release-21.05
ancref=$(git merge-base 5e5e7444496a3cf47e8aa5844ef10bee9a0a627d 813f2f11e10f9cba5184ba4c82ef3eb4cb896c38)
git cherry-pick -x $ancref..813f2f11e10f9cba5184ba4c82ef3eb4cb896c38
```
