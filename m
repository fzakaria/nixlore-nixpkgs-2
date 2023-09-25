From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2023-09-23
Date: Mon, 25 Sep 2023 18:31:48 +0000
Message-ID: <256895.c1734264815@nixpkgs.nixlore.dev>
In-Reply-To: <256895@nixpkgs.nixlore.dev>
References: <256895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256895#issuecomment-1734264815
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-256895-to-release-23.05 origin/release-23.05
cd .worktree/backport-256895-to-release-23.05
git checkout -b backport-256895-to-release-23.05
ancref=$(git merge-base 9e775e32dd478dd330548e59af997d9cfb2849ba cf82e3faabd8d60b3bf526e521db7c4c791ca5f8)
git cherry-pick -x $ancref..cf82e3faabd8d60b3bf526e521db7c4c791ca5f8
```
