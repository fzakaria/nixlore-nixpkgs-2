From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] delta: 0.10.1 -> 0.10.2
Date: Sun, 28 Nov 2021 00:45:42 +0000
Message-ID: <147628.c980814378@nixpkgs.nixlore.dev>
In-Reply-To: <147628@nixpkgs.nixlore.dev>
References: <147628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147628#issuecomment-980814378
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-147628-to-release-21.11 origin/release-21.11
cd .worktree/backport-147628-to-release-21.11
git checkout -b backport-147628-to-release-21.11
ancref=$(git merge-base 16eb003524804f7c6d6f522a238e8ab2557eedf9 909df3fa25f094fbf81b4780e018e7bf86f201e0)
git cherry-pick -x $ancref..909df3fa25f094fbf81b4780e018e7bf86f201e0
```
