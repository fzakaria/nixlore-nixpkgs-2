From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcsfuse: 1.0.1 -> 1.1.0
Date: Mon, 18 Sep 2023 04:31:34 +0000
Message-ID: <255748.c1722740181@nixpkgs.nixlore.dev>
In-Reply-To: <255748@nixpkgs.nixlore.dev>
References: <255748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255748#issuecomment-1722740181
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-255748-to-release-23.05 origin/release-23.05
cd .worktree/backport-255748-to-release-23.05
git checkout -b backport-255748-to-release-23.05
ancref=$(git merge-base e2dda8236301ee1bf7db6a3cba2fbee8bfcf4bed cdaeac035476696c50b7db9be4bba06e615096f6)
git cherry-pick -x $ancref..cdaeac035476696c50b7db9be4bba06e615096f6
```
