From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gjs: 1.72.1 -> 1.72.2
Date: Mon, 15 Aug 2022 13:55:32 +0000
Message-ID: <186522.c1215042164@nixpkgs.nixlore.dev>
In-Reply-To: <186522@nixpkgs.nixlore.dev>
References: <186522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186522#issuecomment-1215042164
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.05
git worktree add -d .worktree/backport-186522-to-staging-22.05 origin/staging-22.05
cd .worktree/backport-186522-to-staging-22.05
git checkout -b backport-186522-to-staging-22.05
ancref=$(git merge-base 69f3e761d69f25d097f24e4a573a0b8aaf85c58c a1987d189bf91d1b192e76b9c7465adc1d484475)
git cherry-pick -x $ancref..a1987d189bf91d1b192e76b9c7465adc1d484475
```
