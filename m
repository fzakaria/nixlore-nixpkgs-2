From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydrus: 481 -> 482
Date: Thu, 21 Apr 2022 23:15:11 +0000
Message-ID: <169524.c1105845842@nixpkgs.nixlore.dev>
In-Reply-To: <169524@nixpkgs.nixlore.dev>
References: <169524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169524#issuecomment-1105845842
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-169524-to-release-21.11 origin/release-21.11
cd .worktree/backport-169524-to-release-21.11
git checkout -b backport-169524-to-release-21.11
ancref=$(git merge-base bcb617b41a64ff79109178b6b9d4e36c649bda2a 36fa19fd69fc7c13258ca9fdb9934ea4138c6e41)
git cherry-pick -x $ancref..36fa19fd69fc7c13258ca9fdb9934ea4138c6e41
```
