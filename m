From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Sawfish refactor
Date: Sun, 11 Jun 2023 00:23:02 +0000
Message-ID: <236955.c1585871052@nixpkgs.nixlore.dev>
In-Reply-To: <236955@nixpkgs.nixlore.dev>
References: <236955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236955#issuecomment-1585871052
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-236955-to-release-22.11 origin/release-22.11
cd .worktree/backport-236955-to-release-22.11
git checkout -b backport-236955-to-release-22.11
ancref=$(git merge-base 40acefa26256bbbf1a3e6bd2355006d7dbe33150 ccbbcb98a12eeca5d9d2ff6057400b811ea5e5b8)
git cherry-pick -x $ancref..ccbbcb98a12eeca5d9d2ff6057400b811ea5e5b8
```
