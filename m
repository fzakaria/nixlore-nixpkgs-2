From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: update
Date: Fri, 04 Feb 2022 14:40:31 +0000
Message-ID: <157854.c1030049125@nixpkgs.nixlore.dev>
In-Reply-To: <157854@nixpkgs.nixlore.dev>
References: <157854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157854#issuecomment-1030049125
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-157854-to-release-21.11 origin/release-21.11
cd .worktree/backport-157854-to-release-21.11
git checkout -b backport-157854-to-release-21.11
ancref=$(git merge-base 4dccd7023f368948bfef680263e4d2385772c1a6 94cd939c4928fffb552742f82a28c38bc3e6d9e9)
git cherry-pick -x $ancref..94cd939c4928fffb552742f82a28c38bc3e6d9e9
```
