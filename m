From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pydantic: 1.8.1 -> 1.8.2, python3Packages.fastapi: 0.65.0 -> 0.65.2
Date: Sat, 26 Jun 2021 11:17:49 +0000
Message-ID: <128133.c868986748@nixpkgs.nixlore.dev>
In-Reply-To: <128133@nixpkgs.nixlore.dev>
References: <128133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128133#issuecomment-868986748
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-20.09`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-20.09
git worktree add -d .worktree/backport-128133-to-release-20.09 origin/release-20.09
cd .worktree/backport-128133-to-release-20.09
git checkout -b backport-128133-to-release-20.09
ancref=$(git merge-base 538d1234599eebca3875618e14cd49d5c11fa92a f582fd647537619424e49edbb2fad36c20889194)
git cherry-pick -x $ancref..f582fd647537619424e49edbb2fad36c20889194
```
