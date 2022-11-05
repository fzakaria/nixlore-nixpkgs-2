From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.9.12 -> 1.9.12p1
Date: Sat, 05 Nov 2022 14:15:17 +0000
Message-ID: <199651.c1304554465@nixpkgs.nixlore.dev>
In-Reply-To: <199651@nixpkgs.nixlore.dev>
References: <199651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199651#issuecomment-1304554465
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-199651-to-release-22.05 origin/release-22.05
cd .worktree/backport-199651-to-release-22.05
git checkout -b backport-199651-to-release-22.05
ancref=$(git merge-base 3bacde6273b09a21a8ccfba15586fb165078fb62 44757a1a48bcb22b76409d4f9397661b515d991e)
git cherry-pick -x $ancref..44757a1a48bcb22b76409d4f9397661b515d991e
```
