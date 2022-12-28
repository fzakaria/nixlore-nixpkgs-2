From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: 0.0.21 -> 0.0.22
Date: Wed, 28 Dec 2022 14:44:19 +0000
Message-ID: <205412.c1366702923@nixpkgs.nixlore.dev>
In-Reply-To: <205412@nixpkgs.nixlore.dev>
References: <205412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205412#issuecomment-1366702923
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-205412-to-release-22.11 origin/release-22.11
cd .worktree/backport-205412-to-release-22.11
git checkout -b backport-205412-to-release-22.11
ancref=$(git merge-base 330368d9f7e8a10caa865d687fa3049c7666d12f 929ba985be80ebe53096bcffe9de6c71e64ccf1f)
git cherry-pick -x $ancref..929ba985be80ebe53096bcffe9de6c71e64ccf1f
```
