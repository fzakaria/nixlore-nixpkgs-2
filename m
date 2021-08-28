From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen: 5.13.10-zen1 -> 5.13.12-zen1
Date: Sat, 28 Aug 2021 06:58:46 +0000
Message-ID: <135294.c907583900@nixpkgs.nixlore.dev>
In-Reply-To: <135294@nixpkgs.nixlore.dev>
References: <135294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135294#issuecomment-907583900
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-135294-to-release-21.05 origin/release-21.05
cd .worktree/backport-135294-to-release-21.05
git checkout -b backport-135294-to-release-21.05
ancref=$(git merge-base f9736306b9e7f4a59bb75c3823bcdf4492f5c14a 5e6958fa75696085384f60f7d10f9b4c03822565)
git cherry-pick -x $ancref..5e6958fa75696085384f60f7d10f9b4c03822565
```
