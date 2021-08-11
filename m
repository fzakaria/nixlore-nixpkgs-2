From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xrdb: 1.2.0 -> 1.2.1
Date: Wed, 11 Aug 2021 00:18:34 +0000
Message-ID: <133380.c896398750@nixpkgs.nixlore.dev>
In-Reply-To: <133380@nixpkgs.nixlore.dev>
References: <133380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133380#issuecomment-896398750
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-133380-to-release-21.05 origin/release-21.05
cd .worktree/backport-133380-to-release-21.05
git checkout -b backport-133380-to-release-21.05
ancref=$(git merge-base e7e3971b747a156bc43f23d12d98bcac25e2e5ef 01a6d30016c254660464ed1ed351d9d0146552f0)
git cherry-pick -x $ancref..01a6d30016c254660464ed1ed351d9d0146552f0
```
