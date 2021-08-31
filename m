From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages: mark module incompatibility with 5.14
Date: Tue, 31 Aug 2021 11:13:11 +0000
Message-ID: <136171.c909139115@nixpkgs.nixlore.dev>
In-Reply-To: <136171@nixpkgs.nixlore.dev>
References: <136171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136171#issuecomment-909139115
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-136171-to-release-21.05 origin/release-21.05
cd .worktree/backport-136171-to-release-21.05
git checkout -b backport-136171-to-release-21.05
ancref=$(git merge-base 3e25f7feaaf09c15167d0410999fc38da3872e6c 13f8ab48154eddc617c75832e9ee427b2f1bb02e)
git cherry-pick -x $ancref..13f8ab48154eddc617c75832e9ee427b2f1bb02e
```
