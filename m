From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.75.1 -> 1.76.0
Date: Thu, 02 Mar 2023 17:31:40 +0000
Message-ID: <219193.c1452250584@nixpkgs.nixlore.dev>
In-Reply-To: <219193@nixpkgs.nixlore.dev>
References: <219193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219193#issuecomment-1452250584
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-219193-to-release-22.11 origin/release-22.11
cd .worktree/backport-219193-to-release-22.11
git checkout -b backport-219193-to-release-22.11
ancref=$(git merge-base cefcb85302a4d7efbfc7aabde2d641e4465c5920 9c3b025931e19ddf3f67a8cc8502cfecace58ace)
git cherry-pick -x $ancref..9c3b025931e19ddf3f67a8cc8502cfecace58ace
```
