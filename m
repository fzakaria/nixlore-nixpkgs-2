From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.41.99 -> 1.41.100
Date: Sun, 24 Jul 2022 19:37:32 +0000
Message-ID: <182523.c1193381347@nixpkgs.nixlore.dev>
In-Reply-To: <182523@nixpkgs.nixlore.dev>
References: <182523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182523#issuecomment-1193381347
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-182523-to-release-22.05 origin/release-22.05
cd .worktree/backport-182523-to-release-22.05
git checkout -b backport-182523-to-release-22.05
ancref=$(git merge-base bc01a2be500c10f1507dcc8e98c9f5bd72c02aa3 418eded8c3149571142578880dffaaa1e4f7186d)
git cherry-pick -x $ancref..418eded8c3149571142578880dffaaa1e4f7186d
```
