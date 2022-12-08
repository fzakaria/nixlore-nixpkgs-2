From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39: 3.9.15 -> 3.9.16; python310: 3.10.8 -> 3.10.9
Date: Thu, 08 Dec 2022 00:04:59 +0000
Message-ID: <204902.c1341778384@nixpkgs.nixlore.dev>
In-Reply-To: <204902@nixpkgs.nixlore.dev>
References: <204902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204902#issuecomment-1341778384
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.11
git worktree add -d .worktree/backport-204902-to-staging-22.11 origin/staging-22.11
cd .worktree/backport-204902-to-staging-22.11
git checkout -b backport-204902-to-staging-22.11
ancref=$(git merge-base 8db4e2d64af5a6b448e7795e1606cd16a9689d4d e824b21ba79789daf8cb8bc3e84f42b1f62078fb)
git cherry-pick -x $ancref..e824b21ba79789daf8cb8bc3e84f42b1f62078fb
```
