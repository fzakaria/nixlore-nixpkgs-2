From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet-sdk_7: 7.0.102 -> 7.0.201
Date: Tue, 07 Mar 2023 08:36:26 +0000
Message-ID: <219205.c1457763028@nixpkgs.nixlore.dev>
In-Reply-To: <219205@nixpkgs.nixlore.dev>
References: <219205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219205#issuecomment-1457763028
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-219205-to-release-22.11 origin/release-22.11
cd .worktree/backport-219205-to-release-22.11
git checkout -b backport-219205-to-release-22.11
ancref=$(git merge-base 67d18c846e7c3ed74153040cf3f148e832c52348 e7c8662c07e4caa2da07b8e58c7d779f29905b82)
git cherry-pick -x $ancref..e7c8662c07e4caa2da07b8e58c7d779f29905b82
```
