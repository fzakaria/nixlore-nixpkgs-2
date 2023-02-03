From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] knot-dns: 3.2.4 -> 3.2.5
Date: Fri, 03 Feb 2023 12:04:27 +0000
Message-ID: <214167.c1415779693@nixpkgs.nixlore.dev>
In-Reply-To: <214167@nixpkgs.nixlore.dev>
References: <214167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214167#issuecomment-1415779693
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-214167-to-release-22.11 origin/release-22.11
cd .worktree/backport-214167-to-release-22.11
git checkout -b backport-214167-to-release-22.11
ancref=$(git merge-base aed87b7a46b2f8025771da80c20d05221354be47 50c0e3188c0082e4197d903dc2f8992f374f6f48)
git cherry-pick -x $ancref..50c0e3188c0082e4197d903dc2f8992f374f6f48
```
