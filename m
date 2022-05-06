From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] spyder: fix build
Date: Fri, 06 May 2022 00:37:14 +0000
Message-ID: <171704.c1119164325@nixpkgs.nixlore.dev>
In-Reply-To: <171704@nixpkgs.nixlore.dev>
References: <171704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171704#issuecomment-1119164325
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-171704-to-release-21.11 origin/release-21.11
cd .worktree/backport-171704-to-release-21.11
git checkout -b backport-171704-to-release-21.11
ancref=$(git merge-base 020b061a1aef9e678770295f86b1f58007e284eb 5c4e8d24cbb6891843b1ee90b035e64b7df4f92b)
git cherry-pick -x $ancref..5c4e8d24cbb6891843b1ee90b035e64b7df4f92b
```
