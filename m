From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.55.2 -> 1.56.0
Date: Thu, 07 Apr 2022 16:08:51 +0000
Message-ID: <167352.c1091926206@nixpkgs.nixlore.dev>
In-Reply-To: <167352@nixpkgs.nixlore.dev>
References: <167352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167352#issuecomment-1091926206
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-167352-to-release-21.11 origin/release-21.11
cd .worktree/backport-167352-to-release-21.11
git checkout -b backport-167352-to-release-21.11
ancref=$(git merge-base 4264901e471123e460fe551560e11100a1c76dbc 55f2b8834e9e2e083850f19d7672e267c3c627c5)
git cherry-pick -x $ancref..55f2b8834e9e2e083850f19d7672e267c3c627c5
```
