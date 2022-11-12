From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpress: 6.0.2 -> 6.0.3
Date: Sat, 12 Nov 2022 14:21:14 +0000
Message-ID: <200685.c1312491581@nixpkgs.nixlore.dev>
In-Reply-To: <200685@nixpkgs.nixlore.dev>
References: <200685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200685#issuecomment-1312491581
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-200685-to-release-22.05 origin/release-22.05
cd .worktree/backport-200685-to-release-22.05
git checkout -b backport-200685-to-release-22.05
ancref=$(git merge-base 48cb66d5bd6dd5a9ff5da4caf08ea25d59d69530 40a5d63260e24fc2292470a74fac6cc33f89f72f)
git cherry-pick -x $ancref..40a5d63260e24fc2292470a74fac6cc33f89f72f
```
