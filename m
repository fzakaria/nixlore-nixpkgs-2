From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add txredisapi to matrix-synapse dependencies
Date: Sat, 26 Jun 2021 01:42:59 +0000
Message-ID: <128048.c868924375@nixpkgs.nixlore.dev>
In-Reply-To: <128048@nixpkgs.nixlore.dev>
References: <128048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128048#issuecomment-868924375
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-20.09`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-20.09
git worktree add -d .worktree/backport-128048-to-release-20.09 origin/release-20.09
cd .worktree/backport-128048-to-release-20.09
git checkout -b backport-128048-to-release-20.09
ancref=$(git merge-base e7812f46fecf91d2107aac2dc942a98fcbdb0ebf 44a982a00657ffd7997fd69100c49186d429ce6c)
git cherry-pick -x $ancref..44a982a00657ffd7997fd69100c49186d429ce6c
```
