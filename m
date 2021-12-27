From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.0-17 -> 7.1.0-19
Date: Mon, 27 Dec 2021 01:15:28 +0000
Message-ID: <152298.c1001276118@nixpkgs.nixlore.dev>
In-Reply-To: <152298@nixpkgs.nixlore.dev>
References: <152298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152298#issuecomment-1001276118
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.05
git worktree add -d .worktree/backport-152298-to-staging-21.05 origin/staging-21.05
cd .worktree/backport-152298-to-staging-21.05
git checkout -b backport-152298-to-staging-21.05
ancref=$(git merge-base 8ec05144147f56505013fa6324911055d382e731 33031122521a59baf7b2dee117b180b9adba30e7)
git cherry-pick -x $ancref..33031122521a59baf7b2dee117b180b9adba30e7
```
