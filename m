From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: 8.10.7 -> 8.10.8
Date: Wed, 06 Sep 2023 15:50:44 +0000
Message-ID: <243127.c1708650140@nixpkgs.nixlore.dev>
In-Reply-To: <243127@nixpkgs.nixlore.dev>
References: <243127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243127#issuecomment-1708650140
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-243127-to-release-23.05 origin/release-23.05
cd .worktree/backport-243127-to-release-23.05
git checkout -b backport-243127-to-release-23.05
ancref=$(git merge-base 447d867eaafd667baa986349578d321f0b96f6c0 563d1524a07c831c343e4cdf6eee8de6f4efcf7a)
git cherry-pick -x $ancref..563d1524a07c831c343e4cdf6eee8de6f4efcf7a
```
