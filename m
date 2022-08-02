From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 0.1.5 -> 0.1.6
Date: Tue, 02 Aug 2022 06:39:13 +0000
Message-ID: <184699.c1202079121@nixpkgs.nixlore.dev>
In-Reply-To: <184699@nixpkgs.nixlore.dev>
References: <184699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184699#issuecomment-1202079121
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-184699-to-release-22.05 origin/release-22.05
cd .worktree/backport-184699-to-release-22.05
git checkout -b backport-184699-to-release-22.05
ancref=$(git merge-base 3b62a2b3cf46186b677bd4ec94356e758669a2df 84f5edfc93d8404e29f291f93db39c35bce90ef9)
git cherry-pick -x $ancref..84f5edfc93d8404e29f291f93db39c35bce90ef9
```
