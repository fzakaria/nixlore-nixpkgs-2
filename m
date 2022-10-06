From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: 5.9.7 -> 5.9.8
Date: Thu, 06 Oct 2022 18:30:37 +0000
Message-ID: <194342.c1270513607@nixpkgs.nixlore.dev>
In-Reply-To: <194342@nixpkgs.nixlore.dev>
References: <194342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194342#issuecomment-1270513607
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-194342-to-release-22.05 origin/release-22.05
cd .worktree/backport-194342-to-release-22.05
git checkout -b backport-194342-to-release-22.05
ancref=$(git merge-base de80d1d04ee691279e1302a1128c082bbda3ab01 554317c489b23c4354d14febfc7ae4f8d3b049d6)
git cherry-pick -x $ancref..554317c489b23c4354d14febfc7ae4f8d3b049d6
```
