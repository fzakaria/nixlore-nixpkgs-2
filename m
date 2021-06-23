From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Kernels 2021-06-17
Date: Wed, 23 Jun 2021 20:17:00 +0000
Message-ID: <127155.c867128920@nixpkgs.nixlore.dev>
In-Reply-To: <127155@nixpkgs.nixlore.dev>
References: <127155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127155#issuecomment-867128920
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-127155-to-release-21.05 origin/release-21.05
cd .worktree/backport-127155-to-release-21.05
git checkout -b backport-127155-to-release-21.05
ancref=$(git merge-base 1ffadaa858be623d87ce0c7907db6e72bee86451 98642dcfd9c281266605e672e87552ea65e7f914)
git cherry-pick -x $ancref..98642dcfd9c281266605e672e87552ea65e7f914
```
