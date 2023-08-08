From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Kernels for 2023-08-09
Date: Tue, 08 Aug 2023 21:45:21 +0000
Message-ID: <248024.c1670350161@nixpkgs.nixlore.dev>
In-Reply-To: <248024@nixpkgs.nixlore.dev>
References: <248024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248024#issuecomment-1670350161
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-248024-to-release-23.05 origin/release-23.05
cd .worktree/backport-248024-to-release-23.05
git checkout -b backport-248024-to-release-23.05
ancref=$(git merge-base c711ff7ad7c1f03f7488c80d92f5827905cc9c02 59d581a608b2d930d241b0c93cc87013b47baaf5)
git cherry-pick -x $ancref..59d581a608b2d930d241b0c93cc87013b47baaf5
```
