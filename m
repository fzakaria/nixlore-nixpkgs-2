From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Linux kernel updates 2022-06-10
Date: Sun, 12 Jun 2022 17:57:46 +0000
Message-ID: <177216.c1153247460@nixpkgs.nixlore.dev>
In-Reply-To: <177216@nixpkgs.nixlore.dev>
References: <177216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177216#issuecomment-1153247460
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-177216-to-release-21.11 origin/release-21.11
cd .worktree/backport-177216-to-release-21.11
git checkout -b backport-177216-to-release-21.11
ancref=$(git merge-base 2d997b63ae5c54019018c5f3704ba52a100cc77e 5dc09cd84f4456c6d3ce3b601a0c91c15dbccc33)
git cherry-pick -x $ancref..5dc09cd84f4456c6d3ce3b601a0c91c15dbccc33
```
