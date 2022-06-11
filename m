From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-devedition-bin-unwrapped: 102.0b5 -> 102.0b6
Date: Sat, 11 Jun 2022 23:11:47 +0000
Message-ID: <177244.c1153016154@nixpkgs.nixlore.dev>
In-Reply-To: <177244@nixpkgs.nixlore.dev>
References: <177244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177244#issuecomment-1153016154
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-177244-to-release-21.11 origin/release-21.11
cd .worktree/backport-177244-to-release-21.11
git checkout -b backport-177244-to-release-21.11
ancref=$(git merge-base dcb619aed6bece12e633af7e842c49649be35a95 3cd8c2f4577f86abc95501d96739ec0df7190ae6)
git cherry-pick -x $ancref..3cd8c2f4577f86abc95501d96739ec0df7190ae6
```
