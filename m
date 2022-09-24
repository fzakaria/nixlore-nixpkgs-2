From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octoprint: 1.8.2 -> 1.8.3
Date: Sat, 24 Sep 2022 16:58:15 +0000
Message-ID: <192399.c1257015857@nixpkgs.nixlore.dev>
In-Reply-To: <192399@nixpkgs.nixlore.dev>
References: <192399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192399#issuecomment-1257015857
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-192399-to-release-22.05 origin/release-22.05
cd .worktree/backport-192399-to-release-22.05
git checkout -b backport-192399-to-release-22.05
ancref=$(git merge-base d4d619881807925dc62204ccd3b464f10bf05bc0 e8c0a78f47e8d420f92a8ea81f17e02b26a5a8af)
git cherry-pick -x $ancref..e8c0a78f47e8d420f92a8ea81f17e02b26a5a8af
```
