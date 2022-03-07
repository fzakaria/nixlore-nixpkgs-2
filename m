From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oil-buku: fixed syntax
Date: Mon, 07 Mar 2022 15:49:22 +0000
Message-ID: <162845.c1060833413@nixpkgs.nixlore.dev>
In-Reply-To: <162845@nixpkgs.nixlore.dev>
References: <162845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162845#issuecomment-1060833413
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-162845-to-release-21.11 origin/release-21.11
cd .worktree/backport-162845-to-release-21.11
git checkout -b backport-162845-to-release-21.11
ancref=$(git merge-base 8666bd0b693ff34fea3e4b777b4367fa1d6c5e04 d530f3d3d22f3c0b50b7515e5bf0fc28cff62408)
git cherry-pick -x $ancref..d530f3d3d22f3c0b50b7515e5bf0fc28cff62408
```
