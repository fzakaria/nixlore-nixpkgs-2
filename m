From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dar: cleanup
Date: Fri, 02 Dec 2022 06:50:08 +0000
Message-ID: <202310.c1334829075@nixpkgs.nixlore.dev>
In-Reply-To: <202310@nixpkgs.nixlore.dev>
References: <202310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202310#issuecomment-1334829075
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-202310-to-release-22.11 origin/release-22.11
cd .worktree/backport-202310-to-release-22.11
git checkout -b backport-202310-to-release-22.11
ancref=$(git merge-base bae852e93ba71c594bbeae634eb3aa6a29a66044 6061e43de34ee4a1f4f5e431a4cbf8190f095dd0)
git cherry-pick -x $ancref..6061e43de34ee4a1f4f5e431a4cbf8190f095dd0
```
