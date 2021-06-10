From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bemenu: 0.6.1 -> 0.6.2
Date: Thu, 10 Jun 2021 13:20:35 +0000
Message-ID: <126295.c858617303@nixpkgs.nixlore.dev>
In-Reply-To: <126295@nixpkgs.nixlore.dev>
References: <126295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126295#issuecomment-858617303
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-126295-to-release-21.05 origin/release-21.05
cd .worktree/backport-126295-to-release-21.05
git checkout -b backport-126295-to-release-21.05
ancref=$(git merge-base c86cd65e9ba49a6e8c4595da9ee27d6ff8ed561b 11925bdc3244ae4f1c0d18e5a0b9ddc55d9ab562)
git cherry-pick -x $ancref..11925bdc3244ae4f1c0d18e5a0b9ddc55d9ab562
```
