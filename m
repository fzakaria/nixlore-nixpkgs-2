From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer/cd-dvd: use filtered nixpkgs source
Date: Mon, 05 Dec 2022 18:06:00 +0000
Message-ID: <204178.c1337873964@nixpkgs.nixlore.dev>
In-Reply-To: <204178@nixpkgs.nixlore.dev>
References: <204178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204178#issuecomment-1337873964
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-204178-to-release-22.05 origin/release-22.05
cd .worktree/backport-204178-to-release-22.05
git checkout -b backport-204178-to-release-22.05
ancref=$(git merge-base c0f50d7c5afe2123527b3d21d3cd6cd8f34d2a00 364d3609cd8e90c179a577d122fb76659a247d3a)
git cherry-pick -x $ancref..364d3609cd8e90c179a577d122fb76659a247d3a
```
