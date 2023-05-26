From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_2: drop
Date: Fri, 26 May 2023 13:04:34 +0000
Message-ID: <234188.c1564365166@nixpkgs.nixlore.dev>
In-Reply-To: <234188@nixpkgs.nixlore.dev>
References: <234188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234188#issuecomment-1564365166
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-234188-to-release-22.11 origin/release-22.11
cd .worktree/backport-234188-to-release-22.11
git checkout -b backport-234188-to-release-22.11
ancref=$(git merge-base 671cb8e663d83dc38cd275afac60a5eb0449838a 9fa0644d602e08cb377ad1672498ba2d88457d88)
git cherry-pick -x $ancref..9fa0644d602e08cb377ad1672498ba2d88457d88
```
