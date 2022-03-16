From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpie: 3.0.2 -> 3.1.0
Date: Wed, 16 Mar 2022 20:31:55 +0000
Message-ID: <164391.c1069596927@nixpkgs.nixlore.dev>
In-Reply-To: <164391@nixpkgs.nixlore.dev>
References: <164391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164391#issuecomment-1069596927
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-164391-to-release-21.11 origin/release-21.11
cd .worktree/backport-164391-to-release-21.11
git checkout -b backport-164391-to-release-21.11
ancref=$(git merge-base 8fdb59f98b37394708ef09fb2fcf5d4bf8d00a44 e961579cb763132a6f6b9664fe8f495b55b27482)
git cherry-pick -x $ancref..e961579cb763132a6f6b9664fe8f495b55b27482
```
