From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] public-inbox: add xapian to PATH
Date: Tue, 20 Jun 2023 16:59:32 +0000
Message-ID: <237781.c1599176859@nixpkgs.nixlore.dev>
In-Reply-To: <237781@nixpkgs.nixlore.dev>
References: <237781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237781#issuecomment-1599176859
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-237781-to-release-23.05 origin/release-23.05
cd .worktree/backport-237781-to-release-23.05
git checkout -b backport-237781-to-release-23.05
ancref=$(git merge-base ad394839cae4c574fed34b058ff38b2d04f906e4 8d0e303d90d6ad38e97ee303d31f29d04ecd0979)
git cherry-pick -x $ancref..8d0e303d90d6ad38e97ee303d31f29d04ecd0979
```
