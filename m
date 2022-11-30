From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: 2022f -> 2022g
Date: Wed, 30 Nov 2022 21:37:46 +0000
Message-ID: <203679.c1332764047@nixpkgs.nixlore.dev>
In-Reply-To: <203679@nixpkgs.nixlore.dev>
References: <203679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203679#issuecomment-1332764047
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.05
git worktree add -d .worktree/backport-203679-to-staging-22.05 origin/staging-22.05
cd .worktree/backport-203679-to-staging-22.05
git checkout -b backport-203679-to-staging-22.05
ancref=$(git merge-base 01e997df07a1fc622f87264b89526c2fb30afcc7 9472190421345df29e79b45c55b9bc5abb39f7bb)
git cherry-pick -x $ancref..9472190421345df29e79b45c55b9bc5abb39f7bb
```
