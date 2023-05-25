From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 15.11.0 -> 16.0.1
Date: Thu, 25 May 2023 20:39:47 +0000
Message-ID: <233583.c1563480842@nixpkgs.nixlore.dev>
In-Reply-To: <233583@nixpkgs.nixlore.dev>
References: <233583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233583#issuecomment-1563480842
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-233583-to-release-22.11 origin/release-22.11
cd .worktree/backport-233583-to-release-22.11
git checkout -b backport-233583-to-release-22.11
ancref=$(git merge-base 915219ace470ea53436642702a1cbab72b24ae07 f31fa5192bab2489c458021ee969e8973a7f69c4)
git cherry-pick -x $ancref..f31fa5192bab2489c458021ee969e8973a7f69c4
```
