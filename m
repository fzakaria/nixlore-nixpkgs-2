From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundlewrap: fix runtime deps
Date: Sun, 12 Feb 2023 21:03:21 +0000
Message-ID: <213537.c1427132265@nixpkgs.nixlore.dev>
In-Reply-To: <213537@nixpkgs.nixlore.dev>
References: <213537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213537#issuecomment-1427132265
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-213537-to-release-22.11 origin/release-22.11
cd .worktree/backport-213537-to-release-22.11
git checkout -b backport-213537-to-release-22.11
ancref=$(git merge-base 0125b49eeb938a98a59b72e5a2d40999858a6727 a06fdc80222787342da45c4431bb359e0e01ad1d)
git cherry-pick -x $ancref..a06fdc80222787342da45c4431bb359e0e01ad1d
```
