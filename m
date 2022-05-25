From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker: 20.10.14 -> 20.10.15
Date: Wed, 25 May 2022 16:30:34 +0000
Message-ID: <171733.c1137511124@nixpkgs.nixlore.dev>
In-Reply-To: <171733@nixpkgs.nixlore.dev>
References: <171733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171733#issuecomment-1137511124
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-171733-to-release-21.11 origin/release-21.11
cd .worktree/backport-171733-to-release-21.11
git checkout -b backport-171733-to-release-21.11
ancref=$(git merge-base 1e7cc37ca46b7e6daa477f8ccdd460797a5182d9 6401b21ad3973a3a84bca74c5ff0e38b2ca37439)
git cherry-pick -x $ancref..6401b21ad3973a3a84bca74c5ff0e38b2ca37439
```
