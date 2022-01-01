From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocketchat-desktop: 3.7.2 -> 3.7.4
Date: Sat, 01 Jan 2022 07:43:09 +0000
Message-ID: <153039.c1003520603@nixpkgs.nixlore.dev>
In-Reply-To: <153039@nixpkgs.nixlore.dev>
References: <153039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153039#issuecomment-1003520603
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-153039-to-release-21.11 origin/release-21.11
cd .worktree/backport-153039-to-release-21.11
git checkout -b backport-153039-to-release-21.11
ancref=$(git merge-base b322fa1db261a205b281815efda86a857d1661d9 86690a2fcbb9f889e3a6f3a04e58984591e6ad46)
git cherry-pick -x $ancref..86690a2fcbb9f889e3a6f3a04e58984591e6ad46
```
