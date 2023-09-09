From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-esr-102-unwrapped: remove
Date: Sat, 09 Sep 2023 17:26:12 +0000
Message-ID: <253739.c1712560435@nixpkgs.nixlore.dev>
In-Reply-To: <253739@nixpkgs.nixlore.dev>
References: <253739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253739#issuecomment-1712560435
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-253739-to-release-23.05 origin/release-23.05
cd .worktree/backport-253739-to-release-23.05
git checkout -b backport-253739-to-release-23.05
ancref=$(git merge-base 59172a07daca834985afdd91cbf9b8d64fd572e3 ba881ef6132b55d533630a9e8ae43710831abdcb)
git cherry-pick -x $ancref..ba881ef6132b55d533630a9e8ae43710831abdcb
```
