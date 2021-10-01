From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Kernels 2021-09-30
Date: Fri, 01 Oct 2021 18:10:09 +0000
Message-ID: <140110.c932448755@nixpkgs.nixlore.dev>
In-Reply-To: <140110@nixpkgs.nixlore.dev>
References: <140110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140110#issuecomment-932448755
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-140110-to-release-21.05 origin/release-21.05
cd .worktree/backport-140110-to-release-21.05
git checkout -b backport-140110-to-release-21.05
ancref=$(git merge-base 5e1360c873c19ca24cea6e33a012d1a8c87a4a58 642ca73937decde097a6c83205f48a5ac081fe94)
git cherry-pick -x $ancref..642ca73937decde097a6c83205f48a5ac081fe94
```
