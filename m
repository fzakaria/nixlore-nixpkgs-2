From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: fix build on certain platforms
Date: Wed, 20 Jul 2022 19:08:33 +0000
Message-ID: <180478.c1190651104@nixpkgs.nixlore.dev>
In-Reply-To: <180478@nixpkgs.nixlore.dev>
References: <180478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180478#issuecomment-1190651104
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.05
git worktree add -d .worktree/backport-180478-to-staging-22.05 origin/staging-22.05
cd .worktree/backport-180478-to-staging-22.05
git checkout -b backport-180478-to-staging-22.05
ancref=$(git merge-base 43f9c191bf053306d1e354b7339df060be77160f 5bb4355ad45579deba552649a1e5854000f004bc)
git cherry-pick -x $ancref..5bb4355ad45579deba552649a1e5854000f004bc
```
