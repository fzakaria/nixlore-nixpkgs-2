From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] act: 0.2.48 -> 0.2.49
Date: Wed, 23 Aug 2023 06:19:58 +0000
Message-ID: <247467.c1689346632@nixpkgs.nixlore.dev>
In-Reply-To: <247467@nixpkgs.nixlore.dev>
References: <247467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247467#issuecomment-1689346632
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-247467-to-release-23.05 origin/release-23.05
cd .worktree/backport-247467-to-release-23.05
git checkout -b backport-247467-to-release-23.05
ancref=$(git merge-base cd6bb7117cb68b9a9f099d49db9a64dd51cc68b2 cc9aeeb518c246f1afff9af986ac34900003eea8)
git cherry-pick -x $ancref..cc9aeeb518c246f1afff9af986ac34900003eea8
```
