From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] pipewire: 0.3.65 -> 0.3.66
Date: Wed, 22 Feb 2023 21:08:53 +0000
Message-ID: <216763.c1440799161@nixpkgs.nixlore.dev>
In-Reply-To: <216763@nixpkgs.nixlore.dev>
References: <216763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216763#issuecomment-1440799161
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.11
git worktree add -d .worktree/backport-216763-to-staging-22.11 origin/staging-22.11
cd .worktree/backport-216763-to-staging-22.11
git checkout -b backport-216763-to-staging-22.11
ancref=$(git merge-base 425f395af1901bc26a22a42ab04d87da4fa291d4 218b28191ae3de4da69a3d932cbd847d0810616c)
git cherry-pick -x $ancref..218b28191ae3de4da69a3d932cbd847d0810616c
```
