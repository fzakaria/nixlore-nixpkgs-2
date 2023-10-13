From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpress6_1, wordpress6_2: drop
Date: Fri, 13 Oct 2023 09:56:52 +0000
Message-ID: <260260.c1761245216@nixpkgs.nixlore.dev>
In-Reply-To: <260260@nixpkgs.nixlore.dev>
References: <260260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260260#issuecomment-1761245216
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-260260-to-release-23.05 origin/release-23.05
cd .worktree/backport-260260-to-release-23.05
git checkout -b backport-260260-to-release-23.05
ancref=$(git merge-base 97ec5b4c089d3d6636e2292c3ecf3e24913bb0af 7db983665469498c44803020b521cf6b0bc6e506)
git cherry-pick -x $ancref..7db983665469498c44803020b521cf6b0bc6e506
```
