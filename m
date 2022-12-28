From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: backport a few fixes
Date: Wed, 28 Dec 2022 23:44:53 +0000
Message-ID: <207974.c1366984378@nixpkgs.nixlore.dev>
In-Reply-To: <207974@nixpkgs.nixlore.dev>
References: <207974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207974#issuecomment-1366984378
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.11
git worktree add -d .worktree/backport-207974-to-staging-22.11 origin/staging-22.11
cd .worktree/backport-207974-to-staging-22.11
git checkout -b backport-207974-to-staging-22.11
ancref=$(git merge-base 6134954aec7cd6d24c8774dea0edbb04ea00ee84 c88535bc54bd665d82172a581286f4ccc429becb)
git cherry-pick -x $ancref..c88535bc54bd665d82172a581286f4ccc429becb
```
