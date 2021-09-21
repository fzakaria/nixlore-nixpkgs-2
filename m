From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: enable parallel tests
Date: Tue, 21 Sep 2021 12:06:25 +0000
Message-ID: <138798.c923918412@nixpkgs.nixlore.dev>
In-Reply-To: <138798@nixpkgs.nixlore.dev>
References: <138798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138798#issuecomment-923918412
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-138798-to-release-21.05 origin/release-21.05
cd .worktree/backport-138798-to-release-21.05
git checkout -b backport-138798-to-release-21.05
ancref=$(git merge-base 9daeb99fe65c02404278444bf3029c9b2ebb6ce4 7574cf28fefffa5b76dba22eb76e03dafd22aaca)
git cherry-pick -x $ancref..7574cf28fefffa5b76dba22eb76e03dafd22aaca
```
