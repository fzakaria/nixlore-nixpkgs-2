From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Kernels 2021-09-26
Date: Mon, 27 Sep 2021 02:44:27 +0000
Message-ID: <139551.c927472022@nixpkgs.nixlore.dev>
In-Reply-To: <139551@nixpkgs.nixlore.dev>
References: <139551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139551#issuecomment-927472022
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-139551-to-release-21.05 origin/release-21.05
cd .worktree/backport-139551-to-release-21.05
git checkout -b backport-139551-to-release-21.05
ancref=$(git merge-base 9eb60cdf4e2755c06298ad0404afaf3aa4de07b2 bb21f231cf1556318346f7476a2ae4cc234c2cd6)
git cherry-pick -x $ancref..bb21f231cf1556318346f7476a2ae4cc234c2cd6
```
