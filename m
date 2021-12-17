From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-unwrapped: 95.0 -> 95.0.1
Date: Fri, 17 Dec 2021 09:37:49 +0000
Message-ID: <151013.c996572678@nixpkgs.nixlore.dev>
In-Reply-To: <151013@nixpkgs.nixlore.dev>
References: <151013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151013#issuecomment-996572678
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-151013-to-release-21.05 origin/release-21.05
cd .worktree/backport-151013-to-release-21.05
git checkout -b backport-151013-to-release-21.05
ancref=$(git merge-base 4a7d9aa0e44ea00fa0054f06617c0f095090e9e3 d76ff3c3f190ee35a4f103aa0510ff087952375c)
git cherry-pick -x $ancref..d76ff3c3f190ee35a4f103aa0510ff087952375c
```
