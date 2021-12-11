From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: 10.0.4 -> 10.1
Date: Sat, 11 Dec 2021 06:14:26 +0000
Message-ID: <150154.c991475916@nixpkgs.nixlore.dev>
In-Reply-To: <150154@nixpkgs.nixlore.dev>
References: <150154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150154#issuecomment-991475916
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-150154-to-release-21.11 origin/release-21.11
cd .worktree/backport-150154-to-release-21.11
git checkout -b backport-150154-to-release-21.11
ancref=$(git merge-base e7caea7700d49f1925edc6c796cc320f8aed3011 89206c507e12b0256c2e012e421f1dca49d40e24)
git cherry-pick -x $ancref..89206c507e12b0256c2e012e421f1dca49d40e24
```
